local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Schutz der Natur"] = {
288744,
290056,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["Verlockende Macht"] = {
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
388112,
},
["Wellenbrett aus Knorrholz"] = {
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
},
["Ausschalten"] = {
288774,
1213891,
1213896,
1213898,
1214041,
1221430,
1221432,
1253859,
1253860,
1253862,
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
288804,
288839,
288841,
},
["Cancel Conversation: Approach Mask"] = {
288817,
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
["Raptor rufen"] = {
288828,
},
["Lebenserhaltungssysteme"] = {
288831,
},
["Sprengkanone Mk II"] = {
288832,
},
["Großen Lumpenmann beißen"] = {
288835,
},
["Waren werfen"] = {
288840,
288842,
290355,
356706,
},
["Auferstandene Seele"] = {
288844,
},
["Blutige Runenklinge"] = {
288845,
288846,
288847,
289347,
289348,
289349,
},
["Gerissenheit des Totenbeschwörers"] = {
1278154,
},
["Meerahs Jukebox"] = {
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
["On Death Aura"] = {
288869,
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
["Alliance Army Charges (DNT)"] = {
288876,
},
["Stunde der Ernte"] = {
288880,
288882,
},
["Untoter Affe"] = {
288900,
},
["Nekrotischer Affe"] = {
288902,
},
["Tödlicher Affe"] = {
288905,
},
["Entsetzlich"] = {
288915,
},
["Auf Holz geklopft"] = {
288923,
},
["[DNT] Carry Toolbox"] = {
288929,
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
288964,
288981,
288989,
289007,
289014,
},
["Ansteigendes Flüstern"] = {
288958,
},
["Geistige Widerstandsfähigkeit"] = {
288961,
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
["Ruf des Fledermausreiters"] = {
289074,
289075,
},
["Balliste beschwören"] = {
289076,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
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
["Wogender Krakenaugenring"] = {
289179,
},
["Jaina RP Phase Change 01"] = {
289183,
290915,
},
["Ersatzgugel der Dunklen Waldläufer"] = {
289184,
291147,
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
},
["Dunkle Gleve"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
},
["Monstrosität freilassen"] = {
289203,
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
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289282,
},
["RPPM Debug 2"] = {
289286,
},
["RPPM Debug 3"] = {
289288,
},
["RPPM Debug 4"] = {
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
},
["Bestial Throw Target"] = {
289307,
},
["Glyphe 'Gezeiten'"] = {
289311,
},
["Wildheitsanfall"] = {
289315,
},
["Fluchtstrategie"] = {
289323,
289324,
},
["Gezeitenelementarverwandlung"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["Kurbelzischflug"] = {
289333,
289460,
},
["Manarückstände"] = {
289336,
289338,
},
["Death of Rastakhan"] = {
289344,
},
["Glyphe 'Sturmwacht'"] = {
289351,
},
["Sturmsangwasserelementarverwandlung"] = {
289358,
},
["Despawn Shredder"] = {
289361,
},
["Pandemische Beschwörung"] = {
386759,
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
["Wand des Leidens"] = {
289389,
289390,
289397,
289399,
289407,
289414,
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
["Last des Todes"] = {
289423,
},
["Trampelimmunität"] = {
289426,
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
["Interact  (Summon Honorbound War Wolf WAT)"] = {
289477,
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
369538,
370780,
370803,
370806,
372926,
373438,
376259,
388601,
389104,
},
["Strahlender Glanz"] = {
289523,
289590,
},
["Strahlende Brillanz"] = {
289524,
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
289532,
},
["Frühstücksbuffet des Goldhauers"] = {
289534,
290762,
},
["Schüssel mit leuchtenden Kugelfischen"] = {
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
["Dicker Fisch"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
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
["Schwerthieb"] = {
289636,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["Funkenschild"] = {
289644,
},
["Lurker Attack Controller"] = {
289646,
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
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["Peon am Leben"] = {
289773,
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
["Grong rennt"] = {
289819,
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
["Crawler Mine Mission Area"] = {
289851,
},
["Geladen und entsichert"] = {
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
["Raffinierte Technik"] = {
289872,
},
["Blink to Intermission Spot"] = {
289886,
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
["Player Test"] = {
289942,
308935,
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
["Teleport zur Terrasse"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["In das Geisterreich teleportieren"] = {
289992,
},
["Geistige Gesundheit - pro Sekunde verlieren"] = {
289995,
},
["Explosive Knolle"] = {
289999,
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
["Erlass der Königin: Konsequenz"] = {
290026,
},
["Kurbelzischflug abbrechen"] = {
290034,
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
["Lichtneutralisierung"] = {
290093,
290096,
290100,
290101,
290102,
290103,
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
},
["Eject Passenger 4"] = {
290116,
},
["Eject Passenger 5"] = {
290117,
},
["Licht bündeln"] = {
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
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["Feuerwerk \"Löwenstolz\""] = {
300368,
307956,
},
["Astraler Transmorpher"] = {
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
421419,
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
290235,
},
["Goldpfad"] = {
290244,
},
["Gabe der Vorfahren"] = {
290254,
290641,
},
["Mechpilot"] = {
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
290283,
},
["Wut der Nachtkriegerin"] = {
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
["Opulenz' Krone"] = {
290334,
},
["Vorgeschmack des Sieges"] = {
290337,
290340,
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
290397,
},
["Love Heart [DNT]"] = {
290368,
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
},
["Tradition der Shu'halo"] = {
290470,
291621,
},
["Blutwurst aus Boralus"] = {
290471,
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
290790,
291140,
291141,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["Spektral"] = {
290506,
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
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Blitzschocker 5000"] = {
290524,
290560,
},
["[DNT] Summoning"] = {
290559,
},
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["Fehlende Teile"] = {
290576,
},
["Fixiert nächstes Ziel"] = {
290585,
290589,
},
["Instabile Wumme"] = {
290587,
290642,
290643,
300892,
},
["Waffe 4"] = {
290611,
},
["Kneel + Use"] = {
290590,
},
["Botneuauflader"] = {
290594,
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
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
305419,
325122,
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
397458,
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
447211,
448076,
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
353983,
1304171,
},
["Markerschütterndes Geheul"] = {
290626,
},
["Azeritraketenzünder"] = {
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
},
["Unterstützendes Kriegsbanner"] = {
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
["Trigger Player Mirroring"] = {
290647,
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
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Verhöhnen"] = {
290797,
},
["Tutorial - Camera (DNT)"] = {
290798,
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
["Spark Bot Complete (DNT)"] = {
290882,
},
["Begrenzte Energie"] = {
290888,
},
["Im Prozess setzen"] = {
290891,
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
["Geisterauswahl"] = {
290973,
},
["Wandkollision beschwören"] = {
291059,
291219,
},
["Totenfraß"] = {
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
["[DNT] Solving"] = {
291088,
},
["Machtgetränkte synthetische Augengläser"] = {
291089,
},
["Machtgetränkte zahnradgetriebene Schutzbrille"] = {
291091,
},
["Machtgetränkte bionische Zweistärkenbrille"] = {
291093,
},
["Machtgetränkte orthogonale Optik"] = {
291095,
},
["[DNT] Cancel Vehicle"] = {
291097,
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
["Bot untersuchen"] = {
291192,
},
["Drehbewegung"] = {
291194,
},
["Elektrisch aufgeladen"] = {
291196,
401223,
},
["Konstruktionsfenster: Aufladestation 1"] = {
291197,
},
["Cosmetic - Raven with Scroll"] = {
291201,
},
["Mechanowolf getötet"] = {
291204,
291205,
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
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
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
["Erhellen"] = {
306589,
307868,
320162,
382657,
414138,
416271,
416273,
427062,
427552,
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
291438,
409613,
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
291475,
291476,
291477,
291479,
291480,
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
},
["Cosmetic - Bonfire Aura"] = {
291509,
},
["Blutperle"] = {
291510,
},
["Spielerszene verbergen"] = {
291516,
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
291554,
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
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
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
["Add Key (DNT)"] = {
291550,
},
["Sturmbrechen"] = {
291558,
},
["Freude"] = {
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
292064,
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
["Erstes Tor öffnen"] = {
291945,
},
["Flammen ablassen"] = {
291946,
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
419926,
419929,
419930,
419931,
473650,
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
["Cosmetic - Sacred Flames"] = {
292129,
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
292261,
},
["Schildkrötenpanzer werfen"] = {
292263,
292287,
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
292353,
292367,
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
},
["Umarmung von Bwonsamdi"] = {
292360,
},
["Umarmung von Pa'ku"] = {
292361,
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
["Blutwitterung"] = {
292441,
292442,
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
292566,
292570,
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
["Cosmetic Energized"] = {
292588,
},
["Cosmetic Hologram Energized"] = {
292591,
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
},
["Sicherung für Hatis Zähmung"] = {
292651,
},
["Nimbusregen"] = {
292652,
},
["Formen"] = {
292661,
359199,
412321,
441849,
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
467787,
467788,
},
["Währung beisteuern (75) - Bohrmaschineneinweisung"] = {
292676,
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
["Timer zurücksetzen"] = {
292809,
},
["Krabbenwanderung"] = {
292811,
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
["Systemüberladung!"] = {
292915,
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
["Cosmetic Spirit Hold - Giant"] = {
292941,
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
["Üble Manifestation - Erscheinen"] = {
292973,
},
["Raumspülung"] = {
292978,
},
["Machtzähler"] = {
292979,
325852,
331565,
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
["Arsenaltruhe"] = {
293018,
},
["Azeroths unsterbliches Geschenk"] = {
293019,
294650,
294653,
294655,
295872,
298080,
298081,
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
303846,
308205,
347943,
352100,
},
["Obleronausdauer x3"] = {
293027,
},
["Unnachgiebiger Schutz"] = {
299544,
},
["Invokation der Lebensbinderin"] = {
299520,
299521,
},
["Urteil von Mechagon"] = {
293033,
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
["Zwiesprache mit Elune"] = {
293603,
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
["Neurale Autonomie"] = {
293664,
},
["Jagender Funke"] = {
293666,
293830,
293835,
293841,
},
["Oculus verschwinden lassen"] = {
293668,
},
["Kettenklinge"] = {
293670,
},
["Fischfinderbrille"] = {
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
["Dunkle Verderbnis"] = {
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
293923,
359565,
369297,
396187,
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
["Immer größer!"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["Zwiesprache mit der Erdenmutter"] = {
293864,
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
293938,
367561,
434415,
450453,
453617,
468246,
472457,
},
["Inanis Spell Ping"] = {
293942,
},
["Kul Tiras: Intro überspringen"] = {
293943,
},
["Im Arsenal"] = {
293950,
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
["Gesundheit festlegen (zufällig 75%-100%)"] = {
294030,
},
["Funkenkopf"] = {
294033,
},
["Wütend!"] = {
294036,
351243,
472335,
},
["Wackelsprung"] = {
294037,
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
["Toter Roboter"] = {
294054,
},
["Teleport aus dem Smaragdgrünen Traumpfad"] = {
294057,
},
["Hochexplosive Raketen"] = {
294098,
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
294095,
294099,
},
["NRG-100 - Regelmäßiger Schaden"] = {
294097,
},
["Geschröpft"] = {
294100,
328897,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["Metallkiefer"] = {
294107,
298894,
331548,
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
},
["Urmacht: Flinkheit der Katze"] = {
294142,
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
["Tarnendes Dampfventil"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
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
["Eisenrückenprotokoll"] = {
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
294710,
294712,
295535,
295538,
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
["[DNT] Working"] = {
294268,
294269,
294528,
},
["Fußstampfer"] = {
294271,
},
["Carry Crate (Gnome)"] = {
294281,
},
["Mampfkampf"] = {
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
294541,
294993,
295002,
297100,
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
["Nach Hause führen"] = {
294381,
295555,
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
439838,
449804,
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
},
["Kugel des Bestimmungsorts"] = {
294410,
},
["G99.99-Landhai"] = {
294420,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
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
["Bedrohung entdeckt."] = {
294455,
294739,
294740,
},
["Ausschmücken"] = {
294459,
294467,
},
["Wird geschleppt"] = {
294461,
317436,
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
},
["Ziel verfügbar"] = {
294489,
294490,
344516,
},
["Fight Start - Sound Only"] = {
294494,
},
["Hopflinge beschwören"] = {
294501,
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
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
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
["Schraubsturm"] = {
294554,
294556,
294558,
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
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["Mylunes verjüngende Ausstrahlung"] = {
294567,
},
["Erster Tag"] = {
294570,
},
["Portalraumsteuerung"] = {
294574,
},
["Risssprung"] = {
347617,
347618,
347619,
347620,
350397,
360808,
360810,
},
["Obleronstacheln"] = {
303842,
347944,
352102,
},
["Hatisprung"] = {
294580,
},
["Fehlzündung!"] = {
294585,
321458,
423951,
1222639,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["Obleronwinde"] = {
303844,
347945,
358020,
},
["Oblerontalisman"] = {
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
["Obleronephemera"] = {
303847,
347947,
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
294608,
294618,
294647,
295007,
298681,
308159,
},
["Oblerontoxin"] = {
303843,
347948,
358015,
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
["Verbrauchsgegenstand herstellen"] = {
294624,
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
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
347639,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["Plünderer der Schrottknochen beschwören"] = {
294644,
},
["Schläger vorbereitet"] = {
294646,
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
["Hati zähmen"] = {
294672,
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
["Vitale Aegis"] = {
294706,
},
["Muschel holen"] = {
294708,
},
["Frostmal"] = {
295284,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["Flatulenter Fisch"] = {
294714,
295297,
},
["Toxisches Mal"] = {
295285,
},
["Nest"] = {
294716,
366625,
367446,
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
},
["Plattenstulpen des berüchtigten Kämpfers"] = {
294751,
},
["Plattenschienbeinschützer des berüchtigten Kämpfers"] = {
294754,
},
["Schild des berüchtigten Kämpfers"] = {
294757,
},
["Plattentaillenschutz des berüchtigten Kämpfers"] = {
294760,
},
["Plattenarmschützer des berüchtigten Kämpfers"] = {
294763,
},
["Entersäbel des berüchtigten Kämpfers"] = {
294766,
},
["Deckstampfer des berüchtigten Kämpfers"] = {
294769,
},
["Zauberklinge des berüchtigten Kämpfers"] = {
294772,
},
["Zorn des berüchtigten Kämpfers"] = {
294775,
},
["Stangenwaffe des berüchtigten Kämpfers"] = {
294778,
},
["Zauberszepter des berüchtigten Kämpfers"] = {
294781,
},
["Diskombobulator des berüchtigten Kämpfers"] = {
294784,
},
["Sturmstahlvernichter des berüchtigten Kämpfers"] = {
294787,
},
["Geätztes Gefäß des berüchtigten Kämpfers"] = {
294790,
},
["Intuitionsstab des berüchtigten Kämpfers"] = {
294793,
},
["Ledertreter des berüchtigten Kämpfers"] = {
294796,
},
["Lederstulpen des berüchtigten Kämpfers"] = {
294799,
},
["Ledergamaschen des berüchtigten Kämpfers"] = {
294802,
},
["Ledertaillenschutz des berüchtigten Kämpfers"] = {
294805,
},
["Lederarmschützer des berüchtigten Kämpfers"] = {
294808,
},
["Kettentreter des berüchtigten Kämpfers"] = {
294811,
},
["Kettenstulpen des berüchtigten Kämpfers"] = {
294814,
},
["Kettengamaschen des berüchtigten Kämpfers"] = {
294817,
},
["Kettentaillenschutz des berüchtigten Kämpfers"] = {
294820,
},
["Kettenarmschützer des berüchtigten Kämpfers"] = {
294823,
},
["Bogen des berüchtigten Kämpfers"] = {
294826,
},
["Satinumhang des berüchtigten Kämpfers"] = {
294829,
},
["Satinstiefel des berüchtigten Kämpfers"] = {
294832,
},
["Satinfäustlinge des berüchtigten Kämpfers"] = {
294835,
},
["Satinhose des berüchtigten Kämpfers"] = {
294838,
},
["Satingürtel des berüchtigten Kämpfers"] = {
294841,
},
["Satinarmschienen des berüchtigten Kämpfers"] = {
294844,
},
["Instabile Mischung"] = {
461756,
461760,
},
["Irdene Hülle"] = {
294849,
403681,
},
["Unscheinbare Pflanze"] = {
294850,
},
["Verstummer"] = {
294852,
},
["Pflanze aktivieren"] = {
294853,
},
["Gespräch auslösen"] = {
296217,
296299,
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
},
["Fehlfunktionsfunken"] = {
300156,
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
294910,
294919,
294920,
294922,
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
294945,
294946,
295306,
295307,
},
["Gewichtiger Schuss"] = {
294927,
},
["Instabile Manaperle"] = {
294935,
294965,
294979,
295003,
295004,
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
388103,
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
["Quallengelee"] = {
294986,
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
["Azeritüberladen"] = {
295019,
299990,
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
["Hyperkomprimierten Ozean beschwören"] = {
296238,
424067,
424071,
},
["Berührung des Ewigwährenden"] = {
295046,
295048,
295098,
295119,
295129,
295308,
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
295095,
},
["Trank der Schattensicht"] = {
295084,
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
["[DNT] Flower"] = {
295111,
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
["Bedrohung neutralisieren"] = {
295128,
295130,
},
["Klaftervitalität"] = {
295134,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["Überwältigendes Sperrfeuer"] = {
295138,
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
295167,
295221,
},
["Resonanz der Weltader"] = {
295206,
295210,
298628,
299334,
313310,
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
},
["Konstruktionsfenster: Flammenturm 2"] = {
295191,
},
["Konstruktionsfenster: Flammenturm 3"] = {
295192,
},
["Unsterblicher Pakt"] = {
295608,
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
["Essenz der Fokussierungsiris"] = {
295253,
},
["Ertränkende Flut"] = {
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
298094,
299534,
},
["Muschel fallenlassen"] = {
295292,
},
["Reinigungsprotokoll"] = {
295293,
295351,
295363,
299343,
299346,
},
["Videosequenz abbrechen"] = {
295314,
},
["Flamme der Leere"] = {
295318,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["[DNT] Ascension"] = {
295329,
},
["Teleport zu den Scharlachroten Hallen"] = {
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
},
["Müll werfen"] = {
295359,
298485,
298491,
300525,
324127,
324129,
324147,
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
295376,
295377,
295378,
295379,
295380,
299349,
299353,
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
295392,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["Erdschildeinschlag"] = {
295407,
},
["Tückische Gabe"] = {
295408,
295504,
295505,
297572,
},
["Leid"] = {
295413,
350337,
358438,
362194,
},
["Schutz des Seefahrers"] = {
295423,
},
["Ausbrechendes Toxin"] = {
295421,
},
["Teleport: Gol Koval"] = {
295424,
},
["Tintenausbruch"] = {
295448,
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
["Vergängliche Lebenskraft"] = {
295431,
},
["Schraubbotdetektor"] = {
295434,
},
["Harpune einsammeln"] = {
295435,
},
["Geistesbindung"] = {
295498,
295539,
295550,
},
["Phantomschmerz"] = {
296154,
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
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["König des Berges"] = {
295470,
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
["Den Turm erklimmen"] = {
295518,
305167,
320688,
320967,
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
296415,
},
["Schlundtruhe"] = {
295627,
295628,
295629,
295630,
},
["Schild anlegen"] = {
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
["Create Haste Rune Buff Area Trigger"] = {
295663,
},
["3 Waffen wählen"] = {
295665,
},
["N'Zoths brennende Vision"] = {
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
["Pre-Hide UI"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Cancelled Cutscene, Trigger Everything"] = {
295806,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["Corroded Coilbot Visual"] = {
295820,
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
298413,
298421,
305048,
305857,
307167,
307224,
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
299354,
299357,
302352,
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
295869,
295870,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["Eskortwache"] = {
295876,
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
308204,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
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
["Krone der Sturheit"] = {
295997,
308203,
},
["Sturheit"] = {
295998,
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
381248,
417472,
419579,
421644,
426813,
427336,
427345,
427350,
427426,
427526,
427528,
430116,
430213,
431395,
432589,
434061,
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
445780,
447077,
463681,
463697,
1215239,
1225956,
1237719,
1243087,
1252122,
1256030,
1271207,
1282528,
1285748,
1285900,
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
["Regenwetter"] = {
296026,
},
["Kristall wiederaufladen"] = {
296027,
},
["Erobererblitz"] = {
296438,
},
["Archon der Gerechtigkeit"] = {
296441,
},
["Ausrüstung herbeirufen"] = {
296440,
},
["Wächtersphäre"] = {
299542,
},
["Bezwingender Feger"] = {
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
299523,
},
["Kunstwerk der Zeit"] = {
299518,
299519,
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
["Cosmetic - Nightmare Aura"] = {
296093,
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
["Boss Spawn - Sound Only"] = {
296134,
319486,
319958,
319959,
319960,
344970,
},
["Der Quell des Seins"] = {
298305,
298346,
298348,
298349,
299530,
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
296145,
},
["Osmenitvorkommen"] = {
296147,
296149,
},
["Ventilausstoß"] = {
299957,
299960,
299961,
299962,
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
["Circle Test"] = {
296153,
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
["Seltenes Metall (Ersatzteile) - Geschoss 1"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["Beere werfen"] = {
296174,
1255235,
},
["Carry Barrel (Azerite) With Kneeling"] = {
296175,
},
["Carry Azerite With Kneeling"] = {
296180,
},
["Seltenes Metall - Geschoss 1"] = {
296187,
296311,
},
["Carry Bomb Pile With Kneeling"] = {
296188,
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
["Herzensessenz"] = {
296208,
298554,
},
["Wächterbot"] = {
296218,
296219,
296227,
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
299559,
299560,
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
296897,
},
["Brüderliche Hilfe - Start"] = {
296256,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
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
["Verderbte Elementare beschwören"] = {
296283,
296293,
296312,
},
["Knopf beschwören"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["Wutstapel"] = {
296289,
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
298130,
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
["Totem of Concealment Trigger [DNT]"] = {
296370,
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
["Große Teslaspule - Energieleistenaufladung"] = {
296384,
},
["Verschlüsselter Funkempfänger"] = {
296386,
},
["Wegwerffunkgerät"] = {
296387,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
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
411100,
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
["Hydromanten der Blutflossen beschwören"] = {
296425,
},
["Gut aussehen lassen"] = {
296429,
},
["Krabbe beschwören"] = {
296431,
},
["Sicheln"] = {
296436,
},
["Unersättliche Verfolgung"] = {
296452,
403039,
426662,
426663,
},
["In nichts auflösen"] = {
341907,
341918,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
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
313892,
},
["Binäre Wetteränderung"] = {
296486,
296574,
},
["Vermächtnis der Schattenklinge"] = {
313836,
},
["Vermächtnis des Hochlords"] = {
313843,
},
["Vermächtnis des Schlachtenfürsten"] = {
313857,
},
["Vermächtnis des Rächers"] = {
313821,
},
["Vermächtnis des Todesgebieters"] = {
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
["Korallenstruktur"] = {
296534,
296554,
296556,
296569,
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
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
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
["Walhaiexpress"] = {
296594,
305379,
},
["BAWSG-371"] = {
296595,
},
["Generalschlüssel"] = {
296601,
1223075,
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
["Gral erscheint"] = {
296621,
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
360521,
370297,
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
296671,
404819,
404829,
},
["Anzeige verschieben"] = {
296666,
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
["Gewaltentrennung"] = {
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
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
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Giftige Eruption"] = {
1294656,
1294965,
1294968,
},
["Teleport: Spitzengipfel"] = {
296730,
297103,
},
["Geomant heilen"] = {
296749,
},
["Verstandsbrecher"] = {
296756,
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
296854,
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
["Erwählter des Sonnenkönigs"] = {
296779,
},
["Yu'lon beschwören"] = {
296783,
},
["Mechamotorrad Modell W"] = {
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["Aufblasbare Reittierschuhe"] = {
296790,
296863,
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
["Chi-Ji beschwören"] = {
296802,
},
["Schlachtstandarte von Ramkahen"] = {
296804,
296808,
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
["Totenseele"] = {
296835,
},
["Bequemes Reitgeschirr"] = {
296837,
299293,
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
},
["Fanatisches Urteil"] = {
296850,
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
["Überspringendes Azerit"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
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
},
["Verwüstet"] = {
297012,
313985,
1299405,
1304948,
},
["Seelenecho"] = {
297025,
297026,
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
},
["FastenEvaluationsSystem mit TischMahlzeiten und Appetitlichen Heißen Leckereien"] = {
297105,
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
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["Elfenbeinstatue"] = {
297060,
},
["Slens Elixier"] = {
297067,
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
297075,
297077,
},
["Mech-Dowels \"Big Mech\""] = {
297078,
297079,
},
["Backportoffel"] = {
297081,
297082,
},
["Frikadelle à la Abgrund"] = {
297084,
297085,
},
["Bil'Tong"] = {
297087,
297088,
},
["Sattelfallschirm"] = {
297090,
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
297120,
297122,
298182,
298183,
298273,
298277,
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
297191,
},
["Verlorener Verstand"] = {
297176,
302896,
316864,
316865,
319927,
322092,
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
["Explosive Einäscherung"] = {
297202,
313271,
},
["Treulose binden"] = {
297207,
297211,
297214,
297221,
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
["Tidenwoge"] = {
297594,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Dunkler Kuss"] = {
297236,
},
["Regenerative Koralle"] = {
297238,
302836,
302844,
302851,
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
["Push Conversation"] = {
297317,
},
["Fanatische Aufwallung"] = {
297319,
297320,
297323,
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
297546,
297547,
298184,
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
467233,
467286,
467287,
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
297542,
297544,
298185,
310530,
316007,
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
297466,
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
390530,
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
297579,
},
["Mechagnomstatus"] = {
297581,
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
303121,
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
["Leichtlaufhufplatten"] = {
297729,
301412,
},
["Raketenrucksack des Rostbolzens"] = {
297735,
},
["Wasserschreiter des Anglers"] = {
297744,
297871,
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
["Schmelzschrottschuss"] = {
297855,
},
["Schrottkanone beschwören"] = {
297856,
},
["Schrottblitz"] = {
297858,
},
["Adrenalinschub"] = {
297863,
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
},
["Verfluchtes Herz"] = {
297898,
297900,
342239,
343416,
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
},
["Erlasse beschwören"] = {
297960,
},
["Wahnsinnsverseuchung"] = {
297962,
},
["Kyrianereskorte beschwören"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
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
297994,
},
["Verheerendes Zerschlagen"] = {
297990,
297992,
},
["Bündnis der Vielseitigkeit"] = {
297991,
},
["Bündnis der Meisterschaft"] = {
298001,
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
["Bündnis des kritischen Trefferwerts"] = {
298010,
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
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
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
299411,
},
["Prächtige Kraft"] = {
298072,
},
["Tröpfelndes Sekret"] = {
298077,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Shaw beschwören"] = {
298089,
},
["Form Ranks Hidden Safe Aura"] = {
298090,
},
["Aufrechterhalten der Beschwörungen abbrechen"] = {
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
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["Umbralschlitzer"] = {
427022,
427102,
},
["Bunny Kill"] = {
298108,
},
["Wurfspeer"] = {
298110,
298113,
298114,
},
["Gezeitenkugel"] = {
298111,
298116,
},
["Blitzkugeln"] = {
298132,
},
["Eingeschleimt"] = {
298125,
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
374206,
374207,
},
["Schlachtkiste"] = {
298137,
},
["Rostbolzenwiderstandsinsigne"] = {
298138,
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
},
["Zin'anthide"] = {
298142,
298144,
},
["Ping Squirt Bot"] = {
298145,
298216,
},
["Überlegener Kampftrank der Beweglichkeit"] = {
298729,
298730,
},
["Überlegener Kampftrank der Intelligenz"] = {
298741,
298742,
},
["Überlegener Kampftrank der Ausdauer"] = {
298747,
298748,
},
["Überlegener Kampftrank der Stärke"] = {
298750,
298751,
},
["Überlegener Stahlhauttrank"] = {
298734,
298735,
},
["Trank der Rekonstitution"] = {
298737,
298738,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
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
298203,
},
["Kampfbereich"] = {
298195,
354030,
},
["Murlocs, lauft!"] = {
298206,
},
["Mit Karten bedeckt"] = {
298211,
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
298726,
298727,
},
["Visionseinfrierungseffekt"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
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
305604,
347989,
},
["Trank der festen Entschlossenheit"] = {
298744,
298745,
},
["Geladener Speer"] = {
298320,
328466,
298422,
301078,
321009,
321088,
322137,
324663,
328462,
328463,
333887,
334207,
342652,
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
299372,
299374,
300120,
303399,
303412,
},
["Biolumineszentes Licht"] = {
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
["Send Event - Group Splits Up"] = {
298374,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Dunkles Frönen"] = {
298394,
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
["Ei zerschlagen"] = {
298426,
},
["Amniotische Spritzer"] = {
298465,
305246,
},
["Brillanz des Maschinisten"] = {
300693,
300718,
300761,
300762,
300769,
},
["Ozeanische Wiederherstellung"] = {
298437,
298512,
300786,
},
["Kraftmultiplikator"] = {
300690,
300691,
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
298455,
298456,
298457,
},
["Von Tüftlermeister Oberfunks beschützt"] = {
298454,
},
["Gazlowes Luftangriff"] = {
298460,
},
["[DNT] Arcane State"] = {
298470,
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
["[DNT] Ping Kalec 4"] = {
298507,
},
["Ewige Erschöpfung"] = {
298508,
298509,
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
["Macht des Weltenspalters"] = {
298568,
},
["Uralten Schutz aufladen"] = {
298567,
},
["Ausgelaugte Seele"] = {
298569,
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
299414,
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
1270723,
},
["Zharessas böser Blick"] = {
298599,
299413,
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
436186,
436193,
436194,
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
["Erholsame Flut"] = {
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
["Megatazer"] = {
304465,
},
["[DNT] Skeleton Break"] = {
298720,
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
385971,
385974,
386544,
387691,
396817,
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
298842,
298843,
},
["Großes Fläschchen der unendlichen Tiefe"] = {
298846,
298847,
},
["Großes Fläschchen des weiten Horizonts"] = {
298850,
298851,
},
["Großes Fläschchen des Tiefensogs"] = {
298853,
298854,
},
["Peitschende Tentakel"] = {
298857,
312258,
},
["Großer mystischer Kessel"] = {
298860,
298862,
298863,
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
298963,
},
["Temp Scene (DNT)"] = {
298896,
},
["Starthilfe"] = {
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
},
["Winde des Widerstands"] = {
298910,
},
["Geschmolzener Schock"] = {
298911,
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
["Elektromagnetische Widerstände"] = {
298950,
},
["Einhüllende Brise"] = {
298951,
},
["Tierische Raserei"] = {
298954,
},
["Ätzende Eruption"] = {
358058,
358059,
358060,
373927,
395363,
449033,
449034,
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
["Osmenitbeinschützer"] = {
298998,
},
["Osmenitgürtung"] = {
299001,
},
["Abyssische synthetische Augengläser"] = {
299004,
},
["Abyssische zahnradgetriebene Schutzbrille"] = {
299007,
},
["Abyssische bionische Zweistärkenbrille"] = {
299010,
},
["Abyssische orthogonale Optik"] = {
299013,
},
["Leviathanaugenring"] = {
299016,
},
["Sedimentlederstiefel"] = {
299019,
},
["Sedimentledergamaschen"] = {
299022,
},
["Klippenschuppenstiefel"] = {
299025,
},
["Klippenschuppenbeinschützer"] = {
299028,
},
["Vergoldete Seetuchhandschuhe"] = {
299031,
},
["Vergoldete Seetuchbundhosen"] = {
299034,
},
["Vollgas"] = {
299037,
299043,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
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
299054,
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
1234073,
},
["Territoriale Kontrolle"] = {
299090,
},
["Flug nach Revendreth"] = {
299092,
344599,
},
["Zitterstachelklacker"] = {
299100,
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
["Anim Replacement - Gnome Bar"] = {
299136,
},
["Datenbanken scannen"] = {
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["Immun"] = {
1310611,
},
["Unnatürliche Kraft"] = {
299150,
299151,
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
},
["Sandschlag"] = {
299169,
},
["Gelées kombinieren"] = {
299176,
299177,
},
["Vision von N'Zoth"] = {
306114,
307237,
307254,
308880,
318448,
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
299197,
},
["Schmetterklinge"] = {
299192,
},
["Macht des Nebels"] = {
299196,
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
299211,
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
302161,
302266,
302267,
},
["Gehorcht!"] = {
299251,
},
["Marsch!"] = {
299252,
305387,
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
302731,
302732,
302778,
302780,
302864,
302910,
302982,
302983,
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
["Fog Cloud [DNT]"] = {
299390,
},
["Ruf des Feuers"] = {
378255,
},
["Ruf des Blitzes"] = {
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
["Flammenlanze"] = {
299419,
},
["Sprung aus dem Rauch"] = {
299420,
},
["Elektrisches Gleiten aus dem Rauch"] = {
299422,
},
["Wütendes Stampfen"] = {
299434,
299806,
299807,
440448,
1290643,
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
["[DNT] Despawn Stalker"] = {
299446,
},
["Erdbebenaufwertungen"] = {
299454,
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
["Arkane Klingen"] = {
299468,
299470,
},
["Reißender Schlitzer"] = {
299474,
},
["K.A.P.0.T.T."] = {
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
["Arcane Beam A to B [DNT]"] = {
299567,
},
["Schriftrolle überbordender Macht"] = {
299569,
299576,
299577,
299589,
299693,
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
["Vertrag: Ankoaner"] = {
299666,
299667,
},
["Vertrag: Die Entfesselten"] = {
299669,
299670,
},
["Wässrige Nahrung"] = {
299663,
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
["Tiefer Stich"] = {
299750,
},
["Hakenspeer"] = {
299751,
299799,
},
["Tiefenpirscheraura"] = {
299754,
304212,
},
["Wellentanz"] = {
299756,
304225,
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
["Wolfsverwandlung"] = {
299823,
},
["Netz fallen lassen"] = {
299827,
},
["Gletscherausbruch"] = {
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
["Klarheit der Erhabenen"] = {
299849,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
},
["Xuen beschwören"] = {
299852,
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
304342,
304343,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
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
["Ausruhen anwenden"] = {
299902,
344344,
384058,
1283251,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["Frenetischer Ansturm"] = {
299914,
299915,
299917,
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
307904,
307907,
333172,
333174,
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
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Säurewiderstand"] = {
304105,
},
["Harpyie beschwören"] = {
300026,
300035,
300821,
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
["Ausstoß"] = {
362174,
1230581,
1230592,
},
["Kriegsbanner der Allianz"] = {
300922,
},
["Kee-Las Unterstützung"] = {
300107,
},
["Kriegsstandarte der Allianz"] = {
300314,
},
["Animafluss"] = {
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
["Übertaktendes Bitband"] = {
301886,
},
["Schützendes Bitband"] = {
301884,
},
["Trogghelm 4 (Brille)"] = {
300130,
},
["Seherstein"] = {
300135,
300328,
},
["Eiausbruch"] = {
300137,
},
["Mechanokrabblergeschützturm"] = {
300138,
},
["Kriegsstandarte der Horde"] = {
300925,
},
["Kriegsbanner der Horde"] = {
300923,
},
["Gezeitenhengst"] = {
300152,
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
},
["Mikrobot XD"] = {
300270,
},
["Perfekt eingestelltes Differential"] = {
300271,
},
["Antigravitationsrucksack"] = {
300272,
303841,
},
["Taschengeschütz des Rostbolzens"] = {
300273,
302843,
},
["Nerv-o-Tron-Bande"] = {
300274,
302883,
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
["Kampfschwächungen aufräumen"] = {
300376,
},
["Azurwolkenschwinge reiten"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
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
360561,
360562,
360858,
364488,
364493,
364942,
364943,
1270704,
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
["Verderbtes Herz reinigen"] = {
300437,
},
["Geringe Bewegungsgeschwindigkeit+"] = {
300438,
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
318389,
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
403549,
403727,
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
["Gedankenschnitzer"] = {
300526,
300529,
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
300546,
},
["Eisiges Sperrfeuer"] = {
300552,
300553,
300554,
300555,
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
["Aschenwind besiegt"] = {
300585,
},
["Annäherung: Brutstätte"] = {
300586,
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
300653,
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
["Shandris Mondfeder beschwören"] = {
300632,
301420,
},
["Shandris Mondfeder ist in der Nähe"] = {
300633,
301415,
},
["Alpträume sammeln"] = {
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
["Widerstandsfähige Seele"] = {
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
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["Trank der ungezügelten Wut"] = {
300749,
300750,
},
["Laserhasen beschwören"] = {
300716,
315359,
},
["Septischer Boden"] = {
300719,
},
["Strahl des wirbelnden Zapp-o-Mat"] = {
300721,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["Kee-La-Wächter beschwören"] = {
300727,
},
["Gesättigte Guillotine"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["Elektrischer Aufstieg"] = {
300740,
},
["Trank der wilden Heilung"] = {
300752,
300753,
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
347976,
},
["Schleimwelle"] = {
300774,
300777,
300787,
324506,
324511,
324513,
324740,
326243,
332865,
333420,
333421,
333422,
448506,
448570,
453036,
453037,
453068,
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
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["Wirbelnde Fluten"] = {
300806,
},
["Mystisches Bollwerk"] = {
300814,
},
["Flux - Beschweren"] = {
300815,
},
["Harpyie schnappt Horde"] = {
300819,
},
["Hochgeborenenkompendium der Zerschlagung"] = {
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["Kill Credit: Major Interact"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["Gefangener Spritzbot"] = {
300838,
},
["Flüssiges Gefängnis"] = {
300842,
},
["Leerenrückstände"] = {
300847,
329577,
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
300853,
300865,
300910,
},
["Cover Spell - Trigger Explosives"] = {
300854,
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
["Spritzbotwegtimer"] = {
300886,
300950,
},
["Kapsel der Aqir"] = {
300887,
},
["[DNT] Knockback"] = {
300890,
316366,
397451,
449122,
452330,
1222792,
1237239,
1289972,
1308204,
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
["5% Fortschritt - Rostbolzenwiderstand"] = {
300936,
},
["Schrottbot beschwören"] = {
300937,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["Was ist in der Kiste?"] = {
300942,
},
["Entzückt"] = {
300947,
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
["Geniale Manabatterie"] = {
300970,
300971,
300989,
307216,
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
},
["Funkenschock"] = {
301002,
301004,
301005,
},
["Dunkles Sekret"] = {
323461,
},
["OOX-35/MG"] = {
302102,
302148,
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
},
["Schwarzer Biss"] = {
301121,
},
["Leerenblase"] = {
1234321,
1256022,
1256043,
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
["Schimpfen"] = {
301160,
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
301244,
303126,
304409,
},
["Stromleitungen"] = {
301171,
301172,
301173,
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
["Play Scene - Waterfall Ship"] = {
301198,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Abyssischer Heiltrank"] = {
301310,
301311,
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
["Meeresbrisensatteldecke"] = {
301378,
301403,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Sedimentlederblase"] = {
301405,
},
["Erlass: Leistungswiederholung"] = {
301408,
},
["Zischende Zahnräder"] = {
301418,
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
322736,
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
301654,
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
["Shandris freigeben"] = {
301577,
},
["Spiritueller Heiltrank"] = {
301578,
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
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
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
["~Charge to Dest"] = {
301664,
},
["Naturschlag"] = {
301666,
301668,
383397,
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
},
["Seelenketten"] = {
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
332723,
332725,
332735,
332747,
},
["Leerentanz"] = {
301819,
301847,
},
["Beitrag: Ressourcenwert (60%)"] = {
301824,
},
["Silivaz' Berührung"] = {
301825,
},
["'Auf sie!' spammen"] = {
301827,
},
["Pashmars Berührung"] = {
301829,
},
["Es reicht"] = {
301831,
},
["Fanatischer Eifer"] = {
314383,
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
["Musikauswahl: Gnomeregan"] = {
301878,
},
["Flächenrückstoß"] = {
301880,
316883,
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
302090,
302099,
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
307095,
},
["Gezeitenstein aufräumen"] = {
302002,
},
["Sedimentleder"] = {
302007,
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
302016,
},
["Wiederaufbau versuchen"] = {
302017,
302018,
},
["Mit Janius sprechen"] = {
302020,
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
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304766,
304768,
304770,
304771,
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
302088,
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
468218,
469739,
469741,
469885,
469887,
471189,
473787,
1226497,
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
1257710,
1265791,
1266224,
1269327,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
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
1294918,
1295255,
1318852,
1319068,
1319275,
},
["Unter der fliegenden Unterdrückungseinheit JK-8"] = {
302111,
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
["Blackmane Supercharged Cosmetic State"] = {
302149,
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
["[DNT] Halls of Origination Image"] = {
302172,
},
["Seltsamer Schleim"] = {
302179,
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
["Hochgeborenenkompendium des mystischen Bollwerks"] = {
302190,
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
["OOX-Bomber/MG - Player (Reverse Cast)"] = {
302218,
},
["Zauberbenutzeroberfläche für Norbit beschwören"] = {
302220,
},
["Entziehende Wurzeln"] = {
302251,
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
},
["Zorn der Königin"] = {
302284,
336006,
440188,
},
["Wirbelkapper"] = {
302288,
},
["Usha Eyegouge Conversation"] = {
302290,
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
302311,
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
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Tiefseepanzer"] = {
302350,
302568,
},
["[UNUSED]Tampering Deterrent Field"] = {
302351,
},
["Pedal to the Metal VO Dummy"] = {
302353,
},
["Burnout VO Dummy"] = {
302354,
302600,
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
["Azerothmini: Izira Getriebeschwur"] = {
302389,
302506,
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
},
["Azerothmini: Schraubbot"] = {
302405,
303145,
},
["Augenlose Sicht"] = {
302406,
328230,
},
["Azerothmini: Rohtrogg"] = {
302407,
302551,
},
["Präsentationssockel für Azerothmini: Mechagon"] = {
302408,
},
["Rohtroggkleidung (Mini)"] = {
302409,
},
["Arkanes Abbild"] = {
401648,
1228033,
1228034,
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
["Azerothmini: Oberfunks"] = {
302416,
302557,
},
["Azerothmini: Gazlowe"] = {
302422,
302518,
},
["Azerothmini: JK-8"] = {
302423,
302559,
},
["Azerothmini: König Mechagon"] = {
302424,
302572,
},
["Azerothmini: Erazmin"] = {
302425,
302519,
},
["Azerothmini: Cork Schutzgart"] = {
302426,
302574,
},
["Jägerkillerkanone (Mini)"] = {
302427,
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
},
["Eispfad"] = {
302452,
302453,
302522,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Azerothmini - Sofortiger Tod"] = {
302464,
},
["Phantomfleischwunde"] = {
302474,
},
["Quasifacettierter Scanner"] = {
302485,
305256,
},
["Zivilisten beschwören"] = {
302479,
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
["Aufkommender Schlachtfeldzorn"] = {
302499,
},
["Azerothmini: Naeno Megarumms"] = {
302505,
302576,
},
["Letzter Stich"] = {
302507,
441485,
441489,
443487,
450697,
},
["Trogg Defeated Conversation"] = {
302510,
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
["Mampfkampftrophäe des Braufests"] = {
302723,
302750,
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
["Biss des Leviathans"] = {
302763,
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
["Der Gravitation trotzen"] = {
302771,
1239219,
},
["Leuchtende Algen"] = {
302775,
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
},
["Taoshi ist in der Nähe"] = {
302854,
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
1255417,
},
["Azerothmini: Sapphronetta"] = {
302891,
302894,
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
["Brewfest - Alliance - Tapping Of The Keg - Event Starting - SOUND"] = {
303004,
},
["Arkanes Herz"] = {
303211,
},
["Loyal bis zum Ende"] = {
303250,
303365,
},
["Wogende Fluten"] = {
303388,
},
["Brewfest - Alliance -InvasionEvent - EventStart - SOUND"] = {
303010,
},
["Heranzoomen"] = {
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
["Placeholder [DNT]"] = {
303029,
303031,
303032,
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
["Crackling Orb Cosmetics"] = {
303079,
},
["Jump Behind (DNT)"] = {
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
["Skalarer Strahl"] = {
303097,
},
["Azeroth Mini - Response Combat Ping"] = {
303098,
},
["Abbruchpfeil für Azerothmini"] = {
303107,
},
["Cole Aura - Phase 2 (DNT)"] = {
303108,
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
305313,
305314,
305315,
305331,
},
["Azerothmini - Kampf - Kampf vorüber"] = {
303136,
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
303170,
},
["Azerothmini - Eichhörnchen"] = {
303164,
},
["Azerothmini: Gorillabot"] = {
303171,
303173,
},
["~Azeroth Mini - Cleanup~"] = {
303174,
},
["Schockverbindung"] = {
303184,
304856,
305692,
305693,
470202,
},
["Segen der Tiefen"] = {
1276572,
},
["In Formation"] = {
303188,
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
},
["Zorn des Gezeitenlords"] = {
303260,
399069,
},
["Flag Flight Point - Alliance"] = {
303261,
},
["Beschwören: Todeswarg"] = {
303263,
},
["Flag Flight Point - Horde"] = {
303271,
},
["Vision des Untergangs"] = {
303431,
},
["Feuerballläuterung"] = {
303281,
},
["Beute der Jägerin"] = {
303298,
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
["Andenken verleihen"] = {
303317,
304950,
304994,
304995,
307687,
},
["Plopp!"] = {
1258150,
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
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Spawn SOUND [DNT]"] = {
303335,
},
["[DNT] N'Zoth Whispers"] = {
303338,
303434,
304833,
},
["Piekfein"] = {
338348,
373765,
},
["Bioelektrische Ladung"] = {
303580,
},
["Schatz der Meere"] = {
303355,
},
["Deliriumraserei"] = {
303584,
},
["Pfeife des Flugmeisters verbessern: Nazjatar"] = {
303357,
},
["[DNT] Aviana Wind  Missile"] = {
303359,
},
["[DNT] Aviana Wind Missile"] = {
303360,
},
["Zitterlanze"] = {
371853,
371855,
371856,
371857,
371862,
376306,
},
["Dornenschuss"] = {
303364,
1266090,
},
["Elektrifizierter Spritzer"] = {
303446,
},
["Entfesselte Ladung"] = {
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
["Ritual Complete - Burst (DNT)"] = {
303429,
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
["Kenntnis des Fliegens"] = {
303466,
},
["Wekemara World Boss - Player Tester"] = {
303477,
303479,
},
["Schläger unterjochen"] = {
303481,
},
["Blut von N'Zoth"] = {
303483,
307559,
},
["Water Lightning Visual"] = {
303486,
},
["Zankfetts Röster"] = {
303489,
303490,
303769,
},
["Water Channel Visual"] = {
303494,
},
["Felsvernichtung"] = {
303497,
},
["Blutrünstige Koralle"] = {
303520,
444434,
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
["[DNT]Summon: Tier 1 Stalker"] = {
303527,
},
["Azsharas Begabung"] = {
303531,
303534,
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
["Tracking Quest Complete - Weapon - Last Weapon"] = {
303544,
},
["Beruhigende Strömungen"] = {
303546,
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
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Giftlanze"] = {
1295790,
1295799,
1295800,
},
["Klingenkoralle"] = {
303565,
303568,
303570,
303572,
},
["Beschwören: Schreckensspinne"] = {
303578,
303751,
},
["Blutige Rückstände"] = {
303597,
303682,
},
["Kritische Hauptplatine"] = {
303590,
305340,
306402,
306403,
},
["Schnelle Hauptplatine"] = {
303592,
305341,
306404,
306405,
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
313417,
313438,
314717,
},
["Ritual des Mondes"] = {
303602,
303721,
},
["Kraftstangenwaffe"] = {
303605,
303606,
},
["Verweilende Seele"] = {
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
["Sturmverstärkte Klingen"] = {
303677,
},
["Ermächtigte Beschwörung"] = {
303681,
},
["[DNT] Statue Effect"] = {
303683,
},
["Auffüllen..."] = {
452896,
452898,
},
["Knisternder Tornado"] = {
303690,
303694,
},
["[DNT] Awaken"] = {
303691,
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
303723,
303724,
},
["Feuerwerksschuss"] = {
303720,
},
["Läuternde Vernichtung"] = {
303736,
303742,
303755,
303757,
},
["Schlangenfahrzeug"] = {
303730,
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
388886,
},
["Läutererbefreiung"] = {
303839,
},
["Alchemisches Heilgebräu"] = {
303851,
},
["Ring der verfluchten Liebenden"] = {
303855,
304923,
304943,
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
["Flag Tracking Quest [DNT]"] = {
303884,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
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
},
["Keine EP/Beute"] = {
303887,
},
["Arcane Wall [DNT]"] = {
303896,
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
["Geschmiert"] = {
303924,
},
["Klingen des Sturms"] = {
303935,
},
["Betörender Einfluss"] = {
303943,
},
["Mechaperfektionsturbo"] = {
303947,
},
["Mechaspinne"] = {
303948,
},
["[DNT] Conversation - Statue Moved"] = {
303959,
},
["[DNT] Conversation - Tile Pressed"] = {
303960,
},
["Eiplatzierung"] = {
305329,
},
["Verlust geistiger Gesundheit"] = {
303964,
314365,
314366,
},
["Heranwachsender Zoatroid"] = {
305322,
305338,
},
["Lebensquallität"] = {
305346,
},
["Rückkehr zum Eingang"] = {
303967,
},
["M.C., behämmert"] = {
303968,
},
["Luftkissenfahrzeug lackieren"] = {
303991,
},
["Azeroth Mini - Cogstar Visual"] = {
303996,
},
["Azeroth Mini - Cogstar Effect"] = {
303999,
},
["Azerothmini - Wissenschaft"] = {
304001,
304003,
304004,
},
["Exit Macaw Check"] = {
304024,
},
["Glyphe 'Finstere Tiefe'"] = {
304028,
},
["Glyphe 'Dampfende Wut'"] = {
304031,
},
["Glyphe 'Kältewellen'"] = {
304034,
},
["Glyphe 'Killerbienen'"] = {
304039,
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
},
["Stolz entziehen"] = {
304087,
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
["Vernichtungsleuchtfeuer"] = {
304106,
},
["Rostige Schrottteile"] = {
304113,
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
["Naga Centaur/Council Reuseable Spell 07"] = {
304135,
},
["Naga Centaur/Council Reuseable Spell 08"] = {
304136,
},
["Drustvar Dungeon On Path Failing Check"] = {
304138,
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
["Revendreth Reuseable Spell 02"] = {
304145,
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
},
["Realität verfälschen"] = {
304241,
},
["[DNT] Clear Quest Highlight"] = {
304250,
},
["Saurfangs wachsames Auge"] = {
304252,
},
["Cosmetic Flare"] = {
304257,
432189,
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
["Stab zeigen"] = {
304299,
},
["Teleport in den Tempel der Jadeschlange"] = {
304304,
},
["Plattenstiefel des unheimlichen Kämpfers"] = {
304307,
},
["Plattenstulpen des unheimlichen Kämpfers"] = {
304308,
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
},
["[DNT] Exit Teleport"] = {
304313,
469299,
},
["Schild des unheimlichen Kämpfers"] = {
304314,
},
["Plattentaillenschutz des unheimlichen Kämpfers"] = {
304315,
},
["Plattenarmschützer des unheimlichen Kämpfers"] = {
304317,
},
["Entersäbel des unheimlichen Kämpfers"] = {
304318,
},
["Deckstampfer des unheimlichen Kämpfers"] = {
304320,
},
["Zauberklinge des unheimlichen Kämpfers"] = {
304322,
},
["Zorn des unheimlichen Kämpfers"] = {
304323,
},
["Stangenwaffe des unheimlichen Kämpfers"] = {
304324,
},
["Leerenkanal ausgerichtet"] = {
304326,
},
["Polaritätsänderung"] = {
304356,
304357,
},
["Ätzende Dämpfe"] = {
304359,
},
["Check"] = {
304378,
},
["Schattenspaltung"] = {
304382,
304384,
304391,
342133,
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
["Teleport: Klingenhügel"] = {
304399,
305209,
},
["Gletschersperrfeuer"] = {
1239736,
1239743,
1241412,
},
["Mechanoider Löwe"] = {
304405,
},
["Prätor"] = {
304411,
},
["Ledertreter des unheimlichen Kämpfers"] = {
304412,
},
["Lederstulpen des unheimlichen Kämpfers"] = {
304415,
},
["Ledergamaschen des unheimlichen Kämpfers"] = {
304418,
},
["Ledertaillenschutz des unheimlichen Kämpfers"] = {
304421,
},
["Lederarmschützer des unheimlichen Kämpfers"] = {
304424,
},
["Kettentreter des unheimlichen Kämpfers"] = {
304427,
},
["Kettenstulpen des unheimlichen Kämpfers"] = {
304430,
},
["Kettengamaschen des unheimlichen Kämpfers"] = {
304433,
},
["Kettentaillenschutz des unheimlichen Kämpfers"] = {
304436,
},
["Kettenarmschützer des unheimlichen Kämpfers"] = {
304439,
},
["Bogen des unheimlichen Kämpfers"] = {
304442,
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
457451,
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
1243815,
1288035,
},
["Tangbefestigung"] = {
304535,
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
["Waterwall Reaction [DNT]"] = {
304506,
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
["Satinumhang des unheimlichen Kämpfers"] = {
304565,
},
["Satinstiefel des unheimlichen Kämpfers"] = {
304568,
},
["Satinfäustlinge des unheimlichen Kämpfers"] = {
304571,
},
["Satinhose des unheimlichen Kämpfers"] = {
304574,
},
["Satingürtel des unheimlichen Kämpfers"] = {
304577,
},
["Satinarmschienen des unheimlichen Kämpfers"] = {
304580,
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
["Fluch der Gezeiten: Dunkles Wasser"] = {
304614,
},
["Rückstoß in die Sicherheit"] = {
304626,
},
["Disziplin der Meeresklinge"] = {
304627,
},
["Schlammwickel"] = {
304661,
},
["Erste Tagebuchseite"] = {
304669,
304674,
},
["[DNT] Ping - Rajani Guards Reset"] = {
304671,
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
},
["Blood Magic Visual"] = {
304686,
},
["Zweite Tagebuchseite"] = {
304691,
},
["Erste und zweite Tagebuchseite"] = {
304694,
},
["Muschelstoß"] = {
304698,
},
["Abyssisches Wissen"] = {
304700,
316286,
},
["Klingenpanzer"] = {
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
304712,
},
["Stiche entfernen"] = {
304713,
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
["Beute hochwürgen"] = {
304737,
},
["Segen des Magierjägers"] = {
304739,
305458,
305460,
310549,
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
["Seesteinschmettern"] = {
304796,
},
["Notfallschädeldefibrillation"] = {
304815,
304816,
317864,
317865,
472161,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Reaktion erzwingen 2"] = {
304837,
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
},
["Schlundsuchergeschirr"] = {
304915,
304916,
304918,
},
["Azshara Cosmetic Phase"] = {
304926,
305462,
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
337878,
356825,
},
["Trinkt..."] = {
304944,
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
337881,
355696,
},
["Göttlicher Glockenschlag"] = {
312952,
326011,
375609,
1248644,
1248646,
1248659,
},
["Ersetzen"] = {
304972,
471222,
},
["Schreie der Leere"] = {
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
["Frosthäcksler"] = {
305119,
},
["Trägt eine Vase"] = {
305001,
},
["Hämatomprügel"] = {
305008,
321928,
},
["Hämatom"] = {
305009,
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
["Wahnsinn: Trugbilder"] = {
305189,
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
305461,
305495,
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
["Nekrotisches Geschoss"] = {
305573,
},
["Myskia beschwören"] = {
305574,
},
["Ritualfeld"] = {
1307919,
},
["Leerenkugel beschwören"] = {
305579,
312603,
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
["Zur Ungezähmten Küste reisen"] = {
305598,
},
["Schlusspunkt"] = {
305600,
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
313269,
325345,
},
["Größenänderertreffer"] = {
305721,
305724,
305742,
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
348782,
348783,
351068,
},
["Loyalist Override Aura [DNT]"] = {
305763,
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
["Rauchen"] = {
305788,
436634,
},
["Auf Yak aufsitzen"] = {
305789,
305928,
306306,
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
305825,
305828,
305829,
305854,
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
["Sturmstahlvernichter des unheimlichen Kämpfers"] = {
305860,
},
["Diskombobulator des unheimlichen Kämpfers"] = {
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
370678,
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
},
["[DNT] Death Effect"] = {
305939,
},
["Geätztes Gefäß des unheimlichen Kämpfers"] = {
305952,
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
["Ping Dredgers"] = {
305983,
},
["Zurechtweisung der Anklägerin"] = {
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
367111,
367175,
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
["Sündenstein vorlesen"] = {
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
},
["Leichenlaufeffekt"] = {
306124,
},
["Aspiranteneskorte"] = {
306130,
},
["Panzeranzug X-52"] = {
307174,
313293,
313300,
313421,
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
["Träger des verlorenen Verstands"] = {
306186,
},
["[DNT] Credit - Power Crystal"] = {
306189,
},
["Schmerzerfülltes Heulen"] = {
306199,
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
["Instabilitätskontakt"] = {
306279,
},
["Lightning Bolt (DNT)"] = {
306285,
},
["~Teleport to Accuser Flying in Cathedral"] = {
306286,
},
["Verbotenes Ritual"] = {
440306,
440324,
440326,
440606,
440680,
440754,
440913,
440914,
442239,
454778,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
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
312367,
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
320582,
},
["Ping: Huntmaster Banefist"] = {
306320,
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
["Desorientiertes Animat beschwören"] = {
306422,
306518,
306561,
},
["[DNT] Start Conversation"] = {
306425,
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
},
["Mitglied des Bastionspakts"] = {
306451,
},
["Verfiddelndes Elixier"] = {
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
310173,
},
["Spektraler Spurt"] = {
306533,
306536,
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
["[DNT] Web Spinning"] = {
306547,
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
306641,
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
["Viskoses Öl tragen"] = {
306636,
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
["Leerenlache"] = {
306643,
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
306662,
319811,
358189,
358190,
358192,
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
["Brennender Kataklysmus"] = {
306948,
306949,
306956,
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
313138,
},
["Gewaltige Sense"] = {
306772,
},
["Verrottende Verderbnis"] = {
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
["Gespräch mit der Anklägerin"] = {
306826,
},
["Elysischer Erlass"] = {
312941,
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
["Geschenk der Leere"] = {
306878,
306981,
306983,
306996,
},
["Slug Jump"] = {
306879,
},
["Beschwörungsritual aufrechterhalten"] = {
306880,
},
["Animasammler"] = {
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
["Giftiger Panzer"] = {
306931,
},
["Entropischer Panzer"] = {
306933,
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
316197,
},
["Geschenk der Leere (Spielercharakter-Fahrzeugprotokoll aufrechterhalten)"] = {
306980,
},
["Eruption der Manie"] = {
316224,
},
["Adaptive Membran"] = {
306988,
306990,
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
["Todeswargstatue"] = {
307009,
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
["Regenerative Masse"] = {
307058,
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
},
["Macht des Auserwählten"] = {
307116,
307141,
316009,
},
["Schwimmer"] = {
307078,
},
["Ewiger Kessel"] = {
307150,
},
["9.0 Professions - REUSE"] = {
307088,
307090,
307091,
},
["Trank der Spektralbeweglichkeit"] = {
307093,
},
["Trank der verhärteten Schatten"] = {
307094,
},
["Trank der Spektralintelligenz"] = {
307096,
},
["Trank der Spektralausdauer"] = {
307097,
},
["Trank der Spektralstärke"] = {
307098,
},
["Steinpirscher erwecken"] = {
307099,
307226,
},
["Spirituelles Gegengift"] = {
307100,
},
["Spektralfläschchen der Macht"] = {
307101,
},
["Spektralfläschchen der Ausdauer"] = {
307103,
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
},
["Einbalsamieröl"] = {
307119,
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
313618,
313619,
317344,
317348,
317356,
317484,
},
["N'Zoths Geheimnisse lernen"] = {
307132,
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
["Spiritueller Alchemiestein"] = {
307200,
},
["Auslöser für Versagen des Schwarmbewusstseins"] = {
307204,
},
["Zwielichtdezimierer"] = {
310225,
310237,
310238,
},
["Ausschwärmen der Bosse verhindern fehlgeschlagen"] = {
307210,
},
["Stack Bosses Failure Prevention Dummy"] = {
307215,
},
["General Draven Trigger 002"] = {
307229,
},
["General Draven Trigger 003"] = {
307230,
},
["Widerhallende Leere"] = {
307236,
1225878,
1225879,
},
["Leerenecho"] = {
1239409,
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
449833,
},
["Wahnsinn: Blutrünstig"] = {
307257,
311344,
},
["Angst im Dunkeln"] = {
307261,
430823,
},
["Schrecklicher Blutsturz"] = {
307270,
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
["Calia sichtbar"] = {
307298,
},
["Auge rausziehen abgeschlossen"] = {
307300,
},
["Waldläuferereignis"] = {
307302,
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
324199,
350544,
357080,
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
["Stonehead Pickup + Hold (Reverse Cast)"] = {
307324,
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
["Lasst mich frei (draußen)"] = {
307347,
307348,
343293,
},
["Gespräch: Gegendarstellung des Vorarbeiters"] = {
307353,
307360,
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
["Cosmetic - ChannelCastOmni Breakable (Anima Orb)"] = {
307379,
},
["Trank des ermächtigten Exorzismus"] = {
307381,
},
["Trank des Phantomfeuers"] = {
307382,
},
["Trank des göttlichen Erwachens"] = {
307383,
},
["Trank der tödlichen Fixierung"] = {
307384,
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
310315,
311268,
},
["Signal bricht ab!"] = {
307398,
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
312950,
},
["Illusionäre Projektion"] = {
307445,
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
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Fangen - Einschlag"] = {
307643,
},
["Weisheit und Wut"] = {
307647,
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
["Archonfragment - Explosion"] = {
307829,
345647,
},
["Diener von N'Zoth"] = {
316587,
},
["Tanzen untersagt"] = {
307833,
},
["EotJ: Add Points (100)"] = {
307834,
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
["Speer der Bastion"] = {
312957,
324497,
324499,
324500,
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
["Cancel Hivemind Area Triggers"] = {
307925,
},
["Visektus - Nach Gegnern suchen"] = {
307928,
},
["Statischer Gräber"] = {
307933,
},
["Zerfledderte Psyche"] = {
309680,
},
["Umbraleruption"] = {
307943,
307944,
308157,
1272130,
},
["Periodic Send Event"] = {
307946,
},
["Throw Gravel [DNT]"] = {
307948,
344772,
},
["Wolf tragen"] = {
307949,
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
},
["[DNT] Credit - Object Broken"] = {
307973,
},
["Throw Shroom [DNT]"] = {
307975,
344774,
},
["Stahlvernähten Schrecken beschwören"] = {
307979,
},
["Throw Root [DNT]"] = {
307980,
344773,
},
["Throw Thorn [DNT]"] = {
307982,
344775,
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
["Animaanomalie"] = {
308016,
308041,
},
["[DNT] Encased"] = {
308017,
},
["Aufgebrochener Panzer"] = {
308028,
},
["Aura aufheben"] = {
308024,
},
["Schäumender Ausbruch"] = {
308025,
308149,
314735,
315885,
315886,
315888,
},
["[DNT] Klaxxi Mind Meld Sonic Missile"] = {
308032,
},
["~Archon Fragment - Glow Missile"] = {
308034,
},
["Vitaessenz"] = {
308035,
},
["Cosmetic - Beer Beam Channel (Dredger Formation)"] = {
308045,
},
["Corl beschwören"] = {
308047,
308048,
},
["Teekanne tragen"] = {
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
308058,
},
["Meisteranrufung"] = {
308060,
},
["Schlag des Meisters"] = {
308068,
},
["Hanrax Hug'oth beschwören"] = {
308069,
308070,
},
["Grabeshieb"] = {
308073,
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
["Schwarzer Obelisk"] = {
308091,
},
["Wellenereignis"] = {
308092,
},
["Krachendes Inferno"] = {
308097,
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
},
["Maskenverkäuferquest abgeschlossen"] = {
308180,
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
["Ender Visual"] = {
308213,
},
["Ereignis"] = {
308214,
442739,
1230108,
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
325094,
},
["Verdunkelter Himmel"] = {
355560,
1234044,
1234047,
1234049,
1234050,
1234051,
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
["Event - Abom"] = {
308353,
},
["Wachstumsschub"] = {
319366,
347526,
347527,
408303,
},
["Aufschlag"] = {
308365,
308370,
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
311796,
},
["Netzwerk verlassen"] = {
308372,
343937,
},
["Anomale Regeneration"] = {
308373,
},
["Flight Conversation"] = {
308374,
},
["Leerendurchsetztes Sekret"] = {
310670,
310964,
310968,
317989,
317990,
},
["Nethernetz"] = {
308385,
},
["Fesseln sprengen"] = {
308386,
308387,
},
["Animaausbruch"] = {
319457,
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
["Überraschend genießbares Festmahl"] = {
308402,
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
},
["Die Arme wählen"] = {
308461,
},
["Trigger Collect Arm"] = {
308464,
},
["Brennofenglut"] = {
308471,
},
["Zerstreuen..."] = {
308472,
},
["Monstrositätenarme hinzufügen"] = {
308473,
308477,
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
312947,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Instabile Schatten"] = {
422732,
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
308595,
},
["[DNT] Generic - Void Beam Channel"] = {
308597,
415115,
},
["Slab (DNT)"] = {
308600,
},
["The Anathema's Fate Kill Credit"] = {
308603,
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
337221,
337383,
337387,
337395,
},
["Kill Credit: Executor of N'Zoth"] = {
308628,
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
402744,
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
},
["Wahnsinnsfetzen"] = {
308674,
308686,
308711,
308784,
308809,
},
["Magnetimpulsstrang"] = {
308678,
},
["Schuppen von Furorion"] = {
308797,
},
["Auge des Chaos beschwören"] = {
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
327020,
},
["Handwerksfokus verstecken"] = {
308800,
},
["[PH] Maldraxxus Covenant Power"] = {
308802,
},
["Geistlose Schläge"] = {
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
["Prinz Renathal beschwören"] = {
308815,
309378,
},
["Beschwörung aufrechterhalten: Prinz Renathal"] = {
308816,
309379,
},
["Biene in der Buddel"] = {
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
["In der Verstandsphase"] = {
308842,
},
["In der körperlichen Phase"] = {
308843,
},
["Widerlicher Ausstoß"] = {
308850,
308851,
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
["Tritt der aufziehenden Winde"] = {
308863,
},
["Flüchtige Essenz"] = {
406454,
406455,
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
["Gramleder"] = {
308895,
},
["Hornbalg"] = {
308896,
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
1271445,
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
["Heirmir beschwören"] = {
308909,
308910,
352584,
},
["Manifestation verschlingen"] = {
309316,
},
["Ball!"] = {
308919,
},
["Wilder Tannenzweig"] = {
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
},
["Schmerzenswindungen"] = {
308941,
},
["[DNT] Well 1"] = {
308942,
},
["Sack Schlangen"] = {
308944,
308946,
},
["Unkontrollierter Schuss"] = {
308953,
308957,
315388,
315400,
315401,
318901,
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
["Sonnenschirm tragen"] = {
308974,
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
309000,
1231048,
},
["[DNT] Well 2"] = {
309002,
},
["List"] = {
309003,
1285692,
},
["Animabombe"] = {
309005,
309066,
309294,
322514,
329027,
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
["Summon: Theotar [DNT]"] = {
309025,
},
["Kill Credit: Get to the Waning Grove"] = {
309027,
},
["Kill Credit: Followed Faun to Cave"] = {
309028,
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
["Gedankenpforte"] = {
312127,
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
["Trommeln der tödlichen Wildheit"] = {
309173,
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
315163,
315222,
315224,
315263,
},
["Flutblütenhonig"] = {
309298,
},
["Solareruption"] = {
309308,
},
["Summon: Sybille [DNT]"] = {
309306,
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
["Gefrorener Sturm"] = {
1297738,
1297739,
1297740,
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
["Clean Up Personal Phase"] = {
309517,
},
["Ambush 3 [DNT]"] = {
309520,
},
["Technik: Glyphe 'Üppige Bewirtung'"] = {
309523,
},
["Sammeln der Schattenlande"] = {
323316,
},
["Zorn der Erstgeborenen"] = {
309533,
309536,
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
},
["Animaentzug"] = {
309556,
309560,
315698,
315699,
335334,
335681,
341335,
},
["Sündensturz freigeschaltet"] = {
309558,
},
["[DNT] Placeholder Broadcast"] = {
309564,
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
["Ruheraffung"] = {
323929,
},
["Lichtlose Kraft"] = {
323932,
},
["Ewige Anmut"] = {
324200,
324202,
},
["Aufgestiegene Lebenskraft"] = {
324224,
324226,
},
["Sündhafte Offenbarung"] = {
324260,
},
["Winterhauchornat"] = {
309626,
309692,
309693,
309694,
},
["Verzauberter schwerer Hornbalg"] = {
309637,
},
["Verzauberte lichtlose Seide"] = {
309638,
},
["Ewiger Kristall"] = {
309645,
},
["Steph Test"] = {
309647,
},
["Verderbte Verwandlung"] = {
312346,
},
["Animagolem"] = {
309653,
319865,
},
["Eingeschlossen"] = {
309660,
311222,
},
["Geschenk der Stürme"] = {
309673,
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
317891,
345815,
},
["Zerfetzte Psyche"] = {
309681,
},
["Erleuchteter Geist"] = {
309683,
309684,
309685,
309686,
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
["Dunmira ist geschlüpft"] = {
309880,
309881,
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
348195,
},
["[DNT] Kill Credit + Sanctuary"] = {
309950,
},
["Auge von N'Zoth"] = {
311454,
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
["Schleier der Seelenpein"] = {
309988,
},
["Kolberts Crew"] = {
309989,
},
["Light Cannon Test"] = {
309998,
310002,
},
["Leerenkranz"] = {
312482,
},
["Gesichtslosenmaske der Verbrannten Brücke"] = {
313413,
313435,
314713,
},
["Gesichtslosenmaske der Langen Nacht"] = {
313416,
313437,
314716,
},
["Gesichtslosenmaske der Finsteren Vorstellungen"] = {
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
310021,
},
["Geladene Bindung, Skalierung"] = {
310020,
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
361288,
361327,
},
["Living Chow Controller"] = {
310035,
},
["Spinnenreiter"] = {
310038,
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
312209,
315772,
315834,
315876,
316027,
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
443071,
443089,
443091,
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
},
["Ewiger Hass"] = {
310130,
310131,
},
["Kapsel absetzen"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Aura von 'Der Hund ist weg'"] = {
310139,
},
["Seelengestalt"] = {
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
["Tiefwasserblüte"] = {
310227,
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
["Summon Temel: Inquisitor 1 [DNT]"] = {
310241,
},
["Toxischer Auswurf"] = {
1244627,
1264303,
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
["Summon Temel: Inquisitor 2 [DNT]"] = {
310258,
},
["Sündenstein von Inquisitor Petre vorlesen"] = {
310259,
},
["Summon Temel: Inquisitor 3 [DNT]"] = {
310263,
},
["Sündenstein von Inquisitorin Otilia vorlesen"] = {
310264,
},
["Summon Temel: Inquisitor 4 [DNT]"] = {
310268,
},
["Sündenstein von Inquisitor Traian vorlesen"] = {
310269,
},
["Summon Temel: Inquisitor 5 [DNT]"] = {
310274,
},
["Sündenstein von Hochinquisitorin Gabi vorlesen"] = {
310275,
},
["Summon Temel: Inquisitor 6 [DNT]"] = {
310280,
},
["Sündenstein von Hochinquisitorin Radu vorlesen"] = {
310281,
},
["Summon Temel: Inquisitor 7 [DNT]"] = {
310285,
},
["Sündenstein von Hochinquisitorin Magda vorlesen"] = {
310286,
},
["Summon Temel: Inquisitor 8 [DNT]"] = {
310292,
},
["Sündenstein von Hochinquisitor Dacian vorlesen"] = {
310293,
},
["[DNT] Soul Ping"] = {
310296,
},
["Summon Temel: Inquisitor 9 [DNT]"] = {
310299,
},
["Sündenstein von Großinquisitor Nicu vorlesen"] = {
310300,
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
["Blick des Verderbers"] = {
310319,
310320,
310321,
310334,
310433,
},
["D'yetverkleidung"] = {
310336,
310338,
},
["Mit Köpfen vollgepackt"] = {
310337,
},
["Ätzender Aqir"] = {
310349,
},
["[DNT] Conversation - First Pack RP"] = {
310344,
},
["Gemurmel des Wahnsinns"] = {
310351,
310352,
310359,
310380,
310381,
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
["Inversion: Kurzsichtig"] = {
310450,
},
["Inversion: Nicht hinsehen"] = {
310451,
},
["Waffen der Ordnung"] = {
312106,
312951,
387179,
387185,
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
["Nussknackergranate"] = {
310484,
},
["Schattenlandmine"] = {
310485,
321346,
},
["Bombenbolawerfer"] = {
310486,
},
["Schwungumverteilungsstiefel"] = {
310490,
322231,
},
["Gravimetrische Störkanone"] = {
310492,
341717,
},
["533L3N-F4LL3"] = {
310493,
330609,
},
["Dimensionswechsler"] = {
310495,
},
["Elektrosprung"] = {
310496,
321425,
},
["Schadensvergelter"] = {
310497,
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
330038,
},
["Infragrünes Reflexzielfernrohr"] = {
310534,
321532,
329666,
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
310563,
},
["Azeroths Strahlen"] = {
314819,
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
1283281,
1283283,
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
},
["Köder für schillernde Stachelmakrelen"] = {
310664,
},
["Köder für Silberkiemenhechte"] = {
310665,
},
["Köder für Pockengrätenfische"] = {
310666,
},
["Köder für Stachelflossenpiranhas"] = {
310667,
},
["Köder für elysische Thaden"] = {
310668,
},
["Gewundene Angelrute"] = {
310669,
},
["[DNT] Just Right Warning"] = {
310673,
},
["Angeln der Schattenlande"] = {
310675,
310676,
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
["Trapped Soul [DNT]"] = {
310729,
},
["Summon Abomination - Reset"] = {
310742,
},
["Erinnerung betrachten"] = {
310743,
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
["Generic Ride Aura Seat 1 with Flight"] = {
310791,
},
["Andiras Geduld"] = {
310805,
328074,
},
["Das Spiel läuft"] = {
310812,
},
["Mit Euch macht das keinen Spaß!"] = {
310813,
},
["Keeping Conversation"] = {
310816,
},
["Richtige Reaktion"] = {
310820,
},
["Funkenreaktor"] = {
310827,
},
["Desorientierender Stich"] = {
310830,
},
["Geladene Waffen"] = {
310835,
},
["Void Trap Ping"] = {
310837,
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
["Glocke geläutet"] = {
310864,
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
311016,
},
["Geistereichhörnchen beschwören"] = {
311022,
311024,
328233,
},
["[DNT] Unused"] = {
311026,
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
319296,
319297,
324526,
327014,
328601,
336768,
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
311165,
311169,
311170,
311171,
},
["Verschnörkelter Stuhl"] = {
311174,
311175,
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
["Cosmetic - ChannelCastOmni Breakable (Venthyr - Sinstone + Anima)"] = {
311191,
},
["Elysische Macht"] = {
311193,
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
["Ring der Läuterung"] = {
311224,
},
["Konfiszieren..."] = {
311229,
},
["Leitkugel"] = {
311231,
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
},
["Jenafur"] = {
311289,
},
["Bastionsmonstrosität"] = {
311290,
343929,
},
["Vespertotem"] = {
312955,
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
441824,
441825,
441827,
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
311401,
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
["Synchronisiert..."] = {
311384,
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
311650,
},
["Kodex des ausgeglichenen Gemüts"] = {
324028,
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
["CC Soul Flay Creature Cosmetics"] = {
311455,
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
},
["Axt schwingen"] = {
311549,
343592,
343596,
343598,
343600,
343602,
},
["[DNT] Origination Protocol Image"] = {
311555,
},
["Wahnsinn: Wechselhafte Absichten"] = {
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
["[DNT] Formation Selection"] = {
311601,
311604,
311605,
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
311624,
},
["Rastkartenset"] = {
333812,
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
1260720,
},
["Massensondierung von Sinvyr"] = {
311952,
},
["Kill Credit: All Gorm Burrows Collapsed"] = {
311642,
},
["Schwärmender Nebel"] = {
337043,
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
},
["Drachenunterstützung"] = {
311677,
397924,
},
["Cultist Boss - Arena Visuals"] = {
311679,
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
},
["Befehlsgitter installieren"] = {
311702,
},
["Anweisen..."] = {
311710,
},
["Wiederverwertete Seuche"] = {
311713,
},
["Die Stadt erobern"] = {
311718,
},
["Eskorte fehlgeschlagen"] = {
311719,
},
["Seuchenabfall"] = {
311723,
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
["Twigin's Vehicle One Enter"] = {
311787,
},
["Schrumpfen und wieder wachsen (1 Sek.)"] = {
311790,
},
["Bewegungsaura von Daisy"] = {
311793,
},
["Anklägerin verlässt die Gruft"] = {
311797,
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
311851,
},
["Erazmin beschwören"] = {
311854,
},
["Stadtschlachtzugstrupp"] = {
311855,
},
["Kornkammerkrug"] = {
311858,
},
["Vielseitiger Juwelenverbund"] = {
311859,
},
["Beute der verderbten Elite"] = {
311860,
},
["Jadekrug"] = {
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
["Knochenladung"] = {
312082,
},
["[DNT] Dismiss Andira"] = {
312092,
},
["Azsharas Fesseln"] = {
312094,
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
["Verurteilen"] = {
312122,
317320,
337056,
},
["Fürbitte"] = {
312123,
1270841,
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
463692,
472577,
1214497,
1215179,
1224272,
1224292,
1224358,
1228269,
1228270,
1228271,
1232339,
1235673,
1237161,
1240496,
1240548,
1240752,
1241645,
1246741,
1250070,
1288971,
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
["Inside Carapace (P2-P3 Center)"] = {
312312,
},
["Passive Zone Aura"] = {
312313,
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
312956,
},
["Anima verdichten"] = {
312608,
},
["Unersättlich und außer Kontrolle"] = {
312329,
},
["Spiegelteleport: Haus"] = {
312330,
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
470953,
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
1217504,
1217506,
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
386401,
386402,
386448,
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
["[DNT] Goliath Transform"] = {
312487,
},
["Selbst"] = {
312489,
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
["N'Zoth"] = {
312521,
316763,
},
["Ping - Nit"] = {
312525,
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
["Gebissene Hand"] = {
312590,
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
312635,
312636,
},
["Dreck"] = {
312630,
312660,
},
["Trägt einen Mechanoiden"] = {
312639,
},
["Beginnt mit dem 1. Akt, Xavius"] = {
312641,
},
["Gefräßiger Schwarm"] = {
443507,
1234826,
1234827,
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
["Stygische Verpflegung"] = {
312670,
312671,
312672,
},
["Beginnt mit dem 3. Akt, Kil'jaeden"] = {
312675,
},
["In Between Travel (old, do not use)"] = {
312689,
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
["Psychischer Nachhall"] = {
312721,
},
["Replikation des Wissens"] = {
313046,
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
314342,
316066,
321046,
333751,
348559,
368994,
461287,
461471,
1256761,
},
["Alptraum anziehen"] = {
312750,
},
["PH Phalynx"] = {
312756,
},
["PH Epic Phalynx"] = {
312758,
},
["[DNT] Kill Credit: Assist Helene"] = {
312760,
},
["Vergoldeter Streuner"] = {
312772,
},
["[DNT] Ring Bell Large"] = {
312780,
},
["Totstellen abbrechen"] = {
312781,
448490,
},
["Konvergenz"] = {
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
336398,
377628,
377634,
401152,
},
["Verbindung mit Tirna Vaal trennen"] = {
312812,
},
["Luftpost"] = {
312817,
},
["[DNT] Eject"] = {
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
},
["Widerhallender Tadel"] = {
312954,
375912,
375913,
375914,
375915,
375916,
385616,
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
["[DNT] Add Covenant Ability"] = {
312994,
},
["Interact Forbidden Books [DNT]"] = {
312995,
},
["Instabiler Alptraum"] = {
313002,
313003,
313077,
313133,
316035,
},
["[DNT] Grant Covenant Ability"] = {
313006,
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
["Blitzende Fänge"] = {
313026,
},
["Leerenportal verschwinden lassen"] = {
313034,
412726,
},
["Bezeugen"] = {
313036,
313037,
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
331325,
},
["~Aura - Ground/Swim Interrupt"] = {
313057,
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
["Zone Yell [DNT]"] = {
313083,
},
["Schwarmangriff"] = {
313084,
313086,
1258042,
1258052,
},
["Stachel tragen"] = {
313098,
},
["[DNT] Periodic Ping Self"] = {
313099,
313100,
},
["Heilungsphiole"] = {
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
},
["~Control Point Flags"] = {
313126,
},
["Geistlos"] = {
313129,
313935,
},
["Schmiedeflamme"] = {
313140,
313141,
},
["Kakofonischer Schlag"] = {
313143,
313144,
313145,
},
["~\"Always Room for Improvement\" - On Arrival Conversation"] = {
313147,
},
["Heilungsstrahlen"] = {
313151,
313152,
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
313188,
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
["~Cancel All Maw Ambush Auras"] = {
313196,
},
["Hysterischer Ausbruch"] = {
313199,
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
["Finstere Vorstellungen"] = {
313247,
315971,
315975,
315976,
315979,
},
["Ride to Covenant Hall [DNT]"] = {
313256,
},
["Truheninstallation"] = {
313257,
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
},
["Christy beschwören"] = {
313295,
313357,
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
352116,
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
["FX Test Beam"] = {
313366,
},
["Pionierschock, ENDE"] = {
313371,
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
["Beute des verderbten Duellanten"] = {
313412,
},
["Reaktor HIER"] = {
313422,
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
335721,
},
["Unbeugsamer Schild"] = {
315090,
},
["Setting Stage [DNT]"] = {
313447,
},
["Last der Welt"] = {
313449,
},
["Zünderlos Spezial"] = {
313450,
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
},
["Goblintotschläger"] = {
313476,
},
["Cancel: Sargeras Costume [ DNT]"] = {
313479,
},
["[DNT] Parachute Delay"] = {
313481,
400498,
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
["[DNT] Stoneshaper Ritual"] = {
313501,
},
["Whisper Test (DNT)"] = {
313502,
},
["Pre-Finale Conversation"] = {
313511,
},
["[DNT] Break"] = {
313513,
315689,
},
["Ketten der Abgeschiedenheit"] = {
313518,
},
["Verfolgungsschuss"] = {
313526,
313527,
313528,
317173,
317176,
317387,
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
["[DNT] Revendreth Anima Beam"] = {
313635,
328512,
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
["Mit \"Anduin\" kämpfen"] = {
313713,
},
["Summon: Anduin [ DNT]"] = {
313714,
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
["One Time Alliance Faction Swap Cleanup"] = {
313727,
},
["Abyssische Verwüstung"] = {
313737,
313738,
313739,
313740,
313741,
313742,
},
["[DNT] Dummy"] = {
313745,
413932,
463475,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1256678,
1264031,
},
["Bollwerk der Helden"] = {
313749,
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
["Fäuste des Deliriums"] = {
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
315801,
324587,
473467,
},
["Nekrotischer Stab"] = {
313944,
},
["Tor von Ny'alotha"] = {
313949,
315071,
315080,
315214,
323391,
326057,
},
["Totem des Ahnenhäuptlings"] = {
313952,
},
["Explosive Drohne"] = {
313953,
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
315964,
317819,
317827,
317855,
317856,
317858,
318568,
320347,
320612,
},
["Fluch der Leere"] = {
313977,
},
["Vernichtendes Schlitzen"] = {
313980,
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
["[DNT] Completion Effect"] = {
314027,
},
["Glücksnase"] = {
314037,
},
["Manifest des Wahnsinns: Kapitel 2"] = {
314040,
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
["Heilendes Koagulum"] = {
314071,
314073,
},
["Animatransfer"] = {
314076,
},
["Verseucht das Land"] = {
314082,
},
["Zerlegungsmarkierung"] = {
314155,
},
["Tritt der mondlosen Nacht"] = {
314083,
},
["Wissen der Namen"] = {
314084,
314086,
},
["Angereichert"] = {
314087,
},
["Glocke der Erinnerung"] = {
314089,
315989,
315990,
},
["Nützliche Teile"] = {
314090,
314091,
314093,
314096,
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
409226,
436138,
1228500,
1228531,
1241141,
1241168,
},
["Kugeln des Wahnsinns"] = {
314122,
314138,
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
["\"Try Not to Explode\" - Full Conversation"] = {
314145,
},
["Pferd pflegen"] = {
314148,
},
["Durchbohrende Lanze"] = {
314153,
314158,
314160,
},
["Manipulationssicherer Minengebietsauslöser"] = {
314157,
},
["[DNT] Teleport to Under Archivam"] = {
314159,
},
["Todeslotuspulver"] = {
314163,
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
["Sündenpeitsche"] = {
314182,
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
},
["Pakt der Seelenpirscher"] = {
314247,
356263,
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
356255,
356641,
360953,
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
1250992,
1251023,
1251024,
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
340280,
340285,
340286,
428459,
444919,
},
["Zischender Schwarm"] = {
314331,
314335,
443982,
449610,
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
["Giftiges Würgen"] = {
314347,
},
["Geist erschaffen"] = {
314350,
},
["Schlundsteinereignisse starten"] = {
314352,
},
["Schlundsteinstapel starten"] = {
314353,
},
["~Play RTC: [PPV] Paragon of Purity Vignette"] = {
314358,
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
314398,
351626,
351629,
351630,
},
["[DNT] Summon Malicious Growth"] = {
314402,
},
["Rauchhülle entfernt"] = {
314404,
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
322816,
},
["Beginnt mit dem 6. Akt, N'Zoth"] = {
314412,
},
["N'Zoth Ongoing [DNT]"] = {
314415,
},
["Explosiver Ausbruch"] = {
314426,
},
["Wasserschildkröte erhöhen"] = {
314427,
},
["Wasserschildkröte senken"] = {
314428,
},
["Blutquell"] = {
314433,
314443,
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
["Terrapin Visual"] = {
314453,
},
["Schmetternder Satz"] = {
314454,
},
["In Konvergenzphase"] = {
314456,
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
},
["Animastoß"] = {
314479,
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
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Mogu"] = {
314500,
314501,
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
315344,
},
["N'Zoth Defeated [DNT]"] = {
314523,
},
["Tasty Bone Location Ping location"] = {
314525,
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
["Dog Ping Sinew Chewers"] = {
314580,
},
["Schattenhafter Nexus"] = {
314581,
},
["[DNT] Summon Mindrend Tentacle"] = {
314588,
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
["Zerschmetternde Klauen"] = {
314618,
316598,
455543,
},
["Ny'alothisches Leerenritual"] = {
314624,
314626,
314627,
},
["Gesundheit festlegen (zufällig 1%-5%)"] = {
314629,
},
["Sonnenfuror"] = {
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
314678,
314679,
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
["[DNT] Kyrian FX 01"] = {
314700,
},
["[DNT] Kyrian FX 02"] = {
314704,
},
["Xaneshs Teleport"] = {
314707,
},
["Konzentriertes Sonnenlicht"] = {
314719,
},
["Fruchtpunkte erhöhen"] = {
314710,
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
["Spucktruhe"] = {
314762,
},
["Feenbombe"] = {
314765,
335706,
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
337048,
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
["Seelenbruchbogen"] = {
314814,
314815,
314845,
314848,
},
["[DNT] Red Anima State"] = {
314818,
},
["Ping Lady Dana'triss [DNT]"] = {
314822,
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
["Animaversorgung"] = {
314846,
319782,
319783,
},
["Animaabsolution"] = {
314849,
},
["Schattengeschossangriff"] = {
314855,
},
["Leerenberührte Fangzähne"] = {
314861,
},
["Giftstrom"] = {
314876,
},
["Portal in den Wahnsinn"] = {
314877,
},
["Welle der Hysterie"] = {
314880,
},
["Anima-bound Wraps - Turn-in"] = {
314888,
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
},
["Adlergestalt"] = {
314921,
},
["Animakern leeren"] = {
314923,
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
["Schmiedenschlag"] = {
314937,
},
["Herz einstimmen"] = {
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
},
["Missile: Expelled Anima (Kael'thas Visions) [DNT]"] = {
315015,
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
389694,
395001,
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
["Animairrwisch beschwören"] = {
315109,
},
["Erinnerung"] = {
315116,
335967,
336285,
340429,
457305,
457321,
457876,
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
["Visionen betreten"] = {
315136,
},
["Der Tarragrue ist nahe"] = {
315137,
},
["Seuchenbottich deaktivieren"] = {
315141,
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
315169,
},
["Ende des Traums betreten"] = {
315223,
337455,
},
["Bibliotheksverteidigung"] = {
315156,
315158,
},
["Ende des Traums verlassen"] = {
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
330897,
1282887,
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
["Knochenauswuchs"] = {
315245,
},
["Glimmerfliegen"] = {
315230,
321436,
322245,
322264,
322265,
322266,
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
["Light up Stalkers"] = {
315307,
},
["Light down Stalkers"] = {
315308,
},
["Spektralzaumzeug"] = {
315314,
},
["Intro des Zehntherrn"] = {
315318,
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
["Zwischen die Augen"] = {
315341,
},
["Traumfänger A - Start"] = {
315343,
},
["[DNT] Sand Pile"] = {
315346,
},
["Die Steingeborenen - Aufräumen"] = {
315347,
},
["Ping Ysera"] = {
335999,
},
["Ysera getötet"] = {
315351,
315500,
},
["Reittierwechsler"] = {
315356,
315357,
},
["Larionbeobachtung"] = {
315361,
},
["Griff der Gräfin"] = {
315365,
},
["Heilige Explosion"] = {
315369,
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
["Zerstörte Barrikade"] = {
315432,
},
["Foliant der unaussprechlichen Köstlichkeiten"] = {
315434,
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
324165,
337430,
},
["Monströse Gliedmaße"] = {
323950,
335486,
335933,
383315,
431048,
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
["Reittier auf Aktionsleiste legen"] = {
315462,
315488,
315489,
},
["Cosmetic Hang Upside Down"] = {
315463,
},
["[DNT] Bell Cosmetic 1"] = {
315469,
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
320259,
},
["[DNT] Emissary Tracker: Mogu"] = {
315550,
315551,
},
["Schwerwiegend"] = {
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
["Tyrandes Ankunft"] = {
315566,
315568,
},
["~Voras Phasing"] = {
315567,
},
["Augenblick der Klarheit"] = {
315573,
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
315787,
316522,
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
["Alwin ist nahe"] = {
315614,
},
["Bunny Shouter [DNT]"] = {
315615,
},
["[DNT] Cancel Alwin Aura"] = {
315619,
},
["Gefesselter Verstand"] = {
315624,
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
325188,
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
["Schemenhundebiss"] = {
315757,
},
["Leerenschleier"] = {
315763,
315774,
1227516,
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
["Emeniseele ausgewählt"] = {
315883,
},
["Cancel Shift Phase [DNT]"] = {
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
["[DNT] Condemn Soul"] = {
315977,
},
["[DNT] Relinquish Soul"] = {
315981,
},
["[DNT] Create Loot"] = {
315986,
},
["Arglistiges Starren"] = {
315991,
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
["Giftigen Kadaver essen"] = {
316030,
},
["Entropischen Kadaver essen"] = {
316031,
},
["Enter Garden ping [DNT]"] = {
316032,
},
["Nahrung beschwören"] = {
316038,
},
["~Tell Food to Ride"] = {
316039,
},
["Fragmentierten Geist beschwören"] = {
316041,
},
["Enter Garden credit [DNT]"] = {
316048,
},
["Gargoyle - Mount Anim Replacements"] = {
316055,
},
["Fallgatterkettenzug"] = {
316058,
},
["Berstender Boden"] = {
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
["~Szene, klein"] = {
316076,
},
["Zerbrochener Kristall"] = {
316079,
},
["Geisterfesseln"] = {
316082,
},
["[DNT] Candle Ping"] = {
316091,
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
["[DNT] Enter Phase First Time Cooldown Aura"] = {
316098,
},
["Übelstich"] = {
316102,
316105,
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
316213,
},
["Visektusstarren"] = {
316221,
331824,
337568,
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
["Placeholder Event Announce: Dest [DNT]"] = {
316280,
},
["Fauliges Fleisch"] = {
316281,
323680,
},
["Befall"] = {
316285,
336782,
1294443,
},
["Wissen des Schnitters"] = {
316287,
},
["Test [DNT]"] = {
316288,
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
["Maulkorb der Netherschmiede"] = {
316338,
},
["Geschwindigkeit des Hufs"] = {
316341,
325938,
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
449751,
449754,
449757,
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
1290647,
1293882,
},
["Teleport zum Hof"] = {
316475,
},
["Defense Repaired Credit"] = {
316476,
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
},
["Herzdurchbohrendes Toxin"] = {
316483,
316496,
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
316512,
316516,
},
["Schnelligkeit der Vier Winde"] = {
316530,
},
["Abscheuliche Transformation"] = {
316532,
316581,
316603,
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
},
["Sprache: Vulpera"] = {
316614,
},
["Vitalität verschlingen"] = {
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
["Auflösen löschen"] = {
316624,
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
["Dunkler Schwarm"] = {
316663,
316674,
},
["[DNT] Redridge Farmer Vehicle"] = {
316665,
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
1243586,
1243588,
1243602,
1243605,
1243613,
1243615,
1243616,
1250675,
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
["Skripteffekt - Szene starten"] = {
316719,
319080,
},
["[DNT] Start Mogu Assault"] = {
316720,
316721,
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
["Auferstehung unterdrücken"] = {
316769,
},
["Kollabierender Verstand"] = {
316771,
},
["Phase B End Early"] = {
316775,
},
["Hidden Cloak Visual, Suppresses Shoulder Sheathing"] = {
316776,
},
["Animaschröpfer"] = {
316787,
334848,
334870,
334924,
334925,
334930,
348285,
348290,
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
},
["Runenüberfluss"] = {
316803,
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
["Entstellte Gliedmaße"] = {
316815,
1227295,
1227296,
1227300,
1303681,
1303682,
1303683,
1303684,
},
["Schwelendes Ei"] = {
316816,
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
316887,
321914,
321915,
321916,
321917,
321922,
323317,
325939,
325940,
325941,
325943,
325948,
337717,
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
["Nahrung zerstampfen"] = {
316919,
316921,
316924,
},
["Verdauungsflüssigkeiten"] = {
316923,
316925,
},
["Thiernax Depart ping [DNT]"] = {
316928,
},
["Cast guardian ping spell [DNT]"] = {
316931,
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
337050,
},
["Ausgestochenes Auge von N'Zoth"] = {
316964,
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
["Rasanter Schlag"] = {
316995,
429374,
469928,
469929,
},
["Animakern halten"] = {
316998,
},
["Flugabwehraura"] = {
317002,
317732,
},
["Ping Dead"] = {
317005,
},
["Sündhaftes Brandzeichen"] = {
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
["Ereignis zurücksetzen"] = {
317056,
},
["Dämonische Lehrerin"] = {
317062,
317284,
},
["Vorräte der Wüstenwanderer"] = {
317067,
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
1225042,
1225043,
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
["Thenios' Weisheit"] = {
317161,
},
["Reaktive Masse"] = {
317163,
317164,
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
317211,
},
["Leerenberührte Hände"] = {
317212,
},
["Frostschnitter"] = {
317214,
1230301,
1230306,
},
["[DNT] Eating"] = {
317215,
362744,
1277477,
},
["Leerenberührtes Souvenirtotem"] = {
317217,
317218,
317925,
},
["Necrotic Field (DNT)"] = {
317220,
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
331032,
},
["Unendliche Sterne"] = {
1227210,
1227212,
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
["Failure Credit (DNT)"] = {
317281,
},
["Ping Themelios"] = {
317282,
317573,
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
},
["Lichgeschosse"] = {
317365,
317366,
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
["Schleppt Mephiles"] = {
317431,
320169,
},
["[DNT] Cancel - Dragging Mephiles"] = {
317437,
},
["Essenz Chi-Jis"] = {
317439,
317444,
},
["[DNT] Bat Event Over"] = {
317450,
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
["Leerenstampfen"] = {
317563,
},
["Voidwalker Missile Right (DNT)"] = {
317564,
},
["Leerenzerstreuung"] = {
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
1327938,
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
317655,
317657,
},
["[DNT] Ping Egg"] = {
317633,
},
["[DNT] Cancel Scourge Attack"] = {
317636,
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
["Fesselnde Ranken"] = {
317705,
},
["Kyrianische Heilgeschosse"] = {
317714,
317715,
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
},
["Drakonische Ermächtigung"] = {
317859,
},
["Gestohlenes Blut"] = {
317861,
},
["~Warm Up Maldraxxus Finale Scenario"] = {
317867,
},
["Energiegeladener Geist"] = {
317878,
319444,
351078,
},
["Tutorial - Mounts (DNT)"] = {
317879,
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
317950,
317952,
317954,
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
["Staubgeborener Sturm"] = {
317962,
317972,
1283123,
},
["[DNT] Ping Vashj to Shoot Mor'Bitan"] = {
317964,
},
["[DNT] Spear Visual"] = {
317977,
387029,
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
["Cosmetic Unstable Afterimage"] = {
318142,
},
["Ausgehöhlter Fleddermauszahn"] = {
318145,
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
318172,
319189,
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
["[DNT] Ping - Bug Meat"] = {
318171,
},
["[DNT] Ping - Void Meat"] = {
318182,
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
319261,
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
["[DNT] Necro Orb"] = {
318199,
},
["[DNT] Ping - Void Meat (Daily)"] = {
318200,
},
["Heiliger Ausbruch"] = {
318205,
318206,
},
["[DNT] Ping - Amathet Toys"] = {
318203,
},
["[DNT] Ping - Sandstone Hatchling"] = {
318209,
},
["Seelensplittergeschoss"] = {
318215,
},
["[DNT] Ping - Mogu Anima"] = {
318228,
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
["Animaüberladung"] = {
318259,
325599,
325600,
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
318320,
318328,
318330,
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
318491,
},
["Grüner Trank"] = {
318425,
409636,
},
["Suppenprovost"] = {
318426,
318987,
},
["Überschwärmt"] = {
318452,
},
["[DNT] Gateway to Beyond"] = {
318533,
},
["[DNT] Portal Cast Enabled"] = {
318535,
},
["Ausbrüten"] = {
323618,
},
["[DNT] Jump Out"] = {
318545,
},
["Privatvorführung"] = {
318546,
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
["Fuchsjagd"] = {
318582,
},
["Der Plan"] = {
318591,
},
["Widerliche Proklamation"] = {
326417,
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
["Schlitzende Schneide"] = {
318807,
},
["Portal ins Paradies"] = {
318820,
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
319009,
},
["Schwärendes Rülpsen"] = {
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
},
["Dunkler Windstoß"] = {
319026,
},
["Verbesserte tückische Klinge"] = {
319032,
},
["Baum schlagen"] = {
319034,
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
["Lightspawn Freed (DNT)"] = {
319108,
},
["Speak with Alexstrasza Credit"] = {
319114,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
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
["Override: Inquisitor Stelia [DNT]"] = {
319143,
},
["Milbe hält Seele"] = {
319144,
},
["Zur Milbe teleportieren"] = {
319146,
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
347969,
356851,
},
["Versteinernde Asche"] = {
319207,
},
["Geselligkeit"] = {
320127,
320209,
},
["Besänftigende Stimme"] = {
319211,
},
["Mächtiger Kokon"] = {
319213,
},
["Schlafwandler"] = {
319216,
320235,
},
["Kapselpfleger"] = {
350041,
},
["Tutorial -  Remind Use Item"] = {
319220,
},
["Glitterausbruch"] = {
319400,
},
["~Petrifying Shout Followup Missile"] = {
319225,
},
["Zornige Anrufung"] = {
319229,
},
["Unheiliger Pakt"] = {
319230,
319232,
319255,
},
["[DNT] Scene - Restart Forge"] = {
319242,
319888,
320205,
320206,
},
["Wut entziehen"] = {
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
["Kill Credit: End of the Road"] = {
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
["[DNT] Mirror Bunny Ping"] = {
319377,
},
["[DNT] Teleport - Back to Palace"] = {
319381,
},
["[DNT] Generic - Dark Kyrian Beam Channel Omni on Stalkers"] = {
319382,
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
319402,
},
["[DNT] Scene - Restart Engine"] = {
319405,
319410,
319413,
},
["Verschmolzene Sünde"] = {
319406,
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
["Auge des Kerkermeisters: Aktuell Stufe 04"] = {
319503,
},
["Vorsichtig häuten"] = {
319508,
},
["Vorsichtiges Häuten"] = {
319511,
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
365657,
365666,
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
["Versetzungsfalle"] = {
319619,
319627,
319634,
319636,
320155,
320183,
334199,
},
["[DNT] Paralytic Toxin"] = {
319621,
},
["Neuausrichtung der Maldraziterfassung"] = {
319622,
},
["Oberster Stock"] = {
319624,
},
["Phantomparasit"] = {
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
["Carry Sinstone Medium 3 [DNT]"] = {
319656,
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
["[DNT] Fearstalker Slain By Accuser"] = {
319700,
},
["Blutstrom"] = {
326389,
1300980,
1300982,
1300997,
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
349950,
355272,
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
324459,
324490,
326247,
326273,
327067,
327224,
327228,
327587,
327600,
327605,
327614,
333417,
333418,
333419,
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
319887,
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
319917,
},
["Vision der Sünde"] = {
319911,
},
["Ruinöse Monstrosität"] = {
320406,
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
["Fernkampfüberbrückung"] = {
319985,
},
["Stinkender Biss"] = {
323885,
},
["Drum Cosmetic"] = {
319999,
},
["Finsteres Spaltern"] = {
320002,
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
["Treasure Key Placeholder"] = {
320031,
320032,
},
["Flamme des Wissens"] = {
320033,
},
["Nekromantische Barriere"] = {
320036,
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
320066,
320068,
329603,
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
},
["Nebelgestalt"] = {
320116,
},
["Spielercharaktere in die Arena bringen"] = {
320117,
320315,
320316,
320330,
},
["Schleim injiziert"] = {
320129,
},
["Allgegenwärtige Magie"] = {
320122,
},
["[DNT] Spell Visual - Necro Casting"] = {
320124,
},
["[DNT] Has Spear"] = {
320126,
},
["Schlick rülpsen"] = {
320138,
320159,
320161,
320163,
320368,
320369,
320373,
320375,
343667,
343668,
343669,
343670,
},
["Speer fangen"] = {
320146,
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
["Verherrlicht"] = {
320165,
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
["~Pod Dissolve In"] = {
320228,
320231,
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
["Paul's Test Spell"] = {
320273,
},
["Check Player Class, Change Trigger (DNT)"] = {
320274,
},
["Tutorial - Check Combo Points"] = {
320284,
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
342360,
},
["Runen erschaffen"] = {
320295,
376722,
},
["Triefende Knochen"] = {
320309,
},
["Feld der Träume"] = {
320302,
},
["Speer der Kalliope"] = {
320311,
},
["Heruntergeschluckter Zorn"] = {
320313,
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
324090,
},
["Ping - Ardenweald Approach"] = {
320339,
},
["Warrior - Charge Proc (DNT)"] = {
320340,
320344,
},
["Schöpfung erwecken"] = {
320358,
334612,
348371,
},
["Verbessertes Unterbrechen"] = {
320361,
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
346524,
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
1224424,
1224425,
1224426,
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
320697,
320699,
320700,
441097,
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
["Fragmentierte Pocke beschwören"] = {
320634,
},
["Rachsüchtige Fesseln"] = {
320635,
},
["Aschekaskade"] = {
320648,
320650,
},
["Aufdecken!"] = {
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
1290143,
},
["Kettenernte"] = {
337054,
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
["Leerenausgebrannt"] = {
320686,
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
["Frostige Fesseln"] = {
320790,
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
348007,
},
["Dreieiniger Schutz"] = {
320916,
},
["Flaschentesserakt"] = {
320917,
},
["Echos von Elisande"] = {
320919,
},
["Paradoxon des Zeitbrechers"] = {
320920,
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
},
["Antlitz der Tödlichkeit"] = {
320952,
350958,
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
["Sprungansturm 5 Meter vom Ziel weg"] = {
321002,
},
["Knowledge! (DNT)"] = {
321007,
},
["Geheiligte Nebel"] = {
321019,
},
["Zenturio heilen"] = {
321024,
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
["Widerwärtige Explosion"] = {
321039,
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
["Ausgeschaltet"] = {
321107,
330290,
},
["Erste Fähigkeit erhalten"] = {
321109,
321110,
},
["Essenzkreuzfeuer"] = {
321112,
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
["Ember Court - Scenario - Group Queue [DNT]"] = {
321137,
},
["Ember Court - Scenario - Teleport Out [DNT]"] = {
321138,
},
["Hemmender Hieb"] = {
321141,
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
["Schnelle Ansteckung"] = {
321217,
321224,
321228,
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
321447,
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
327241,
327242,
327243,
333635,
333770,
},
["Animafeld"] = {
321256,
321336,
323791,
324388,
324392,
328135,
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
},
["Viskoses Öl beschwören"] = {
321265,
},
["Necro Dissolve Out"] = {
321266,
344898,
},
["[DNT] Ping Flying Captive"] = {
321273,
},
["Geronnene Galle"] = {
321279,
},
["Geronnener Ausstoß"] = {
322369,
},
["Zielübungen"] = {
376456,
376457,
},
["Machtwort: Kuscheln"] = {
321289,
},
["Tod und Wahnsinn"] = {
321291,
},
["Bombenbola"] = {
321375,
},
["Chain Harvest"] = {
321310,
},
["Seltsamer Auswuchs"] = {
321313,
},
["Schwarz"] = {
321314,
},
["Schleiminjektion"] = {
321320,
333534,
341108,
341109,
341110,
358234,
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
["Todeskugeln"] = {
321360,
},
["Nekrotische Kugel"] = {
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
1236586,
1239791,
1243310,
},
["Vollfressen"] = {
457359,
457388,
1217381,
1220890,
1307098,
1307144,
},
["Unheilige Wiedergeburt"] = {
321403,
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
},
["[DNT] Collect Lucent Heart"] = {
321440,
},
["Blutroter Schutz"] = {
321441,
},
["Intelligenz des verrückten Magiers"] = {
321445,
},
["9.0 Bastion - Steward Workshop - More Wings Dummy Aura"] = {
321449,
},
["Player Choice Window: Guests [DNT]"] = {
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
["Energieaufladung Rot"] = {
321561,
},
["Energieaufladung Blau"] = {
321562,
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
["Unsterbliche Aura"] = {
328575,
},
["Hängender Haken"] = {
321577,
},
["Feenblitz"] = {
321579,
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
["Discover: VIP 6 [DNT]"] = {
321588,
},
["Discover: VIP 7 [DNT]"] = {
321590,
},
["Discover: VIP 8 [DNT]"] = {
321592,
},
["Discover: VIP 9 [DNT]"] = {
321596,
},
["Discover: VIP 10 [DNT]"] = {
321598,
},
["Discover: VIP 11 [DNT]"] = {
321600,
},
["Discover: VIP 12 [DNT]"] = {
321602,
},
["Discover: VIP 13 [DNT]"] = {
321604,
},
["Discover: VIP 14 [DNT]"] = {
321606,
},
["Discover: VIP 15 [DNT]"] = {
321608,
},
["Discover: Decoration 1 [DNT]"] = {
321610,
},
["Discover: Decoration 2 [DNT]"] = {
321612,
},
["Discover: Decoration 3 [DNT]"] = {
321614,
},
["Discover: Decoration 4 [DNT]"] = {
321616,
},
["Discover: Entertainment 1 [DNT]"] = {
321618,
},
["Discover: Entertainment 2 [DNT]"] = {
321620,
},
["Discover: Entertainment 3 [DNT]"] = {
321622,
},
["Außerhalb des Panzers (P1)"] = {
321631,
321632,
},
["Fessel des schwarzen Lochs"] = {
321636,
},
["Discover: Entertainment 4 [DNT]"] = {
321638,
},
["Discover: Refreshment 1 [DNT]"] = {
321640,
},
["Discover: Refreshment 2 [DNT]"] = {
321642,
},
["Discover: Refreshment 3 [DNT]"] = {
321644,
},
["Discover: Refreshment 4 [DNT]"] = {
321646,
},
["Discover: Security 1 [DNT]"] = {
321648,
},
["Discover: Security 2 [DNT]"] = {
321650,
},
["Knochenstacheln"] = {
321757,
331240,
1305706,
1305770,
},
["Weißer Pfeil"] = {
321653,
},
["Discover: Security 3 [DNT]"] = {
321655,
},
["Discover: Security 4 [DNT]"] = {
321657,
},
["Stachelkletten"] = {
321659,
321660,
321931,
},
["Scenario Start [DNT]"] = {
321663,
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
},
["Nebliges Verschwinden"] = {
321779,
},
["Lebendige Schatten"] = {
321785,
321789,
},
["Drohende Katastrophe"] = {
337055,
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
["Explosive Eingeweide"] = {
321822,
},
["Animapflock"] = {
321827,
},
["Klatschspiel"] = {
321830,
},
["Völkerball"] = {
321832,
321833,
321836,
336752,
336755,
336762,
336813,
386662,
},
["Update Spawns (Upgrade) [DNT]"] = {
321838,
},
["Flugpunkt lehren"] = {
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
321889,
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
["Himmlische Munition"] = {
321936,
323313,
323319,
323375,
324427,
324444,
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
},
["Liebkosung des Lichts"] = {
321950,
},
["Bat Wings"] = {
321957,
},
["Duel Me [DNT]"] = {
321960,
},
["Balliste laden"] = {
321962,
1214359,
},
["Duel Me (Target) [DNT]"] = {
321963,
},
["Gebrochener Geist"] = {
321966,
1272143,
},
["Befremdlicher Pollen"] = {
343128,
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
["Anima kanalisieren"] = {
321980,
342262,
},
["[DNT] Back Up - Start Assault Scenario"] = {
321982,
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
329080,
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
["Wurfspeer schleudern"] = {
322143,
342500,
},
["Animaklinge"] = {
322146,
},
["Gormlingverdauer"] = {
322322,
},
["Kill Credit: Stolen Missives delivered"] = {
322152,
},
["Gegenstände löschen"] = {
322153,
323770,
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
["Carry Bundle of Letters [DNT]"] = {
322234,
326993,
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
405166,
},
["Faseriger Auswuchs"] = {
322254,
322272,
322290,
331531,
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
342093,
473788,
},
["Luftunterstützung"] = {
322363,
322426,
322428,
322430,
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
322417,
328170,
},
["Captured Glimmerfly - Maintain Cosmetic Visuals"] = {
322419,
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
["[DNT] Display Color Override"] = {
322472,
},
["Seuchenschmettern"] = {
322474,
322479,
322480,
322481,
322482,
322483,
322484,
322485,
331289,
331290,
1264287,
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
326278,
326281,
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
322570,
},
["Fixierung durch 'Beute markieren'"] = {
322572,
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
["Schattenstahlbeinschützer"] = {
322591,
},
["Schattenstahltaillenschutz"] = {
322594,
},
["Schattenstahlarmschützer"] = {
322595,
},
["Gedankenverbindung"] = {
322649,
331432,
},
["Säureausstoß"] = {
322651,
322654,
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
["Spektralplagegeist abbrechen"] = {
322710,
},
["Gebrochenes Sündenlicht"] = {
322711,
322913,
322918,
323006,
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
["Adjust World State: Bonus Happiness (JDA)"] = {
322728,
},
["Träumender Ansturm"] = {
322752,
322765,
322769,
322770,
345462,
},
["Folgt mir"] = {
322755,
431848,
},
["Geringer Sündenstein"] = {
322764,
322970,
},
["Fanatischer Beschuss"] = {
322768,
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
["Hängenden Haken anleinen"] = {
322804,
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
},
["Finsterer Zunder"] = {
322847,
},
["Feuerbrandflux"] = {
322848,
},
["Manafresserlatz"] = {
322849,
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
336748,
364469,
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
322969,
322976,
323891,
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
322982,
},
["[DNT] Summon Bell"] = {
322979,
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
325010,
},
["Teesorten diskutieren"] = {
325015,
},
["Aroma genießen"] = {
325016,
},
["Leerengebunden"] = {
323008,
1225745,
1225786,
},
["Animaschild"] = {
323013,
333874,
},
["Heiliges Versengen"] = {
323017,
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
["Gästeliste"] = {
323073,
},
["Bösartige Resonanz"] = {
323075,
323092,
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
},
["Rohanima"] = {
323080,
330683,
336562,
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
["Schleimis reibungsfreie Beschichtung"] = {
323536,
},
["Maldrazitkristall beschwören"] = {
323093,
},
["[DNT] Missile"] = {
342221,
420489,
421585,
421586,
421588,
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
323124,
323126,
323223,
},
["Dunkler Flug"] = {
339020,
339994,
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
["Animasternensturm"] = {
323576,
345503,
},
["Reiner Ton"] = {
323127,
323128,
},
["Telekinetische Abstoßung"] = {
323129,
323134,
323135,
},
["Bewildering Pollen (Lockout Aura)"] = {
323145,
},
["[DNT] Ping Alexandros and Xandria to Fight Antolyte"] = {
323147,
},
["Die Dunkelheit begrüßen"] = {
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
324624,
},
["Maldrazitlaserkraft"] = {
323175,
},
["[DNT] General Trigger 6 - Distract"] = {
323176,
},
["Tränen des Waldes"] = {
323187,
323203,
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
["Aura Cast Unit Test"] = {
323214,
},
["Animaerneuerung"] = {
323395,
323400,
},
["Entfesseltes Leid"] = {
323230,
323232,
1236954,
1236955,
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
},
["Anhaftende Dunkelheit"] = {
419670,
},
["Xandrias Urteil"] = {
323403,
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
328791,
328861,
328872,
328893,
343986,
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
["Exit Vignette"] = {
323439,
},
["Vignette Area Trigger"] = {
323440,
},
["Versteckter Stolzschwächungseffekt"] = {
323441,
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
["Energieerfüllt"] = {
323463,
332535,
373805,
376128,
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
["Kyrianisches Bombardement"] = {
323493,
323494,
323519,
334908,
334910,
353231,
},
["Mythischer Animabombeneffekt"] = {
323495,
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
},
["Unersättliche Raserei"] = {
337045,
},
["Statue eines steingeborenen Schlägers"] = {
323550,
},
["Credit - Sinstone A Examined [DNT]"] = {
323555,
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
},
["Violette Fontäne"] = {
323566,
1216110,
},
["Seuchensturm"] = {
328031,
330098,
331922,
444174,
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
["Spektrale Prozession"] = {
323597,
323743,
},
["Honighupfambrosia"] = {
323603,
},
["Honighupfen"] = {
323604,
},
["Heimsuchende Fixierung"] = {
323605,
323656,
},
["Dunkle Verwüstung"] = {
324170,
1304925,
1304929,
1304930,
1304947,
1316062,
},
["Seelentreter"] = {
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
337431,
345396,
345422,
348302,
362221,
370973,
1227669,
1227809,
1227811,
1227838,
1227847,
1237067,
1245835,
1252509,
1252535,
1301674,
1305801,
1305802,
1305805,
1305808,
},
["Schlundberührter Speichel"] = {
323643,
323644,
323645,
},
["Holding Mushroom 1 [DNT]"] = {
323653,
},
["Gasiger Ausbruch"] = {
323661,
323664,
341695,
341696,
},
["Metzelgift"] = {
323658,
},
["Kyrianische Zauber"] = {
323663,
},
["Credit - Sinstone B Examined [DNT]"] = {
323671,
},
["Credit - Sinstone C Examined [DNT]"] = {
323672,
},
["Gedankenspiele"] = {
337051,
},
["Verheerende Schläge"] = {
323675,
323676,
},
["Grasping Rift Creature Cosmetics"] = {
323686,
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
335365,
335368,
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
323879,
},
["Ewige Grenzen"] = {
323923,
},
["Spiegelteleport: Glutdistrikt"] = {
323763,
},
["Konvokation der Geister"] = {
337433,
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
["Stand Var 0"] = {
323805,
},
["Durchdringendes Verschwimmen"] = {
323810,
323821,
335915,
},
["Piercing Blur Cosmetic Shadowy Visual"] = {
323814,
},
["Rächerin der Verschmähten"] = {
323816,
},
["Ewiges Bollwerk - oben"] = {
323820,
},
["Infused - TESTING VISUALS"] = {
323830,
},
["Verdammte Wiederbelebung"] = {
323835,
323837,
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
},
["Kunde von Nathria"] = {
323858,
323859,
},
["Virulentes Eingraben"] = {
323860,
},
["Marileths Seuchensäckchen"] = {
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
["Nebelumhüllung"] = {
323881,
323888,
},
["Seele auslöschen"] = {
323890,
323994,
325114,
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
["Teleport: Sitz des Primus"] = {
323912,
324272,
338624,
345729,
},
["Steingeborener hält Animakanister"] = {
323922,
},
["Zum Garten des Ardenwalds teleportieren"] = {
323933,
324002,
},
["Waffe plündern"] = {
323937,
323955,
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
["Ermächtigter Tigerblitz"] = {
323999,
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
["Dunkelmond-Karte der Unbeugsamkeit"] = {
324039,
},
["Spritzer des Teamgeists"] = {
324040,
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
["Kill Credit: For Honor"] = {
324077,
324078,
},
["Summon Vol'jin (DNT)"] = {
324080,
324081,
},
["Glänzendes Strahlen"] = {
324092,
325747,
325752,
327107,
337778,
372986,
},
["Gramlederrüstungsset"] = {
324087,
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
["Mittlerkiste aktivieren"] = {
324111,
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
335931,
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
["Summon Shadra (DNT)"] = {
324267,
324268,
},
["[DNT] Crown and Seed Cosmetic"] = {
324275,
},
["[DNT] Vyraz Spawns Ping"] = {
324276,
},
["[DNT] Marileth Ping"] = {
324279,
},
["Eindämmungszelle"] = {
324281,
345763,
345764,
345765,
348031,
348032,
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
324317,
},
["[DNT] Heirmir Ping"] = {
324313,
},
["Abtrünnigenstab"] = {
324316,
},
["Ember Court: Owner Aura (Periodic) [DNT]"] = {
324318,
},
["Kill Credit [DNT]"] = {
334029,
334395,
338355,
338725,
338830,
339138,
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
371658,
374404,
377916,
382198,
382881,
384199,
385430,
385437,
385439,
385445,
385447,
385526,
387530,
388494,
390390,
398169,
398554,
398972,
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
401499,
404253,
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
["Zwielichtverfolgung"] = {
324367,
},
["Gedämpfter Beschuss"] = {
324368,
324369,
},
["Kalte Sense"] = {
324381,
},
["Frostige Stacheln"] = {
324387,
},
["Grabesstacheln"] = {
324390,
},
["Rapier angelegt"] = {
324404,
},
["[DNT] Eat Me"] = {
324410,
},
["Draining Essence (DNT)"] = {
324411,
335387,
335391,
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
["[DNT] Test Sound Anima Bastion Channel Beam"] = {
324446,
},
["Reißendes Verwunden"] = {
324447,
},
["Gramledergeschirr"] = {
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
327472,
327473,
327482,
327485,
327493,
328467,
328470,
328471,
338007,
338009,
338012,
},
["ZIEL: Gruppe 2"] = {
324476,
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
346526,
346527,
346584,
346802,
},
["Angeleinte Glimmerfliegen"] = {
324537,
324551,
330812,
359105,
},
["ZIEL: Sackgasse 4"] = {
324538,
},
["Im Spießrutenlauf"] = {
324539,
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
["Reverse Cast: Lost Sybille Ride [DNT]"] = {
324555,
},
["Credit - Dredger 1 (Cob)  Questioned Credit  [DNT]"] = {
324556,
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
["Reverse Cast: Vulca Ride [DNT]"] = {
324577,
},
["Anfängerzauber"] = {
324578,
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
["Paragon der Demut beschwören"] = {
324653,
},
["[DNT] Kneel Stun"] = {
324655,
},
["[DNT] Ruiner Smash"] = {
324658,
},
["[DNT] Combat Tracker"] = {
324668,
376809,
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
337069,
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
["Verderbnis - Tödlicher Schwung 2"] = {
324837,
},
["[DNT] Ping Xandria and Draka to Chat"] = {
324838,
},
["Verderbnis - Tödlicher Schwung 3"] = {
324839,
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
["Send Event - Ta'eran"] = {
324916,
},
["Klumpenwurf"] = {
324920,
},
["Dornenausbruch"] = {
324923,
341895,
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
335932,
},
["Aus Fleisch"] = {
325029,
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
["Horn der Wilden Jagd"] = {
325268,
},
["Dem Feind trotzen"] = {
372126,
372127,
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
339073,
339100,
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
1248716,
1263353,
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
325186,
341130,
341183,
341249,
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
["Chi-Ji den Roten Kranich beschwören"] = {
325211,
343818,
343821,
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
335937,
},
["Glyphe der Zerstörung"] = {
325219,
},
["Chaotische Chiffre"] = {
325220,
},
["Animainjektion"] = {
325223,
},
["Giftklingenfächer"] = {
325230,
},
["[DNT] Vision"] = {
325231,
358840,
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
351872,
},
["Meister des Todes"] = {
408375,
},
["Brennende Lust"] = {
325263,
},
["Ergebener Zorn"] = {
325272,
},
["Sesshafte Macht"] = {
325276,
},
["Faule Schnelligkeit"] = {
325282,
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
335942,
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
["Eliterune aktivieren"] = {
325313,
325317,
},
["Hastige Bewegung"] = {
325316,
},
["Sünde des Neids"] = {
325320,
},
["[DNT] Scene - Kyrian Ambush"] = {
325323,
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
331241,
335027,
335064,
352195,
353406,
},
["[DNT] Placeholder RTC - Week 7"] = {
325358,
},
["Ritus der Vorherrschaft"] = {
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
331911,
331968,
331969,
331970,
341621,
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
["Open Door + Reset All [DNT]"] = {
325398,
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
},
["[DNT] Bootus Conversation"] = {
325414,
},
["Shadowlands Soul - Anim Replacements [DNT]"] = {
325416,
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
327133,
},
["[DNT] Event: Calcis Ambush 03"] = {
325546,
},
["Giftklingen"] = {
331742,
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
325565,
325569,
325572,
326744,
},
["Interact  (Summon Saddle Ready Tauralus)"] = {
325573,
},
["Segen der Königin erwarten"] = {
325583,
},
["Von der Winterkönigin gesegnet"] = {
325585,
},
["Beschwören: Gräberbedrohungen"] = {
325588,
345906,
345954,
},
["Schattenfragmente"] = {
325593,
325611,
327125,
335307,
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
336678,
337138,
337366,
337489,
339387,
339568,
339817,
340372,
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
1234261,
1234263,
1234264,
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
403382,
408487,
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
["Zügelloses Übel"] = {
325717,
325750,
},
["Combopunkt hinzufügen"] = {
325720,
},
["Animakonflux"] = {
325726,
337263,
},
["Adaptiver Schwarm"] = {
335935,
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
331975,
331976,
331977,
331980,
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
["Teleport: Hallen der Sühne"] = {
325777,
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
["Toxische Wolke"] = {
325811,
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
["Samen von Revendreth"] = {
325845,
},
["Frostzustand"] = {
325847,
},
["List Marker Ping"] = {
325853,
},
["Knochentornado"] = {
325854,
},
["Ätzende Kugel"] = {
452818,
},
["Machtfarbe"] = {
325856,
},
["Race Check for Critter (DNT)"] = {
325857,
325945,
},
["Sünde verschlingen"] = {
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
},
["Zellenkettenzug"] = {
325874,
329129,
},
["Leiche auslaugen"] = {
325880,
},
["Peinerfüllte Schreie"] = {
326038,
326042,
},
["Thanikos fliegt weg"] = {
325884,
},
["Nachbeben der Ahnen"] = {
337446,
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
331588,
331589,
331590,
332674,
332675,
332676,
},
["Sünden der Vergangenheit"] = {
326036,
332494,
332495,
332496,
339610,
},
["Kolossfahrzeug beschwören"] = {
325930,
},
["Bewegungsunfähig."] = {
325933,
},
["Countdown für die Spriggans"] = {
325944,
325951,
},
["Schleim werfen"] = {
325947,
326245,
},
["Zur Arena teleportieren"] = {
325949,
334133,
334134,
351893,
357627,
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
["Thanikos beschwören"] = {
325962,
},
["Dimitris Ritual"] = {
325963,
},
["Schlundsprung zu Ve'nari"] = {
325968,
325969,
},
["[DNT] Dummy Missile"] = {
325970,
325991,
327171,
1224490,
1224520,
1224522,
},
["Anima Disabled [DNT]"] = {
325971,
},
["Souls Disabled [DNT]"] = {
325972,
},
["Fighting Disabled [DNT]"] = {
325973,
},
["Healing Disabled [DNT]"] = {
325974,
},
["Buffing Disabled [DNT]"] = {
325976,
},
["Ritualtod"] = {
325982,
},
["Zum Raum der Richterin teleportieren"] = {
325986,
},
["Blocker Aura: Lord Chamberlain Talking Head [DNT]"] = {
325987,
},
["Gertie Jr. tragen"] = {
325989,
325996,
},
["'Gertie Jr. tragen 'abbrechen"] = {
325990,
325997,
},
["Tjosten vorbereiten"] = {
325992,
330687,
330689,
},
["Anima erhalten"] = {
325995,
},
["Marsch der Bußfertigen"] = {
328222,
328264,
328274,
328277,
},
["Unauffällig bleiben"] = {
326002,
},
["Leichenstrahl"] = {
326004,
326006,
326025,
},
["Entrüstung"] = {
332724,
332734,
332746,
332749,
},
["Holzhelm"] = {
326007,
},
["P4 Transition PH [UNUSED]"] = {
326010,
},
["[DNT] Kill Credit: Help Kleia"] = {
326014,
},
["[DNT] Blue Jade Lightning State"] = {
326015,
},
["Healing Aura [DNT]"] = {
326023,
},
["Buffing Aura [DNT]"] = {
326026,
},
["Meisterschaftsphiole"] = {
326027,
},
["Cosmetic - Ready Spell Directed Channel (Holy)"] = {
326028,
},
["Quälende Flammen"] = {
326031,
},
["Unerbittliches Fressen"] = {
326032,
326047,
},
["Summon Herbert + Throg (DNT)"] = {
326033,
326034,
326035,
},
["[DNT] Revendreth Hologram"] = {
326037,
},
["Summon Bo (DNT)"] = {
326045,
326070,
326072,
},
["[DNT] Convo: Boss RP"] = {
326051,
},
["Essenz destillieren"] = {
326052,
},
["Urzeitliche Welle"] = {
335941,
398809,
},
["Aus dem Raum der Richterin teleportieren"] = {
326060,
},
["Teleport: Haus der Augen"] = {
326061,
},
["Teleport: Haus der Rituale"] = {
326063,
},
["Teleport: Haus der Seuchen"] = {
326065,
},
["Teleport: Sechsbeinpass"] = {
326071,
},
["Infusionskugel"] = {
326073,
326075,
},
["[DNT] Trigger Event"] = {
326074,
474723,
},
["Gabe der Infusorin"] = {
326078,
},
["Zu Behälter teleportieren"] = {
326084,
},
["Stechender Angriff"] = {
326090,
},
["Banner der vielzähligen Augen"] = {
326091,
},
["Animanetz"] = {
326139,
},
["[DNT] Fragment Shader"] = {
326095,
},
["Beschwören: Todesreißer"] = {
326097,
326111,
},
["[DNT] Delay Transition Out"] = {
326100,
326101,
},
["Essenz von Lysonia"] = {
326102,
},
["[DNT] Create Conversation"] = {
326103,
326130,
326131,
436228,
441030,
441069,
441194,
444637,
447452,
447454,
447455,
448321,
453272,
457488,
467191,
467192,
467193,
471498,
471501,
471502,
471503,
},
["Mueh'zala"] = {
326104,
326107,
326108,
326148,
326150,
326211,
327429,
327442,
327443,
327444,
327554,
334565,
334578,
334740,
334807,
334813,
},
["Apolon beschwören"] = {
326109,
},
["[DNT] Conversation Begin + Despawn Clones"] = {
326110,
},
["Apolon in Position"] = {
326112,
},
["Artemede in Position"] = {
326113,
},
["Artemede beschwören"] = {
326114,
},
["Teleport: Loch in der Wand"] = {
326115,
},
["Innerhalb der Rennstrecke"] = {
326118,
},
["Baine Cosmetic"] = {
326121,
},
["Nekrofeuerstoß"] = {
326125,
326126,
},
["Schleim tragen"] = {
326128,
},
["Randomize Name: Pride [DNT]"] = {
326129,
},
["Andauerndes Leid"] = {
326134,
339605,
},
["Bunny Aura [DNT]"] = {
326137,
},
["Helm platzieren"] = {
326140,
326141,
336284,
},
["Near Cage [DNT]"] = {
326142,
},
["Käfig der Demut"] = {
326144,
326145,
},
["Open Object [DNT]"] = {
326147,
},
["Close Object [DNT]"] = {
326149,
},
["Rammen!"] = {
326156,
326163,
},
["Realitätszersplitterung"] = {
327147,
},
["Lariontransportmittel rufen"] = {
326172,
326716,
326717,
},
["[DNT] Zap Construct"] = {
326189,
328752,
},
["Anima formen"] = {
326206,
},
["[DNT] Mod Speed Flight 150%"] = {
326214,
},
["Umgefallen"] = {
326217,
},
["Credit - Anima Container Emptied [DNT]"] = {
326218,
},
["Heimtückische Ängste"] = {
326261,
326262,
326264,
329436,
329439,
329440,
},
["Kriegsherrin Breka beschwören"] = {
326232,
},
["Summon Shuja Grimaxe (DNT)"] = {
326233,
},
["Summon Herbert Gloomburstl (DNT)"] = {
326234,
},
["Summon Wrathion (DNT)"] = {
326235,
},
["Horn erklingen lassen"] = {
326236,
326237,
},
["Maintain Summons: Soulbinds [DNT]"] = {
326238,
},
["Beschwören: Niya"] = {
326239,
},
["Beschwören: Traumweber"] = {
326240,
},
["Beschwören: Korayn"] = {
326241,
},
["Laute spielen"] = {
326244,
},
["Taktische Effekte"] = {
326246,
},
["Conversation - Workshop Event A"] = {
326255,
},
["Beherrschen"] = {
326267,
345181,
359710,
360697,
1252846,
1252860,
1260216,
1273084,
1273085,
1281780,
},
["Seelen einfangen"] = {
326265,
},
["Conversation - Workshop Event B"] = {
326268,
},
["Conversation - Workshop Event C"] = {
326269,
},
["Conversation - Workshop Event D"] = {
326270,
},
["Erkalten"] = {
326282,
},
["[DNT] Gutter Out"] = {
326283,
},
["[DNT] Bad Event Cooldown"] = {
326284,
},
["Credit - Tithed Anima from Interaction [DNT]"] = {
326286,
},
["Unvergleichliche Schläge"] = {
326293,
},
["Kill Credit: Soul Well"] = {
326296,
},
["Hit Me! [DNT]"] = {
326299,
},
["[DNT] Phase Set: Stunned Shade Boss"] = {
326301,
},
["Ride Wyvern (DNT)"] = {
326304,
},
["Stasis Trap Teleport Self"] = {
326305,
},
["Ride Wyvern Confirm (DNT)"] = {
326306,
},
["Kriegshorn des Barons"] = {
326314,
},
["Wuchtiger Schlag"] = {
326316,
},
["[DNT] Summon Shade"] = {
326317,
326318,
1254390,
1254391,
},
["[DNT] Shackled"] = {
326320,
},
["Animaritual"] = {
326321,
326327,
326331,
},
["[DNT] Convo: Shade Boss Stunned"] = {
326323,
},
["[DNT] Convo: Shade Stunned"] = {
326324,
},
["[DNT] Convo: Shade Boss Aggro"] = {
326325,
},
["[DNT] Despawn Pelagos"] = {
326328,
},
["[DNT] Ping: 10 Started"] = {
326330,
},
["Steward Name Override [DNT]"] = {
326333,
326336,
326337,
326338,
326339,
326340,
326341,
326342,
326343,
326344,
326345,
326346,
326347,
326348,
326349,
326350,
326351,
326352,
326353,
326354,
326355,
326356,
326357,
326358,
326359,
326361,
326363,
326364,
326365,
326366,
},
["[DNT] Shackle Shade"] = {
326334,
},
["[DNT] Clear Cooldown"] = {
326335,
},
["Credit - Double Tithed Anima from Interaction [DNT]"] = {
326378,
},
["Konstruktkörper: \"Neena\""] = {
326379,
},
["Konstruktkörper: \"Gasbeutel\""] = {
326380,
},
["[DNT] Summon Minion"] = {
326382,
338693,
},
["Hinter Kael'thas teleportieren"] = {
326383,
},
["Cosmetic Channeling on Kael'thas"] = {
326385,
},
["[DNT] Dominating"] = {
326388,
},
["Chaosfunkendeckung"] = {
326395,
},
["Drink Tea (Sitting) [DNT]"] = {
326401,
},
["[DNT] Ping: Calcis Escort End"] = {
326402,
},
["[DNT] Event: Calcis Escort End"] = {
326403,
},
["Konstruktkörper: \"Professor\""] = {
326406,
},
["Konstruktkörper: \"Zahnstocher\""] = {
326407,
},
["Konstruktkörper: \"Mama Tomalin\""] = {
326408,
},
["Zusammengenähter Überraschungskuchen"] = {
326448,
},
["Preserve summon (DNT)"] = {
326414,
},
["Kyrianerflügel"] = {
326415,
},
["Hängen"] = {
326416,
359817,
359842,
359857,
359872,
440305,
448284,
1290353,
1290376,
},
["Wind der Weisheit"] = {
326419,
369687,
},
["Beständige Glut"] = {
461145,
},
["Credit - Tithed Anima from Interaction Donation [DNT]"] = {
326431,
},
["Zum Transportraum teleportieren"] = {
326435,
},
["9.0 - Oribos - Intro - Credit for Quest 8"] = {
326436,
},
["Sündenbeben"] = {
326438,
326441,
},
["[DNT] Athanos Periodic Heal"] = {
326439,
},
["Cancel Followers [DNT]"] = {
326443,
},
["Vorsichtig entfernen"] = {
326445,
},
["Animiertes Stück"] = {
326447,
},
["Stück schnappen"] = {
326449,
},
["Treue Tiere"] = {
326450,
},
["Sünde animieren"] = {
326451,
326452,
},
["Kranz werfen"] = {
326458,
},
["Verfinsterte Singularität"] = {
326461,
326465,
},
["Eingrabender Stachel"] = {
326464,
326575,
},
["[DNT] Carry Jello Mold"] = {
326471,
},
["[DNT] DO NOT USE, REUSE ME"] = {
326476,
},
["[DNT] Holding Shard"] = {
326477,
},
["Wiederverwertbaren Gegenstand beschwören"] = {
326481,
},
["Wiederverwertbaren Gegenstand einsammeln"] = {
326485,
326487,
},
["[DNT] Quest Accept"] = {
326492,
464492,
464622,
1223274,
1223276,
1223279,
1223340,
1223463,
1223465,
1223833,
1224024,
1237704,
1265792,
1265811,
1277419,
},
["[DNT] Quest Complete"] = {
326493,
332579,
461889,
469857,
469858,
469859,
1239477,
1246448,
1248671,
1248768,
1266009,
1277213,
1277217,
1277542,
1284594,
},
["Seltsame Kugel"] = {
326494,
326496,
326497,
329252,
},
["Wiederverwertbarer Gegenstand"] = {
326495,
},
["Schlüssel angewendet"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["[DNT] Generic - Kyrian Nova"] = {
326505,
},
["Steward Spawn VFX [DNT]"] = {
326506,
},
["[DNT] Anima Hands"] = {
326515,
},
["Chordy rufen"] = {
326517,
},
["[DNT] Chosen Steward"] = {
326519,
326522,
326535,
},
["Signaturfähigkeit"] = {
326526,
},
["[DNT] Maintain Summon: Pelagos"] = {
326528,
},
["EotJ: Add Points (1500)"] = {
326533,
},
["[DNT] Teleport Up"] = {
326537,
334706,
359064,
366349,
400306,
},
["[DNT] Teleport Down"] = {
326539,
334705,
359063,
},
["Drinking Tea (Sitting Chair) [DNT]"] = {
326541,
},
["[DNT] Bell Missile 01"] = {
326543,
},
["[DNT] Vesiphone Channel"] = {
326545,
},
["[DNT] Bell Missile 02"] = {
326548,
},
["[DNT] Bell Missile 03"] = {
326549,
},
["Flug zum Tempel des Mutes"] = {
326551,
},
["Eipfleger Leh'go beschwören"] = {
326554,
},
["Brennende Verdammnis"] = {
326563,
},
["Play RTC: Maldraxxus Attack"] = {
326566,
326567,
},
["[DNT] Ping: Anduin/Sylvanas Scene"] = {
326569,
},
["Seelengebundene Ausrüstung"] = {
326570,
},
["Teleport zur oberen Plattform"] = {
326571,
326587,
},
["testevent (DNT)"] = {
326573,
},
["Unsterblichen Schemen befreien"] = {
326576,
326577,
},
["Botschafter von Torghast"] = {
326579,
},
["Blutroter Schlaghagel"] = {
326584,
326586,
341474,
341475,
},
["[DNT] Fix Beacon"] = {
326585,
},
["Reifsturm"] = {
326589,
},
["Leuchtfeuer reparieren"] = {
326594,
},
["[DNT] Beacon Working"] = {
326595,
},
["Auge des Kerkermeisters:|CFFff2020 +1.000 |R"] = {
326596,
},
["|CFF1eff00Stygia|R testen"] = {
326601,
},
["Panzerpfeile"] = {
326602,
326606,
326610,
},
["Schnellstoßgeschoss"] = {
326603,
326621,
326622,
},
["[DNT] Activating Beacon"] = {
326605,
},
["In Stein verwandeln"] = {
1235270,
1235271,
1235762,
},
["[DNT] Chained Anims"] = {
326608,
},
["Kriegsschwert"] = {
326609,
},
["[DNT] Credit: Right Lock Opened"] = {
326611,
326614,
},
["[DNT] Credit: Left Lock Opened"] = {
326615,
326616,
},
["Riding Choppy Booster Mk 5 (DNT)"] = {
326624,
326625,
},
["[DNT] Summon Anduin"] = {
326627,
326628,
327520,
429611,
},
["Summon Cork Fizzlepop (DNT)"] = {
326634,
},
["Summon Cork (DNT)"] = {
326635,
},
["Ausweidender Spurt"] = {
326641,
326642,
326644,
},
["[DNT] Ping: Shackled Soul"] = {
326649,
},
["Anima wiedergewonnen"] = {
326655,
},
["Schreckliche Barriere"] = {
326661,
},
["Von den Kyrianern ermächtigt"] = {
326663,
},
["Grüner Spritzer"] = {
326671,
},
["[DNT] Well 1 Cosmetic Fighters"] = {
326673,
},
["Cosmetic Sin Chanel"] = {
326676,
},
["Großmeisterruf"] = {
326682,
},
["Force Awesome In-Game Event"] = {
326685,
},
["Bürde der Sünde"] = {
326693,
338569,
361609,
365318,
365320,
},
["Hacken und Spalten"] = {
326694,
},
["[DNT] Break Will"] = {
326695,
334881,
},
["[DNT] Scary Pose"] = {
326702,
},
["Ermächtigung des Neids"] = {
326706,
326708,
326709,
326714,
326715,
326719,
342472,
},
["Läuternder Schmerz"] = {
327040,
},
["Kugelhalter"] = {
326711,
},
["Vehicle Aura"] = {
326720,
346154,
350341,
},
["Neidischer Beschuss"] = {
326721,
326722,
326781,
},
["[DNT] Ping: Tremaculum Portal Found"] = {
326724,
},
["Schlafteleport"] = {
326728,
},
["Pollen verstreuen"] = {
326729,
},
["Heilende Hände"] = {
326734,
},
["Gunst des Publikums"] = {
326736,
326738,
326740,
},
["Gunst des Klingenschwurs"] = {
326737,
},
["Gunst des Konstrukts"] = {
326739,
},
["Beutel voller gruseliger Krabbler"] = {
326751,
326752,
326753,
326754,
326755,
326762,
},
["[DNT] Test Spell TJS"] = {
326765,
},
["Kill Credit: Slimed Player"] = {
326766,
},
["PvP World Quest Kill Tracker"] = {
326767,
},
["Steinbehüter"] = {
1235809,
1237660,
1237670,
},
["Geisterdruiden in Bewegung"] = {
326772,
},
["Geisterdruiden in Bewegung abbrechen"] = {
326773,
},
["[DNT] Summon Theonara"] = {
326779,
},
["Verbleibende Wärme"] = {
326786,
},
["Cosmetic - ChannelCastOmni (Revendreth Anima + Devourer Magic)"] = {
326789,
},
["Strahlende Wiederaufladung"] = {
326790,
},
["Bogen auf Ziel abfeuern"] = {
326800,
},
["Rune der Sanguination"] = {
326801,
326805,
326808,
333114,
},
["[DNT] Well 2 Cosmetic Fighters"] = {
326803,
},
["[DNT] Negative Ping"] = {
326811,
387750,
},
["Cosmetic Illusion Behavior"] = {
326812,
},
["Erdrückende Präsenz"] = {
326825,
448843,
},
["[DNT] Play RTC: Meet the Archon"] = {
326828,
},
["Panzer härten"] = {
326830,
},
["Dem Zweifel erliegen"] = {
326834,
328441,
334039,
},
["Grausamer Schlitzer"] = {
326835,
},
["Schlüssel fallen lassen"] = {
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["Blutpreis"] = {
326857,
326988,
326994,
327373,
327436,
328527,
328842,
339188,
339196,
},
["Ruinöses Bollwerk"] = {
326853,
},
["Teleport - Sinfall"] = {
326854,
},
["Rune des Zauberschutzes"] = {
326855,
326864,
333115,
356337,
},
["Beschwören: Sündensturztransportmittel"] = {
326856,
},
["Beschwörung aufrechterhalten: Sündensturztransportmittel"] = {
326859,
},
["Gefallener Orden"] = {
327001,
328284,
329434,
330905,
335684,
339482,
347826,
},
["Cosmetic Ready2HL Aura"] = {
326862,
},
["TEST - Generic Bunny Spawn Aura (DNT)"] = {
326865,
},
["Nowhere to Hide: Ride Master Foreski Vehicle"] = {
326870,
},
["Plötzliche organische Störung"] = {
326871,
},
["Schleimtentakel"] = {
326872,
326873,
329667,
329673,
},
["Knöchelbisse"] = {
326874,
326875,
326878,
326879,
326922,
},
["Zerfetzte Knöchel"] = {
326876,
},
["Glimmerhufkirin"] = {
326877,
},
["Reitbarer Glimmerhufkirin"] = {
326880,
},
["Reitbarer Vulpinpirscher"] = {
326882,
},
["Reitbarer Larion"] = {
326883,
},
["Vulpinpirscher"] = {
326884,
},
["Larion"] = {
326885,
},
["Flüchtiges Sprinten"] = {
326886,
},
["Wilder Flug"] = {
326887,
},
["Eiskrone: Violetter Strahl"] = {
326893,
},
["Einfluss des Kerkermeisters"] = {
326894,
328048,
347790,
},
["Toten Venthyr absorbieren"] = {
326895,
},
["[DNT] Ward Activated"] = {
326896,
344379,
},
["[DNT] Ping: By and Down Started"] = {
326897,
},
["Prächtige Nebelillusion"] = {
326898,
},
["Steifarm"] = {
326900,
},
["Vom Steifarm getroffen"] = {
326901,
},
["[DNT] Kleia is Near"] = {
326902,
},
["Animagebundene Wickel"] = {
326903,
},
["[DNT] Pelagos is Near"] = {
326907,
},
["Cosmetic Devourer Rift"] = {
326908,
},
["Rune der Hysterie"] = {
326911,
326913,
326918,
333113,
},
["Einschränkende Zielerfassung"] = {
326912,
355426,
},
["Wachen der Venthyr absorbieren"] = {
326916,
},
["[DNT] Conversation: Assist Helene"] = {
326917,
},
["[DNT] Movement Force Cancel"] = {
326919,
},
["Cosmetic - Stealth Ready1H Breakable (Out of Combat)"] = {
326921,
},
["Devourer Absorb VFX Review"] = {
326927,
},
["[DNT] Broken Ground"] = {
326928,
},
["[DNT] Canoe"] = {
326929,
},
["Missile: Summon Manifestation - Darkhaven [DNT]"] = {
326931,
},
["[DNT] Cookfire"] = {
326932,
},
["[DNT] Big Drum"] = {
326935,
},
["Chains [DNT]"] = {
326936,
},
["Dreiklingenstoß"] = {
326941,
326947,
326949,
326954,
326978,
326981,
327025,
327038,
327054,
327156,
327212,
},
["[DNT] Helya's Tentacles"] = {
326942,
326943,
},
["[DNT] Baby Tauren"] = {
326944,
},
["Start Private TH Conversation"] = {
326955,
326957,
},
["[DNT] Ping Pelagos"] = {
326956,
336058,
367660,
},
["Cosmetic Writing w/ Quill"] = {
326962,
},
["Tobenden Gladiator beschwören"] = {
326963,
},
["Injured Ally - Kill Credit"] = {
326964,
},
["Nekrotische Verbindung"] = {
326965,
},
["Injured Ally - Credit Aura"] = {
326966,
},
["Welle der Seelen"] = {
326970,
326972,
326979,
327008,
327009,
},
["Tor schließen"] = {
326976,
350941,
},
["Rune des Ewigen Dursts"] = {
326977,
326984,
},
["Cosmetic - Eat/Drink (Trigger Emote)"] = {
326985,
},
["Knockback Test"] = {
326986,
},
["Holding Chisel + Slime Work (Sitting)"] = {
326989,
},
["Keltesh Absolution erteilen"] = {
326990,
},
["Dorniger Ring"] = {
326991,
},
["Periodic: Cast Missile  [DNT]"] = {
326992,
},
["Summon Manifestation - Darkhaven[DNT]"] = {
326995,
},
["Mischbaren Schlamm beschwören"] = {
326996,
},
["Abom Rider - Anim Overrides"] = {
326998,
},
["Fliegenfalle rufen"] = {
327003,
},
["Cosmetic - Eat Breakable (Orc Steak)"] = {
327010,
},
["Cosmetic Anima Drain (Venthyr Target)"] = {
327011,
},
["Cosmetic Anima Drain (Ghoul Target)"] = {
327015,
},
["Torghast: Hilfspfeil"] = {
327017,
},
["Depraved Harvest [DNT]"] = {
327018,
},
["Hackender Schlaghagel"] = {
327023,
327024,
},
["Schlurfen"] = {
327029,
},
["Credit - Participated in Atonement Ritual [DNT]"] = {
327031,
},
["[DNT] Clear Tracking Quests"] = {
327043,
327045,
327046,
398640,
417004,
422471,
},
["Animakonflux geplündert"] = {
327048,
},
["Seidenwurmlarven halten"] = {
327049,
},
["Ewigkeitspanzerung geplündert"] = {
327050,
},
["Archonischen Resonator geplündert"] = {
327051,
},
["[DNT] Eridia's Hammer"] = {
327053,
},
["Gormling halten"] = {
327060,
},
["Schleimhappen"] = {
327076,
327077,
327305,
327311,
327589,
327590,
327591,
327593,
327594,
327595,
339213,
339214,
339215,
339216,
},
["Rune der Apokalypse"] = {
327082,
327087,
333116,
},
["Der Traum des Schattens"] = {
327083,
},
["Ende der Träume"] = {
327084,
},
["Konstrukt wiederherstellen"] = {
327090,
329066,
},
["Monströse Unterstützung"] = {
327091,
},
["Credit - Questioned Soul of Keltesh [DNT]"] = {
327094,
},
["Bwonsamdi"] = {
327103,
327117,
327742,
327743,
327744,
327745,
327747,
327756,
327862,
329919,
329938,
331583,
334097,
334101,
334552,
334628,
334635,
334744,
},
["Faelinienstampfen"] = {
337436,
},
["Kaal wegstoßen, Teil 1"] = {
327106,
},
["Kaal wegstoßen, Teil 2"] = {
327109,
},
["Kaal wegstoßen, Teil 0"] = {
327111,
},
["Im Feuer gehärtet"] = {
327112,
},
["Im Traum"] = {
327113,
},
["Abgefüllte Manifestation"] = {
327120,
},
["Cancel Tempered by Fire Aura"] = {
327115,
},
["[DNT] Force Demon Creator to Summon Enemy"] = {
327118,
},
["[DNT] Summon Enemy"] = {
327119,
},
["[DNT] Fly Wounded"] = {
327121,
},
["[DEBUG] Add Sin Stack"] = {
327124,
},
["[DEBUG] Remove Sin Stack"] = {
327126,
},
["Fleisch reparieren"] = {
327127,
327130,
327134,
327884,
},
["Sabriel die Knochenspalterin"] = {
327136,
},
["[DNT] Corrupted Bell"] = {
327141,
327142,
327143,
},
["Zum Stein gerufen"] = {
327145,
},
["Schlundbodenebene"] = {
327150,
},
["[DNT] Talking Heads 01B"] = {
327152,
},
["Erster Gegner getötet"] = {
327167,
},
["Ping Overburdened Soul [DNT]"] = {
327168,
},
["[DNT] Ping Controller"] = {
327170,
473479,
1216752,
},
["[DNT] Kill Credit: All Burdens"] = {
327174,
},
["[DNT] Kill Credit: Fragment"] = {
327175,
},
["Zu Boss 1 fliegen"] = {
327176,
345725,
},
["Spiegel reparieren"] = {
327180,
},
["Zum Anfang fliegen"] = {
327181,
},
["Bedrohung der verrottenden Spore"] = {
327182,
327254,
},
["Zu Boss 3 fliegen"] = {
327183,
327184,
},
["Monströs"] = {
327187,
},
["Create Fractured Anima Crystal [DNT]"] = {
327190,
},
["Totem"] = {
327191,
},
["Emote Work"] = {
327198,
},
["UI: Miserable [DNT]"] = {
327199,
},
["UI: Uncomfortable [DNT]"] = {
327200,
},
["UI: Happy [DNT]"] = {
327201,
},
["UI: Elated [DNT]"] = {
327202,
},
["Atticus rufen"] = {
327204,
},
["[DNT] Scene: Jailer Intro"] = {
327205,
327206,
},
["[DNT] Carry Baine"] = {
327208,
},
["[DNT] Credit: Anduin Defended"] = {
327213,
},
["Atmosphäre: Schmuddelig"] = {
327214,
},
["Atmosphäre: Sauber"] = {
327215,
},
["Atmosphäre: Sicher"] = {
327216,
},
["Atmosphäre: Gefährlich"] = {
327217,
},
["Atmosphäre: Bescheiden"] = {
327218,
},
["Atmosphäre: Dekadent"] = {
327219,
},
["Atmosphäre: Aufregend"] = {
327220,
},
["Atmosphäre: Entspannt"] = {
327221,
},
["Atmosphäre: Leger"] = {
327222,
},
["Atmosphäre: Förmlich"] = {
327223,
},
["Lua Table Test"] = {
327226,
},
["Seuchenrülpsen"] = {
327234,
327235,
327236,
327237,
327239,
327272,
},
["Rückgratschmettern"] = {
327240,
},
["[DNT] Cinematic Scale"] = {
327244,
},
["Link"] = {
327245,
},
["Animaladung"] = {
340657,
350636,
350913,
},
["Zu Boss 4 fliegen"] = {
327250,
327265,
327266,
327268,
327269,
327281,
327283,
},
["Gormlingseinschlag"] = {
327260,
339635,
},
["Ride Gryphon Confirm (DNT)"] = {
327261,
},
["Animafalle"] = {
327287,
327295,
327322,
327621,
327622,
},
["Elementarumleitung"] = {
327277,
327282,
},
["Grüner Kultistenstrahl"] = {
327279,
},
["Kaltfront"] = {
327327,
327330,
382114,
},
["Richtiger Sprung"] = {
327285,
327286,
327288,
327290,
327292,
327293,
},
["1.500 Stygia"] = {
327289,
},
["[DNT] Toss Gormling"] = {
327291,
336070,
},
["Discover: VIP 16 [DNT]"] = {
327297,
},
["Select: VIP 16 [DNT]"] = {
327298,
},
["Unselect: VIP 16 [DNT]"] = {
327300,
},
["Select: VIP 17 [DNT]"] = {
327301,
},
["Discover: VIP 17 [DNT]"] = {
327302,
},
["Unselect: VIP 17 [DNT]"] = {
327304,
},
["Select: VIP 18 [DNT]"] = {
327306,
},
["Discover: VIP 18 [DNT]"] = {
327307,
},
["Unselect: VIP 18 [DNT]"] = {
327309,
},
["Select: VIP 19 [DNT]"] = {
327310,
},
["Discover: VIP 19 [DNT]"] = {
327312,
},
["Unselect: VIP 19 [DNT]"] = {
327314,
},
["Select: VIP 20 [DNT]"] = {
327316,
},
["Discover: VIP 20 [DNT]"] = {
327317,
},
["Unselect: VIP 20 [DNT]"] = {
327319,
},
["[DNT] Forsworn Avoidance"] = {
327323,
327324,
},
["Frosthagel"] = {
327325,
327326,
327338,
},
["[DNT] Picking Up"] = {
327328,
},
["[DNT] Can Pick Up Gormling"] = {
327335,
},
["Zurückkehrenden Gormling beschwören"] = {
327337,
339636,
346011,
},
["Sauber"] = {
327340,
327447,
330275,
336512,
},
["Gefährlich"] = {
327342,
327449,
},
["Bescheiden"] = {
327343,
327450,
333163,
},
["Dekadent"] = {
327344,
327451,
},
["Ihm nach!"] = {
327345,
327350,
327423,
},
["Aufregend"] = {
327346,
327452,
333322,
},
["Entspannt"] = {
327347,
327453,
336502,
389629,
400592,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["Leger"] = {
327348,
327454,
},
["Förmlich"] = {
327349,
327455,
335870,
},
["Temporale Krümmung"] = {
386539,
390627,
},
["Haselmaus Ecila"] = {
327352,
423852,
},
["Urgriff"] = {
327353,
327359,
327418,
327555,
335033,
344378,
344380,
344397,
344399,
344416,
},
["Leichenhund beschwören"] = {
333524,
},
["[DNT] Splints"] = {
327362,
},
["Fackel der Demut"] = {
327363,
},
["Beherrschung der Disziplinen"] = {
327371,
},
["Disciplinary Command - Frost Aura (DNT)"] = {
327366,
},
["Essbare Rotkappe"] = {
327367,
},
["Disciplinary Command - Fire Aura (DNT)"] = {
327368,
},
["Disciplinary Command - Arcane Aura (DNT)"] = {
327369,
},
["Seuchenwinde"] = {
327392,
327394,
327395,
327431,
327543,
329964,
329966,
},
["Sphere of Displacement Cosmetics"] = {
327410,
},
["Zweifel läutern"] = {
327417,
},
["Ihr wurdet gewarnt..."] = {
327421,
},
["Anmut des Einsamen"] = {
327425,
},
["Zum Ardenwald reisen"] = {
327428,
},
["Berührung des Schlunds"] = {
327430,
327433,
},
["Ping Tirnenn Greeter"] = {
327434,
},
["Blätter fallen"] = {
327435,
328768,
},
["[DNT] Ping Paragon"] = {
327445,
},
["[DNT] Instructor Ping"] = {
327460,
},
["Seuchenzustand"] = {
327466,
},
["Animaspritzer"] = {
327476,
},
["Cosmetic Sleep State"] = {
327477,
},
["Plague Cosmetic"] = {
327484,
},
["Runensammlung"] = {
327486,
},
["Seuchenkanalisierung"] = {
327487,
},
["Sumon Area Trigger"] = {
327488,
},
["Erweitertes Potenzial"] = {
327495,
},
["Slimed Cosmetic"] = {
327490,
327494,
328964,
},
["\"Welcome to Ardenweald\" Conversation"] = {
327500,
},
["[DNT] Uther Callout"] = {
327502,
},
["Gefiederte Fesseln"] = {
327513,
},
["[DNT] Cauldron Escort"] = {
327522,
},
["Portal zur Bastion"] = {
327523,
462556,
},
["Schadensimmunität"] = {
327526,
1297619,
},
["Mittlerkäfigblase"] = {
327529,
},
["Motte beschwören"] = {
327534,
},
["9.0 Ardenweald - Garden - Deity - Generic - Thank you"] = {
327535,
},
["Glorreiches Gebet"] = {
327536,
327563,
},
["Gefährlich argwöhnisch"] = {
327542,
},
["Slime Tentacle Cosmetic"] = {
327544,
327545,
327546,
327547,
},
["Marz rufen"] = {
327557,
},
["Mondbeere in Bewegung"] = {
327558,
},
["Mondbeere in Bewegung abbrechen"] = {
327559,
},
["Play Movie - Teleport"] = {
327570,
},
["Strahl, linke Hand"] = {
327572,
},
["Mittlerkäfigstrahl"] = {
327573,
},
["Ping Guards"] = {
327575,
327576,
},
["[DNT] Play RTC: Soulbind with Kleia"] = {
327578,
},
["Strahl, rechte Hand"] = {
327579,
},
["Rosenpustel rufen"] = {
331279,
351967,
},
["[DNT] Ping: DK Last Stand"] = {
327582,
},
["[DNT] Event: DK Last Stand"] = {
327583,
},
["Beschwören: Schmerz"] = {
327588,
},
["Nachtlilie entfernen"] = {
327592,
},
["Impeding Brood Spell Visuals"] = {
327602,
},
["Blutwalzer"] = {
327615,
327616,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
345436,
345439,
345442,
345443,
345444,
346824,
346833,
346836,
},
["Kill Credit: Start Scenario [DNT]"] = {
327620,
},
["Seelenbrecher"] = {
327646,
357925,
357927,
357929,
357931,
358273,
},
["Willkommen im Ardenwald"] = {
327652,
},
["Faewächter"] = {
337439,
},
["Cancel Hjalmar (DNT)"] = {
327663,
},
["[DNT] Event: Shacklers Spawn"] = {
327673,
},
["Spriggan beschwören"] = {
327696,
328425,
},
["[DNT] Conversation"] = {
327698,
327717,
327718,
327719,
328001,
348149,
348150,
348151,
348152,
348153,
348154,
348155,
348156,
358350,
358351,
365114,
365115,
365116,
365118,
365164,
365197,
365415,
368933,
368934,
368988,
406224,
406228,
406679,
406748,
406749,
406750,
407328,
407861,
407863,
416280,
417849,
421610,
421611,
421735,
422537,
429366,
429368,
434390,
455964,
455998,
456008,
456013,
456018,
456483,
456582,
456583,
456734,
457885,
459288,
462396,
462397,
463546,
472608,
472609,
472610,
472611,
1216510,
1226878,
1226985,
1227188,
1227774,
1231789,
1238157,
1239463,
1239473,
1239474,
1241681,
1241726,
1241802,
1241803,
1242809,
1243280,
1243283,
1243284,
1247634,
1247646,
1247694,
1248476,
1250883,
1259917,
1260234,
1260246,
1261582,
1261701,
1261848,
1262091,
1262296,
1262347,
1263024,
1264519,
1270912,
1276208,
1280885,
1282092,
1286095,
1286195,
1286220,
1286227,
1286374,
1286392,
1286409,
1286546,
1286587,
1286660,
1287037,
1292409,
1292410,
1292411,
},
["Durch den Spiegel"] = {
327712,
338738,
},
["Zu hohe Abgabe"] = {
327713,
},
["[DNT] Conversation Cover"] = {
327716,
400778,
400795,
},
["Dunkelhafenkutsche fahren - Aufräumen"] = {
327720,
},
["[DNT] Cosmetic Channel"] = {
327729,
327730,
327734,
343505,
1226593,
1226615,
1259405,
1259406,
1259448,
1259449,
1259478,
1259479,
1264056,
1264057,
},
["Symbol"] = {
327735,
327736,
327737,
327738,
},
["[DNT] Giggling"] = {
327746,
},
["[DNT] Summon Shackler 01"] = {
327748,
},
["[DNT] Summon Shackler 02"] = {
327749,
},
["[DNT] Summon Shackler 03"] = {
327750,
},
["[DNT] Summon Shackler 04"] = {
327751,
},
["[DNT] Summon Shacklers"] = {
327752,
},
["Seelenbrecherfalle"] = {
327753,
327755,
336575,
336579,
},
["Hoffnungsbrecherwaffen"] = {
327759,
},
["Negationsbrunnen"] = {
327761,
327762,
327765,
348040,
356922,
361254,
},
["Dissonante Glocken"] = {
327801,
327802,
327805,
},
["Kill Credit: First Cave"] = {
327776,
},
["Kill Credit: Followed the Fairy"] = {
327777,
},
["Bindende Sphäre"] = {
327778,
},
["Nachtjäger"] = {
327779,
327796,
327804,
327810,
327815,
327849,
332213,
334873,
361742,
361743,
361744,
361745,
361746,
361783,
361785,
366161,
366162,
366163,
366164,
366174,
378766,
},
["UI: Very Happy [DNT]"] = {
327781,
},
["Unerschütterliche Entschlossenheit"] = {
329570,
1273148,
},
["[DNT] Carry Maldraxxus Crate"] = {
327784,
},
["Unbeugsamer Schutz"] = {
327787,
327788,
334842,
},
["[DNT] Ping: Soul Anchor"] = {
327791,
328610,
},
["Conversation Start"] = {
327792,
327833,
327834,
327835,
327836,
},
["Urnenanimationen"] = {
327798,
},
["Ermächtigte Urne"] = {
327803,
},
["Cork beschwören"] = {
327807,
327964,
},
["Geheimnisvolle Verbindung"] = {
327809,
327816,
327817,
367321,
},
["Night Hunter"] = {
327813,
},
["Update Score [DNT]"] = {
327819,
},
["Kill Credit: Search For Clues"] = {
327822,
},
["Todespfefferfäulnis"] = {
327825,
},
["Verjüngender Zweig"] = {
327831,
343657,
},
["Baronin Vashjs Gunst"] = {
327847,
},
["Müll wegwerfen"] = {
327848,
469258,
},
["Baronin Vashjs Hochachtung"] = {
327850,
},
["Baronin Vashjs Segen"] = {
327856,
},
["Saronitsäckchen"] = {
327857,
330001,
},
["[DNT] Activating"] = {
327866,
327871,
327896,
},
["Schutt durchsuchen"] = {
327867,
},
["Cork Blubberplopp"] = {
327873,
343534,
},
["Seuchenschnabel"] = {
327878,
327882,
328029,
369254,
},
["[DNT] Kill Workshop Trash"] = {
327883,
},
["Ausbrechende Pein"] = {
1236965,
},
["Kristall der Phantome"] = {
328171,
},
["NICHT VERWENDET"] = {
330020,
330061,
330074,
333908,
},
["Bwonsamdis Eifer"] = {
331547,
},
["Saronitschmettern"] = {
327897,
},
["Registrierung abgeschlossen"] = {
327898,
},
["Flüchtige Geister"] = {
340756,
},
["Dramatisches Posieren"] = {
327900,
},
["Upgrade Catalyst To Epic (temp name)"] = {
327904,
},
["Mutwillige Zerstörung"] = {
327907,
327909,
352300,
352301,
400218,
414764,
414766,
},
["VIPs: First Greeting [DNT]"] = {
327908,
},
["Ardenwaldsamen"] = {
327910,
342202,
347694,
347758,
347759,
},
["[DNT] Boss Emote at Self"] = {
327917,
327919,
327931,
413949,
413950,
433730,
434632,
450897,
454994,
454995,
473908,
473914,
1237027,
1271781,
1280278,
1280592,
1308899,
1308900,
1308901,
1308920,
1308921,
1312015,
},
["Schattenschreckring"] = {
327920,
332039,
332074,
338978,
},
["Schattenschreckhalskette"] = {
327921,
332040,
332075,
338977,
},
["Bastionssamen"] = {
327924,
},
["Trigger the Trap"] = {
327927,
327929,
346740,
},
["[DNT] Hold Chains"] = {
327933,
},
["Ascheghul"] = {
327936,
},
["Koloss auslaugen"] = {
327950,
327951,
},
["Sense"] = {
327953,
343616,
343617,
343619,
343620,
343621,
},
["Phiole voll kondensierter Anima"] = {
327955,
327956,
327957,
327958,
327961,
},
["Bell Tribute Tracking Aura 01"] = {
327966,
},
["Steward Cooldown Reset [DNT]"] = {
327978,
},
["[DNT] Ping Clones"] = {
327986,
355399,
359441,
362004,
369242,
369245,
383702,
385433,
386337,
392852,
472669,
},
["[DNT] Cancel Conversation 01"] = {
327987,
},
["[DNT] Cancel Conversation 02"] = {
327988,
},
["[DNT] Cancel Conversation 03"] = {
327989,
},
["Resonante Erhebung"] = {
327994,
},
["Unzusammenhängende Erinnerungen"] = {
327996,
},
["[DNT] Override Volatile Faction"] = {
327997,
},
["Mod Speed -20%"] = {
327998,
},
["Mod Speed 50%"] = {
327999,
},
["Müll tragen"] = {
328006,
},
["Missile: Summon Trash Pile [DNT]"] = {
328007,
},
["Summon Trash Pile [DNT]"] = {
328008,
},
["Dump Trash [DNT]"] = {
328009,
},
["Smelly Trash Visuals [DNT]"] = {
328011,
},
["Moorbrüten"] = {
328017,
},
["Blutlausansturm"] = {
328018,
},
["Seuchenbohren"] = {
329240,
},
["Seuchenbohrerbasis"] = {
328020,
},
["Carry Barrel, Blue Goo, Pour"] = {
328026,
},
["Carry Barrel, Blue Goo, With Kneeling"] = {
328027,
},
["Seuchensturz gefressen"] = {
328028,
},
["Questioned Bela [DNT]"] = {
328030,
},
["Anima verschießen"] = {
328034,
},
["Saronitbombardement"] = {
328038,
328039,
328040,
},
["\"Aid for the Forest\" Conversation"] = {
328045,
},
["Kapseln im Wagen"] = {
328049,
},
["Waffe kanalisieren"] = {
328058,
328415,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 1h bag"] = {
328059,
},
["Federfuror"] = {
328062,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 4h bag"] = {
328063,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 8h bag"] = {
328064,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - weekly bag"] = {
328065,
},
["Kill Credit: Wagonmaster"] = {
328068,
},
["Rüstung schnappen"] = {
328069,
},
["Schlingbiss"] = {
328072,
328084,
},
["Fahrzeug aufrechterhalten abbrechen"] = {
328073,
},
["Fall der (Un)Würdigen"] = {
328079,
328086,
328089,
328090,
328091,
328103,
329864,
329866,
346432,
346436,
},
["Fall der Unwürdigen"] = {
328096,
328098,
334015,
},
["Choofa"] = {
328097,
332649,
334756,
},
["Vergessener Schmiedehammer"] = {
328099,
328126,
328128,
328130,
328131,
345608,
},
["Reverse Cast Ride Seat 8"] = {
328121,
},
["Segen des Sommers"] = {
337438,
},
["Unsterblicher Stein"] = {
328124,
},
["Futter für die Flamme"] = {
333483,
335934,
336862,
342357,
350644,
},
["Beeindruckender Einfluss"] = {
328136,
},
["Raid Rot Object Cosmetics"] = {
328157,
},
["[DNT] Reset Ping Aura"] = {
328164,
387568,
},
["Distanz aufrechterhalten"] = {
328165,
328168,
328182,
},
["Flag Flight Points"] = {
328167,
328194,
328200,
328202,
328207,
328223,
328226,
328227,
328238,
328246,
328247,
328249,
328255,
328267,
328356,
328358,
328359,
328361,
328364,
328366,
328371,
328373,
328375,
328376,
328379,
328381,
328384,
328385,
328386,
328387,
328388,
328419,
328420,
328426,
328428,
328449,
328455,
328459,
328460,
328469,
328478,
344387,
344390,
},
["[DNT] Player Tier Choice: Boss 1"] = {
328169,
},
["[DNT] Scene: Maw Exit"] = {
328172,
328173,
},
["Fungisturm"] = {
328177,
330423,
340480,
340633,
461446,
},
["Outline State"] = {
328183,
328184,
328185,
328186,
328187,
328188,
328189,
},
["Unteroffizier Krashj"] = {
328191,
},
["Choofa abbrechen"] = {
328199,
},
["Drohende Präsenz"] = {
328203,
},
["Hammer des Bezwingers"] = {
335939,
},
["[DNT] Ping Xandria to Fly Up in Separation Chamber"] = {
328208,
},
["[DNT] Begin Sin'dane Convo"] = {
328209,
},
["9.0 Ardenweald - Garden - Tutorial - Harvest Pod Kill Credit"] = {
328213,
},
["Schwarze Fanfare"] = {
328215,
328216,
328218,
328221,
328224,
},
["Dunkelschwingenrebellin"] = {
328220,
},
["Kill Credit: Master Sha'lor"] = {
328228,
},
["Chisel Stone [DNT]"] = {
328229,
},
["Wilde Geister"] = {
337434,
},
["Standing Portal Visual A"] = {
328232,
},
["9.0 Oribos intro - Activate Bastion Gate - Credit"] = {
328234,
},
["Grounded Portal Visual A"] = {
328235,
},
["Gräberwerkzeug"] = {
328241,
},
["Zersplitternder Rubin"] = {
328254,
335540,
},
["[DNT] Set World State: Tier 1"] = {
328259,
},
["Band der Freundschaft"] = {
458791,
},
["Kampfmeditation"] = {
1243097,
},
["[DNT] Set World State: Tier 2"] = {
328268,
},
["[DNT] Set World State: Tier 3"] = {
328269,
},
["[DNT] Set World State: Tier 4"] = {
328270,
},
["Segen der Jahreszeiten"] = {
440338,
},
["Flinkes Ausweichen"] = {
328286,
},
["Kyrianische Monstrosität"] = {
328294,
},
["[DNT] Maldracite Tracking Aura"] = {
328297,
},
["[DNT] Remove a Stack of Maldracite Tracking Aura"] = {
328298,
},
["[DNT] Maldracite Ping"] = {
328299,
},
["Sepsis"] = {
337440,
},
["[DNT] Summon Gormling"] = {
328311,
},
["Furorschlag"] = {
456278,
},
["Überladener Goliathkern"] = {
328321,
},
["Rekombobulierung"] = {
328324,
362730,
362732,
},
["Blutiger Wurfspeer"] = {
328325,
328351,
328392,
328393,
328396,
},
["Klammernde Spinne"] = {
328326,
},
["Wand schrubben"] = {
328329,
},
["Schemen zur Arena teleportieren"] = {
328333,
},
["Ritualkreis"] = {
344211,
346453,
401445,
428052,
},
["Beschwören: Malmor"] = {
328349,
},
["Wächter aufrechterhalten: Malmor"] = {
328350,
},
["[DNT] Ping Krusher"] = {
328352,
},
["Update PZone Auras - Demon Creator - Long Range"] = {
328354,
},
["Zeit zu gehen"] = {
328357,
348445,
1218046,
},
["[DNT] Sylvanas Poof"] = {
328360,
},
["[DNT] Flag Quest: Jaina's Staff"] = {
328372,
},
["Giftdurchbohrer"] = {
328380,
328394,
},
["Entladene Anima"] = {
328398,
328399,
},
["Tarnlinge"] = {
328400,
328402,
},
["Tarnling"] = {
328403,
},
["Maw Corpses (DNT)"] = {
328405,
},
["Summon Shandris Feathermoon (DNT)"] = {
328407,
328408,
},
["Einhüllende Netze"] = {
328475,
},
["Wurmlochteleport von A nach B, Deckung"] = {
328422,
},
["Wurmlochteleport von B nach A, Deckung"] = {
328423,
},
["Mondbeerenschlag"] = {
328430,
},
["Beschwören: Furchtspinner"] = {
328433,
},
["Aura der Einschüchterung"] = {
328435,
},
["Dauerhafte Betäubung/Tod"] = {
328436,
},
["[DNT] Teleport: Forlorn Respite"] = {
328439,
328440,
335263,
},
["Dauerhaft ertrunken/gehängt"] = {
328443,
},
["[DNT] Ping: Mouths of Madness Started"] = {
328444,
},
["Anschwellendes Crescendo"] = {
328450,
328451,
},
["Diminuendo"] = {
328452,
},
["Ketten anheben"] = {
328456,
},
["Dauerhaft ertrunken/aufgespießt"] = {
328457,
334963,
334965,
343650,
343651,
},
["Dauerhaft aufgespießt/betäubt"] = {
328464,
},
["Himmlischer Sprung"] = {
328474,
328488,
},
["[DNT] Teleport LFG Dungeon: Path of Ascension"] = {
328476,
333914,
336473,
342278,
},
["Blick auf das Ziel"] = {
328477,
328479,
},
["[DNT] Ping: Tentacles Kill DKs"] = {
328481,
},
["[DNT] Ping: DK Death"] = {
328482,
},
["Kill Credit: Droman Krelnor"] = {
328484,
},
["Kräftigende Dämpfe"] = {
328490,
},
["Feenduftkugel"] = {
328491,
328499,
},
["[DNT] Ping: Baine Recovers"] = {
328502,
},
["Gestohlene Erinnerungen"] = {
328504,
},
["Segen des Dunkelsprechers"] = {
328507,
},
["Kriegsbemalung der Vorkai"] = {
328508,
},
["Schlummernetz"] = {
328511,
328513,
},
["Gormflüsterer"] = {
328515,
},
["Panzerwache beschwören"] = {
328516,
},
["[DNT] Revendreth Anima Cloud"] = {
328517,
},
["Gnade der Archon"] = {
328521,
331963,
331965,
332422,
332463,
347460,
},
["Göttlicher Aufstieg"] = {
329541,
329543,
387560,
},
["Schneidende Winde"] = {
328541,
389874,
391731,
397037,
433084,
433088,
433089,
433102,
433104,
433105,
435232,
435233,
435234,
435235,
435237,
435241,
435243,
435244,
435245,
435246,
435247,
435248,
435249,
435250,
435251,
435252,
435253,
435254,
1217407,
1217408,
1217409,
1217410,
1217412,
1217413,
1248946,
},
["Nicht anvisierbar"] = {
328544,
},
["Statuenkollision"] = {
328551,
1237645,
},
["Kreuzfahrerin Renn beschwören"] = {
328552,
328554,
},
["Mueh'zalas Streitkräfte"] = {
328560,
328594,
333057,
},
["Ambush Phase"] = {
328561,
435506,
},
["Teleport: Die Burg des Meisters"] = {
328562,
},
["Teleport: Außenbereich von Sündensturz"] = {
328563,
},
["Ping Crusader Renn"] = {
328564,
328568,
},
["[DNT] Ping: Hidden Knives Complete"] = {
328565,
},
["Summon Quest Boss (DNT)"] = {
328569,
328570,
},
["Maw Explosion (DNT)"] = {
328571,
},
["Lodernde Woge"] = {
329515,
},
["Shandris Ping (DNT)"] = {
328577,
},
["Cleanup Area Triggers/Buffs"] = {
328581,
},
["Ruhm der Kyrianer"] = {
328582,
328587,
328588,
},
["Wichtkanalisierung"] = {
328589,
},
["Vorwärtstänzeln"] = {
328591,
333835,
343932,
344415,
},
["Rückwärtstänzeln"] = {
328592,
333836,
343933,
},
["Nach links gleiten"] = {
328595,
333837,
343931,
},
["Nach rechts schlenkern"] = {
328596,
333838,
343934,
},
["Macht wiederherstellen"] = {
328602,
},
["'Provost beschwören' erlernen"] = {
328604,
},
["Group Conversation: Ambush 3 Exit [DNT]"] = {
328608,
},
["Tribute Tracking Aura 02"] = {
328609,
},
["Conversation: Boss Spawn [DNT]"] = {
328611,
},
["Conversation: Boss Death [DNT]"] = {
328612,
},
["Sarah test"] = {
328613,
},
["Group Conversation: Ambush Boss Exit [DNT]"] = {
328617,
},
["Conversation: Speed Up [DNT]"] = {
328618,
},
["Ping: Start Boss [DNT]"] = {
328619,
},
["Theotar Diary: Blocker Aura [DNT]"] = {
328621,
},
["Theotar Diary: Kind [DNT]"] = {
328623,
328676,
},
["Theotar Diary: Funny [DNT]"] = {
328624,
328677,
},
["Theotar Diary: Mean [DNT]"] = {
328625,
328675,
},
["Theotar Diary: Flirty [DNT]"] = {
328626,
328678,
},
["Theotar Diary: Serious [DNT]"] = {
328627,
328674,
},
["Theotar Diary: Read 01 [DNT]"] = {
328628,
},
["Theotar Diary: Read 02 [DNT]"] = {
328631,
},
["Theotar Diary: Read 03 [DNT]"] = {
328632,
},
["Theotar Diary: Read 04 [DNT]"] = {
328633,
},
["Trank gießen"] = {
328640,
328641,
},
["[DNT] Bors Death Ping"] = {
328642,
},
["[DNT] Bors Lich Ping"] = {
328643,
},
["[DNT] Becoming - To Lich or Not To Lich"] = {
328644,
},
["Adrestes beschwören"] = {
328647,
},
["Shandris Linger (DNT)"] = {
328649,
},
["Reset Interaction [DNT]"] = {
328650,
},
["[DNT] Yar Ping"] = {
328652,
},
["Brennende Fixierung"] = {
328654,
328655,
},
["Quest Invisibility 29 (DNT)"] = {
328656,
},
["Schwelendes Gefieder"] = {
328659,
},
["[DNT] Impact Gormling"] = {
328668,
},
["Verbessertes Rollen"] = {
328669,
},
["Hastiges Provozieren"] = {
328670,
},
["Override Energy Bar Color + Energize (Orange)"] = {
328671,
},
["Theotar Diary: Clear All Writing Quests [DNT]"] = {
328672,
},
["9.0 Oribos intro - Activate Bastion Gate"] = {
328679,
},
["Tribute Tracking Aura 03"] = {
328681,
},
["Cancel Aura Points 0 @ Demon Creator [DNT]"] = {
328683,
357384,
},
["[DNT] Ping Steward 01"] = {
328694,
},
["[DNT] Ping Steward 02"] = {
328695,
},
["[DNT] Ping Steward 03"] = {
328696,
},
["[DNT] Ping Steward 04"] = {
328697,
},
["[DNT] Ping Steward 05"] = {
328698,
},
["[DNT] Ping Steward 06"] = {
328699,
},
["Klettern beginnen"] = {
328700,
},
["9.0 Maldraxxusbombe tragen"] = {
328701,
},
["Rankenleiter"] = {
328703,
328710,
},
["Schreiber"] = {
328706,
},
["Zerschmetterndes Blinzeln"] = {
328711,
328714,
328715,
328727,
},
["Play RTC: Audience with the Queen"] = {
328713,
328716,
},
["Kuppel des uralten Schattens"] = {
328718,
},
["Tödlicher Tanz"] = {
328725,
356608,
},
["Straßenmedaillon"] = {
328730,
},
["Phönixglut"] = {
328731,
1264565,
},
["Fragment des Strahlens"] = {
328753,
328754,
},
["Play RTC: Soulbind with Nadjia"] = {
328744,
},
["Kill Credit: Soulbind with Nadjia"] = {
328747,
},
["[DNT] Placeholder: Glittering Falls"] = {
328751,
},
["Energieniveau der Animaeichel"] = {
328765,
},
["Animaabsorption"] = {
328793,
},
["Credit: Speak with Moonberry"] = {
328771,
},
["Verschlingender Hinterhalt"] = {
328773,
},
["Seil halten"] = {
328775,
},
["Netzweberlied"] = {
328779,
328780,
328782,
},
["Edge of Annhiliation Cosmetic"] = {
328786,
349296,
},
["Seele tragen"] = {
328787,
330043,
},
["Seele werfen"] = {
328788,
},
["[DNT] Teleport: Frozen Throne"] = {
328796,
},
["Weltzerbrechende Bewegungskraft"] = {
328798,
},
["9.0 Oribos intro - Activate Bastion Gate - Overseer"] = {
328800,
},
["Schneide der Vernichtung, erzwungene Bewegung"] = {
328801,
},
["Anima Acorn 01 Empty (DNT)"] = {
328802,
},
["[DNT] Teleport to Middle"] = {
328804,
},
["[DNT] Teleport to Bottom"] = {
328805,
},
["Anima Acorn 01 Full  (DNT)"] = {
328812,
},
["Anima Acorn 02 Empty (DNT)"] = {
328814,
},
["Anima Acorn 02 Full (DNT)"] = {
328816,
},
["Anima Acorn 03 Empty (DNT)"] = {
328817,
},
["Anima Acorn 03 Full (DNT)"] = {
328818,
},
["Anima Acorn 04 Empty (DNT)"] = {
328819,
},
["Anima Acorn 04 Full (DNT)"] = {
328820,
},
["Anima Acorn 05 Empty (DNT)"] = {
328821,
},
["Anima Acorn 05 Full (DNT)"] = {
328823,
},
["Anima Acorn Determiner (DNT)"] = {
328824,
},
["[DNT] Bolvar Stand"] = {
328827,
},
["Ping - Demoralized Soldier"] = {
328828,
328838,
328922,
},
["Acorn Filled (DNT)"] = {
328829,
},
["[DNT] Dummy Interact Aura"] = {
328830,
},
["Tanz des Schnitters"] = {
328831,
328833,
},
["[DNT] Kill Credit: Chore"] = {
328834,
},
["[DNT] Ping Chore 01"] = {
328835,
},
["Gebieterische Präsenz"] = {
328839,
330545,
330546,
355228,
355231,
1305007,
1305008,
},
["Steward Hold Broom (NOT SWEEPING ANIM)"] = {
328841,
},
["[DNT] Cancel Channel Anima (Ritual Bones)"] = {
328843,
},
["Sterbende Wut"] = {
328846,
},
["Pod Filled (DNT)"] = {
328849,
},
["[DNT] Cancel Revendreth Anima Beam"] = {
328850,
},
["[DNT] Anima Canister Ping"] = {
328851,
},
["In Eisen geschlagen"] = {
328852,
},
["Schröpfender Biss"] = {
328857,
328887,
328912,
328914,
328915,
},
["Zayhad wecken"] = {
328862,
328881,
331633,
},
["Mondbeere abbrechen"] = {
328863,
},
["[DNT] Shard of Domination 01"] = {
328866,
359553,
},
["Kriechende Sünden"] = {
328884,
},
["[DNT] Shard of Domination 02"] = {
328874,
359554,
},
["[DNT] Shard of Domination 03"] = {
328876,
359555,
},
["[DNT] Shard of Domination 04"] = {
328877,
359556,
},
["Dormant -> Wake [DNT]"] = {
328883,
},
["Große Züchtigung"] = {
328894,
332871,
},
["Teleport: Kein Schlund"] = {
328886,
},
["[DNT] Shard Base FX"] = {
328888,
359552,
},
["[DNT] Shard of Domination Main"] = {
328892,
359557,
},
["Remornia"] = {
328895,
330871,
378018,
},
["[DNT] Domination Beam"] = {
328896,
},
["Maldrazit zerstören"] = {
328905,
},
["Neidischer Schimmer"] = {
328981,
},
["[DEBUG] Teleport Downstairs"] = {
328907,
},
["Animiertes Schwert"] = {
328916,
},
["Summon Dreamweaver (DNT)"] = {
328918,
328919,
},
["Weapon Rack [DNT]"] = {
328920,
},
["Blutverhüllung"] = {
328921,
340036,
343995,
},
["Faetransfusion"] = {
337441,
},
["Periodic Check Demon Creator Distance (DNT)"] = {
328924,
},
["Verwerfen"] = {
328931,
},
["Ihm nach"] = {
328932,
329099,
},
["Dunkle Magie beschwören"] = {
328938,
},
["TEMP MAW RUN"] = {
328943,
},
["[DNT] Necro Zone Ping"] = {
328949,
},
["[DNT] Blood Loss"] = {
328961,
},
["Dünger"] = {
328965,
434586,
},
["Distance Check (DNT)"] = {
328966,
328967,
328968,
},
["Cancel Dreamweaver (DNT)"] = {
328973,
},
["Animiertes Tempo"] = {
328978,
},
["Hanging Chain [DNT]"] = {
328982,
},
["Eifrig"] = {
328983,
328987,
},
["[DNT] Portal Trigger"] = {
328984,
329018,
},
["Standing Portal Visual B"] = {
328990,
},
["Grounded Portal Visual B"] = {
328991,
},
["[DNT] Ping Chore 02"] = {
328992,
},
["[DNT] Ping Chore 03"] = {
328993,
},
["[DNT] Ping Chore 04"] = {
328995,
},
["[DNT] Ping Chore 05"] = {
328996,
},
["[DNT] Ping Chore 06"] = {
328997,
},
["Echosonar"] = {
329002,
329005,
329362,
343022,
},
["Generalin Alver"] = {
329003,
333642,
},
["Signal zum Angriff geben"] = {
329006,
},
["Maestro"] = {
329009,
},
["Zum Rückzug rufen"] = {
329011,
},
["Quest Tracker Meatball"] = {
329025,
335483,
},
["[DNT] Maw Dissolve"] = {
329026,
352986,
},
["Missile: Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329029,
},
["Periodic: Cast Missile (Flavor, Level Up) [DNT]"] = {
329030,
},
["Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329031,
},
["Kelch heben - Gräber"] = {
329034,
},
["Guillotine <NYI>"] = {
329036,
},
["Smaragdgrüner Schlummer"] = {
329042,
378424,
},
["Jetpack Cosmetic Jump"] = {
329043,
329050,
329051,
329052,
329053,
},
["Credit/summon maintains: Speak with Moonberry"] = {
329054,
},
["Shadow Mending <NYI>"] = {
329056,
},
["Schrumpfende Sporen"] = {
329059,
},
["Ausdauersporen"] = {
329060,
},
["Stärkende Sporen"] = {
329062,
},
["Send Event: Flowers placed"] = {
329063,
},
["Credit: Flowers placed"] = {
329064,
},
["Beschwören: Mondbeere"] = {
329067,
},
["Water Walk Cosmetic"] = {
329068,
},
["Distance Check Aura"] = {
329069,
},
["Ping Fae to do Start Text (DNT)"] = {
329071,
},
["Ping Fae to do Leave Combat Text (DNT)"] = {
329072,
},
["Ping Fae to do Death Text (DNT)"] = {
329073,
},
["Hydra ausnehmen"] = {
329075,
},
["Credit - Nadjia is hiding [DNT]"] = {
329076,
},
["Update Zone Aura After 0.5 Sec (DNT)"] = {
329077,
345054,
},
["Nebliges Gebräu"] = {
329087,
},
["Beschwören: Verängstigter Sylvar"] = {
329091,
},
["Aufrechterhalten: Verängstigter Sylvar"] = {
329092,
},
["'Verängstigter Sylvar' abbrechen"] = {
329093,
},
["Beim Abbruch alles beenden"] = {
329094,
329403,
},
["Mittlerkurator, Kugel aufheben"] = {
329095,
},
["Broker Picked Up Orb Player Vehicle Record"] = {
329101,
},
["Schlachthorn"] = {
329102,
},
["[DNT] Pelagos Vehicle Cancel"] = {
329108,
},
["Telekinetischer Ansturm"] = {
329109,
329113,
329168,
329170,
329171,
329172,
329258,
1237642,
},
["[DNT] Kleia Vehicle"] = {
329114,
345564,
},
["[DNT] Kleia Vehicle Cancel"] = {
329115,
},
["[DNT] Mikanikos Vehicle"] = {
329117,
345565,
345570,
345571,
345724,
},
["[DNT] Mikanikos Vehicle Cancel"] = {
329118,
},
["Schatzbossplatzhalter"] = {
329119,
},
["[UNUSED]The Battle for Lordaeron: Unlearned Taxi to Nathanos atop the Gates of Orgrimmar"] = {
329120,
},
["Teleport: Kelchdistrikt"] = {
329125,
},
["Portal zum Ardenwald"] = {
329128,
462480,
},
["Portal nach Revendreth"] = {
329130,
1251565,
},
["Portal nach Oribos"] = {
329132,
329135,
332557,
359412,
361238,
},
["[DNT] Bron Pet"] = {
329133,
},
["Saat der Ausrottung fallen lassen"] = {
329134,
},
["[DNT] Start Encounter"] = {
329138,
329159,
329160,
343896,
343899,
343900,
343902,
343904,
343906,
343907,
343908,
343909,
343910,
},
["Ernteschlüssel"] = {
329140,
},
["Aufrechterhalten: Sprigganjagd"] = {
329141,
329148,
329150,
329152,
},
["Beschwören: Sprigganjagd"] = {
329143,
329149,
329153,
329154,
},
["Sprigganjagd abbrechen"] = {
329144,
},
["Seelengeschliffene Nieten"] = {
329146,
},
["Wächter beleben"] = {
329151,
},
["Deckung aufrechterhalten: Sprigganjagd"] = {
329155,
},
["Teleportdeckung"] = {
329157,
},
["Essenzregen"] = {
329162,
329164,
},
["Konsequenzen spüren"] = {
329176,
},
["Splitter tragen"] = {
329185,
329254,
329255,
329257,
361730,
361813,
361822,
361825,
},
["Unheilvolle Resonanz"] = {
329204,
329206,
329231,
},
["Ungebundene Seelenstärke"] = {
329207,
},
["Gormling anlocken"] = {
329209,
},
["Gefräßige Schlachterklinge"] = {
329213,
329214,
},
["Schleimsprung"] = {
329215,
329216,
329217,
330026,
335128,
},
["Staff Orders Done [DNT]"] = {
329218,
},
["Ping Faun [DNT]"] = {
329219,
},
["Create Guest List Item [DNT]"] = {
329229,
},
["Credit - Elevator Used [DNT]"] = {
329230,
},
["Vorpalia befehligen"] = {
329235,
329236,
},
["Maske des reinen Schreckens"] = {
329237,
},
["Explosives Phantom"] = {
329241,
329242,
},
["Wurzel der Ausrottung"] = {
329243,
329769,
329982,
},
["Moonberry Ping Self"] = {
329259,
},
["Oribos - Portal Between Floors - UP - South"] = {
329261,
},
["Etagenportal"] = {
329265,
347653,
347656,
},
["Verformter Spiegel"] = {
329268,
},
["[DNT] Play Conversation"] = {
329269,
330878,
359479,
359785,
361129,
361325,
361861,
363802,
363930,
363931,
364054,
364055,
364057,
364067,
364071,
364081,
365077,
365078,
365280,
367957,
367958,
368006,
368705,
368711,
368753,
368827,
368886,
369122,
371661,
373695,
373696,
373718,
373848,
373849,
374072,
374434,
374838,
374970,
377627,
383322,
383449,
383456,
384107,
386234,
389109,
389110,
394380,
414329,
418406,
421347,
434535,
435540,
435541,
440700,
440897,
441905,
470570,
470704,
470773,
1249264,
1250237,
1279017,
1279055,
1279388,
1279389,
1279390,
1281315,
1287158,
1288556,
1288827,
1320857,
},
["[DNT] Credit: Shard 01"] = {
329270,
},
["[DNT] Credit: Shard 02"] = {
329271,
},
["[DNT] Credit: Shard 03"] = {
329272,
},
["[DNT] Credit: Shard 04"] = {
329273,
},
["Kreischender Krug"] = {
329275,
329277,
329278,
347335,
},
["Credit - Other Books Found [DNT]"] = {
329279,
},
["[DNT] Event: Frozen Throne Phase Reset"] = {
329280,
},
["Revendreth Alpha Capper"] = {
329282,
},
["Umbralohrtrompete"] = {
329283,
},
["Credit - Book A (Divine) Found Credit  [DNT]"] = {
329285,
},
["Credit - Book B (Logic) Found Credit  [DNT]"] = {
329286,
},
["Credit - Book C (Varietals) Found Credit  [DNT]"] = {
329287,
},
["Musik der Bastion"] = {
344893,
344894,
344895,
344896,
344897,
},
["Kyrianische Harfe"] = {
329290,
},
["Kyrianische Instrumente: Gong der Güte"] = {
329291,
},
["Vorpalklingen"] = {
329292,
329297,
329311,
},
["Vorpalwunde"] = {
329293,
},
["Attrappe - nur friedlich"] = {
329294,
},
["Gefräßiges Miasma"] = {
330578,
332900,
},
["Schreckenszorn"] = {
329296,
},
["Reif des Pandämoniums"] = {
329300,
},
["Animasalve"] = {
329301,
},
["Vorpal Blades Sword Cosmetic"] = {
329302,
},
["Vorpalklingendeckung"] = {
329303,
},
["Statue Tribute Tracking Aura 001 - Vestibule of Eternity"] = {
329313,
},
["Vorpalklinge"] = {
329315,
},
["Dreamtenders Move (DNT)"] = {
329317,
},
["Totstellen (Sitzen)"] = {
329320,
},
["Zerschmetterte Anima"] = {
329323,
},
["Receive Animacone (DNT)"] = {
329327,
329342,
},
["Grundlagen des Gräberbaus"] = {
329329,
},
["Anreichern"] = {
329331,
1281690,
},
["Zeternder Totenschädel"] = {
329335,
},
["Zorn des Kerkermeisters"] = {
329338,
329339,
347208,
1234582,
},
["Copy Item Visuals Example"] = {
329341,
},
["Finished Infusing (DNT)"] = {
329343,
},
["Credit: Speak with Korenth"] = {
329344,
},
["Signet der Gequälten Könige"] = {
329345,
347829,
382949,
382950,
},
["Harmonische Harfe"] = {
329348,
329354,
329472,
},
["No Drinking [DNT]"] = {
329355,
},
["Overburdened [DNT]"] = {
329359,
},
["Scoreboard [DNT]"] = {
329363,
},
["[INTERNAL, DNT] Blood Full"] = {
329371,
},
["[INTERNAL, DNT] Blood Empty"] = {
329372,
},
["Credit: Speak with Corl"] = {
329389,
},
["Credit: Speak with Corl 2"] = {
329390,
},
["Pirscherfalle"] = {
329392,
329393,
},
["Pandämonium"] = {
387509,
},
["Credit: Speak with Upset Sylvar"] = {
329399,
},
["Credit: Examine Elder"] = {
329400,
},
["Schwarzer Regen"] = {
329409,
339908,
341460,
},
["Aufrechterhalten: Aufgebrachte Sylvar"] = {
329405,
},
["Beschwörung: Aufgebrachte Sylvar"] = {
329406,
},
["'Aufgebrachte Sylvar' abbrechen"] = {
329408,
},
["Cancel Phase Shift & Despawn"] = {
329412,
331832,
},
["Todesernter"] = {
329416,
329417,
359117,
},
["Die verlorene Kunst der Spiegel"] = {
329427,
},
["Schuppen des Traumas"] = {
329428,
329429,
},
["Gierige Lethargie"] = {
329449,
},
["Drop Plate [DNT]"] = {
329451,
},
["Ogundimus Faust"] = {
329452,
329454,
},
["[DNT] Ritual Stance"] = {
329476,
},
["Geschirr tragen"] = {
329477,
},
["Singende Steine des Kampfes"] = {
329482,
},
["Singende Steine der Tapferkeit"] = {
329483,
},
["Singende Steine der Einschüchterung"] = {
329484,
},
["Singende Steine des Mutes"] = {
329485,
},
["Singende Steine des Schreckens"] = {
329486,
},
["Paktfähigkeit des Ardenwalds"] = {
329487,
},
["Singende Steine der Zermürbung"] = {
329488,
},
["Singende Steine"] = {
329489,
},
["Lebensbarriere"] = {
329510,
},
["Abgetötete Erde"] = {
329534,
},
["Zufallseffekt"] = {
329535,
329546,
},
["Fauldornspross"] = {
329540,
329548,
},
["Essenz der Vorfahren"] = {
329537,
},
["Astralbollwerk"] = {
329538,
377933,
},
["Reingelegt!"] = {
329562,
},
["Essenzborn beschwören"] = {
329565,
},
["Flammen des Kessels"] = {
329572,
378266,
},
["Phiole der beruhigenden Wasser"] = {
329573,
},
["Tsunamirelikt"] = {
329576,
329579,
330988,
},
["Flasche mit wirbelndem Mahlstrom"] = {
329580,
350121,
},
["Trinkspruchgast"] = {
329581,
},
["Fragment werfen"] = {
384279,
},
["Braufestbierbrezel herstellen"] = {
329583,
},
["Kill credit and send swap event 1"] = {
329587,
},
["Fragmente der Obskurität"] = {
329588,
},
["Elementarkern"] = {
329590,
329591,
329592,
},
["Tauschereignis 2 senden"] = {
329594,
},
["Lebensraubendes Seerosenblatt"] = {
329595,
330512,
},
["Sprengladung gezündet"] = {
329600,
},
["In Aufruhr"] = {
329610,
},
["Aggro Conversation"] = {
329614,
},
["Leave Combat Conversation"] = {
329616,
},
["Die Direktive des Kerkermeisters"] = {
329628,
},
["Fixate Ping Spell"] = {
329629,
},
["Dunkelschwingenassassine"] = {
329630,
330340,
330341,
330342,
},
["Transformation: Dunkelschwingenassassine"] = {
329631,
330343,
330344,
330345,
},
["Lichterfülltes Ei"] = {
329632,
},
["Jägerkrallen"] = {
329635,
329642,
},
["Gehärtete Steingestalt"] = {
329636,
329808,
},
["Seelenschwächer"] = {
329645,
},
["Fahrzeug 1 benutzen"] = {
329653,
},
["[DNT] Missteps Lich Ping"] = {
329658,
},
["Animaberührter Biss"] = {
329672,
},
["Ping - Soldier Talk"] = {
329683,
},
["Klagende Fratze"] = {
329689,
},
["Drakas Schlachthorn"] = {
350536,
350537,
350539,
350540,
350546,
355358,
},
["Gravimetrischer Störer"] = {
329692,
330742,
339672,
341765,
},
["Ausdauernder Geist"] = {
329693,
},
["GGO - FX Test Beam"] = {
329694,
},
["Mit dem Chor beginnen"] = {
329697,
},
["Schwerer Rundumschlag"] = {
329698,
},
["Schreckenskugel"] = {
329703,
329704,
},
["Kriechende Tentakel"] = {
329707,
329709,
},
["Blutroter Chor"] = {
329807,
344803,
344820,
},
["Schreckenskugelzielerfassung"] = {
329712,
},
["\"Origins\" Dreamer Conversation"] = {
329713,
},
["Versklavtes Konstrukt befreien"] = {
329714,
},
["\"Future\" Dreamer Conversation"] = {
329715,
},
["Dunkelschwingenangreifer"] = {
329716,
342300,
342303,
342304,
},
["Transformation: Dunkelschwingenangreifer"] = {
329717,
342302,
342305,
342306,
},
["Moonberry's News (DNT)"] = {
329721,
},
["Raureifblut"] = {
329726,
},
["Steinformen"] = {
329727,
},
["Unbesudelbare Wasser"] = {
329732,
329767,
},
["Teilweise Rekonstruktion"] = {
329766,
},
["Ketten der Verheerung"] = {
329768,
329771,
329772,
336736,
336737,
},
["Zugespitzter Mut"] = {
335171,
335172,
},
["Verschlingerriss"] = {
329782,
356019,
},
["Peitsche des Todessehers"] = {
329789,
347646,
},
["Hysterischer Teleport"] = {
329790,
329871,
},
["Jetpack ein"] = {
329792,
},
["Schlundratten auf Eis"] = {
329793,
329794,
},
["Covenant Empower (DNT)"] = {
329795,
329876,
},
["Strang aus Zähnen und Krallen"] = {
329796,
},
["Verteidiger erschaffen"] = {
329797,
},
["Tiefenbebenstein"] = {
329798,
},
["Krautreif"] = {
329799,
},
["Stahlholzplatte"] = {
329800,
},
["Mondgeisteressenz"] = {
329802,
},
["Seuchengehärteter Balg"] = {
329803,
},
["Windströmung"] = {
329804,
},
["Schild der Geister"] = {
329805,
329806,
},
["Stachel des Eiswächters"] = {
329811,
329814,
},
["[DNT] Viren Ping"] = {
329812,
},
["[DNT] Kill Credit: Chest 1"] = {
329813,
},
["Affinitätssteine"] = {
329815,
334586,
334596,
334597,
334598,
},
["Flügel kosmetisch"] = {
329819,
},
["Reaktionsauslöser für Bastionsarena-PvP"] = {
329820,
},
["Todesglocke für Bastionsarena-PvP (nur Klang)"] = {
329821,
},
["[DNT] Random FX"] = {
329822,
329823,
},
["Armbrust animieren"] = {
329825,
},
["[DNT] Summon Jaina Tornado"] = {
329826,
},
["Standing Portal Visual C"] = {
329829,
},
["Grounded Portal Visual C"] = {
329830,
},
["Saaten der Ausrottung"] = {
340787,
},
["Anima Scoop"] = {
329837,
},
["Pflock"] = {
329842,
329881,
329882,
329884,
},
["Aufdeckungssicherheit"] = {
329854,
},
["[DNT] Jaina Tornado Visual"] = {
329856,
},
["Säckchen des Todessehers"] = {
329857,
},
["GGO - Test Decal"] = {
329859,
},
["Überwältigende Depression"] = {
329867,
},
["Schattengrifftotem"] = {
331532,
},
["Arkaner Wirbelwind"] = {
329874,
},
["Kette lösen"] = {
329880,
},
["Geschwärzter Felsbrocken"] = {
329883,
329886,
},
["[DNT] Test"] = {
329891,
373355,
418250,
430110,
438001,
464459,
465327,
465876,
466293,
1223990,
1226309,
1230329,
1255782,
1264092,
1283963,
},
["[DNT] Jaina Precast"] = {
329892,
},
["[DNT] Arcane Explosion"] = {
329893,
329894,
},
["Transport nach Oribos"] = {
329911,
},
["Transport zur Bastion"] = {
329932,
},
["Transport nach Maldraxxus"] = {
329935,
},
["Halsreif des Todessehers"] = {
329937,
329941,
},
["Transport zum Ardenwald"] = {
329942,
},
["Transport nach Revendreth"] = {
329945,
},
["Dimensionenriss, aktive Portale entfernen"] = {
329947,
},
["Transport zum Schlund"] = {
329948,
353627,
},
["Blut von Helden"] = {
329949,
329950,
},
["Trainiert"] = {
329954,
},
["Basaltgestalt abbrechen"] = {
329956,
},
["Granitgestalt abbrechen"] = {
329957,
},
["Petrusring"] = {
329959,
},
["Lycaras Handel"] = {
329960,
329961,
},
["Wütende Geister"] = {
329962,
1265962,
1266022,
1266023,
},
["Zügel des Todessehers"] = {
329963,
},
["Eid der Druiden"] = {
329968,
},
["Sylvatisches Amulett"] = {
329969,
},
["Orbitbrecher"] = {
329970,
383197,
1303480,
},
["[Internal, DNT] Cower Safety Infinite"] = {
329979,
},
["Client Scene Check (DNT)"] = {
329980,
},
["Movement Force Immunity Dummy"] = {
329981,
},
["Felsklaue"] = {
329985,
},
["Saroniterz"] = {
329988,
},
["Felshieb"] = {
329990,
},
["Vorpalklingen, regelmäßiger Bosseffekt"] = {
329993,
},
["Lebende Gegner überprüfen"] = {
329995,
},
["Gräberdiener"] = {
330002,
330107,
330139,
330294,
330978,
},
["Catch Player (DNT)"] = {
330007,
},
["Erfolgreicher Treffer"] = {
330009,
},
["Souls Small Placeholder"] = {
330015,
330017,
330018,
},
["Blocker Aura: Random Actions [DNT]"] = {
330028,
},
["Silberschlüssel des Provosten"] = {
330032,
},
["Befehl: Massaker"] = {
330041,
330042,
},
["Kohlenpfannen der Seelenwache"] = {
330046,
},
["Ping Guests"] = {
330047,
},
["Cosmetic Hanging Chain"] = {
330050,
331278,
},
["Activate Brazier [DNT]"] = {
330051,
},
["Ride Stag (DNT)"] = {
330052,
330054,
332776,
},
["Ping Dredger [DNT]"] = {
330053,
},
["Schmetterschlag!"] = {
330055,
},
["[DNT] Hold Runeblade"] = {
330070,
},
["Waffenverfolger"] = {
330075,
},
["Unbändiger Wechselbalg"] = {
330131,
330729,
330730,
330748,
330761,
330762,
330764,
330768,
},
["Statue Tribute Tracking Aura 002 - Annaros"] = {
330083,
},
["Möchte bedient werden"] = {
330084,
},
["Braucht Essen"] = {
330086,
},
["Braucht ein Getränk"] = {
330087,
},
["Seuchensturz"] = {
1242616,
1271974,
1271975,
},
["Zufriedenheit verringern"] = {
330093,
},
["Zerschmettern erlauben"] = {
330094,
},
["Vorkai Posessed Feign Death (DNT)"] = {
330097,
},
["Charge (DNT)"] = {
330108,
330121,
},
["[DNT] Ping: Weapon Rack"] = {
330109,
},
["Transformation: Gräberdiener"] = {
330110,
},
["Essen servieren"] = {
330113,
470309,
470311,
},
["Haut Euch"] = {
330117,
},
["Linken Edelstein erhalten"] = {
330119,
},
["Kill Credit: Happiness"] = {
330122,
330276,
347778,
},
["Getränke servieren"] = {
330123,
332818,
345368,
345370,
},
["Statue Tribute Tracking Aura"] = {
330124,
330732,
330930,
331020,
331025,
331394,
331397,
331424,
331682,
344036,
},
["Rechten Edelstein erhalten"] = {
330125,
},
["Relikt der Vergangenheit I"] = {
330134,
330144,
330149,
330154,
330159,
330164,
330169,
330174,
330180,
330186,
330191,
330196,
330201,
330206,
330211,
330216,
330222,
330227,
330232,
330237,
330242,
330247,
330252,
330257,
},
["Relikt der Vergangenheit II"] = {
330140,
330145,
330150,
330155,
330160,
330165,
330170,
330175,
330181,
330187,
330192,
330197,
330202,
330207,
330212,
330218,
330223,
330228,
330233,
330238,
330243,
330248,
330253,
330258,
},
["Relikt der Vergangenheit III"] = {
330141,
330146,
330151,
330156,
330161,
330166,
330171,
330176,
330183,
330188,
330193,
330198,
330203,
330208,
330213,
330219,
330224,
330229,
330234,
330239,
330244,
330249,
330254,
330259,
},
["Relikt der Vergangenheit IV"] = {
330142,
330147,
330152,
330157,
330162,
330167,
330172,
330177,
330184,
330189,
330194,
330199,
330204,
330209,
330214,
330220,
330225,
330230,
330235,
330240,
330245,
330250,
330255,
330260,
},
["Relikt der Vergangenheit V"] = {
330143,
330148,
330153,
330158,
330163,
330168,
330173,
330178,
330185,
330190,
330195,
330200,
330205,
330210,
330215,
330221,
330226,
330231,
330236,
330241,
330246,
330251,
330256,
330261,
},
["Herz des Todessehers"] = {
330179,
},
["Call RTC: Move Into Combat Phase 2 [DNT]"] = {
330265,
},
["Kael'thas Prison: Beams [DNT]"] = {
330266,
344833,
344839,
},
["Call RTC: Move Into Combat Phase 2 - Credit [DNT]"] = {
330267,
},
["Call RTC: Move Out of Combat Phase 2 [DNT]"] = {
330268,
},
["Schlammratte"] = {
330270,
},
["Kael'thas Prison: Chain Hands [DNT]"] = {
330272,
},
["Schlammratte bemerken"] = {
330273,
},
["Lycaras Schärpe"] = {
330274,
},
["Kill Credit: Kael'thas Released [DNT]"] = {
330277,
},
["Kael'thas Prison: Self [DNT]"] = {
330278,
},
["Souls Placeholder"] = {
330282,
},
["Starren des Verwüsters"] = {
330285,
},
["Beschworene Einheiten verschwinden lassen"] = {
330288,
},
["Frostüberbleibsel"] = {
330296,
},
["Animadurchquerung"] = {
330297,
},
["[DNT] Delete Armor on Abandon"] = {
330300,
},
["[DNT] Ping - Thales"] = {
330302,
330310,
330311,
},
["Kneel + Bow"] = {
330303,
},
["Kael'thas Prison: Break Out [DNT]"] = {
330304,
330313,
},
["Abgeprallt"] = {
330305,
330309,
},
["[DNT] Left Chain"] = {
330308,
},
["[DNT] Right Chain"] = {
330314,
},
["Zersplitterte Erde"] = {
330316,
330317,
330318,
330319,
},
["Beeilt Euch!"] = {
330320,
},
["Unergründliches Quantengerät"] = {
330363,
},
["Reißender Windstoß"] = {
330324,
},
["[DNT] Soul Siphon"] = {
330333,
346364,
346367,
346450,
355622,
},
["Area Smoke [DNT]"] = {
330339,
},
["[DNT] Torture Soul"] = {
330358,
},
["[DNT] Attack Soul"] = {
330362,
330365,
330369,
},
["Seelen spüren"] = {
330375,
},
["Cosmetic - Stealth ReadyCrossbow Breakable (Out of Combat)"] = {
330381,
},
["Knüppel des Wächters"] = {
330383,
346052,
381819,
},
["In Forbidden Library Area [DNT]"] = {
330384,
},
["Hämorrhagischer Hieb"] = {
330400,
},
["Blendende Asche"] = {
330402,
},
["[DNT] Ping - Abom"] = {
330413,
},
["Fleischreißerleine"] = {
330414,
},
["Flugtest"] = {
330431,
},
["Waffenhand auflösen"] = {
330439,
},
["Schrei des Schweigens"] = {
330440,
},
["[DNT] Maw Channel Omni"] = {
330444,
},
["Drain Nightseed (DNT)"] = {
330446,
},
["Körperlicher Bodenriss"] = {
330459,
},
["Drust Magic Leak (DNT)"] = {
330465,
},
["Toraura"] = {
330463,
339627,
},
["[DNT] Thales - Ping END"] = {
330464,
},
["Prophezeiung des Todes"] = {
330473,
330474,
},
["Sprungansturm \"Rückstoß\""] = {
330476,
},
["Sofort tötende Zone"] = {
330489,
},
["Gargoylegriff"] = {
330491,
},
["[DNT] Death Plane P2"] = {
330498,
},
["[DNT] Ping: \"Draw Out the Darkness\" Started"] = {
330503,
},
["Kali - Test Enchant Weapons"] = {
330504,
},
["Korayn beschwören"] = {
330505,
330506,
330979,
},
["Seele retten"] = {
331627,
341826,
342615,
363049,
363066,
},
["Erntehaken landen"] = {
330516,
},
["Bound Soul: Venthyr [DNT]"] = {
330519,
344827,
},
["Harvesting Hook Visual"] = {
330520,
},
["Soul Ritual: Soul to Well (Kael'thas) [DNT]"] = {
330522,
},
["Panzerplatten"] = {
330526,
357295,
},
["Fire Devourer Missile Cover"] = {
330527,
},
["Venthyr essen"] = {
330528,
},
["Kyrianischer Wurfspeer"] = {
330529,
},
["Beschwörung von Korayn abbrechen"] = {
330531,
},
["Gezackter Bolzen"] = {
330532,
},
["Steinstufe 3"] = {
330541,
},
["[DNT] Anima Ward"] = {
330543,
},
["[DNT] Escaping Soul"] = {
330547,
},
["[DNT] Stun Thrall"] = {
330549,
},
["9.0 Maldraxxuskyrianerschild tragen"] = {
330550,
},
["Mojo des Spruchwirkers"] = {
330551,
},
["Lauscher auf!"] = {
330552,
330554,
},
["Frostiger Splitter"] = {
330553,
},
["Soul Ritual: Manifestation to Soul (Kael'thas) [DNT]"] = {
330557,
},
["Kou"] = {
330564,
},
["Koa"] = {
330567,
},
["Spinalpunktion"] = {
330582,
330587,
},
["Todesblitzriss"] = {
330571,
347855,
},
["[DNT] Channel on Baine"] = {
330570,
},
["Von Hipokos verfolgt"] = {
330575,
},
["Hipokos"] = {
330576,
},
["Geschulte Augen"] = {
330577,
},
["Feuerjongleur"] = {
330579,
},
["Blutgebunden"] = {
330580,
},
["Bloodbound [UNUSED]"] = {
330581,
},
["Holding Animacone, 1 (DNT)"] = {
330591,
},
["Ping - Kua and Kou"] = {
330585,
},
["River Soul Random Bark"] = {
330589,
},
["Todesorkan"] = {
330606,
342941,
360708,
},
["Hand der Zerstörung"] = {
330613,
330622,
330625,
330649,
337854,
337855,
361786,
361787,
361791,
},
["Keine Bahre"] = {
330620,
},
["Trapped (DNT)"] = {
330623,
},
["Vile Eruption Front Precast"] = {
330626,
},
["Riesen beschwören"] = {
330628,
330629,
330645,
},
["Gravitationsdynamo"] = {
330630,
350234,
},
["Jägerschlag"] = {
330633,
330679,
330680,
330684,
345313,
435085,
435091,
},
["Both Ends Rear Precast"] = {
330637,
},
["Verlockender Käse"] = {
330638,
},
["Teleportierende Wurzeln"] = {
330639,
330644,
},
["Konvokation der Trauer"] = {
330686,
330869,
330870,
330872,
344850,
},
["Cosmetic - Combat Wound Loop - Breakable"] = {
330651,
},
["Flasche mit Fusel"] = {
330652,
},
["Dornenumhang"] = {
330653,
},
["Schriften von Lycara"] = {
330657,
330658,
330661,
330662,
330663,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr, Right Hand)"] = {
330660,
},
["Zweig von Lycara"] = {
330666,
330668,
},
["Cosmetic - Hold Lantern - (Venthyr, Right Hand)"] = {
330667,
},
["Sonderbares Dornendickicht"] = {
330670,
},
["Schaffernzünder"] = {
330671,
330674,
},
["Blutverschmierte Zähne"] = {
330672,
330673,
},
["Teleport (Exit Vehicle) [DNT]"] = {
330688,
},
["Fire Venthyr Missile Cover"] = {
330690,
},
["Ride (Tauren) [DNT]"] = {
330691,
347764,
},
["Wachsende Furcht"] = {
330701,
330727,
},
["Ping Wracked Scout"] = {
330707,
},
["Transmogrifikationsillusion erlernen"] = {
330714,
},
["Eat Venthyr Cover"] = {
330715,
},
["Speer stehlen"] = {
330717,
},
["9.0 Maw - Outdoor - Impossible Burden - Passenger - Aura"] = {
330728,
},
["Make Key Active [DNT]"] = {
330735,
},
["Runecarver Starting State (DNT)"] = {
330750,
},
["Drust Magic Dissipate (DNT)"] = {
330758,
330760,
},
["Summon Niya  (DNT)"] = {
330769,
},
["Summon Niya (DNT)"] = {
330771,
331841,
},
["Lichphylakterium"] = {
330952,
},
["Innerer Aufruhr"] = {
330776,
330777,
330778,
330799,
},
["Luftangriffe"] = {
330795,
330808,
330811,
},
["[DNT] Mawsworn Lance Visual"] = {
330796,
},
["Cosmetic Channel Behavior"] = {
330797,
},
["[DNT] Kyrian Assault"] = {
330800,
334181,
335067,
},
["Kill Credit: Broken Mirror Restored"] = {
330809,
},
["Geisterschritt"] = {
330817,
1238129,
1294101,
},
["Teleport: Vergessene Kammer"] = {
330818,
},
["Teleport: Verhüllte Zuflucht"] = {
330819,
},
["Skoldus beschwören"] = {
330832,
},
["Eingang beschwören"] = {
330844,
},
["Überladene Leitungen"] = {
330847,
},
["Falsche Tanzschritte"] = {
347218,
347219,
},
["Schleichende Eiskälte"] = {
330855,
330860,
},
["Tricks der Wilden Jagd"] = {
330856,
},
["Summon Fly-Out Bat"] = {
330857,
},
["Dungeon verlassen"] = {
330865,
330866,
345721,
345723,
},
["Remornia P3 Transition"] = {
330881,
330882,
330885,
},
["[DNT] Sneaky"] = {
330883,
},
["Ekphoras' Erscheinen"] = {
330886,
},
["[DNT] Ping - Mevix"] = {
330887,
},
["Abbild von Kaal beschwören"] = {
330892,
},
["Durchdringendes Verschwimmen vortäuschen"] = {
330893,
},
["Nach oben teleportieren"] = {
330902,
343197,
},
["Rottholzskarabäus"] = {
330904,
},
["Theater of Pain - Teleporter to the Top Cosmetics"] = {
330908,
},
["Trunk des Mitternachtsfeuers"] = {
330915,
330916,
},
["Tötungsnachrichten an Lufteinheiten senden"] = {
330917,
},
["Schläger beschwören"] = {
330918,
},
["Wütende Maske"] = {
342870,
342871,
},
["Verderbter Magieschlag"] = {
330922,
},
["Cosmetic - Explode, then Burn (4 seconds) (Small)"] = {
330925,
},
["[DNT] Cancel Kyrian Assault"] = {
330928,
},
["Finstere Reflexion"] = {
330939,
332909,
333979,
339178,
366166,
},
["Hemmender Schlag"] = {
330940,
},
["Eisiger Riss"] = {
330954,
},
["Großartige Tanzschritte"] = {
330960,
},
["Tanzende Narren"] = {
330964,
346826,
346827,
346830,
346846,
346856,
},
["Kader des Kastellans"] = {
330965,
346788,
346795,
346796,
},
["Vom Sockel springen"] = {
330974,
},
["Sprungpilz"] = {
330975,
331028,
331029,
331030,
331031,
336328,
336332,
336334,
342083,
344442,
},
["Schwebsporen"] = {
330976,
336326,
},
["Draining (DNT)"] = {
330977,
331053,
},
["Stolz läutern"] = {
330980,
},
["Theater of Pain Abom Small RP Jump Charge"] = {
330981,
},
["Set Myskia Taplist"] = {
330983,
},
["GGO - Test Spell - Dissolve"] = {
330985,
},
["Sanfte Phase"] = {
330990,
},
["Temp Phase Aura"] = {
330991,
},
["Geborgenen Prätor beschwören"] = {
330994,
330995,
},
["Summoned Salvaged Praetor - Abandon Vehicle"] = {
330996,
},
["Zur Tanzfläche zurückkehren"] = {
331004,
},
["Manifestierter Schrecken"] = {
331017,
331018,
331019,
},
["Lady Inerva Dunkelader"] = {
331022,
},
["Sünder anlocken"] = {
331023,
331391,
},
["Geborgener Prätor"] = {
331024,
331099,
},
["[DNT] Generic - Dark Kyrian Beam Channel Reverse on Stalkers"] = {
331027,
},
["Vehicle: Fake Treasure Chest [DNT]"] = {
331033,
},
["Visual"] = {
331034,
341569,
341939,
341942,
341964,
345131,
345264,
345678,
347559,
349330,
350437,
353076,
354329,
354640,
354679,
354683,
354728,
354729,
354730,
359929,
361486,
361575,
361623,
369907,
369917,
369962,
369963,
369978,
370269,
370331,
370446,
370569,
370869,
371734,
371933,
372000,
373591,
376874,
377054,
377055,
377059,
382611,
384198,
384378,
384403,
384674,
384675,
384678,
384680,
385038,
385044,
385045,
385133,
385138,
385140,
385144,
385146,
385148,
385155,
385160,
385163,
385164,
385198,
385199,
385200,
385202,
385203,
385204,
385205,
385206,
385208,
385209,
385246,
385247,
385248,
385249,
385250,
385251,
385252,
385254,
385255,
385257,
393888,
393890,
393906,
393918,
393929,
393932,
393934,
393936,
397366,
403244,
403245,
403246,
403247,
403248,
403249,
403250,
403251,
404995,
405008,
405009,
405010,
405011,
405012,
405013,
405014,
405909,
420620,
425969,
425971,
425972,
425975,
425977,
425978,
425982,
425983,
443004,
448990,
453931,
453935,
454220,
454282,
454288,
1219737,
1238039,
1238041,
1238043,
1238044,
1238083,
1238172,
1238854,
1239096,
1240234,
1286823,
1291361,
1300798,
1302773,
1302827,
1302832,
1302837,
1302864,
1302877,
1302883,
1302886,
1302896,
1302973,
1303045,
1304388,
1305911,
1306016,
1306019,
1306020,
1306021,
1306023,
1306026,
1306047,
1306051,
1306053,
1306054,
1306057,
1306971,
1307028,
1307031,
1307033,
1307200,
1307201,
1307203,
1307206,
1307214,
1307215,
1307216,
1307218,
1307270,
1307512,
1307513,
1307584,
1308354,
1308617,
1308618,
1308619,
1308622,
1308623,
1308626,
1308628,
1308629,
1308942,
1308943,
1308994,
1308996,
1308997,
1308999,
1309004,
1309019,
1309731,
1309732,
1309733,
1309735,
1309751,
1309778,
1309779,
1309780,
1309781,
1309783,
1310207,
1312207,
1312218,
1316858,
1316860,
1316861,
1316862,
1316863,
1316924,
1316925,
1316929,
1316930,
1317182,
},
["Missile: Summon Treasure Chest [DNT]"] = {
331037,
},
["Summon Treasure Chest [DNT]"] = {
331038,
},
["Anim Replacement - Walk over Run"] = {
331039,
},
["Read Floating Necromancy Book [DNT]"] = {
331040,
341438,
356368,
},
["Alle Bücher zerstören"] = {
331041,
},
["Emote: Fauchen"] = {
331043,
},
["Just Act Natural: Quest Abandon [DNT]"] = {
331049,
},
["Hide Missiles (DNT)"] = {
331050,
},
["Anima Dispersion (DNT)"] = {
331051,
},
["Mark of Humility: WMO Exit [DNT]"] = {
331055,
},
["You Go First: WMO Exit [DNT]"] = {
331056,
},
["Heart Destroy (DNT)"] = {
331057,
},
["Mark of Knowledge: WMO Exit [DNT]"] = {
331060,
},
["Cancel Personal Phase Trigger"] = {
331062,
},
["Gefiederexplosion"] = {
331066,
},
["Schüler"] = {
331070,
331071,
331073,
331074,
331075,
331076,
331077,
331078,
331079,
331080,
331081,
331082,
331086,
331087,
331088,
331089,
331090,
331091,
331092,
331093,
331094,
331095,
331096,
331097,
},
["[DNT] Ping - Sharrex and Malkrex"] = {
331100,
},
["Klingenmeister Mevix beschwören"] = {
331101,
},
["Secutor Mevix beschwören"] = {
331102,
},
["Soulfused Construct - Abandon Vehicle"] = {
331104,
},
["Seelenverschmolzenes Konstrukt"] = {
331105,
331106,
331107,
331208,
332280,
},
["Schleimiger Überzug"] = {
331108,
331479,
446483,
452133,
1233890,
},
["Seelennetz abbrechen"] = {
331112,
},
["Essenz des Ardenwalds"] = {
331114,
331117,
331119,
331120,
341086,
341089,
341166,
},
["Cosmetic - Drink Breakable (Venthyr Chalice) VISUAL BROKEN DO NOT USE"] = {
331115,
},
["Hold Chalice(Simple) - Venthyr [DNT]"] = {
331116,
},
["Bericht aus Klingenhügel"] = {
331118,
},
["Bericht der Blockade von Dranosh'ar"] = {
331121,
},
["Rankentrick"] = {
331132,
331142,
331723,
},
["Mod Scale 180%"] = {
331136,
},
["Barrieren niederreißen"] = {
331138,
334135,
},
["[DNT] Ping: Out of Formation"] = {
331141,
},
["Apply Personal Phase"] = {
331144,
},
["Hat einen Boggart getötet"] = {
331147,
},
["Qual: Auge von Skoldus"] = {
331148,
331226,
331228,
331229,
},
["Qual: Fragmentierende Kräfte"] = {
331149,
331175,
331176,
331219,
},
["Qual: Atem des Kaltherzens"] = {
331151,
},
["Kaskadierende Vergeltung"] = {
331152,
331157,
331234,
},
["Qual: Mort'regars Echos"] = {
331153,
},
["Qual: Macht der Oberen Ebenen"] = {
331154,
},
["Dunkle Stärke"] = {
331155,
331156,
},
["Traumatische Macht"] = {
331160,
},
["Große blaue Faust"] = {
331161,
331163,
},
["Cancel Boggart Aura"] = {
331164,
},
["Kill Credit: Collector Location"] = {
331167,
},
["Kill Credit: Old Gate Location"] = {
331168,
},
["Consumption Prefight Visual"] = {
331169,
},
["Bericht der Fernwacht"] = {
331171,
},
["Falling FX"] = {
331178,
},
["Durchschlagendes Zielfernrohr"] = {
331183,
342707,
},
["Knochenhaken"] = {
331185,
},
["Tarnung durchschauen"] = {
331189,
424301,
},
["Glamour"] = {
331191,
333755,
},
["Ängstliche Ratte"] = {
331194,
331195,
331196,
},
["Seelenschmiedeglut"] = {
331197,
352748,
352755,
358540,
},
["|CFF34ccebSchmuddelig|R"] = {
331198,
332259,
},
["|CFF34ccebSauber|R"] = {
331199,
332260,
},
["|CFFdb453dSicher|R"] = {
331200,
332261,
},
["|CFFdb453dGefährlich|R"] = {
331201,
332262,
},
["|CFF1b8729Bescheiden|R"] = {
331202,
332263,
},
["|CFF1b8729Dekadent|R"] = {
331203,
332264,
},
["|CFFfbdd52Entspannt|R"] = {
331204,
332266,
},
["|CFFfbdd52Aufregend|R"] = {
331205,
332267,
},
["|CFFfb95ffLeger|R"] = {
331206,
332268,
},
["|CFFfb95ffFörmlich|R"] = {
331207,
332269,
},
["Rücksichtsloser Sturmangriff"] = {
331212,
339067,
339068,
339069,
1217300,
1217301,
1217302,
},
["Adjust World State: Timer (JDA)"] = {
331221,
},
["Dämonische Entschlossenheit"] = {
331227,
},
["[DNT] Kyrian AoE Heal"] = {
331231,
352521,
},
["[DNT] Generic - Flying Kyrian Channel Omni (Maw)"] = {
331233,
},
["Fehlfunktion..."] = {
331239,
331244,
331247,
331326,
469575,
},
["Tiefe Verbindung"] = {
342079,
},
["Zauberauswahl für Echos des Gemetzels"] = {
331252,
},
["Kleias Perspektive"] = {
331259,
},
["[DNT] Spell Override"] = {
331260,
},
["First Totem Conversation"] = {
331261,
},
["Second Totem Conversation"] = {
331262,
},
["Third Totem Conversation"] = {
331264,
},
["Fourth Totem Conversation"] = {
331265,
},
["Animaleuchtfeuer"] = {
331266,
},
["[DNT] Phase Shift Aura"] = {
331267,
},
["Nathanos' Finale"] = {
331268,
},
["Kill Credit: Redelav Location"] = {
331272,
},
["Kill Credit: Chalice Location"] = {
331273,
},
["Unverwüstlicher Schutz"] = {
331275,
},
["Jump Back Point 01"] = {
331276,
},
["Jump Back Point 02"] = {
331277,
},
["Test Script (DNT)"] = {
331280,
331327,
426143,
},
["Berstender Teer"] = {
331287,
},
["Seelenbrunnenextraktion"] = {
331291,
},
["Ping Fae Rider"] = {
331294,
},
["Feder der Verschmähten"] = {
331296,
331297,
},
["Stygischer Vorschlaghammer"] = {
331312,
},
["[DNT] tjs test"] = {
331313,
},
["Zerstörerischer Einschlag"] = {
331314,
332969,
},
["Wilder Schlaghagel"] = {
331316,
331319,
331320,
},
["Korayn ist in Bewegung"] = {
331317,
},
["'Korayn ist in Bewegung' abbrechen"] = {
331318,
},
["Oribos - Portal Between Floors - Bastion - TEMP"] = {
331324,
},
["Oribos - Portal Between Floors - Revendreth - TEMP"] = {
331329,
},
["Oribos - Portal Between Floors - Ardenweald - TEMP"] = {
331331,
},
["Oribos - Portal Between Floors - Maldraxxus - TEMP"] = {
331335,
},
["Versteinerte Tiernahrung"] = {
331338,
331339,
331350,
},
["Seuchenhieb"] = {
331340,
},
["Freigiebige Seelen"] = {
331345,
},
["Unaufhaltsame Raserei"] = {
331347,
},
["Credit: Deliver Message"] = {
331364,
},
["Siegel von Skoldus"] = {
331367,
331368,
},
["Seelenstahlsprungfeder"] = {
331370,
331430,
},
["Revitalisierender Geist"] = {
331375,
},
["Kyrestia die Erstgeborene"] = {
331378,
},
["Schmieren"] = {
458422,
},
["Sauberkeitsstufe"] = {
331380,
336477,
},
["Ausgerutscht"] = {
391295,
},
["Gefahrenstufe"] = {
331382,
},
["Dekadenzstufe"] = {
331383,
},
["Aufregungsstufe"] = {
331384,
},
["Förmlichkeitsstufe"] = {
331385,
336486,
},
["Mönchsbonus"] = {
331386,
},
["Federn der hundert Schwärme"] = {
331390,
},
["[DNT] Scene: Sylvanas and Anduin"] = {
331392,
331393,
},
["Ausweichender Mantel"] = {
331401,
},
["Klein Eddie"] = {
331403,
331437,
},
["Konstruktverkleidung"] = {
331404,
},
["[DNT] Ping Aspirant"] = {
337454,
},
["[DNT] Ice Figure"] = {
331406,
331436,
331659,
},
["Blood and Glory Player Test"] = {
331408,
},
["Kosmetisches Fleisch"] = {
331411,
},
["Mitgefühl, Klinge der Demut"] = {
331413,
331423,
331707,
334831,
},
["Bombe bauen"] = {
331414,
339009,
},
["Credit: Final RP"] = {
331417,
},
["Beobachter der sicheren Zone"] = {
331425,
},
["Technik des stürmischen Tigers"] = {
331426,
},
["Pralle Knospe"] = {
331428,
333748,
},
["Klein Eddie treten"] = {
331429,
331435,
},
["Stürmische Tigerschläge"] = {
331431,
},
["Verstärkte Beinschienen"] = {
331439,
},
["[DNT] Ping: Despawn Scene Actors"] = {
331441,
},
["Erhabene Dynastie"] = {
331442,
331446,
},
["Initial Maze Hint Conversation"] = {
331443,
},
["Klein Eddie rufen"] = {
331444,
},
["Leuchtende Runenklinge"] = {
331445,
331795,
},
["Dämonische Tendenz"] = {
331447,
},
["Rune beanspruchen"] = {
331450,
331567,
},
["Standing Stone Hint Conversation"] = {
331452,
},
["Maze Door Hint Conversation"] = {
331453,
},
["Maze Mistake Hint Conversation"] = {
331454,
},
["Verstärkender Spiegel"] = {
331455,
331461,
},
["Animabehälter zerstören"] = {
331456,
},
["Zeitfenster für Tanzschritt"] = {
331458,
343903,
},
["Beschlagener Kristall"] = {
331463,
331464,
},
["Maze Mistake Taunt Conversation 1"] = {
331469,
},
["Maze Mistake Taunt Conversation 2"] = {
331470,
},
["Maze Mistake Taunt Conversation 3"] = {
331471,
},
["Maze Correct Answer Conversation 1"] = {
331473,
},
["Maze Correct Answer Conversation 2"] = {
331474,
},
["Maze Correct Answer Conversation 3"] = {
331475,
},
["Tasche mit Schlundrattenaugen"] = {
331476,
331477,
},
["Seltsamer Atem"] = {
331478,
},
["Dapper Defacing"] = {
331480,
331683,
},
["Move Guests [DNT]"] = {
331486,
331487,
331488,
331489,
331490,
331491,
331662,
},
["Tapferer Sturmangriff"] = {
331494,
331495,
331496,
},
["Zeichen der Klarsicht"] = {
331499,
331500,
331501,
331553,
},
["Devos"] = {
331505,
},
["Technik der 36 Druckpunkte"] = {
331511,
},
["Schattenboxtreter"] = {
331512,
387638,
392982,
},
["Purzelnder Rollstein"] = {
331514,
},
["Ruf der Reiter"] = {
331519,
},
["[DNT] Event: Sylvanas/Jailer"] = {
331522,
},
["Zersetzende Dosierung"] = {
331528,
},
["Mehr als verdienter Tritt"] = {
331529,
},
["Überladener Kanister"] = {
331538,
331540,
331541,
331544,
},
["[DNT] Rage Gain"] = {
331542,
353705,
359025,
},
["Käfigschlüssel"] = {
331545,
},
["Cage Opened [DNT]"] = {
331546,
},
["Animakonstrukt"] = {
331549,
},
["[DNT] Channel on Collector"] = {
331568,
},
["[DNT] Event: Heroes"] = {
331570,
},
["Mist Caller Defeat Conversation"] = {
331572,
},
["Unerhörte Schuld"] = {
331573,
},
["Nebel auflösen"] = {
331574,
331578,
},
["Ausgezeichnete Beinarbeit"] = {
331577,
346035,
},
["Freunde in niederen Gefilden"] = {
331579,
},
["Vertraut missliche Lagen"] = {
331582,
},
["Unerschrockener Duellant"] = {
382904,
384305,
},
["Animakonzentration"] = {
339522,
},
["Abenteuerlustig"] = {
375402,
394931,
},
["[DNT] Event: Souls"] = {
331587,
},
["Larve zerstampfen"] = {
331594,
},
["Final Closing RP Conversation"] = {
331599,
},
["Intro Tredova Conversation"] = {
331600,
},
["Squish Aura"] = {
331601,
},
["Banner der Unterdrückung"] = {
331603,
331606,
331613,
331618,
},
["[DNT] Purge Pride"] = {
331608,
},
["Schmiedefilter"] = {
333882,
333940,
},
["Trefferplan"] = {
331620,
331622,
383696,
},
["Brennende Larven"] = {
331629,
331631,
331632,
},
["Dunkler Vortrag"] = {
331634,
331636,
331637,
331639,
334741,
334742,
334824,
},
["Kommentar"] = {
331640,
},
["Konstellationskarte"] = {
331641,
},
["Todesberührtes Gebräu"] = {
331647,
331649,
},
["Rollende Chiwellen"] = {
331650,
331652,
347703,
},
["Verstärkte Proben"] = {
331654,
},
["Streich der Eleganz"] = {
331655,
},
["Korb tragen (Drust) und knien"] = {
331658,
},
["Schlechtes Karma"] = {
331660,
},
["Gestohlenes Wissen"] = {
331661,
331666,
331678,
364900,
},
["Rollende Tiger"] = {
331663,
331665,
},
["Tiger- und Kranichfiguren"] = {
331667,
346004,
},
["Tigerstil"] = {
331672,
443575,
},
["Kranichstil"] = {
331673,
443572,
446260,
446264,
},
["Verstärkung sammeln"] = {
331675,
331701,
},
["Fatale fliegende Guillotine"] = {
331679,
394923,
},
["Enchant Visual - Test - GGO"] = {
331680,
},
["Verbleibende Verschmähte beseitigen"] = {
331685,
},
["Aufrechterhalten: Federleicht"] = {
331686,
},
["Beschwören: Federleicht"] = {
331687,
},
["Area Trigger Test"] = {
331691,
},
["[DNT] Summon Draven Lift"] = {
331700,
},
["Scharlachrotes Zeichen"] = {
331702,
331704,
331705,
331706,
},
["[DNT] Trigger Draven"] = {
331703,
},
["[DNT] Summon Life Burden"] = {
331709,
},
["Summon Niya  + Vehicle (DNT)"] = {
331710,
},
["Summon Cradle (DNT)"] = {
331711,
},
["[DNT] Channel Start Conversation + Cooldown Aura"] = {
331712,
},
["[DNT] Charge Blade"] = {
331713,
331716,
331744,
331746,
},
["Ping Featherlight [DNT]"] = {
331714,
},
["Cancel Maintain Featherlight"] = {
331715,
},
["Unausweichlich (Spott zurücksetzen)"] = {
331722,
},
["Widerstandsfähiges Gefieder"] = {
338019,
},
["Catacomb Dungeon - General Draven Comments on Boss 01 Death"] = {
331727,
},
["PvP Mechanic Pet Saver Aura"] = {
331728,
},
["Summon Spriggan (DNT)"] = {
331729,
331733,
331734,
331750,
331751,
331752,
331753,
},
["Auf Verräter schießen"] = {
331730,
},
["Kill Credit: Sinstone Fragment"] = {
331731,
},
["Check Player Distance (DNT)"] = {
331735,
331755,
331757,
331758,
331761,
},
["Die große Enthüllung"] = {
331737,
},
["Catacomb Dungeon - General Draven Orders Z'rali Pickup, Kaal interjects"] = {
331738,
},
["Angst"] = {
331741,
1213134,
1261911,
},
["Aufbäumendes Toben"] = {
331743,
331745,
},
["Rückwärtstritt"] = {
331747,
331748,
331749,
},
["Kill Credit: Catalyst Chosen"] = {
331756,
},
["[DNT] Transform + Override Name"] = {
331759,
},
["Puriangabe"] = {
331760,
},
["Nekrotischer Schild"] = {
331762,
339291,
1280264,
},
["Fesseln der Wächterin"] = {
331763,
},
["Return Tea Set [DNT]"] = {
331764,
},
["[DNT] Summon Burdens Periodic"] = {
331768,
},
["Schlüssel erstellen"] = {
331769,
341952,
},
["Anima Diverter Quest Flagging"] = {
331770,
331771,
},
["Diverter Weather Aura - Bastion - 1"] = {
331772,
},
["Diverter Weather Aura - Ardenweald  - 1"] = {
331773,
},
["Linken Prätor reiten"] = {
331774,
},
["Rechten Prätor reiten"] = {
331775,
},
["Spielercharakter kommt bei Boss an"] = {
331777,
},
["Mitleidiger Angriff"] = {
331778,
331779,
},
["Fledderflügel reiten"] = {
331780,
},
["Konvokation des Verlusts"] = {
331782,
331787,
331788,
331790,
},
["Tür aufschließen"] = {
331794,
331798,
},
["Ansturm des Scharfrichters"] = {
331796,
331799,
331802,
},
["Konvokation des Schmerzes"] = {
331803,
331806,
331808,
331810,
},
["Göttlicher Ansturm"] = {
331815,
},
["Credit - Matyas Journal Found Credit  [DNT]"] = {
331821,
},
["Wirbelndes Sturmjuwel"] = {
331823,
331825,
},
["Rattamari"] = {
331826,
331828,
331829,
},
["Draven verfolgen"] = {
331827,
},
["Mit Füßen getreten"] = {
331830,
331831,
},
["Gleichgewicht des Ochsen"] = {
331834,
331835,
},
["Trägt eine Spore"] = {
331837,
},
["Spore werfen"] = {
331838,
},
["Korb fallen lassen"] = {
331839,
},
["Anima fokussieren"] = {
331844,
331870,
331872,
331873,
332834,
332846,
332848,
332941,
332942,
332943,
343749,
343750,
343751,
344366,
},
["W4U"] = {
331846,
331847,
},
["Ping 10 (DNT)"] = {
331848,
},
["Besänftigendes Lied"] = {
331852,
331904,
331905,
345812,
346013,
},
["Weiter Mantel"] = {
331865,
},
["Horrorlandschaft"] = {
331895,
},
["[DNT] Outside Gate"] = {
331908,
},
["[DNT] Inside Gate"] = {
331912,
},
["[DNT] Trigger Conversation: Speak to Kleia 02"] = {
331914,
},
["[DNT] Trigger Conversation: Speak to Kleia 03"] = {
331915,
},
["Todeshaken"] = {
331916,
331917,
350557,
},
["Foliant der Schwertkunst"] = {
331921,
},
["Adjust World State: Bonus Score (JDA)"] = {
331924,
},
["Kill Credit: Might"] = {
331928,
},
["Kill Credit: Renewal"] = {
331929,
},
["Kill Credit: Power"] = {
331930,
},
["Supervirus"] = {
331931,
390283,
1282554,
},
["Sündenamalgam"] = {
331936,
331946,
331947,
331951,
331952,
331953,
331954,
331955,
331956,
331957,
331958,
332094,
332095,
332096,
332097,
332098,
332099,
332100,
332101,
332102,
332112,
332113,
332114,
332115,
332116,
332117,
332118,
332119,
332120,
332123,
},
["Kampfeuphorie"] = {
338838,
},
["Hoch hinauswollen"] = {
331960,
332265,
},
["Zorn von Aliothe"] = {
331961,
331964,
},
["Wunsch"] = {
331972,
},
["Bonus Happiness: +10 [DNT]"] = {
331979,
},
["Theater of Pain Dungeon Intro Conversation"] = {
331981,
},
["Entkräftende Verletzung"] = {
331982,
},
["Ping 20 (DNT)"] = {
331983,
},
["Gallspucker"] = {
331984,
331995,
},
["Ketten der Unterdrückung"] = {
331986,
339274,
339288,
339289,
339305,
339306,
339307,
359809,
359811,
434712,
},
["[DNT] Ping Kleia 01"] = {
331987,
},
["[INTERNAL, DNT] Rage Full"] = {
331988,
},
["Theater of Pain Arena Boss Defeated Conversation"] = {
331990,
},
["[INTERNAL, DNT] Rage Empty"] = {
331991,
},
["Splitterbombardement"] = {
331992,
332150,
340051,
},
["Raubgut"] = {
331994,
},
["Theater of Pain Wing Boss Defeated Conversation 01"] = {
332000,
},
["Monströses Gemisch"] = {
332001,
332004,
},
["Phantasma verschlingen"] = {
333527,
},
["Theater of Pain Wing Boss Defeated Conversation 02"] = {
332003,
},
["[DNT] Validated Accept Conversation"] = {
332005,
},
["Theater of Pain Wing Boss Defeated Conversation 03"] = {
332080,
},
["Zersetzende Galle"] = {
332082,
},
["Kriechender Verfall"] = {
332125,
},
["Horrorscape - TESTING"] = {
332131,
},
["Theater of Pain Warlord Boss Approach Conversation"] = {
332135,
},
["Theater of Pain Abom Boss Approach Conversation"] = {
332141,
},
["First Soulweb Conversation"] = {
332144,
},
["Second Soulweb Conversation"] = {
332146,
},
["Third Soulweb Conversation"] = {
332147,
},
["Play Sequenced Conversation"] = {
332148,
335811,
},
["Begegnungsbeginn"] = {
332151,
},
["Begegnung gescheitert"] = {
332152,
},
["Theater of Pain Lich Boss Approach Conversation"] = {
332154,
},
["Aufdrehen"] = {
332156,
332157,
332170,
},
["Zusätzliche Ausführungsstränge"] = {
332158,
},
["Hunger nach Phantasma"] = {
332159,
},
["[DNT] Horse FX"] = {
332161,
},
["Hungerstein"] = {
332163,
},
["[DNT] Platform Pet Saver"] = {
332166,
},
["Animakatalysator"] = {
332173,
332174,
},
["Mordretha Cosmetic Spawn"] = {
332175,
},
["Credit: Speak with Korenth + Dance [DNT]"] = {
332176,
},
["[DNT] Death Plane P1"] = {
332178,
399503,
399506,
399508,
440442,
463732,
},
["Schleuderansturm"] = {
332180,
332254,
332293,
332399,
332442,
},
["Massenverschlingen"] = {
332273,
},
["[DNT] Necro Zone End Ping"] = {
332182,
},
["Struktureller Kollaps"] = {
332184,
332810,
332811,
332812,
332814,
332815,
332817,
},
["Blutbefleckter Dolch"] = {
332185,
332192,
},
["Quakender Beutel"] = {
332186,
332611,
},
["Spielercharaktertod"] = {
332187,
332188,
332189,
332193,
},
["Theater of Pain Mordretha RP Conversation"] = {
332195,
},
["Einstürzendes Fundament"] = {
332197,
332241,
},
["Phobische Pheromone"] = {
332199,
},
["Kristall der endlosen Versetzung"] = {
332200,
},
["Rauchender Splitter der Teleportation"] = {
332201,
332205,
348403,
},
["Modretha Cosmetic Spawn"] = {
332202,
332203,
},
["Gesang und Tanz"] = {
332204,
},
["Phiole unreinen Blutes"] = {
332206,
},
["Cancel All Conversations"] = {
332208,
347754,
},
["Ring Visual"] = {
332209,
345617,
389796,
},
["Stolzierender Talkreischer"] = {
332210,
332218,
},
["Okkulter Emitter"] = {
332212,
},
["Ring Credit"] = {
332215,
345618,
},
["Cancel: Bird vehicle [DNT]"] = {
332222,
},
["Z'rali entfernen"] = {
332226,
},
["[DNT] Ping Mevix"] = {
332227,
},
["Name Override"] = {
332229,
},
["Hinter Bluthack teleportieren"] = {
332230,
},
["Luftoffensive"] = {
332231,
332233,
332237,
332238,
332249,
332279,
},
["Sylvar beschwören"] = {
332240,
335579,
},
["[DNT] Kel'Thuzad Kyrian Ping"] = {
332258,
},
["Sprungauslöser"] = {
332270,
},
["Schwäche einschätzen"] = {
332272,
},
["Zum Schlund teleportieren"] = {
332274,
},
["|CFFfbdd52Bonuszufriedenheit|R"] = {
332276,
},
["|CFF34ccebBonuszeit|R"] = {
332277,
},
["Brutspinnweben"] = {
332282,
},
["[DNT] Ping - THales"] = {
332283,
},
["[DNT] Maw Portal"] = {
332284,
},
["Fallen Tree - Heart - Personal Phase"] = {
332287,
},
["[DNT] Maw Effect"] = {
332290,
},
["Verschlungene Essenz"] = {
1245842,
1245844,
1255546,
},
["Wachsender Hunger"] = {
1229674,
},
["Fallen Tree - Heart - Normal Phase"] = {
332298,
},
["Fallen Tree - Heart - Phase Aura"] = {
332302,
},
["Cancel Fallen Tree - Heart - Phase Aura"] = {
332303,
},
["Himmelsschreitergleiter"] = {
342503,
},
["Segen des Sonnenreiters"] = {
332309,
},
["Sengende Nähe"] = {
341599,
},
["[DNT] Scouting Marker"] = {
332312,
},
["Brutassassinen"] = {
332313,
333439,
333440,
333441,
},
["Zerstörerisches Stampfen"] = {
332318,
332358,
332845,
347761,
},
["Knochenernte"] = {
332337,
332346,
},
["Kill Credit: Barrier"] = {
332322,
},
["In Between LightParam (Oribos to Bastion)"] = {
332323,
},
["Thralls Qual sehen"] = {
332324,
},
["Ping Sylvar"] = {
332325,
332555,
344065,
},
["Hingebungsvolles Opfer"] = {
332329,
332699,
},
["Stolzieren"] = {
332338,
332339,
},
["Paarungsruf"] = {
332341,
},
["[DNT] Speed Boost"] = {
332342,
1217502,
1241902,
1241903,
},
["Die Wilde Jagd"] = {
332344,
332345,
},
["Stabbed (DNT)"] = {
332347,
},
["Avoidance Visual"] = {
332352,
},
["Valeshrieker 10% credit [DNT]"] = {
332353,
},
["Donnernde Kakophonie"] = {
332354,
},
["CH03: Don't Need Teleporter POI Marker"] = {
332355,
},
["Valeshrieker 20% credit [DNT]"] = {
332356,
},
["Abandon Quest [DNT]"] = {
332359,
344094,
383030,
429497,
450010,
459172,
1219221,
},
["Boss Emote: Twig Snap! [DNT]"] = {
332363,
},
["Bird Tells player to cancel bird vehicle [DNT]"] = {
332364,
},
["Geisterhafter Eisdrache"] = {
332367,
},
["Misty Forest Screen FX"] = {
332368,
},
["Verstohlenheitszielerfassung"] = {
332369,
},
["Verstohlenheitsschaden"] = {
332370,
},
["Anima aufspüren"] = {
346205,
},
["Rückstoßeffekt außerhalb der Arenagrenzen"] = {
332378,
345665,
},
["Fähigkeitsausruf: Heimtückische Brut"] = {
332380,
332381,
332382,
},
["Fähigkeitsausruf: Seuchenschmettern"] = {
332384,
332385,
332386,
},
["Fähigkeitsausruf: Schleimsprung"] = {
332389,
332391,
332395,
},
["Animakugel"] = {
332390,
332393,
332402,
338938,
338952,
342651,
},
["Schleiernetz"] = {
332397,
},
["Zerschmetterter Panzerhandschuh"] = {
332398,
},
["Entweihte Gebetsperlen"] = {
332407,
},
["Geflügeltes Medaillon"] = {
332409,
},
["Intro Walkway Out of Bounds Knockback"] = {
332411,
},
["[DNT] Sundancer Interact Cover"] = {
332418,
},
["[DNT] Ping Sundancer: One Aura"] = {
332419,
},
["[DNT] Ping Sundancer: Both Auras"] = {
332420,
},
["[DNT] Ping Sundancer: No Auras"] = {
332421,
},
["Eifriger Austausch"] = {
332427,
},
["Rodeo"] = {
355917,
355918,
355940,
},
["In Between LightParam (Bastion to Oribos)"] = {
332438,
},
["Bröckelndes Fundament"] = {
332443,
332444,
345987,
345988,
},
["In Between LightParam (Oribos to Revendreth)"] = {
332445,
},
["In Between LightParam (Revendreth to Oribos)"] = {
332447,
},
["Grab Ara'lon (DNT)"] = {
332454,
},
["Echo von Dresaelus"] = {
332461,
348957,
},
["Fegende Schlitzer"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Ping Theotar"] = {
332476,
},
["Wolkenhüpfer"] = {
332481,
338298,
},
["Horn Fall (DNT)"] = {
332485,
332488,
},
["Hold the Horn (DNT)"] = {
332491,
},
["Die Wilde Jagd rufen"] = {
332492,
337361,
345119,
347742,
},
["Holding Chalices [DNT]"] = {
332493,
},
["Animahunger"] = {
332497,
},
["Anima aufzehren"] = {
332498,
},
["[DNT] Soothe Spell Override"] = {
332511,
},
["[DNT] Success State Aura"] = {
332515,
},
["Revier des Todes"] = {
332517,
332523,
335180,
},
["[DNT] Push Mount to Taplist"] = {
332518,
},
["Großer Wolkenhüpfer"] = {
332522,
338301,
},
["Artefakte ernten"] = {
332524,
},
["Maintain: Featherlight [DNT]"] = {
332527,
},
["Summon: Featherlight [DNT]"] = {
332528,
},
["Cancel: Featherlight [DNT]"] = {
332529,
},
["Frosch einsacken"] = {
332530,
},
["Grenzenlose Gegenwehr"] = {
332532,
},
["Seelengeschmiedetes Räuchergefäß"] = {
332534,
332536,
},
["Seelenberührte Zügel"] = {
332539,
},
["Uralte Urkunde der Ordnung"] = {
332540,
},
["Strahlende Essenz"] = {
332541,
},
["Seelenstahlhaspe"] = {
332542,
},
["Entropische Lache"] = {
332543,
350242,
},
["Ring der Befreiung"] = {
332545,
},
["Animiertes Arsenal"] = {
332546,
332547,
},
["Boss-Emote für PvP-Mechanik"] = {
332549,
},
["Fallender Schutt"] = {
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
},
["Hurl Spear 01 (DNT)"] = {
332553,
332554,
},
["Absteigen und Interaktionen aktualisieren"] = {
332556,
},
["Patrol [DNT]"] = {
332564,
},
["Festsetzender Speer"] = {
332568,
332569,
},
["Lichroben"] = {
332573,
},
["Manipulierte Truhe"] = {
332575,
437338,
437391,
437392,
437421,
437501,
437542,
437593,
},
["Knochenwachstumssaft"] = {
332578,
332580,
},
["Mark of Humiliity / Knowledge: Quest Accept Conversation"] = {
332583,
},
["Unstillbare Klinge"] = {
332584,
377637,
},
["Credit: Talk to Te'zan [DNT]"] = {
332586,
},
["Theorie der Gerechtigkeit"] = {
332592,
},
["[DNT] Kill Them All Ping"] = {
332593,
},
["Ardenmottenverwandlung"] = {
332595,
332596,
},
["Sinstone Stories [DNT]"] = {
332597,
},
["Verjüngende Brise"] = {
332599,
},
["Exterminator"] = {
332603,
},
["Credit Trigger Visual"] = {
332604,
},
["Durchbohrende Einsicht"] = {
332610,
},
["Pestilenzwoge"] = {
332615,
},
["Zersplitternder Schmerz"] = {
332619,
332620,
332621,
333223,
339148,
},
["Tödlicher Tribut"] = {
332627,
},
["Pirscherschlinge"] = {
332628,
},
["Todesstoß mit einer Hand"] = {
332631,
},
["Elevator Hook Visual"] = {
332632,
},
["Ride Meat Hook Pet Saver"] = {
332633,
},
["Auf Fleischerhaken fahren"] = {
332634,
},
["Fleischerhaken verlassen"] = {
332637,
},
["Abandon Meat Hook Jump Charge"] = {
332638,
},
["Fleischerhakenlicht"] = {
332641,
},
["Traumstaub"] = {
425311,
},
["Massenversuchung"] = {
337587,
},
["Glide Home Trigger Visual"] = {
332644,
},
["Zielerfassung von Glutexplosion aufheben"] = {
332663,
},
["Abandon Meat Hook Cancel Pet Saver"] = {
332667,
},
["Ruhmreicher Kampf"] = {
332670,
},
["Ping Storage Warden"] = {
332677,
},
["Annäherung: Boss"] = {
332680,
},
["Cosmetic Draw Back In"] = {
332681,
},
["Zerschmetternde Eruption"] = {
332683,
332963,
332989,
359856,
359869,
364138,
},
["Bürde der Bußfertigkeit"] = {
332686,
},
["Augenbinde des gefallenen Kameraden"] = {
332691,
},
["Dunkle Auferstehung"] = {
332830,
333031,
},
["Trap Armed [DNT]"] = {
332702,
},
["Rune Trap [DNT]"] = {
332704,
332709,
332711,
339383,
339384,
},
["[DNT] Absorb Power"] = {
332713,
332730,
},
["Bewegungskraft"] = {
332716,
},
["Schlitzen der Verschmähten"] = {
332717,
},
["Slime Visual"] = {
332718,
},
["Credit: Talk to Moonberry [DNT]"] = {
332719,
333043,
},
["Unheilvolle Explosion"] = {
332745,
332750,
},
["Top Barrier Visual"] = {
332721,
345060,
},
["Barriere treffen"] = {
332722,
},
["Bottom Barrier Visual"] = {
332726,
345061,
354135,
},
["Scheusale beschwören"] = {
332732,
},
["Schattensichellinse"] = {
332739,
},
["Abom Trash Missile Gauntlet Target Aura"] = {
332743,
},
["Interact (Summon Wicklick) [DNT]"] = {
332751,
},
["Kaal Stone Phase End Conversation"] = {
332757,
},
["Reverse Cast Ride: Waiter [DNT]"] = {
332759,
},
["Cosmetic Can't Heal Kael'thas Shader"] = {
332760,
},
["Dezimierende Eruption"] = {
332761,
332763,
332774,
},
["Leerengeätzter Talisman"] = {
332762,
332764,
},
["Großreinemachen"] = {
342989,
342990,
343578,
},
["Abgefüllter Schatten"] = {
332775,
332784,
},
["Teleport Cheat (DNT)"] = {
332779,
337452,
},
["Initialteleport"] = {
332780,
332781,
},
["[DNT] Event Incrementer"] = {
332782,
332822,
},
["Kuchen servieren"] = {
332783,
},
["Beweis der Reinheit"] = {
332785,
},
["Trigger NPCs (DNT)"] = {
332786,
},
["Zielsicherer Ansturm"] = {
332788,
},
["Durstig"] = {
332789,
441408,
1287967,
},
["Holding Bastion Bottle [DNT]"] = {
332791,
},
["Fatale Finesse"] = {
332793,
332795,
332796,
},
["Flamme des Blutes"] = {
332799,
332802,
},
["Pendragons Visier"] = {
332800,
332801,
},
["Hammer des wahren Richturteils"] = {
332803,
},
["Urteil: Würdig"] = {
332805,
377746,
},
["Abzeichen des Wahnsinnigen Paragons"] = {
332806,
},
["Kaltherzfeder"] = {
332807,
},
["Pendragons zerschmetterte Aegis"] = {
332808,
},
["Escort (DNT)"] = {
332809,
333329,
},
["[DNT] Visual State"] = {
332816,
},
["Theater of Pain End of Dungeon RP Conversation"] = {
332819,
},
["Macht Platz!"] = {
332820,
},
["Eilige Lieferung"] = {
332821,
},
["Unreinheiten absorbieren"] = {
332824,
},
["Verjüngung der Wilden Jagd"] = {
332825,
},
["Skrupellose Schläge"] = {
332833,
332835,
},
["Conversation: Stew [DNT]"] = {
332837,
},
["Interrogating [DNT]"] = {
332840,
},
["Conversation: Boxty [DNT]"] = {
332843,
},
["Reflexion: Verheeren"] = {
332849,
333210,
},
["Resonieren"] = {
332851,
332852,
333335,
333336,
342506,
342511,
342514,
343574,
343575,
344407,
},
["Schleimhappen beschwören"] = {
332854,
332858,
339212,
339220,
},
["In Bluthacks Arena"] = {
332859,
},
["Schattensichelschutz"] = {
332861,
},
["Geerntet"] = {
332867,
343187,
},
["Falltürriss"] = {
332868,
332875,
332878,
332893,
},
["Leuchtendes Artefakt"] = {
332874,
},
["Säckchen Seelenstaub"] = {
332880,
},
["Stage 2 [DNT]"] = {
332881,
},
["Zielerfassung von 'Große Züchtigung' zurücksetzen"] = {
332885,
},
["Credit: Talk to Moonberry again after RTC [DNT]"] = {
332886,
},
["Rauchender Aschehaufen"] = {
332887,
332896,
},
["Erschöpftes Seelengefäß"] = {
332897,
},
["Spiegel"] = {
332898,
420179,
},
["Close [DNT]"] = {
332901,
},
["Ping - Stage 1 [DNT]"] = {
332906,
},
["Verdorrtes Wurzelbündel"] = {
332907,
},
["PH Devourer Mite (Green)"] = {
332908,
},
["Conversation: Draven Approaches"] = {
332914,
},
["Conversing [DNT]"] = {
332916,
},
["Animalanze"] = {
332918,
332980,
332988,
},
["Blutverschmiertes Schüreisen"] = {
332924,
},
["Sturmladung"] = {
332934,
384267,
},
["Doing Ritual (DNT)"] = {
332933,
},
["Center Barrier Visual"] = {
332935,
},
["Victory Trigger Visual"] = {
332938,
},
["Mal des Heiligen Hammers"] = {
332939,
332940,
},
["Teleport abschließen"] = {
332945,
},
["Pendragons Brosche"] = {
332947,
332948,
},
["Markkiefers Biss"] = {
332955,
},
["Leichenschocker"] = {
332958,
},
["Glow (DNT)"] = {
332959,
332994,
},
["Leichenschock"] = {
332960,
332983,
},
["Innerhalb der Grenzen"] = {
332961,
},
["Reiter, zum Angriff!"] = {
332962,
332971,
332972,
},
["[DNT] Despawn Boss Memory"] = {
332964,
},
["Zerschmetternde Splitter"] = {
332965,
},
["Falltürriss, keine Aktionen"] = {
332970,
},
["Ping Ara'lon"] = {
332973,
},
["Hat einen Drust getötet"] = {
332974,
},
["[DNT] Marileth Flashback RP"] = {
332975,
},
["[DNT] Miso Flashback RP"] = {
332976,
},
["[DNT] Set World State: Boss 1"] = {
332977,
},
["[DNT] Icecrown Teleporter Visual"] = {
332978,
},
["Fesselnder Speer"] = {
332981,
332985,
332990,
337770,
338336,
},
["Lähmende Seuche"] = {
332984,
},
["Dreamweaver Knocked Back (DNT)"] = {
332987,
},
["Auflösender Staub"] = {
332993,
},
["Nightmares (DNT)"] = {
332996,
332999,
},
["[DNT] Teleport: Icecrown Lower"] = {
332997,
},
["Summon: Attacker [DNT]"] = {
332998,
},
["Aspiranten auflösen"] = {
333001,
},
["Fraktionsflagge"] = {
333004,
342843,
},
["Summon: Poison [DNT]"] = {
333005,
},
["Schlafgift"] = {
333009,
},
["Wildes Gift"] = {
333010,
},
["Gift freisetzen"] = {
333015,
},
["Stradamas Aura"] = {
333016,
},
["[DNT] Ping Units to Despawn"] = {
333019,
},
["Jainas Gefangennahme"] = {
333022,
},
["Götze der verlorenen Seelen"] = {
333024,
},
["Verfluchte Handwickel"] = {
333029,
333037,
},
["Glasauge der Perfektion"] = {
333038,
},
["Unverwüstliche Fesseln"] = {
333041,
},
["Eingedämmte endlose Explosion"] = {
333042,
},
["Animakanister halten"] = {
333044,
},
["Beweis der Demut"] = {
333045,
},
["Falltürriss, sicheres Fallen"] = {
333046,
},
["Summon: Ysera Escort Cradle [DNT]"] = {
333050,
333053,
},
["Cancel: spirit cradle [DNT]"] = {
333056,
},
["Xandrias Griff"] = {
333059,
333062,
333065,
333092,
},
["Beweis des Mutes"] = {
333063,
},
["Kriegerbossleiche teleportieren"] = {
333064,
},
["Runenjäger"] = {
333067,
},
["Beweis der Weisheit"] = {
333068,
},
["Loyalitätsbeweis"] = {
333070,
334070,
},
["Kaltherzangriff"] = {
333071,
333072,
333088,
},
["Hexenmeisterbossleiche teleportieren"] = {
333073,
},
["Magierbossleiche teleportieren"] = {
333075,
},
["Fesselnde Aura"] = {
333077,
},
["Anima Crystal [DNT]"] = {
333079,
},
["Runenwaffenverzauberung"] = {
333080,
},
["[DNT] Ping Shade: Low Health"] = {
333082,
333086,
},
["Lanze der Dunkelheit"] = {
333090,
},
["Instabiler Eindämmungskristall"] = {
333093,
},
["Medaillonzeremonie"] = {
333094,
333205,
333749,
334384,
},
["Holding Ooze [DNT]"] = {
333106,
},
["Formality: -5 [DNT]"] = {
333112,
},
["Abendrot und Morgenrot"] = {
333121,
385125,
409436,
409439,
409441,
},
["Segen des Abends"] = {
333123,
337757,
385126,
1241945,
},
["Seuchenstein"] = {
333124,
},
["Käfigszene"] = {
333125,
333126,
333127,
333128,
333129,
333130,
333131,
333132,
333133,
333134,
333135,
},
["Trap Door RP  Necromancer Cosmetics"] = {
333138,
},
["Spielercharaktere zum Zentrum teleportieren"] = {
333139,
},
["Ping Dreamweaver (DNT)"] = {
333142,
},
["Fungus: Quest Complete [DNT]"] = {
333143,
},
["Essenz herstellen"] = {
333144,
333147,
333149,
},
["Zielerfassung von 'Schnelle Stöße' zurücksetzen"] = {
333150,
},
["Dreamweaver Convo (DNT)"] = {
333152,
345388,
},
["Dreamweaver Ping (DNT)"] = {
333154,
},
["Arena Floor Client Scene"] = {
333156,
},
["Sinister Reflection (Disarm While Hidden) [DNT]"] = {
333165,
},
["Geschmolzener Himmelssturz"] = {
333170,
333182,
},
["Prüfung der Reinheit"] = {
333168,
},
["Instabiler Überzug"] = {
333178,
333252,
343627,
},
["[DNT] Send Event: Reward Collected"] = {
333180,
},
["Lichtparameter: Lobby"] = {
333183,
},
["Faeschleier"] = {
333184,
333487,
344012,
},
["Serving Platter [DNT]"] = {
333185,
},
["Testaura"] = {
333187,
423784,
},
["Oberflächenaura + Zähler"] = {
333193,
},
["Cancel Interface Aura + Timer"] = {
333194,
},
["[DNT] Jump"] = {
333197,
448075,
1215853,
1219646,
1220491,
1287597,
1300804,
1313137,
1313760,
1313964,
1314191,
1319274,
},
["[DNT] Set World State: Win Encounter"] = {
333198,
},
["Nekrotische Aufruhr"] = {
1306112,
1306115,
1306205,
},
["[DNT] Leave Encounter"] = {
333200,
347051,
347052,
347057,
},
["Forge Permission Slip [DNT]"] = {
333202,
},
["Sengpilz"] = {
333203,
},
["[DNT] POI Condition"] = {
333208,
},
["Fußpolster des Herolds"] = {
333209,
333780,
333907,
333916,
335836,
345406,
},
["Erinnerungen konfrontieren"] = {
333211,
333274,
333275,
333277,
333278,
333279,
333280,
333282,
333283,
},
["Amulett der Seelenstärke"] = {
333220,
333226,
},
["Unreinheiten läutern"] = {
333224,
},
["Unvergängliche Wut"] = {
356490,
356492,
},
["Grashaal Stone Phase End Conversation"] = {
333228,
},
["Tiefenechodreizack"] = {
333230,
336818,
337204,
345409,
},
["Fesseln aktivieren"] = {
333232,
},
["[DNT] Summon Impurity"] = {
333233,
},
["Hornansturm"] = {
333234,
333235,
342589,
342590,
},
["Emotionelle Rückstände"] = {
333239,
},
["Rasender Tobsuchtsanfall"] = {
333241,
333242,
449339,
},
["Häscher"] = {
333243,
333250,
333641,
333643,
333673,
333680,
},
["Aszendentenbeschuss"] = {
333244,
333307,
333318,
361276,
},
["Windreiter beschwören"] = {
333254,
398238,
403029,
},
["Aggro [DNT]"] = {
333257,
},
["Maldraxxische Wurfaxt"] = {
333259,
333260,
333272,
333273,
},
["Bauplan lernen"] = {
333263,
333378,
333380,
333383,
335616,
},
["Handwerk: Tiefenechodreizack"] = {
333265,
},
["Handwerk: Amulett der Seelenstärke"] = {
333266,
},
["Smoke [DNT]"] = {
333267,
414632,
1292091,
1303985,
},
["Smoke (Ground) [DNT]"] = {
333268,
},
["Interact (Send Event) - House Briarbane [DNT]"] = {
333269,
},
["Playing Lute [DNT]"] = {
333271,
},
["Wahnsinniger Ansturm"] = {
333276,
},
["Gepanzerte Rückbesinnung"] = {
333284,
344953,
},
["Geschwinde Rückbesinnung"] = {
333285,
},
["Voraussehende Rückbesinnung"] = {
333286,
343181,
},
["Playing Violin [DNT]"] = {
333291,
},
["Todeswinde"] = {
333294,
},
["Bone Spear Cosmetic"] = {
333295,
335299,
},
["[DNT] Collect Rune of Banded Strength"] = {
333303,
},
["Segen des Sonnenkönigs"] = {
333314,
333315,
383882,
383886,
},
["Transform: Soul [DNT]"] = {
333316,
},
["Taxi Path 1 to 2 Right"] = {
333317,
},
["Agthias Flamme"] = {
333320,
333363,
333364,
333365,
},
["Quest Complete: Flute [DNT]"] = {
333321,
},
["Quest Complete: Violin [DNT]"] = {
333323,
},
["Quest Complete: Lute [DNT]"] = {
333326,
},
["Verderbtes Saftholz"] = {
333327,
},
["Fossile Knochenfragmente"] = {
333334,
333337,
},
["Besänftigung"] = {
333338,
371844,
383198,
383199,
417555,
470325,
470327,
470331,
470332,
},
["Zersplitterter Elementarstab"] = {
333339,
333340,
},
["Resonierende Truhe"] = {
333341,
333342,
333343,
333345,
333346,
333347,
333650,
333651,
333652,
333653,
333654,
},
["Stundenglas des Seelenstaubs"] = {
333344,
},
["Kristallines Blatt"] = {
333348,
},
["Blutiger Dornenstängel"] = {
333349,
},
["Runtertreten"] = {
333350,
},
["Mutiger Geist"] = {
333351,
},
["Samen des ungezügelten Wachsens"] = {
333352,
358945,
},
["Blutbefleckter Handschuh"] = {
333355,
},
["Elementarverbunden"] = {
333357,
},
["Dunkle Bezauberung"] = {
333358,
},
["Safety Net (DNT)"] = {
333361,
},
["Phiole voll Lichfrost"] = {
333362,
344618,
345411,
},
["Kristallisiertes Elementarherz"] = {
333366,
333371,
333375,
},
["Verkleidung des Hauses Zornmeer"] = {
333369,
333370,
},
["Drustkanalisierung"] = {
333368,
},
["Phiole des Gleichmuts"] = {
333372,
344884,
344918,
345413,
},
["Geistgeschmiedete Aegis"] = {
333374,
343950,
343972,
344013,
345410,
},
["Tückisches Mal"] = {
333377,
},
["[DNT] Encounter Complete Ping"] = {
333381,
},
["[DNT] Quest Credit to Tap List"] = {
333382,
334120,
},
["Ihr habt keinen Zutritt!"] = {
333384,
334050,
},
["Geladener Gast"] = {
333385,
},
["Toxischer Akkumulator"] = {
333388,
},
["Gier nach Futter!"] = {
333392,
342746,
},
["Conversation: Decline Transformation [DNT]"] = {
333404,
},
["Zenas Double"] = {
333405,
},
["Summon Iven [DNT]"] = {
333408,
},
["Reverse Cast: Iven Ride [DNT]"] = {
333411,
},
["Tötet den Spielercharakter"] = {
333446,
333447,
333448,
},
["Lich Wing Taxi Cosmetic"] = {
333451,
},
["Cancel Lich Wing Taxi Cosmetic and Pacify"] = {
333452,
},
["Taxi Path 1 to 2 Right - Return"] = {
333453,
},
["Taxi Path 1 to 2  Left"] = {
333454,
},
["Taxi Path 1 to 2  Left - Return"] = {
333455,
},
["Taxi Path - 2 Right to 3"] = {
333456,
},
["Taxi Path - 2 Right to 3 - Return"] = {
333457,
},
["Taxi Path - 2 Left to 3"] = {
333458,
},
["Taxi Path - 2 Left to 3 - Return"] = {
333459,
},
["Taxi Path - 3 to 4 Left"] = {
333460,
},
["Taxi Path - 3 to 4 Left - Return"] = {
333461,
},
["Taxi Path - 3 to 4 Right"] = {
333462,
},
["Taxi Path - 3 to 4 Right - Return"] = {
333463,
},
["Taxi Path - 4 Left to 5"] = {
333464,
},
["Taxi Path - 4 Left to 5 - Return"] = {
333465,
},
["Taxi Path - 4 Right to 5"] = {
333466,
},
["Taxi Path - 4 Right to 5 - Return"] = {
333467,
},
["Taxi Path - 5 to 6"] = {
333468,
333826,
},
["Taxi Path - 5 to 6 - Return"] = {
333469,
},
["Krone des Totengräbers"] = {
333471,
},
["Leiche untersuchen"] = {
333473,
333474,
333475,
333894,
444751,
},
["Bauchschlitzen"] = {
333477,
333478,
},
["Teufelsversengter Vertrag"] = {
333480,
},
["Wachsame Sinne"] = {
333490,
},
["Ara'lon"] = {
333491,
334451,
},
["Interagieren (kampfbereiten Tauralus beschwören)"] = {
333494,
},
["Teufelsentzünder"] = {
333496,
333497,
},
["Schreckensrosenpollen"] = {
333498,
333542,
333597,
},
["Ta'lani beschwören"] = {
333499,
},
["Schurkenbonus"] = {
333500,
},
["Säckchen mit Seelenasche"] = {
333501,
},
["Schlüpfriger Gespenstermantel"] = {
333502,
},
["Erste Schritte"] = {
333503,
333504,
},
["Blutvergießender Stachel"] = {
333505,
},
["Unvergängliche Kettenverbindung"] = {
333506,
333507,
},
["Die letzte Klinge"] = {
333508,
},
["Schriftrolle der Warnung"] = {
333509,
},
["Schmierfett der Standfestigkeit"] = {
333510,
},
["Belebender Schattenstaub"] = {
333511,
382523,
},
["Ruhelose Onyxgeoden"] = {
333512,
},
["Erzeuger I"] = {
333513,
},
["Skip to Tribute [DNT]"] = {
333515,
},
["Problem 1: Losing Control [DNT]"] = {
333516,
},
["Problem 2: Losing Confidence [DNT]"] = {
333517,
},
["Problem 3: Confused [DNT]"] = {
333518,
},
["Iven führen"] = {
333519,
},
["Iven ermutigen"] = {
333520,
},
["Iven anleiten"] = {
333521,
},
["Drustmonsterkanalisierung"] = {
333525,
},
["Salbungsöl"] = {
333530,
},
["Herzdurchbohrender Wurfspeer"] = {
333533,
339375,
339378,
339510,
},
["Brunnen der Verjüngung"] = {
333535,
},
["Ping Corpsehound"] = {
333536,
},
["Zusätzliche Angriffe"] = {
333537,
333540,
333541,
342055,
},
["Theater of Pain Storm Visual"] = {
333538,
},
["Katalysator der Schöpfung"] = {
333545,
},
["Prätorresonanzsignal"] = {
333546,
},
["Seelensucherkristall"] = {
333547,
},
["Aschengefallener Schlüssel"] = {
333548,
},
["Demutswächter"] = {
333549,
336663,
},
["Köder 10"] = {
333550,
},
["Ping Self - At Vehicle Delivery (DNT)"] = {
333551,
336656,
},
["Verbände"] = {
333552,
383884,
},
["Atem des Kaltherzens"] = {
333553,
},
["Drachenfeder"] = {
333554,
},
["[DNT] Ping Nearby Memory"] = {
333555,
},
["[DNT] Small Memories Trigger"] = {
333556,
},
["Ping - Stage 5 [DNT]"] = {
333557,
},
["[DNT] Transform Ping"] = {
333559,
},
["Pfad der Gier"] = {
333560,
333563,
333564,
347319,
},
["[DNT] Jump Charge Dest"] = {
333562,
},
["Announce Conversation"] = {
333573,
333574,
333576,
},
["Mort'regars Echos"] = {
333575,
},
["Event Ends Conversation"] = {
333577,
333578,
333586,
333587,
333588,
333589,
},
["Macht der Oberen Ebenen"] = {
333579,
},
["Sündenritt!"] = {
333580,
},
["Zuckende Schlinge"] = {
333585,
},
["Amboss des Stolzbrechers"] = {
333598,
333599,
},
["[DNT] Ping: Darion Exit Portal"] = {
333603,
},
["[DNT] Teleport: Acherus"] = {
333607,
},
["[DNT] Summon Death Gate"] = {
333609,
},
["[DNT] Shadow Teleport Effect"] = {
333617,
},
["Destillierte Sünde"] = {
333620,
333621,
},
["Besessenenverkleidung"] = {
339295,
},
["Knochenschinden"] = {
333630,
},
["Gequälte Echos"] = {
333633,
},
["[DNT] Final Harvest Eligible"] = {
333636,
333639,
},
["[DNT] Final Harvest Ping"] = {
333638,
},
["Mordretha Cosmetics"] = {
333640,
},
["Oribos - Portal to Zones - Ardenweald - TEMP"] = {
333646,
},
["Scenario End [DNT]"] = {
333647,
333649,
},
["Kill Credit: Autumnal Rise Investigated"] = {
333662,
},
["Despawn Bunny Clones [DNT]"] = {
333663,
},
["Theotars Furor"] = {
333666,
},
["Anims: Fly -> Swim (Stoneborn)"] = {
333667,
},
["Steigender Argwohn"] = {
333668,
},
["Despawn All Bunny Clones [DNT]"] = {
333671,
},
["Schlundsprung zur Senke in Revendreth"] = {
333674,
333675,
},
["Totes Trio"] = {
333683,
333685,
333686,
},
["Gormsabber"] = {
333684,
},
["Haufen entfernen"] = {
333691,
333884,
},
["[DNT] Scroll 01"] = {
333694,
},
["[DNT] Scroll 02"] = {
333695,
},
["[DNT] Scroll 03"] = {
333696,
},
["[DNT] Scroll 04"] = {
333697,
},
["[DNT] Scroll 05"] = {
333698,
},
["[DNT] Scroll 06"] = {
333699,
},
["Diving Plank [DNT]"] = {
333700,
333702,
333970,
},
["[DNT] Send Event: Spawn Echo"] = {
333701,
},
["Interact (Summon Gorm) [DNT]"] = {
333704,
},
["Reverse Cast Ride: Gorm [DNT]"] = {
333707,
},
["Despawn Upset House Briarbane [DNT]"] = {
333715,
},
["Ermunterter Geist"] = {
333723,
},
["Ride Balthazar (DNT)"] = {
333727,
},
["Teleport nach Tirna Vaal"] = {
333730,
},
["Sanfte Rast"] = {
333732,
},
["Arrow Pointing [DNT]"] = {
333738,
333754,
},
["Betäubungsanimation"] = {
333741,
},
["Shared Ping 1 [DNT]"] = {
333744,
},
["Barrel Piles [DNT]"] = {
333746,
},
["Shared Ping 2 [DNT]"] = {
333750,
},
["Escape Tunnel [DNT]"] = {
333753,
},
["Shared Ping 3 [DNT]"] = {
333758,
},
["Lederschürze"] = {
333759,
333760,
},
["Jagdbola"] = {
333761,
},
["Phiole des ungesehenen Gifts"] = {
333763,
345373,
},
["Ablenkende Ladungen"] = {
333765,
333766,
},
["Grausige Kuriosität"] = {
333771,
333772,
},
["[DNT] Placeholder: Dusty Burrows"] = {
333778,
},
["Demütiger Blick"] = {
333779,
},
["[DNT] Send Event: Turn in Tome"] = {
333781,
},
["[DNT] Soul Snack"] = {
333782,
333784,
},
["Sehnengenähte Quasten"] = {
333786,
},
["Gebundene Lichtbrut"] = {
346419,
},
["Runter damit!"] = {
333810,
},
["Schreckenspollen"] = {
333811,
343889,
},
["Ping Delivery Trigger Bunny (DNT)"] = {
333825,
},
["Fungette beschwören"] = {
333828,
},
["Fungette"] = {
333829,
},
["Fungianischer Furor"] = {
333831,
},
["Fungettenverbündeter"] = {
333833,
},
["Gleichgewichtsstörender Schlag"] = {
333845,
},
["Rote Tinte"] = {
333847,
},
["Gormgris abgeben"] = {
333848,
},
["Abwracken und Tee trinken"] = {
333851,
333853,
},
["Pollen sammeln"] = {
333852,
417845,
},
["Kletterwuchs"] = {
333854,
347313,
},
["Haustiermaximum freischalten"] = {
333855,
},
["Abstoßendes Banner"] = {
333858,
350605,
},
["[DNT] Drag Soul"] = {
333859,
},
["Abprallende Klinge"] = {
333861,
},
["[DNT] Carry Treasure"] = {
333862,
},
["Düsteres Fledderschwingenjunges"] = {
333863,
},
["Fernzugriff auf das Teleportationsnetzwerk"] = {
333866,
},
["Verfolgungszauber für das Teleportationsnetzwerk"] = {
333867,
},
["Fernteleportationsnetzwerk"] = {
333873,
333886,
},
["Elysisches Leuchtfeuer"] = {
333876,
333877,
},
["[DNT] Summon Chest"] = {
333880,
334123,
366725,
},
["[DNT] Flag Quest: Tap List"] = {
333881,
},
["Area Trigger [DNT]"] = {
333888,
399280,
1223714,
1237254,
1248102,
},
["Vorkainetz"] = {
333890,
351876,
},
["Hasserfüllter Fetisch"] = {
333891,
333892,
},
["Faeermächtigtes Elixier"] = {
333893,
},
["Teleportationsnetzwerk, Stufe 1"] = {
333896,
},
["Ekelhafte Absonderung"] = {
333897,
},
["Teleportationsnetzwerk, Stufe 2"] = {
333898,
},
["Teleportationsnetzwerk, Stufe 3"] = {
333899,
},
["Dusty Burrows - Cave 1 - Phase Enter"] = {
333900,
},
["Dusty Burrows - Cave 1 - Phase Leave"] = {
333901,
},
["Zerfallende Seele"] = {
333903,
333905,
333906,
333928,
334915,
},
["Prüfung der Loyalität"] = {
333909,
},
["Flamme der Hingabe"] = {
333912,
333959,
},
["Tückische Fleischwunde"] = {
333913,
},
["Schattenhafte Essenz"] = {
333917,
333926,
},
["Segen der Loyalität"] = {
333918,
333922,
333924,
},
["Feenlampe"] = {
333923,
},
["Wildwachstumskatalysator"] = {
333927,
},
["Flopping [DNT]"] = {
333933,
},
["Lebholzknauf"] = {
333937,
},
["[DNT] Building Anima"] = {
333942,
},
["Nekrotische Verzerrung"] = {
333944,
333962,
},
["Sickernde Anima"] = {
333945,
},
["Lieferanten absetzen"] = {
333947,
333960,
356463,
356464,
},
["Draven Vehicle Aura"] = {
333948,
},
["Versteinerter Wildsamen"] = {
333949,
333953,
},
["Dusty Burrows - Cave 2 - Phase Enter"] = {
333955,
},
["Dusty Burrows - Cave 2 - Phase Leave"] = {
333958,
},
["Brons Wacht"] = {
333963,
},
["Flugpunkt von Oribos lehren"] = {
333965,
},
["Interact (Summon Niya) [DNT]"] = {
333967,
},
["ForceCast: Pick Me Up [DNT]"] = {
333972,
333991,
},
["ReverseCast: Pick Me Up [DNT]"] = {
333973,
},
["Spalten des Gladiators"] = {
333975,
347645,
},
["Reflexion: Massaker"] = {
333978,
333980,
},
["Absorption Aura (DNT)"] = {
333981,
},
["UI: Carrying Grouper [DNT]"] = {
333983,
},
["Cancel: UI: Carrying Grouper [DNT]"] = {
333984,
},
["Ausmerzender Stoß"] = {
333985,
},
["Hektisches Hüpfen"] = {
333986,
333988,
},
["ReverseCast: Collecting [DNT]"] = {
333990,
},
["UI: Carrying Gormling [DNT]"] = {
333993,
},
["Cancel: UI: Carrying Gormling [DNT]"] = {
333994,
},
["Belastendes Geschäftsbuch"] = {
333996,
},
["Zerschmetternder Kopfstoß"] = {
333997,
},
["Tunneling [DNT]"] = {
333998,
},
["Dusty Burrows - Matriarch's Den - Phase Enter"] = {
334000,
},
["Barriere des Tempels der Loyalität"] = {
334003,
},
["Schallender Sprung"] = {
334004,
334009,
334093,
334106,
334110,
334129,
337644,
339164,
342566,
},
["Immerwährender Sündenstein"] = {
334005,
},
["Kriegsbanner des Gladiators"] = {
334006,
334007,
340404,
},
["Delivering Supplies [DNT]"] = {
334013,
},
["Z'rali Rides Player Riding Aura"] = {
334014,
},
["[DNT] Maw Dissolve In"] = {
334018,
},
["Blutrünstiger Sturmangriff"] = {
334023,
334025,
385832,
385833,
385834,
397099,
},
["Drop Target [DNT]"] = {
334026,
},
["Stygialeitung platzieren"] = {
334027,
},
["Bindungen des Aspiranten"] = {
334030,
},
["Sichtbarkeit des Tors"] = {
334031,
334032,
334258,
334259,
334260,
},
["Instabiles Konstrukt"] = {
334034,
},
["Z'rali periodic Z Check"] = {
334035,
},
["Ping Vehicle [DNT]"] = {
334037,
1245741,
1245861,
},
["[DNT] Summon Weapon"] = {
334042,
},
["Matriarchinnenhöhlen-Emote 2"] = {
334044,
334045,
},
["Knockback [DNT]"] = {
334047,
454715,
464679,
465455,
471995,
},
["Böse Omen"] = {
334049,
1217882,
1217902,
},
["Gespräch abspielen"] = {
334052,
349551,
},
["Zombiebrut"] = {
334062,
},
["Seele ausgraben"] = {
334063,
},
["Soulkeeper Enter (DNT)"] = {
334074,
334075,
},
["[DNT] Equip Herald's Footpads"] = {
334078,
},
["Ein dunkler Gesang"] = {
334081,
335814,
335822,
},
["Release (DNT)"] = {
334086,
},
["Carry Revendreth Barrel [DNT]"] = {
334102,
},
["[DNT] Ping Hand of Courage"] = {
334104,
},
["[DNT] Ping Hand of Courage - Pause"] = {
334113,
},
["[DNT] Pause Control Aura"] = {
334114,
},
["[DNT] Stone Explosion"] = {
334117,
},
["Vantusrune: Graf Denathrius"] = {
334131,
334136,
},
["Vantusrune: Jäger Altimor"] = {
334132,
334137,
},
["[DNT] Malfunction"] = {
334140,
},
["Todesblitzrisse"] = {
334163,
336924,
342933,
},
["[DNT] Credit: Waystone Open"] = {
334173,
},
["Create Trigger"] = {
334178,
395866,
},
["Jainas Teleport"] = {
334184,
343882,
344947,
},
["Bonding (DNT)"] = {
334188,
},
["In Between LightParam (Oribos to Ardenweald)"] = {
334193,
},
["In Between LightParam (Ardenweald to Oribos)"] = {
334197,
334370,
},
["Kah-Delen-Klon erschaffen"] = {
334198,
},
["Soul Bond (DNT)"] = {
334201,
334202,
334232,
334233,
334235,
334237,
334238,
334240,
},
["Abklingzeit von Dunkelmond-Kartenset: Unbeugsamkeit aktiv"] = {
334206,
},
["Die Andre Seite"] = {
334211,
334218,
334220,
334222,
334224,
334227,
},
["[DNT] Disperse"] = {
334212,
},
["[DNT] Credit: Jailer's Forces Appear 01"] = {
334213,
},
["[DNT] Credit: Jailer's Forces Appear 02"] = {
334214,
},
["[DNT] Credit: Jailer's Forces Encroach"] = {
334215,
},
["Slow Missiles  (DNT)"] = {
334217,
},
["Abklingzeit von Dunkelmond-Kartenset: Fäulnis aktiv"] = {
334229,
},
["Medium Missiles (DNT)"] = {
334230,
},
["Fast  Missiles (DNT)"] = {
334236,
},
["Abklingzeit von Dunkelmond-Kartenset: Rast aktiv"] = {
334249,
},
["Abklingzeit von Dunkelmond-Kartenset: Gier aktiv"] = {
334255,
},
["Im Licht gefangen"] = {
334257,
},
["Breakout [DNT]"] = {
334261,
},
["Conversation [DNT]"] = {
334272,
343557,
343561,
343570,
375316,
447928,
449894,
449898,
449899,
449900,
449901,
462649,
462650,
466430,
467136,
467147,
470181,
1213802,
1213806,
1213807,
1213808,
1213828,
1213880,
1213881,
1213944,
1213949,
1213962,
1241428,
1254361,
1256878,
},
["Schlüsselgeschoss"] = {
334273,
339457,
341338,
344639,
},
["Ausgehungert"] = {
334274,
1275705,
},
["Reading Book (Sitting) [DNT]"] = {
334276,
345979,
},
["Conversation Target"] = {
334279,
},
["Spiegelkontrolle"] = {
334286,
},
["Reizen"] = {
334287,
343298,
},
["Geschenk der Geduld"] = {
334289,
},
["Geschenk des Wissens"] = {
334291,
},
["Geschenk der Einsicht"] = {
334296,
},
["Mirror Base [DNT]"] = {
334297,
},
["Cleanup Conversation"] = {
334299,
},
["Rune der Rituale"] = {
334300,
334327,
334328,
},
["Urteilsgabe"] = {
334310,
},
["Activate Mirror [DNT]"] = {
334312,
},
["Trunk der Mittagsruhe"] = {
334314,
},
["Summon: Ash Ghoul [DNT]"] = {
334316,
},
["Shared: Mirror Visuals (Dissolve In Only) [DNT]"] = {
334318,
},
["Schwärende Fäulnis"] = {
334321,
338470,
348170,
},
["Motivierende Hiebe"] = {
334323,
334324,
},
["Prügelknüppel"] = {
334326,
},
["Rune der Konstrukte"] = {
334330,
334331,
334332,
},
["Kasten aufheben"] = {
334333,
},
["Übergroße Stiefel"] = {
334337,
},
["Schlachtfeldinspiration"] = {
334344,
},
["Schlachtfeldehre"] = {
334346,
},
["[DNT] Blood Splat (Purple)"] = {
334347,
},
["Mondsicht"] = {
334353,
334414,
},
["[DNT] Obelisk Ping"] = {
334355,
},
["Summon Beam Bunny [DNT]"] = {
334356,
},
["Vorwärts"] = {
334368,
334374,
371200,
},
["Zurück"] = {
334369,
334375,
},
["Niya Linger (DNT)"] = {
334376,
},
["Explosives Pergament"] = {
334377,
},
["Versuchsobjekt befreien"] = {
334381,
},
["[DNT] Kill Credit: Rift"] = {
334385,
},
["Paktfähigkeit von Maldraxxus"] = {
334390,
},
["Trunk des schwindenden Zwielichts"] = {
334393,
334400,
},
["[DNT] Smoldering"] = {
334399,
},
["In Between LightParam (Maldraxxus to Oribos)"] = {
334401,
},
["In Between LightParam (Oribos to Maldraxxus)"] = {
334402,
},
["[DNT] Wrong Incense Order"] = {
334410,
},
["Konserviertes Eisenholzsamenkorn"] = {
334412,
},
["[DNT] Adrestes Summoned"] = {
334424,
},
["[DNT] Medium Fire Effect"] = {
334425,
},
["Faeillusion"] = {
334430,
},
["Mirror Teleport [DNT]"] = {
334434,
334437,
334441,
334442,
334445,
334446,
334449,
334450,
},
["\"Geborgter\" Seelenstein"] = {
334439,
},
["Milbenmagnet"] = {
334444,
},
["Geheimnisvolle Spiegel"] = {
334454,
},
["Lautloser Geist"] = {
334459,
334460,
},
["Summon: Praetor [DNT]"] = {
334464,
},
["Summon: Elemental [DNT]"] = {
334465,
},
["Summon: Drust Man [DNT]"] = {
334466,
},
["Summon: Drust Female [DNT]"] = {
334467,
},
["Summon: Super Zombie [DNT]"] = {
334468,
},
["Summon: Spriggan Rare [DNT]"] = {
334469,
},
["Cosmetic Ritual Channel  (Omni)"] = {
334471,
},
["Mask 1: Outcast [DNT]"] = {
334472,
},
["Medium 1: Urn [DNT]"] = {
334473,
},
["Gormeiglibber"] = {
334477,
},
["Schleim klonen"] = {
334478,
},
["On Spawn Slime Perimeter (DNT)"] = {
334479,
},
["Schleimfurcht"] = {
334480,
},
["Reached Slime Delivery Point (DNT)"] = {
334481,
},
["Fetisch platzieren"] = {
334483,
},
["Fleisch trennen"] = {
334488,
},
["Schadensabsorptionsüberprüfung von Generalin Kaal"] = {
334492,
},
["Einschläfernder Schimmerstaub"] = {
339777,
},
["Festlicher rosa Hut"] = {
355383,
},
["Bryndaors Macht"] = {
334502,
},
["Band des Jägersmanns"] = {
334504,
334671,
334685,
335118,
},
["Schimmerstaubschlaf"] = {
334505,
339769,
},
["[DNT] Ping: First Clue"] = {
334506,
},
["[DNT] Ping: Second Clue"] = {
334507,
},
["[DNT] Ping: Third Clue"] = {
334508,
},
["Schlag des Kriegsherren"] = {
334509,
},
["Zum Theater der Schmerzen teleportieren"] = {
334510,
},
["A1/S1"] = {
334514,
},
["A1/S2"] = {
334515,
},
["A2/S1"] = {
334516,
},
["A2/S2"] = {
334517,
},
["A2/S3"] = {
334518,
},
["A3/S1"] = {
334519,
},
["A4/S1"] = {
334520,
},
["A5/S1"] = {
334521,
},
["Blutrote Runenwaffe"] = {
334526,
},
["Verlangsamendes Aufspießen"] = {
334529,
334530,
},
["Schild von Laguas"] = {
334532,
},
["Forschungsarbeiten werfen"] = {
334534,
},
["Schnabelschlitzen"] = {
334535,
},
["Tirnennzorn"] = {
334669,
},
["Ersatzteilkiste"] = {
334545,
},
["Herz des Emblems: Quest abgeschlossen"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Schreckensschuss"] = {
336605,
},
["Credit - Awool Agrees [DNT]"] = {
334569,
},
["Elementarblitzschlag"] = {
334570,
},
["Linken Abzug treffen"] = {
334572,
334574,
},
["Erfolg, Totstellen"] = {
334573,
},
["Irdenes Zermalmen"] = {
407591,
407596,
407597,
407599,
407601,
},
["Rechten Abzug treffen"] = {
334576,
334577,
},
["Blutschattens Herrschaft"] = {
350914,
},
["Koltiras Gunst"] = {
334584,
},
["Ta'sarans Falle"] = {
334587,
},
["Bärenansturm - Einschlag"] = {
334590,
},
["Schnalle der Seelengeborenen"] = {
334592,
352140,
},
["Bärenansturm - Ansturm"] = {
334593,
},
["Fire Ping"] = {
334594,
334600,
334601,
},
["Drustverderbnis"] = {
334595,
},
["Bear Rush - Area Trigger"] = {
334599,
},
["Bear Rush - Area Trigger cancel"] = {
334602,
},
["Gerechtigkeit von Kartell Ta"] = {
334603,
334648,
},
["Blatt auf dem Wasser"] = {
334604,
},
["Ersatzteile beschwören"] = {
334607,
334608,
},
["Geistlose Fixierung"] = {
334609,
},
["Beute jagen"] = {
334610,
383693,
},
["[DNT] Compassion Spawn Effect"] = {
334621,
},
["Abgründige Detonation"] = {
334626,
343481,
1236343,
},
["Zerschmetterte Leitungen"] = {
334630,
},
["Geschenk werfen"] = {
334631,
},
["Bound to Bwonsamdi (DNT)"] = {
334632,
},
["Cosmetic Anima Drain"] = {
334633,
},
["In der Kanalisation"] = {
334638,
},
["Im Amphitheater"] = {
334639,
},
["Vorspeise"] = {
334640,
},
["Near Cliff [DNT]"] = {
334642,
},
["Speer der Pflicht"] = {
334643,
334649,
334652,
334659,
334684,
},
["Area Trigger: Yellow Arrow [DNT]"] = {
334650,
378416,
378419,
378421,
378422,
1225620,
},
["Auf dem Trockenen"] = {
334654,
},
["Blumen verbrennen"] = {
334655,
},
["Fingerfood"] = {
334656,
334657,
},
["ExSPEERte"] = {
334658,
},
["Verängstigte Schreie"] = {
334664,
},
["Cancel: Dragging Thief [DNT]"] = {
334665,
},
["Geschenk untersuchen"] = {
334666,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Seelenschlingen"] = {
334672,
},
["Back to Lily Pad (DNT)"] = {
334682,
},
["Faebanner"] = {
334694,
},
["[DNT] Player Summoned Portal"] = {
334698,
},
["[DNT] Enter Rift - Missile"] = {
334701,
335420,
},
["[DNT] Periodic"] = {
334703,
335419,
392059,
1249360,
1293573,
1298326,
},
["[DNT] Enter Rift - Dissolve"] = {
334707,
335421,
354693,
355469,
},
["Im Riss"] = {
334710,
1258064,
},
["[DNT] Transition Aura + Trigger Missile, Phase Aura, Teleport"] = {
334711,
},
["[DNT] Memorial Shrine Tracking Aura"] = {
334719,
},
["Beschädigte Zielerfassung"] = {
334721,
},
["Griff des Ewigwährenden"] = {
334722,
},
["Dummy Targeter [DNT]"] = {
334723,
},
["[DNT] Give Memorial Shrine Key"] = {
334726,
},
["Pendragons Medaillon"] = {
334730,
334731,
},
["Credit - Slanknen Agrees [DNT]"] = {
334734,
},
["Düstere Omen"] = {
334735,
},
["Seelenschemen beschwören"] = {
334736,
},
["Summon: Rare [DNT]"] = {
334737,
},
["Winter Queen Dissolve In"] = {
334738,
},
["Ardenweald Dissolve In"] = {
334739,
},
["Zugang zu Torghast"] = {
334746,
},
["Vereinte Front"] = {
334752,
334753,
},
["Question [DNT]"] = {
334754,
},
["Essenzentzug"] = {
1257500,
},
["Shades of Bargast Death Cosmetic"] = {
334760,
},
["Ping Dreamweaver"] = {
334762,
},
["Cosmetic - Healing Circle"] = {
334763,
},
["Toten Venthyr fressen"] = {
334766,
},
["Traumwebers Segen"] = {
334767,
},
["Foliant der Macht"] = {
400657,
},
["Dunkle Magie"] = {
334773,
},
["Flaschen auf Tablett tragen"] = {
334777,
},
["Ping Sentry"] = {
334780,
334790,
},
["Cosmetic - Ready Rifle"] = {
334781,
},
["Ich kann mein Haus von hier aus sehen"] = {
334782,
},
["Schädel"] = {
334788,
334822,
},
["Untodesbarriere"] = {
334791,
},
["Bargast befehligen"] = {
335126,
},
["Blutenergie"] = {
1284727,
},
["Blood Beam (DNT)"] = {
334799,
},
["Beflügelnde Präsenz"] = {
334804,
},
["Remove Barrier - Event [DNT]"] = {
334803,
},
["Spirituelles Wissen"] = {
334809,
},
["Schädel beschwören"] = {
334815,
},
["Ripped Soul Ghost Visual"] = {
334816,
},
["Spielercharakterschwächungen entfernen"] = {
334817,
},
["Drustbanner"] = {
334818,
},
["Flinke Hufe"] = {
334829,
354268,
1236565,
},
["Ping Niya"] = {
334830,
},
["Niyas Segen"] = {
334832,
},
["Machtgetränkter Fetisch"] = {
334835,
},
["Zauber überschreiben"] = {
334838,
334839,
334861,
334892,
},
["Schimmerblüte"] = {
334840,
},
["Cosmetic - Speed Circle"] = {
334843,
},
["Eisige Füße"] = {
334849,
396713,
},
["Cancel High and Dry (DNT)"] = {
334847,
},
["Faeharfe spielen"] = {
334853,
},
["Defend Yourself [DNT]"] = {
334859,
},
["Cosmetic - Damage Circle"] = {
334862,
},
["Ätzender Dreck"] = {
357203,
},
["Effizienz des Jägers"] = {
334865,
},
["Todesreißer beschwören"] = {
334867,
},
["Korayns Segen"] = {
334869,
},
["Faetrommel spielen"] = {
334871,
},
["Schließkassette fallen lassen"] = {
334876,
334877,
},
["Klebriger Dreck"] = {
334878,
},
["Siegesansturm"] = {
334879,
},
["Cloned Slime Perimeter (DNT)"] = {
334880,
},
["Rasendes Monstrum"] = {
334895,
334896,
},
["Azurblaues Sternblatt"] = {
334891,
},
["Gefleckter Traumpilz"] = {
334894,
},
["Seelenmarter"] = {
334897,
},
["Schleimkugel"] = {
334903,
},
["Xandrias Angriff"] = {
334905,
},
["[DNT] Gateway Shard Active Visual"] = {
334906,
},
["Unterdrückende Atmosphäre"] = {
334952,
},
["Spawn State Dead (No Anim)"] = {
334911,
},
["Umbralaufprall"] = {
334917,
334918,
},
["Stangenwaffe"] = {
334922,
},
["Zackenhieb"] = {
334929,
},
["[DNT] Ping: Bridge Reached"] = {
334931,
},
["Grausamer Sprung"] = {
334939,
334942,
334945,
334953,
},
["Ping Healer"] = {
334946,
},
["Koloss erschaffen"] = {
334947,
},
["Räumliche Verschiebung"] = {
334951,
},
["Beobachter Ryleth beschwören"] = {
334954,
},
["Harmonische Resonanz"] = {
334959,
},
["Flammen des Mutes"] = {
335117,
335987,
335998,
345337,
},
["Zerschmettertes Fleisch"] = {
334964,
},
["Goliath: Offline"] = {
334966,
},
["Reizendes Kreischen"] = {
334967,
},
["Essenzverschiebung"] = {
334972,
335457,
336614,
338563,
342639,
342644,
342645,
346280,
},
["Timer 1"] = {
334978,
},
["Timer 2"] = {
334979,
},
["Timer 3"] = {
334981,
},
["Perlenstrang"] = {
334992,
},
["Unerschütterlicher Wächter"] = {
334993,
},
["Knochenspeer"] = {
334995,
335296,
342675,
},
["PvP-Macht für Haustierkämpfe"] = {
334997,
},
["Stellarwolke"] = {
335001,
335002,
335003,
},
["[DNT] Cosmetic Missile"] = {
335006,
395568,
395569,
395570,
395571,
},
["Brutale Vitalität"] = {
335010,
384036,
},
["Glitzerstaub"] = {
335012,
345112,
345168,
},
["Flüchtige Anima"] = {
349989,
},
["Wächter alarmieren"] = {
335023,
},
["Wille von Thros"] = {
335025,
},
["Holzstück werfen"] = {
335026,
335166,
},
["[DNT] Event - Waystone Charged"] = {
335037,
},
["Sündensucher"] = {
335038,
335114,
335115,
335116,
},
["Holzstückeinschlag"] = {
335039,
},
["Goliathbollwerk"] = {
335047,
338639,
},
["Todesfeueressenz"] = {
335051,
},
["Ungezügelte Gebrechen"] = {
335052,
},
["Schwach leuchtende Glut"] = {
335054,
335057,
},
["EotJ: Set Points (0)"] = {
335058,
},
["Negative Energiemarke"] = {
335069,
345693,
},
["Kristallhammer schmieden"] = {
335073,
},
["Randomize Name: Violence (Expelled) [DNT]"] = {
335075,
},
["Randomize Name: Gluttony (Expelled) [DNT]"] = {
335078,
},
["Ketten des Kerkermeisters"] = {
335084,
335086,
338906,
},
["Kleiner glatter Stachel"] = {
335088,
},
["[DNT] Ping Units"] = {
335093,
335094,
},
["Milchglassplitter"] = {
335095,
},
["[DNT] Cosmetic - Hephaesius Forging"] = {
335104,
},
["Credit - Banner Planted [DNT]"] = {
335106,
},
["Drop Anima Canister [DNT]"] = {
335108,
},
["Trümmer fallen lassen"] = {
335109,
},
["Trümmerabwurf"] = {
335110,
},
["Mal des Jägersmanns"] = {
335111,
335112,
335113,
},
["Margore befehligen"] = {
335120,
},
["Babyschleim beschwören"] = {
335121,
354829,
354859,
358997,
358998,
},
["Jagged Claws Dummy"] = {
335122,
},
["Schleim beansprucht"] = {
335124,
},
["Rip Soul Dummy"] = {
335125,
},
["Hecutis befehligen"] = {
335127,
},
["Flüssigmaterialakkumulator"] = {
335130,
335708,
},
["[DNT] Ritual Corpse - WADead04"] = {
335132,
},
["Crasher 1: Complete [DNT]"] = {
335133,
},
["[DNT] OmniChannel"] = {
335134,
},
["Crasher 2: Complete [DNT]"] = {
335135,
},
["Crasher 3: Complete [DNT]"] = {
335136,
},
["Crasher 4: Complete [DNT]"] = {
335137,
},
["Crasher 5: Complete [DNT]"] = {
335138,
},
["Mit Dreck bedeckt"] = {
335140,
335245,
335246,
344109,
346510,
},
["[DNT] PriestChannel"] = {
335144,
},
["[DNT] Cosmetic Missiles"] = {
335145,
335146,
335147,
336501,
},
["Zeichen des Wirbelnden Nethers"] = {
335148,
},
["Zeichen der Geißel"] = {
335149,
},
["Zeichen des Zerstörers"] = {
335150,
},
["Zeichen der Nebel"] = {
335151,
},
["Zeichen des Eisens"] = {
335152,
},
["[DNT] Feign Death State"] = {
335153,
335162,
335163,
451019,
1224353,
},
["[DNT] Collapsed Goliath Buff"] = {
335154,
335155,
},
["[DNT] Fix Goliath"] = {
335156,
},
["Amulett aufladen"] = {
335167,
},
["[DNT] Ping Hephaesius"] = {
335168,
},
["[DNT] Ping Vashj to Head to Whisperer Vyn"] = {
335169,
},
["In versteckte Form verwandeln"] = {
335176,
},
["Death Anima [DNT]"] = {
335178,
},
["Play RTC: Wildseed Damaged"] = {
335179,
},
["Nebelgeschosse"] = {
335182,
335183,
},
["Frost Anima [DNT]"] = {
335184,
},
["Gefräßiges Schmettern"] = {
335187,
1216009,
1331742,
},
["Summoner Anima [DNT]"] = {
335188,
},
["Willen schwächen"] = {
335190,
},
["[DNT] Hide Chest for RP"] = {
335191,
},
["[DNT] Show Chest"] = {
335192,
},
["[DNT] Start Larion RP"] = {
335194,
},
["[DNT] Cancel Larion RP"] = {
335195,
},
["[DNT] Summon Kleia and Uther"] = {
335207,
335213,
},
["Covered in Muck [DNT]"] = {
335212,
},
["Reiterhaken"] = {
335248,
},
["Checkpoint 0 - Mistveil Tangle [DNT]"] = {
335217,
},
["Channel Anima [DNT]"] = {
335224,
},
["Eiserne Jungfrau"] = {
335225,
335226,
348465,
348680,
348681,
},
["Checkpoint Failed - Mistveil Tangle [DNT]"] = {
335227,
341992,
},
["Maw Testing"] = {
335228,
347132,
},
["Donnerfürst"] = {
385840,
},
["Aschene Dampfwalze"] = {
335232,
335234,
392536,
392537,
},
["Gieriges Schmettern"] = {
1221152,
},
["Bollwerke zerschlagen"] = {
335242,
},
["[DNT] DK Shadow Channel"] = {
335247,
},
["Ve'nari beschwören"] = {
335249,
358144,
},
["Der Gluthof"] = {
335252,
},
["Die Gräfin"] = {
335254,
},
["Mikanikos"] = {
335256,
},
["Vorstellungsschreiben"] = {
335258,
},
["Gnadenloser Knochenmahler"] = {
335260,
346574,
383316,
383317,
},
["[DNT] Teleport: The Maw"] = {
335262,
},
["[DNT] Teleport: Detrithos"] = {
335264,
},
["Schlachtenfürst"] = {
346369,
346370,
386630,
386631,
386632,
},
["Manifestation Power [DNT]"] = {
335277,
},
["Kampfvernähter Roc"] = {
335280,
335288,
335701,
},
["Roc bändigen"] = {
335283,
},
["Zielsucher für 'Außer Kontrolle'"] = {
335285,
386627,
},
["Einschneidende Erkenntnis"] = {
335289,
335290,
335917,
335921,
346548,
},
["Fleisch in Panik"] = {
335291,
},
["Kettenverbindung"] = {
335293,
335294,
335300,
335468,
335779,
340551,
342430,
},
["Berstende Kette"] = {
335295,
},
["Riesenfäuste"] = {
335297,
335298,
},
["Gezackte Fesseln"] = {
335305,
335306,
342080,
},
["Do Thing [DNT]"] = {
335309,
},
["Zielschutz für 'Versteinerndes Heulen'"] = {
335310,
},
["Summon: Devourer (Swarmer) [DNT]"] = {
335311,
},
["Summon: Devourer (Mite) [DNT]"] = {
335312,
},
["Aegis des Wächters"] = {
335313,
},
["Summon: Devourer (Gorger) [DNT]"] = {
335314,
},
["Summon: Devourer (Worldeater) [DNT]"] = {
335315,
},
["Schlund von Thros"] = {
335316,
},
["Command Margore Conversation"] = {
335318,
},
["Command Bargast Conversation"] = {
335319,
},
["Command Hecutis Conversation"] = {
335320,
},
["Shadow Shift Conversation"] = {
335321,
},
["Versteckte Begierde"] = {
335375,
335377,
},
["[DNT] Rift FX"] = {
335323,
},
["Jump [DNT]"] = {
335325,
335329,
355821,
355825,
356428,
356454,
391911,
1256912,
},
["EotJ: Add Points (1000)"] = {
335333,
},
["Hoffnungsbrecher"] = {
335344,
357727,
364237,
},
["Kettenschmettern"] = {
335354,
335470,
335471,
335472,
335473,
339190,
341716,
346269,
347515,
},
["Steinbeben"] = {
335361,
335371,
341101,
348698,
},
["[DNT] Leave Phase"] = {
335363,
335364,
},
["[DNT] Periodic Trigger"] = {
335366,
},
["Verschlungene Anima"] = {
335370,
},
["[DNT] Pillar Counter"] = {
335376,
},
["RTC: Meet the Countess [DNT]"] = {
335378,
335384,
},
["Losgerissene Seele, Bewegungsgeschwindigkeit"] = {
335379,
335381,
},
["Emote zum Erfolg des Spielercharakters"] = {
335382,
335394,
},
["Ikaran's Promise (DNT)"] = {
335383,
},
["Versagendes Fleisch"] = {
335390,
},
["Brutalize (DNT)"] = {
335393,
},
["Clora's Promise (DNT)"] = {
335402,
},
["Summon Vol'jin in Beastwarrens (DNT)"] = {
335403,
335410,
},
["Eipfleger beschwören"] = {
335407,
},
["Hologramm + Name"] = {
335408,
},
["Bear and Dragon Conversation"] = {
335409,
},
["[DNT] Remornia (Clickable Box)"] = {
335411,
},
["Versetzungsstoß"] = {
335412,
335413,
},
["Track Hir'eek (DNT)"] = {
335414,
},
["[DNT] Kill Credit: Exit Rift"] = {
335415,
},
["Auge des Kerkermeisters: Leuchtfeuer der Seele"] = {
335417,
},
["[DNT] Transition Aura + Trigger Credit, Cancel Phase Aura, Teleport"] = {
335418,
},
["Ping Vol'jin (DNT)"] = {
335422,
},
["Anhänger: Thela Seelenschlucker"] = {
335423,
},
["Seelenberührte Sporen"] = {
335424,
},
["Anhänger: Grub Grabgut"] = {
335425,
},
["Anhänger: Nerith Dunkelschwinge"] = {
335426,
},
["Anhänger: Steinschmeißer"] = {
335427,
},
["Track Shadra (DNT)"] = {
335428,
},
["Anhängerin: Kaletar die Heilerin"] = {
335429,
},
["Anhänger: Ayeleth der Beraubte"] = {
335430,
},
["Archonsegen"] = {
335435,
},
["Rezan Fades (DNT)"] = {
335436,
},
["Rezan's Essence (DNT)"] = {
335440,
},
["Goldene Feder"] = {
335441,
},
["Lord Herne nimmt Position ein"] = {
335442,
},
["Aschener Hunger"] = {
335448,
},
["Ausbeuter"] = {
335452,
},
["Track Ashamane Pt 1 (DNT)"] = {
335453,
},
["Track Ashamane Pt 2 (DNT)"] = {
335454,
},
["Track Ashamane Pt 3 (DNT)"] = {
335455,
},
["Zurückhaltende Kette"] = {
335465,
335476,
},
["[DNT] Anima Crystal Shard Complete 01"] = {
335466,
},
["Auge des Kerkermeisters: Aktuell Stufe 05"] = {
335478,
},
["Battle for Azeroth ausgewählt"] = {
335482,
420122,
420123,
},
["Sinseeker Conversation"] = {
335488,
},
["[DNT] Summon Aspirant"] = {
335489,
},
["[DNT] Ping: Enter Trigger"] = {
335492,
},
["Trennendes Brüllen"] = {
335518,
335519,
},
["[DNT] Ping: Leave Trigger"] = {
335496,
},
["Machtschwung"] = {
335497,
335523,
335553,
335556,
},
["[DNT] Apply Trigger to Unit"] = {
335498,
},
["Dunkelvorstoß"] = {
335501,
},
["Auge des Kerkermeisters: Tötungsbefehl"] = {
335503,
},
["Quest Tracker Stonehuck"] = {
335504,
},
["[DNT] Anima Crystal Shard Complete 02"] = {
335506,
},
["[DNT] Anima Crystal Shard Complete 03"] = {
335507,
},
["[DNT] Anima Crystal Shard Complete 04"] = {
335508,
},
["[DNT] Anima Crystal Shard Complete 05"] = {
335510,
},
["[DNT] Anima Crystal Shard Complete 06"] = {
335512,
},
["[DNT] Anima Crystal Shard Complete 07"] = {
335513,
},
["Leda's Promise (DNT)"] = {
335515,
},
["Spiegelfalle"] = {
335516,
335527,
350494,
350495,
350497,
350499,
},
["Eid der Ernter"] = {
335533,
335539,
},
["Quest Tracker Thela"] = {
335534,
},
["[DNT] Anima Crystal Shard Complete 08"] = {
335535,
},
["[DNT] Anima Crystal Shard Complete 09"] = {
335543,
},
["Empower Area [DNT]"] = {
335545,
},
["Explosion (DNT)"] = {
335547,
},
["Sophone's Promise (DNT)"] = {
335548,
},
["[DNT] Anima Crystal Shard Complete 10"] = {
335551,
},
["Quest Tracker Kaletar"] = {
335554,
},
["Kadenz von Fujieda"] = {
335558,
383918,
383919,
},
["Pendel des bevorstehenden Untergangs"] = {
335557,
},
["[DNT] Anima Crystal Shard Complete 11"] = {
335560,
},
["Chakramwerfer"] = {
335562,
},
["[DNT] Anima Crystal Shard Complete 12"] = {
335563,
},
["[DNT] Anima Crystal Shard Complete 13"] = {
335565,
},
["Tasche mit Munition"] = {
335566,
},
["[DNT] Anima Crystal Shard Complete 14"] = {
335568,
},
["[DNT] Anima Crystal Shard Complete 15"] = {
335569,
},
["[DNT] Anima Crystal Shard Complete 16"] = {
335570,
},
["Taxi Path - Beat Boss"] = {
335571,
},
["[DNT] Anima Crystal Shard Complete 17"] = {
335572,
},
["Sylvar verschwinden lassen"] = {
335573,
},
["Taxi Path - Beat Boss Return"] = {
335575,
},
["Wache der Weisen"] = {
335842,
},
["Quest Tracker Ayeleth"] = {
335580,
335585,
},
["Essenzborn tragen"] = {
335581,
},
["[DNT] Anima Crystal Shard Complete 18"] = {
335583,
},
["[DNT] Anima Crystal Shard Complete 19"] = {
335584,
},
["Sofortige Auslöschung"] = {
335586,
348974,
359383,
},
["[DNT] Anima Crystal Shard Complete 20"] = {
335588,
},
["[DNT] Anima Crystal Shard Complete 21"] = {
335590,
},
["Handwerk: Amulett des Eifers"] = {
335591,
},
["Amulett des Eifers"] = {
335593,
335596,
},
["Wille des Berserkers"] = {
335597,
},
["Gegenwart ausgewählt"] = {
335595,
335807,
},
["Nachhall"] = {
335598,
341264,
394332,
},
["Bebende Schockwelle"] = {
335599,
335604,
335637,
335669,
335670,
335676,
335682,
},
["Leuchtpollensäckchen"] = {
335600,
},
["Silberglassplitter"] = {
335601,
},
["Amulett der Hartnäckigkeit"] = {
335602,
335603,
},
["Handwerk: Amulett der Hartnäckigkeit"] = {
335605,
},
["Partikel des Blutdursts"] = {
335607,
},
["Bruchstück eines majestätischen Geweihs"] = {
335608,
},
["[DNT] Anima Crystal Shard Complete 22"] = {
335609,
},
["Kapsel des reinen Mondlichts"] = {
335611,
},
["[DNT] Anima Crystal Shard Complete 23"] = {
335613,
},
["[DNT] Anima Crystal Shard Complete 24"] = {
335615,
},
["Drinking Chalice (Sitting) [DNT]"] = {
335617,
},
["Amulett der Stärkung 4"] = {
335618,
},
["Amulett der Zwietracht"] = {
335619,
338128,
338129,
},
["Gezackte Pfeilspitze"] = {
335620,
},
["[DNT] Anima Crystal Shard Complete 25"] = {
335621,
},
["[DNT] Anima Crystal Shard Complete 26"] = {
335622,
},
["[DNT] Anima Crystal Shard Complete 27"] = {
335625,
},
["Amulett des Fokus"] = {
335626,
345032,
345034,
345035,
345036,
},
["[DNT] Anima Crystal Shard Complete 28"] = {
335627,
},
["[DNT] Anima Crystal Shard Complete 29"] = {
335628,
},
["Blutgetränkte Bogensehne"] = {
335630,
},
["[DNT] Anima Crystal Shard Complete 30"] = {
335631,
},
["Zielfernrohr des Todesboten"] = {
335632,
},
["[DNT] Anima Crystal Shard Complete 31"] = {
335634,
},
["[DNT] Anima Crystal Shard Complete 32"] = {
335636,
},
["[DNT] Anima Crystal Shard Complete 33"] = {
335638,
},
["[DNT] Anima Crystal Shard Complete 34"] = {
335639,
},
["[DNT] Anima Crystal Shard Complete 35"] = {
335640,
},
["Getrocknetes Bestienblut"] = {
335643,
},
["Weißes Pollenpartikel"] = {
335644,
},
["Perfekt erhaltenes Insekt"] = {
335645,
},
["Machterfüllter Stoß"] = {
335646,
},
["[DNT] Anima Crystal Shard Complete 36"] = {
335647,
},
["[DNT] Anima Crystal Shard Complete 37"] = {
335648,
},
["[DNT] Anima Crystal Shard Complete 38"] = {
335649,
},
["[DNT] Anima Crystal Shard Complete 39"] = {
335650,
},
["[DNT] Anima Crystal Shard Complete 40"] = {
335651,
},
["[DNT] Anima Crystal Shard Complete 41"] = {
335652,
},
["[DNT] Anima Crystal Shard Complete 42"] = {
335653,
},
["[DNT] Anima Crystal Shard Complete 43"] = {
335654,
},
["[DNT] Anima Crystal Shard Complete 44"] = {
335655,
},
["[DNT] Anima Crystal Shard Complete 45"] = {
335656,
},
["[DNT] Anima Crystal Shard Complete 46"] = {
335657,
},
["[DNT] Anima Crystal Shard Complete 47"] = {
335658,
},
["[DNT] Anima Crystal Shard Complete 48"] = {
335659,
},
["[DNT] Anima Crystal Shard Complete 49"] = {
335660,
},
["[DNT] Anima Crystal Shard Complete 50"] = {
335661,
},
["Taxi Path - Shortcut Forward"] = {
335662,
},
["Abkürzung vorwärts aktivieren"] = {
335663,
},
["[DNT] Teleport: Waystone"] = {
335665,
},
["Ripped Soul Despawn Cosmetic"] = {
335672,
},
["Sky Battle RTC"] = {
335673,
},
["Steward Hold Broom (NOT SWEEPING ANIM) - Breakable"] = {
335688,
},
["Getrocknetes Blütenblatt"] = {
335689,
},
["Reverse Cast Other Half (DEMON CREATOR)"] = {
335692,
},
["Handwerk: Kyrianische Schmiedeausrüstung"] = {
335696,
},
["Abgeschirmtes Aufladen"] = {
335697,
335815,
335819,
},
["Siegel der schmerzhaften Erinnerungen"] = {
335705,
},
["Zum Konservatorium der Königin reisen"] = {
335702,
},
["Konservatorium der Königin"] = {
335703,
335787,
344292,
344304,
},
["Verurteilten beschwören"] = {
335709,
335732,
335835,
},
["Anhänger: Kythekios"] = {
335715,
},
["Revanche"] = {
335734,
},
["Hound Death Conversation 01"] = {
335722,
},
["Hound Death Conversation 02"] = {
335726,
},
["Hound Death Conversation 03"] = {
335727,
},
["Beschwörer fehlt, verschwinden lassen"] = {
335728,
},
["Animakrankheit"] = {
335730,
},
["Ermächtigter Wurf"] = {
335735,
335736,
},
["Unwohlsein"] = {
335738,
},
["Freundschaftsringe"] = {
335741,
},
["Anhängerin: Teliah"] = {
335742,
},
["Anhänger: Telethakas"] = {
335743,
},
["Massiver Ansturm"] = {
335744,
335748,
335756,
335761,
396600,
396601,
},
["Grow Aura"] = {
335745,
},
["Seelenbeschwörung"] = {
335746,
},
["Gehärtetes Rindenstück"] = {
335747,
},
["Summon Memories [DNT]"] = {
335749,
},
["Missile: Summon Memories [DNT]"] = {
335750,
},
["Drahtspule"] = {
335754,
},
["Seismischer Nachhall"] = {
335759,
335760,
382956,
},
["Eine Melodie spielen"] = {
335763,
},
["Verschmolzenes Geistertröpfchen"] = {
335766,
},
["Unerbittliche Anziehung"] = {
335767,
},
["Credit - Gazed into the Mirror [DNT]"] = {
335770,
},
["Energiefokussierkristall"] = {
335771,
},
["Stand Here [DNT]"] = {
335772,
},
["Walzende Venthyr"] = {
335773,
},
["Unnachgiebiger Schild"] = {
335774,
335775,
335776,
335777,
335778,
346693,
},
["[DNT] Send Event to Khaliiq"] = {
335782,
},
["Vom Konservatorium der Königin reisen"] = {
335786,
},
["Quest Tracker Kythekios"] = {
335788,
},
["Kill Credit: Soulbind with Draven"] = {
335790,
},
["Ping Spell Bunny"] = {
335797,
},
["Quest Tracker Teliah"] = {
335799,
335818,
335830,
335841,
},
["Wilden Speer schleudern"] = {
335802,
},
["Wilden Speer tragen"] = {
335803,
},
["Mograines Truppen"] = {
335804,
},
["Bastion der Archon"] = {
335805,
},
["[DNT] Shielded Charging"] = {
335808,
},
["\"Restless Dreamer\" Second Conversation"] = {
335810,
},
["Kyrianerangriff"] = {
335813,
},
["Anima Ring [DNT]"] = {
335823,
},
["[DNT] Fel Reaver Spawn"] = {
335827,
},
["[DNT] Ping Self"] = {
335828,
356473,
},
["Mograine befreien"] = {
335829,
},
["Ausrüstung benutzen"] = {
335832,
},
["Kleia Skill 2 (DNT)"] = {
335833,
},
["Kleia Skill 3 (DNT)"] = {
335834,
},
["Friedhof"] = {
335838,
1242218,
},
["Kill Credit: Soulbind with Theotar"] = {
335846,
},
["Zerfallende Illusion"] = {
335848,
335850,
},
["Amulett der Energetisierung"] = {
335849,
},
["Amulett der Stärkung 7"] = {
335854,
},
["Mittlerteleport"] = {
335855,
},
["Ride dragon [DNT]"] = {
335860,
},
["Sündensteinschlag"] = {
335868,
},
["Quest Complete: Ancient Sinstone [DNT]"] = {
335871,
},
["Klammernder Befall"] = {
335881,
340649,
},
["Flattern!"] = {
335883,
},
["Temels Rückkehr"] = {
335884,
},
["Temel Aura"] = {
335885,
},
["Irdene Harmonie"] = {
382020,
1271104,
},
["Post Darkreach [DNT]"] = {
335887,
},
["Urzeitlicher Flutenkern"] = {
382045,
},
["Flug aus dem Dunkelvorstoß"] = {
335890,
},
["Gezeitentotem des Geistwandlers"] = {
335892,
404522,
404523,
},
["Jonats Naturfokus"] = {
335894,
347815,
},
["Urzeitliche Lavaauslöser"] = {
335896,
},
["Botenfresser"] = {
335898,
},
["Vermächtnis der Frosthexe"] = {
335901,
},
["Allied Forces [dnt]"] = {
335905,
},
["'Unerbittliche Anziehung' abbrechen"] = {
335906,
},
["Hauptgericht"] = {
335908,
},
["Dessert"] = {
335909,
},
["Nekrotischer Wirbel"] = {
335918,
},
["Netzformen"] = {
335919,
},
["Seelennetz reparieren"] = {
335920,
},
["[DNT] Javelin Visual"] = {
335922,
},
["Legt den Schwur ab"] = {
335923,
},
["Bund des Schleims"] = {
335926,
},
["Geisterhuhn auf dem Kopf"] = {
335929,
},
["Geschärftes Urteil"] = {
335930,
},
["Gefrierender Impuls"] = {
335938,
335955,
},
["[DNT] Heraclor Kills a Unit"] = {
335950,
},
["Macht des Primus"] = {
335958,
335959,
335961,
361409,
361667,
},
["Klammer"] = {
345955,
},
["Dunkelvorstoß abbrechen"] = {
335964,
},
["Cancel Stand Here [DNT]"] = {
335971,
},
["Barrikadenkollision beschwören"] = {
335973,
},
["Leuchtfeuer des Mutes"] = {
335975,
},
["Rückgrat"] = {
338057,
},
["Lebensfresserbeschwörung"] = {
335985,
},
["Randomize Guests: Group A [DNT]"] = {
335989,
},
["Randomize Guests: Group B [DNT]"] = {
335990,
},
["Randomize Guests: Group C [DNT]"] = {
335991,
},
["Randomize Guests: Group D [DNT]"] = {
335992,
},
["Seelennetz verzaubern"] = {
335993,
},
["Sprungdämmerpilz"] = {
335994,
335995,
},
["Schwelender Zorn"] = {
336004,
},
["Remove final Barrier - Event [DNT]"] = {
336001,
},
["Der Bußfertige"] = {
336009,
},
["Remove: 1 Extra Invitation [DNT]"] = {
336013,
},
["Kampf entfernen"] = {
336017,
},
["Boss 01 RP Charge to Dest"] = {
336023,
},
["Boss 01 RP Knock Down"] = {
336025,
},
["Mu'dud"] = {
338058,
},
["Quest Tracker Ispiron"] = {
336035,
},
["Grauenhafter Fledderflügel"] = {
1263383,
},
["Knochenvernähter Fleischroc"] = {
338052,
},
["[DNT] Create Items"] = {
336049,
},
["Aura: Do Things After Exit Scenario [DNT]"] = {
336050,
},
["Pustulöser Ausstoß"] = {
336051,
336056,
},
["Barrikade zerstören"] = {
336053,
336634,
},
["Forstpirscher"] = {
336054,
},
["Pustulöse Lache"] = {
345630,
},
["Verwurzelte Erinnerungen"] = {
336059,
344931,
344932,
},
["Schleimansturm"] = {
336061,
336090,
336105,
},
["Lavarückstrom des Windsprechers"] = {
336065,
378268,
},
["In Tasche stecken"] = {
336073,
336260,
338472,
339618,
339680,
339746,
},
["Kaal Statue Stop Intro Conversation"] = {
336081,
},
["Grashaal Statue Stop Intro Conversation"] = {
336089,
},
["Gormling in einer Tasche tragen"] = {
336092,
336109,
339620,
339621,
},
["[DNT] Summon Abomination"] = {
336094,
},
["Geld her!"] = {
336095,
336198,
},
["Gefangenes Nebeltrugbild"] = {
336097,
},
["Monstrosität töten"] = {
336099,
336106,
},
["Barricade Ping"] = {
336100,
},
["Remove Guardian Aura From Player"] = {
336112,
},
["Dunkelschwingenansturm"] = {
336114,
336115,
},
["Staubschlag"] = {
336116,
359905,
},
["Ritualermächtigung"] = {
336117,
336119,
1289234,
},
["Gormbeutel tragen"] = {
336118,
},
["Gormone"] = {
336123,
},
["Knockerbocker's Wares [DNT]"] = {
336129,
336189,
336274,
},
["Zerschmetternde Schockwelle"] = {
336137,
},
["I Dreamed a Dream: Client-Side Scene"] = {
336138,
},
["Behaltet die Schuhe im Auge!"] = {
336140,
},
["Gemächlicher Gang"] = {
336147,
343296,
},
["Makelloser Stil"] = {
336150,
},
["WQ aktiv"] = {
336152,
},
["Frosch in Tasche stecken"] = {
336156,
},
["Drakas Reserven"] = {
336157,
},
["Expressdienst"] = {
336160,
},
["Dichter Nebel"] = {
349998,
433026,
1238883,
},
["Roben des Kollaborateurs"] = {
342094,
},
["Joyful Aura (DNT)"] = {
336179,
},
["Erlesene Zutaten"] = {
336184,
},
["Chopping (DNT)"] = {
336186,
},
["Einzelgängerische Beute"] = {
336190,
336258,
},
["Unvergesslicher Sieg"] = {
336191,
336642,
},
["Seelenmeisterschaft - Kunsthandwerker"] = {
336194,
},
["Seelenmeisterschaft - Architekten"] = {
336195,
},
["Seelenmeisterschaft - Animaweber"] = {
336196,
},
["Seelenmeisterschaft - Alle"] = {
336197,
},
["WAWheelBarrowStand [DNT]"] = {
336202,
},
["[DNT] Ping: Darion Pull"] = {
336205,
},
["[DNT] Pull Player"] = {
336207,
},
["Mittlerfalle"] = {
336208,
336209,
},
["Schwur des Soldaten"] = {
336210,
336212,
},
["Quest Complete: Faulty Fireworks [DNT]"] = {
336213,
},
["Duellform"] = {
336236,
},
["Anhänger: Wonnenschwinge"] = {
336220,
},
["Anhängerin: Dämmerblatt"] = {
336221,
},
["Duellantenstoß"] = {
336222,
},
["Anhängerin: Karynmwylyann"] = {
336223,
},
["Anhänger: Chalkyth"] = {
336224,
},
["Anhänger: Lloth'wellyn"] = {
336226,
},
["Anhängerin: Yira'lya"] = {
336227,
},
["Duellantenschuss"] = {
336234,
},
["Klatsch verbreiten"] = {
336391,
336457,
},
["Zeichen der Anerkennung"] = {
336245,
},
["Mittelpunkt der Party"] = {
336247,
},
["Quest Tracker Blisswing"] = {
336248,
},
["Kill Credit: Wayward Gormling"] = {
336251,
},
["Schleimwurf"] = {
468725,
},
["Quest Tracker Duskleaf"] = {
336259,
},
["Quest Tracker Karynmwylyann"] = {
336261,
},
["Quest Tracker Chalkyth"] = {
336263,
},
["Mord'rethar Aura"] = {
336264,
},
["Quest Tracker Lloth'wellyn"] = {
336265,
},
["Blitzkonzentration"] = {
373474,
},
["Teleportkugel beschwören"] = {
336275,
},
["Erinnerungen bergen"] = {
336278,
},
["[DNT] Set World State: Boss 2"] = {
336280,
},
["[DNT] Player Tier Choice: Boss 2"] = {
336281,
},
["[DNT] Player Tier Choice: Boss 3"] = {
336286,
},
["[DNT] Player Tier Choice: Boss 4"] = {
336287,
},
["[DNT] Player Tier Choice: Boss 5"] = {
336288,
},
["[DNT] Player Tier Choice: Boss 6"] = {
336289,
},
["[DNT] Player Tier Choice: Boss 7"] = {
336290,
},
["[DNT] Player Tier Choice: Boss 8"] = {
336291,
},
["Signal zum Vorrücken"] = {
336293,
350204,
},
["[DNT] Player Tier Choice: Boss 9"] = {
336294,
},
["[DNT] Player Tier Choice: Boss 10"] = {
336295,
},
["[DNT] Set World State: Boss 3"] = {
336297,
},
["[DNT] Set World State: Boss 4"] = {
336298,
},
["[DNT] Set World State: Boss 5"] = {
336299,
},
["[DNT] Set World State: Boss 6"] = {
336300,
},
["[DNT] Set World State: Boss 7"] = {
336302,
},
["[DNT] Set World State: Boss 8"] = {
336303,
},
["[DNT] Set World State: Boss 9"] = {
336304,
},
["[DNT] Set World State: Boss 10"] = {
336305,
},
["Wildsamenwurzelfaser"] = {
336307,
},
["Validated Objectives Completed (DNT)"] = {
336308,
},
["Zayhad Final Credit (DNT)"] = {
336310,
},
["Eiskalter Sturm"] = {
336380,
},
["Frisch geschlüpfte Spinnlinge"] = {
336320,
},
["Teleport From Finale Scenario [DNT]"] = {
336324,
},
["Anima einlagern"] = {
336767,
360537,
360634,
},
["Bounding Shroom [DNT]"] = {
336329,
336330,
336331,
336333,
336335,
336336,
},
["[DNT] Ping Gormlings"] = {
336346,
338487,
339622,
339731,
342118,
342119,
342120,
342121,
},
["Recovering Memories (DNT)"] = {
336353,
},
["Feuerenergie"] = {
336358,
374031,
},
["Schleime beschwören"] = {
336361,
},
["Großzügiges Geschenk"] = {
336362,
336378,
},
["Ping Self: Find Rare Mushroom [DNT]"] = {
336363,
},
["TP Credit"] = {
336366,
},
["Perk 7: Quest Complete [DNT]"] = {
336368,
},
["Kauterisierende Schatten"] = {
459990,
459992,
},
["Kritischer Widerstand"] = {
336372,
},
["[DNT] Return Hammer"] = {
336375,
},
["Großzügiges Geschenk geben"] = {
336376,
},
["Schadensabwendung"] = {
336379,
},
["[DNT] Dummy Visual"] = {
336381,
462561,
},
["Cancel Rooted Memories (DNT)"] = {
336386,
},
["Versiegelte Essenzsphäre"] = {
336387,
},
["Last der Reue"] = {
336388,
336404,
},
["Beschwören: Schubkarre"] = {
336403,
},
["Gossip Blocker [DNT]"] = {
336410,
},
["Qualität"] = {
336411,
1264994,
1264995,
1265651,
1265652,
1265653,
1265654,
1265655,
1265656,
1265657,
1265658,
1265710,
1265711,
1265712,
},
["Die Fackel der Herausforderung"] = {
336414,
},
["Legendary Crafting - Rune 01 (DNT)"] = {
336419,
},
["Legendary Crafting - Rune 02 (DNT)"] = {
336421,
},
["Legendary Crafting - Rune 03 (DNT)"] = {
336422,
},
["Legendary Crafting - Rune 04 (DNT)"] = {
336423,
},
["Legendary Crafting - Rune 05 (DNT)"] = {
336424,
},
["Legendary Crafting - Rune 06 (DNT)"] = {
336425,
},
["Legendary Crafting - Rune 07 (DNT)"] = {
336426,
},
["Legendary Crafting - Rune 08 (DNT)"] = {
336427,
},
["Legendary Crafting - Rune 09 (DNT)"] = {
336428,
},
["Legendary Crafting - Rune 10 (DNT)"] = {
336429,
},
["Legendary Crafting - Rune 11 (DNT)"] = {
336430,
},
["Legendary Crafting - Rune 12 (DNT)"] = {
336431,
},
["Legendary Crafting - Armor - Boots (DNT)"] = {
336432,
},
["Legendary Crafting - Armor - Bracers (DNT)"] = {
336433,
},
["Legendary Crafting - Armor - Chest (DNT)"] = {
336434,
},
["Legendary Crafting - Armor - Gloves (DNT)"] = {
336435,
},
["Legendary Crafting - Armor - Head (DNT)"] = {
336436,
},
["Legendary Crafting - Armor - Neck (DNT)"] = {
336437,
},
["Legendary Crafting - Armor - Ring (DNT)"] = {
336438,
},
["Legendary Crafting - Armor - Cloak (DNT)"] = {
336439,
},
["Legendary Crafting - Armor - Shoulder (DNT)"] = {
336440,
},
["Legendary Crafting - Armor - Waist (DNT)"] = {
336441,
},
["Die Flamme der Herausforderung entzünden"] = {
336442,
},
["Legendary Crafting - Armor - Pants (DNT)"] = {
336443,
},
["Bollwerk von Maldraxxus"] = {
336449,
336450,
336451,
357426,
357427,
357428,
},
["Innerer Furor"] = {
336452,
},
["Credit - Asked for Transport to Mushroom Ring [DNT]"] = {
336455,
},
["[DNT] Replace Hammer"] = {
336459,
},
["Met Marasmius (DNT)"] = {
336462,
},
["Credit - Met Marasmius [DNT]"] = {
336464,
},
["'Gefrorener Griff', Gespräch"] = {
336468,
},
["[DNT] Slime Trigger"] = {
336474,
},
["Credit Eligible"] = {
336476,
},
["Hofatmosphäre"] = {
336483,
336484,
},
["Untotenknochenasche"] = {
336485,
},
["On the Island (DNT)"] = {
336487,
},
["Geweihte Kerze"] = {
336489,
},
["Zufriedenheit der Gäste und Tribut"] = {
336490,
},
["Gesamtpunktzahl"] = {
336491,
},
["Getrocknete Feuerblume"] = {
336492,
},
["Makelloses Laubblatt"] = {
336493,
},
["Credit - Got Compost [DNT]"] = {
336495,
},
["Verbundene Schicksale"] = {
336496,
},
["[DNT] Periodic Dummy Ping"] = {
336500,
},
["Quest Complete: Court Gossip [DNT]"] = {
336503,
},
["[DNT] Dummy Ping"] = {
336504,
340859,
350759,
350781,
460235,
465263,
467038,
1219693,
1221651,
1221656,
1221667,
1224347,
1224402,
1224518,
1250001,
},
["Tutorial Scenario Start [DNT]"] = {
336510,
},
["Flasche erschaffen"] = {
336511,
},
["Quest Complete: Blob of Slime [DNT]"] = {
336513,
},
["Kleine Verhexung"] = {
336519,
},
["Gnadenloses Schlitzen"] = {
336515,
},
["Maldraxxische Runenaxt"] = {
336516,
},
["50% erhöhter kritischer Schaden/erhöhte kritische Heilung, Test"] = {
336518,
},
["10% shadow bolt crit damage % modifier"] = {
336521,
},
["Eisiger Antrieb"] = {
336522,
378433,
},
["Quest Complete: Cluster of Seeds [DNT]"] = {
336523,
},
["Kleine Verhexung abbrechen"] = {
336525,
},
["Kalkulierte Schläge"] = {
336526,
},
["Chronomagische Translokation"] = {
336545,
},
["Maldraxxischer Runenstab"] = {
336546,
346551,
},
["Geweihtes Silberglas"] = {
336549,
},
["Maldraxxische Runenklinge"] = {
336550,
},
["Animaleitung"] = {
336551,
336555,
},
["Läuterndes Starren"] = {
336559,
336561,
},
["Verschlingender Strahl"] = {
336599,
337495,
358118,
},
["Sengende Anima"] = {
336563,
},
["Hammer der Läuterung"] = {
336566,
},
["Eisbiss"] = {
336569,
},
["Rechtschaffener Zorn"] = {
336578,
1225949,
1253060,
},
["Bug - Track target in channel issue"] = {
336594,
},
["Koordinierte Offensive"] = {
336598,
336602,
},
["Leitung entsperren"] = {
336604,
},
["Schreckensarmbrust"] = {
336611,
},
["Abgenutzter Lederriemen"] = {
336612,
},
["Schutz des Winters"] = {
336613,
382424,
},
["Verdunkelter Funke"] = {
336615,
336619,
},
["Xuens Band"] = {
336616,
345690,
392986,
393058,
},
["Timer für den Gluthof"] = {
336617,
336620,
336622,
336623,
},
["Bollwerk der Loyalität"] = {
336618,
336621,
},
["9.0 Maldraxxische Zwirnspule tragen"] = {
336624,
},
["Foliant der Bezwungenen"] = {
336625,
},
["Klingenzwirnspule beschwören"] = {
336627,
},
["Ewige Stangenwaffe"] = {
336628,
336629,
},
["Erdender Atem"] = {
336632,
336637,
336638,
342330,
},
["Verschlingender Riss"] = {
336641,
336833,
336835,
337493,
337497,
358093,
440311,
440314,
440315,
440316,
440317,
454783,
},
["Kalibrierter Sextant"] = {
336643,
},
["Skelett beschwören: Bollwerkkollision"] = {
336645,
},
["Rissnova"] = {
336646,
336653,
336654,
},
["Angst vor der Niederlage"] = {
336652,
},
["Prüfung: Manischer Mortimer"] = {
336655,
},
["Wiedergeborener Phönix geht"] = {
336658,
},
["Befehl: Toben"] = {
336659,
},
["Ein neuer Freund"] = {
336665,
},
["[DNT] Torch Activated"] = {
336670,
336682,
336683,
336684,
336685,
},
["Interact - Grouper [DNT]"] = {
336672,
},
["[DNT] Summon Trap"] = {
336673,
362598,
},
["Prüfung: Athanos"] = {
336675,
},
["Stefans förmlicher Tee"] = {
336681,
},
["Needs Tea [DNT]"] = {
336690,
},
["Struggling Fish [DNT]"] = {
336691,
},
["'Seelengestalt' erlernen"] = {
336692,
},
["Herausforderungsbanner"] = {
336694,
},
["Befördert"] = {
336695,
340344,
},
["ReverseCast: Challenge (JDA)"] = {
336696,
336698,
340347,
},
["Legeres Duell"] = {
336697,
},
["Maintain: Moonberry [DNT]"] = {
336699,
},
["Summon: Moonberry [DNT]"] = {
336700,
353106,
},
["Cancel Maintain Moonberry [DNT]"] = {
336701,
},
["No Guard Gossip [DNT]"] = {
336706,
},
["Buch der Rituale"] = {
336717,
336718,
336719,
},
["Credit - Got Large Candle Stub [DNT]"] = {
336723,
},
["Credit - Got Small Candle Stub [DNT]"] = {
336724,
},
["Credit - Got Candle Drip [DNT]"] = {
336725,
},
["Geistige Bande"] = {
336726,
338060,
},
["Energieerfüllter Pfeil"] = {
336728,
},
["Elementares Gleichgewicht"] = {
336731,
336732,
336733,
347348,
347349,
378271,
378272,
378273,
378274,
378275,
378277,
},
["Flammender Untergang des Himmelsbrechers"] = {
378310,
},
["Tief verwurzelte Elemente"] = {
378270,
},
["Nesingwarys Fallenapparat"] = {
336744,
378759,
378761,
},
["Lautlose elysische Glocke"] = {
336750,
},
["Wilder Speer"] = {
336753,
336754,
},
["Manifestation binden"] = {
336756,
},
["Borstige Wiederherstellung"] = {
336757,
},
["Dornenholzstab"] = {
336760,
},
["Jadeband"] = {
336773,
388031,
},
["Summon Devourer [DNT]"] = {
336776,
},
["Erdende Woge"] = {
336777,
},
["[DNT] Glutharn's Chest Locked"] = {
336781,
},
["Cancel Slaughter Ping"] = {
336785,
},
["Placement Visual"] = {
336786,
},
["Mordretha Spawn RP Aura"] = {
336793,
},
["Lähmender Fluss"] = {
336796,
336797,
336799,
},
["Taxi nach ganz oben"] = {
336800,
342640,
},
["Scenario Completed [DNT]"] = {
336802,
},
["Hohler Biss"] = {
336803,
355214,
},
["Flüchtiger Ausstoß"] = {
1236932,
},
["Raue Klauen"] = {
336810,
},
["Prächtiger Nebel"] = {
336812,
388020,
},
["Beschädigte Ausrüstung"] = {
336814,
},
["Catalyst Beam Visual"] = {
336815,
},
["Alphabefehl"] = {
378743,
},
["Seelen befreien"] = {
336820,
},
["Höllische Kaskade"] = {
336821,
},
["Kobrastich des Flammenschürers"] = {
336826,
},
["Entkräftendes Schmettern"] = {
336834,
1236957,
},
["[DNT] Generic - Flying Kyrian Channel Omni Special"] = {
336836,
},
["Ysera Bombing Run (DNT)"] = {
336840,
},
["Teufelsrisse"] = {
336842,
336843,
344858,
344860,
344861,
344863,
},
["Durchbohrende Fänge des Rylakjägers"] = {
336845,
},
["Herbeigezaubertes Abbild"] = {
336846,
},
["Glaive Collection (DNT)"] = {
336847,
},
["9.0 Archäologiemacht"] = {
336848,
},
["Zielsicherheit der Adlerkralle"] = {
336851,
389449,
389450,
},
["Stärkende Zutaten"] = {
336853,
336874,
},
["Verschlingender Kollaps"] = {
345636,
},
["Ping Tender"] = {
336855,
},
["Teuflische Waffen"] = {
1263935,
1263938,
},
["Besessener Spion"] = {
336860,
},
["Schlagendes Herz einer Monstrosität"] = {
336864,
336871,
},
["Täuschung des Schlangenpirschers"] = {
378888,
},
["Arkanes Genie"] = {
336873,
},
["Send Event: Mortal Soul Image [DNT]"] = {
336876,
},
["Send Event: Winter Queen Image [DNT]"] = {
336877,
},
["Geheimnisse der unablässigen Wacht"] = {
336892,
},
["Empower Area (soulshape) [DNT]"] = {
336883,
},
["Verweilende Taubheit"] = {
336884,
336887,
},
["Netherpräzision"] = {
336886,
383782,
},
["Schwindelerregende Akrobatik"] = {
336890,
336891,
},
["Zwillinge der Sonnenpriesterin"] = {
373466,
},
["Mal des Scharfschützen"] = {
336898,
},
["Chelra der Klingenwall"] = {
336905,
336906,
},
["Knochenfragmente des Schlächters"] = {
336908,
347827,
},
["Der Festherold"] = {
336909,
},
["Adventures Debug - Revendreth"] = {
336944,
336989,
},
["Adventures Debug - Bastion"] = {
336954,
338323,
},
["Aktiver Vulkan"] = {
336956,
337188,
337198,
337199,
338289,
},
["Inaktive Vulkane"] = {
336957,
},
["Inaktiver Vulkan"] = {
336958,
},
["Adventures Debug - Ardenweald"] = {
336959,
338350,
},
["Blendende Falle"] = {
336971,
336975,
},
["Andersweltliches Kreischen"] = {
346652,
},
["Soul Warden Spell Visual"] = {
336985,
337016,
337017,
337018,
},
["Disziplin des Hains"] = {
336992,
},
["Update Timers [DNT]"] = {
336993,
},
["Gabe des Lichs"] = {
336999,
},
["[DNT] Absorption Complete FX"] = {
337004,
},
["Energiegriff"] = {
337006,
337679,
337711,
341713,
},
["Schlummer der Träumerin"] = {
337014,
},
["Animasamen"] = {
344447,
},
["Twigin Vehicle Enter"] = {
337019,
337740,
337895,
},
["Dunkler Regen"] = {
337026,
337027,
337028,
},
["[DNT] Cosmetic - Purity Beam 01"] = {
337022,
},
["[DNT] Cosmetic - Purity Beam 02"] = {
337023,
},
["[DNT] Bron Vehicle"] = {
337025,
343529,
},
["[DNT] Cosmetic - Purity Beam 03"] = {
337033,
},
["(DNT) Mikanikos FX Aura"] = {
337034,
344027,
},
["[DNT] Cosmetic - Lysonia Beam 01"] = {
337035,
},
["Animavortex"] = {
344443,
},
["[DNT] Generic - Kyrian Beam Channel on Stalkers"] = {
337040,
},
["Wissen des Ritualisten"] = {
337041,
},
["Relikt der dämonischen Synergie"] = {
337060,
},
["Zorn der Aufgestiegenen"] = {
337058,
},
["Venthyrklassenfähigkeit"] = {
337059,
},
["Bereichszugangssperre"] = {
337062,
},
["Mikanikos' Gunst"] = {
337076,
},
["Mikanikos' Hochachtung"] = {
337077,
},
["Flinker Transfer"] = {
337078,
},
["Mikanikos' Gabe"] = {
337080,
},
["Credit - Convinced Nadjia[DNT]"] = {
337081,
},
["Cosmetic FX"] = {
337083,
337094,
},
["Akrobatisches Abrollen"] = {
337084,
},
["Entzogene Bösartigkeit"] = {
337087,
},
["Mondbeeres Gunst"] = {
337091,
},
["Mondbeeres Hochachtung"] = {
337092,
},
["Farbe"] = {
337093,
},
["Mondbeeres Gabe"] = {
337095,
},
["Belebung der aufgehenden Sonne"] = {
337099,
},
["Animasturm"] = {
366233,
},
["Brühendes Gebräu"] = {
337119,
383698,
},
["Bösartiger Zorn"] = {
337125,
387013,
387014,
},
["Kryostase"] = {
337123,
382292,
},
["Notiz erschaffen"] = {
337127,
},
["Neuer Rekrut"] = {
342978,
},
["Prüfung: Echthra"] = {
337133,
},
["Himmlischer Enthusiasmus"] = {
337134,
},
["Implosives Potenzial"] = {
337139,
},
["Umgeleitete Energie"] = {
337136,
},
["Schreckensruf des grimmigen Inquisitors"] = {
337142,
342997,
},
["Eurydeas Amulett"] = {
337150,
},
["Gunst der Gräfin"] = {
337145,
},
["Hochachtung der Gräfin"] = {
337147,
},
["Gabe der Gräfin"] = {
337148,
},
["Nervenzerreißender Fokus"] = {
337154,
337155,
384042,
384043,
},
["Volcano Cosmetic"] = {
337158,
},
["Brennender Kern der Spinnenbedrohung"] = {
337161,
},
["Tiefen des Wahnsinns"] = {
337162,
383922,
},
["Flicktisch beschwören"] = {
337165,
},
["Wahnsinn der Azj'Aqir"] = {
337170,
387400,
387409,
387413,
387414,
},
["Quest Complete: Ember Court Scenario [DNT"] = {
337171,
},
["Behälter des dunklen Willens"] = {
337173,
},
["Credit - Recruiting Poster Placed [DNT]"] = {
337174,
},
["Ich bin ein Vogel"] = {
337179,
1231331,
},
["'Ich bin ein Vogel' abbrechen"] = {
337181,
},
["Arena Boss - Plague Doctor Spawn Cosmetic"] = {
337185,
},
["Arena Boss - Necromancer Spawn Cosmetic"] = {
337186,
},
["Kyrianerklassenfähigkeit"] = {
337187,
},
["Nekrolordklassenfähigkeit"] = {
337190,
},
["Nachtfaeklassenfähigkeit"] = {
337191,
339043,
},
["Mal der Magi"] = {
337192,
},
["Cosmetic - Rune Lock (DNT)"] = {
337195,
},
["Arkaner Auftrieb"] = {
337202,
},
["Speer der Verbannung"] = {
337207,
},
["[DNT] Equip Deep Echo Trident"] = {
337208,
},
["Geschmolzener Ansturm"] = {
337211,
337277,
},
["Screen FX"] = {
337213,
},
["Ping First Cave Clones"] = {
337216,
},
["Cosmetic Wall Busting"] = {
337219,
337233,
337236,
},
["Parasitäre Besänftigung"] = {
337220,
337235,
},
["Halbvergrabene Seele beschwören"] = {
337222,
},
["Warlord Boss - PvP Mechanic - Winner Emote"] = {
337223,
},
["Flammenzuwachs"] = {
337224,
},
["Yu'lons Flüstern"] = {
337267,
337268,
388038,
388040,
388044,
},
["Adventures Debug - All"] = {
337229,
},
["Warlord Boss - PvP Mechanic - Loser Emote"] = {
337230,
},
["Adventures Debug - Maldraxxus"] = {
337232,
341313,
},
["Cancel Phase Shift & Cancel Bird"] = {
337234,
},
["Verbindung"] = {
337237,
337385,
337391,
337396,
1237007,
1302550,
},
["Soulshaped Audience [dnt]"] = {
337239,
},
["Kunstwerk des Erzmagiers"] = {
337240,
},
["Nährendes Chi"] = {
337241,
387765,
},
["REUSE ME [DNT]"] = {
337243,
},
["Eisblocker"] = {
337248,
342056,
},
["Parasitäre Lähmung"] = {
337249,
337251,
},
["Ausweichender Schritt"] = {
337250,
},
["Parasitäre Kontrolle"] = {
337253,
337255,
},
["Statue der Steinlegion (Männlich)"] = {
337256,
},
["Sturm des Lichtbringers"] = {
383396,
383427,
423591,
},
["Marsch mit dem Ochsen"] = {
337264,
387219,
},
["Brawling Flame <NYI>"] = {
337271,
},
["Mordretha Floor Test"] = {
337274,
},
["[DNT] Aura of Darkness"] = {
337281,
337284,
},
["Überprüfer hinzufügen"] = {
337283,
},
["Schlag voller Klarheit"] = {
337286,
},
["Sturmbräus letztes Fass"] = {
383707,
},
["Summon Covenant Ability Bunny"] = {
337289,
},
["Mächtiger Ausschank"] = {
337994,
},
["Kondensator des letzten Kaisers"] = {
392989,
1248213,
},
["Tolle Rolle"] = {
388810,
},
["Knochenmarkhopfen"] = {
337295,
392987,
},
["Tödliche Berührung"] = {
394123,
450832,
},
["Freude des Beschwörers"] = {
388661,
},
["Verzauberte Reflexionen"] = {
337301,
},
["Grausame Verachtung"] = {
337302,
383885,
},
["Weg der Fae"] = {
337303,
},
["Kill Credit: Soulbind with Niya"] = {
337306,
},
["Nekrotische Verseuchung"] = {
337308,
337309,
337321,
},
["Credit - Sootible Hat [DNT]"] = {
337314,
},
["Summon Covenant Ability Aura"] = {
337320,
},
["Runecarver Break Free (DNT)"] = {
337325,
},
["Kreiseffekt"] = {
337330,
338839,
},
["Kreiseffekt abbrechen"] = {
337331,
},
["Rauschende Tigerklaue"] = {
337332,
393049,
},
["Entropische Wut"] = {
337333,
},
["Kiefers Himmelsgriff"] = {
337340,
344021,
358759,
},
["Himmelsgrifferschöpfung"] = {
337341,
},
["Dreifachhauen"] = {
337349,
},
["Sechseckgitter"] = {
337355,
},
["Prüfung: Kalisthene"] = {
337360,
},
["Todessplitter"] = {
337364,
337369,
337480,
339350,
339352,
339354,
339355,
},
["Fügsamkeit"] = {
337363,
348242,
},
["Inaktiver Zenturionenkern"] = {
337367,
},
["[DNT] Death Missile"] = {
337370,
342157,
},
["Geschmolzenes Phaedrum"] = {
337374,
},
["[DNT] Charged Core"] = {
337375,
},
["Einheit aufladen"] = {
337376,
},
["Kräftige Fee"] = {
337378,
},
["Verkümmerte Fee"] = {
337379,
},
["[DNT] Unlock Ansid's Cage"] = {
337384,
},
["Fleischformung erlernen"] = {
337388,
},
["Thronräuberin Simona am Finsterwallturm treffen"] = {
337390,
},
["Credit: Examine Elder (Backup)"] = {
337393,
},
["Seelenrisse"] = {
344856,
},
["Credit: \"Granny\" Slain (Backup)"] = {
337398,
},
["Credit: \"Nelwyn\" Confronted (Backup)"] = {
337400,
},
["Credit: Mire Tricksters Slain (Backup)"] = {
337401,
},
["Leben"] = {
337402,
},
["Credit: Found Tirna Vaal (Backup)"] = {
337404,
},
["Drustblütenummantelung"] = {
337405,
},
["Credit: Continued Down Road 1 (Backup)"] = {
337409,
},
["Credit: Speak With Upset Sylvar (Backup)"] = {
337410,
},
["Steinerne Verbindung"] = {
337412,
337465,
337467,
},
["Herabstürzendes Eis"] = {
337415,
},
["Schattensplitterzorn"] = {
337419,
},
["Mentor rekrutiert"] = {
337421,
},
["[DNT] Give Currency"] = {
337423,
},
["AICast: Queue [DNT]"] = {
337424,
},
["Gitter bewerten"] = {
337425,
337572,
337573,
337574,
340865,
},
["Unbearbeitete Pfeilspitzen"] = {
337426,
},
["Bündel Pirscherpfeilspitzen"] = {
337427,
},
["[DNT] Bron Vehicle Cancel"] = {
337428,
},
["Rettet Gefangene"] = {
337442,
},
["Boss gefangen"] = {
337443,
},
["AICast: Queue (Tutorial) [DNT]"] = {
337447,
},
["Credit (DNT)"] = {
337449,
344959,
345941,
457956,
467577,
468056,
},
["Trapped FX"] = {
337453,
},
["Blume verschlingen"] = {
337457,
},
["Beschwören: Schlammbeckensammler"] = {
337461,
},
["Einblendungseffekt"] = {
337464,
},
["Zersplitternde Lanze Convo 01"] = {
337468,
},
["Zersplitternde Lanze Convo 02"] = {
337469,
},
["Träne des Morgens"] = {
387991,
},
["Splitterschüsse"] = {
337478,
337479,
339349,
},
["Xuens Schlachtrüstung"] = {
392993,
},
["Jadezündung"] = {
392979,
},
["Prüfung: Azaruux"] = {
337488,
},
["Zerstörendes Schmettern"] = {
337491,
},
["Halt erbitten"] = {
337499,
},
["Stock in Speichen"] = {
337500,
},
["Don't Show Spear [DNT]"] = {
337503,
},
["Kollektive Qual"] = {
390152,
},
["Taste Test"] = {
337505,
},
["Toast: Crasher 1 (Bar Fill) [DNT]"] = {
337507,
},
["Blutiger Stich"] = {
398677,
},
["Glutlichtlaterne"] = {
337512,
},
["Complete: Event (Normal) [DNT]"] = {
337514,
},
["Complete: Event (Elite) [DNT]"] = {
337515,
},
["Ewigflammenlaterne"] = {
337517,
},
["Plötzliche Einsicht"] = {
337518,
},
["Toast: Crasher 1 (Boss) [DNT]"] = {
337519,
},
["Toast: Crasher 2 (Boss) [DNT]"] = {
337521,
},
["Toast: Crasher 2 (Bar Fill) [DNT]"] = {
337522,
},
["Toast: Crasher 3 (Boss) [DNT]"] = {
337523,
},
["Toast: Crasher 3 (Bar Fill) [DNT]"] = {
337524,
},
["Toast: Crasher 4 (Boss) [DNT]"] = {
337525,
},
["Toast: Crasher 4 (Bar Fill) [DNT]"] = {
337526,
},
["Toast: Crasher 5 (Boss) [DNT]"] = {
337527,
},
["Toast: Crasher 5 (Bar Fill) [DNT]"] = {
337528,
},
["Halbriesenermächtigung"] = {
345871,
},
["Holding Mug [DNT]"] = {
337533,
345982,
},
["Dunkelblicksegen"] = {
350726,
389708,
391345,
},
["Adretter Zylinder"] = {
337535,
},
["Swimsuit [DNT]"] = {
337536,
},
["Muck Jump Visuals [DNT]"] = {
337537,
},
["Delay Toggle (5 Min) [DNT]"] = {
337538,
},
["Gesetzlosenflagge"] = {
337540,
},
["Teufelsflammenverstärkung"] = {
337546,
389705,
393009,
},
["Vertrauenswürdige Puppe"] = {
337554,
},
["Rosa Puppe"] = {
337555,
},
["Geschmolzener Zorn"] = {
337557,
},
["Chaotische Klingen"] = {
337567,
408122,
},
["Chienergie"] = {
337571,
393057,
},
["Neue Fee"] = {
337575,
342612,
342613,
345434,
345685,
},
["Feenpflege"] = {
337582,
},
["Staubige Aura"] = {
337583,
},
["Hold Chalice(Fancy) - Venthyr [DNT]"] = {
337584,
346009,
},
["Der Steinschutz"] = {
337585,
337590,
347962,
347963,
357524,
357525,
},
["Teleport to Target (Object) [DNT]"] = {
337593,
},
["Alptraumhaftes Heulen"] = {
337635,
},
["[DNT] Channel Necromancy Omni"] = {
337602,
342326,
},
["Ansids Sprengstoff"] = {
337605,
},
["Ladung scharf gemacht"] = {
337606,
},
["Animaliebhaber"] = {
337607,
},
["Protected From Light [DNT]"] = {
337609,
},
["Detonationsladung"] = {
337610,
},
["Unsteter Heuler"] = {
337613,
348027,
356914,
},
["Phylakterium der Schmerzen"] = {
337618,
},
["Polierter kyrianischer Schild"] = {
337619,
},
["Instabile Form"] = {
337620,
347980,
378965,
1277301,
},
["Befleckter kyrianischer Schild"] = {
337621,
},
["[DNT] Vehicle Cancel and Reapply"] = {
337623,
},
["Neugeschmiedeter kyrianischer Schild"] = {
337626,
},
["Macht: Schmerz"] = {
337627,
337692,
},
["Phylakterium des Leidens"] = {
337628,
},
["Macht: Leid"] = {
337630,
337693,
},
["Phylakterium des Todes"] = {
337632,
},
["Macht: Tod"] = {
337634,
337695,
},
["Phylakterium der Zerstörung"] = {
337636,
},
["Macht: Zerstörung"] = {
337637,
337696,
},
["Schwung des Frontkämpfers"] = {
345046,
383314,
416869,
},
["Finnans Glück"] = {
337639,
},
["Weaken [DNT]"] = {
337642,
},
["Brüchiger Knochenstaub"] = {
337645,
337646,
},
["Energieerzeugung"] = {
337652,
},
["Abhärtung der Tirnenn"] = {
337654,
},
["Der fünfte Schädel"] = {
337657,
337658,
352065,
352067,
357839,
357840,
357841,
},
["Drust Vacuum (DNT)"] = {
337660,
},
["Durchscheinendes Abbild"] = {
337661,
337662,
373446,
373447,
},
["Gefahren ausgesetzt"] = {
337666,
},
["Summon: Gargoyle [DNT]"] = {
337669,
},
["Unentrinnbare Hinrichtung"] = {
337677,
},
["Anmutige Bewegung"] = {
337678,
390620,
},
["Das Richturteil des Magistrats"] = {
337682,
},
["Fragmentierte Rückkopplung"] = {
337686,
},
["Teleport: Obere Ebene"] = {
337688,
},
["Teleport: Untere Ebene"] = {
337689,
},
["Linked Wormhole Cosmetics"] = {
337702,
},
["Eisige Abhärtung"] = {
337704,
},
["Yeros Dialog"] = {
337706,
},
["[DNT] Despawn Dredgers"] = {
337708,
337713,
},
["Großzügige Seele"] = {
337715,
373452,
},
["Herzsuchender Fangzahn"] = {
337719,
337720,
348048,
348049,
},
["Cosmetic - UseStanding Breakable (Revendreth Anima, 3 sec Duration)"] = {
337722,
},
["Energieleitung"] = {
337724,
},
["Cosmetic - Settle Cast"] = {
337725,
},
["Geladener Ausstoß"] = {
337726,
},
["Kerims Amulett der Verletzung"] = {
337728,
},
["Ionisierte Kugel"] = {
337730,
},
["Cosmetic Aura Opened"] = {
337731,
},
["Cosmetic Deposit Anima"] = {
337732,
},
["Fächer der Verwüstung"] = {
337735,
337758,
337769,
337975,
346723,
346724,
346725,
},
["[DNT] Taming Complete"] = {
337736,
},
["[DNT] Place Runic Keystone"] = {
337737,
},
["Steinbrechercombo"] = {
337739,
339645,
},
["Ekelhafter Schwall"] = {
337743,
},
["Feuriger Schwefel"] = {
337745,
337753,
337755,
337760,
337761,
},
["Inspiration des Lichts"] = {
337748,
373450,
},
["Rissiger Phantasmaköder"] = {
337750,
},
["[DNT] Flayedwing Taxi"] = {
337751,
},
["Fledderflügel zähmen"] = {
337752,
},
["[DNT] Begin Taming"] = {
337759,
},
["Macht den Anderen"] = {
337762,
},
["Verstärkter Panzer"] = {
337764,
423200,
423228,
426181,
426215,
426251,
429976,
439600,
445409,
452837,
452840,
},
["Verstärktes Ködergehäuse"] = {
337765,
},
["Amulett der Schnelligkeit"] = {
337794,
338384,
},
["Anima Diverter Visual State"] = {
337771,
337772,
337773,
337774,
},
["Infloreszenz des Sonnenbrunnens"] = {
392907,
398901,
},
["Kyrianer werden"] = {
337779,
360992,
},
["Nekrolord werden"] = {
337781,
361033,
},
["Venthyr werden"] = {
337782,
361039,
},
["Nachtfae werden"] = {
337784,
361041,
},
["Schmerztransformation"] = {
337786,
372991,
},
["[DNT] Energy Level Tracking"] = {
337788,
},
["Verherrlichung"] = {
337790,
},
["Kahlrasiert"] = {
337791,
},
["Voller Haarschopf"] = {
337792,
},
["Nach hinten geschmiert"] = {
337795,
},
["Stachelig"] = {
337796,
},
["Kappe drauf"] = {
337797,
},
["Nackte Brust"] = {
337798,
},
["Moraapirschereffekte"] = {
337799,
},
["Kurzärmliges Hemd"] = {
337800,
},
["Langärmliges Hemd"] = {
337801,
},
["Schwarzer Farbstoff"] = {
337802,
},
["Blauer Farbstoff"] = {
337803,
},
["Grüner Farbstoff"] = {
337804,
},
["Roter Farbstoff"] = {
337805,
},
["Blauer Pigmentfarbstoff"] = {
337806,
},
["Grüner Pigmentfarbstoff"] = {
337807,
},
["Violetter Pigmentfarbstoff"] = {
337808,
},
["Seele quälen"] = {
337809,
338063,
345024,
345025,
346990,
},
["Roter Pigmentfarbstoff"] = {
337810,
},
["Fortwährender Geist"] = {
337811,
},
["Schattenbrecher, der Sonnenaufgang"] = {
337815,
},
["Nordquadrant"] = {
337813,
},
["Ostquadrant"] = {
337814,
},
["Südquadrant"] = {
337817,
},
["Westquadrant"] = {
337818,
},
["Schemen beschwören"] = {
337821,
},
["Beschleunigte Kälte"] = {
337822,
},
["Crowd (DNT)"] = {
337823,
344879,
350802,
359966,
},
["[DNT] Taming Step Credit"] = {
337826,
},
["Verängstigt und panisch"] = {
337827,
},
["[DNT] Announce Soothe"] = {
337828,
},
["[DNT] Announce Hold"] = {
337829,
},
["[DNT] Announce Praise"] = {
337830,
},
["Das geht vielleicht in Ordnung"] = {
337833,
},
["[DNT] Successful Remove Aura Visual"] = {
337834,
},
["Gut festhalten"] = {
337837,
},
["Bollwerk des Rechtschaffenen Zorns"] = {
337848,
},
["Zentraler Quadrant"] = {
337860,
},
["Quadranten einrichten"] = {
337861,
},
["Strategie: Flankieren"] = {
337862,
337864,
337866,
338156,
},
["Soulkeeper Exit (DNT)"] = {
337863,
},
["[DNT] Despawn Dredger"] = {
337867,
},
["Steuerungsgerät"] = {
337868,
337882,
338014,
343350,
},
["Vanish (DNT)"] = {
337869,
337871,
},
["Darion beschwören"] = {
337870,
},
["Gräberweltquest abgeschlossen"] = {
337873,
},
["Leerenvernichter"] = {
337875,
},
["\"Geheimwaffe\" anwenden"] = {
337877,
},
["Kampffließzustand"] = {
337883,
},
["Ausdörrende Seuche"] = {
337884,
},
["Steuerungsmaßnahmen aktivieren"] = {
337885,
},
["[DNT] Bron Spawn Spell"] = {
337886,
},
["[DNT] Send Event: Fight Lost"] = {
337888,
},
["[DNT] Teleport Safety"] = {
337890,
344643,
344648,
},
["Schnelle Buße"] = {
337891,
},
["Fleisch"] = {
337892,
340376,
},
["Hack und Fleisch"] = {
337893,
337894,
},
["Stygiabelebung"] = {
337896,
},
["Stygiaerfüllt"] = {
337897,
},
["Flüchtige Existenz"] = {
337899,
337904,
},
["Leerennarbe"] = {
1304949,
},
["Leerennarben"] = {
337901,
337902,
337903,
},
["Mittlerportal"] = {
337905,
},
["Strategie: Enge Formation"] = {
337907,
337910,
337911,
338153,
},
["Verstärkte Zombifizierung"] = {
337912,
},
["[DNT] Generic - Flying Kyrian Channel - ReadySpell Anim"] = {
337913,
},
["Fokussierte Besserung"] = {
337914,
337939,
372355,
},
["Versuchsobjekt beschwören"] = {
337915,
},
["Ping Dreamweaver [DNT]"] = {
337917,
},
["Instabile Düsternis"] = {
337919,
337920,
337922,
},
["Mordsurlaub"] = {
338056,
},
["ACHTUNG: Kontrolle instabil"] = {
337931,
},
["Complete [DNT]"] = {
337932,
},
["Vernichtender Stoß"] = {
337934,
337936,
},
["Schwerfällige Gestalt"] = {
337938,
337940,
337942,
348043,
348044,
348045,
},
["Flug zum Tremaculum"] = {
337944,
344167,
},
["Resonierende Worte"] = {
337947,
},
["Credit - Activated Right Pylon [DNT]"] = {
337949,
},
["Credit - Activated Left Pylon [DNT]"] = {
337951,
},
["Hunger nach Fleisch"] = {
337952,
},
["Mentale Erholung"] = {
337954,
},
["Credit - Activated Center Pylon [DNT]"] = {
337955,
},
["Flug zum Bestienlabyrinth"] = {
337962,
},
["Astralschutz"] = {
337964,
},
["[DNT] Set World State: Soulbind Selection"] = {
337965,
},
["Mutiger Aufstieg"] = {
337966,
},
["Hyperlichtstrahl"] = {
337967,
},
["Gehärtete Knochen"] = {
337972,
},
["Erfrischende Wasser"] = {
337974,
378211,
393905,
},
["Credit - Got Emeni's Remains [DNT]"] = {
337976,
},
["Steingeborenen beschwören"] = {
337977,
},
["[DNT] Generic - Kyrian Beam Channel (No Aura Cancels)"] = {
337978,
},
["Schwärende Transfusion"] = {
337979,
},
["Todesumarmung"] = {
337980,
},
["Credit - Placing Emeni's Remains [DNT]"] = {
337983,
},
["Immerfrost"] = {
337988,
376938,
},
["Flugnetzwerk"] = {
337990,
},
["First Real Scenario Done [DNT]"] = {
337991,
},
["Cancel Flower Conversation [DNT]"] = {
337999,
},
["Xennirs Verstohlenheit"] = {
338006,
},
["Geschmolzene Woge"] = {
338010,
},
["Absorbierender Strahl"] = {
338016,
},
["Funkelnde Verschiebung"] = {
338017,
338112,
338114,
},
["Bron beschwören"] = {
338021,
338132,
},
["Reizender Mottenstaub"] = {
338024,
},
["Rauchpfeil"] = {
338031,
338032,
},
["[DNT] Kalisthene Cleanup"] = {
338034,
},
["Konstruktkörper: \"Eisenphillip\""] = {
338037,
},
["Nebelhafter Schleier"] = {
338038,
},
["Konstruktkörper: \"Guillotine\""] = {
338039,
},
["Konstruktkörper: \"Sabrina\""] = {
338040,
},
["Kraft der Totems"] = {
338042,
381867,
},
["Konstruktkörper: \"Naxx\""] = {
338043,
},
["Weltzerbrechen"] = {
338044,
},
["Animasamenlicht"] = {
338045,
},
["Bindungen des Wohlbefindens"] = {
338046,
342173,
},
["Animasamen tragen"] = {
338047,
},
["Spirituelle Resonanz"] = {
338048,
},
["Befehl der Aufseherin"] = {
338051,
338053,
},
["Verkrüppelnde Verhexung"] = {
338054,
},
["Sack mit Leckerlis für Twigin"] = {
338059,
},
["[DNT] Cleanup Debuffs"] = {
338061,
},
["[DNT] Frozen Ground Initial Pool"] = {
338064,
},
["General Draven rufen"] = {
338067,
338068,
338083,
338084,
338086,
347696,
},
["Smoke Arrow (DNT)"] = {
338071,
},
["Gruuls zertrümmerter Zehennagel"] = {
338072,
},
["General Draven rufen, Gespräch"] = {
338087,
},
["Flüchtiger Wind"] = {
338089,
338093,
},
["Gehärtete schwere Klinge"] = {
338090,
},
["Weiche schwere Klinge"] = {
338091,
},
["Stolzerfüllte Handschellen"] = {
338094,
},
["Gehärtete Handfesselketten"] = {
338095,
},
["Weiche Handfesselketten"] = {
338096,
},
["Bindungsmanschetten"] = {
338097,
},
["[DNT] Remove Darkness"] = {
338098,
347377,
},
["Ardenapfelkuchen"] = {
338100,
},
["Haferkuchenkruste"] = {
338101,
},
["Ardenapfelscheiben"] = {
338102,
},
["Immun gegen 'Ablenken'"] = {
338104,
},
["Provosteneintopf"] = {
338105,
},
["Graserknochenbrühe"] = {
338106,
},
["Gewürfeltes Gemüse"] = {
338107,
},
["Spinnendörrfleisch"] = {
338110,
},
["Dickes Spinnenfleisch"] = {
338113,
},
["Glutsoße"] = {
338115,
},
["Fleisch am Spieß"] = {
338116,
},
["Scharf angebratene Koteletts"] = {
338117,
},
["Zielsicherer Speer"] = {
338121,
},
["Unzerbrechlicher Kristall"] = {
338123,
},
["Ewigflammenfackel"] = {
338125,
},
["Feign Death (REUSE ME)"] = {
338133,
},
["Niedrige Energie"] = {
338134,
},
["Ritual der Seelenverfolgung"] = {
338135,
338136,
338143,
},
["Versengte Leidenschaften"] = {
338140,
347687,
347688,
386954,
386956,
386963,
386965,
},
["Summon Dogs [DNT]"] = {
338144,
342268,
342269,
},
["[DNT] Ping Group to Fight Borgulla"] = {
338145,
},
["Im Fahrzeugbereich"] = {
338149,
},
["Warnung!"] = {
338151,
},
["Rubinregen"] = {
338165,
},
["Shandris Heal (DNT)"] = {
338189,
338206,
},
["Trank der Winterruhe"] = {
338190,
},
["Flüssiger Schlaf"] = {
338191,
},
["Pulverisierte Traumwurzel"] = {
338192,
},
["Fläschchen der bemessenen Disziplin"] = {
338194,
},
["Destillierte Entschlossenheit"] = {
338195,
},
["Pulverisierte Brisenblüte"] = {
338196,
},
["Destillat der grotesken Stärke"] = {
338198,
},
["Brutales Öl"] = {
338199,
},
["Zermalmte Knochen"] = {
338200,
},
["Elixier der Demut"] = {
338202,
},
["Kultivierte Unterwerfung"] = {
338203,
},
["Stacheldornsaft"] = {
338204,
},
["Rune der Auserwählten"] = {
338208,
338209,
338211,
},
["Aufgeladene Batterie"] = {
338210,
},
["Elektrisches Kabel"] = {
338212,
},
["Servohammer"] = {
338213,
},
["Kolbenmontagesatz"] = {
338214,
},
["Gehärtete Bolzen"] = {
338216,
},
["Knochenbewehrter Pfahlwerfer"] = {
338217,
},
["Knochenverstärkte Oxxeinröhren"] = {
338218,
},
["Handvoll Oxxeinbolzen"] = {
338219,
},
["Duellantenpistole"] = {
338220,
},
["Sinvyrlauf"] = {
338222,
},
["Sinvyrauslösemechanismus"] = {
338223,
},
["Den Sitz einnehmen"] = {
338224,
},
["Hymnarium der Erholung"] = {
338225,
},
["Schriftrolle der beruhigenden Lyrik"] = {
338226,
},
["Ardenbeertinte"] = {
338227,
},
["Anrufung der Pflicht"] = {
338228,
},
["Gedicht über die Pflicht"] = {
338229,
},
["Schillernde Tinte"] = {
338230,
},
["Litanei der Macht"] = {
338231,
},
["Schriftrolle der unnachgiebigen Stärke"] = {
338232,
},
["Nekrotische Tinte"] = {
338233,
},
["Sündenkatalog"] = {
338234,
},
["Schriftrolle der Züchtigung"] = {
338235,
},
["Stolze Tinte"] = {
338236,
},
["Erhöhte Spannungen"] = {
338237,
},
["Edelsteinbesetzter Armreif"] = {
338238,
},
["Gravierter Phaedrumreif"] = {
338239,
},
["Polierte Edelsteine"] = {
338240,
},
["Schimmernde Kyranithalskette"] = {
338241,
},
["Kyranithänger"] = {
338242,
},
["Soleniumdraht"] = {
338243,
},
["Verzierter Kristallring"] = {
338244,
},
["Ausgehöhlter Kristall"] = {
338245,
},
["Facettierter Kristall"] = {
338246,
},
["Finsterer Halsreif"] = {
338247,
},
["Schimmerndes Ornament"] = {
338248,
},
["Feine Sinvyrkette"] = {
338249,
},
["Catalyst Beam Missile Visual"] = {
338250,
},
["9.0 Anima Diversion - Grant Channeled Anima"] = {
338251,
},
["Gefärbtes Runenhirschleder"] = {
338253,
},
["Runenhirschlederriemen"] = {
338254,
},
["Lederköcher des Pirschers"] = {
338255,
},
["DNT - Test Push Currency Spell"] = {
338256,
},
["Stahlhautlederharnisch"] = {
338257,
},
["Stahlhautledergürtel"] = {
338258,
},
["Stahlhautlederriemen"] = {
338259,
},
["Knochenbeschlagene Faust"] = {
338260,
},
["Gesäuberter Balg"] = {
338262,
},
["Höfische Lederstiefel"] = {
338263,
},
["Geschundene Sohle"] = {
338264,
},
["Weichgemachtes Leder"] = {
338265,
},
["Camouflageumhang"] = {
338267,
},
["Ardenseidenstoffballen"] = {
338269,
},
["Ardenseidenstoff"] = {
338270,
},
["Gespinstgewebetunika"] = {
338271,
},
["Gespinstgewebeballen"] = {
338272,
},
["Gespinststoff"] = {
338273,
},
["Hydrasamen"] = {
338274,
},
["Heimsuchende Kapuze"] = {
338275,
},
["Düsterstoffballen"] = {
338276,
},
["Düsterstoff"] = {
338277,
},
["Dräuender Wandteppich"] = {
338278,
},
["Stolzstoffballen"] = {
338279,
},
["Stolzstoff"] = {
338280,
},
["Samen fallen lassen"] = {
338282,
430913,
430914,
},
["Anflehen"] = {
338294,
},
["Final Cov 6 Quest: Kalisthene Guardian Aura"] = {
338302,
},
["Ping Curator"] = {
338304,
},
["Feenfermate"] = {
338305,
},
["Erde und Himmel"] = {
338307,
},
["Endloser Griff"] = {
338311,
},
["Bärenseele"] = {
338313,
},
["Erschütterte Wahrnehmung"] = {
338315,
},
["Aliothes Gabe"] = {
338317,
},
["Heimsuchende Erscheinungen"] = {
338319,
},
["Schlacht um das Winterschlafbecken abbrechen"] = {
338320,
},
["[DNT] Cleanse"] = {
338328,
},
["Umarmung der Erde"] = {
338329,
},
["Unstillbarer Appetit"] = {
338330,
},
["Gedankenverschlinger"] = {
338332,
},
["Seelenfresser binden"] = {
338334,
338337,
342176,
342210,
},
["Frenetische Schatten"] = {
338338,
373426,
},
["Wirbelnde Strömungen"] = {
338339,
378094,
},
["Dissonante Echos"] = {
338342,
},
["Heilige Ansprache"] = {
338345,
},
["Fokus der Natur"] = {
338346,
382019,
},
["Gehegt"] = {
338349,
},
["Inquisitorsündensteine"] = {
338354,
},
["Quest Complete [DNT]"] = {
338356,
338826,
343739,
349796,
351087,
351105,
351106,
351107,
351176,
352893,
390818,
404948,
405840,
411875,
411876,
411878,
411879,
411880,
411881,
411882,
411883,
411884,
411885,
411886,
411887,
411888,
411889,
411890,
411891,
413020,
421689,
421745,
421779,
421780,
421787,
421789,
421790,
421792,
421793,
421794,
421795,
421796,
421797,
421798,
421799,
421800,
439942,
473722,
474680,
1223641,
1302388,
},
["Schrecklicher Vortex"] = {
338360,
338361,
},
["Kill Credits: End of Scenario [DNT]"] = {
338364,
},
["Molten Rush Stalker Cosmetic"] = {
338365,
},
["Vulkanrückstoß"] = {
338368,
},
["Plaudern"] = {
338369,
338373,
338376,
},
["ReverseCast: Small Talk (Speed) (JDA)"] = {
338370,
},
["Berühmter Reisender"] = {
338371,
358112,
},
["Berühmter Kämpfer"] = {
338372,
},
["ReverseCast: Small Talk (Fight) (JDA)"] = {
338374,
},
["Berühmter Überlebender"] = {
338375,
},
["ReverseCast: Small Talk (Survival) [DNT]"] = {
338377,
},
["Stärkungseffekte"] = {
338379,
},
["Magisches Bombardement"] = {
338382,
339221,
},
["Festtagsmütze"] = {
338383,
400761,
400762,
400763,
400764,
400840,
401047,
421317,
421335,
421336,
421342,
421351,
421403,
421404,
421405,
426012,
426013,
426014,
474275,
474277,
474278,
474295,
1269583,
1324621,
1324641,
1324647,
1324716,
1324733,
},
["Drop Stolen Memento [DNT]"] = {
338398,
},
["Summon Memento [DNT]"] = {
338399,
},
["Nachbild beschwören"] = {
338400,
338402,
338403,
},
["Auslaugender Hieb"] = {
338401,
},
["Gletscherwinde"] = {
338407,
338408,
338416,
338418,
338420,
338421,
355055,
355056,
355059,
355061,
},
["+1 Schmiedekunst der Schattenlande"] = {
338413,
},
["Frisierspiegel"] = {
338443,
338497,
338586,
},
["Müßige Folter"] = {
338415,
342060,
},
["Spiegel verbergen"] = {
338417,
338584,
},
["+1 Alchemie der Schattenlande"] = {
338422,
},
["Spiegelbild einfangen"] = {
338423,
338583,
},
["+1 Kochkunst der Schattenlande"] = {
338424,
},
["+1 Verzauberkunst der Schattenlande"] = {
338425,
},
["+1 Ingenieurskunst der Schattenlande"] = {
338426,
},
["+1 Angeln der Schattenlande"] = {
338427,
},
["+1 Kräuterkunde der Schattenlande"] = {
338428,
},
["+1 Inschriftenkunde der Schattenlande"] = {
338430,
},
["+1 Juwelierskunst der Schattenlande"] = {
338431,
},
["+1 Lederverarbeitung der Schattenlande"] = {
338432,
},
["+1 Bergbau der Schattenlande"] = {
338433,
},
["+1 Kürschnerei der Schattenlande"] = {
338436,
},
["+1 Schneiderei der Schattenlande"] = {
338437,
},
["[DNT] Create Lesser Phial"] = {
338441,
},
["[DNT] Cooldown Aura"] = {
338442,
358511,
},
["Cancel All Vanity Auras"] = {
338444,
348832,
},
["Seelenerfrischung"] = {
345606,
345607,
},
["Insektenvernichter"] = {
338448,
},
["Feinmaschiges Netz"] = {
338450,
},
["Paktfähigkeitsgeschosse beschwören"] = {
338451,
338478,
},
["Gebrochen"] = {
338452,
357990,
},
["Kolosse töten"] = {
338467,
338473,
},
["[DNT] Infectious Attacks"] = {
338475,
342954,
},
["Quest oder Fahrzeug abbrechen"] = {
338476,
},
["Echo von Eonar"] = {
338489,
347458,
347660,
347662,
347663,
347665,
},
["Macht der Auserwählten"] = {
338479,
338500,
338513,
338533,
338545,
338546,
338549,
338550,
338551,
338571,
338572,
338573,
338574,
338575,
},
["Decoration 2: Quest Complete [DNT]"] = {
338483,
},
["Leuchteffekt"] = {
338484,
},
["Gormling Quest Invis"] = {
338485,
},
["Konvertierungstrance"] = {
338486,
},
["Entfesselte Raserei"] = {
338492,
376905,
},
["Spiegel halten"] = {
338499,
},
["Hellfunks Flaschenflamme"] = {
338505,
},
["Pakt zurücksetzen"] = {
338503,
},
["Morbide Fixierung"] = {
338504,
338606,
338610,
343555,
343556,
343558,
},
["Symbiotische Beziehung"] = {
1301638,
},
["Faeflöte"] = {
338511,
338698,
339726,
339733,
},
["Blick des Todes"] = {
338512,
338515,
},
["Schwächendes Leiden"] = {
338516,
},
["Glacial Spike Cosmetic"] = {
338517,
346559,
},
["Schlachtlied"] = {
338518,
338522,
},
["Faeflöte besitzen"] = {
338519,
338521,
339727,
339729,
},
["Increase Danger [DNT]"] = {
338520,
},
["Red Trail [DNT]"] = {
338526,
},
["Anhängerin: Rahel"] = {
338527,
},
["Anhänger: Steinkopf"] = {
338528,
},
["Anhängerin: Simone"] = {
338529,
},
["Anhängerin: Verlorene Sibylle"] = {
338530,
},
["Anhängerin: Vulca"] = {
338531,
},
["Anhänger: Bogdan"] = {
338532,
},
["Anhängerin: Nemea"] = {
338534,
},
["Anhänger: Pelodis"] = {
338535,
},
["Anhängerin: Sika"] = {
338536,
},
["Anhängerin: Clora"] = {
338537,
},
["Anhänger: Apolon"] = {
338538,
},
["Anhänger: Bron"] = {
338539,
},
["Bindungen des Fleischformers"] = {
338540,
},
["Anhänger: Jünger Kosmas"] = {
338541,
},
["Anhängerin: Wächterin Kota"] = {
338543,
},
["Anhänger: Te'zan"] = {
338544,
},
["Anhänger: Meister Sha'lor"] = {
338547,
},
["Anhänger: Qadarin"] = {
338548,
},
["Anhängerin: Behüterin Vesperblüte"] = {
338552,
},
["Konvokation der Toten"] = {
338553,
},
["Anhängerin: Groonoomcrooek"] = {
338555,
},
["Visibility [DNT]"] = {
338557,
},
["Decrease Danger [DNT]"] = {
338558,
},
["Vanish Visual"] = {
338559,
},
["Lebensfresserentstehungsbecken"] = {
338562,
},
["Füttert die Bestie"] = {
338565,
338568,
338647,
338669,
342218,
342274,
},
["Schwelende Seuche"] = {
338566,
},
["Ember Court: Remove Hide Need [DNT]"] = {
338567,
},
["Gesegnete Rüstung des Gefallenen"] = {
338570,
},
["Unfug aushecken"] = {
338576,
},
["Geteiltes Trauma"] = {
338581,
},
["Gemeißelte Statue"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Dem Tod trotzen"] = {
401305,
},
["Schlüssel des Folterers zerstören"] = {
338603,
},
["Bonuszufriedenheit"] = {
338605,
350433,
},
["VIP 3: Quest Complete [DNT]"] = {
338607,
},
["Eid des Druidenältesten"] = {
338643,
},
["[DNT] Cosmetic - Gormling Burrow"] = {
338611,
338640,
339741,
},
["Heimtückischer Blitz"] = {
338615,
},
["Pulsierende Fäulnisbrut"] = {
338623,
353749,
},
["Schutz des Adels"] = {
338618,
},
["Animaschwingen"] = {
338626,
},
["Undurchdringliche Düsternis"] = {
338628,
},
["Kampfnullifizierer 07-X"] = {
338630,
},
["In Torghast blicken"] = {
338632,
},
["Neutralisieren!"] = {
338633,
},
["Kombiniertes Können"] = {
338634,
338635,
},
["Fleisch zerlegen"] = {
338636,
},
["Increase Calm [DNT]"] = {
338641,
},
["Increase Excitement [DNT]"] = {
338642,
},
["Testing Complete"] = {
338644,
},
["Glutmücken fangen"] = {
338648,
},
["Increase Cleanliness [DNT]"] = {
338649,
},
["Brutaler Griff"] = {
338651,
},
["Glutmücken auslöschen"] = {
338655,
},
["Hand animieren"] = {
338656,
340620,
340658,
},
["Kreislauf aus Leben und Tod"] = {
391969,
400320,
469012,
},
["Gestohlener Schemenhund"] = {
338659,
},
["Increase Messy [DNT]"] = {
338660,
},
["Todesaura"] = {
338662,
},
["Cosmetic Steward Sunglasses"] = {
338663,
},
["Ausbreitung"] = {
338664,
},
["Untätiger Schemenhund"] = {
338667,
},
["Urzeitlicher Arkanpulsar"] = {
338825,
338828,
393960,
393961,
},
["Schemenhund stehlen"] = {
338670,
348176,
},
["Teufelsverteidiger"] = {
338671,
},
["Förmliche Kleidung"] = {
338672,
},
["Legere Kleidung"] = {
338673,
},
["Seelenabsorption"] = {
338676,
},
["Zähflüssige Tinte"] = {
338682,
},
["Glimmerhufaspekt"] = {
338691,
338692,
},
["Bz-z-zzt!"] = {
338699,
338700,
338701,
},
["Chained, Loa (DNT)"] = {
338702,
},
["Schockerladung"] = {
338703,
},
["Energie übertragen"] = {
338704,
},
["[INTERNAL] Powerup Exclusion Aura"] = {
338708,
},
["Steingeborenenerscheinung"] = {
338711,
},
["Schützende Flammen"] = {
338714,
},
["Zeremonienfackel"] = {
338718,
},
["Energiekonversionsmodul"] = {
338722,
},
["Energie ansammeln"] = {
338724,
},
["Chained Loa, Shadra (DNT)"] = {
338727,
},
["Instabiler Zenturionenkern"] = {
338728,
},
["Geladene Anima"] = {
338729,
},
["Ewig schlagendes Herz"] = {
347966,
355663,
},
["Kern werfen"] = {
338734,
},
["Credit + Play Scene"] = {
338735,
},
["Ein wenig sprudelnde Würze"] = {
348800,
348801,
348802,
348803,
},
["[DNT] Reality"] = {
338737,
339197,
},
["Göttlicher Ruf"] = {
338741,
338748,
},
["Schlag des Schnitters"] = {
338742,
},
["Vitalitätsopfer"] = {
338746,
},
["Die Band bewerben"] = {
338745,
},
["Behälter deaktivieren"] = {
338749,
},
["Behälter aktivieren"] = {
338750,
},
["Hungernde rufen"] = {
338761,
},
["Majestätischer Runenhirsch"] = {
338752,
338753,
},
["Seelenfresser erschaffen"] = {
338759,
},
["Ausgeglitscht"] = {
338762,
},
["Rogi"] = {
338763,
},
["Schmuddler"] = {
338764,
1221339,
},
["Jeebs"] = {
338765,
},
["Schmitters"] = {
338766,
},
["Hicks"] = {
338767,
},
["Siffwart Schlammington III."] = {
338768,
},
["Belwi"] = {
338769,
},
["Wustur"] = {
338770,
},
["Krethi"] = {
338771,
},
["Plethi"] = {
338772,
},
["Grabwart"] = {
338773,
},
["Furgus"] = {
338774,
},
["Colem"] = {
338775,
},
["Panns"] = {
338776,
},
["Verfolgung beginnen"] = {
338777,
},
["Drecki"] = {
338778,
},
["Dobb"] = {
338779,
},
["Fegi"] = {
338780,
},
["Kupferwart"] = {
338781,
},
["[DNT] Forge Stack Counter"] = {
338785,
},
["[DNT] Forge Cone"] = {
338786,
},
["Abschirmende Worte"] = {
338787,
},
["Promote the Band [DNT]"] = {
338792,
},
["Zerschmetterte Wiederherstellung"] = {
338793,
389824,
},
["Fred"] = {
338794,
},
["Egor"] = {
338795,
},
["Groupie des Verschütteten Kelchs"] = {
338797,
},
["Roadie des Verschütteten Kelchs"] = {
338798,
},
["Teufelsfeuertempo"] = {
338799,
389846,
},
["Mein Name ist"] = {
338801,
338805,
338806,
338807,
338808,
338809,
338810,
338811,
338812,
338813,
338814,
338815,
338816,
338817,
338818,
338819,
338820,
338821,
338822,
338823,
338824,
},
["Quest Abandon [DNT]"] = {
338827,
344844,
355470,
355471,
355472,
408142,
1298662,
},
["Üppige Infusion"] = {
392410,
},
["Gieriges Verschlingen"] = {
338835,
},
["Instabiler Auswurf"] = {
1269775,
},
["Summon Covenant Bracer Missiles"] = {
338841,
},
["Summon Covenant  Bracer Missiles"] = {
338842,
338843,
},
["Knochenspalten"] = {
338846,
340385,
},
["Kriechendes Rückgrat"] = {
338848,
339122,
},
["Widerspenstige Überreste"] = {
338849,
339252,
},
["Herr der Gefallenen"] = {
338850,
},
["Einpflanzen"] = {
440118,
455496,
},
["Flitzeschlick"] = {
338860,
338861,
},
["Neid ernten"] = {
338869,
338874,
},
["Tanz der Schatten"] = {
338865,
338871,
},
["Steinhagel"] = {
338867,
},
["Schlammlache"] = {
1254064,
},
["Gehärteter Schlamm"] = {
338872,
},
["Wutbringer"] = {
338904,
338913,
},
["Zuflucht der Verdammten"] = {
338907,
339676,
354444,
},
["[DNT] Menacing Stance"] = {
338908,
},
["Hymne der Weisheit"] = {
338909,
},
["Hymne der Demut"] = {
338910,
},
["Hymne des Mutes"] = {
338912,
},
["[DNT] Teleport to Quest Start"] = {
338918,
341583,
341930,
344459,
},
["Weltenrandfresser erschaffen"] = {
338919,
},
["Persönliche Luftfilterung"] = {
338920,
},
["Hammer der Vergeltung"] = {
338931,
338932,
390523,
405397,
},
["Fangt!"] = {
339033,
},
["Klingenblüten"] = {
338935,
},
["Blattschneider"] = {
338940,
338941,
},
["[DNT] Scene - Kyrian Abduction"] = {
338942,
},
["V'laras Umhang der Täuschung"] = {
338949,
347986,
},
["Mal der Buße"] = {
338950,
},
["Xandria beschwören"] = {
338961,
},
["Stachelangriff"] = {
338962,
},
["Schwindelerregender Schrei"] = {
339007,
},
["Großes Bersten"] = {
339012,
},
["Entkräftendes Mal"] = {
339018,
},
["Drachenbiss"] = {
339021,
},
["Belebender Biss"] = {
339031,
},
["Paktberufungen"] = {
339036,
339037,
339038,
339041,
},
["Schwarmlinge anspornen"] = {
339042,
},
["Dämonische Bewährung"] = {
339048,
},
["[DNT] Flagquest: Death Gate"] = {
339050,
},
["Andenken an Ursocs Wut"] = {
345048,
},
["Ermächtigter Abschuss"] = {
339059,
},
["[DNT] Pillar Respawn Knockback"] = {
339071,
},
["[DNT] Pillar Destruction FX"] = {
339072,
},
["[DNT] Clearquest: Death Gate"] = {
339074,
},
["Kommandoerscheinung"] = {
339076,
},
["Teleport: Gebiet B"] = {
339079,
},
["Teleport: Gebiet C"] = {
339081,
},
["Szenarioauslöserbereich"] = {
339090,
339135,
339136,
},
["\"One-Way Ticket to the Heart\" Wrap Up, New Chamber"] = {
339092,
},
["[DNT] Set Accomplishment - Revendreth"] = {
339094,
},
["[DNT] Set Accomplishment - Maldraxxus"] = {
339095,
},
["[DNT] Set Accomplishment - Bastion"] = {
339096,
},
["[DNT] Set Accomplishment - Ardenweald"] = {
339097,
},
["Ping Ruiners"] = {
339101,
339117,
},
["Entflammende Anima"] = {
339102,
339106,
},
["Runecarver Unlock - Teleport Player (DNT)"] = {
339104,
},
["RP Scene 01 Convo"] = {
339108,
},
["Geistereinklang"] = {
339109,
},
["Herzschneider"] = {
339112,
},
["Goldener Pfad"] = {
339114,
377128,
},
["Herzgeschosse"] = {
339115,
339116,
},
["Heart Warp-In"] = {
339118,
},
["Schemenverschiebung"] = {
339123,
1264043,
1264051,
1264099,
},
["Reine Konzentration"] = {
339124,
},
["Teuflische Schnelligkeit"] = {
339130,
},
["Der Dunkelheit ergeben"] = {
339132,
339133,
},
["Gelüst des Eliteraubtiers"] = {
339140,
391881,
391882,
},
["Auge der furchteinflößenden Symmetrie"] = {
339142,
339143,
},
["Katzenaugenkuriosität"] = {
339145,
},
["In Dunkelheit verloren"] = {
339149,
389849,
},
["Gräbertrupps"] = {
339150,
},
["Clear All Cleaning Tracking Quests [DNT]"] = {
339152,
},
["Giftpfeile"] = {
339155,
},
["Kein Fallschirm"] = {
339158,
},
["Leichter Modus"] = {
339161,
},
["Kyrianer beschwören"] = {
339171,
358877,
},
["Weltrandteleport"] = {
339177,
},
["Kettenschmettern (Bewegungsunfähigkeitseffekt)"] = {
339181,
},
["Elysisches Klagelied"] = {
339182,
},
["Essenzielle Extraktion"] = {
339183,
},
["Üppige Ernte"] = {
339185,
},
["Kettenbluten"] = {
339189,
},
["[DNT] Kill Credit: Chest 2"] = {
339191,
},
["[DNT] Kill Credit: Chest 3"] = {
339192,
},
["[DNT] Kill Credit: Mantle"] = {
339198,
},
["Release Me (Drop Down)"] = {
339199,
},
["Mograine wegschicken"] = {
339200,
},
["Schleim schleudern"] = {
339201,
339202,
339208,
339725,
341239,
342742,
342768,
},
["Kill Credit: All Jars [DNT]"] = {
339204,
},
["Kill Credit: 1 Jar [DNT]"] = {
339205,
},
["Lebender Schleim"] = {
339206,
343785,
343786,
343787,
},
["Tanz mit dem Schicksal"] = {
339228,
389978,
},
["Entblößte Wunde"] = {
410147,
},
["Gezackte Gleve"] = {
339230,
390154,
},
["Wachsendes Inferno"] = {
339231,
390158,
},
["Licht der Sühne"] = {
339234,
339235,
},
["Visueller Pirscher"] = {
339238,
},
["Anhängerin: Ashraka"] = {
339245,
},
["Anhänger: Schlingbein"] = {
339246,
},
["Anhängerin: Talethi"] = {
339247,
},
["Anhänger: Xertora"] = {
339248,
},
["Anhänger: Rasselbeutel"] = {
339249,
},
["Anhänger: Velkein"] = {
339250,
},
["Bitte des Hochlords, Gespräch"] = {
339255,
},
["Sockelkollisionssteuerung"] = {
339258,
},
["Durchdringendes Urteil"] = {
339259,
},
["Boshafter Stoß"] = {
339260,
339263,
339266,
388644,
},
["Vorteil des Scharfschützen"] = {
339264,
},
["Geschirr des Lichts"] = {
339268,
},
["Entschlossene Barriere"] = {
339272,
389359,
},
["Innereiengeschosse"] = {
339277,
},
["Lysonias Ruf"] = {
339278,
},
["Eröffnen"] = {
339279,
426267,
},
["Geschmuggelte Truhe"] = {
339280,
},
["Angesammelte Vitalität"] = {
339282,
386613,
},
["[DNT] Apply Phase"] = {
339285,
},
["Mortanis' Verwandlung"] = {
339286,
},
["Innereien beschwören"] = {
339287,
},
["Blick in die Dunkelheit"] = {
339290,
339323,
},
["Böses ausrotten"] = {
339292,
460720,
},
["9.0 Oribos intro - Activate Revendreth Gate - Credit"] = {
339294,
},
["[DNT] Summon Alderyn"] = {
339299,
339300,
},
["Explodierender Gorm"] = {
339302,
},
["'Schnelle Stöße', Rückwegsansturm"] = {
339308,
},
["[DNT] Summon Myn'ir"] = {
339310,
339312,
},
["Kaal und Draven, Gespräch 1"] = {
339314,
},
["Widerhallende Segen"] = {
339316,
387801,
},
["[DNT] Kill Credit: Restore Instructor"] = {
339328,
},
["Norgannons Klugheit"] = {
339443,
339445,
},
["Urteilsspruch der Richterin"] = {
339567,
},
["Sephuz' Proklamation"] = {
339463,
345675,
},
["Stabiler Phantasmaköder"] = {
339360,
},
["[DNT] Summon Oculus"] = {
339356,
339357,
},
["Resting Book [DNT]"] = {
339362,
},
["Huntsman Altimor Achievement - Margore Check"] = {
339363,
},
["Huntsman Altimor Achievement - Margore Complete"] = {
339365,
},
["[DNT] Phase: Acolyte's Corpse"] = {
339366,
},
["Entsetzliche Bestrafung"] = {
339370,
},
["Undurchdringliches Chitin"] = {
339373,
},
["Nachstrom der Wahrheit"] = {
339374,
383350,
403696,
},
["Harmonie der Tortollaner"] = {
339377,
},
["Schemen des Terrors"] = {
339379,
},
["Entglitscht!"] = {
339394,
},
["Huntsman Altimor Achievement - Bargast Check"] = {
339395,
},
["Huntsman Altimor Achievement - Bargast Complete"] = {
339396,
},
["Verjüngender Wind"] = {
339399,
385539,
},
["Huntsman Altimor Achievement - Hecutis Check"] = {
339401,
},
["Sündenherzsalve"] = {
339402,
339405,
339407,
339409,
339410,
},
["Huntsman Altimor Achievement - Hecutis Complete"] = {
339403,
},
["Geht dem Fall nach!"] = {
339404,
429556,
},
["Case Closed [DNT]"] = {
339406,
},
["Dämonische Dynamik"] = {
339411,
},
["Vor der Gerechtigkeit verstecken"] = {
339413,
},
["Cancel Case Aura [DNT]"] = {
339414,
},
["Kosmetische Steingestalt"] = {
339421,
},
["Landungsanker"] = {
339422,
},
["Seelenverbrenner"] = {
339423,
339424,
391165,
391166,
391172,
},
["Hungernde Leere"] = {
339426,
339969,
339980,
345218,
445428,
},
["Leiche losbinden"] = {
339428,
},
["[DNT] Vorkai Run to Spawn"] = {
339435,
},
["Zauberworte"] = {
339436,
339438,
339477,
339491,
},
["[DNT] Ping Instructor"] = {
339442,
},
["Strafender Schlag"] = {
339444,
340043,
457854,
},
["[DNT] Ping Tap List"] = {
339449,
1258868,
},
["Sabrina rufen"] = {
339456,
},
["Federschatz"] = {
339452,
},
["Verderbendes Starren"] = {
339455,
},
["Unverwüstlichkeit des Jägers"] = {
339459,
339461,
},
["Auftragsskulptur"] = {
339466,
},
["Folianten einsammeln"] = {
339467,
},
["Surprise 9: Quest Complete [DNT]"] = {
339468,
},
["Aufräumunterhaltung"] = {
339470,
},
["Atemlose Dunkelheit"] = {
339474,
341850,
},
["Holding Torch [DNT]"] = {
339473,
},
["Alle abbrechen"] = {
339479,
},
["Rollende Agonie"] = {
339481,
},
["Animaschinden"] = {
339483,
339489,
339514,
339519,
},
["Basaltschutz"] = {
339486,
},
["Ereignis erzeugen"] = {
339487,
345336,
359500,
374063,
},
["Granitschutz"] = {
339494,
},
["Push Covenant Choice for alts"] = {
339497,
},
["Push Covenant Choice Quest for Alts"] = {
339499,
},
["Konzentrierte Bosheit"] = {
339500,
399668,
},
["[DNT] Loot Aura"] = {
339502,
339503,
},
["Ewige Schmiede -> Miris Kapelle"] = {
339504,
},
["Phantasmadämonenessenz"] = {
339507,
},
["Miris Kapelle -> Ewige Schmiede"] = {
339512,
},
["Pilzmine"] = {
339513,
340851,
},
["Tugendhafter Befehl"] = {
339518,
383304,
},
["Geisterhaftes Theater der Schmerzen, visuell"] = {
339520,
},
["Prüfung: Alderyn und Myn'ir"] = {
339523,
},
["Echoes of Carnage Gladiator Dummy (1 targets 2)"] = {
339524,
},
["9.0 Maw - Torghast - Grant StatSoulkeeper"] = {
339526,
},
["Echoes of Carnage Gladiator Dummy (2 targets 1)"] = {
339530,
},
["Rechtfertigung des Templers"] = {
339531,
383274,
},
["Verzweifelte Ausrottung"] = {
339579,
},
["NPE - Horde - General Aura"] = {
339533,
},
["Ruf der Herrschaft"] = {
364359,
364731,
365592,
},
["[DNT] Carrying Crate"] = {
339539,
404036,
422098,
},
["Stygia transmutieren"] = {
339541,
339549,
},
["[DNT] Ping Vehicle"] = {
339542,
1289157,
},
["[DNT] Fade to Black"] = {
339543,
339544,
339761,
339763,
351474,
351475,
360055,
360056,
365580,
365581,
366208,
366209,
366973,
366997,
369445,
422408,
422411,
447184,
473865,
473866,
1223128,
1247586,
1247587,
1247589,
1247590,
1293629,
},
["Gladiatorenecho beschwören"] = {
339551,
339566,
339792,
339802,
339804,
339807,
339808,
339809,
339853,
},
["Lebenskraft des Geparden"] = {
339558,
},
["Echo der Schlacht verschwindet, puff"] = {
339561,
},
["Fed Oats (DNT)"] = {
339562,
},
["Verwelkte blutrote Rosen"] = {
339563,
},
["Strauß verwelkter blutroter Rosen"] = {
339565,
},
["Entflammter Geist"] = {
339570,
},
["Kriecher einsammeln"] = {
339571,
339572,
},
["Echos des Gemetzels"] = {
339575,
},
["Strauß blühender blutroter Rosen"] = {
339574,
},
["Ausdörrender Blitz"] = {
339576,
386976,
},
["Blutsgabe"] = {
339578,
},
["Cancel Drust Vacuum [DNT]"] = {
339580,
},
["Push Covenant Redemption Quest"] = {
339582,
},
["Groomed Blanchy (DNT)"] = {
339583,
},
["Dämonenmaulkorb"] = {
339587,
339589,
388111,
394933,
1266329,
},
["Scharlachspitzenspinnling"] = {
339591,
},
["Blanchy Horseshoes (DNT)"] = {
339594,
},
["Watered Blanchy (DNT)"] = {
339595,
},
["Blanket for Blanchy (DNT)"] = {
339597,
},
["[DNT] Detection Circle"] = {
339598,
},
["Mordsbeute"] = {
339599,
345424,
345425,
},
["Aufbrechender Stein"] = {
339600,
339601,
339602,
},
["Steinige Rückhand"] = {
339604,
},
["Maw Infernous Defeated Convo"] = {
339616,
},
["Explosion [DNT]"] = {
339624,
339628,
},
["Wächterin Blair beschwören"] = {
339630,
},
["Kel'Thuzad Approach Convo"] = {
339633,
},
["Losgerissene Seele, Flächenschaden"] = {
339638,
},
["Wächter Lenuvas beschwören"] = {
339640,
},
["Vampire Barrel [DNT]"] = {
339653,
},
["Fleischfressende Pirscher"] = {
339656,
339673,
386194,
386195,
},
["Dekorationen auffüllen"] = {
339657,
},
["Spektrale Axt"] = {
339658,
},
["[DNT] Ping Acolyte"] = {
339659,
339662,
339666,
339667,
},
["Cleaning Complete: Decorations [DNT]"] = {
339661,
},
["Rubine anreichern"] = {
339665,
339702,
},
["Der Zinnengraf"] = {
339705,
},
["Sündensturzkreischer"] = {
353587,
},
["Schicksalswindungen"] = {
339681,
339754,
339758,
},
["Summon Stone Fiend [DNT]"] = {
339687,
},
["Schwäche: Pustulöse Lache"] = {
339688,
},
["[DNT] DK Channel"] = {
339689,
},
["Instakill [DNT]"] = {
339691,
339696,
408587,
},
["Gefahr: Gefrierender Boden"] = {
339692,
},
["Wieder Kyrianer werden"] = {
339694,
360991,
},
["Gefräßiger Atem"] = {
339703,
},
["Heftiger Appetit"] = {
339704,
},
["Kill Credit: Verlorener Sündenstein"] = {
339710,
},
["[DNT] Create Scroll"] = {
339711,
},
["Prächtiges Licht"] = {
339712,
390765,
392902,
},
["Stampedenrausch"] = {
339713,
340415,
},
["Bullenreiterecho beschwören"] = {
339714,
339887,
340366,
},
["[DNT] Summon Goliath"] = {
339715,
},
["[DNT] Dispel Disguise"] = {
339716,
},
["[DNT] Summon Praetor"] = {
339719,
},
["[DNT] Summon Phalynx"] = {
339720,
},
["Junger Morastkriecher"] = {
339722,
},
["Pulverisierender Meteor"] = {
342544,
},
["Unterhaltung auffüllen"] = {
339730,
},
["Cleaning Complete: Entertainment [DNT]"] = {
339732,
},
["Apples for Blanchy (DNT)"] = {
339734,
},
["Hellwach"] = {
415179,
},
["Zauber anwenden"] = {
339739,
},
["Arrow [DNT]"] = {
339740,
456279,
472277,
},
["Ei aus dem Schlund"] = {
339743,
339752,
},
["[DNT] Create Book"] = {
339748,
},
["[DNT] Create Quill"] = {
339749,
},
["Eins mit dem Wildtier"] = {
339750,
},
["Wieder Venthyr werden"] = {
339755,
361037,
},
["Wieder Nekrolord werden"] = {
339756,
361036,
},
["Wieder Nachtfae werden"] = {
339757,
361038,
},
["[DNT] Soulseeker Crystal Charge"] = {
339760,
},
["Get Grooming Brush (DNT)"] = {
339765,
},
["Seele des Tyrannen"] = {
339766,
},
["Skip Oribos Intro (DNT)"] = {
339771,
},
["Pakterlösungsquest voranbringen"] = {
339773,
339774,
339775,
},
["[DNT] Kill Credit: Soulseeker Crystal Charged"] = {
339779,
},
["Primus Staff Cosmetic"] = {
339780,
},
["Get Horseshoe (DNT)"] = {
339785,
},
["Cleaning Complete: Refreshments [DNT]"] = {
339786,
},
["Erfrischungen auffüllen"] = {
339787,
},
["Verratener Zorn"] = {
339801,
339815,
},
["Rattenschwarm"] = {
339803,
},
["Schlundrattenzermalmen"] = {
339820,
339828,
},
["Retrieve Staff Cosmetic"] = {
339829,
},
["Stab des Primus ausgerüstet"] = {
339831,
},
["Cleaning Complete: Security [DNT]"] = {
339837,
},
["Sicherheit auffüllen"] = {
339839,
},
["Schlundrattenanspringen"] = {
339844,
354346,
},
["Teufelskommando"] = {
339845,
339848,
},
["Toast: Amenities - Decoration 1 (Fires) [DNT]"] = {
339850,
351055,
},
["Toast: Amenities - Decoration 2 (Memories) [DNT]"] = {
339851,
},
["Toast: Amenities - Decoration 2 (Thief) [DNT]"] = {
339852,
},
["Toast: Amenities - Decoration 3 (Mirrors) [DNT]"] = {
339854,
},
["Toast: Amenities - Decoration 3 (Prisoners) [DNT]"] = {
339855,
},
["Toast: Amenities - Entertainment 1 (Quiz) [DNT]"] = {
339856,
},
["Toast: Amenities - Entertainment 1 (Ritual) [DNT]"] = {
339857,
},
["Toast: Amenities - Entertainment 2 (Cleaner) [DNT]"] = {
339858,
},
["Toast: Amenities - Entertainment 2 (Ride Gorm) [DNT]"] = {
339859,
},
["Toast: Amenities - Entertainment 3 (Band) [DNT]"] = {
339860,
},
["Toast: Amenities - Entertainment 3 (Dance) [DNT]"] = {
339861,
},
["Toast: Amenities - Refreshment 1 (Serve Tea) [DNT]"] = {
339863,
351076,
},
["Toast: Amenities - Refreshment 2 (Food Fight) [DNT]"] = {
339864,
},
["Toast: Amenities - Refreshment 2 (Waiter) [DNT]"] = {
339865,
},
["Toast: Amenities - Refreshment 3 (Forage) [DNT]"] = {
339866,
},
["Toast: Amenities - Refreshment 3 (Planters) [DNT]"] = {
339867,
},
["Toast: Surprise 1 [DNT]"] = {
339868,
},
["Toast: Surprise 8 [DNT]"] = {
339875,
},
["Toast: Surprise 9 [DNT]"] = {
339876,
},
["Toast: Surprise 10 [DNT]"] = {
339877,
},
["Toast: Surprise 12 [DNT]"] = {
339879,
},
["Toast: Surprise 13 [DNT]"] = {
339880,
},
["Toast: Surprise 14 [DNT]"] = {
339881,
},
["Toast: Surprise 15 [DNT]"] = {
339882,
},
["Massive Animakugel"] = {
339883,
339884,
},
["Animainfektion"] = {
339885,
},
["Anima fressen"] = {
339886,
},
["Doppelzüngige Verwüstung"] = {
339890,
},
["Aschene Überreste"] = {
339892,
387252,
},
["Wiederholter Erlass"] = {
339895,
},
["Verbrennungsmotor"] = {
339896,
339986,
},
["Teleportereffekte"] = {
339902,
},
["Buße tun"] = {
339903,
},
["Markgräfin Sin'dane"] = {
339909,
},
["Speer des Schicksals"] = {
339916,
339917,
339919,
339953,
340142,
343479,
},
["Nekromantische Spur"] = {
339918,
339968,
391964,
391979,
},
["Fokus des Scharfschützen"] = {
339920,
},
["Mantel des ewigen Sieges"] = {
339923,
},
["Brutale Geschosse"] = {
339924,
339928,
339929,
},
["Zerstörerischer Nachhall"] = {
339939,
},
["Quest Abandon - Audience with the Arbiter"] = {
339940,
},
["Soul Well Credit"] = {
339941,
},
["Gleichgewicht aller Dinge"] = {
394048,
},
["Phalynxbiss"] = {
339947,
},
["Gewaltige Ruhestörung"] = {
339948,
},
["Aerial Offensive Target Aura"] = {
339951,
},
["Metallhieb"] = {
339954,
},
["Anima Spawn"] = {
339955,
},
["[DNT] Placeholder RTC : Kel'Thuzad Defeated"] = {
339964,
},
["Befriedende Nebel"] = {
339966,
339978,
},
["Drittes Auge"] = {
339970,
},
["Tödliche Kette"] = {
339973,
},
["Animaspurt"] = {
339977,
340139,
340141,
},
["Belesen"] = {
340020,
},
["Ungezügelte Hingabe"] = {
339987,
387814,
387815,
},
["Waffenstillstand, Gespräch"] = {
339988,
},
["Blutschlingenteleport"] = {
339989,
},
["Auflösungsgespräch"] = {
339993,
},
["Choose Bastion (DNT)"] = {
339995,
},
["Despawn [DNT]"] = {
339996,
345212,
1264635,
},
["Choose Maldraxxus (DNT)"] = {
340001,
},
["Balmedars Erlösung, Gespräch"] = {
340003,
},
["Choose Ardenweald  (DNT)"] = {
340005,
},
["Rachsüchtiger Schock"] = {
340006,
},
["Choose Revendreth (DNT)"] = {
340008,
},
["Strafe der Schuldigen"] = {
340012,
},
["Shadowlands Alt Check (DNT)"] = {
340017,
340497,
344434,
},
["Kel'Thuzad besiegt"] = {
340021,
},
["Gräberbutlerzertifizierung"] = {
340022,
},
["Resoluter Verteidiger"] = {
340023,
385422,
},
["Nika"] = {
340024,
},
["Intensivierte Überprüfung"] = {
340028,
},
["Königlicher Erlass"] = {
340030,
},
["Potente Präzision"] = {
340033,
},
["Schulterstücke des Imperiums"] = {
340035,
},
["Aerial Offensive Disable Target Aura"] = {
340039,
},
["Höllisches Brandmal"] = {
340041,
340048,
387475,
387478,
},
["Chiffre der Vertuschung"] = {
340050,
},
["Stylish Parasol - WIP"] = {
340052,
},
["Green Parasol - WIP"] = {
340054,
},
["Purple Party Parasol - WIP"] = {
340055,
},
["Herzstecher"] = {
340058,
},
["Grübelbecken"] = {
340063,
},
["Criteria Check"] = {
340064,
},
["Fiep!"] = {
409378,
},
["Organe speien"] = {
340071,
340072,
},
["Mal des Meisterassassinen"] = {
340094,
},
["Winzige vergiftete Klinge"] = {
343474,
381800,
},
["Bestechender Halunke"] = {
340426,
381797,
},
["Grünhauts Ruten"] = {
340573,
386823,
394131,
},
["Argliststalisman"] = {
340580,
},
["Verborgene Donnerbüchse"] = {
340587,
},
["Akaaris Seelenfragment"] = {
341111,
},
["Die Verdorbenen"] = {
341134,
382015,
394203,
},
["Sternfliegenspur"] = {
340093,
},
["Dead End 1 [DNT]"] = {
340099,
},
["Sternfliege sammeln"] = {
340101,
},
["Animagebunden"] = {
340106,
},
["Prüfung: Craven Korinth"] = {
340105,
},
["Prüfung: Splitterborkalptraum"] = {
340108,
},
["Dead End 2 [DNT]"] = {
340113,
},
["Erzürnende Qual"] = {
340117,
},
["Dead End 3 [DNT]"] = {
340123,
},
["Dead End 4 [DNT]"] = {
340124,
},
["Dead End 5 [DNT]"] = {
340125,
},
["Return 2 [DNT]"] = {
340126,
},
["Return 3 [DNT]"] = {
340127,
},
["Return 4 [DNT]"] = {
340128,
},
["Return 5 [DNT]"] = {
340129,
},
["Geisterhaften Streiter beschwören"] = {
340132,
},
["Ornate Mirror [DNT]"] = {
340133,
},
["Windklingenwirbel"] = {
340144,
},
["Geladene Angriffe"] = {
340146,
},
["Sprung gen Himmel"] = {
340149,
},
["[DNT] Waves Done Ping"] = {
340150,
},
["[DNT] Prereq: Broker Caravan"] = {
340151,
},
["Hochgewürgte Kyrianerflügel"] = {
340155,
340156,
},
["Himmelsspeer"] = {
340154,
340157,
},
["Dienst in Stein"] = {
340159,
340217,
340223,
340454,
340457,
340462,
340463,
},
["Strahlender Atem"] = {
340163,
},
["Lehren sammeln"] = {
340164,
340181,
340187,
340195,
},
["Fungusauftrieb"] = {
340167,
340173,
340179,
},
["[DNT] Lich Visual"] = {
340175,
},
["Augen des Lichs"] = {
340177,
},
["Der lange Sommer"] = {
340185,
},
["Lache des Glanzes"] = {
340189,
340470,
},
["Rechtschaffene Macht"] = {
340192,
},
["Besondere Zutaten"] = {
340196,
340198,
340199,
},
["Schlundröcheln"] = {
340201,
},
["Fluch von Renagals Pakt"] = {
340202,
},
["Geheiligte Einsicht"] = {
340212,
},
["[DNT] Broker Caravan"] = {
340205,
},
["Fluch von Teramaniks Vermächtnis"] = {
340206,
},
["Verstecken und warten"] = {
340215,
340216,
340220,
},
["Läutende Klarheit"] = {
340218,
},
["Remove Aura-Learn Special Recipes - Inscription Ardenweald"] = {
340221,
},
["Unerbittliches Zerfleischen"] = {
340224,
340226,
340228,
340236,
340240,
},
["Seelenzehnt"] = {
340229,
},
["Remove Aura-Learn Special Recipes - Alchemy Revendreth"] = {
340230,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Revendreth"] = {
340231,
},
["Remove Aura-Learn Special Recipes - Cooking Revendreth"] = {
340232,
},
["Remove Aura-Learn Special Recipes - Enchanting Ardenweald"] = {
340233,
},
["Remove Aura-Learn Special Recipes - Engineering Ardenweald"] = {
340234,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Revendreth"] = {
340235,
},
["Remove Aura-Learn Special Recipes - Leatherworking Revendreth"] = {
340237,
},
["Remove Aura-Learn Special Recipes - Tailoring Revendreth"] = {
340239,
},
["Grant Covenant Spells (DNT)"] = {
340243,
},
["Remove Aura-Learn Special Recipes - Cooking Ardenweald"] = {
340244,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Ardenweald"] = {
340245,
},
["Remove Aura-Learn Special Recipes - Alchemy Ardenweald"] = {
340246,
},
["Remove Aura-Learn Special Recipes - Tailoring Ardenweald"] = {
340247,
},
["Remove Aura-Learn Special Recipes - Leatherworking Ardenweald"] = {
340248,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Ardenweald"] = {
340249,
},
["Remove Aura-Learn Special Recipes - Cooking Bastion"] = {
340250,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Bastion"] = {
340251,
},
["Remove Aura-Learn Special Recipes - Alchemy Bastion"] = {
340252,
},
["Remove Aura-Learn Special Recipes - Inscription Bastion"] = {
340253,
},
["Remove Aura-Learn Special Recipes - Engineering Bastion"] = {
340254,
},
["Remove Aura-Learn Special Recipes - Enchanting Bastion"] = {
340255,
},
["Remove Aura-Learn Special Recipes - Tailoring Bastion"] = {
340256,
},
["Remove Aura-Learn Special Recipes - Leatherworking Bastion"] = {
340257,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Bastion"] = {
340258,
},
["Remove Aura-Learn Special Recipes - Tailoring Maldraxxus"] = {
340259,
},
["Remove Aura-Learn Special Recipes - Leatherworking Maldraxxus"] = {
340260,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Maldraxxus"] = {
340261,
},
["Remove Aura-Learn Special Recipes - Inscription Maldraxxus"] = {
340262,
},
["Remove Aura-Learn Special Recipes - Engineering Maldraxxus"] = {
340263,
},
["Remove Aura-Learn Special Recipes - Enchanting Maldraxxus"] = {
340264,
},
["Remove Aura-Learn Special Recipes - Cooking Maldraxxus"] = {
340265,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Maldraxxus"] = {
340266,
},
["Remove Aura-Learn Special Recipes - Alchemy Maldraxxus"] = {
340267,
},
["Tödliche Dezimierung"] = {
340268,
},
["Remove Aura-Learn Special Recipes - Enchanting Revendreth"] = {
340269,
},
["Remove Aura-Learn Special Recipes - Engineering Revendreth"] = {
340270,
},
["Remove Aura-Learn Special Recipes - Inscription Revendreth"] = {
340272,
},
["Zauberauswahl des Leutnants der Knochenwache"] = {
340287,
},
["Manifestation des Stolzes"] = {
340290,
340381,
340382,
340383,
},
["Beam Rune to Boss [DNT]"] = {
340296,
},
["Verankerungsrunenbarriere"] = {
340297,
},
["Do Not Give Butler Credit [DNT]"] = {
340302,
},
["Give Butler Credit [DNT]"] = {
340303,
},
["Initialize Butler [DNT]"] = {
340306,
},
["Tiefnarbes Raserei"] = {
340308,
340309,
},
["Manieren des Ardenwalds"] = {
340312,
},
["Katastrophale Herkunft"] = {
340316,
},
["Faulheitszielerfassung"] = {
340317,
},
["Lustzielerfassung"] = {
340318,
},
["Gierzielerfassung"] = {
340319,
},
["Manieren der Bastion"] = {
340323,
},
["Hungerndes Herz"] = {
340325,
340332,
340335,
},
["Manieren von Maldraxxus"] = {
340326,
},
["Manieren von Revendreth"] = {
340327,
},
["Betäubender Butler"] = {
340328,
},
["Pause machen"] = {
340329,
},
["Bastion Manners - Visuals [DNT]"] = {
340338,
},
["Für eine Beförderung trainieren"] = {
340346,
},
["Seelenfresser"] = {
340348,
363324,
363331,
368566,
415010,
},
["Einsicht des Duellanten"] = {
340349,
},
["Zugang zur Verdammnisfestung"] = {
340350,
},
["Zugang zum Bestienlabyrinth"] = {
340351,
},
["Yeet Self [DNT]"] = {
340353,
},
["Remove Final Barrier [DNT]"] = {
340354,
},
["Treuer Rekrut"] = {
340360,
340362,
340442,
340443,
},
["Fluch von Demoltrovs Riten"] = {
340361,
},
["[DNT] Necro Dissolve Out"] = {
340368,
},
["[DNT] Necrotic Bolt"] = {
340369,
342620,
},
["Prüfung: Thran'tiok"] = {
340371,
},
["Blutiger Tobsuchtsanfall"] = {
340374,
340375,
},
["[DNT] Generic - Maldraxxus Nova"] = {
340377,
},
["Befehl des Nekrolords"] = {
349928,
},
["Sabriels Schlitzen"] = {
340380,
340389,
},
["Prüfung: Nuuminuuru"] = {
340388,
},
["Reinigungsfetisch"] = {
340418,
},
["Schwere Hörner"] = {
340392,
},
["Verstört"] = {
340394,
457513,
},
["Drustgestalt"] = {
340397,
},
["Aufsitzen!"] = {
340399,
432170,
442689,
442693,
442699,
442703,
442705,
442706,
464298,
464301,
468391,
},
["[DNT] Play Flute"] = {
340400,
},
["Druststrahl"] = {
340402,
},
["[DNT] Ping Rider"] = {
340406,
},
["Blutrünstige Prahlerei"] = {
342495,
342595,
},
["[DNT] Ping Lunarwind"] = {
340408,
},
["Focus Empowered [DNT]"] = {
340420,
},
["Blutzahn"] = {
340424,
},
["[DNT] Ping Group to Cancel Fight Against Borgulla"] = {
340427,
},
["[DNT] Ping Group to Finish Fight Against Borgulla"] = {
340428,
},
["Animazielerfassung"] = {
340432,
},
["Shadowlands Complete (DNT)"] = {
340436,
},
["Cancel Bloody Thrash Meteor Visual"] = {
340437,
},
["Quest Tracker Talethi"] = {
340440,
340447,
},
["Seuchenfass schleudern"] = {
340441,
},
["Quest Tracker Xertora"] = {
340444,
},
["Rauchbrenner der erstickenden Schatten"] = {
340445,
340585,
},
["Mal des Neids"] = {
340446,
},
["Tollars tanzende Gewänder"] = {
340448,
},
["Gestalt der Dunkelheit"] = {
340451,
},
["Quest Tracker Velkein"] = {
340455,
},
["Zahnstocher rufen"] = {
340466,
},
["Waffe einsammeln"] = {
340468,
1242253,
},
["[DNT] Curator's Mirror Corpse Teleport"] = {
340475,
},
["[DNT] Crypt Corpse Catcher"] = {
340476,
345377,
348039,
},
["Explosiver Fungisturm"] = {
340482,
},
["Lindern"] = {
345140,
},
["Linderungsstab"] = {
340485,
340486,
340491,
},
["Gelindert"] = {
340488,
},
["Kohlenpfannenwechsel"] = {
340490,
},
["Schreckliches Schmettern"] = {
427001,
427002,
451116,
451117,
},
["Befriedeter Geist"] = {
340502,
},
["Zerekriss"] = {
340505,
},
["Korinnas Befreiung"] = {
340507,
},
["Test Sparkles"] = {
340510,
},
["Cancel Test Sparkles"] = {
340511,
},
["Aufspießender Blick"] = {
340512,
340528,
},
["[DNT] KT Ritual Channel"] = {
340513,
},
["[DNT] Convo: Reagents Placed"] = {
340515,
},
["[DNT] Coffer Opened"] = {
340518,
},
["[DNT] KT Stab"] = {
340521,
},
["[DNT] Event: KT Ritual Fails"] = {
340522,
},
["[DNT] Event: KT Calls Guards"] = {
340523,
},
["[DNT] Necromantic Feedback"] = {
340525,
},
["Borkenhart"] = {
340529,
},
["Smörgåsbord"] = {
340530,
340535,
},
["[DNT] Play IGC: Uther 2.5D"] = {
340531,
},
["Nekromantische Rückkopplung"] = {
340532,
},
["[DNT] Kick"] = {
340536,
340537,
340538,
},
["Eigenartiges Fleisch"] = {
340539,
340548,
},
["Kraft des Bären"] = {
340540,
377842,
},
["Angeborene Entschlossenheit"] = {
340543,
377811,
},
["Regeneration anregen"] = {
340544,
},
["Unermüdliche Verfolgung"] = {
340545,
377801,
},
["Unaufhaltsames Wachstum"] = {
340549,
382559,
},
["Auf alles gefasst"] = {
340550,
},
["Unkontrollierte Aggression"] = {
340552,
},
["Rute des Peinigers"] = {
340650,
},
["Animazapfen sammeln"] = {
340557,
},
["Bewegte Erde"] = {
442412,
},
["Diabolischer Blutstein"] = {
340562,
},
["Giegerschmettern"] = {
340567,
},
["Erstickende Schatten"] = {
1246589,
},
["Activate Object - CustomSpell01"] = {
340572,
},
["Activate Object - CustomSpell04"] = {
340574,
345942,
345943,
345944,
345945,
345946,
},
["Activate Object - CustomSpell05"] = {
340575,
},
["Activate Object - CustomSpell06"] = {
340576,
},
["Activate Object - CustomSpell07"] = {
340577,
},
["Oberflächliche Einsicht"] = {
340582,
},
["Mäßige Einsicht"] = {
340583,
},
["Tiefgehende Einsicht"] = {
340584,
},
["Verwirrendes Schmettern"] = {
340593,
},
["Elender Rülpser"] = {
340594,
},
["[DNT] Launch Quests: Jailbreak"] = {
340595,
340598,
},
["Seelenschemen, Gesundheitsüberprüfung"] = {
340599,
},
["Abschluss: Blutung"] = {
340601,
385951,
},
["Abschluss: Schwarzpulver"] = {
340603,
385948,
},
["Pierced Soul Ghost Visual"] = {
340604,
},
["Animabehälter einsammeln"] = {
340606,
},
["Gas ausstoßen"] = {
340611,
},
["Formation 1 richtig"] = {
340615,
},
["Augenblick der Klarsicht"] = {
340616,
392220,
1272262,
},
["Einkleiden"] = {
340618,
},
["Pflanzliche Wiederherstellung"] = {
340621,
},
["Quest Tracker Rattlebag"] = {
340624,
},
["Formation 2 richtig"] = {
340632,
},
["Stinkend"] = {
340645,
340654,
},
["Tollars wildes Dreschen"] = {
340643,
340644,
340651,
},
["[DNT] Teleport: KT's Cell"] = {
340652,
},
["Hammer Throw"] = {
340659,
},
["Chiffre der Aufblähung"] = {
340660,
340661,
340667,
340669,
},
["[DNT] Summon Balmedar"] = {
340664,
340665,
},
["Seltene Marken abgeben"] = {
340671,
},
["Kugel der erdrückenden Dunkelheit"] = {
340672,
},
["Tollars verstecktes Fläschchen der Stärkung"] = {
340676,
},
["Dankbarkeit des Provosten"] = {
340680,
},
["Wut veräußerlichen"] = {
340681,
340689,
340695,
340713,
},
["[DNT] Summon Sapphrion"] = {
340684,
},
["Schleier der Düsternis"] = {
340685,
340687,
341719,
341720,
},
["Unermüdlicher Jäger"] = {
340686,
},
["Kalte Luft"] = {
340690,
},
["Veräußerlichte Wut"] = {
340693,
},
["Plötzlicher Überfall"] = {
340694,
384667,
},
["Covenant Choice Personal Phase"] = {
340699,
},
["Fleischfresserinstinkt"] = {
340705,
390902,
},
["Präzise Ausrichtung"] = {
340706,
},
["Zorn des Firmaments"] = {
340708,
384656,
},
["Fetzen untersuchen"] = {
340709,
},
["Entstellter Aufruhr"] = {
340712,
},
["Formation 3 richtig"] = {
340715,
},
["Kriegshetzer"] = {
340718,
},
["Umbralintensität"] = {
340719,
383195,
},
["Stellare Inspiration"] = {
340720,
383194,
},
["Gefräßige Gliedmaße"] = {
340725,
},
["Raserei der Baronin"] = {
340727,
},
["Fataler Griff"] = {
340728,
},
["Totentanzbombe"] = {
340729,
340730,
},
["Regenbogenansturm"] = {
340733,
340734,
340736,
},
["Chromie Time Kick (DNT)"] = {
340741,
},
["Sande der Verzweiflung"] = {
340742,
},
["Jimi"] = {
340743,
},
["Seltsam immaterieller Schlüssel"] = {
340745,
347967,
},
["Blätter tragen"] = {
340752,
},
["Chromiezeit - Kick"] = {
340753,
},
["[DNT] Summon Sapphiron"] = {
340754,
},
["Greifarmprothese"] = {
340755,
},
["Chromie Time Port, Stormwind (DNT)"] = {
340765,
},
["Chromies Teleportationsschriftrolle"] = {
340767,
341159,
341251,
341265,
},
["[DNT] Take Staff"] = {
340771,
340780,
},
["Tollars eigenwillige Scheuklappe"] = {
340774,
},
["In Nähe des Übungsedelsteins"] = {
340776,
},
["Eis auftauchen"] = {
340778,
},
["[DNT] Hold Staff"] = {
340779,
},
["[DNT] Overpower"] = {
340782,
},
["Portal zum Apex der Herrschaft"] = {
340785,
340829,
},
["[DNT] Send Event - Borgulla"] = {
340790,
},
["[DNT] Fight Borgulla - Cover Spell"] = {
340791,
},
["Ping Spawner"] = {
340792,
},
["Zusammengekauertes Schnitzen"] = {
340801,
340804,
340830,
347972,
347973,
},
["Seismische Verschiebung"] = {
340803,
340817,
341087,
342437,
},
["[DNT] Credit: Kel'Thuzad"] = {
340813,
},
["Kraftvolles Brüllen"] = {
1255385,
},
["Seelensengen"] = {
340824,
},
["[DNT] Send Event - Gutter"] = {
340833,
},
["[DNT] Fight Gutter - Cover Spell"] = {
340834,
},
["Ungezügelte Dunkelheit"] = {
340836,
},
["Portal vom Apex der Herrschaft"] = {
340840,
},
["Rauer Überzug"] = {
340846,
},
["Stygische Greifkette"] = {
340853,
340868,
},
["Ernter der Schatten"] = {
340850,
340855,
340856,
},
["Bloßgestellt!"] = {
340858,
},
["Ready to Open [DNT]"] = {
340863,
},
["Verschmähtenwort: Schild"] = {
340867,
},
["Überquellender Stolz"] = {
340873,
},
["Hallender Ruf"] = {
340876,
},
["Gasschlag"] = {
340879,
},
["Die Gefallenen rufen"] = {
340884,
340887,
},
["[DNT] Ping Pox"] = {
340886,
340889,
341088,
},
["Freuden des Fliegens"] = {
340890,
348644,
348646,
348647,
348654,
348655,
348656,
},
["Open Chamber Door [DNT]"] = {
340916,
},
["Gestaltloser Scharfrichter"] = {
340928,
340969,
},
["Schelmischer Schuss"] = {
340975,
357399,
},
["Professions - Reuse"] = {
341000,
},
["Ermächtigendes Gas"] = {
341083,
},
["Schwarmwirt"] = {
341095,
},
["Konstruktverstärkung"] = {
341096,
},
["Erlösung des Todes"] = {
341098,
},
["Hände schärfen"] = {
341099,
},
["Fragmentierter Felsbrocken"] = {
341102,
341483,
},
["Totale Finsternis"] = {
1240206,
},
["[DNT] Dragged"] = {
341112,
341119,
341121,
},
["[DNT] Summon Corpse"] = {
341113,
341123,
},
["Kräftig"] = {
341114,
341115,
391254,
},
["Flinkhuf"] = {
341117,
},
["Knochenschneider"] = {
341127,
},
["Mitfühlender Verlust"] = {
341128,
},
["Dienstgebunden"] = {
341129,
},
["Animaabstimmung"] = {
341132,
},
["Ping Mushroom"] = {
341139,
341156,
341157,
},
["Compost Aura"] = {
341141,
},
["Pilzreifung"] = {
341144,
},
["Freie Anima beschwören"] = {
341148,
341216,
341287,
},
["Gormauftauchen"] = {
341152,
},
["Spiegelprisma tragen"] = {
341158,
},
["Kalisthenes Herausforderung"] = {
341162,
341348,
},
["Sporen sammeln"] = {
341164,
},
["Mentale Agilität"] = {
341167,
},
["[DNT] Acolyte Disguise: Base"] = {
341171,
},
["Sporenprobe sammeln"] = {
341172,
},
["Akolythenverkleidung"] = {
341238,
341243,
341244,
341326,
341327,
341328,
341329,
341332,
341333,
341921,
341924,
},
["Leerenraserei"] = {
341176,
1245952,
},
["Fähigkeitsausruf: Infektiöser Regen"] = {
341180,
},
["Pilz gefüttert"] = {
341182,
},
["Schlachtfeldeinfallsreichtum"] = {
341203,
341204,
},
["Späherkarte - Kyrianerauswahl abgeschlossen"] = {
341210,
},
["Armbrust der Schlundgebundenen"] = {
341212,
},
["Loyalen Gargon beschwören"] = {
341218,
},
["Späherkarte - Ardenwaldauswahl abgeschlossen"] = {
341224,
},
["Späherkarte - Maldraxxusauswahl abgeschlossen"] = {
341225,
},
["Späherkarte - Revendrethauswahl abgeschlossen"] = {
341227,
},
["Geweih platzieren"] = {
341229,
},
["Überquellender Erfahrungsreichtum"] = {
341235,
},
["Mehr als ein guter Riecher"] = {
341236,
},
["Schatz des Zuchtmeisters"] = {
341237,
348233,
},
["Kämmererchor"] = {
341245,
},
["Stechender Streich"] = {
341246,
},
["Chromie Quest Launch (DNT)"] = {
341247,
344596,
347004,
},
["Optimale Ruhe"] = {
341248,
341381,
},
["Grausige Wut"] = {
341250,
},
["Remove Aura (DNT)"] = {
341252,
348235,
},
["Schattenweberbeschwörungsformel"] = {
341290,
},
["Clear Chromie Time + Scroll (DNT)"] = {
341270,
},
["Plötzliche Frakturen"] = {
341272,
},
["Neu geboren"] = {
341280,
},
["Cosmetic - Chef's Hat visual for Dredgers"] = {
341283,
},
["Meisterhaft gefertigte Schlinge des Manipulators"] = {
341351,
},
["Fragmentierte Trümmer"] = {
341305,
341306,
341307,
},
["Septischer Schock"] = {
341309,
},
["Peitschennarben"] = {
341310,
},
["Rekuperator"] = {
341312,
378996,
},
["Zur Winterkönigin bewegen"] = {
341314,
},
["Cancel Move (DNT)"] = {
341315,
},
["Flüchtiger Geist"] = {
341318,
},
["[DNT]Primus Rock Visual"] = {
341319,
},
["Animasamen aufladen"] = {
341320,
},
["Animasammler beschwören"] = {
341321,
},
["Tree Upgrade Stage 1 (DNT)"] = {
341322,
},
["Abwehrschuss"] = {
341346,
},
["Unkontrollierte Dunkelheit"] = {
343174,
},
["Kontrollierte Zerstörung"] = {
383669,
},
["Verdorrender Boden"] = {
341344,
},
["[DNT] Throw Spear"] = {
341345,
341568,
341573,
341574,
341575,
341577,
},
["Animakäfig in der Nähe"] = {
341347,
},
["Tödliches Doppelpack"] = {
341350,
},
["Unheilige Infusion"] = {
341456,
},
["Seelensucher"] = {
341359,
341455,
341487,
},
["Strom der Qual"] = {
341454,
341528,
},
["Gefrorene Flamme"] = {
341362,
341452,
341511,
341512,
341513,
},
["Schutz des Erzlichs"] = {
341365,
},
["Dämmergriff"] = {
341366,
341371,
341372,
341636,
358827,
},
["Dictate Cosmetic Behavior"] = {
341368,
},
["Play RTC: Hand of Courage Death"] = {
341377,
},
["Tiefe Loyalität"] = {
341378,
},
["Endloser Durst"] = {
341383,
},
["[DNT] Reset Acolyte Disguise"] = {
341386,
},
["Sengende Züchtigung"] = {
341391,
341419,
341731,
341733,
},
["Spielercharakterphase/-auren nach 5 Sek. aktualisieren"] = {
341394,
},
["Bußfertigkeit beurteilen"] = {
341402,
},
["Vorsichtig heben"] = {
341403,
},
["Orbitalexplosion"] = {
341405,
1252701,
},
["Seuchenbombe schleudern"] = {
341407,
},
["Anhänger: Secutor Mevix"] = {
341412,
},
["Anhängerin: Gunn Knochenschlinger"] = {
341413,
},
["Anhängerin: Rencissa der Dynamo"] = {
341414,
},
["Anhängerin: Khaliiq"] = {
341415,
},
["Anhänger: Seuchi"] = {
341417,
},
["Anhänger: Rathan"] = {
341418,
},
["Mieten"] = {
341425,
},
["Schmiede der Bande aktivieren"] = {
341431,
},
["Bodeneffekt"] = {
341434,
},
["Attack2HL (Target Reacts - Randomized)"] = {
341437,
},
["EOTJ Rare Trigger"] = {
341439,
348091,
},
["Konflux der Elemente"] = {
341446,
},
["Evolvierter Schwarm"] = {
341447,
},
["Spitze des Rudels"] = {
341450,
377835,
},
["Kind der Wildnis"] = {
341451,
},
["9.0 Pre-Launch Maw Affix"] = {
341462,
},
["Anima Collected [DNT]"] = {
341476,
},
["Adjust World State: Bonus Happiness - ALL GUESTS (JDA)"] = {
341477,
},
["Zerschmetterndes Schrapnell"] = {
341480,
341481,
},
["Fragmentierter Einschlag"] = {
341482,
341484,
},
["Blutlicht"] = {
341489,
344234,
344235,
},
["Die Blutlaterne"] = {
341490,
341684,
341690,
343303,
344124,
344126,
345307,
},
["Schattenhafte Erscheinungen"] = {
341491,
},
["In Schatten gehüllt"] = {
341529,
341530,
382515,
386165,
417623,
417651,
1308499,
},
["Schnelle Entscheidungen"] = {
341531,
382503,
},
["Ins Nichts auflösen"] = {
341532,
341533,
382514,
386237,
},
["Eilige Vorbereitung"] = {
341534,
378803,
},
["Auf alles vorbereitet"] = {
341535,
},
["Vergiftetes Katar"] = {
341536,
},
["Gut platzierter Stahl"] = {
341537,
},
["Zerfleddern, Zerfleischen"] = {
341538,
},
["Tödliche Gifte"] = {
341539,
},
["Gefahr hoch drei"] = {
341540,
1214935,
},
["Chancenberechnung"] = {
341546,
},
["Tiefere Dolche"] = {
341549,
341550,
382517,
383405,
},
["Bombardement der Steingeborenen"] = {
341555,
341558,
341561,
341563,
353233,
},
["Geplante Hinrichtung"] = {
341556,
382508,
},
["Stilettstakkato"] = {
341559,
382509,
},
["Durchlöcherte Adern"] = {
341567,
341572,
382518,
394254,
426602,
},
["[DNT] Attack Player"] = {
341570,
},
["Experimenteller Seuchenverbreiter"] = {
341582,
341588,
341613,
},
["Auge des Kerkermeisters, Todesstrafe"] = {
341584,
},
["Experimentellen Seuchenverbreiter ausleihen"] = {
341585,
},
["Experimentelle Flüssigkeit"] = {
341591,
},
["[DNT] Reset Scenario and Teleport"] = {
341594,
345762,
1222891,
},
["Chor der toten Seelen"] = {
341645,
341646,
348979,
},
["[DNT] Perfect Strike"] = {
341603,
},
["[DNT] Perfect Sweep"] = {
341604,
},
["[DNT] Perfect Parry"] = {
341605,
355859,
},
["[DNT] Kill Credit: Perfect"] = {
341606,
355846,
},
["Schleierdurchdringende Sicht"] = {
341607,
},
["[DNT] Kill Credit: Miss"] = {
341609,
355847,
},
["Adrestes Summoned Beacon (DNT)"] = {
341610,
},
["Zur Existenz zurückkehren"] = {
341614,
},
["Boost Experience - BfA / Shadowlands - Gryphon Teleport"] = {
341618,
},
["Entblößte Kognition"] = {
341623,
},
["Entblößtes Herz"] = {
341625,
},
["Seele verschwinden lassen"] = {
341626,
341633,
344948,
},
["Experimentelle Flüssigkeit anwenden"] = {
341627,
341628,
},
["Sonnenschirmfall"] = {
341630,
341677,
341680,
431962,
431995,
431999,
432002,
},
["Kill Credit: Focus Placed"] = {
341631,
},
["Experimentelle Überladung"] = {
341632,
},
["[DNT] Reset Buffs"] = {
341642,
},
["[DNT] Summon Carcaeus"] = {
341644,
341647,
},
["Lasst uns Ball spielen!"] = {
341657,
341702,
},
["Ein Teil von vielen"] = {
341658,
},
["[DNT] Sword and Shield Visual"] = {
341660,
},
["Dankbare Larven"] = {
341664,
},
["Larvenspritzer"] = {
341666,
},
["Credit - Offered Invite to Paragon [DNT]"] = {
341667,
},
["Plummet [DNT]"] = {
341669,
341676,
341679,
431982,
},
["Gepanzertes Hauen"] = {
341672,
},
["Laterne beschwören"] = {
341686,
341687,
},
["Wurfkopf"] = {
342782,
},
["[DNT] Item Clean Up"] = {
341699,
},
["Hallender Verstärker"] = {
341710,
},
["Despawn FX"] = {
341712,
},
["Schreiende Statuetten"] = {
341721,
},
["Wut des eisigen Champions"] = {
341725,
377076,
377077,
},
["Seele besänftigen"] = {
341726,
350067,
},
["Reset Tracking Quests"] = {
341736,
348122,
},
["Auralfraktur"] = {
341737,
},
["Unwahrscheinlich veränderliche Kugel"] = {
341745,
},
["[DNT] Driver Immunities"] = {
341748,
},
["Hängender Seelenfänger"] = {
341753,
341756,
},
["[DNT] Cancel Ritual"] = {
341758,
},
["Veränderliche Stärkung"] = {
341762,
},
["Flüchtige Kugel"] = {
341764,
},
["Grabesstachel"] = {
341771,
},
["Körperlose Welle"] = {
341780,
},
["Nekrolords"] = {
341782,
},
["Seuchenstecher"] = {
341785,
},
["Portal von Thros"] = {
341789,
},
["[DNT] Credit: Ritual Completed"] = {
341791,
},
["Schlüsselaura"] = {
341794,
},
["Seuchling"] = {
341797,
},
["Brandmal der Instabilität"] = {
341798,
},
["Stygische Lache"] = {
341809,
},
["Bedächtiges Nachsinnen"] = {
341824,
},
["Entstellter Götze"] = {
341805,
},
["Verzerrtes Stundenglas"] = {
341813,
},
["Aegis der verlorenen Seelen"] = {
341817,
},
["Stygischer Ruf"] = {
341830,
341832,
341846,
341848,
},
["Success [DNT]"] = {
341834,
456756,
1231337,
1231652,
1231678,
},
["Stab des Primus"] = {
341836,
},
["Ruhm der Bastion"] = {
341837,
341838,
},
["Samen ernten"] = {
341845,
},
["Schattenfrostatem"] = {
341858,
},
["Wutanfallgespräch"] = {
341888,
},
["Donnerpilz"] = {
341916,
},
["[DNT] Spear Override"] = {
341917,
},
["Übungswaffen"] = {
341925,
},
["[DNT] Sword and Board Override"] = {
341934,
},
["[DNT] Perfect Attack"] = {
341938,
342006,
},
["[DNT] Perfect Block"] = {
341940,
},
["[DNT] Perfect Bash"] = {
341943,
},
["[DNT] Bash Cover"] = {
341944,
},
["Essenzschröpfer"] = {
341951,
},
["Die spektralen Hände Arcadnes"] = {
341954,
},
["Lärm der Menge"] = {
341956,
},
["Erzwungene Reue"] = {
341962,
341970,
341972,
341986,
341989,
342039,
342043,
342044,
},
["Summon Emeni [DNT]"] = {
341963,
},
["Wachstum abgeschlossen"] = {
341965,
},
["BUG - Large Aura Icons flag doesn't affect target frames"] = {
341967,
},
["Herzräuber"] = {
341968,
},
["Knolle des Nachthöflings"] = {
341971,
},
["Seelenexplosionstalisman"] = {
341978,
},
["Small Abom Caster Cosmetics"] = {
341974,
346223,
},
["Empower Area (Induction) [DNT]"] = {
341975,
},
["Anstrengungen in Eiskrone"] = {
341980,
},
["Weitere Anstrengungen"] = {
341981,
},
["Swearing Oath [DNT]"] = {
341984,
},
["Übungsgewand"] = {
341985,
},
["Hammer des Schmieds"] = {
341987,
342042,
343410,
},
["Nekrotische Axt"] = {
341994,
},
["Bündel des Nachthöflings"] = {
341996,
},
["[DNT] Credit: Anima Siphoned (Medium)"] = {
341998,
},
["[DNT] Credit: Anima Siphoned (Large)"] = {
341999,
},
["Cosmetic - Cat Boots"] = {
342003,
},
["[DNT] Unarmed Override"] = {
342004,
},
["[DNT] Expecting Attack"] = {
342007,
},
["Arcadnes Mal des Schmauses"] = {
342008,
},
["[DNT] Perfect Kick"] = {
342009,
},
["Sturm der Dolche"] = {
342014,
},
["[DNT] Expecting Kick"] = {
342011,
},
["[DNT] Perfect Dodge"] = {
342012,
},
["[DNT] Dodge Cover"] = {
342013,
},
["Treuer Steingeborener"] = {
342021,
342165,
},
["Arcadnes Ritualmaske"] = {
342023,
},
["Glubscherfernglas"] = {
342035,
},
["Emenis Mordsurlaub"] = {
342033,
342087,
},
["Necropolis Overview Cutscene (DNT)"] = {
342041,
},
["Gemeinsam stark"] = {
342051,
},
["Schlundgebundener Panzer"] = {
342057,
365594,
},
["Segen des Seelenbands"] = {
342059,
},
["Künstlerisch tätig"] = {
342062,
},
["[DNT] Blood Gain"] = {
342063,
},
["Take Pigment (DNT)"] = {
342064,
},
["Sprungsporen"] = {
342070,
342099,
},
["Echoortung"] = {
342074,
342075,
342077,
342731,
373545,
373547,
409769,
412480,
412550,
412554,
},
["Wieder ein Name von der Liste"] = {
342085,
},
["Schneefeld"] = {
342086,
1236194,
1236412,
1236427,
},
["Rudeltier rufen"] = {
342100,
},
["Anhänger: Molako"] = {
342101,
},
["Anhänger: Ispiron"] = {
342102,
},
["Anhängerin: Hala"] = {
342104,
},
["Slaycation Done [DNT]"] = {
342108,
},
["Remove TBYB Auras"] = {
342111,
},
["Barrier Target - Sound Only"] = {
342117,
344638,
345114,
345975,
346540,
347777,
347852,
369020,
},
["[DNT] Kyrian Ready Omni"] = {
342123,
},
["[DNT] Jail Backup"] = {
342128,
342129,
},
["Ping Defiled Engineer"] = {
342131,
},
["Regen der Weisheit"] = {
342141,
342143,
342148,
},
["Wankelmütig"] = {
342146,
},
["Free Transmog [DNT]"] = {
342151,
},
["Kolossaler Kern"] = {
342158,
},
["Kill Credit: Charge the Core"] = {
342161,
},
["Kern nehmen"] = {
342169,
1237139,
},
["[DNT] Carry Core"] = {
342170,
356063,
},
["Kern einsetzen"] = {
342188,
381331,
381333,
381334,
381335,
},
["Segen der Steingeborenen"] = {
342189,
},
["[DNT] Ping Colossus"] = {
342192,
},
["Der Knopf"] = {
342193,
},
["Schlüssel des Hundemeisters"] = {
342195,
342220,
},
["[DNT] Balmedar's Portal"] = {
342197,
},
["[DNT] Summon Portal"] = {
342198,
413266,
},
["[DNT] Ping: Balmedar Open Portal"] = {
342201,
},
["Seelenverschmolzene auflösen"] = {
342203,
},
["[DNT] Balmedar Cast Directed"] = {
342206,
},
["[DNT] Fade from White"] = {
342208,
},
["Set Falir Tracking Quest"] = {
342211,
},
["Set Up Falir"] = {
342212,
},
["[DNT] Teleport: Seat of the Priumus"] = {
342213,
},
["Glenzu Original (DNT)"] = {
342214,
},
["[DNT] Force Demon Creator to Fade"] = {
342215,
351495,
},
["Extraglibberiger Gormschleim"] = {
342224,
},
["Begrüßung des gefallenen Prinzen"] = {
342217,
},
["Entspannt Euch!"] = {
342223,
},
["Trigger Falir Quest"] = {
342226,
},
["TEST - Runecarving (DNT)"] = {
342230,
},
["Arkanes Echo"] = {
1228220,
},
["Zu einem Duell herausfordern"] = {
342236,
},
["Rekrutenprüfung"] = {
342237,
},
["Tückisches Abschlachten"] = {
342253,
342254,
},
["Schattenstreitkräfte rufen"] = {
342256,
342257,
342258,
342259,
342260,
},
["ReverseCast: Duel (JDA)"] = {
342263,
},
["Feurige Adern"] = {
342266,
},
["[DNT] Kill Credit: Steward"] = {
342267,
},
["Nekrotische Kontrolle"] = {
342284,
342301,
},
["Geringe Sünden und Leid"] = {
342287,
},
["Große Sünden und Leid"] = {
342290,
},
["Cancel Phase Shift and Despawn [DNT]"] = {
342291,
},
["Schlundriss"] = {
342292,
},
["Kleiner Wolkenhaufen"] = {
342296,
},
["Broker Curator Phase 1 Spell Rotator"] = {
342297,
},
["Provostmechaniker"] = {
342298,
352323,
},
["Netz geben"] = {
342299,
},
["Ewige Einsicht"] = {
342315,
},
["Tachyonsprung"] = {
342317,
348275,
348279,
361034,
363125,
366941,
},
["Legendary Crafting - Teach Recipes - Blacksmithing (DNT)"] = {
342323,
},
["Legendary Crafting - Teach Recipes - Jewelcrafting (DNT)"] = {
342324,
},
["Legendary Crafting - Teach Recipes - Leatherworking (DNT)"] = {
342325,
},
["Legendary Crafting - Teach Recipes - Tailoring (DNT)"] = {
342327,
},
["Accessoire ändern"] = {
342329,
},
["Herzlose Absorption"] = {
342331,
},
["Wurmlochkrankheit"] = {
342341,
},
["Schwingt Euch in die Lüfte"] = {
342361,
342369,
377920,
396737,
},
["Bewegungsgeschwindigkeitserhöhung der flüchtigen Geister"] = {
342363,
},
["Verstohlen"] = {
342366,
343019,
},
["Wormhole A Lockout Aura"] = {
342367,
},
["Wormhole B Lockout Aura"] = {
342368,
},
["Faekonzentration"] = {
342371,
},
["Faetentakel"] = {
342372,
},
["Verbleibende Qualen"] = {
342374,
},
["Bösartiges Nachsinnen"] = {
342376,
},
["Broker Curator Phase 2 Spell Rotator"] = {
342379,
},
["Broker Curator Phase 3 Spell Rotator"] = {
342380,
},
["Mythische Saaten der Ausrottung"] = {
342381,
},
["Nekromachtinfusion"] = {
342382,
342384,
},
["Mythic Crystal of Phantasms Ping"] = {
342383,
},
["Mythic Root of Extinction Ping"] = {
342385,
},
["Verlorene Seuchenschleife der Baronin"] = {
342387,
},
["Mythic Edge of Annihilation Ping"] = {
342388,
},
["Fahrzeug 2 benutzen"] = {
342389,
},
["Maldos Seelensprenger"] = {
342390,
},
["Ausmerzendes Spalten"] = {
342391,
},
["Herausforderndes Stampfen"] = {
342392,
342393,
},
["Faeglückslaterne"] = {
342399,
},
["Furchterregender Flug"] = {
342400,
342401,
342403,
342407,
342408,
342545,
},
["Siegreiches Brüllen"] = {
342404,
},
["Traumgesponnene Pilze"] = {
342409,
},
["Handschuhe des Gedankenzauberers"] = {
342411,
},
["Ohrwurm"] = {
342412,
},
["Gebrochener Gedankenkreischer"] = {
342413,
342414,
},
["Talbadars Strategie"] = {
342416,
},
["Ingenieursrucksack"] = {
342418,
},
["Kettet sie an!"] = {
342419,
342420,
346955,
},
["Bedienungsanleitung"] = {
342421,
},
["Rüstung des Klingentänzers"] = {
342423,
342426,
},
["Animation überschreiben"] = {
342429,
360249,
360250,
376629,
},
["Unbändiges Gebräu"] = {
342444,
},
["Korrosive Kohlensäure"] = {
342445,
342446,
},
["Blumenkrone"] = {
342447,
},
["Strahlenkranz der Reinheit"] = {
342448,
},
["Ungefilterte Knochenbrühe"] = {
342453,
},
["Schädelschoner"] = {
342454,
},
["Rote Augenlinse"] = {
342455,
},
["Tanzfieber"] = {
342456,
342457,
342856,
342861,
347342,
347347,
347355,
347364,
},
["Faenachbeben"] = {
342458,
342459,
348631,
},
["[DNT] Steward Selfie"] = {
342460,
342461,
},
["Wurfspeerwirbel"] = {
342462,
342464,
},
["Vogel der Freude"] = {
342468,
},
["Kael'thas RP Teleport to Arena"] = {
342469,
},
["Profuse Anima"] = {
342471,
},
["Kael'thas RP Teleport Away"] = {
342473,
},
["[DNT] Carrying Crystal"] = {
342476,
},
["[DNT] Ping Steward Bard"] = {
342477,
342482,
},
["Sechsmeilenrucksack"] = {
342483,
},
["Stygische Dämpfung"] = {
342484,
342485,
},
["Tellermeister Stue"] = {
342490,
},
["9.0 Maldraxxusteller tragen"] = {
342491,
},
["Beobachtungsleuchtfeuer platzieren"] = {
342492,
},
["Entstellte Aufruhr"] = {
342496,
342525,
},
["Bank Access [DNT]"] = {
342501,
},
["[DNT] Remove Items"] = {
342502,
447435,
},
["[DNT] Taming Failure Aura"] = {
342512,
},
["[DNT] Taming Failure Aura Remove Stack"] = {
342517,
},
["Himmlische Erfrischung"] = {
342521,
342523,
},
["Schüsse berechnen"] = {
342522,
},
["Allumfassende Schüsse"] = {
342526,
342529,
345635,
},
["Mail Access [DNT]"] = {
342527,
},
["[DNT] Abandon Flayedwing"] = {
342528,
},
["Lich Cosmetic Empowerment Channel"] = {
342533,
},
["Self Channel Cosmetic"] = {
342538,
},
["Neuraler Begleiterverstärker"] = {
342540,
342541,
},
["Schlundrattenstinkdrüse"] = {
342546,
342547,
},
["Mit Schlundratten vollgefressen"] = {
342549,
342556,
},
["[DNT] Corpse Pile Backup"] = {
342550,
},
["Larvenauftauchen"] = {
342553,
},
["Monstrosität verlassen"] = {
342558,
},
["Stygia verzerren"] = {
342571,
347206,
347207,
},
["Summon Kobold Spirit (DNT)"] = {
344307,
344308,
},
["Erdbrocken"] = {
342588,
},
["Echo Bullrider Cosmetic Missile"] = {
342575,
},
["Deckung für Hornansturm"] = {
342591,
},
["Gave Revendreth Hat (DNT)"] = {
342594,
},
["Gave Maldraxxus Hat (DNT)"] = {
342596,
},
["Gave Bastion Hat (DNT)"] = {
342597,
},
["Gave Ardenweald Hat (DNT)"] = {
342598,
},
["Beute des sündigen Kämpfers"] = {
342602,
345506,
345507,
345508,
345509,
},
["Beute des sündigen Herausforderers"] = {
342603,
345510,
345511,
345512,
345513,
},
["Beute des sündigen Rivalen"] = {
342604,
345514,
345515,
345516,
345517,
},
["Beute des sündigen Duellanten"] = {
342605,
},
["Beute des sündigen Gladiators"] = {
342608,
},
["Immunität gegen 'Macht von Maldraxxus'"] = {
342610,
},
["Cancel Aura 342610"] = {
342611,
},
["Seele gerettet"] = {
342616,
},
["Monströser Stoß"] = {
342618,
1238114,
},
["[DNT] LocReadySpellCast"] = {
342619,
},
["Kaal wegstoßen, Teil 0 v2"] = {
342624,
},
["Drustblüte"] = {
342625,
342646,
342649,
},
["Bösartige Näherei"] = {
342632,
},
["Duellsieger"] = {
342635,
},
["Flag Stormwind Extraction Complete (DNT)"] = {
342636,
},
["Eisernes Reittier"] = {
342638,
347220,
},
["Animabeladen"] = {
342647,
},
["Mit flüchtiger Anima beladen"] = {
342648,
},
["Crafting Access [DNT]"] = {
342650,
},
["Flüchtige Animainfusion"] = {
342655,
},
["Flüchtige Anima aufzehren"] = {
342659,
},
["Extraktor ermächtigen"] = {
342661,
342663,
},
["Musophober Oberschenkelknochen"] = {
342664,
},
["Wüstenschwingenjäger"] = {
365050,
},
["Blasser majestätischer Cervid"] = {
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Vespidenflatterer"] = {
365046,
},
["Fresser beschwören"] = {
342682,
342683,
342684,
342687,
},
["PH Progenitor Wombat"] = {
342686,
},
["Gorger Maintain Aura"] = {
342688,
342711,
342713,
342714,
},
["Mit Anima vollgestopft"] = {
342694,
},
["Mit flüchtiger Anima vollgestopft"] = {
342697,
},
["Flüchtige Animainfektion"] = {
342698,
},
["Flüchtige Anima fressen"] = {
342700,
},
["Verrottender Sturm"] = {
342703,
},
["Instabiles Fleisch"] = {
342710,
},
["Steinzornausstoß"] = {
342712,
342722,
},
["Play RTC: Centerpiece Upgrade"] = {
342716,
342724,
},
["Upgrade Heart of the Forest 01 to 02 Credit [DNT]"] = {
342718,
},
["Upgrade Heart of the Forest 01 to 02 [DNT]"] = {
342719,
},
["Upgrade Heart of the Forest 02 to 03 Credit [DNT]"] = {
342720,
},
["Upgrade Heart of the Forest 02 to 03 [DNT]"] = {
342721,
},
["Sorgenrenner besteigen"] = {
342727,
342756,
},
["Angemessen gekleidet"] = {
342730,
},
["Unersättliches Schmausen"] = {
342732,
342733,
342735,
343271,
343272,
343273,
1290505,
1290516,
1290654,
1290662,
1290722,
1310211,
},
["Permanentes Totstellen (Keine Todesanimation)"] = {
342734,
},
["Die Flickwerke"] = {
342737,
},
["Cosmetic Slime Missile Volley"] = {
342738,
342739,
},
["Unersättlicher Hieb"] = {
342740,
343274,
},
["Zolramus"] = {
342743,
},
["Kryogenisches Einfrieren"] = {
342747,
342755,
},
["Gefrorene Nerven"] = {
342748,
},
["Cosmetic Slime Missile Volley Large"] = {
342749,
342750,
},
["Schriftrolle der Blasen"] = {
342760,
},
["Bubble Easter Egg (DNT)"] = {
342763,
},
["Phantasma Demon Cosmetic (DNT)"] = {
342766,
},
["Schlundgebundenen Nötiger untersuchen"] = {
342769,
},
["Xennirs Schleier"] = {
342773,
},
["Macht der Verschmähten"] = {
342778,
342784,
342790,
},
["Markgraf Krexus' Tribut"] = {
342786,
},
["Leiche werfen"] = {
342787,
},
["Präsentationssockel für Schattenlandemini: Großmeister Vole"] = {
342792,
},
["[DNT] Returned"] = {
342798,
343569,
343577,
},
["Bester Freund des Konstrukts"] = {
342803,
342825,
},
["Glevenorkan"] = {
342857,
1244557,
},
["Naht"] = {
342821,
},
["Credit - Grandmaster Vole Convinced [DNT]"] = {
342827,
},
["Schwerer Modus abgeschlossen"] = {
342828,
342975,
},
["End Scene Event (DNT)"] = {
342831,
},
["Overseer Story Gossip (DNT)"] = {
342832,
},
["Grand Theft Shadehound Credit"] = {
342836,
},
["[DNT] Shadowlands - Sound Squisher"] = {
342837,
},
["Rucksack von Sammler Kash"] = {
342841,
},
["Rucksack des sicheren Fallens"] = {
342842,
},
["Klebrige Katze"] = {
342845,
},
["Schmetterlinge"] = {
342846,
},
["Echokreischen"] = {
342862,
342863,
342864,
342865,
342866,
},
["Vom Wissen verweht"] = {
342878,
},
["Beschworener geborgener Prätor - Fahrzeug verlassen"] = {
342879,
},
["Trank des ungehinderten Übertritts"] = {
342887,
},
["Ladungsexplosion"] = {
342892,
},
["Ominöses Starren"] = {
342893,
},
["Herausforderer der Aufgestiegenen"] = {
342894,
},
["Intellektuellenmonokel"] = {
342895,
},
["Ersatzwaffe"] = {
342899,
},
["Unbegrenzte Seele der Macht"] = {
342901,
},
["Tramper"] = {
342902,
},
["Schleimauswurf"] = {
342906,
},
["9.0 - Schattenlande - Flug zur Bastion"] = {
342908,
},
["Klauenwache herbeirufen"] = {
342912,
},
["[DNT] Ping Khaliiq to do RP"] = {
342913,
},
["Ping Shandris"] = {
342917,
342918,
},
["[DNT] Summon Nelves"] = {
342927,
342944,
},
["Legendary Crafting - Finished - Cancel Auras"] = {
342930,
},
["Jagdstatus: Beute"] = {
342940,
},
["Jagdstatus: Jäger"] = {
342942,
},
["DK Mount react Cooldown [DNT]"] = {
342943,
},
["[DNT] Summon Elves"] = {
342946,
342951,
},
["Projizierte Präsenz"] = {
342950,
},
["Vehicle Teleport [DNT]"] = {
342956,
},
["Statusüberprüfung für Jagdbelohnungen"] = {
342959,
342960,
},
["Hundespurt"] = {
342963,
342965,
},
["Beginnen"] = {
342976,
472364,
1215063,
1215064,
},
["Osseinbarriere"] = {
342980,
},
["Stränge der Reinheit"] = {
342981,
},
["Falsche Antwort"] = {
342982,
345057,
1287951,
},
["Steinböenbildnis"] = {
342985,
},
["Whisper [DNT]"] = {
342994,
},
["Blinder Hieb"] = {
343005,
},
["Unwillkommener Gast"] = {
343007,
343008,
},
["Norgannon's Sagacity - Move While Casting Aura (DNT)"] = {
343012,
},
["Jagdbelohnungen"] = {
343015,
347101,
347178,
347179,
347180,
348752,
348753,
348754,
348755,
},
["Verbesserter Teufelsrausch"] = {
343017,
},
["Tödlicher Sturzflug"] = {
343020,
343021,
},
["Second Sky Battle RTC"] = {
343030,
},
["Vorbereitungsteleport"] = {
343033,
344666,
344668,
344669,
344670,
345883,
345886,
345887,
},
["Send Event - Arena Greeting"] = {
343034,
343066,
},
["[DNT] Bugfix Spell"] = {
343045,
343760,
343761,
343762,
343901,
343962,
343985,
344204,
344381,
348028,
1235309,
1235311,
},
["Cleanup Aura"] = {
343049,
},
["Set Ohm Tracking Quest"] = {
343051,
},
["Ohm vorbereiten"] = {
343052,
},
["Schneidender Stoß"] = {
343055,
},
["Meisterhoffnungsbrecher"] = {
343061,
},
["Eisenpanzer"] = {
343062,
},
["Göttlicher Sturmangriff"] = {
343064,
343065,
343079,
},
["Show UI Widget [DNT]"] = {
343073,
348828,
348829,
348980,
350717,
},
["Eingegrabene Leiche"] = {
343074,
343075,
},
["Gehärteter Stachel"] = {
343078,
343081,
},
["Paragonschlitzen"] = {
343083,
},
["Abprallender Shuriken"] = {
343085,
343086,
},
["Tränen des Kummers"] = {
343093,
},
["Mal des Handwerkers I"] = {
343099,
343184,
343195,
343204,
343679,
343684,
343691,
343697,
},
["Mal des Handwerkers II"] = {
343100,
343185,
343193,
343202,
343678,
343683,
343689,
343696,
},
["Stechende Kälte"] = {
343101,
},
["Mal des Handwerkers III"] = {
343695,
},
["Mal des Handwerkers der Angeketteten Insel"] = {
343103,
343188,
343189,
343200,
343676,
343694,
},
["Ein Echo im Dunkeln"] = {
343106,
},
["Vesperglockenläuten"] = {
343107,
},
["Großer Sieg"] = {
343108,
},
["Geringer Sieg"] = {
343109,
},
["Erlösung für den Erlöser"] = {
343114,
343116,
345633,
},
["Siegel des Kreuzfahrers"] = {
385728,
416770,
},
["Atticus"] = {
343123,
},
["Epischer Riesenschatz"] = {
343124,
},
["Sündenseelenbollwerk"] = {
343126,
343135,
},
["Heißkaltes Gemisch"] = {
343148,
},
["Verächtliches Stampfen"] = {
343149,
},
["[DNT] Generic Kyrian Vision Shader"] = {
343156,
},
["The Highlord's Vision Conversation"] = {
343157,
},
["Seelengefrierende Rune"] = {
343158,
343166,
},
["Wirbelkäfer"] = {
343161,
},
["Hervorbrechender Stein"] = {
343162,
343164,
343319,
},
["Da wirbelt der Käfer"] = {
343163,
},
["Send Event - Food Vendor Greeting"] = {
343167,
},
["A Mournblade Born Conversation"] = {
343176,
},
["The Jailer's Grasp Conversation"] = {
343178,
},
["The Jailer's Grasp 02 Conversation"] = {
343179,
},
["Dröhnende Verdammnis"] = {
343203,
},
["Verbesserter Chaosstoß"] = {
343206,
},
["Fokussiertes Spalten"] = {
343207,
},
["Blamierter Streiter"] = {
343210,
},
["Trainingsprojektion"] = {
343213,
343218,
},
["Rissige Knochenfragmente"] = {
343220,
},
["Hohle Knochen"] = {
343221,
},
["Stiller Ritt"] = {
343227,
343234,
346704,
},
["Blaues Taxi"] = {
343229,
343254,
345938,
},
["Federgetriebene Knochentasche"] = {
343231,
},
["Brodelnde Giftpusteln"] = {
343237,
},
["Berserker: Verheeren"] = {
343240,
},
["Hilfreiche Projektion"] = {
343243,
},
["Reserveinjektoren für Gift"] = {
343245,
},
["Flucht aus der Realität"] = {
394110,
},
["Vergifteter Rausch"] = {
343251,
},
["Schlachtschleuder"] = {
343255,
343256,
},
["Letztes Kapitel"] = {
343258,
},
["Lohn der Sünde"] = {
343270,
},
["Teetisch"] = {
343286,
},
["Schlundratte verschlingen"] = {
343297,
},
["Status für fliegende Seele"] = {
343300,
},
["Meandering Story [DNT]"] = {
343301,
343310,
},
["Light Reading [DNT]"] = {
343307,
351175,
},
["Blutiger Schild"] = {
343309,
},
["Blutiges Zertrümmern"] = {
343313,
},
["Stein erwecken"] = {
343314,
343315,
345308,
345309,
345310,
345311,
},
["Fluch von Hargitas"] = {
343318,
},
["Fluch von Caramain"] = {
343321,
},
["Fluch von Moldovaak"] = {
343324,
},
["Fluch von Sindrel"] = {
343326,
},
["[DNT] Riding Aura"] = {
343327,
349773,
351276,
355341,
},
["[DNT] - Flavor 1"] = {
343328,
451304,
},
["[DNT] - Flavor 2"] = {
343329,
343800,
451919,
},
["[DNT] - Flavor 3"] = {
343330,
452139,
},
["[DNT] - Flavor 4"] = {
343331,
452173,
},
["[DNT] - Flavor 5"] = {
343332,
465988,
},
["[DNT] - Flavor 6"] = {
343333,
465991,
},
["[DNT] - Flavor 7"] = {
343334,
},
["[DNT] - Flavor 8"] = {
343335,
},
["[DNT] - Flavor 9"] = {
343336,
},
["[DNT] - Flavor 11"] = {
343338,
},
["[DNT] - Flavor 20"] = {
343339,
},
["[DNT] - Flavor 12"] = {
343340,
},
["[DNT] - Flavor 13"] = {
343341,
},
["[DNT] - Flavor 14"] = {
343342,
},
["[DNT] - Flavor 15"] = {
343343,
},
["[DNT] - Flavor 16"] = {
343344,
},
["[DNT] - Flavor 17"] = {
343345,
},
["[DNT] - Flavor 18"] = {
343346,
},
["[DNT] - Flavor 19"] = {
343347,
},
["[DNT] Lantern Riding"] = {
343349,
},
["[DNT] Lantern Teleport Self"] = {
343352,
},
["[DNT] Cancel Lantern Aura"] = {
343354,
},
["Gasbeschleuniger"] = {
343358,
},
["Eitrige Stöße"] = {
343360,
},
["Set Lia Tracking Quest"] = {
343361,
},
["Lia vorbereiten"] = {
343363,
},
["Unersättliche Schrecken"] = {
344762,
},
["Gräber freigeben"] = {
343373,
348799,
},
["Präsenz des Königs"] = {
343376,
},
["Stachelpeitschen"] = {
343377,
},
["Andauernder Schmerz"] = {
343379,
},
["Durstige Giftphiole"] = {
343380,
},
["Ordentliche Phiolentasche"] = {
343381,
},
["Schattenversetzte Waffen"] = {
343382,
},
["Überfließender Animakäfig"] = {
343388,
},
["Lautlose Fußpolster"] = {
343389,
343390,
343391,
},
["Schimmernde Umhangzipfel"] = {
343392,
343439,
},
["Steinstrickerei"] = {
343400,
},
["Jedem Wetter gewachsen"] = {
343404,
343405,
347523,
},
["Hundeabwehrplatten"] = {
343406,
343407,
},
["Schnelligkeit des Kuriers"] = {
343408,
343409,
},
["Bußwillige Schnitte"] = {
343412,
},
["Drapierter Prismenschal"] = {
343442,
343444,
},
["Quecksilbermischung"] = {
343446,
},
["Wickel des fließenden Potenzials"] = {
343449,
347525,
},
["Schreckenserfüllter Schlummersand"] = {
343450,
343779,
},
["Aderfetzer"] = {
343451,
343770,
391978,
},
["Gedämpftes Metronom"] = {
343452,
343782,
},
["Schwach leuchtenden Samen werfen"] = {
343453,
343457,
},
["Himmlische Waffenketten"] = {
343454,
},
["Cancel Toss a Faintly Glowing Seed Overlay [DNT]"] = {
343455,
},
["Klingenschlagring"] = {
343456,
},
["Faefußlappen"] = {
343458,
},
["Fade Unconscious (DNT)"] = {
343459,
},
["Toss a Faintly Glowing Seed Area Trigger  [DNT]"] = {
343460,
},
["Skalen der Ordnung"] = {
343461,
343825,
},
["Gestaffeltes Stampfen"] = {
343468,
},
["Teleport to Recovery Chamber (DNT)"] = {
343469,
},
["Knochenbrecherschild"] = {
343470,
344423,
},
["9.0 Runecarver Memory - The Jailer (DNT)"] = {
343477,
471098,
},
["[DNT] Test of Faith Damage Amp"] = {
343480,
},
["Chromies Aufruf"] = {
343485,
343486,
},
["Boshafter Schemen"] = {
343488,
343491,
},
["[DNT] What We Ride In the Shadows"] = {
343490,
},
["Jailer Take Memories - Runecarver RTC (DNT)"] = {
343492,
},
["Verteidigungsprojektion"] = {
343500,
},
["[DNT] Area Trigger Stun"] = {
343507,
},
["Shadowlands - Sound Squisher"] = {
343510,
},
["Neue Rekrutin"] = {
343512,
343515,
},
["Stürmisch"] = {
344429,
345898,
},
["[DNT] Waypoint 01"] = {
343523,
344591,
},
["[DNT] Waypoint 02"] = {
343524,
344592,
},
["[DNT] Waypoint 03"] = {
343525,
344593,
},
["[DNT] Waypoint 04"] = {
343526,
344594,
},
["Aus Nekropole teleportieren"] = {
343585,
},
["[DNT] Quaking Shockwave"] = {
343588,
},
["[DNT] Test of Faith Slowfall"] = {
343590,
},
["Unterworfenen Reiher beschwören"] = {
343595,
},
["Stygiaausbruch"] = {
343604,
},
["[DNT] Showing Lich Assault"] = {
343608,
},
["[DNT] Pelagos Spawn Aura"] = {
343614,
},
["[DNT] Event: \"On Blackened Wings\" Started"] = {
343624,
},
["Mark 1"] = {
343628,
},
["Mark 2"] = {
343629,
},
["Mark 3"] = {
343630,
},
["Plündern von Stoffen der Schattenlande"] = {
343634,
},
["Cosmetic - Rope (Chest-> LeftHand, Demon Creator)"] = {
343645,
},
["[DNT] Racial Callouts"] = {
343649,
},
["[DNT] Ping Clones to Despawn/Update Phase"] = {
343653,
},
["Himmlische Harmonie"] = {
343655,
1242405,
},
["[DNT] Trigger Despawn/Update with Delay [6s]"] = {
343658,
},
["Mal des Handwerkernovizen"] = {
343659,
343660,
343661,
343662,
343675,
343680,
343686,
343693,
},
["Kettenspalten"] = {
343664,
},
["[DNT] Lantern Impact Effects"] = {
343665,
},
["Banner erheben"] = {
344444,
},
["Meisterschaft: Schattenweben"] = {
343690,
},
["Reset Phase"] = {
343703,
355905,
},
["Ping Heron Delivery (DNT)"] = {
343704,
},
["Seelen einstimmen"] = {
343707,
},
["Carry Ingredients (DNT)"] = {
343715,
},
["Bote der Demut"] = {
343720,
},
["Gelernte Lektionen"] = {
343728,
},
["Innere Besinnung"] = {
343729,
},
["Kochbedarf, Verfolgung"] = {
343740,
},
["Verbessertes reinigendes Gebräu"] = {
343743,
},
["Bananenüberraschung"] = {
343745,
},
["[DNT] Passenger Leaving Mikanikos Involuntary"] = {
343746,
},
["[DNT] Passenger Leaving Mikanikos Voluntary"] = {
343747,
},
["Hemmender Ausstoß"] = {
343748,
347066,
347093,
},
["Weitwinkelkoch"] = {
343756,
},
["Plötzliches Ableben"] = {
343769,
423136,
429844,
},
["[DNT] Credit: Tormented Amalgamation"] = {
343771,
343772,
},
["Ewig purzelnder Stein"] = {
343788,
343789,
348722,
},
["Federwolke"] = {
343790,
343791,
343792,
},
["Abgefüllter Wind"] = {
343793,
343794,
},
["Gelenkbänder des Zenmeisters"] = {
343795,
},
["Theater of Pain - Portal Switch Cosmetics"] = {
343798,
},
["Himmlisches Lasso"] = {
343822,
343823,
343824,
},
["Herabziehen"] = {
343826,
},
["Schwere Klinge"] = {
343828,
},
["[DNT] Passenger Begin Riding Bron"] = {
343831,
345671,
},
["[DNT] Passenger Begin Riding Mikanikos"] = {
343832,
},
["Pressen"] = {
343833,
1231426,
1266800,
1283802,
1287548,
},
["[DNT] Follow Trigger"] = {
343834,
},
["Weltquest abschließen - Alchemie, Ardenwald"] = {
343837,
},
["[DNT] Passenger Leaving Bron Involuntary"] = {
343838,
},
["Gut vermischt"] = {
343839,
},
["Weltquest abschließen - Alchemie, Bastion"] = {
343841,
},
["Weltquest abschließen - Alchemie, Maldraxxus"] = {
343843,
},
["Weltquest abschließen - Alchemie, Revendreth"] = {
343844,
},
["Weltquest abschließen - Schmiedekunst, Bastion"] = {
343845,
},
["Weltquest abschließen - Schmiedekunst, Maldraxxus"] = {
343846,
},
["Weltquest abschließen - Schmiedekunst, Revendreth"] = {
343847,
},
["Weltquest abschließen - Schmiedekunst, Ardenwald"] = {
343848,
},
["Weltquest abschließen - Kochkunst, Revendreth"] = {
343849,
},
["Weltquest abschließen - Kochkunst, Bastion"] = {
343850,
},
["Weltquest abschließen - Kochkunst, Maldraxxus"] = {
343851,
},
["Weltquest abschließen - Kochkunst, Ardenwald"] = {
343852,
},
["Weltquest abschließen - Verzauberkunst, Bastion"] = {
343853,
},
["Weltquest abschließen - Verzauberkunst, Maldraxxus"] = {
343854,
},
["Weltquest abschließen - Verzauberkunst, Revendreth"] = {
343855,
},
["Weltquest abschließen - Verzauberkunst, Ardenwald"] = {
343856,
},
["Weltquest abschließen - Ingenieurskunst, Ardenwald"] = {
343857,
},
["Weltquest abschließen - Ingenieurskunst, Bastion"] = {
343858,
},
["Weltquest abschließen - Ingenieurskunst, Maldraxxus"] = {
343859,
},
["Weltquest abschließen - Ingenieurskunst, Revendreth"] = {
343860,
},
["Weltquest abschließen - Inschriftenkunde, Revendreth"] = {
343861,
},
["Weltquest abschließen - Inschriftenkunde, Maldraxxus"] = {
343862,
},
["Weltquest abschließen - Inschriftenkunde, Bastion"] = {
343863,
},
["Weltquest abschließen - Inschriftenkunde, Ardenwald"] = {
343864,
},
["Weltquest abschließen - Juwelierskunst, Revendreth"] = {
343866,
},
["Weltquest abschließen - Juwelierskunst, Maldraxxus"] = {
343867,
},
["Weltquest abschließen - Juwelierskunst, Bastion"] = {
343869,
},
["Weltquest abschließen - Juwelierskunst, Ardenwald"] = {
343870,
},
["Weltquest abschließen - Lederverarbeitung, Revendreth"] = {
343871,
},
["Weltquest abschließen - Lederverarbeitung, Maldraxxus"] = {
343872,
},
["Weltquest abschließen - Lederverarbeitung, Bastion"] = {
343873,
},
["Weltquest abschließen - Lederverarbeitung, Ardenwald"] = {
343874,
},
["Weltquest abschließen - Schneiderei, Revendreth"] = {
343875,
},
["Weltquest abschließen - Schneiderei, Maldraxxus"] = {
343876,
},
["Weltquest abschließen - Schneiderei, Bastion"] = {
343877,
},
["Weltquest abschließen - Schneiderei, Ardenwald"] = {
343878,
},
["Mordretha Spawn RP Conversation"] = {
343880,
},
["Gezackter Riss"] = {
343881,
},
["RotS - Test Copy (DNT)"] = {
343886,
},
["Hasserfüllter Schlaghagel"] = {
343893,
343894,
},
["Seelenbesudelung"] = {
343895,
},
["[DNT] Kill Credit: Destroy Scroll"] = {
343897,
},
["Bildnis der Seelenbesudelung"] = {
343898,
},
["Sein wachsames Auge"] = {
343922,
},
["Time Skip Prompt (DNT)"] = {
343925,
},
["[DNT] Event: \"Though the Shattered Sky\" Started"] = {
343944,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (summoned)"] = {
343955,
},
["Sündensteinverbindung"] = {
344354,
344355,
344356,
},
["[DNT] Bookkeeper Mnemis Spawn"] = {
343961,
},
["Val'kyrverbindung"] = {
345928,
345929,
345930,
},
["Todeseffekte"] = {
343969,
343970,
343993,
},
["[DNT] Acolyte Spawn"] = {
343974,
},
["Festgefroren"] = {
343980,
1265778,
},
["Spiritforged Aegis"] = {
343984,
},
["Push Bar Fill"] = {
343991,
344085,
344105,
344187,
},
["[DNT] Bloodgorge"] = {
343994,
},
["Flugpunkt lehren: Heldenrast"] = {
344010,
},
["[DNT] Equip Spiritforged Aegis"] = {
344014,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (summoned)"] = {
344017,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (summoned)"] = {
344018,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (summoned)"] = {
344024,
},
["[DNT] Summon Sylvar"] = {
344025,
344038,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (summoned)"] = {
344028,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (spawned)"] = {
344029,
},
["Leihrakete"] = {
344032,
},
["Noggenfoggers Leihrakete"] = {
344034,
},
["Treasure"] = {
344042,
344043,
344044,
344045,
344046,
344047,
344048,
344049,
},
["Sturmrüstung der Auserwählten"] = {
344051,
},
["Vertiefendes Band"] = {
344052,
344053,
344057,
344059,
344060,
344061,
344068,
344069,
344070,
344072,
344073,
344074,
344076,
344077,
344078,
344079,
344080,
344081,
344087,
344088,
344089,
344090,
344091,
344093,
353870,
353871,
353886,
353887,
354025,
354026,
354129,
354130,
354195,
354196,
354204,
354205,
354252,
354253,
354257,
354258,
},
["Auslöser für treibenden Kummer"] = {
344055,
},
["[DNT] Ping Andira"] = {
344058,
},
["Gefräßiger Stachel"] = {
344153,
344154,
344155,
344158,
},
["Verstärkte Wickel"] = {
344066,
},
["[DNT] Refuge of Revendreth"] = {
344071,
},
["Unstete Runen"] = {
344075,
},
["Dundaes Hut"] = {
344095,
},
["Schöne Kerzenanrichte"] = {
344096,
},
["Abgerichtete Leichenläuse"] = {
344097,
},
["Angelereignis"] = {
344098,
},
["Eierhut"] = {
344101,
},
["Festlicher Schirm"] = {
344107,
},
["Angelausrüstung"] = {
344108,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (summoned)"] = {
344115,
},
["Synaptische Rückkopplung"] = {
344118,
},
["Clear Chromie Time (DNT)"] = {
344122,
},
["Cancel Polymorph (DNT)"] = {
344123,
},
["Machtvolle Schnellklinge"] = {
344128,
},
["[DNT] Kill Credit: Tidy Sparring Area"] = {
344132,
},
["[DNT] Clear Tracking Quest"] = {
344140,
344142,
362557,
443555,
1232810,
1257020,
},
["[DNT] Tracking Quest Cover"] = {
344144,
344145,
362558,
},
["Ansteckende Schleimeindämmung"] = {
344147,
},
["Reinigende Formel"] = {
344148,
344149,
344150,
},
["Flug nach Calcis"] = {
344160,
},
["Flug zu Zovaals Kessel"] = {
344161,
350396,
},
["Flug zum Tiegel"] = {
344165,
},
["Risssprungsockel"] = {
344169,
},
["Rissmüde"] = {
344171,
},
["Check Attackers (DNT)"] = {
344178,
344183,
},
["Check Death  (DNT)"] = {
344180,
},
["Ehre und Eroberung"] = {
344182,
},
["Stufe 60"] = {
344202,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (summoned)"] = {
344223,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (summoned)"] = {
344224,
},
["Credit - Finished Art RP [DNT]"] = {
344246,
},
["Scene End  (DNT)"] = {
344267,
344386,
},
["Ysera: Dragon to Elf [DNT]"] = {
344302,
},
["[DNT] Cancel Conversation: Purity Complete"] = {
344306,
},
["Gezackte Schneide"] = {
344312,
},
["Unheilvolle Schatten"] = {
344313,
344315,
344830,
345556,
345557,
},
["Geschwindigkeitstrank des Psychopompos"] = {
344316,
},
["Unheilvolle Vergeltung"] = {
344317,
},
["[DNT] Cancel Ride Aura"] = {
344321,
},
["[DNT] Animacone Collected 01"] = {
344327,
},
["[DNT] Cancel Animacones Collected"] = {
344328,
},
["[DNT] Tranquil Pools Bonus Objective Completed"] = {
344329,
},
["[DNT] Animacone Collected 02"] = {
344331,
},
["[DNT] Animacone Collected 03"] = {
344332,
},
["[DNT] Animacone Collected 04"] = {
344333,
},
["Glyphe 'Das Schnelle Chamäleon'"] = {
344336,
},
["Glyphe 'Das Aquatische Chamäleon'"] = {
344338,
},
["Glyphe 'Das Luftchamäleon'"] = {
344342,
},
["Sture Wache"] = {
344345,
347673,
},
["Unnatürliche Bosheit"] = {
344358,
389811,
},
["Beschütze und diene"] = {
344359,
1268932,
1268936,
1268939,
1269163,
},
["Entschlossenheit des Befreiers"] = {
344395,
},
["Anima Visual Test"] = {
344396,
},
["[DNT] Undeath's Mark"] = {
344398,
},
["Sonnenschirm geben"] = {
344406,
352284,
},
["Aufgezäumter Schemenhund"] = {
344410,
},
["Die Gepeinigten rufen"] = {
344411,
346487,
},
["Kammer der Richterin"] = {
344420,
351743,
},
["Beruhigende Asche"] = {
344428,
},
["Asche werfen"] = {
344430,
},
["Zu Euren Diensten"] = {
344432,
},
["Ascheeinschlag"] = {
344433,
},
["Klagende Qual"] = {
344435,
},
["Qual der Erinnerungssuche"] = {
344436,
},
["Erinnerungsextraktion"] = {
344440,
},
["[DNT] Fixate Warning"] = {
344445,
},
["[DNT] Flight Hygiene"] = {
344446,
},
["Seelenschlacke"] = {
344449,
344458,
344460,
},
["Shared: Mirror Visuals (Dissolve Out Only) [DNT]"] = {
344450,
},
["[DNT] Unleash Missile"] = {
344468,
},
["Kugelexplosion"] = {
344469,
344470,
},
["Schattenweben"] = {
344471,
},
["Rohe Macht"] = {
344472,
346380,
},
["Player Is Near Forge of Bonds [DNT]"] = {
344476,
},
["[DNT] Cosmetic Face Dest"] = {
344480,
},
["Vision bannen"] = {
344490,
},
["Hallende Eruption"] = {
344495,
344496,
344682,
344685,
344710,
344718,
344719,
},
["Margore freilassen, Gespräch"] = {
344499,
},
["Erhöhter Geruchssinn"] = {
344533,
},
["Venthyretikette"] = {
344551,
},
["Maldraxxische Protokolle"] = {
344555,
},
["Ardenwaldetikette"] = {
344556,
},
["Bastionsetikette"] = {
344557,
},
["Schwarzer Schlammfarbstoff"] = {
344558,
},
["Blauer Schlammfarbstoff"] = {
344559,
345904,
},
["Grüner Schlammfarbstoff"] = {
344560,
},
["Blubbernder Schlammfarbstoff"] = {
344561,
},
["Lederne Gräberkappe"] = {
344562,
},
["Stachelhaarschnitt"] = {
344563,
},
["Wallender Haarschnitt"] = {
344564,
},
["Klassischer Haarschnitt"] = {
344565,
},
["Langärmliges Wams"] = {
344568,
},
["Kurzärmliges Wams"] = {
344569,
},
["Jungfleddermaus"] = {
344570,
},
["Sündenmährenpony"] = {
344571,
},
["Tiefe Reflexion"] = {
344580,
},
["Verblassende Erinnerungssplitter"] = {
344581,
344583,
},
["Lädierte Lehren"] = {
344588,
},
["Portaleffekt: Oribos"] = {
344603,
359475,
},
["Szene erschaffen"] = {
344604,
344826,
344940,
},
["Kerkerkettenzug"] = {
344607,
},
["Tutorial Removal (DNT)"] = {
344616,
344619,
344622,
344630,
344633,
344635,
},
["[DNT] PVP Chaos"] = {
344624,
},
["Todesermächtigung"] = {
344625,
344626,
344629,
},
["Lichfrostnova"] = {
344650,
},
["Maw Death Handler"] = {
344654,
},
["Hallende Verwundbarkeit"] = {
344655,
},
["[DNT] Periodic PVP Trigger"] = {
344656,
},
["Turalyon Throne Sit"] = {
344660,
},
["Zuflucht"] = {
344661,
},
["Fläschchen des Zerfalls"] = {
344671,
344672,
344673,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (spawned)"] = {
344674,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (spawned)"] = {
344675,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (spawned)"] = {
344676,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (spawned)"] = {
344677,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (spawned)"] = {
344678,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (spawned)"] = {
344679,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (spawned)"] = {
344680,
},
["Schlangenzauberschutze"] = {
344720,
},
["Widerhallende Explosion"] = {
1309148,
1309150,
1309151,
},
["Pestilenzschutz"] = {
344741,
},
["Actions on Azeroth: Alonsus Quest Complete Guardian Aura"] = {
344749,
},
["Seelenband: Pelagos"] = {
344756,
345645,
},
["Seelenband: Kleia"] = {
344757,
345646,
},
["Seelenband: Mikanikos"] = {
344758,
345648,
},
["Signatur- und Klassenfähigkeit der Kyrianer erlernen"] = {
344763,
},
["Schädelpilz"] = {
344766,
},
["Krone der Unwürdigen"] = {
344770,
},
["Force Target's Party to Cancel Conversation (Points 0) [DNT]"] = {
344779,
},
["Reservoiranima gewähren"] = {
344780,
},
["Obszönitätsbuße"] = {
344786,
344787,
344788,
344789,
344790,
},
["Rückenpilze"] = {
344796,
},
["Energieloser Gravitationsrucksack"] = {
344797,
},
["Schultersprossen"] = {
344798,
},
["[DNT] Jump Dest"] = {
344799,
},
["Reset Alts Covenant History"] = {
344804,
},
["Reset ALL Covenant History"] = {
344805,
},
["Reset Covenant Switch for Alts"] = {
344807,
},
["Night Fae - Reset Covenant Switch for Alts"] = {
344808,
},
["Kyrian - Reset Covenant Switch for Alts"] = {
344809,
},
["Venthyr - Reset Covenant Switch for Alts"] = {
344810,
},
["Necrolords - Reset Covenant Switch for Alts"] = {
344811,
},
["Night Fae - Reset ALL Covenant History"] = {
344812,
359349,
359819,
},
["Kyrian - Reset ALL Covenant History"] = {
344813,
359348,
359820,
},
["Venthyr - Reset ALL Covenant History"] = {
344815,
359347,
359821,
},
["Necrolord - Reset ALL Covenant History"] = {
344816,
359346,
359823,
},
["[DNT] Carry Crate"] = {
344822,
1290500,
1313863,
},
["[DNT] Hold Sack"] = {
344823,
370791,
},
["[DNT] Read Scroll"] = {
344824,
},
["Gelbe Aura"] = {
344829,
},
["Complete Objective [DNT]"] = {
344834,
},
["[DNT] Shared Health Idle"] = {
344835,
344837,
},
["Quest Abandon: Teleport [DNT]"] = {
344845,
344846,
},
["Disharmonisches Klagelied"] = {
344847,
},
["Treibender Kummer, Vorhersage"] = {
344853,
},
["Despawn Calling Summons"] = {
344877,
364286,
368889,
},
["Soulkeeper Attach (DNT)"] = {
344903,
344905,
344906,
},
["[DNT] Exit Scenario"] = {
344920,
},
["Neu positionieren"] = {
344929,
461092,
461097,
461116,
461117,
466604,
1217879,
1266207,
1266214,
},
["Videosequenz für Shadowlands abspielen"] = {
344964,
},
["Seelenband: Seuchenerfinder Marileth"] = {
344967,
345650,
},
["Seelenband: Emeni"] = {
344968,
},
["Seelenband: Knochenschmiedin Heirmir"] = {
344969,
345649,
},
["Verkalken"] = {
405930,
},
["9.0 Maldraxxus - Arena Safety Trigger - Cancel all Containment Auras (MDE)"] = {
345006,
},
["Behälterüberbrückung"] = {
345013,
},
["Lauerndes Raubtier"] = {
345020,
},
["Ring des Schutzes"] = {
345023,
345026,
345412,
345978,
},
["Szene: SiT"] = {
345033,
},
["Flag Tracking Quest: Runecarver Jailer Memory (DNT)"] = {
345039,
},
["Seelenverschmolzenes Konstrukt - Fahrzeug verlassen"] = {
345041,
},
["Placing (DNT)"] = {
345042,
},
["Talking Head (DNT)"] = {
345043,
},
["Ersatzstab"] = {
345052,
},
["[DNT] Blinded by the Light - Cutscene Complete"] = {
345058,
},
["Schwerer Modus"] = {
345065,
},
["Plünderbares Objekt beschwören"] = {
345069,
345070,
},
["Flüchtigen Animavorrat beschwören"] = {
345072,
},
["Instabile Animakapsel beschwören"] = {
345073,
},
["Explosiven Animavorrat beschwören"] = {
345074,
},
["Gefährlichen Animabehälter beschwören"] = {
345075,
},
["Schüler bereit"] = {
345085,
345087,
345088,
345089,
345090,
345091,
345092,
345093,
345094,
345095,
345096,
345097,
},
["Abklingzeit des Schülers"] = {
345086,
},
["Die Lulatsche rufen"] = {
345100,
},
["Gefiederte Freunde"] = {
345107,
},
["Die Jagd rufen"] = {
345110,
},
["Wilddornen"] = {
345111,
},
["Spektrophasischer Einwegreanimator"] = {
345179,
},
["[DNT] Jailer Holds Baine"] = {
345139,
},
["Stygia Collected (DNT)"] = {
345141,
},
["Sengende Splitter"] = {
345142,
345143,
},
["Echos des Elends"] = {
345145,
345146,
345149,
345150,
345152,
345153,
},
["Gekühlte Flammen"] = {
345156,
345157,
},
["Soulkeeper Obtained (DNT)"] = {
345158,
},
["Herausforderung von Zo'Sorg"] = {
345161,
345162,
345921,
345922,
345923,
},
["Niederlage in Herausforderung von Zo'Sorg"] = {
345163,
345164,
},
["Effekte für Artefaktabgabe"] = {
345165,
},
["Verborgenes Artefakt entdeckt"] = {
345171,
},
["Complete Daily Rep Tracking Quest"] = {
345184,
},
["[DNT] Maw Channel Omni Hover"] = {
345192,
},
["Soul Ward (DNT)"] = {
345197,
345198,
},
["[DNT] Cooldown Reset and Energy Clear"] = {
345200,
358832,
},
["Kel'Thuzads Amulett"] = {
345203,
},
["Play Flute - Dredgers (DNT)"] = {
345222,
1222966,
1222972,
},
["Provosten beschwören"] = {
345224,
},
["Jäger beschwören"] = {
345225,
},
["Lulatsch beschwören"] = {
345226,
},
["[DNT] Flying Spawn"] = {
345235,
},
["Seelen freilassen"] = {
345240,
345276,
345277,
345278,
348836,
348837,
348838,
348839,
348840,
348841,
348842,
348843,
348844,
348845,
348846,
348847,
348848,
357219,
357220,
1271067,
1271075,
},
["Souls Released (DNT)"] = {
345241,
},
["Reverse Cast: Attack1H (Target Parry) [DNT]"] = {
345247,
},
["Reverse Cast: Attack1H (Target CombatWound) [DNT]"] = {
345248,
},
["Cosmetic - Attack1HPierce (Target CombatWound) [DNT]"] = {
345249,
},
["Reverse Cast: Attack1HPierce (Target CombatWound) [DNT]"] = {
345250,
},
["Duel: Victory [DNT]"] = {
345253,
},
["Special1H>CombatWound [DNT]"] = {
345255,
},
["Tribut an Krexus"] = {
345257,
345269,
345270,
345271,
345272,
},
["Duel: Defeat [DNT]"] = {
345261,
},
["Reverse Cast: Special1H (Target CombatWound) [DNT]"] = {
345262,
},
["Krexxus Ping"] = {
345268,
},
["Schlachtruf von Krexus"] = {
345274,
},
["Crypt Trigger"] = {
345281,
},
["Ewigkeitsblitz"] = {
345286,
345287,
},
["[DNT] Pulse Threat"] = {
345288,
345290,
345830,
},
["Knockback Self 3 [DNT]"] = {
345289,
},
["In der Nekropole"] = {
345303,
},
["Wein werfen"] = {
345304,
},
["Wacht des Kerkermeisters"] = {
345312,
},
["Glyphe der Assimilierung"] = {
345320,
},
["Halsschlitzen"] = {
345321,
},
["Ping Instructor"] = {
345322,
},
["Besonnenheit"] = {
345325,
},
["Treffe Euch"] = {
345326,
},
["[DNT] Player Buff Enable Footpads"] = {
345327,
},
["Schweigen des Grabes"] = {
345329,
},
["[DNT] Player Buff Enable Spear"] = {
345330,
},
["[DNT] Player Buff Enable Phial"] = {
345332,
},
["[DNT] Player Buff Enable Ring"] = {
345333,
},
["[DNT] Player Buff Enable Vial"] = {
345334,
},
["Aufladungen"] = {
345338,
},
["[DNT] PoA Playtest Cheat"] = {
345346,
},
["Copy Me"] = {
345348,
345386,
},
["[DNT] Magister Soul Channel"] = {
345355,
},
["Aufladungen abbrechen"] = {
345356,
},
["Hasserfüllte Wut"] = {
345361,
},
["Schlickinfusion"] = {
345364,
},
["Repariert..."] = {
345367,
345369,
},
["[DNT] Shadowlands - Sound Squisher - Cancel Aura"] = {
345374,
},
["Bis einer weint!"] = {
345384,
},
["Katalysatorsamen"] = {
345387,
},
["[DNT] Z'rali Rescue Credit"] = {
345394,
},
["Herausforderung des Paragons"] = {
345398,
345399,
},
["[DNT] Player Buff Enable Aegis"] = {
345403,
},
["Flag Quest - Neena Cage"] = {
345404,
},
["Altar der Herrschaft"] = {
345405,
},
["Stolz entblößen"] = {
345415,
345418,
},
["[DNT] Prideful Atonement"] = {
345416,
},
["Barmherziger Inquisitor"] = {
345419,
},
["Saw Bwonsamdi (DNT)"] = {
345430,
},
["[DNT] Corpse Catcher"] = {
345438,
1243400,
1243402,
},
["[DNT] Ping Brokers"] = {
345440,
},
["Symbiotischer Schild"] = {
345441,
},
["[DNT] Flag Quest: Intro Complete"] = {
345445,
345446,
},
["Kul Tiranische Fähre freischalten"] = {
345450,
},
["[DNT] Convo: \"Through the Shattered Sky\" Started"] = {
345458,
},
["Maw Intro - Corpse Scene 01"] = {
345460,
},
["Riesenknabbern"] = {
345461,
},
["Maw Intro - Corpse Scene 02"] = {
345467,
},
["Maw Intro - Corpse Scene 03"] = {
345468,
},
["[DNT] Flag Tracking Event"] = {
345470,
345472,
345473,
345475,
345476,
345477,
345478,
345479,
345480,
},
["Gunst der Archon"] = {
345484,
345485,
345537,
345538,
},
["[DNT] Sire Denathrius Slain"] = {
345481,
},
["\"Der Preis der Information\" vorantreiben"] = {
345486,
},
["\"Fragen an die Einheimischen\" vorantreiben"] = {
345491,
},
["Is This A Repeat? [DNT]"] = {
345492,
},
["[DNT] Contrivance Protection"] = {
345518,
},
["Menge keucht"] = {
345519,
},
["Handschuhschmettern"] = {
345520,
357081,
358748,
365723,
},
["Verwirrung des verrückten Magiers"] = {
345524,
},
["[DNT] Ping-Vole"] = {
345529,
},
["Nekrotische Flammen"] = {
345532,
},
["Lebensband"] = {
345561,
371908,
},
["[DNT] Equipment VFX Enabler Cover Spell"] = {
345572,
},
["Kopf entfernt"] = {
345579,
345597,
},
["Pyroklastischer Schock"] = {
345594,
},
["Wertlose Hülle"] = {
345596,
},
["Flag Quest (DNT)"] = {
345600,
},
["[DNT] Lucille Untied"] = {
345601,
},
["[DNT] [ASC] - The Blade is Forged"] = {
345602,
345911,
},
["Toss A Seed Aura [ DNT]"] = {
345610,
},
["[DNT] The Jailer's Grasp"] = {
345611,
345612,
},
["Segen des Gleichmuts"] = {
345615,
},
["Kopf genommen"] = {
345619,
},
["Play Arbiter Intro Movie"] = {
345622,
},
["Reue"] = {
345632,
},
["Seelenband: Niya"] = {
345641,
},
["Seelenband: Traumweber"] = {
345643,
},
["Seelenband: Jagdhauptmann Korayn"] = {
345644,
},
["Seelenband: Prinzessin Emeni"] = {
345651,
},
["Seelenband: General Draven"] = {
345652,
372692,
},
["Seelenband: Theotar"] = {
345654,
372694,
},
["[DNT] Crystal Active West (MDE)"] = {
345657,
},
["[DNT] Crystal Active East (MDE)"] = {
345663,
},
["Berührung des Aspiranten"] = {
345666,
},
["[DNT] Snapped"] = {
345670,
},
["Fleischinfusion"] = {
345672,
},
["[DNT] A Mourneblade Born"] = {
345682,
},
["Siegervorteil"] = {
345686,
},
["Example - On Mount Specific"] = {
345692,
},
["Faeschnelligkeit"] = {
345694,
},
["Gefallen getan"] = {
345702,
},
["Vorräte auffüllen"] = {
345703,
418332,
},
["Brandmal der Sühne"] = {
345709,
},
["Kyrianische Schmiedeausrüstung"] = {
345713,
},
["Zum Venthyr werden"] = {
345715,
},
["Kehrt um!"] = {
345717,
345718,
},
["Restrictive Targeting"] = {
345720,
353530,
},
["Gruppe versammelt"] = {
345722,
},
["\"Torghast weiter erkunden\" vorantreiben"] = {
345733,
},
["\"Auf der Suche nach Thrall\" vorantreiben"] = {
345736,
},
["Eins mit den Schatten"] = {
345737,
},
["[DNT] Gurney Visual"] = {
345752,
},
["Provostenpostbeutel"] = {
345757,
},
["[DNT] RTC - SIN"] = {
345759,
},
["Vergoldeter Abakus"] = {
345760,
},
["Eindämmungsprotokoll"] = {
345766,
347925,
},
["Wächter der Fae"] = {
345769,
345771,
},
["Schmuggelware beschlagnahmen"] = {
345996,
345997,
346006,
346096,
},
["[DNT] Summon Memory"] = {
345784,
345785,
},
["Handwerkszeuggürtel"] = {
345786,
},
["[DNT] Ring"] = {
345792,
},
["[DNT] Jaina Teleport"] = {
345813,
},
["[DNT] Jaina Teleport: Thrall"] = {
345816,
},
["[DNT] Jaina Teleport: Mograine"] = {
345817,
},
["[DNT] Jaina Teleport: DK 01"] = {
345818,
},
["[DNT] Jaina Teleport: DK 02"] = {
345819,
},
["[DNT] Stack Counter"] = {
345821,
},
["[DNT] Stack Counter 01"] = {
345822,
},
["[DNT] Stack Counter 02"] = {
345823,
},
["[DNT] Stack Counter 03"] = {
345824,
},
["[DNT] Stack Counter 04"] = {
345825,
},
["[DNT] Prince Renathal - Abandon"] = {
345826,
},
["[DNT] Threat +60% and Pulse 100"] = {
345827,
},
["Prädestination"] = {
345829,
},
["[DNT] Harvester of Wrath - Phase"] = {
345834,
},
["Enchanted Instrument [DNT]"] = {
345839,
345855,
345860,
},
["Fokussierte Raserei"] = {
345862,
1244544,
},
["Sicherheitsvorkehrungen"] = {
345869,
345870,
},
["[DNT] Spawn Note Periodic Controller"] = {
345873,
},
["Todeswelle"] = {
345889,
357871,
},
["Carry Winter Veil Gift [DNT]"] = {
345888,
},
["Theotar - Winter Veil [DNT]"] = {
345890,
},
["[DNT] In Jail"] = {
345891,
},
["Medaillon des Dienstes"] = {
345894,
},
["Jiggles Lieblingsspielzeug"] = {
345907,
345908,
},
["[DNT] Jaina Beam"] = {
345903,
},
["[DNT] Jailer Beam"] = {
345909,
},
["Vesperglocke der Anrufung"] = {
345916,
},
["[DNT] Afterlives: Revendreth"] = {
345913,
},
["Dredger: Hold Paper Airplane [DNT]"] = {
345920,
},
["Fish Head on Invis Stalker [DNT]"] = {
345924,
},
["Plötzliches Anhalten"] = {
345926,
362515,
362516,
},
["[DNT] Player Appearance"] = {
345940,
345948,
345949,
345950,
345952,
345953,
},
["Ping Slime"] = {
345947,
345959,
345960,
},
["Wächst..."] = {
345961,
376876,
},
["[DNT] Interact Cover"] = {
345967,
},
["Quest Tracker Croman"] = {
345969,
},
["Klasse"] = {
345974,
},
["Summon Baby Slime"] = {
345983,
},
["Schleierstofftasche"] = {
345985,
},
["Beutel aus lichtloser Seide"] = {
345986,
},
["Angriffsprotokoll"] = {
345991,
345993,
345994,
345995,
},
["Armierte Sicherheit"] = {
345992,
346195,
346201,
348274,
348366,
348731,
},
["Inaktiv machen"] = {
345999,
1317846,
},
["[DNT] Test Cooldowns"] = {
346005,
},
["Pakttutorials überspringen"] = {
346015,
346016,
346017,
346018,
},
["Pläne: Schattenschreckrüstung"] = {
346019,
},
["Vorlagen: Schattenschreckschmuck"] = {
346020,
},
["Muster: Knochenschmetternde Rüstung"] = {
346021,
},
["Muster: Umbralederrüstung"] = {
346022,
},
["Muster: Gramschleierrüstung"] = {
346023,
},
["Play Spotlight Bunny Legion Backup [DNT]"] = {
346024,
},
["Learn Spell - Cosmetic - Caster Only (DNT)"] = {
346025,
},
["Korb der Fülle"] = {
346026,
},
["Capture Players (DNT)"] = {
346031,
},
["Re-apply Aura (DNT)"] = {
346033,
346203,
},
["Schlösser aufbrechen"] = {
346047,
},
["Schlundgeschmiedete Waffen"] = {
346048,
346049,
346050,
346051,
346053,
346054,
346056,
},
["Chiffrierte Sicherheit"] = {
346058,
},
["[DNT] Sleep State"] = {
346062,
346063,
},
["Cosmetic Anima Chest"] = {
346064,
},
["Indikator für aktives Portal"] = {
346065,
1242879,
},
["Indikator für orangenes Zielportal"] = {
346066,
},
["[DNT] Egg Spawn"] = {
346067,
},
["Indikator für gelbes Zielportal"] = {
346068,
},
["Indikator für grünes Zielportal"] = {
346069,
},
["Indikator für blaues Zielportal"] = {
346070,
},
["Indikator für violettes Zielportal"] = {
346071,
},
["Aktives Portal anzeigen"] = {
346072,
},
["Indikator für orangenes Zielportal anzeigen"] = {
346073,
},
["Indikator für gelbes Zielportal anzeigen"] = {
346074,
},
["Indikator für grünes Zielportal anzeigen"] = {
346075,
},
["Indikator für blaues Zielportal anzeigen"] = {
346077,
},
["Indikator für violettes Zielportal anzeigen"] = {
346078,
},
["[DNT] Summon Devourer"] = {
346079,
},
["[DNT] Reverse Cast"] = {
346081,
449505,
},
["Show Red Portal Area Trigger"] = {
346082,
},
["Show Orange Portal Area Trigger"] = {
346083,
},
["Show Yellow Portal Area Trigger"] = {
346085,
},
["Show Green Portal Area Trigger"] = {
346086,
},
["Show Blue Portal Area Trigger"] = {
346087,
},
["Show Purple Portal Area Trigger"] = {
346088,
},
["Rüstung der Herrschaft"] = {
346095,
},
["Festlicher Globgrog"] = {
346098,
},
["Area Trigger Friction Test"] = {
346099,
},
["Festliche Devos"] = {
346100,
},
["Festlicher Denathrius"] = {
346101,
},
["Festlicher Rat des Blutes"] = {
346102,
346110,
},
["Windwalker Monk Two-Hand Adjustment"] = {
346104,
},
["Trennendes Unheil"] = {
346105,
346106,
346265,
346266,
346267,
350549,
},
["Play Spotlight Bunny Stab World Backup [DNT]"] = {
346108,
},
["Gesichtsumarmung"] = {
346109,
},
["Schattenwirken, passiver Dienereffekt"] = {
346112,
},
["Play Spotlight Bunny BFA Backup [DNT]"] = {
346114,
},
["Scherende Schwünge"] = {
346116,
346876,
346877,
},
["Leereneingeweide"] = {
346117,
},
["[DNT] Force Cast"] = {
346118,
},
["[DNT] Summon Mite"] = {
346119,
},
["Schleimschlange"] = {
346141,
},
["Festliche Corrus"] = {
346144,
},
["Festlicher Fäulnissprecher"] = {
346146,
},
["Festlicher Langzweig"] = {
346147,
},
["Festlicher Zelgar"] = {
346148,
},
["Festlicher Thonar"] = {
346149,
},
["Festlicher Skoldus"] = {
346153,
},
["Missile, Then Ride"] = {
346155,
},
["Festliche Seelenmasse"] = {
346156,
},
["Festlicher Kosarus"] = {
346158,
},
["Festlicher Mallear"] = {
346159,
},
["Festlicher Wächter"] = {
346161,
},
["Festliche Hüter des Todes"] = {
346162,
},
["Festlicher Wächter der Seelen"] = {
346163,
},
["Festlicher Binder Baritas"] = {
346164,
},
["History of Corruption [DNT]"] = {
346166,
},
["On the Hunt (DNT)"] = {
346174,
},
["Festlicher Synod"] = {
346175,
},
["Verschleppt"] = {
346882,
1307160,
},
["Festlicher Kromwell"] = {
346178,
},
["Verschleppen"] = {
346180,
346892,
1307153,
1307155,
},
["[DNT] PoA Boss Tracker"] = {
346183,
346190,
},
["Personal Phase (DNT)"] = {
346185,
352741,
},
["Target (DNT)"] = {
346187,
},
["Clear Stun (DNT)"] = {
346194,
},
["Clear Personal Phase (DNT)"] = {
346196,
},
["Cover (DNT)"] = {
346197,
},
["Wall (DNT)"] = {
346198,
358338,
},
["Tutorial verlassen"] = {
346199,
346200,
453420,
453430,
},
["Absorbing (DNT)"] = {
346206,
346207,
346211,
372189,
},
["Lösungsmittel vorantreiben"] = {
346213,
},
["Sanktumsreservoir aktivieren"] = {
346214,
},
["Player Is Near Sanctum Reservoir [DNT]"] = {
346215,
},
["Zugang zu Torghast: Die Gewundenen Korridore"] = {
346217,
},
["Blaue Lichtbasis"] = {
346218,
},
["Gelbe Lichtbasis"] = {
346220,
},
["Rote Lichtbasis"] = {
346222,
},
["Verdichtetes Leid"] = {
346224,
346225,
},
["Schwelende Stygia"] = {
346227,
346229,
},
["Shutoff Valve"] = {
346231,
},
["Expressversand"] = {
346232,
346233,
346355,
346356,
346357,
1285160,
},
["Portal Area Trigger Visual"] = {
346234,
},
["Area Trigger Movement Controller"] = {
346235,
},
["Broker Teleport In (DNT)"] = {
346238,
},
["Unberechenbare Benommenheit"] = {
346239,
346376,
},
["Animaheilung"] = {
346241,
},
["Entschlossenheit brechen"] = {
1228438,
1228439,
},
["[DNT] Archon Invis Aura"] = {
346249,
},
["Create Crypt Key [DNT]"] = {
346254,
},
["Junges streicheln"] = {
346258,
},
["Mut streicheln"] = {
346259,
},
["[DNT] Immunity Aura"] = {
346261,
346262,
347181,
},
["Dunklere Natur"] = {
346263,
347837,
},
["Display (DNT)"] = {
346271,
346272,
346273,
347351,
347522,
},
["Dummy (DNT)"] = {
346274,
346275,
},
["Eindämmungskugel"] = {
346277,
346281,
346282,
346290,
363148,
363155,
},
["Mawrat Strike (DNT)"] = {
346283,
346284,
},
["Gefährliche Flüssigkeiten"] = {
346286,
},
["Postsendung: Gefährliche Flüssigkeiten"] = {
346287,
},
["Postsendung"] = {
346288,
346292,
346381,
346382,
},
["Rundschreiben"] = {
346293,
346294,
346741,
346742,
347346,
},
["Schließkassette"] = {
346299,
346300,
346302,
},
["Heftiger Aufruhr"] = {
346314,
347537,
},
["[DNT] Credit: Monument Built"] = {
346306,
},
["Fleisch knabbern"] = {
346307,
355392,
},
["[DNT] Credit: Ebon Runeblade"] = {
346309,
},
["Seele versorgen"] = {
346310,
},
["Devourer Feed (Flying)"] = {
346313,
},
["Laterne der Kraft"] = {
346315,
346319,
},
["[DNT] Shadowlands - Sound Squisher - VO"] = {
346316,
},
["Seelenhaufen"] = {
346317,
},
["Umschlingende Falle"] = {
346320,
346325,
},
["Mittlergeschenk"] = {
346326,
},
["Mittler befreien"] = {
346327,
},
["Trap Protection"] = {
346328,
},
["Vergossene Flüssigkeiten"] = {
346763,
},
["[DNT] Trap Trigger"] = {
346331,
},
["Scheusalsschwarm"] = {
346332,
346394,
},
["[DNT] Animate Trap"] = {
346333,
},
["Open Cage (DNT)"] = {
346334,
},
["[DNT]  Rope"] = {
346335,
346337,
346341,
},
["Nörgelnd"] = {
346338,
},
["Desintegrationswelle"] = {
346339,
},
["Unbändige Wildheit"] = {
391709,
391710,
1296898,
},
["UI: Angry [DNT]"] = {
346342,
},
["Beschweren"] = {
346344,
},
["Play RTC: Activate Adventures"] = {
346345,
346580,
346582,
346633,
},
["Quiekender Schwall"] = {
346347,
346360,
},
["Rattenkugel"] = {
346349,
},
["Sinseeker Soak Visual"] = {
346352,
346353,
346354,
},
["Barrage - 0.25 Seconds - (STM)"] = {
346358,
},
["Broker Barrage (DNT)"] = {
346359,
},
["Entkräftigt"] = {
346361,
1221402,
},
["Broker Teleport Out  (DNT)"] = {
346366,
},
["Cast: EmoteTalk or EmotePoint [DNT]"] = {
346368,
},
["[DNT] Summon Mites"] = {
346378,
366314,
},
["Felskieferbeschützer"] = {
346379,
},
["[DNT] Visitor Aura"] = {
346383,
},
["Animaentzugsgeschoss"] = {
346384,
},
["Vanishing (DNT)"] = {
346391,
},
["Dubioser Handel"] = {
346392,
},
["Re-Direct (DNT)"] = {
346393,
},
["Scenario Trigger Area"] = {
346397,
},
["Return to the Mortal Realm [DNT]"] = {
346398,
346399,
},
["Pickup Package Area Trigger"] = {
346401,
},
["Ride Vehicle Aura"] = {
346402,
},
["Instabile Waren"] = {
346403,
346947,
347248,
356374,
369133,
369134,
1257733,
},
["Paket werfen"] = {
346404,
369138,
},
["Package Jump Charge"] = {
346405,
346406,
369140,
369141,
},
["Pet Whirlwind/Sleep/MountSpecial"] = {
346407,
},
["Wilder Strom"] = {
346410,
},
["[DNT] Package Ignore Gravity"] = {
346412,
},
["Dunkler Handel"] = {
346415,
},
["Handel abgeschlossen"] = {
346416,
},
["Make Active"] = {
346417,
},
["Paket zugestellt"] = {
346420,
},
["Erzwungener Kampf"] = {
346425,
},
["Warnung zu 'Teuflische Waffen'"] = {
346426,
},
["Warnung zu Todesschemen"] = {
346430,
},
["Ausmerzende Klingen"] = {
346431,
346433,
},
["Tank Threat Modifier"] = {
346434,
},
["[DNT] Verify Code"] = {
346435,
},
["[DNT] Left Rein"] = {
346440,
356664,
375629,
381596,
382567,
1235626,
},
["[DNT] Right Rein"] = {
346441,
356665,
375628,
1235628,
},
["Schlachtzugswarnung für Urtz"] = {
346443,
346445,
346448,
},
["Todesseher beschwören"] = {
346451,
},
["Schlachtzugswarnung für Drolkrad"] = {
346452,
},
["Weiß"] = {
346454,
},
["Active Mirror [DNT]"] = {
346456,
},
["Gletscherzorn"] = {
346459,
346525,
352999,
362566,
},
["[DNT] Emergency Mirror"] = {
346461,
},
["Schlachtzugswarnung für Devmorta"] = {
346464,
},
["Schlachtzugswarnung für Ti'or"] = {
346465,
},
["Verdächtige Aktivitäten"] = {
346470,
},
["Eingabeverarbeitung"] = {
346471,
},
["Play RTC: Activate Anima Conductor"] = {
346472,
346595,
346641,
346645,
},
["[DNT] Code Display"] = {
346474,
346475,
346476,
346477,
346478,
},
["Ruf der Gepeinigten"] = {
346485,
},
["[DNT] Boss Spawn"] = {
346491,
346493,
346494,
352653,
},
["Spektraler Flügelschutz"] = {
346495,
},
["Himmelskette"] = {
346496,
346546,
346552,
347226,
347230,
},
["Play RTC: Activate Path of Ascension"] = {
346498,
},
["Play RTC: Activate Teleportation Network"] = {
346501,
346568,
346583,
},
["Geplünderte Seele"] = {
346507,
},
["Paketprügel"] = {
346509,
},
["[DNT] Solution Display"] = {
346515,
346516,
346517,
346518,
346519,
346535,
346553,
346555,
346556,
346557,
},
["Mit Kruor bedeckt"] = {
346520,
},
["Mit Eiter bedeckt"] = {
346521,
},
["Gefrorene Zerstörung"] = {
348744,
356958,
},
["Sieg von Remornia"] = {
346533,
},
["Ping Soul"] = {
346536,
},
["AICast: Start Escort [DNT]"] = {
346550,
},
["Escort: Aura Applied [DNT]"] = {
346560,
},
["Waffe überziehen"] = {
346564,
},
["Gestohlene Erkenntnis"] = {
346565,
346566,
},
["Verankerte Himmelskette"] = {
346569,
},
["Erfahrungsanpassung"] = {
346571,
},
["[DNT] Credit: Listen to Bolvar"] = {
346573,
},
["Anchored Check (DNT)"] = {
346577,
},
["Chain Immune (DNT)"] = {
346581,
},
["Schleimkatzenfortbewegungsmittel"] = {
346587,
354528,
},
["Play RTC: Activate Abomination Factory"] = {
346601,
},
["Buch tragen"] = {
346606,
385229,
},
["Soul Ward State (DNT)"] = {
346609,
},
["Phasenschröpfer"] = {
346615,
},
["Geschröpfte Qual"] = {
346616,
346626,
},
["Flugpunkt lehren: Düstere Wehr"] = {
346617,
},
["Flugpunkt lehren: Flüchtlingslager"] = {
346618,
},
["Flugpunkt lehren: Dunkelhafen"] = {
346620,
},
["[DNT] Credit: Siphoner Full"] = {
346621,
},
["Unersättliches Knabbern"] = {
346624,
},
["Leere Seele"] = {
346625,
},
["Schemenhund wütend machen"] = {
346627,
},
["Strafender Stoß"] = {
346629,
354857,
},
["Kyrianerflugpunktwissen"] = {
346635,
},
["Venthyrflugpunktwissen"] = {
346636,
},
["Nekrolordflugpunktwissen"] = {
346637,
},
["Nachtfaeflugpunktwissen"] = {
346638,
},
["Play RTC: Activate Ember Court"] = {
346640,
},
["Play RTC: Activate Teleport Network"] = {
346646,
346647,
},
["Play RTC: Activate Queen's Conservatory"] = {
346648,
},
["[DNT] Fox Ping"] = {
346650,
},
["Stolze Eruption"] = {
346655,
},
["Stygisches Bombardement"] = {
346659,
346662,
346689,
346691,
},
["Handwerk: Handwerkszeuggürtel"] = {
346666,
},
["Handwerk: Amulett der Zwietracht"] = {
346667,
},
["Handwerk: Amulett des Fokus"] = {
346668,
},
["Handwerk: Amulett der Schnelligkeit"] = {
346669,
},
["Handwerk: Himmlische Erfrischung"] = {
346670,
},
["Handwerk: Vergoldeter Abakus"] = {
346671,
},
["Handwerk: Medaillon des Dienstes"] = {
346672,
},
["Handwerk: Phiole des Gleichmuts"] = {
346673,
},
["Handwerk: Ring des Schutzes"] = {
346674,
},
["Handwerk: Himmelsschreitergleiter"] = {
346675,
},
["Handwerk: Geistgeschmiedete Aegis"] = {
346676,
},
["Handwerk: Provostpostbeutel"] = {
346677,
},
["Handwerk: Vesperglocke der Anrufung"] = {
346678,
},
["Handwerk: Phiole voll Lichfrost"] = {
346679,
},
["Handwerk: Fußpolster des Herolds"] = {
346680,
},
["Seelenstacheln"] = {
346681,
346705,
346762,
346775,
346776,
346777,
346778,
},
["Soul Spikes Damage Listener"] = {
346682,
},
["Duellantenriposte"] = {
346690,
},
["Pflichtbewussten Diener rufen"] = {
346692,
346695,
346696,
},
["Glockenspiel herstellen"] = {
346699,
},
["Emotereaktion"] = {
346700,
},
["Sündenstein beschwören"] = {
346702,
},
["Sühne des Entführers"] = {
346707,
},
["Sühne des Entweihers"] = {
346708,
},
["Sühne des Verräters"] = {
346710,
},
["Sühne des Entehrten"] = {
346711,
},
["Sühne des Rachsüchtigen"] = {
346712,
347284,
347288,
},
["Sühne des Tyrannen"] = {
346713,
},
["Sühne der Archivare"] = {
346714,
},
["Sühne des Verschwörers"] = {
346715,
},
["Sühne des Räubers"] = {
346716,
},
["Sühne des Aufgestiegenen"] = {
346717,
},
["Serenade"] = {
365072,
},
["Gebetsbereich"] = {
346720,
},
["Ping Alexandros"] = {
346721,
},
["Stygische Infektion"] = {
1294993,
1295022,
1295080,
1299950,
},
["Effekte von Garrosh"] = {
346726,
},
["Repair Bell [DNT]"] = {
346729,
346873,
346894,
346896,
346898,
346900,
346902,
346904,
346906,
346908,
},
["Himmelsketten"] = {
346733,
},
["Klappernder Biss"] = {
346737,
},
["Permanentes Totstellen (Dunkle Blutlache und Fliegen, keine Animation)"] = {
346738,
},
["Bell Duration [DNT]"] = {
346739,
},
["[DNT] Stanikos Aura"] = {
346743,
},
["Debug (DNT)"] = {
346744,
},
["Lauer"] = {
346747,
},
["Verfällt"] = {
346750,
375942,
376140,
378060,
383173,
383358,
},
["Schemensabber"] = {
346754,
},
["Ve'rayn Summon (DNT)"] = {
346756,
346757,
},
["Ping Ve'rayn (DNT)"] = {
346759,
},
["Gain Conduit Energy [DNT]"] = {
346760,
356732,
},
["Krönender Schlag"] = {
346761,
},
["Sterilisierungszyklus"] = {
346766,
366826,
},
["Plötzliche Entführung"] = {
346771,
346773,
346779,
346780,
},
["Give Loot (DNT)"] = {
346774,
},
["Forschung horten"] = {
346781,
347019,
},
["Sündensteinkurier"] = {
346782,
},
["Schlüssel zu den Gruften"] = {
346783,
},
["[DNT] Check Achievements"] = {
346787,
},
["Auge des Kerkermeisters: Geflügelte Entführer"] = {
346789,
},
["Sündenberührte Klinge"] = {
346790,
346792,
346793,
346794,
},
["Channeling"] = {
346804,
346806,
346815,
},
["Zerfetzendes Gebrüll"] = {
346807,
355256,
1307109,
},
["Sinstone Chest Looted [DNT]"] = {
346816,
},
["[DNT] Tormented"] = {
346817,
346855,
},
["Jagdgründe"] = {
346820,
},
["Maw Dissolve In"] = {
346821,
},
["Exitusschlag"] = {
346822,
},
["Wütendes Spalten"] = {
346823,
},
["Teleport & Despawn"] = {
346825,
},
["[DNT] Achievement Tracking"] = {
346837,
346838,
346839,
346865,
},
["Talisman des bestimmten Trotzes"] = {
346850,
},
["[DNT] Power Phase: 2"] = {
346851,
},
["[DNT] Power Phase: 3"] = {
346852,
},
["[DNT] Ping Soul"] = {
346858,
},
["Open (DNT)"] = {
346860,
},
["Geflügelte Entführung"] = {
346880,
346881,
},
["Zwei linke Füße"] = {
346891,
346912,
346932,
},
["Ring Bell [DNT]"] = {
346910,
346911,
},
["Endloses Geflüster"] = {
346914,
},
["Zorn des Kastellans"] = {
346933,
346934,
346935,
},
["Health Check (DNT)"] = {
346936,
},
["Verzerrter Schmerz"] = {
346937,
346939,
},
["Kiefer halten"] = {
346941,
},
["Buttons (DNT)"] = {
346943,
},
["Postsendung: Instabile Waren"] = {
346946,
},
["Aktive Portalsteuerung"] = {
346948,
},
["Armbrust erschaffen"] = {
346951,
},
["Läuterung durch Feuer"] = {
346957,
346964,
347036,
348359,
348360,
359415,
},
["Heranreifender Splitter"] = {
346958,
},
["Postanweisung"] = {
346962,
346966,
346967,
},
["Cosmetic (DNT)"] = {
346963,
346965,
},
["[DNT] Summon Vault Defender"] = {
346971,
},
["Kettenbrief"] = {
346979,
346981,
346984,
347025,
347071,
},
["Ermächtigte Verteidigung"] = {
346980,
},
["Zermalmte Rüstung"] = {
346986,
374642,
},
["[DNT] Glimmerflies"] = {
346988,
},
["Hochtechnisierte Verlagerung"] = {
346994,
},
["[DNT] Bron Eject Launch to Point"] = {
346997,
347259,
},
["Aussicht halten"] = {
346998,
},
["Give Conjured Refreshment [DNT]"] = {
347001,
347002,
347003,
347005,
347006,
347007,
347009,
347010,
347011,
347012,
},
["Konstruktfähigkeit"] = {
347013,
},
["Titanische Dekonversion"] = {
347028,
},
["Enger vernähen"] = {
347024,
},
["[DNT] Wave Tracking Aura"] = {
347026,
358821,
358822,
},
["[DNT] To the Moon"] = {
347027,
},
["Kettenbrief V2"] = {
347029,
347030,
347031,
347041,
347114,
347513,
},
["[DNT] Hide North Widget"] = {
347038,
},
["[DNT] Hide South Widget"] = {
347039,
},
["[DNT] Mysteries of Death - Complete"] = {
347040,
},
["Kettenbriefwirbel"] = {
347043,
},
["[DNT] Jen's Test Trigger"] = {
347056,
},
["[DNT] Cleanup on Abandon"] = {
347061,
},
["[DNT] Mikanikos Vehicle Self Targetted"] = {
347063,
},
["[DNT] Bron Vent VFX"] = {
347067,
},
["Stygische Runenwandlung"] = {
347073,
},
["Wort des Rückrufs"] = {
347086,
350687,
352763,
352764,
},
["Titanenschmettern"] = {
347094,
395301,
},
["Stygische Detonation"] = {
347095,
347096,
},
["Sicherheitsschild"] = {
347097,
},
["Rockjaw Protector Summon (DNT)"] = {
347098,
},
["Ossiumschrecken angreifen"] = {
347127,
},
["Hüllenbrecher"] = {
347128,
426741,
},
["Exposure - Right"] = {
347134,
},
["Exposure - Top"] = {
347135,
},
["Exposure - Left"] = {
347136,
},
["Exposure - Bottom"] = {
347137,
},
["Exposure - Top Right"] = {
347138,
},
["Exposure - Top Left"] = {
347139,
},
["Exposure - Bottom Left"] = {
347140,
},
["Exposure - Bottom Right"] = {
347141,
},
["Elendsleitung"] = {
347147,
347186,
},
["Dreiertechnik"] = {
347152,
348706,
348707,
352343,
1245751,
1245756,
},
["Hakenhieb"] = {
347151,
348058,
353595,
353596,
},
["Tosende Sturmbö"] = {
347156,
347157,
},
["Konstruiertes Brüllen"] = {
347161,
},
["Winde der Unendlichkeit"] = {
347162,
347382,
347383,
347398,
},
["Kill Credit: Mawrat"] = {
347170,
},
["Heard Covenant Flavor Callout"] = {
347171,
},
["Bastionsflasche werfen"] = {
347172,
},
["Extrazuckriges Fischfestmahl"] = {
347174,
347177,
},
["Festtagssingen"] = {
347183,
1290303,
1331099,
},
["[DNT] Animation Aura"] = {
347187,
347188,
347189,
},
["Festtagsgeschenk"] = {
347190,
347192,
},
["Festtagsfreude verbreiten"] = {
347191,
},
["Schutz des Ältesten"] = {
347195,
},
["Theotars endlose Rosen"] = {
347197,
347198,
},
["Drag Geode (DNT)"] = {
347199,
347200,
},
["Romantische Kerzen"] = {
347201,
},
["Romantische Beleuchtung"] = {
347202,
},
["Theotars verlockendes Duftwasser"] = {
347203,
},
["Theotars verlockendes Parfüm"] = {
347204,
},
["Von Gewalt getrieben"] = {
347213,
347214,
383103,
383104,
},
["Flankenschritt"] = {
347225,
351225,
},
["test - ljs"] = {
347229,
},
["Stygische Leere"] = {
347246,
347247,
},
["Activate Object - Open"] = {
347252,
},
["Activate Object - Close"] = {
347253,
},
["Party Hat [DNT]"] = {
347257,
347258,
},
["Afterimage Cosmetics"] = {
347262,
},
["Quest Launch: BFA (DNT)"] = {
347264,
},
["Exclusion [DNT]"] = {
347267,
},
["Verlagerer"] = {
347268,
347272,
347275,
347276,
347300,
347301,
347302,
347303,
347309,
347310,
347311,
347312,
347426,
347729,
347730,
347731,
347732,
347803,
347804,
347805,
347806,
347821,
347823,
347824,
347825,
347838,
347994,
347996,
348261,
348262,
358783,
1245210,
},
["Ketten der Ewigkeit"] = {
347269,
347554,
347556,
350280,
354173,
},
["9.0 Oribos - Azeroth Visitors - Thassarian and Koltira - RA"] = {
347270,
},
["[DNT] Convo: Withering Presence Aggro"] = {
347278,
},
["[DNT] Convo: Withering Presence Mid-Fight"] = {
347279,
},
["[DNT] Cancel Convo: Icecrown Intro"] = {
347287,
},
["Permanentes Totstellen (Blutlache)"] = {
347289,
},
["Flüchtige Seele"] = {
347290,
},
["Echo der Vergessenheit"] = {
347291,
352997,
357621,
362568,
},
["Phylactery Death Cosmetic"] = {
347293,
347505,
},
["Blick des Kerkermeisters"] = {
347369,
347939,
348313,
348314,
352342,
352344,
352346,
353630,
353636,
},
["Dance Area Trigger"] = {
347376,
},
["Grapple Point"] = {
347379,
},
["[DNT] Energy Coloration"] = {
347380,
},
["Limbus"] = {
347384,
},
["Verlagerer platzieren"] = {
347392,
1245377,
1246898,
},
["Verlagerer werfen"] = {
347396,
347397,
347997,
},
["Aufwühlung"] = {
347404,
356310,
356314,
},
["[DNT] Dionae Defeated"] = {
347406,
},
["Dimensionales Abgleiten"] = {
347773,
},
["Random Package Visual (Thunderfury)"] = {
347415,
},
["Summon Hand Pet (DNT)"] = {
347420,
},
["Tödliche See"] = {
347422,
347423,
354497,
},
["Sichere Rückkehr zur Küste"] = {
347430,
347431,
},
["[DNT] Summon Blocker"] = {
347453,
},
["Generische Gottheit"] = {
347456,
},
["Auge des Kerkermeisters: Nicht Stufe 5"] = {
347459,
},
["Shuri"] = {
1245580,
},
["Gegenstandsstufe für ungewertetes PvP"] = {
347492,
347503,
356141,
356142,
},
["Skelett tot"] = {
347502,
},
["The Final Pieces - Quest Kill Credit (DNT)"] = {
347506,
},
["Diener wiederbeleben"] = {
347507,
},
["Besonders opulentes Dunkelmond-Festmahl"] = {
347508,
347511,
},
["Heckenschützensalve"] = {
347516,
},
["Random Package Visual (Ardenweald)"] = {
347530,
},
["Random Package Visual (Bastion)"] = {
347531,
},
["Random Package Visual (Maldraxxus)"] = {
347532,
},
["Random Package Visual (Venthyr)"] = {
347533,
},
["Random Package Visual (Gold)"] = {
347534,
},
["Random Package Visual (Weapons)"] = {
347535,
},
["Flugüberprüfung"] = {
347540,
347547,
},
["Cancel Fade (DNT)"] = {
347541,
},
["Boss Death [DNT]"] = {
347542,
},
["Boss Despawn [DNT]"] = {
347543,
},
["End Wave 1 [DNT]"] = {
347544,
},
["End Wave 2 [DNT]"] = {
347545,
},
["Start Wave 1 [DNT]"] = {
347546,
},
["Waldläuferschuss"] = {
347548,
1236622,
},
["Start Trail [DNT]"] = {
347557,
377816,
},
["Waldläuferin (Bogen)"] = {
347560,
},
["Sprigganisieren"] = {
347565,
347573,
},
["[DNT] Delayed Credit: Calcis Escort"] = {
347574,
},
["[DNT] Credit: Calcis Escort"] = {
347575,
},
["[DNT] Bron Aggro Aura"] = {
347593,
},
["[DNT] Bron Immune CC Aura"] = {
347595,
},
["Von der Kutsche überfahren"] = {
347598,
358841,
},
["Sylvanas"] = {
347608,
348143,
349938,
350903,
350904,
350905,
350906,
350943,
351863,
351890,
351928,
352206,
352845,
353687,
354968,
354970,
355073,
355347,
355348,
355369,
355488,
355490,
355537,
356562,
356848,
356849,
356850,
356902,
357041,
357097,
357098,
357101,
357104,
357105,
357722,
357723,
357724,
357725,
357734,
357758,
357762,
357765,
357766,
357887,
358485,
358550,
358586,
358794,
358806,
358815,
358816,
358817,
358844,
358985,
359062,
359429,
359430,
359431,
366539,
400215,
421832,
},
["[DNT] Mikanikos Aura Transfer"] = {
347612,
},
["Schnellklinge"] = {
347623,
347744,
347780,
355830,
355831,
355832,
355833,
},
["[DNT] Dummy Do Nothing"] = {
347624,
},
["Energieklinge"] = {
347632,
},
["Energiestern"] = {
347635,
},
["Burning Impact (Audio Only) [DNT]"] = {
347640,
347641,
347642,
347643,
},
["Phalynx beschwören"] = {
347644,
},
["Seed of the Abyss"] = {
347648,
},
["Oribos - Portal Between Floors - UP - West"] = {
347651,
},
["Oribos - Portal Between Floors - UP - East"] = {
347659,
},
["Schattendolch"] = {
467741,
},
["Hungernder Nebel"] = {
347679,
347683,
347712,
347715,
347733,
347740,
347747,
347755,
352987,
353058,
354080,
354087,
354093,
356064,
},
["Nekrotische Wache"] = {
347674,
},
["[DNT] Maw VFX Test Controller"] = {
347689,
},
["[DNT] Maw VFX Test"] = {
347691,
347692,
347693,
347695,
347697,
347699,
},
["General Dravens Macht"] = {
347698,
347700,
},
["Create Backpack"] = {
347701,
},
["Verlagerer zurückrufen"] = {
347705,
347706,
347708,
347998,
},
["Kill Credit: Security Selected [DNT]"] = {
347707,
},
["Kill Credit: Refreshment Selected [DNT]"] = {
347709,
},
["Kill Credit: Entertainment Selected [DNT]"] = {
347710,
},
["Kill Credit: Decoration Selected [DNT]"] = {
347711,
},
["Brieföffner"] = {
347716,
},
["Spaltungskern"] = {
347717,
},
["Kassir: +10 Bonus Happiness [DNT]"] = {
347722,
},
["Rennhuhn"] = {
347727,
347728,
347743,
},
["Portal Dissolve Out"] = {
347734,
358807,
},
["Paket öffnen"] = {
347738,
},
["Music (DNT)"] = {
347753,
347890,
347892,
},
["[DNT] Hit Stalkers"] = {
347770,
},
["Expresszone"] = {
347772,
},
["Hand des Kerkermeisters"] = {
347795,
353618,
},
["Hakenpfeil"] = {
347807,
},
["Feuerkammphönix"] = {
347813,
},
["Postschuss"] = {
347814,
347822,
},
["Aschener Katalysator"] = {
347819,
390370,
390371,
},
["Ziellinie"] = {
347830,
1285729,
},
["Verlangsamte Zeit"] = {
347850,
358791,
},
["[DNT] 9.0 Shadowlands - Steward Song Controller - RTPC Aura"] = {
347853,
},
["[DNT] Credit: Cauldron Escort"] = {
347856,
347857,
},
["[DNT] Flash"] = {
347863,
},
["Immun."] = {
347865,
},
["[DNT] Crowd Meter"] = {
347900,
},
["Postwurfsendung"] = {
347902,
347903,
},
["Runecarver RTC - Breaking Free - Broadcast (DNT)"] = {
347911,
},
["Dummy Package Missile"] = {
347922,
},
["Cosmetic Letter Spit"] = {
347931,
347932,
},
["Spy Reveal Enabled"] = {
347937,
},
["Zerschmettertes Paket werfen"] = {
347938,
347942,
},
["Post zerstören"] = {
347956,
347959,
},
["Rotierende Körperrüstung"] = {
347992,
353422,
365745,
},
["Warlord Lt Safety Aura"] = {
347987,
},
["Turm Zehn"] = {
347988,
347990,
347991,
352787,
354172,
},
["Kriegsfürst stürmt gegen Tür"] = {
347995,
},
["Sprach vor Kurzem"] = {
348000,
},
["Ping Random Unique Customer"] = {
348002,
},
["Poststempel"] = {
348008,
},
["Waldläuferin (Dolch)"] = {
348010,
},
["Sack halten"] = {
348015,
},
["Cosmetic Ground Sit/UseStanding Breakable - RZN"] = {
348016,
},
["Zornig"] = {
348022,
1266326,
},
["[DNT] Switch Seats"] = {
348030,
398956,
398957,
},
["Push Loot"] = {
348047,
},
["Augenblitz"] = {
348070,
348737,
348981,
351141,
},
["VO Aura"] = {
348057,
},
["Verzerrtes Samophlang"] = {
348059,
},
["Beschleunigte Zeit"] = {
348062,
348171,
},
["Körperlose mystische Hände"] = {
348068,
348073,
356919,
},
["Nach Spielzeug & Haustieren suchen"] = {
348066,
},
["Seelenfraktur"] = {
358611,
358613,
358616,
},
["Angriffslanze"] = {
348074,
},
["Network Maintenance [DNT]"] = {
348079,
},
["[DNT] Dummy Spell"] = {
348086,
1236316,
1237358,
1240495,
1240536,
1287361,
1294128,
1294129,
1294247,
},
["Eye of the Jailer: Add Points"] = {
348090,
},
["Erde anrufen"] = {
355064,
},
["Animaturm"] = {
348101,
348104,
348110,
348111,
348112,
},
["Entzieht Anima..."] = {
348103,
},
["Animaturm A"] = {
348105,
},
["Schlundboni"] = {
348106,
352276,
},
["Animaturm B"] = {
348113,
},
["Animaturm C"] = {
348114,
},
["Animaturm D"] = {
348115,
},
["Schlundboni läutern"] = {
348116,
348120,
},
["Stygischer Auswurf"] = {
348117,
348118,
},
["Kultivierter Gast"] = {
348119,
},
["Neu armieren"] = {
348124,
},
["Reitzauber rechts"] = {
348126,
353415,
},
["Rechts neu armieren"] = {
348127,
},
["Vollständig armiert"] = {
348128,
},
["Body Armor Left Cosmetic"] = {
348129,
353423,
},
["Heilige Glocke des Ausbilders"] = {
348138,
},
["[DNT] Leap Of Faith Cooldown Reset"] = {
348142,
},
["Jeremys Szene mit Text"] = {
348144,
},
["Aufreißen"] = {
348145,
353519,
443921,
451378,
1233984,
1266190,
},
["Bansheegestalt"] = {
350564,
352690,
353224,
359361,
},
["Eis kanalisieren"] = {
355060,
},
["[DNT] Launch 8.3 Breadcrumb Quest"] = {
348158,
},
["Gehärtete Zeit"] = {
348173,
348174,
348695,
},
["Privates Gespräch starten"] = {
348184,
348185,
348188,
},
["Persönliche Phase"] = {
348194,
},
["POI Information 001"] = {
348200,
},
["POI Information 002"] = {
348202,
},
["POI Information 003"] = {
348204,
},
["POI Information 004"] = {
348205,
},
["POI Information 005"] = {
348206,
},
["POI Information 006"] = {
348207,
},
["POI Information 007"] = {
348208,
},
["POI Information 008"] = {
348209,
},
["POI Information 009"] = {
348210,
},
["POI Information 010"] = {
348211,
},
["POI Information 011"] = {
348212,
},
["POI Information 012"] = {
348213,
},
["POI Information 013"] = {
348214,
},
["POI Information 014"] = {
348215,
},
["POI Information 015"] = {
348216,
},
["POI Information 016"] = {
348217,
},
["POI Information 017"] = {
348218,
},
["POI Information 018"] = {
348219,
},
["POI Information 019"] = {
348220,
},
["POI Information 020"] = {
348221,
},
["[DNT] Passenger Protection Aura"] = {
348223,
},
["Safety"] = {
348227,
},
["Conversation (DNT)"] = {
348237,
348238,
348239,
348240,
351988,
372695,
373289,
394756,
1287506,
1287713,
1287918,
1292167,
1292168,
1292176,
1292181,
1292183,
1292186,
},
["Chromie Time Ejection"] = {
348248,
},
["Rasterinitialisierung"] = {
348253,
},
["Auf Stacheln"] = {
348256,
348257,
},
["Spike Floor Precast Anim"] = {
348258,
},
["Spike Floor Cast Anim"] = {
348259,
},
["Stachelpirscher aktivieren"] = {
348260,
},
["[DNT] Leap Into Battle"] = {
348269,
},
["Zielvernichtung"] = {
348273,
348384,
},
["Armieren"] = {
348276,
},
["Boni läutern"] = {
348287,
348288,
},
["Schlundbonus"] = {
348289,
},
["Großer Turm"] = {
348291,
},
["Kleiner Turm"] = {
348292,
},
["[DNT] Boundary Fallback"] = {
348294,
},
["[DNT] Boundary Crowd Shove"] = {
348295,
},
["[DNT] Crowd Checker"] = {
348296,
},
["Waldläuferschlag"] = {
348299,
},
["Stachelfallenwelle"] = {
348301,
},
["[DNT] Drumset EAB"] = {
348308,
},
["Stachelmuster 1: Alternierendes Schachbrett"] = {
348316,
},
["Wakeru"] = {
348326,
348333,
},
["Regentanz!"] = {
348330,
1214135,
1214453,
1214454,
1214455,
},
["Regenüberbrückung"] = {
348332,
},
["[DNT] Energy Regen"] = {
348336,
},
["Stachelmuster 2: Kollabierendes Quadrat"] = {
348351,
},
["[DNT] Spike Balls Area Trigger"] = {
348354,
},
["Eindämmungszellenboden"] = {
348358,
},
["Stacheliger Ball"] = {
348363,
350806,
350872,
},
["Jeremy's Test Path Spell"] = {
348368,
},
["Jeremy's Test Taxi Path Visual Start"] = {
348369,
},
["Jeremy's Test Taxi Path Visual End"] = {
348370,
},
["[DNT] Hit Notes"] = {
348375,
},
["[DNT] Despawn Timer"] = {
348376,
},
["[DNT] Hold Aura"] = {
348377,
},
["Verteidigungsmatrixgeschosse"] = {
348381,
},
["Stachelrempler"] = {
348390,
},
["Soul Shard Cosmetic"] = {
348395,
362421,
},
["Azerite Aura Removal"] = {
348396,
},
["[DNT] Check Stage Positions"] = {
348397,
359438,
},
["[DNT] Exit Instance"] = {
348404,
348405,
},
["Schlüssel der Augen"] = {
348408,
},
["Legendäres Handwerk"] = {
348409,
},
["Erinnerung an N'Zoth"] = {
348416,
},
["Durchdringendes Geheul"] = {
445207,
},
["Abbild kopieren"] = {
348429,
348430,
362419,
362420,
},
["[DNT] Orange Rune Pick Up"] = {
348435,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["[DNT] Yellow Rune Pick Up"] = {
348452,
},
["[DNT] Green Rune Pick Up"] = {
348453,
},
["[DNT] Blue Rune Pick Up"] = {
348454,
},
["[DNT] Purple Rune Pick Up"] = {
348455,
},
["Flammengrifffalle"] = {
348456,
348460,
348461,
359261,
359487,
},
["Tachyonsprung links"] = {
348457,
},
["Tachyonsprung rechts"] = {
348458,
},
["Seelenmine"] = {
348462,
359110,
359111,
},
["Ve'naris Anhaltender Schleier"] = {
348466,
},
["Capture Target Area Trigger"] = {
348469,
},
["Regelmäßige Bewegungskraft"] = {
348470,
348471,
350147,
350148,
350149,
350150,
},
["Wachsamer Verteidiger"] = {
348472,
},
["Griff der Qual"] = {
350151,
},
["Stachelige Verdammnis"] = {
348475,
},
["Idle Anim Replacement"] = {
348480,
1240591,
},
["Gekerbter Axtkopf"] = {
348482,
},
["Angelaufenes Medaillon"] = {
348483,
348484,
348485,
},
["Pulverfasswurf"] = {
348501,
348502,
},
["Schallender Hammer"] = {
348508,
348513,
356317,
359035,
},
["[DNT] Green Verification Aura"] = {
348509,
},
["[DNT] Yellow Verification Aura"] = {
348510,
},
["[DNT] Orange Verification Aura"] = {
348514,
},
["[DNT] Blue Verification Aura"] = {
348515,
},
["[DNT] Purple Verification Aura"] = {
348516,
},
["[DNT] Bypass Channel Orange"] = {
348521,
},
["[DNT] Bypass Channel Yellow"] = {
348522,
},
["[DNT] Bypass Channel Green"] = {
348525,
},
["[DNT] Bypass Channel Blue"] = {
348526,
},
["[DNT] Bypass Channel Purple"] = {
348527,
},
["[DNT] Titan Console Display"] = {
348544,
},
["[DNT] Break Free"] = {
348549,
},
["[DNT] Guitar EAB"] = {
348552,
},
["[DNT] Interact with Instrument"] = {
348553,
},
["Override Energy Bar Color (Grey)"] = {
348555,
},
["Getränk werfen"] = {
348566,
},
["Jazzig"] = {
348567,
350319,
},
["Seelenschmettern"] = {
348578,
348579,
356035,
389985,
1242284,
},
["Stacheln aktivieren"] = {
348583,
},
["Kill Credit: Soulbind with Dreamweaver"] = {
348589,
},
["Kill Credit: Soulbind with Korayn"] = {
348590,
},
["Stachelmustervermittler"] = {
348598,
355110,
355527,
355531,
355532,
359193,
},
["Zwergensprung"] = {
348601,
},
["Animafäulnis"] = {
348743,
},
["[DNT] Bron Driver Record Aura"] = {
348624,
},
["Teleblinzeln"] = {
348625,
},
["Visual (DNT)"] = {
348630,
},
["Stygia entziehen"] = {
348713,
348714,
},
["Hereinbrechende Dunkelheit"] = {
348648,
348649,
1246584,
},
["Seelensplitter aufheben"] = {
348652,
},
["Zum Sockel springen"] = {
348664,
},
["Intermission Spike Trap On Enter (DEPRECATED)"] = {
348665,
},
["Test Spewl"] = {
348715,
},
["[DNT] Ride Strafe Vehicle"] = {
348719,
349020,
},
["[DNT] Cancel Tribute Tracking Aura"] = {
348720,
},
["Cosmetic Arm Left"] = {
348728,
},
["Cosmetic Arm Right"] = {
348729,
},
["Cosmetic Arms Both"] = {
348730,
},
["Push Torment Chamber: Thrall"] = {
348732,
},
["Broker Curator MoveForce Reduction [DNT]"] = {
348741,
},
["Cosmetic Spawn Spell"] = {
348781,
359107,
},
["Phylakterium betreten"] = {
348785,
352190,
354539,
},
["Wutenergieleiste"] = {
348786,
},
["Phylakterium"] = {
348787,
348790,
352199,
},
["Kantarisches Protoschloss"] = {
348792,
365840,
366107,
},
["Phylakterium verlassen"] = {
348794,
351923,
351924,
352194,
354591,
},
["Verdunkelter Hagel"] = {
348798,
},
["Stygischer Dunkelschild"] = {
348805,
},
["Open Window: Tuskarr Foundation [DNT]"] = {
348849,
},
["Choice: Fishing Raft (Tuskarr) [DNT]"] = {
348850,
},
["Choice: Dummy [DNT]"] = {
348851,
},
["Angelfloß der Tuskarr"] = {
348852,
348854,
},
["Summon: Fishing Raft [DNT]"] = {
348853,
},
["Herbe Robbenmilch"] = {
348855,
},
["Ahnenräucherwerk"] = {
348857,
},
["Schlafangeln"] = {
348858,
},
["Fishing Raft (Construction) [DNT]"] = {
348860,
},
["Site: Foundation (Tuskarr) [DNT]"] = {
348861,
},
["Summon: Platform (Tuskarr) [DNT]"] = {
348862,
},
["Summon: Banner (Tuskarr) [DNT]"] = {
348863,
},
["Summon: Spell Focus (Tuskarr) [DNT]"] = {
348864,
},
["Summon: Fish Rack (Tuskarr) [DNT]"] = {
348866,
},
["Nekrotische Kohäsion"] = {
348873,
348880,
348883,
348886,
348887,
348889,
348890,
},
["Medien"] = {
348869,
},
["Knockback All Nearby (Construction Site Spawn) [DNT]"] = {
348884,
},
["Mit extremem Scharfschützengewehr heranzoomen"] = {
348893,
},
["Extremes Scharfschützengewehr"] = {
348894,
348914,
348918,
348922,
348937,
348938,
348939,
348941,
348945,
348950,
348956,
348973,
},
["Summon: Fishing Pole (Tuskarr) [DNT]"] = {
348895,
},
["Summon: Small Basket (Tuskarr) [DNT]"] = {
348897,
},
["Summon: Large Basket (Tuskarr) [DNT]"] = {
348898,
},
["Summon: Tacklebox (Tuskarr) [DNT]"] = {
348899,
},
["Fishing Raft (Built) [DNT]"] = {
348901,
},
["Construction Done: Ping [DNT]"] = {
348902,
},
["Gramchitin"] = {
348904,
},
["Summon: Fishing Raft (Interact) [DNT]"] = {
348913,
},
["Summon: Tuskarr Fisher [DNT]"] = {
348917,
348920,
},
["Summon: Foreman (Tuskarr) [DNT]"] = {
348924,
},
["Summon: Fish Lamppost (Tuskarr) [DNT]"] = {
348927,
},
["Raft Launch [DNT]"] = {
348932,
},
["Periodic: On Water Check [DNT]"] = {
348934,
},
["Remove: 2 Infused Rubies [DNT]"] = {
348935,
},
["Mit extremem Scharfschützengewehr herauszoomen"] = {
348936,
348946,
},
["Extreme Scope Rifle (Visual Effect)"] = {
348954,
},
["Intro Phase 1 Conversation"] = {
348960,
},
["Kettensplittergranate"] = {
348963,
},
["Teufelsspinnernest"] = {
348964,
},
["Kettensplitterexplosion"] = {
348965,
348966,
348967,
348968,
},
["Immune"] = {
348970,
},
["Unheilvoller Nebel"] = {
348971,
},
["Teleport zu den Hallen der Sühne -> SÜDEN"] = {
348975,
},
["Teleport zu den Hallen der Sühne -> NORDEN"] = {
348976,
},
["Fesseln des Kriegstreibers"] = {
348985,
350415,
},
["Fessel des Kriegstreibers"] = {
348986,
348987,
348988,
348989,
348990,
350485,
350778,
350927,
351133,
352769,
353197,
353198,
358842,
},
["Confirm [DNT]"] = {
348991,
348993,
348994,
348995,
348996,
348997,
348998,
348999,
349000,
349001,
},
["Confirmation Check [DNT]"] = {
359566,
},
["[DNT] Energy Timer"] = {
349004,
},
["Bieten"] = {
349015,
},
["[DNT] Vehicle Check"] = {
349016,
349018,
},
["Gebot abgeben"] = {
349017,
},
["Gebot zurückziehen"] = {
349019,
},
["Summon: Choice Interact (Tuskarr) [DNT]"] = {
349023,
},
["Summon: Construction Interact (Tuskarr) [DNT]"] = {
349024,
},
["Summon: Vignette (Fishing Raft) [DNT]"] = {
349025,
},
["Gitarrenriff"] = {
349026,
},
["Titanischer Todesblick"] = {
349030,
349031,
349035,
352811,
352812,
352814,
352826,
},
["Objective: Collect Wood [DNT]"] = {
349032,
},
["Objective: Collect Rope [DNT]"] = {
349033,
},
["Objective: Collect Fishing Gear [DNT]"] = {
349034,
},
["Summon: Wood Pile (Tuskarr) [DNT]"] = {
349036,
},
["Summon: Rope (Tuskarr) [DNT]"] = {
349037,
},
["Summon: Fishing Gear (Tuskarr) [DNT]"] = {
349038,
},
["Check: Wood Pile (Tuskarr) [DNT]"] = {
349040,
},
["Check: Rope (Tuskarr) [DNT]"] = {
349041,
},
["Check: Fishing Gear (Tuskarr) [DNT]"] = {
349042,
},
["Free Conduit Energy [DNT]"] = {
349043,
},
["Baustellenschlepper"] = {
349044,
},
["Controller: Gathering [DNT]"] = {
349045,
},
["[DNT] Listened to Briefing"] = {
349052,
},
["Mechanischen Drachen beschwören"] = {
349062,
349078,
},
["[DNT] Portal Opened"] = {
349075,
},
["Portal nach Tristessa"] = {
349076,
},
["Nullifizierungsgranate"] = {
349087,
},
["Energiekäfig"] = {
349091,
357150,
357832,
},
["Darkmoon Dance Competition - Play Scene - Normal Difficulty"] = {
349094,
},
["Summon: Lord Renard[DNT]"] = {
349097,
},
["Echo der Schattenlande"] = {
349102,
},
["Ententanz"] = {
349103,
349633,
},
["Turbodreher"] = {
349104,
349635,
},
["Siegesfaust"] = {
349105,
349636,
},
["Piekfeine Menschenverkleidung"] = {
349107,
365767,
},
["Rückzieher"] = {
349108,
},
["Gather: Check Materials [DNT]"] = {
349112,
},
["Teleport!"] = {
349116,
366105,
},
["Gather: Turn In Materials [DNT]"] = {
349126,
},
["Mechanischer Drache, Sinkflug"] = {
349128,
349227,
349491,
},
["Mechanischer Drache, Steigflug"] = {
349129,
349224,
349489,
},
["Strahlender Blitz"] = {
349141,
},
["Seil tragen"] = {
349144,
},
["Angelausrüstung tragen"] = {
349148,
},
["Fürst Renards Gefolge"] = {
349151,
349252,
},
["Summon: Lord Renard [DNT]"] = {
349153,
},
["Mechanischer Drache"] = {
349155,
},
["Mechanical Dragon - Climb Trigger"] = {
349165,
},
["Mechanical Dragon - Volume1 - Main"] = {
349173,
},
["Mechanical Dragon - Path X-2"] = {
349174,
},
["Mechanical Dragon - Upper to Mid Via Offramp"] = {
349175,
},
["Blutiger Segen"] = {
349176,
},
["[DNT] Southeast Arrival"] = {
349182,
},
["[DNT] Southwest Arrival"] = {
349183,
},
["[DNT] North Arrival"] = {
349188,
},
["Remove Disguise Allowed [DNT]"] = {
349245,
},
["Cancel All Auras [DNT]"] = {
349251,
},
["Disguise and Summon (dnt)"] = {
349254,
},
["Mechanical Dragon - Volume2"] = {
349255,
},
["Summon: Lady Renata [DNT]"] = {
349256,
},
["Mechanical Dragon - Path 2-3"] = {
349257,
},
["Phase 2 Intro Conversation"] = {
349268,
},
["Ranseur werfen"] = {
349270,
},
["Ranseur bereit"] = {
349271,
},
["Ranseur bereitmachen"] = {
349273,
},
["Phase 2 Robot Activation Conversation"] = {
349280,
},
["Construction Done: Remove Auras [DNT]"] = {
349281,
},
["Whistlewind Monitor [DNT]"] = {
349282,
349348,
},
["Whistlewind Hook [DNT]"] = {
349291,
349303,
349329,
},
["Amalgam des Zorns beschwören"] = {
349294,
},
["Windpfeifhaken"] = {
349378,
349430,
349462,
},
["Visuals: Carrying Rope [DNT]"] = {
349304,
},
["Visuals: Carrying Wood [DNT]"] = {
349312,
},
["Visuals: Carrying Fishing Gear [DNT]"] = {
349314,
},
["Windstromhaken"] = {
349315,
},
["Schnurrbart verpassen!"] = {
349322,
349323,
349352,
349353,
349369,
349371,
349524,
349525,
349526,
366478,
366515,
366527,
},
["Edge of Annihilation Weapon Cosmetic"] = {
349333,
},
["Objective: Kill Attackers [DNT]"] = {
349334,
},
["Objective: Kill Boss [DNT]"] = {
349335,
},
["Controller: Defend [DNT]"] = {
349336,
},
["Baustellenwache"] = {
349338,
},
["Ring der Entschlossenheit"] = {
349342,
349343,
},
["[DNT] Ring of Determination - Down"] = {
349349,
},
["[DNT] Ring of Determination - Up"] = {
349350,
},
["[DNT] Entered Ring"] = {
349357,
},
["Glockenschub"] = {
349396,
349453,
},
["Verderbnistransformation"] = {
349405,
},
["Herrschaftsketten"] = {
349451,
},
["Check: Wave Attackers (Tuskarr) [DNT]"] = {
349421,
},
["Summon: Murloc (Melee) [DNT]"] = {
349423,
},
["Summon: Murloc (Caster) [DNT]"] = {
349424,
},
["Check: Boss (Tuskarr) [DNT]"] = {
349427,
},
["Summon: Murloc King [DNT]"] = {
349433,
},
["[DNT] Race Won"] = {
349442,
368176,
},
["Cancel Alleria Moustache override [DNT]"] = {
349454,
},
["Cancel Bird Moustache Override [DNT]"] = {
349455,
},
["[DNT] Race Started"] = {
349460,
},
["Salandria beschwören"] = {
349465,
},
["Salandria ausbilden"] = {
349466,
},
["Ping Vandellor"] = {
349468,
},
["Ping Salandria"] = {
349476,
},
["Finsteres Läuten"] = {
349477,
349481,
},
["Maßlose Fresssucht"] = {
349496,
349629,
},
["Windkugel"] = {
349503,
},
["Credit: Valley of Heroes 01 [dnt]"] = {
349509,
},
["Credit: Valley of Heroes 00 [dnt]"] = {
349511,
},
["Credit: Valley of Heroes 02 [dnt]"] = {
349513,
},
["Credit: Valley of Heroes 03 [dnt]"] = {
349514,
},
["Objective: Stomp Pests [DNT]"] = {
349516,
},
["Baustellenausrotter"] = {
349517,
},
["Controller: Stomp [DNT]"] = {
349518,
},
["Check: Pests (Tuskarr) [DNT]"] = {
349519,
},
["Summon: Rat [DNT]"] = {
349520,
},
["Summon: Snail [DNT]"] = {
349521,
},
["Ungeziefer zerstampfen"] = {
349527,
349528,
},
["Cancel turalyon Moustache override [DNT]"] = {
349529,
},
["Ungeziefer wegtreten"] = {
349530,
349531,
},
["Site: Foundation (Gnoll Monster) [DNT]"] = {
349541,
},
["Choice: Cages (Gnoll Monster) [DNT]"] = {
349543,
},
["Cages (Construction) [DNT]"] = {
349545,
},
["Cages (Built) [DNT]"] = {
349546,
},
["Summon:  Platform (Gnoll) [DNT]"] = {
349548,
},
["[DNT] Brew 1"] = {
349549,
},
["[DNT] Ranseur Discussion"] = {
349550,
},
["Scanner halten"] = {
349552,
},
["[DNT] Brew 2"] = {
349554,
},
["[DNT] Brew 3"] = {
349555,
},
["Schubdüsen des mechanischen Drachen"] = {
349557,
349668,
},
["[DNT] Brew 4"] = {
349558,
},
["[DNT] Brew 5"] = {
349559,
},
["Aegis des Schutzes"] = {
349562,
372298,
403654,
},
["Auf Streitross aufsitzen"] = {
349567,
},
["Mechanical Dragon - Upper to Mid - Dive"] = {
349583,
},
["Mechanical Dragon - Upper To Mid - Dive"] = {
349592,
},
["Mechanical Dragon - Path 1-1b Cut Right"] = {
349596,
},
["Mechanical Dragon - Volume1 - Cut Right"] = {
349608,
},
["[DNT] Push Engraver"] = {
349611,
},
["Credit: General Hammond [dnt]"] = {
349622,
},
["Winthorpe Windpfeife"] = {
349631,
349649,
},
["Gefräßiger Verzehr"] = {
349637,
},
["Griff des Hungers"] = {
349653,
349658,
},
["Azeritschuss des mechanischen Drachen"] = {
349665,
349673,
349732,
349742,
349758,
},
["[DNT] Final Strike"] = {
349670,
},
["[DNT] Ping Thurgaden"] = {
349676,
},
["Summon: Gnoll Foreman [DNT]"] = {
349749,
},
["Summon: Construction Table (Gnoll Monster) [DNT]"] = {
349751,
},
["Summon: Cage (Gnoll) [DNT]"] = {
349752,
},
["Summon: Banner (Gnoll) [DNT]"] = {
349756,
},
["Summon: Barrel (Gnoll) [DNT]"] = {
349763,
},
["Summon: Crate (Gnoll) [DNT]"] = {
349764,
},
["Summon: Bag (Gnoll) [DNT]"] = {
349765,
},
["Summon: Awning (Gnoll) [DNT]"] = {
349766,
},
["Objective: Workers [DNT]"] = {
349768,
},
["Controller: Workers (Monster) [DNT]"] = {
349769,
},
["Check: Gnoll Worker (Monster) [DNT]"] = {
349770,
},
["Saxofonsolo"] = {
349771,
},
["[DNT] Vocal EAB"] = {
349772,
},
["[DNT] Trumpet EAB"] = {
349788,
},
["Trompetengleiten"] = {
349789,
},
["Einschätzungsbericht"] = {
349793,
},
["Großer Verzehr"] = {
349797,
349798,
349800,
349803,
349808,
},
["[DNT] Spawn Dissolve + Bats"] = {
349809,
},
["Test Item Creation"] = {
349812,
},
["Zenturionenteil"] = {
349820,
349828,
349833,
},
["Konstruktteil"] = {
349821,
349822,
349825,
349829,
349830,
349831,
349832,
349834,
349835,
349837,
349838,
353764,
},
["[DNT] Note spawning"] = {
349827,
},
["Boost 2.0 [Hunter] - Grant Generic Hunter Pet"] = {
349836,
},
["Energiebarrierenmatrix"] = {
349839,
349841,
349913,
349930,
},
["Foreman Killed: Ping [DNT]"] = {
349842,
},
["Nekrotischer Ansturm"] = {
349845,
1296213,
1296229,
1296230,
1296387,
1296436,
},
["Überladenen Zenturianer steuern"] = {
349846,
},
["Überladenen Zenturio beschwören"] = {
349847,
349849,
},
["Summoned Necrotic Bulwark - Abandon Vehicle"] = {
349848,
},
["Benutzeroberfläche für nekrotisches Bollwerk beschwören"] = {
349851,
},
["Animablüte"] = {
349852,
},
["Strahlender Aufstieg"] = {
349853,
},
["Gugel der Beeinflussung"] = {
349859,
},
["Stygiadelirium"] = {
349864,
},
["Seelen aufrechterhalten"] = {
349870,
349871,
},
["Stygiatensor"] = {
349872,
},
["[DNT] Rampart Loc 1"] = {
349875,
},
["[DNT] Rampart Loc 2"] = {
349876,
},
["Schmerzkegel A"] = {
349879,
},
["Schmerzkegel B"] = {
349880,
},
["Schmerzkegel C"] = {
349881,
},
["Schmerzkegel D"] = {
349882,
},
["[DNT] Rampart Loc 3"] = {
349883,
},
["Schmerzkegelauswähler"] = {
349888,
},
["[DNT] No Parry"] = {
349892,
},
["[DNT] Client A - Perdition Hold"] = {
349894,
349903,
},
["[DNT] Client B - Perdition Hold"] = {
349896,
349904,
},
["[DNT] Client C - Perdition Hold"] = {
349899,
349905,
},
["[DNT] Client D - Perdition Hold"] = {
349901,
},
["Runenversetzung"] = {
349906,
},
["Kugel der Qual"] = {
349908,
349909,
350676,
},
["Kette des Hüters"] = {
349910,
349920,
},
["[DNT] Uther Vehicle"] = {
349914,
},
["Verwitterter Runenstein"] = {
349916,
349917,
351074,
},
["Test Sound - Broker Music Short Activate B [DNT]"] = {
349925,
},
["Test Sound - Broker Music Hero Aura [DNT]"] = {
349926,
},
["Stygiadämpfung"] = {
349931,
350884,
},
["Geißelungsprotokoll"] = {
349934,
349940,
349942,
},
["Play IGC: Bastion"] = {
349936,
349937,
349946,
},
["Thoriumhaarnadel"] = {
349944,
349996,
},
["Cancel Aura - Bastion"] = {
349945,
},
["[DNT] Battle of Ardenweald Completed"] = {
349947,
},
["[DNT] Summon Shackler"] = {
349957,
349958,
349959,
349963,
349964,
},
["Zerekrissschuss"] = {
349975,
349990,
350014,
350130,
357186,
},
["Zerrende Ketten"] = {
349978,
355180,
356009,
358760,
},
["Gequälte Eruptionen"] = {
349985,
352933,
},
["Entlüftungsprotokoll"] = {
349987,
},
["Modifikator 1"] = {
349991,
},
["Modifikator 2"] = {
349992,
},
["Modifikator 3"] = {
349993,
},
["Gegnermodifikator 1"] = {
349994,
},
["Gegnermodifikator 2"] = {
349995,
},
["Ruhm der Himmelsfeste"] = {
350005,
},
["Heruntergezogen"] = {
350006,
350009,
},
["Gargolmars zerschmetterte Hand"] = {
350007,
},
["Agathas ewige Klinge"] = {
350012,
350016,
350017,
350018,
350024,
350027,
350031,
350032,
350700,
355551,
},
["[DNT] Attendant Work"] = {
350029,
},
["Fragmentierte Seele"] = {
353069,
354002,
},
["Arthuras zerschmetternder Blick"] = {
350036,
350038,
350039,
355670,
},
["Freiliegender Animakern"] = {
350037,
},
["Warteschlange für die Hallen der Quarantäne"] = {
350042,
},
["Warteschlange für den Blutigen Abstieg"] = {
350043,
},
["Warteschlange für das Herz der Verderbnis"] = {
350044,
},
["Warteschlange für die Verteidigung von Dazar'alor"] = {
350046,
},
["Warteschlange für den Handel mit dem Tod"] = {
350047,
},
["Warteschlange für Sieg oder Tod"] = {
350048,
},
["Warteschlange für die Schlacht von Dazar'alor"] = {
350049,
},
["Warteschlange für den Fall des Imperiums"] = {
350050,
},
["Warteschlange für die Macht der Allianz"] = {
350051,
},
["Warteschlange für den Tiegel der Stürme"] = {
350052,
},
["Warteschlange für den großen Empfang"] = {
350053,
},
["Warteschlange für die Tiefen der Ergebenen"] = {
350054,
},
["Warteschlange für den Kreis der Sterne"] = {
350055,
},
["Warteschlange für die Vision des Schicksals"] = {
350056,
},
["Warteschlange für die Hallen der Hingabe"] = {
350057,
},
["Warteschlange für das Geschenk des Fleisches"] = {
350058,
},
["Warteschlange für den Wachtraum"] = {
350059,
},
["Uraltes Geröll"] = {
350060,
350061,
350063,
},
["Klinge der Wellenskorn"] = {
350065,
},
["Aradnes stürzender Schlag"] = {
350078,
350081,
350083,
350084,
350085,
350087,
350093,
350674,
355715,
355717,
355722,
355726,
355727,
355728,
},
["Ausgerüstet"] = {
350079,
},
["Wirbelnde Vernichtung"] = {
350086,
350090,
},
["Den Punkt verteidigen"] = {
350088,
350153,
362482,
},
["[DNT] Battle Ring"] = {
350092,
467650,
1236925,
1236929,
},
["[DNT] Battle Ring Attacker Ping"] = {
350094,
1236931,
},
["Explosion der Agonie"] = {
350096,
350691,
},
["Ketten der Verdammnis"] = {
350101,
350102,
},
["Brynjas trauriges Klagelied"] = {
350104,
350107,
350111,
},
["Agent"] = {
350105,
},
["Leidgeplagte Stätte"] = {
350112,
},
["[NYI] Hot Streak"] = {
350115,
},
["Necro Dissolve In"] = {
350114,
1296477,
},
["Schlundrattentöter"] = {
350590,
},
["Seele eines Archons"] = {
350117,
},
["Phantastisch"] = {
350127,
},
["Phantastische Macht"] = {
350128,
},
["Dunkle Technik"] = {
350129,
},
["Siegelring des Leergespensts"] = {
350140,
},
["Leergespenst"] = {
350141,
350142,
358930,
451234,
451235,
455316,
},
["Annhyldes strahlende Aegis"] = {
350154,
350155,
350157,
350158,
355592,
355594,
},
["Position verteidigen"] = {
350156,
350194,
},
["Kutsche des Prinzen beschwören"] = {
350160,
},
["Kutsche des Prinzen"] = {
350161,
353343,
353352,
353359,
},
["Schicksalskonjunktion"] = {
353043,
},
["Torghast XP Display [DNT]"] = {
350170,
},
["Gestohlenes Phantasma"] = {
350177,
350257,
},
["Daschlas mächtiger Einschlag"] = {
350179,
350183,
},
["Phantasma zurückholen"] = {
350182,
359341,
},
["Erinnerung betreten"] = {
350186,
350187,
350192,
},
["Instabiles Phantasma"] = {
350188,
},
["Qualenergieleiste"] = {
350189,
},
["Beschwören: Phantasmadieb"] = {
350190,
350420,
},
["Unendlicher Stoß"] = {
350202,
350205,
},
["Persönlicher Pfeil"] = {
350203,
},
["Wiederholtes Schlitzen"] = {
350206,
358644,
},
["Boshafte Fixierung"] = {
350209,
},
["Pain Cone Previs"] = {
350210,
350214,
350215,
350216,
},
["Pain Cone Pre Vis Missile"] = {
350211,
},
["Gnädig"] = {
350218,
350230,
352819,
353284,
354498,
},
["Phase 2 Trigger"] = {
350221,
350222,
},
["Keine Gnade"] = {
350223,
442612,
442613,
472660,
},
["Ch 3 Notes (DNT)"] = {
350224,
},
["Phase 3 Trigger"] = {
350225,
350226,
},
["Zonengeschoss in den Himmel"] = {
350227,
421646,
421661,
},
["Toggle 20% Pass Notes (DNT)"] = {
350235,
350236,
},
["Überprüfung"] = {
350238,
350271,
350523,
},
["Echo of Pain Cone Previs"] = {
350244,
350245,
350246,
},
["Erschöpfte Teslaspule"] = {
350248,
},
["Runenentferner"] = {
350250,
350251,
350253,
350256,
350258,
350259,
350589,
350593,
350594,
},
["Reiner Elementarkern"] = {
350252,
},
["Gewonnen!"] = {
350254,
},
["Ritual der Ertrunkenen"] = {
350261,
},
["Stapel abbrechen"] = {
350264,
350265,
},
["Schutz des Beschwörers"] = {
350267,
},
["Schlundgebundenentransformation"] = {
350268,
},
["Wilder Schemenhund"] = {
350275,
},
["Gepanzerte Hülle"] = {
350276,
},
["Helgebundenenumwandlung"] = {
350279,
},
["Dauerhafte Rückmeldung"] = {
350282,
},
["[DNT] Attendant Hand Orb"] = {
350285,
},
["Nekrotischer Sprung"] = {
350310,
},
["[DNT] Rampart Loc 4"] = {
350340,
},
["Cancel Vehicle Aura"] = {
350344,
355233,
355235,
},
["Schwingen der Wut"] = {
350374,
352757,
},
["[DNT] Rampart Loc 5"] = {
350376,
},
["Kummervolle Prozession"] = {
350390,
},
["Sichtgeschützt"] = {
350395,
},
["Stygiahandwerk"] = {
350398,
},
["Stygiabarren"] = {
350399,
},
["Übersetzt"] = {
350405,
350406,
},
["Play RTC"] = {
350410,
351659,
351660,
352824,
353843,
359651,
359732,
361291,
361718,
362530,
363699,
364774,
364959,
},
["Höllschrei"] = {
350411,
351946,
357776,
},
["Energieüberprüfung"] = {
350412,
364918,
},
["[DNT] Eye Ping"] = {
350414,
},
["Der abyssische Ritt: Wächteraura für abyssisches Seepferdchen"] = {
350416,
},
["Ambossphase"] = {
350418,
},
["Klinge des Ruins"] = {
350422,
350448,
},
["Schlundratten beschwören"] = {
350431,
},
["Theotars Eierjagd"] = {
350429,
},
["Egg 1: Quest Complete [DNT]"] = {
350435,
},
["Find Huln Credit [DNT]"] = {
350436,
},
["Getrennte Verbindung"] = {
350438,
350538,
1287587,
1292858,
},
["Egg 2: Quest Complete [DNT]"] = {
350439,
},
["Verbunden"] = {
350440,
1239611,
},
["Egg 3: Quest Complete [DNT]"] = {
350442,
},
["Egg 4: Quest Complete [DNT]"] = {
350443,
},
["Cancel 350445"] = {
350446,
},
["Ei-nzigartige Diplomatie"] = {
350451,
},
["Durchbohrende Linse"] = {
350453,
350803,
},
["[DNT] Soul Shader"] = {
350460,
},
["Verwandlung ermächtigen"] = {
350463,
352611,
357008,
},
["Ruf der Val'kyr"] = {
350467,
350744,
351288,
351301,
351304,
355597,
355713,
},
["End Ritual [DNT]"] = {
350471,
},
["Moratorium"] = {
350473,
350481,
},
["[DNT] Hopper Ping"] = {
350474,
},
["[DNT] Blocker Aura"] = {
350476,
464636,
},
["Distanzauslöser"] = {
350477,
},
["Annäherung"] = {
350478,
350526,
350533,
},
["Vektor des Archivars"] = {
350479,
},
["Schlundkanalisierung"] = {
350480,
350696,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Punkte beanspruchen"] = {
350487,
},
["Bedrohungsneutralisierung"] = {
356092,
356098,
356101,
},
["[DNT] Relic Detector"] = {
350500,
},
["Speak with Khaliiq Credi [DNT]"] = {
350501,
},
["Nekrotischer Angriff"] = {
350508,
350509,
350510,
},
["[DNT] Empower Soul"] = {
350512,
},
["Zeitverdopplung"] = {
350517,
358974,
},
["Unerbittliche Qual"] = {
350518,
410511,
},
["Schreckenslordinfiltrator"] = {
350521,
350527,
350531,
351511,
352431,
352432,
352433,
352447,
359943,
364876,
},
["[DNT] Push Horn"] = {
350522,
},
["Zurück an die Front"] = {
350535,
},
["Fragmente des Schicksals"] = {
350550,
356758,
356767,
},
["[DNT] Anim State: Hold"] = {
350543,
},
["Die Nekropole bemannen"] = {
350547,
},
["Bansheetötung"] = {
350552,
},
["Ruf der Ewigkeit"] = {
351213,
353041,
353430,
357116,
357736,
},
["Cosmetic - Sleep (Zzz only) - Small Zs [Break on Movement/Combat]"] = {
350558,
},
["[DNT] Phicks Test Spell"] = {
350565,
},
["[DNT] Conversation Cancel"] = {
350566,
},
["Körperlose Beschwörung"] = {
350571,
},
["Muss gestriegelt werden"] = {
350573,
},
["Wassereimer halten"] = {
350574,
},
["Knochenborger"] = {
350575,
350576,
350577,
},
["Bansheesprung"] = {
350581,
},
["Kleias Schild"] = {
350582,
},
["[DNT] Soul Mirror"] = {
350584,
},
["[DNT] Wooden Explosion"] = {
350585,
},
["Augen der Zerekriss"] = {
350587,
},
["Quest abgeschlossen: Täglich"] = {
350595,
359319,
},
["Beschwören: Fledderflügel"] = {
350599,
350600,
},
["Speak with Vashj Credit [DNT]"] = {
350601,
},
["Ping Flayedwing"] = {
350602,
},
["Brennender Käfig"] = {
350603,
},
["Hoffnungslose Lethargie"] = {
350604,
},
["Gebt Euch zu erkennen, Schreckenslord!"] = {
350609,
},
["Ping to Start RP [dnt]"] = {
350611,
},
["Beschwörung abbrechen: Fledderflügel"] = {
350612,
},
["Schlundgebundene rufen"] = {
350615,
},
["Unsterblich verwundet"] = {
350616,
},
["Schmerzphantom B beschwören"] = {
350622,
},
["Schmerzphantom C beschwören"] = {
350623,
},
["Schmerzphantom D beschwören"] = {
350624,
},
["Theotar - Holidays [DNT]"] = {
350628,
},
["Ganz Ohr"] = {
350630,
},
["Choice: Parasol [DNT]"] = {
350633,
},
["Theotars inspirierender Tee"] = {
350634,
},
["Choice: Why [DNT]"] = {
350635,
},
["Dredger Juggle Torch [DNT]"] = {
350638,
},
["NSC Fackel jonglieren (jongliert)"] = {
350639,
},
["NSC Fackel jonglieren II"] = {
350640,
},
["Reverse Ride Danica (DNT)"] = {
350643,
},
["[DNT] Spawn Visuals"] = {
350645,
368952,
369167,
369253,
1219472,
},
["Brandmal der Qual"] = {
353746,
354293,
},
["Trotz"] = {
351773,
},
["[DNT] Instrument Rack Visuals"] = {
350651,
},
["Gitarrenspieler"] = {
350654,
},
["Trompeter"] = {
350655,
},
["Saxofonist"] = {
350656,
},
["Schlagzeuger"] = {
350657,
},
["Schmerzphantomenergieleiste"] = {
350659,
},
["Auffüllpflichten"] = {
350667,
},
["Aura der Bosheit"] = {
350671,
354439,
354440,
354441,
},
["Energieprüfung für Schmerzphantom (100)"] = {
350673,
},
["Spawn Visual Spell"] = {
350677,
},
["Schreckenslordjagdtrupp"] = {
350683,
},
["Kael'thas beschwören"] = {
350684,
},
["Verzehrbare Seele"] = {
350685,
350686,
350688,
350697,
350699,
},
["Stygiarückstände"] = {
350690,
},
["Baronin Vashj beschwören"] = {
350693,
},
["[DNT] Kill Credit: Ceremony"] = {
350695,
},
["[DNT] Eye Bite Override"] = {
350698,
},
["Archivieren"] = {
350704,
350705,
},
["Dämmerzustand"] = {
350706,
350770,
350948,
351958,
},
["[DNT] Credit: Rare Relic Analyzed"] = {
350707,
},
["Archivarsquests der Phase 2 beginnen"] = {
350709,
},
["Diplomatischer Gesandter"] = {
350714,
},
["Schleimiger Ritt"] = {
350716,
},
["Kevin"] = {
350719,
351050,
},
["Herold von Theotars Flamme"] = {
350722,
},
["Aufsteigende Galle"] = {
350723,
350724,
},
["Schleim reiten"] = {
350725,
350728,
},
["[DNT] Ready Spotlight"] = {
350729,
352137,
},
["[DNT] Start Note Sequence"] = {
350730,
358024,
},
["Hornimprovisation"] = {
350731,
359291,
},
["Beseitigungsmuster"] = {
350735,
},
["Maw Power (Start at 45)  [DNT]"] = {
350739,
},
["Maw Power (Start at 00)  [DNT]"] = {
350740,
},
["Maw Power (Start at 80)  [DNT]"] = {
350741,
},
["Energize (Fills in 45s) [DNT]"] = {
350742,
},
["Energize (Fills in 70s/50s for N and LFR) [DNT]"] = {
350743,
},
["Skyjas Vorstoß"] = {
350745,
},
["Schleimgeschoss"] = {
350749,
350750,
357013,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["Vernichtendes Starren"] = {
350764,
351189,
351413,
351421,
},
["Stärke der Verdammten"] = {
350765,
},
["[DNT] Kill Credit: Kill Objective"] = {
350767,
350895,
354452,
},
["[DNT] Teleport to Bastion"] = {
350768,
354423,
354454,
357688,
},
["Val'kyr schröpfen"] = {
350771,
},
["Send Event: Draka Leaves Loc 1 [DNT]"] = {
350774,
351046,
},
["Rausgeschmissen!"] = {
350775,
},
["[DNT] Instrument Sheath Visuals"] = {
350776,
},
["[DNT] Vehicle Invis - Hide Driver"] = {
350784,
},
["[DNT] Summon"] = {
350789,
350791,
350792,
350793,
350794,
350795,
368517,
368772,
368780,
368782,
368784,
368786,
368872,
368878,
368879,
368880,
369087,
369115,
369120,
369121,
369171,
375098,
375482,
399781,
399794,
399795,
399796,
399981,
406544,
407080,
408765,
408766,
417262,
418772,
419191,
419513,
421587,
425826,
425973,
426005,
431529,
434229,
435649,
435716,
436013,
436025,
437179,
437211,
437213,
437217,
441726,
444447,
456794,
456796,
459660,
463041,
1221333,
1225510,
1227138,
1227139,
1231785,
1250160,
1250410,
1267130,
1268712,
1279053,
1279386,
1279391,
1279393,
1281343,
1281367,
1281369,
1281430,
1287203,
1287218,
1297430,
1297434,
1297436,
1298356,
1298358,
1301828,
},
["[DNT] Vocal Area Trigger Visual"] = {
350790,
},
["Entfesselte Tyrannei"] = {
358843,
},
["Letzte Stunde"] = {
350805,
350811,
350838,
350841,
350843,
},
["Bonusbeute: Verhüllende Essenz"] = {
350818,
},
["Waygate Scene (DNT)"] = {
350821,
},
["Animatische Barriere"] = {
350824,
350825,
},
["Todesverbindung"] = {
350828,
351143,
354772,
},
["Körperlose Seele"] = {
350829,
354015,
354042,
},
["Start Stitching [DNT]"] = {
350833,
},
["Stitching [DNT]"] = {
350834,
350863,
350864,
350887,
350888,
357838,
},
["Echos des Schmerzes"] = {
350835,
357733,
},
["Decrement Aura Stack [DNT]"] = {
350836,
},
["[DNT] Death Plane"] = {
350840,
362386,
366746,
385600,
427195,
427196,
429985,
465059,
1234589,
1325797,
1325803,
},
["[DNT] Kill Credit: Champion Chosen"] = {
350845,
},
["Verwüstungsstrahl"] = {
350846,
358610,
},
["Winslow Schwan beschwören"] = {
350848,
350879,
},
["Fliegenfalle beschwören"] = {
350849,
350883,
},
["Furunkelmeister Yetch beschwören"] = {
350850,
350881,
},
["Kearnen die Klinge beschwören"] = {
350852,
350859,
},
["Schlitzerflosse beschwören"] = {
350853,
350886,
},
["Hyperlichtschock"] = {
350854,
350856,
350860,
351493,
356499,
},
["Schnelldurchlauf"] = {
350855,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Herausforderungstöter"] = {
350871,
350873,
},
["[DNT] Sound Loop Intro"] = {
350878,
},
["Dienertöter"] = {
350880,
350882,
},
["Primus Dissolve In"] = {
350890,
},
["[DNT] Conversation Timing Aura"] = {
350891,
},
["Jagen mit Khaliiq"] = {
350896,
350897,
},
["Animation"] = {
350898,
387730,
1303334,
},
["Verzauberung entziehen"] = {
350900,
},
["Furunkelschlag"] = {
350907,
},
["[DNT] Ghost Timing Aura"] = {
350908,
},
["Balsam für die Seele"] = {
350909,
350911,
356775,
356776,
},
["Instrument stehlen"] = {
350915,
},
["Sicherheitsschmettern"] = {
350916,
359028,
},
["[DNT] Shield Visuals"] = {
350917,
},
["Champion des Todes"] = {
350918,
350930,
},
["Progenitorrelikt"] = {
350920,
354492,
},
["Diebentstehungseffekte"] = {
350925,
},
["Phantasma entziehen"] = {
350928,
},
["Phantasmatischer Schutz"] = {
350931,
},
["Schlundtor"] = {
350933,
354738,
355107,
470258,
472564,
472940,
},
["Entstehungseffekt"] = {
350934,
},
["Gedächtnisausrüstung"] = {
351698,
351699,
351700,
},
["Ve'nari Summon (DNT)"] = {
350937,
350938,
},
["Sitzen und saufen"] = {
350939,
},
["Ve'nari Stealth Gauntlet (DNT)"] = {
350942,
},
["Saufen"] = {
350947,
},
["Korthia Scene (DNT)"] = {
350949,
},
["Ping Ve'nari (DNT)"] = {
350950,
},
["Eye of the Jailer Scene (DNT)"] = {
350953,
},
["Find Clue Credit [DNT]"] = {
350954,
},
["Ve'nari Check for Player Distance (DNT)"] = {
350957,
},
["Stachelmuster 3: Vier Quadranten"] = {
350965,
},
["Stachelmuster 4: Umgekehrt gekreuzt"] = {
350966,
},
["Klagelied des Schreckens"] = {
351043,
},
["Klang des Schmerzes"] = {
351045,
},
["Ersatzschlag"] = {
351047,
},
["Relikte verlagern"] = {
351061,
},
["Aus Szenarien entfernen"] = {
351065,
},
["Regelmäßiger Rückstoß"] = {
351069,
},
["Beschwören: Transportschwinge"] = {
351071,
351072,
},
["Mawsworn Troops (DNT)"] = {
351079,
},
["Beschwören: Kleia"] = {
351083,
351084,
352266,
352267,
},
["[DNT] Teleporter Visual"] = {
351085,
352548,
429341,
},
["Energiefragmentierung"] = {
351098,
},
["Beschwörung abbrechen: Kleia"] = {
351097,
},
["Welle des Todes"] = {
351100,
},
["Phase Transition"] = {
351102,
},
["Shurikenblitz"] = {
351119,
351120,
351121,
},
["[DNT] Vehicle Channel"] = {
351128,
},
["Gunst des Drachen"] = {
351135,
352153,
352166,
352168,
352174,
352485,
352699,
354236,
354237,
354320,
},
["Cutscene Test (DNT)"] = {
351137,
},
["Stachelmuster 5: Säulen in zufälligen Reihen"] = {
351144,
},
["Die Seele einfangen"] = {
351145,
351206,
351209,
351210,
},
["Gemeinsam besser"] = {
472357,
},
["Grobiane rufen"] = {
351150,
},
["[DNT] Impaled by a Spear"] = {
351151,
},
["Ping Kleia"] = {
351152,
352864,
},
["[DNT] Despawn Escort"] = {
351161,
351162,
},
["Erste Kreatur beschwören"] = {
351164,
},
["Zweite Welle starten"] = {
351165,
351183,
351184,
},
["[DNT] Summon Kah-Than"] = {
351166,
351167,
351367,
351368,
},
["[DNT] Dismiss Kah-Than"] = {
351168,
351681,
},
["Speer des wahrhaftigen Herzens"] = {
351169,
351936,
356062,
356553,
},
["Portal Arrive (DNT)"] = {
351171,
357511,
},
["Bolvar Arrives (DNT)"] = {
351177,
},
["Peitschender Schlag"] = {
351178,
351179,
351181,
},
["Peitschende Wunde"] = {
351180,
},
["Stachelmuster 6: Reihen in zufälligen Richtungen"] = {
351186,
},
["[DNT] Deny Aura"] = {
351192,
},
["Ermächtigte Mittlerblitze"] = {
351196,
},
["Käfige anheben"] = {
351203,
},
["Chelraenthüllungsfeier"] = {
351204,
},
["Nal'ragas"] = {
351207,
},
["Chelraenthüllungsfeier aufräumen"] = {
351208,
},
["Sterbendes Leid"] = {
351215,
351994,
},
["Quälende Zugabe"] = {
351216,
351218,
351219,
351220,
351227,
351576,
351577,
351578,
351579,
352304,
352667,
354584,
},
["Odyn Informed Conversation [DNT]"] = {
351224,
},
["Antlitz"] = {
351239,
367996,
368437,
1253995,
1254008,
},
["Aspirant"] = {
351242,
},
["[DNT] Nikolon and Uther are Near"] = {
351246,
},
["Maintain Guardians [DNT]"] = {
351249,
},
["With Moonberry [dnt]"] = {
351250,
},
["With Cudgelface [dnt]"] = {
351251,
},
["[DNT] Kill Ping Kah-Than"] = {
351254,
},
["[DNT] Artifact Ping Kah-Than"] = {
351255,
351256,
351257,
351258,
},
["Horn schmieden"] = {
351260,
},
["Forging Minigame Tracking Aura (DNT)"] = {
351261,
1221244,
1253481,
},
["Forging Minigame Failed (DNT)"] = {
351262,
1221248,
1253084,
},
["Add Flux (DNT)"] = {
351263,
},
["Add Bone Dust (DNT)"] = {
351264,
},
["Add Mead (DNT)"] = {
351265,
},
["Trigger Flux Visual (DNT)"] = {
351266,
1221294,
},
["Trigger Bone Dust Visual (DNT)"] = {
351267,
},
["Trigger Mead Visual (DNT)"] = {
351268,
},
["Remove a Stack of Forging Minigame Tracking Aura (DNT)"] = {
351269,
1221297,
1253170,
},
["Trigger Remove Flux (DNT)"] = {
351270,
},
["Trigger Remove Bone Dust (DNT)"] = {
351271,
},
["Trigger Remove Mead (DNT)"] = {
351272,
},
["Credit - Horn Bindings Placed [DNT]"] = {
351273,
},
["Bind Ilskahorn (DNT)"] = {
351274,
},
["Waren tragen"] = {
351275,
},
["Darkmoon Dance Competition - Play Scene - Pro"] = {
351277,
},
["Darkmoon Dance Competition - Play Scene - Master"] = {
351278,
},
["Schlund"] = {
351279,
352902,
},
["Draka - Spawn Aura"] = {
351280,
},
["Send Event: Dredger Pickup [DNT]"] = {
351282,
},
["PH Leather Glove Cantrip"] = {
351283,
},
["PH Leather Gloves Cantrip"] = {
351284,
},
["Renathals Zorn"] = {
351285,
351693,
},
["Ping Prisoners (DNT)"] = {
351286,
},
["Geschützturm beschwören"] = {
351290,
},
["Sent Game Event to Spawn Clone"] = {
351294,
},
["Schlundsicherer Sonnenschirm"] = {
351295,
},
["Sengende Glut"] = {
351296,
},
["[DNT] Ping Nikolon"] = {
351297,
351302,
},
["[DNT] Permanent Feign Death - Protector"] = {
351299,
},
["Szene: Mal'Ganis Gastauftritt"] = {
351303,
},
["Erste Technik"] = {
351316,
},
["[DNT] Sound Loop Middle"] = {
351309,
},
["[DNT] Sound Loop End"] = {
351310,
},
["Destroying (DNT)"] = {
351311,
},
["[DNT] Kill Credit: Anima Collector"] = {
351313,
},
["[DNT] Set Music to Zero"] = {
351315,
},
["Dragging Attendant (DNT)"] = {
351318,
351321,
},
["[DNT] Cypher: Glyphic (Basic)"] = {
351322,
},
["Permanent Feign Death (Untrackable)"] = {
351325,
},
["Steingeborenenillusion"] = {
351329,
},
["Navrataal beschwören"] = {
351331,
},
["[DNT] Fractal Lore (Small)"] = {
351332,
},
["Navrataal reiten"] = {
351333,
},
["[DNT] Credit: Small Console Activated"] = {
351335,
},
["[DNT] Activate Console: Lore (Small, Random)"] = {
351336,
},
["Die Enttarnung des Schicksalsschreibers"] = {
351344,
},
["Quest Launch - Birds of a Feather [DNT]"] = {
351346,
},
["[DNT] Set Music to One"] = {
351348,
},
["Summon Painphantom"] = {
351349,
351350,
351351,
351774,
351775,
351776,
},
["Transferal (DNT)"] = {
351352,
},
["Carry Fae Lamp [DNT]"] = {
351356,
352453,
},
["[DNT] Generic - Kyrian Ready Omni 50%"] = {
351361,
},
["Neues Spiel"] = {
351370,
1252128,
},
["[DNT] Ping Kah-Than Quest Done"] = {
351373,
},
["[DNT] Nothing Happens"] = {
351374,
},
["[DNT] Fractal Lore (Very Small)"] = {
351375,
},
["Mal von Kaltherz"] = {
351378,
},
["Mal von Skoldus"] = {
351379,
},
["Mal der Frakturkammern"] = {
351382,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Mal der Oberen Ebenen"] = {
351397,
},
["Gesplitterter Stab"] = {
351398,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["Mezzonisches Protoschloss"] = {
351405,
366042,
366106,
},
["Actuate Lever on Staff"] = {
351411,
},
["Teleport to Floor"] = {
351418,
},
["Cosmetic - Attack2HL (Target Parry)"] = {
351443,
},
["Animastromteleporter"] = {
351448,
},
["Riposte der ersten Technik"] = {
351450,
},
["Spiel neu beginnen"] = {
351453,
351478,
351842,
351942,
352349,
},
["Grab [DNT]"] = {
351458,
},
["Maw Dead State (DNT)"] = {
351460,
},
["Steckspiel"] = {
351461,
},
["[DNT] Dominate"] = {
351463,
365010,
},
["Stunned [DNT]"] = {
351464,
},
["Sehr verwirrt"] = {
351465,
},
["Zenturio reiten"] = {
351468,
},
["Schlundaura"] = {
351473,
},
["Zenturioschuss"] = {
351494,
},
["Schreckenslord - Tavian"] = {
351501,
},
["Bubble Spell and Ping Allies"] = {
351515,
},
["Summon Boss Guardian"] = {
351526,
},
["Rose werfen"] = {
351529,
},
["Heirmir Summon (DNT)"] = {
351530,
351532,
},
["Segen der widerstandsfähigen Seele"] = {
351534,
},
["Schwächende Stöße"] = {
351550,
},
["Knopf am Griff drücken"] = {
351558,
},
["Credit - Odyn Informed [DNT]"] = {
351560,
},
["[DNT] Entered Room"] = {
351563,
353838,
},
["Gesplitterter Stab 2"] = {
351566,
},
["Gesplitterter Stab 3"] = {
351568,
},
["Alles ausprobieren!"] = {
351569,
},
["Mondbeeres Trick"] = {
351572,
351688,
351848,
353364,
},
["Schreckenslord - Solivane"] = {
351573,
},
["Schreckenslord - Nadras"] = {
351574,
},
["Encore of Torment Previs"] = {
351584,
351585,
351586,
351587,
},
["Gefäß der Qualen"] = {
351588,
},
["Schmutz"] = {
351589,
351591,
351603,
},
["Ping Heirmir (DNT)"] = {
351590,
351595,
},
["First Anima Trail (DNT)"] = {
351604,
},
["[DNT] Kill Credit: Anima Channeler"] = {
351606,
},
["[DNT] Kill Credit: Anima Gate Controller"] = {
351608,
},
["[DNT] Loaded"] = {
351611,
},
["[DNT] Play Beam Scene"] = {
351614,
},
["[DNT] Summon Devourer Mauler"] = {
351617,
},
["Pfählende Stacheln"] = {
351621,
449038,
449040,
449045,
449047,
449049,
449050,
449051,
449061,
449062,
449064,
449065,
},
["Dracthyrgestalt"] = {
351624,
},
["Leap to Battle (DNT)"] = {
351628,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Waren fallen lassen"] = {
351645,
},
["Hyperlichtnova"] = {
351665,
},
["Primus's Message (DNT)"] = {
351648,
},
["[DNT] Periodic Riding Check"] = {
351656,
},
["Send Event: Move to Hub 2 [DNT]"] = {
351677,
352892,
},
["Glocke heranteleportieren"] = {
351678,
},
["Schicksal herbeirufen"] = {
353044,
},
["[DNT] Stone Gorging"] = {
351691,
351692,
},
["Teleport: Spiegel 1A"] = {
351695,
},
["Händler"] = {
351704,
352124,
},
["[DNT] Summon Bell Loc A"] = {
351707,
},
["Seele halten"] = {
351708,
},
["Teleport: Spiegel 1B"] = {
351709,
},
["[DNT] Summon Bell Loc B"] = {
351710,
},
["[DNT] Summon Bell Loc C"] = {
351711,
},
["Teleport: Spiegel 2A"] = {
351712,
},
["Teleport: Spiegel 2B"] = {
351713,
},
["Teleport: Spiegel 3B"] = {
351714,
},
["Teleport: Spiegel 4B"] = {
351715,
},
["Teleport: Spiegel 3A"] = {
351716,
},
["Leaving Scholar's Den (DNT)"] = {
351718,
},
["Teleport: Spiegel 4A"] = {
351720,
},
["Verstärkt: Unaufhaltsam"] = {
351721,
351722,
351725,
363245,
363246,
},
["Reliktwiederherstellung"] = {
351723,
352332,
356978,
356979,
356980,
356989,
356991,
356992,
356993,
356994,
356996,
356997,
356999,
357000,
357001,
357002,
357005,
357006,
357007,
357009,
357010,
},
["Summon: Anima Wyrm"] = {
351737,
351739,
},
["Turmgladiator"] = {
351738,
},
["Zauberfolge des ermächtigten Mittlers"] = {
351740,
},
["Cancel Summon: Anima Wyrm"] = {
351741,
},
["[DNT] Message to Player"] = {
351742,
355397,
355878,
},
["[DNT] End Fatescribe Phase"] = {
351745,
},
["[DNT] Reveal Abandon"] = {
351746,
},
["Immer Zeit für ein Teekränzchen"] = {
351747,
},
["Das Leben ist nur die Vorspeise"] = {
351748,
},
["Focused Light Beam [DNT]"] = {
351749,
351805,
351806,
351807,
351812,
351813,
351814,
351815,
354241,
},
["Partyaufmerksamkeiten"] = {
351750,
354024,
401048,
401049,
},
["Fluch des Seelenrückstands"] = {
351753,
},
["Matrixsignal"] = {
351754,
},
["Matrix Beacon (DNT)"] = {
351755,
},
["[DNT] Client A - Zovaal's Cauldron"] = {
351756,
351757,
},
["Phase 01"] = {
351763,
351764,
351765,
},
["[DNT] Dreadlord Change"] = {
351772,
},
["[DNT] Quest Accept Ping Kah-Than"] = {
351777,
},
["[DNT] Ready For Ruins"] = {
351778,
354437,
},
["[DNT] Dummy Aura"] = {
351780,
395415,
403197,
410782,
431827,
432619,
436281,
450717,
450722,
450723,
450724,
456443,
458323,
459847,
464690,
464891,
464892,
464898,
464900,
464901,
464902,
464913,
1223575,
1223576,
1223577,
1224516,
1228286,
1233100,
1234715,
1235772,
1235773,
1235774,
1235823,
1240294,
1240467,
1240490,
1240491,
1240492,
1250464,
1250465,
1250466,
1253943,
1300972,
},
["[DNT] Cave Found Ping Kah-Than"] = {
351781,
},
["Portal from Korthia Hub to Ve'nari TEMP(DNT)"] = {
351782,
},
["[DNT] Is Search Complete"] = {
351786,
},
["Transfer Failure (DNT)"] = {
351788,
},
["[DNT] Journal Ping Kah-Than"] = {
351789,
},
["[DNT] Incense Ping Kah-Than"] = {
351790,
},
["[DNT] Ruins Complete Ping Kah-Than"] = {
351791,
},
["Transfersicherheitsprotokoll"] = {
351792,
},
["Credit - Aural Sequencer 1 Placed [DNT]"] = {
351795,
},
["Credit - Aural Sequencer 2 Placed [DNT]"] = {
351796,
},
["Credit - Aural Sequencer 3 Placed [DNT]"] = {
351797,
},
["Feathers Found [DNT]"] = {
351798,
},
["Ping Helya to React (DNT)"] = {
351800,
},
["Maw Power (Give +40 Energy)  [DNT]"] = {
351801,
},
["Übernatürliche Macht"] = {
351809,
},
["Start RTC: Maw Boss Death"] = {
351819,
},
["End RTC: Maw Boss Death [DNT]"] = {
351820,
},
["Blockeraura"] = {
351822,
362592,
362595,
362596,
362597,
368394,
375608,
409869,
418063,
418645,
426614,
432368,
451262,
1216154,
1219454,
1234032,
1271846,
1291420,
},
["Boss Dead [DNT]"] = {
351823,
},
["Animahamsterer"] = {
351828,
351829,
351830,
351831,
353225,
353226,
},
["[DNT] Revealed Ping Fatescribe"] = {
351839,
},
["Hidden FX [DNT]"] = {
351846,
353054,
},
["Ätherische Verschleierung"] = {
351849,
457022,
},
["Dynarattenkrankheit"] = {
351850,
},
["Ethereal Cloak Button [DNT]"] = {
351851,
},
["Hear Plan Credit [DNT]"] = {
351853,
},
["Disguise Obtained Credit [DNT]"] = {
351854,
},
["Cosmetic - Alpha State 0% (while Dead) (MDE)"] = {
351858,
},
["Ausgangsportal des Phylakteriums"] = {
351860,
},
["Nicht bewegen"] = {
351865,
},
["Chaotische Mixturen"] = {
351866,
},
["Schröpfende Stöße"] = {
382258,
},
["Rachsüchtige Zerstörung"] = {
351875,
352292,
},
["Force Cast [DNT]"] = {
351879,
},
["Jump to Caster [DNT]"] = {
351880,
},
["Zorn verfolgen"] = {
351881,
352005,
},
["Entfernung chaotischer Mixturen"] = {
351898,
},
["Seelenflusshuhn"] = {
351899,
352919,
353996,
},
["Gatamatos beschwören"] = {
351900,
351901,
351906,
},
["Andira beschwören"] = {
351902,
},
["Belohnungen"] = {
351903,
},
["In Scenario (DNT)"] = {
351904,
},
["Enter the Phylactery"] = {
351908,
},
["Seele untersuchen"] = {
351909,
351910,
},
["Würdige Seele"] = {
351911,
},
["Appear (DNT)"] = {
351925,
},
["Warm Up Primus Scenario - (STM)"] = {
351929,
},
["[DNT] Periodic Wave Spawn Control Aura"] = {
351930,
},
["Schmerzbringer"] = {
351931,
358270,
},
["Mawsworn Invis (DNT)"] = {
351932,
},
["Interact (Summon Tubbins) [DNT]"] = {
351933,
},
["Summon: Gubbins [DNT]"] = {
351940,
},
["[DNT] In Market Tracking Aura"] = {
351943,
},
["Schiebepuzzle"] = {
351944,
},
["Clue 1 Credit [DNT]"] = {
351947,
},
["Clue 2 Credit [DNT]"] = {
351949,
},
["Clue 3 Credit [DNT]"] = {
351950,
},
["Clue 4 Credit [DNT]"] = {
351951,
},
["Hochwertiges Ziel"] = {
351956,
},
["Streitkolben aufladen"] = {
351959,
},
["Statischer Streitkolben"] = {
358919,
},
["Primus Beam (DNT)"] = {
351963,
},
["Ritual des Hofs der Ernter"] = {
351964,
},
["Jailer Beam (DNT)"] = {
351965,
},
["Unstete Energien"] = {
351971,
351974,
353400,
453331,
453332,
},
["Schmerzphantom beschwören"] = {
351968,
},
["Bloodlet Tracker - Girs"] = {
351970,
},
["Blut des Rudels"] = {
351977,
},
["Bloodlet Tracker - Frekki"] = {
351980,
},
["Bloodlet Tracker - Hrodvetni"] = {
351981,
},
["Bloodlet Tracker - Vargir"] = {
351982,
},
["Bloodlet Tracker - Vanargun"] = {
351983,
},
["Ankerschuss"] = {
351995,
352345,
},
["Tee servieren"] = {
351996,
},
["Theotars Aszendenztee"] = {
351997,
},
["Medaillon des Zorns"] = {
351999,
356125,
357453,
358534,
},
["[DNT] Client B - Zovaal's Cauldron"] = {
352001,
},
["Überreste A beschwören"] = {
352006,
352007,
352008,
},
["Überreste B beschwören"] = {
352009,
352010,
},
["Überreste C beschwören"] = {
352011,
},
["Überreste D beschwören"] = {
352012,
},
["Gepeinigt"] = {
352014,
1250739,
},
["Seamless Transfer to Scenario (DNT)"] = {
352015,
},
["Seelenpeiniger"] = {
352037,
354165,
},
["Energiekern A aktivieren"] = {
352017,
},
["Lavabeschwörung"] = {
352018,
},
["Sprung zum Sockel endet"] = {
352024,
},
["Unnatürliche Magie"] = {
352027,
352033,
363239,
},
["Cosmetic - Fireball Always misses"] = {
352050,
},
["Nekrotische Woge"] = {
352051,
362778,
},
["Stachelige Bälle"] = {
352052,
358989,
359400,
359495,
},
["Überwachungsprotokoll"] = {
355165,
393816,
},
["Xandria landet"] = {
352056,
},
["Cloud Visual (DNT)"] = {
352064,
},
["Soldaten anspornen"] = {
352068,
352078,
1221759,
1221761,
1221789,
},
["Cancel Active Energy Core Trigger Player"] = {
352071,
},
["Webstuhl der Schicksale"] = {
352075,
352088,
352232,
352235,
352236,
352237,
352243,
352244,
352762,
352765,
353006,
353007,
353015,
353499,
353549,
353576,
353583,
353600,
356513,
356514,
359356,
},
["Aufzug nach oben"] = {
352076,
354967,
356555,
473581,
},
["[DNT] In Combat Ping"] = {
352077,
},
["[DNT] Out of Combat Ping"] = {
352079,
},
["[DNT] Cower Trigger"] = {
352080,
},
["Exit Arena (DNT)"] = {
352087,
},
["Enter Arena (DNT)"] = {
352089,
},
["Marsch der Verlassenen"] = {
352090,
359354,
},
["Geschwader der Kyrianer"] = {
352093,
352111,
},
["Ermächtigung von Torghast"] = {
352101,
},
["Segen der Ahnen"] = {
352105,
352106,
352107,
},
["Massenrückholung"] = {
352112,
},
["Von der Qual befreit"] = {
352113,
352114,
},
["Ermächtigte Beharrlichkeit"] = {
352118,
352577,
352594,
},
["[DNT] Ground Visuals"] = {
352119,
},
["[DNT] Merchant Trade Area Visuals"] = {
352120,
},
["[DNT] Prepurchase Glow"] = {
352121,
},
["[DNT] Player Trade EAB"] = {
352122,
},
["Handwerkswaren"] = {
352123,
},
["Glanzloser Opal"] = {
352125,
},
["Fadenscheiniger Stoff"] = {
352127,
},
["Altbackenes Brot"] = {
352128,
},
["Billige Gewürze"] = {
352129,
},
["Beschädigtes Fläschchen"] = {
352130,
},
["Gesprungener Kriegshammer"] = {
352131,
},
["Abgenutztes Tagebuch"] = {
352132,
},
["Gewöhnliche Trommel"] = {
352133,
},
["Staubiger Schädel"] = {
352134,
},
["Bansheeschrei"] = {
352142,
352143,
},
["Luft ausstoßen"] = {
352157,
352982,
},
["[DNT] Wrapper Phase 2"] = {
352178,
},
["Cosmetic - Sit and Chug (DNT)"] = {
352179,
},
["Flammengeschmiedeter Kern"] = {
352181,
},
["Im Phylakterium"] = {
352191,
},
["[DNT] Teleport to Spires of Ascension"] = {
352193,
},
["Seelenfragment sammeln"] = {
352196,
},
["Portal from Skyhold to Oribos (DNT)"] = {
352197,
},
["[DNT] Cancel Dummy Aura"] = {
352200,
},
["Vollgestopfte Tasche"] = {
352201,
359108,
1244017,
},
["Cancel Carrying Venari Bag (DNT)"] = {
352202,
},
["Asked Ve'nari About Bag (DNT)"] = {
352203,
},
["Quest Launch - Overhearing Here [DNT]"] = {
352204,
},
["Mal'Ganis' Enthüllung"] = {
352207,
},
["Got Newly Forged Horn (DNT)"] = {
352210,
},
["Grässliche Mischung"] = {
352214,
352257,
352258,
352269,
355155,
},
["[DNT] Spirit Transform"] = {
352217,
352218,
352219,
352221,
352222,
358869,
358870,
},
["Primusszenario verlassen"] = {
352224,
},
["Wächterhaltung"] = {
352226,
},
["The Nathrezim - OnAbandon"] = {
352227,
},
["Teeschubkarre"] = {
352294,
},
["Instabile Verdammnis"] = {
352229,
352234,
363249,
},
["Animawyrm"] = {
352245,
352246,
361261,
362921,
362922,
},
["Mal'Ganis' Niederlage"] = {
352253,
354213,
354221,
},
["Beschwören: Marileth"] = {
352254,
352255,
},
["Select Conversation [DNT]"] = {
352256,
369108,
},
["Ritual des Schmerzes"] = {
352262,
352264,
352265,
},
["Ping: Kill Credit [DNT]"] = {
352261,
353950,
},
["Die Steinlegion"] = {
352275,
},
["Move to Front of Primus (DNT)"] = {
352277,
},
["Starken Herzens"] = {
352280,
},
["Bind Val'kyr to Ilskahorn (DNT)"] = {
352281,
},
["Starken Geistes"] = {
352282,
},
["Gubbins' Kampfsonnenschirm"] = {
352285,
},
["Surprised [dnt]"] = {
352286,
},
["Ping Gubbins [DNT]"] = {
352287,
},
["Geschmacksprobe"] = {
352295,
},
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["Gormblutgift"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
},
["Animazapfen"] = {
352315,
},
["Gezeichnete Seele"] = {
352316,
},
["Credit - Ve'nari Consulted About Maw [DNT]"] = {
352324,
},
["Ve'nari Consulted Conversation [DNT]"] = {
352326,
},
["Flammen der Seelenschmiede"] = {
352327,
},
["[DNT] Learn Bananas"] = {
352329,
},
["Unterjocht!"] = {
352335,
},
["TALK TO sTONEWRIGHT cREDITt [DNT]"] = {
352339,
},
["Offensive der Verdammten"] = {
352348,
},
["Hexhalma"] = {
352351,
},
["Ping Ve'nari Debug (DNT)"] = {
352352,
},
["[DNT] Incoming Appearance"] = {
352353,
},
["Missile: Ground [DNT]"] = {
352359,
},
["Seelenschmiedenpräsenz"] = {
352360,
},
["Kaltherzpräsenz"] = {
352364,
},
["Phasenverschobene Gestalt"] = {
352367,
},
["Überrest vergessener Qualen"] = {
352368,
352571,
352573,
352575,
352576,
352578,
352579,
},
["Pfad zum Schildschlüssel"] = {
352369,
352412,
},
["Pfad des Schildschlüssels"] = {
352370,
},
["Mort'regarpräsenz"] = {
352377,
},
["Überrest: Macht der Oberen Ebenen"] = {
352382,
352473,
353651,
353653,
353654,
353655,
353657,
},
["Energiekern aktivieren"] = {
352383,
},
["Überrest: Mort'regars Echos"] = {
352389,
352491,
353668,
353671,
353672,
353673,
353674,
},
["Griff des Folterers"] = {
352388,
352425,
},
["Überrest: Seelenschmiedehitze"] = {
352398,
353676,
353678,
353679,
353680,
353681,
},
["Modifizierter Greifhaken"] = {
352396,
352401,
352413,
406255,
441731,
1243006,
},
["Copy"] = {
352399,
},
["Clone Me!"] = {
352402,
},
["[DNT] Portal Visual"] = {
352418,
356525,
358479,
358685,
427697,
446560,
451020,
1226766,
1269294,
1318521,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
},
["Blocker: Already Poisoned [DNT]"] = {
352434,
},
["Maldraxxischer Wurf"] = {
352438,
357780,
},
["Rudiment der Ursprünge"] = {
352439,
352443,
352444,
352445,
},
["Lässiger Wurf"] = {
352440,
},
["Gräberblumenkrone"] = {
352442,
},
["Missile: Random [DNT]"] = {
352454,
363011,
363896,
},
["Grieving Visuals (DNT)"] = {
352455,
},
["Überraschungsparty!"] = {
352456,
},
["Cancel Grieving (DNT)"] = {
352457,
},
["Credit - Tears of the Damned Collected  [DNT]"] = {
352458,
},
["Done: Ping Temel [DNT]"] = {
352459,
},
["Mondbeeres persönliches Willkommensgeschenk"] = {
352460,
352642,
},
["Mondbeeres Willkommensgeschenk"] = {
352461,
352640,
354711,
},
["On Upper Ramparts [DNT]"] = {
352462,
},
["[DNT] Death Plane Suicide"] = {
352464,
352466,
352467,
353943,
363081,
369263,
395208,
409996,
451729,
451753,
1222808,
},
["[DNT] Heart of the Tarragrue"] = {
352468,
},
["[DNT] Cosmetic Kyrian Flying Faked Attack"] = {
352487,
},
["[DNT] Ping Defender"] = {
352488,
},
["[DNT] Cosmetic Stoneborn Flying Faked Attack"] = {
352490,
},
["Altar Activate [DNT]"] = {
352499,
352525,
},
["Lead Ritual Wagon [dnt]"] = {
352505,
355221,
},
["Leading wagon [dnt]"] = {
352507,
},
["[DNT] Cosmetic Abomination Faked Attack"] = {
352509,
},
["Winter Queen's Blessing - Summon Creature"] = {
352510,
},
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Kevin's Wrath Absorb"] = {
352532,
},
["[DNT] Ire Visual"] = {
352537,
},
["Second Anima Trail (DNT)"] = {
352539,
},
["Stinki großziehen"] = {
352541,
},
["Summon: Stinky [DNT]"] = {
352545,
352711,
},
["Gegner erschaffen"] = {
352557,
},
["Stilvolles i-Tüpfelchen"] = {
352565,
},
["[DNT] Summon Bell Loc D"] = {
352566,
},
["[DNT] Summon Bell Loc E"] = {
352567,
},
["[DNT] Summon Bell Loc D - Delay"] = {
352568,
},
["[DNT] Summon Bell Loc E - Delay"] = {
352569,
},
["Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
352570,
360001,
389756,
431183,
},
["Vorwärtsstürmen"] = {
352581,
},
["Tal-Galan beschwören"] = {
352582,
},
["Ritualvorräte"] = {
352585,
352586,
354826,
355195,
},
["Kah-Rev beschwören"] = {
352587,
},
["Ewiger Ruin"] = {
352588,
},
["Schildwachenbombardement"] = {
352592,
352593,
},
["Ermächtigtes Toben"] = {
352595,
352596,
},
["Tal-Yor beschwören"] = {
352597,
352598,
},
["Tal-Rahl beschwören"] = {
352599,
352600,
},
["Unerklärliche Macht"] = {
352601,
352602,
352603,
352604,
352605,
352606,
},
["Vashjs Enthüllungsszene"] = {
352608,
},
["Zeit zum Feiern"] = {
352609,
352618,
},
["Bezaubernd"] = {
352610,
352619,
370425,
},
["Perfekte Sicht"] = {
352612,
},
["Immer im Rampenlicht"] = {
352613,
352620,
},
["Bebrillt"] = {
352614,
352621,
},
["Lässig aussehen"] = {
352615,
352622,
},
["Etwas leichte Lektüre"] = {
352616,
352623,
},
["Trendsetter"] = {
352617,
352624,
},
["Ping Gorm: Eat Me! [DNT]"] = {
352625,
},
["Leichen fressen"] = {
352627,
},
["Aufgefressen"] = {
352628,
406991,
1271301,
},
["Kill Credit: Eat Corpse [DNT]"] = {
352629,
},
["Gorm Chains [DNT]"] = {
352630,
},
["Qualgeschoss"] = {
352632,
353045,
},
["Qualgeschoss A"] = {
352633,
352637,
},
["Qualgeschoss B"] = {
352634,
352638,
},
["Qualgeschoss C"] = {
352635,
352639,
},
["Qualgeschoss D"] = {
352636,
352641,
},
["Ritual Set up Credit [DNT]"] = {
352643,
},
["Ritual ready to Start Credit [DNT]"] = {
352644,
},
["Unterstützen"] = {
352645,
352646,
467002,
1227813,
1232135,
},
["Bei Ritual helfen"] = {
352647,
},
["Trigger Tyrande Combat"] = {
352648,
},
["Herzsucher der Waldläuferin"] = {
352651,
443993,
444001,
},
["Torment Shackle Cosmetic"] = {
352654,
352656,
352657,
},
["Qualfesseln"] = {
352658,
},
["Cosmetic Pursuit Beam"] = {
352659,
},
["Vashjs Enthüllungsszene abgeschlossen"] = {
352662,
},
["Sicht der Ernter"] = {
352669,
},
["Collect Sigil Credit [DNT]"] = {
352670,
},
["Cover Spell (DNT)"] = {
352673,
1290608,
},
["Ping Rescuees (DNT)"] = {
352675,
},
["Blubbi großziehen"] = {
352679,
},
["Wurzi großziehen"] = {
352680,
},
["Kriechi großziehen"] = {
352681,
},
["Glibbri großziehen"] = {
352682,
},
["Schatti großziehen"] = {
352683,
},
["Gezogen"] = {
352684,
353255,
},
["Summon: Shadow [DNT]"] = {
352685,
352706,
},
["Summon: Goo Goo [DNT]"] = {
352686,
352707,
},
["Summon: Roots [DNT]"] = {
352687,
352708,
},
["Summon: Creep [DNT]"] = {
352688,
352709,
},
["Summon: Bubbles [DNT]"] = {
352689,
352710,
},
["Ping Guardians (DNT)"] = {
352693,
},
["Boss Spawn Conversation [DNT]"] = {
352701,
},
["Betriebsunfallprävention"] = {
352703,
352754,
},
["Air Battle [DNT]"] = {
352721,
358743,
358756,
375228,
},
["Area Trigger: Circle Ground [DNT]"] = {
352722,
376695,
400058,
400060,
403258,
406338,
406350,
406383,
406384,
},
["Turn in Gorm [DNT]"] = {
352723,
},
["Dark Ascended Conversation"] = {
352726,
},
["Bubbles [DNT]"] = {
352727,
},
["Soul Devourer Conversation [DNT]"] = {
352730,
},
["Dreadbark Elder Conversation [DNT]"] = {
352731,
},
["Intercessor Conversation [DNT]"] = {
352732,
},
["Malleus Conversation [DNT]"] = {
352733,
},
["Deadsoul Mass Conversation [DNT]"] = {
352735,
},
["Ectoplasmic Devourer Conversation [DNT]"] = {
352736,
},
["Open Vault (DNT)"] = {
352739,
},
["Belebte Finger beschwören"] = {
352745,
352746,
352750,
352751,
352758,
352759,
},
["Helfende Hände"] = {
352760,
352761,
1255591,
},
["Grobe Hände"] = {
352766,
},
["Rächer"] = {
352771,
352783,
363183,
},
["[DNT] Summon Wild Hunt Guardian"] = {
352775,
352777,
352784,
352785,
},
["[DNT] Base Titanic Gaze Vis"] = {
352776,
},
["Wachträume"] = {
378959,
},
["Unausgewogener Rissstein"] = {
352788,
353628,
354799,
},
["Glutdreschen"] = {
352793,
},
["Besänftigt"] = {
352794,
361217,
456858,
},
["Maw Blast (DNT)"] = {
352797,
352801,
},
["Riss verlassen"] = {
352798,
355691,
},
["Gesammelt"] = {
352799,
422938,
},
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
},
["Animafokus"] = {
352807,
},
["Die Zeit ist abgelaufen"] = {
352808,
},
["Brüderliche Blutsbande"] = {
352810,
},
["Spectral Attendant [DNT]"] = {
352815,
},
["[DNT] Grant Keystone"] = {
352816,
},
["Mondbeeres Trick: Schrumpfen"] = {
352817,
},
["Mondbeeres Trick: Vergrößern"] = {
352818,
},
["Scholar Illusion [DNT]"] = {
352821,
353061,
},
["Scholar Casting FX [DNT]"] = {
352825,
352851,
},
["Kugel der Überprüfung"] = {
352827,
},
["[DNT] Guard Stand"] = {
352828,
},
["Knöpfchen tragen"] = {
352832,
},
["Bolvar Discussion (DNT)"] = {
352835,
},
["Seele einkerkern"] = {
352838,
358227,
},
["Vorsichtig hochheben"] = {
352839,
},
["Seelen einkerkern"] = {
352847,
352850,
},
["Ertränkender Stoß"] = {
352849,
},
["Moriaz die Rote"] = {
352853,
},
["Cosmetic - Helya Casting"] = {
352855,
},
["Cosmetic - Primus Casting"] = {
352856,
},
["Wiedervereint"] = {
352859,
},
["Knöpfchen"] = {
352860,
},
["Beute des entfesselten Rivalen"] = {
352862,
355026,
355033,
355036,
355040,
},
["Beute des entfesselten Kämpfers"] = {
352863,
355028,
355034,
355037,
355042,
},
["Beute des entfesselten Herausforderers"] = {
352866,
355025,
355031,
355035,
355038,
},
["Beute des entfesselten Gladiators"] = {
352867,
},
["Übergroßes Zubeißen"] = {
352868,
},
["Beute des entfesselten Duellanten"] = {
352869,
},
["[DNT] Summon Uther"] = {
352873,
},
["Runecarver Returns (DNT)"] = {
352877,
},
["Sanftmütig"] = {
352880,
},
["Teach Taxi Node (DNT)"] = {
352889,
},
["Keeper's Respite Meeting (DNT)"] = {
352890,
},
["Stock 2"] = {
352895,
},
["Stock 3"] = {
352896,
},
["Stock 4"] = {
352897,
},
["Stock 5"] = {
352898,
},
["I Can Drain This Devourer [DNT]"] = {
352904,
},
["9.1 Soul River - FX - Chicken - Terragrue - Aura - EZ"] = {
352913,
},
["[DNT] Maw Blast Instakill"] = {
352920,
},
["Magma sammeln"] = {
352934,
352935,
352945,
},
["Unbeirrt"] = {
352937,
352941,
352942,
352943,
352944,
355332,
},
["Selbstwiederherstellung"] = {
352948,
},
["Gute Reflexe"] = {
352949,
354590,
},
["Klingendrahtfalle"] = {
352953,
},
["Animaabgestimmt"] = {
352959,
352960,
},
["Elitetöter"] = {
352961,
352963,
352964,
},
["Schicksalsmanipulation"] = {
352966,
352967,
352968,
356164,
},
["Animaplünderer"] = {
352972,
355374,
355375,
355626,
},
["Punkteheld"] = {
352973,
},
["Ermächtigte Nova"] = {
352975,
},
["Chapter 3 Notes (DNT)"] = {
352983,
},
["Durch die Elemente ermächtigt"] = {
352985,
},
["Eye of the Jailer Personal Phase (DNT)"] = {
352992,
},
["Mondbeeres Schatten"] = {
352995,
353055,
353056,
},
["Maw Wall [DNT]"] = {
352996,
},
["Play RTC: TEMP Helya Conversation (DNT)"] = {
353008,
},
["Play RTC: TEMP Helya Message (DNT)"] = {
353009,
},
["Play RTC: TEMP Helya (DNT)"] = {
353010,
},
["Credit - Ilskahorn Used  [DNT]"] = {
353011,
},
["Blow Ilskahorn [DNT]"] = {
353013,
},
["Periodic Push - Overhearing Here (DNT)"] = {
353018,
},
["Periodic Push - Birds of a Feather (DNT)"] = {
353019,
},
["Ping Maldraxxi Troop 1 (DNT)"] = {
353020,
},
["Ping Maldraxxi Troop 2 (DNT)"] = {
353021,
},
["Maldraxxi Troop Chatter [DNT]"] = {
353022,
},
["Wrath of Odyn Creation (DNT)"] = {
353024,
},
["Wrath of Odyn Creation Visuals (DNT)"] = {
353025,
},
["[DNT] Revendreth Anima"] = {
353026,
353027,
},
["Courier from Oribos to Skyhold (DNT)"] = {
353028,
},
["Periodic Push - Focusing the Eye (DNT)"] = {
353029,
},
["Gelehrten Roh-Suir beschwören"] = {
353034,
},
["Kosmischer Sternenregen"] = {
353038,
360896,
},
["Torment Missile Garrosh"] = {
353046,
},
["Torment Missile B"] = {
353047,
},
["Torment Missile C"] = {
353048,
},
["Torment Missile D"] = {
353049,
},
["Start RTC: Allies Captured [DNT]"] = {
353050,
},
["End RTC: Allies Captured [DNT]"] = {
353051,
},
["Memorial Interact"] = {
353052,
},
["Memorial Interact 2"] = {
353053,
},
["Maintain Summon: Scholar Roh-Suir"] = {
353057,
},
["Klaustrophobisch"] = {
353059,
353060,
363708,
},
["Klaustrophobie"] = {
353066,
1301310,
1301565,
1301929,
1301931,
1301932,
1301933,
},
["Klingenfalle"] = {
353067,
353068,
},
["Die Ängstlichen jagen"] = {
353070,
},
["Quest Tracker Ve'lor"] = {
353078,
},
["Ausgerüstet - Machtgewinn"] = {
353089,
},
["Knopf bereit"] = {
353095,
353558,
},
["Hebel bereit"] = {
353096,
353559,
},
["Kopfnuss bereit"] = {
353097,
353560,
},
["Benebelnder Schlag"] = {
353100,
},
["Aktentaschenhieb"] = {
353104,
},
["Wachsamer Blick"] = {
353108,
353270,
353441,
1254622,
},
["Credit - Eye of the Jailer Defeated  [DNT]"] = {
353112,
},
["Natur bewahren"] = {
353114,
},
["Lebendige Flut"] = {
353115,
},
["Verstärkende Formel"] = {
353118,
},
["Thanatophobie"] = {
353119,
353121,
355712,
},
["Abgestumpft"] = {
353120,
},
["Execution Order"] = {
353125,
},
["[DNT] Debug all Spikes up"] = {
353126,
355112,
},
["[DNT] Debug all Spikes down"] = {
353127,
},
["Gefangenen retten"] = {
353135,
},
["Restraining Blast"] = {
353136,
},
["Summon Defiance Acolyte"] = {
353137,
},
["Verzweifelter Angriff"] = {
353139,
},
["[DNT] Final Battle"] = {
353140,
},
["Summon: Bonesmith Heirmir [DNT]"] = {
353142,
},
["Ladendieb"] = {
353145,
353146,
353164,
353165,
353168,
353169,
353170,
355430,
355431,
},
["Maintain: Bonesmith Heirmir [DNT]"] = {
353148,
},
["Neuausrichtung im Uhrzeigersinn"] = {
353149,
358123,
},
["Neuausrichtung gegen den Uhrzeigersinn"] = {
353150,
},
["[DNT] Vehicle Record"] = {
353152,
},
["Summon: Lord Herne [DNT]"] = {
353153,
},
["Maintain: Lord Herne [DNT]"] = {
353154,
},
["Summon: Margrave Sin'dane [DNT]"] = {
353156,
},
["Maintain: Margrave Sin'dane [DNT]"] = {
353157,
},
["Summon: Thiernax [DNT]"] = {
353158,
},
["Maintain: Thiernax [DNT]"] = {
353159,
},
["[DNT] Summon Rune - Orange"] = {
353161,
},
["[DNT] Summon Plaguey"] = {
353163,
353166,
},
["Rufer"] = {
353167,
462075,
},
["Jagd mit Huln"] = {
353171,
353172,
},
["Reached Boss Area [DNT]"] = {
353173,
359129,
},
["Stygischer Nebel"] = {
353174,
353175,
355595,
356653,
},
["Boss Killed [DNT]"] = {
353177,
},
["Remove All Guardians [DNT]"] = {
353180,
},
["Friedenswirker"] = {
353181,
353313,
353319,
353331,
},
["Archivist Ritual Position [DNT]"] = {
353185,
},
["Seuchi befehligen"] = {
353186,
},
["Seuchi als Diener"] = {
353187,
},
["Leitstab einstimmen"] = {
353188,
},
["Ritual Participation [DNT]"] = {
353190,
374745,
391223,
},
["Improvisiertes Schicksal"] = {
353194,
},
["Fessel des Kriegstreibers oben rechts"] = {
353199,
},
["Cosmetic Chain Trigger"] = {
353200,
353437,
353438,
353439,
},
["Ablenkende Illusion"] = {
353201,
},
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
},
["Empowering the Lodestaff, NPC - Large [DNT]"] = {
353207,
},
["Empowering the Lodestaff Cancel"] = {
353212,
},
["Broker Carry Box Aura"] = {
353213,
},
["Wahrer Schlundgänger"] = {
353214,
},
["[DNT] Summon Rune - Yellow"] = {
353216,
},
["[DNT] Summon Rune - Blue"] = {
353217,
},
["[DNT] Summon Rune - Purple"] = {
353218,
},
["Relocate"] = {
353219,
},
["Trommelrhythmus"] = {
353221,
},
["Feenbombardement"] = {
353228,
},
["Cosmetic - Sit (WASit02) - RZN"] = {
353235,
},
["Read Book Credit [DNT]"] = {
353239,
353240,
353241,
353246,
},
["Machtentladung"] = {
353245,
353291,
},
["[DNT] Korthia - Sound Squisher"] = {
353249,
},
["[DNT] Weakened"] = {
353250,
},
["[DNT] Already Infected"] = {
353251,
},
["Daschlas mächtiger Amboss"] = {
353253,
355854,
},
["Aquilon kontrollieren"] = {
353257,
},
["Rally the Troops (DNT)"] = {
353258,
},
["[DNT] Teleport: Broker Camp"] = {
353261,
},
["Bücherfalle!"] = {
353267,
353268,
353320,
353471,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Tal-Galans Prüfung"] = {
353274,
353282,
},
["Purging Protocol Pulse Visual"] = {
353276,
},
["[DNT] RTC Bastion"] = {
353277,
},
["Teleportzentrum"] = {
353278,
},
["Segen der Nekrolords"] = {
353287,
},
["[DNT] Summon: Mawsworn"] = {
353318,
},
["Scharfäugig"] = {
353321,
353322,
353323,
353376,
353377,
353399,
353482,
353483,
353484,
353485,
353486,
353488,
353497,
353522,
353524,
353533,
353537,
353538,
355075,
355078,
355083,
355084,
355086,
355088,
355091,
355092,
355093,
},
["Schnecken zerstampfen"] = {
353324,
353326,
},
["Seelenruin"] = {
353328,
},
["[DNT] Chaineling"] = {
353336,
353342,
353370,
},
["Trap rp [KRB]"] = {
353351,
},
["Verstärkungstore"] = {
353355,
},
["Kill Credit: Use Wand [DNT]"] = {
353363,
},
["Reinforcements [DNT]"] = {
353369,
},
["Quest abgeschlossen: Peiniger"] = {
353372,
},
["Schlitzohr"] = {
353373,
353374,
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Stulpe entfernen"] = {
353387,
},
["Joch entfernen"] = {
353389,
},
["Eye of the Jailer Summons (DNT)"] = {
353391,
353392,
353393,
},
["Schuss des Auges des Kerkermeisters"] = {
353394,
},
["Schussrückstand"] = {
353396,
353403,
},
["Summon Interactable Aquilon"] = {
353405,
353407,
},
["Summon: Guard [DNT]"] = {
353408,
},
["Maintain: Guard [DNT]"] = {
353409,
},
["Verhörmethoden"] = {
353411,
355145,
},
["Boss Summon"] = {
353412,
},
["Elan"] = {
353421,
1222832,
1222836,
},
["Bürde der Bestimmung"] = {
353516,
353927,
353928,
},
["Raserei der Monstrosität"] = {
353546,
},
["Cancel Auras By Label (DNT)"] = {
353454,
353494,
354525,
354563,
354567,
357468,
},
["Ermächtigten schlundgebundenen Fessler verwandeln"] = {
353455,
},
["[DNT] Uther Corrupted"] = {
353459,
},
["Cancel Convo (DNT)"] = {
353461,
354509,
354523,
371262,
397506,
410370,
438648,
438649,
438650,
438652,
},
["Ermächtigten schlundgebundenen Seelenwächter verwandeln - Abbrechen"] = {
353462,
},
["Überlastet"] = {
1243947,
},
["Animastromteleporterverbindung"] = {
353465,
},
["Sadistisches Ergötzen"] = {
353466,
357588,
358095,
},
["Säurefalle"] = {
1265551,
},
["Büchersäurefalle!"] = {
353469,
353470,
},
["Template [DNT]"] = {
353473,
390484,
},
["[DNT] Ping Dests"] = {
353476,
},
["Blocker Aura: No Hint Conversation [DNT]"] = {
353478,
},
["In Darkness [DNT]"] = {
353487,
369760,
369761,
369764,
369766,
},
["Jagd mit Huln abbrechen"] = {
353500,
},
["Summon: Cradle [DNT]"] = {
353520,
},
["Thiernax' Rettungsmission"] = {
353521,
},
["Druidengeister abliefern"] = {
353523,
},
["Bringt mir einen Eisengolem"] = {
353534,
356422,
356426,
356430,
},
["Fail Conversation Trigger"] = {
353536,
353539,
353563,
353564,
353565,
},
["Geist retten"] = {
353543,
},
["Transport nach Korthia"] = {
353544,
},
["Geschlüpft"] = {
353550,
372488,
1302252,
},
["Trotztyrannen beschwören"] = {
353551,
353552,
353626,
},
["Mit Trotz erfüllen"] = {
353554,
353562,
},
["Nachteil"] = {
353567,
},
["NAME"] = {
353571,
},
["Summon: Alpaca [DNT]"] = {
353572,
},
["Beschützer der Verlorenen"] = {
353575,
},
["Summon: Cat [DNT]"] = {
353579,
},
["Summon: Corgi [DNT]"] = {
353580,
},
["Summon: Frog [DNT]"] = {
353581,
},
["Panikportal"] = {
353582,
355819,
},
["Ride Cradle [DNT]"] = {
353585,
},
["Waiting for Cradle [DNT]"] = {
353586,
},
["Hook Swipe (Ride Vehicle)"] = {
353593,
},
["Zu Thiernax schicken"] = {
353597,
},
["Ping Druid Spirits (Despawn) [DNT]"] = {
353598,
},
["Cancel Ethereal Cloak (DNT)"] = {
353599,
},
["Prüfung des Wahrsagers"] = {
353604,
353605,
},
["Das Auge blenden"] = {
353606,
},
["Cleanup Spawns [DNT]"] = {
353612,
},
["Q03 - Quest Complete [DNT]"] = {
353613,
},
["Guard Stand 2/Ready 2HL"] = {
353615,
},
["Surging Orb 1"] = {
353616,
},
["Kugel zerstören"] = {
353619,
},
["Surging Orb 2"] = {
353623,
},
["Surging Orb 3"] = {
353624,
},
["Ping Druid Spirits (Kill Credit) [DNT]"] = {
353625,
},
["Portal Test (DNT)"] = {
353637,
},
["Mawsworn Missile (DNT)"] = {
353641,
},
["Treibender Blitz"] = {
353667,
353669,
},
["[DNT] Guardian Stance"] = {
353670,
},
["Maw Beam [TBD / DNT]"] = {
353677,
353718,
},
["Umschmieden"] = {
353683,
474698,
},
["Playtesting"] = {
353684,
354763,
354771,
365113,
367370,
367371,
381494,
381495,
381502,
381503,
381504,
},
["Wetterveränderung des ermächtigten Mittlers"] = {
353689,
356452,
},
["Studieren"] = {
392063,
392118,
392779,
392780,
392781,
392782,
392783,
392784,
392785,
392786,
392787,
392788,
392789,
393124,
393126,
393127,
393128,
393130,
393131,
393132,
393134,
393136,
393137,
393138,
393139,
393140,
393142,
393145,
409538,
409540,
409544,
409545,
409547,
409549,
409550,
409551,
453883,
454451,
1258394,
1294802,
1294816,
},
["Worthy Check [DNT]"] = {
353698,
},
["Throw Ingredient (DNT)"] = {
353700,
1221262,
1253292,
},
["Machtüberschreiben/Maximum"] = {
353702,
353776,
},
["[DNT] Visual Only"] = {
353704,
357432,
},
["Ungehobelt"] = {
353706,
383765,
},
["[DNT] Leap"] = {
353707,
413611,
413644,
447281,
455267,
},
["Hunting Mawsworn: Spawn Attackers [DNT]"] = {
353712,
},
["Von Dromanin Aliothe gejagt"] = {
353717,
},
["Blutige Extraktion"] = {
353727,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
},
["Verdammnisleitung beschwören"] = {
353730,
353751,
},
["Verstärkt: Verdammnisleitungen"] = {
353736,
353757,
363207,
},
["Gepeinigte Schreie"] = {
353741,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
},
["Kael'thas & Vashj Banter 001"] = {
353766,
353789,
},
["Kael'thas & Vashj Banter 002"] = {
353767,
},
["Kael'thas & Vashj Banter 003"] = {
353768,
353804,
},
["Kael'thas & Vashj Banter 004"] = {
353771,
},
["[DNT] Conduit Cleanup"] = {
353774,
},
["[DNT] Kill Credit: Place Soul Shard"] = {
353775,
},
["Energetisierendes Abbild"] = {
353784,
353785,
},
["Cancel Carrying Ilskahorn (DNT)"] = {
353790,
},
["Guard Stand 3/Ready 2HL"] = {
353792,
},
["Zenturionenteile"] = {
353794,
},
["Interact (Summon Krrprripripkraak) [DNT]"] = {
353795,
},
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
},
["[DNT] Staff Visual"] = {
353805,
1288883,
},
["Summon Choofa [DNT]"] = {
353806,
},
["Summon Awool [DNT]"] = {
353809,
},
["Summon Slanknen [DNT]"] = {
353810,
},
["Summon Rury  [DNT]"] = {
353811,
},
["Sleeping [DNT]"] = {
353814,
},
["Schwarzer Drachenfalke"] = {
353815,
},
["Jetzt aber schnell!"] = {
353817,
},
["Cancel Disguise Aura"] = {
353818,
},
["Endgültiges Urteil"] = {
353823,
},
["Getränk tragen"] = {
353826,
},
["[DNT] Lockout Aura"] = {
353827,
356327,
368816,
369882,
430954,
},
["Helyas Nachricht"] = {
353828,
},
["Deliver Helya's Message Button [DNT]"] = {
353829,
},
["Credit - Helya's Message Delivered [DNT]"] = {
353830,
},
["Cancel Helya Message Button (DNT)"] = {
353831,
},
["Hyperlichtblitz"] = {
366706,
},
["[DNT] Eligible Aura"] = {
353837,
},
["[DNT] Cancel Entered Room"] = {
353839,
},
["Slanknens salziger Schauer"] = {
353841,
353848,
353849,
353990,
},
["Slanknen: Jump Charge [DNT]"] = {
353842,
},
["Slanknen: Bubble [DNT]"] = {
353844,
},
["Grenze des Kampfbereichs"] = {
353847,
},
["Slanknen: Area Trigger [DNT]"] = {
353851,
},
["Verstärkt: Reflektierend"] = {
353853,
353861,
353869,
363225,
363709,
},
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
},
["Nal'ragas Chase 01"] = {
353888,
353889,
},
["Nal'ragas Chase 02"] = {
353890,
353891,
},
["Nal'ragas Chase 03"] = {
353892,
353895,
},
["Awool: Area Trigger [DNT]"] = {
353894,
},
["Awools verjüngende Winde"] = {
353896,
353900,
353953,
},
["Awool: Fly [DNT]"] = {
353897,
},
["Awool: Jump Charge [DNT]"] = {
353898,
},
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Rurys schläfriger Tobsuchtsanfall"] = {
353911,
353919,
},
["Schicksalszerrung"] = {
354281,
},
["Play RTC: Defeat of EOTJ (DNT)"] = {
353932,
},
["Listening to Wrap Up (DNT)"] = {
353933,
},
["Good News Wrap Up (DNT)"] = {
353934,
},
["Donnernder Fokustee"] = {
353936,
},
["Verstärkt: Inspirierend"] = {
353945,
353946,
353947,
363203,
363205,
},
["Flag Quests"] = {
353954,
354020,
354155,
354156,
354157,
356441,
358753,
359901,
360421,
360630,
365370,
365377,
365378,
369255,
369256,
369259,
},
["Need Special Buff [DNT]"] = {
353959,
},
["[DNT] Spawn Portal"] = {
353961,
},
["Betreten"] = {
353963,
354793,
370557,
1276102,
},
["Frostgrams Seelen"] = {
353964,
},
["Herzsucher der Banshee"] = {
353968,
},
["Beherzter Stoß"] = {
353971,
},
["veronica test"] = {
353980,
},
["Mawsworn Hold Crate Visual (DNT)"] = {
353989,
},
["Tod der Wächtermonstrosität"] = {
353995,
},
["Gebunden und gefangen"] = {
353997,
},
["Troops March (DNT)"] = {
354007,
},
["Schätze von Nathria"] = {
354013,
},
["Choofa gibt ihnen auf die Nuss!"] = {
354022,
354035,
},
["Toast"] = {
354027,
354067,
354094,
356246,
356432,
356596,
356597,
357992,
357993,
357994,
358449,
358450,
},
["Choofa: Throw Acorn [DNT]"] = {
354028,
},
["Choofa: Ping Bunny [DNT]"] = {
354029,
},
["[DNT] Ping Harpoon"] = {
354031,
355094,
},
["Harpune aufheben"] = {
354044,
},
["Sigil Collected Credit [DNT]"] = {
354046,
},
["Tapfere Harpune"] = {
354047,
354048,
354119,
},
["Trotzig"] = {
354055,
},
["Krrprripripkraaks revitalisierender Gesang"] = {
354056,
354057,
},
["Futter?"] = {
354059,
},
["Ping Critter"] = {
354062,
354063,
354111,
358786,
358787,
},
["50% Intermission Trigger"] = {
354064,
},
["Energetisierendes Band, Verzögerung"] = {
354065,
},
["Intermission Trigger"] = {
354066,
},
["Kleintierstapel"] = {
354069,
},
["[DNT] Kill Credit: Critter Fed"] = {
354071,
},
["Läuterungsprotokollsperre"] = {
354072,
},
["Plünderer beschwören"] = {
354073,
432676,
432677,
},
["Kleintierstapel starten"] = {
354074,
354075,
354092,
},
["[DNT] Cancel Everything"] = {
362007,
368590,
368881,
369102,
398954,
399792,
406547,
407657,
416099,
425829,
425980,
426007,
426812,
430301,
},
["[DNT] Jump Charge"] = {
354084,
1249612,
1295192,
1295204,
1295550,
1295551,
},
["Mit Kleintier arbeiten"] = {
354090,
},
["Kah-Rev Comments (DNT)"] = {
354095,
},
["Kleintierangebote"] = {
354096,
},
["Boss Emote Passed Points 0 @ Threat List"] = {
354100,
},
["Durch Futter motiviert"] = {
354101,
},
["Glückliches Kleintier"] = {
354102,
},
["Unerbittliche Heimsuchung"] = {
354107,
354151,
354159,
355388,
355389,
355390,
355391,
358929,
358938,
358940,
358941,
},
["Kleintierstapel hinzufügen"] = {
354104,
354106,
},
["Sehr glückliches Kleintier"] = {
354105,
},
["Toter Plünderer"] = {
354108,
},
["Aufmerksamkeit heischend"] = {
354120,
},
["Kleintier Futter anbieten"] = {
354121,
},
["[DNT] Generic Ride"] = {
354126,
},
["Sündhafte Woge"] = {
383241,
383242,
},
["Steinlegion beschwören"] = {
354132,
},
["Drachengleiten"] = {
354136,
354144,
},
["Immunität des Herolds"] = {
354148,
},
["Untergang des Herolds"] = {
354149,
},
["Totenseelengespensteraufdeckung"] = {
354150,
},
["Maintain: Wasps [DNT]"] = {
354152,
},
["Summon Wasp 1 [DNT]"] = {
354153,
},
["Summon Wasp 2 [DNT]"] = {
354158,
},
["Illusion Effect [DNT]"] = {
354160,
},
["35% Intermission Trigger"] = {
354169,
},
["Wütende Nadler"] = {
354174,
},
["Nekrotische Hülle"] = {
354177,
},
["Beschwören: Aldermeigh"] = {
354182,
354183,
},
["Destroy Ilksahorn (DNT)"] = {
354184,
},
["Harmonisches Echo"] = {
384683,
},
["Ping Aldermeigh"] = {
354193,
},
["Beschwörung abbrechen: Aldermeigh"] = {
354194,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Seelenfesseln"] = {
1307800,
1307803,
},
["Ritual des Gemetzels"] = {
354240,
},
["Hymne des Zweifels"] = {
354242,
354244,
},
["Loyalität entziehen"] = {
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
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Hammering Time (DNT)"] = {
354292,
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
},
["Tanz mit der Gefahr"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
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
["Am Haken!"] = {
354334,
},
["Schlundrattenbrut"] = {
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
354565,
},
["Ungehinderte Seele"] = {
354487,
354564,
},
["Drachenrettung"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Beeindruckende Größe"] = {
354905,
},
["Portal ins Unbekannte"] = {
354906,
354969,
354971,
404014,
404043,
404249,
404251,
},
["Inneres Kind"] = {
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
354903,
355521,
},
["Spektraler Assassine"] = {
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Emergency Hook Display (DNT)"] = {
354499,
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
365147,
365150,
},
["Schlafnebel"] = {
354545,
},
["Animaschatz"] = {
354558,
354559,
354562,
354908,
},
["Beschwören: Frontkämpfer"] = {
354560,
354561,
},
["Tüchtiger Trank"] = {
354569,
},
["Abfall werfen"] = {
354572,
},
["Vorzeitiger Abgang"] = {
354578,
354581,
354582,
},
["Abbrechen: Frontkämpfer beschwören"] = {
354585,
},
["Zeremonie des Hasses"] = {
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
354803,
354813,
354818,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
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
354648,
},
["Delivery Ship Crash And Summon"] = {
354650,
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
354690,
357263,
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
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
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
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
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
["Gesamte Forschung"] = {
354744,
},
["Fragmentaufdeckung"] = {
354745,
},
["Verwandlung: Flinky IV"] = {
354758,
},
["Betäubungskreisel"] = {
354762,
},
["Bluup befehligen"] = {
354773,
},
["Portalsturmanordnung"] = {
354776,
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
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Riss durchqueren"] = {
354870,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Schleimi befehligen"] = {
354876,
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
["[DNT] Vignette Elevator Up"] = {
354963,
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
355068,
},
["Todesmal"] = {
360194,
470679,
1248010,
},
["Konzentration des Hüters"] = {
355071,
},
["Zermürbende Agonie"] = {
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
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["[DNT] Create Spike Grid"] = {
355097,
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
["Kräftigendes Fischstäbchen"] = {
355132,
},
["Laufschmettern"] = {
355134,
},
["Rammkraft"] = {
355135,
},
["Effizienter Plünderer"] = {
355141,
356366,
356370,
356455,
},
["Fischkräftigung"] = {
355147,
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
["Cancel Override Aura"] = {
355168,
},
["Würdige Val'kyrherausforderin"] = {
355170,
},
["[DNT] REUSE ME [MTMM]"] = {
355171,
},
["Verletzten tragen"] = {
355176,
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
355271,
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
["Arm Walk Anim Replacement"] = {
355229,
},
["Verachtung und Zorn"] = {
355232,
},
["Instabiler Kugelfisch"] = {
355234,
355420,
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
["Ketteneruption"] = {
355300,
355302,
},
["Zudringliche Voraussicht"] = {
355984,
},
["Räucherwerk tragen abbrechen"] = {
355310,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["Eine Stimme im Dunklen"] = {
357491,
357493,
357494,
357569,
357577,
},
["Kanonenlogik der Stundenglas"] = {
355320,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
355326,
},
["Reaktive Verteidigungsmatrix"] = {
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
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
355350,
366328,
396854,
},
["Titanische Energie"] = {
355356,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Überladende Kraft"] = {
355361,
355362,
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
},
["[DNT] Tazavesh Portal Gossip Selector: Mailroom"] = {
355385,
},
["Kollabierende Essenz"] = {
355393,
355394,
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
},
["Unterdrückungsfunke"] = {
355437,
355438,
355439,
356479,
},
["Heilender Schlag"] = {
355444,
355445,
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
},
["Schattenstahlketten"] = {
355504,
355505,
355518,
355524,
356847,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Neuausrichtungspuffer"] = {
355511,
355572,
355601,
355604,
355672,
},
["Cancel Everything [DNT]"] = {
355512,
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
},
["Fortschrittsquests zur Geschichte von Torghast überspringen"] = {
355519,
},
["Waffe schmieden"] = {
355525,
358922,
359081,
359201,
},
["Auf Boden springen"] = {
355533,
359091,
359099,
},
["Schattenstahlglut"] = {
355534,
357755,
359116,
},
["Schildpanzer"] = {
355538,
355539,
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
355564,
},
["Kreuzaxt"] = {
355568,
356459,
359034,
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
["[DNT] Duel Sequence"] = {
355593,
},
["Das Adamantgewölbe"] = {
355600,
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
["Relikte tragen"] = {
355616,
},
["Windschleier"] = {
355630,
},
["Phalanxfeld"] = {
355640,
},
["Hyperlichtsalve"] = {
355643,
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
["Exit the Rift [DNT]"] = {
355692,
},
["Präzisionsangriff"] = {
355693,
355730,
},
["Stechende Aschewolke"] = {
355694,
355770,
356606,
},
["Seelenschmiedeflammen"] = {
355707,
},
["Unterkühlende Präsenz"] = {
355710,
382036,
},
["Statue zerstören"] = {
355758,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Doppelklingensichel"] = {
355778,
355787,
356461,
359036,
},
["Kraftmultiplikation"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Rissstarren"] = {
355795,
},
["Rissschmettern"] = {
355799,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["Zweifelsohne"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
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
["Loderndes Gemetzel"] = {
355892,
},
["[DNT] Teleport Out"] = {
355895,
},
["Metallurgische Verbesserung"] = {
355896,
},
["Störgranate"] = {
355899,
355902,
355969,
355971,
364444,
1240579,
},
["Neruberhinterhalt"] = {
355912,
355933,
},
["Edikt eines Ernters"] = {
355920,
},
["Sturm der Schmerzbringerin"] = {
355928,
},
["Hartlichtbarriere"] = {
366186,
},
["Traumatem"] = {
363922,
},
["Erderschütternder Sprung"] = {
355938,
387659,
387675,
387681,
387720,
387737,
393807,
},
["Explosive Schlundsphäre"] = {
355947,
},
["Persönliche Kugelfessel"] = {
355954,
355955,
355967,
},
["Todessichtinfusion"] = {
355975,
358548,
},
["Schlundverschmolzene Kugeln"] = {
355979,
},
["[DNT] Expelling Force"] = {
355983,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Schneidstrahl"] = {
355998,
356003,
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
},
["Elendig"] = {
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
},
["Explosives Bombardement"] = {
356078,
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
["Rissportal"] = {
356182,
356196,
356197,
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
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Einfallende Milbe beschwören"] = {
356228,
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
["Seelenzunder anziehen"] = {
356237,
356244,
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
356447,
356685,
},
["Hyperraumeindämmungskammer"] = {
356256,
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
356275,
356278,
356286,
356293,
356601,
358314,
358315,
366176,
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
356322,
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
["[DND] Speedy IV Transformation - Summon Vehicle"] = {
356311,
},
["[DND] Speedy IV Transformation - Summon Clone"] = {
356312,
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
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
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
},
["Mr. Bigglesworth tragen"] = {
356347,
},
["Tragstatus zu Mr. Bigglesworth"] = {
356355,
},
["Schwert der Abtrennung"] = {
356357,
},
["Blutige Verteidigung"] = {
356359,
356361,
356365,
},
["Verrottendes Seelensäckchen"] = {
356369,
},
["Echo des Todes"] = {
356367,
},
["[DNT] Start a Performance"] = {
356380,
},
["Klauen von Sath'zuul"] = {
356389,
356394,
},
["Zerkleinertes Obst"] = {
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
["Konvoi der Pakte"] = {
356434,
356435,
},
["Zerkleinertes Fleisch"] = {
356437,
356438,
},
["Schnabelsturm"] = {
356448,
356449,
},
["[DNT] Broker Disc Mount"] = {
356462,
},
["Gruppenspott"] = {
356469,
},
["Bittere Kälte"] = {
356470,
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
356485,
356486,
},
["Katze bringen"] = {
356489,
356491,
},
["Zerkleinerter Leuchtstab"] = {
356494,
356495,
},
["Chaotische Prägung"] = {
356510,
},
["Aufbrechende Verdammnis"] = {
356512,
},
["Verräter"] = {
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
["Schreckensschutz"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Anima abwerfen"] = {
356545,
356546,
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
["Großzügiges Gebräu"] = {
386949,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
