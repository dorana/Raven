local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Blasrohrpfeil"] = {
189453,
193258,
243575,
246146,
248988,
270302,
270510,
272693,
272704,
277409,
1253745,
1262025,
1262367,
},
["Kleiner Schatz"] = {
189461,
},
["Kleinen Schatz beschwören"] = {
189462,
189485,
},
["In Blutschattens Einflussbereich"] = {
189465,
},
["Drehtritt"] = {
189469,
197250,
},
["Varedis Teufelsseele erscheint"] = {
189475,
189501,
},
["Marternde Träume"] = {
189479,
189625,
},
["Borstenpelzbär"] = {
189481,
201285,
},
["Gewaltige Höllenbestie beschwören"] = {
189491,
189494,
189495,
},
["Riesige Welle"] = {
189492,
},
["Wird nicht vom Explosivspeer anvisiert"] = {
189496,
189765,
},
["Addie Speaks: Cave"] = {
189499,
},
["Ogronschmettern"] = {
189500,
},
["Brennendes Feuer"] = {
189518,
260294,
260305,
280932,
417252,
457552,
1304362,
},
["Die Zwillingsklingen des Betrügers"] = {
189523,
189524,
189525,
189916,
201010,
201012,
},
["Zorn des Betrügers"] = {
189527,
},
["Seelenpein"] = {
189531,
309991,
317331,
326891,
356382,
356383,
357230,
357231,
},
["Seelenverheerung"] = {
189532,
189946,
},
["Seelenglut"] = {
189536,
189944,
189945,
},
["Aussaat"] = {
189542,
196226,
},
["Banner Visual"] = {
189543,
},
["Seeleneruption"] = {
189545,
189546,
205101,
205102,
236158,
236160,
266187,
270617,
340683,
344849,
437161,
439143,
440772,
},
["Verschlingender Geist"] = {
189551,
},
["Instabile Hülle"] = {
189552,
426351,
},
["Verzehrende Pein"] = {
189554,
189555,
},
["Vampirspalten"] = {
189557,
198894,
204947,
217134,
222165,
224008,
249226,
},
["Skollers Beutel voll Eichhörnchenleckerlis"] = {
189561,
189656,
189837,
},
["Ermattung"] = {
189564,
189565,
},
["Macht verleihen"] = {
189566,
217679,
251357,
251581,
251586,
257877,
263653,
276223,
276224,
276225,
278427,
280303,
305541,
306817,
309650,
},
["Plattform der Kirin Tor beschwören"] = {
189574,
},
["Allianzwerftbau"] = {
189575,
189576,
},
["Hordewerftbau"] = {
189577,
189579,
},
["Säule der Kirin Tor beschwören"] = {
189578,
},
["Hordeaußenpostenbau in Tanaan"] = {
189580,
189581,
},
["Allianzaußenpostenbau in Tanaan"] = {
189582,
189583,
},
["Allianzinvasion von Tanaan"] = {
189584,
189585,
},
["Hordeinvasion von Tanaan"] = {
189586,
189587,
},
["Schlachtzug: Archimonde-Intro"] = {
189588,
189589,
},
["Schlachtzug: Archimonde-Outro"] = {
189590,
189591,
189790,
},
["Protokoll: Friedensstifter"] = {
189592,
189593,
},
["Protokoll: Vernichtung"] = {
189594,
},
["Protokoll: Kontrollverlust"] = {
189595,
189596,
},
["Flammen der Schmiede"] = {
189601,
246645,
246646,
},
["Eingang -> Vorkammer"] = {
189610,
},
["Himmelsschmettern"] = {
189613,
},
["BOT - Stat Test 2"] = {
189615,
},
["BUG - effect redorder bug"] = {
189619,
},
["Eingang -> Hallen des Blutes"] = {
189620,
},
["Leyflammenbrenner, Szene A"] = {
189621,
},
["Leyflammenbrenner, Szene B"] = {
189622,
},
["Leyflammenbrenner, Szene C"] = {
189623,
},
["Leyflammenbrenner"] = {
189624,
},
["Blutschatten -> Nexus"] = {
189638,
},
["Umarmung des Betrügers"] = {
189640,
},
["Eingang -> Nexus"] = {
189647,
},
["Zur Arena versetzt"] = {
189648,
},
["Nexus -> Mannoroth"] = {
189652,
},
["Force Cast - Kick to Arena"] = {
189653,
},
["Khadgars Kanalisierung"] = {
189654,
},
["Teleport: Verteidigungsposten der Illidari"] = {
189662,
},
["Magische Eichel"] = {
189664,
},
["Eingang -> Mannoroth"] = {
189665,
},
["Eingang -> Schwarzes Tor"] = {
189666,
},
["Vrykulflammen"] = {
189667,
},
["Mannoroth -> Schwarzes Tor"] = {
189669,
},
["Gefängniszelle"] = {
189670,
},
["Feuerwasser der Schwelhäute"] = {
189671,
},
["Raid: Archimonde Intro"] = {
189672,
},
["Zone In Teleport"] = {
189676,
},
["A Murder of Crows (Visuals)"] = {
189681,
},
["A Murder of Crows (Visual 002)"] = {
189682,
},
["Xavius Event TRACKING"] = {
189685,
},
["Harpyienbola"] = {
189689,
189700,
},
["Zum Himmelshornstamm"] = {
189692,
},
["Schwelhautdickicht: Reaktion erzwingen"] = {
189693,
},
["Himmelssprung des Kriegers - Start"] = {
189695,
},
["Dornenwall"] = {
189696,
426269,
426297,
426382,
},
["Dämonischer Flammenansturm"] = {
189698,
},
["Hochgewürgter Rülpser"] = {
189707,
197735,
323501,
323503,
},
["Spektrale Pein"] = {
189708,
189709,
},
["Cancel/Complete Scene - Magnar Intro"] = {
189718,
},
["Erdblitz"] = {
189720,
257181,
270453,
275820,
288729,
301888,
302275,
321188,
378155,
382249,
385166,
385171,
385652,
395594,
451261,
452888,
1226991,
1241214,
1278990,
1297935,
},
["Magnar Intro Scene"] = {
189721,
},
["Spektralsturm"] = {
189725,
189726,
},
["Dämonenjägertank"] = {
189728,
},
["Imp Companion Test"] = {
189731,
},
["The Call of Icecrown - Abandon"] = {
189732,
},
["Schwarzes Tor beschwören"] = {
190089,
357779,
357781,
358113,
},
["Der Ruf der Eiskronenzitadelle - Abbrechen"] = {
189733,
192442,
},
["Umwerfen"] = {
189734,
204510,
},
["Vigfus Reveal Scene"] = {
189740,
},
["Cancel/Complete Scene - Vigfus"] = {
189741,
},
["Segen des Weltenbaums"] = {
189744,
},
["Natürliche Heilung"] = {
189749,
196259,
260386,
260387,
270581,
},
["Totems absorbieren"] = {
189751,
},
["Rüstung der Urtume"] = {
189754,
},
["Natürliche Leichtigkeit"] = {
189757,
},
["Essenz von Nordrassil"] = {
189760,
},
["Yseras Brüllen"] = {
189763,
},
["Meeting With the Queen: Play Scene"] = {
189767,
},
["Samenkorn des Weltenbaums"] = {
189768,
},
["Wissen der Urahnen"] = {
189772,
},
["Mächtige Dämonenketten"] = {
189775,
189776,
189777,
189778,
},
["Mächtiges schwarzes Loch"] = {
189779,
189780,
},
["Mächtige Singularität"] = {
189781,
},
["Teufelssplitter"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["Drachen für Flug beschwören"] = {
189785,
},
["Naturessenz"] = {
189787,
189800,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["Erdwoge"] = {
189797,
217027,
217029,
217031,
355508,
409456,
409584,
410712,
410715,
410719,
414452,
455590,
457566,
},
["Flammenspur"] = {
189799,
227778,
393833,
393838,
},
["Himmelssprung"] = {
189802,
222057,
222058,
231166,
231167,
231168,
231173,
231179,
247825,
247832,
247865,
247953,
319738,
319741,
319746,
355017,
},
["Malornes Segen"] = {
189803,
213178,
},
["Kerzenwurf"] = {
189805,
261179,
407201,
407202,
456746,
461836,
},
["Leerenrückkopplung"] = {
189806,
},
["Du nahmen Kerze"] = {
189807,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["Mal von Mal'Ganis"] = {
189812,
},
["Invasion"] = {
189818,
277614,
279483,
280771,
280774,
280793,
280801,
280802,
280807,
280823,
280826,
280831,
280832,
280838,
280839,
291261,
291262,
291629,
295055,
295057,
},
["Mal'Ganis Credit"] = {
189819,
},
["Sicht der Legion"] = {
189822,
},
["1 Invasionspunkt gewähren"] = {
189824,
},
["Bürde der Nekromantin"] = {
189829,
},
["Brandmeister"] = {
189830,
},
["Kreischende Teufelsfledermaus beschwören"] = {
189831,
201296,
},
["Kreischender Ruf"] = {
189835,
226070,
226079,
375216,
},
["Screeching Felbat Despawn Ping"] = {
189836,
},
["Zur Werft teleportieren"] = {
189838,
189842,
189843,
},
["Dialog mit Elothir"] = {
189839,
189840,
189841,
},
["Ritual des Todes"] = {
189844,
},
["Drogbarhanteln - Bizepscurls"] = {
189845,
225363,
},
["Zielausschlussaura"] = {
189846,
},
["Kill Credit: Demon Detainment"] = {
189847,
191833,
191987,
},
["Verbündeten anvisieren"] = {
189848,
},
["Drogbarhanteln - Bizepscurls im Gehen"] = {
189850,
},
["Demon Detainment: Finished"] = {
189851,
},
["Pfeilgespickt"] = {
189852,
190076,
},
["Gelassener Geist"] = {
189857,
194850,
274412,
274416,
274823,
403521,
},
["Start Socrethar Ejection Convo [DO NOT TRANSLATE]"] = {
189861,
},
["Feuerlöscherrucksack der Venture Co."] = {
189863,
},
["EFF Area Trigger Dummy Timer Aura A"] = {
189864,
},
["Vignette (Die Wildnis erhebt sich) - Stärkungszauber erhalten"] = {
189866,
},
["Fleisch platzieren"] = {
189867,
},
["Hat das Fleisch verzehrt"] = {
189868,
},
["Macht des Erzdruiden"] = {
189870,
213121,
392302,
},
["Construct Detonation [DO NOT TRANSLATE]"] = {
189871,
},
["Erinnerung an den Mutterbaum"] = {
189877,
339064,
},
["Yrel VO Delay"] = {
189879,
},
["Leerenstern"] = {
189894,
1231909,
1231921,
1231925,
1232397,
1253759,
1253761,
1253763,
1254000,
},
["Leerensternfixierung"] = {
189895,
190806,
190807,
190808,
},
["Leerendetonation"] = {
189896,
1282899,
},
["Deucus beschwören"] = {
189900,
},
["Svena beschwören plus Szene"] = {
189901,
},
["Umkehrzauber von 'Bezauberung'"] = {
189905,
190239,
197215,
},
["Bienen!"] = {
189909,
426710,
428753,
441135,
441137,
441185,
442054,
1255243,
},
["Drogbarhanteln"] = {
189910,
},
["Vergiftet und angreifbar"] = {
189911,
},
["Hanteln tragen"] = {
189912,
189915,
191382,
},
["Nachtmähnes Schlitzen"] = {
189913,
},
["Alptraumgefängnis"] = {
189914,
},
["Ritual der Seelenbindung"] = {
189919,
189927,
},
["Felsschredder"] = {
189920,
189929,
189983,
189988,
189989,
},
["Jeremy's Test Client Scene"] = {
189922,
},
["Druidenberührung"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["Erhöhte Bedrohung"] = {
189926,
},
["Ritualistenbeschwörung"] = {
189930,
},
["Blick des Leidenden: Abgewandt"] = {
189932,
},
["Blick des Leidenden"] = {
189933,
189934,
},
["Blick des Leidenden: Herzschlag"] = {
189935,
},
["Band der Seelenfresserin: Getrennt"] = {
189936,
},
["Band der Seelenfresserin"] = {
189937,
189938,
},
["Düsterwebers Umarmung"] = {
189939,
189942,
},
["Düsterwebers Umarmung: Herzschlag"] = {
189940,
},
["Düsterwebers Umarmung: Geöffnet"] = {
189941,
},
["Kill Credit: Coven Bloodscreamer"] = {
189948,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Rachsüchtige Harpyie beschwören"] = {
189955,
},
["Teufelsflammeneinschlag"] = {
189956,
},
["Teufelsmeteorexplosion"] = {
189959,
189961,
},
["Eilauftrag: Werft"] = {
189962,
191353,
191358,
191359,
191360,
191361,
191362,
191363,
191364,
191365,
191366,
191367,
191368,
191373,
},
["Ritualist FX Bunny Ping"] = {
189965,
},
["Nightmare Torment Dungeon LEVEL 1 PH"] = {
189968,
},
["Remove Nightmare Torment Dungeon LEVEL 1 PH"] = {
189969,
},
["Nightmare Torment Dungeon LEVEL 2 PH"] = {
189970,
},
["Remove Nightmare Torment Dungeon LEVEL 2 PH"] = {
189971,
},
["Nightmare Torment Dungeon LEVEL 3 PH"] = {
189972,
},
["Remove Nightmare Torment Dungeon LEVEL 3 PH"] = {
189974,
},
["Ritualist Target Ping"] = {
189976,
},
["Versetzung"] = {
189982,
293429,
293456,
293814,
296281,
417476,
},
["7.0 Val'sharah - TEST - twh SELF"] = {
189985,
},
["Xavius beschwören"] = {
189993,
190934,
193120,
},
["Szene beschwören"] = {
189997,
437149,
},
["Teufelspirscher der Illidari"] = {
189998,
},
["Wächter des Hains"] = {
189999,
},
["Create Shipment - Shipyard - Destroyer - Tutorial"] = {
190000,
190001,
},
["AOE Dummy"] = {
190005,
},
["Felsausbruch"] = {
190008,
1283887,
1283889,
},
["Schröpfender Wirbel"] = {
190017,
},
["Knurps"] = {
190020,
},
["Gesundheit auf 1 festsetzen mit Todesanimation"] = {
190023,
},
["Nightmare Torment Dungeon LEVEL 4 PH"] = {
190031,
},
["Remove Nightmare Torment Dungeon LEVEL 4 PH"] = {
190032,
},
["Leuchtpfötchen beschwören"] = {
190035,
},
["Murkidan beschwören"] = {
190036,
},
["Teufelsblutstoß"] = {
190043,
},
["Teufelsblutverderbnis"] = {
190044,
190045,
},
["Cosmetic Trash Fel Beam [DO NOT TRANSLATE]"] = {
190046,
},
["Cosmetic Trash Void Beam [DO NOT TRANSLATE]"] = {
190047,
},
["Netherverderbnis"] = {
190049,
190341,
},
["Vale POI Event TRACKING"] = {
190055,
},
["EFF Area Trigger Dummy Timer Aura B"] = {
190056,
},
["Lavaverstärkte Waffen"] = {
190057,
190058,
},
["Von Sylvanas erschossen"] = {
190059,
190061,
},
["Fehlgeleitete Wut"] = {
190060,
},
["Alptraumeruption"] = {
190063,
190066,
200686,
},
["Teufelsfeuerelementarboss erschaffen"] = {
190065,
},
["Überquellende Teufelsenergie"] = {
190068,
190070,
190071,
190077,
},
["Himmelshornzyklon herbeirufen"] = {
190069,
},
["Zephyrus Clean-Up"] = {
190075,
},
["Zephyrus Closing Scene"] = {
190079,
},
["Unvollendete Bindung"] = {
190087,
190466,
326503,
326534,
326557,
326561,
326564,
},
["Special - Frost Death Knight Quest Launch"] = {
190092,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 01"] = {
190093,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 02"] = {
190095,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 03"] = {
190096,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 04"] = {
190097,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 01"] = {
190098,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 02"] = {
190099,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 03"] = {
190100,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 04"] = {
190101,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 01"] = {
190102,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 02"] = {
190103,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 03"] = {
190104,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 01"] = {
190105,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 02"] = {
190106,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 03"] = {
190107,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 04"] = {
190108,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 01"] = {
190109,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 02"] = {
190111,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 03"] = {
190112,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 04"] = {
190113,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 01"] = {
190114,
},
["Unterhaltung: Bradenbach - Thorntons"] = {
190116,
},
["Allow Phase 2 Spells"] = {
190117,
},
["Allow Phase 3 Spells"] = {
190118,
},
["Schreckenswachenangriff"] = {
190121,
},
["Giftpfeil"] = {
190122,
264402,
265651,
273119,
327539,
330037,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 02"] = {
190123,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 03"] = {
190124,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 04"] = {
190125,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 05"] = {
190126,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 01"] = {
190127,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 02"] = {
190128,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 03"] = {
190129,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 04"] = {
190130,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 01"] = {
190131,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 02"] = {
190134,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 03"] = {
190135,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 04"] = {
190136,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 05"] = {
190137,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 01"] = {
190138,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 02"] = {
190139,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 03"] = {
190140,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 04"] = {
190141,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 01"] = {
190142,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 02"] = {
190143,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 03"] = {
190144,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 04"] = {
190146,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 01"] = {
190147,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 02"] = {
190148,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 03"] = {
190149,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 01"] = {
190150,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 02"] = {
190151,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 03"] = {
190152,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 04"] = {
190153,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 01"] = {
190154,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 02"] = {
190155,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 03"] = {
190156,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 04"] = {
190157,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 01"] = {
190158,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 02"] = {
190159,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 03"] = {
190160,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 04"] = {
190162,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 05"] = {
190163,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 01"] = {
190164,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 02"] = {
190165,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 03"] = {
190166,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 04"] = {
190167,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 01"] = {
190168,
},
["Instabile Zephyriumladung"] = {
190169,
190174,
190175,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 02"] = {
190170,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 03"] = {
190171,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 04"] = {
190172,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 05"] = {
190173,
},
["Havi verwandelt sich in Odyn"] = {
190176,
},
["Transform Trigger"] = {
190178,
},
["Kill Credit: Burn the Candle at Both Ends"] = {
190179,
},
["Schatzkarte erwerben: Tanaandschungel"] = {
190180,
},
["Magieentzug"] = {
190182,
248857,
250179,
},
["Ritualist Fel Orb Bunny Ping"] = {
190183,
},
["Death Gate Teleport Prep"] = {
190184,
},
["Teleport-Timer"] = {
190186,
},
["Legion Scaling Aura"] = {
190188,
},
["Belohnungstruhe beschwören"] = {
190189,
195706,
},
["Schwerer Schraubenschlüssel"] = {
190190,
},
["Cosmetic - Fel Missiles"] = {
190191,
},
["Gnomischer Rückstoßschild"] = {
190192,
},
["Alptraumatem"] = {
190193,
190197,
190206,
192754,
197049,
197056,
197503,
204667,
208291,
208292,
215821,
218824,
315440,
412888,
},
["Dämonischer Rückschlag"] = {
190194,
},
["Totem kanalisieren"] = {
190199,
},
["Säbler einfangen"] = {
190200,
},
["Transformation: Kristallzorn"] = {
190208,
},
["Alptraumtotemaura"] = {
190209,
},
["Mit Schildkröte anfreunden"] = {
190210,
},
["Aura des verderbten Mondklaue"] = {
190211,
},
["Generic - Unarmed Attack Melee Instakill"] = {
190213,
},
["Gryphon Rider Dummy Aura"] = {
190215,
190219,
},
["Greifenreiter pingen"] = {
190216,
190217,
190221,
190222,
},
["Verdammnisfeuerschutz"] = {
190227,
},
["Bombardement herbeirufen!"] = {
190228,
},
["Rachsüchtiger Rückzug"] = {
190229,
195327,
198793,
198795,
198813,
200899,
218205,
232709,
290291,
290292,
344866,
1227875,
1227882,
1227892,
},
["Sprenggeschosse"] = {
190240,
190242,
190243,
190249,
},
["6.2 Shipyard - Replace Destroyer Blueprint"] = {
190241,
},
["[UNUSED]"] = {
190245,
192343,
192382,
192554,
192555,
196678,
282847,
},
["6.2 Shipyard - Replace Blast Furnace Blueprint"] = {
190247,
},
["Rescue Townie Dummy Ping Self"] = {
190260,
},
["Herz des Sturmdrachen"] = {
190276,
},
["Stange"] = {
190279,
279916,
},
["Storm Dragon Heart Lightning FX"] = {
190285,
},
["Jungtier retten"] = {
190286,
},
["Gerettetes Jungtier beschwören"] = {
190288,
192608,
},
["Regelmäßiges Verlassen des geretteten Jungtiers"] = {
190290,
},
["Test Charge"] = {
190293,
},
["Pirscher beschwören"] = {
190294,
223867,
},
["Prankenhiebsprung"] = {
190297,
190298,
194881,
207876,
1251569,
},
["Wächtersalut"] = {
190299,
190318,
},
["Flitzen"] = {
190302,
190304,
354760,
},
["Leuchtpfötchen"] = {
190303,
},
["Mythic Phase Combat Channel"] = {
190310,
},
["Shalis Dunkeljäger"] = {
190311,
},
["Netheraszendenz"] = {
190313,
190314,
190327,
},
["Schattenbrandschuss"] = {
190315,
278027,
284051,
330062,
330063,
331254,
331416,
},
["Knockback [Do Not Translate]"] = {
190322,
},
["Ausreißen"] = {
190324,
},
["Spielercharakter mitteilen, mein Herz herauszureißen"] = {
190328,
},
["Helbrims Spezial"] = {
190337,
},
["Portal nach Tanaan"] = {
190343,
},
["Sofort töten"] = {
190345,
195625,
213303,
233218,
419503,
420645,
456976,
1228328,
1290726,
},
["Dummy to Elothir Bunny"] = {
190352,
},
["Argentumkriegshorn"] = {
190359,
190360,
},
["Nightmare Corruption Spreading Melee ability [PH]"] = {
190361,
},
["Nightmare Corruption Spreading Ranged ability [PH]"] = {
190363,
},
["Subbed in Melee ability [PH]"] = {
190365,
},
["Subbed in Ranged ability [PH]"] = {
190366,
},
["Jale beschwören"] = {
190369,
190370,
},
["11th Anniversary Test Spell"] = {
190378,
},
["Massenmahlung - Frostwurz"] = {
190381,
},
["Massenmahlung - Feuerwurz"] = {
190382,
},
["Massenmahlung - Gorgrondfliegenfalle"] = {
190383,
},
["Massenmahlung - Sternenblume"] = {
190384,
},
["Massenmahlung - Nagrandpfeilkelch"] = {
190385,
},
["Massenmahlung - Taladororchidee"] = {
190386,
},
["Beschwörer -> Mannoroth"] = {
190393,
},
["Gebündelte Schatten"] = {
190398,
},
["Berührung der Legion"] = {
190400,
},
["Schreie des Wahnsinns"] = {
190406,
190407,
},
["Chakram im Flug - Rechts"] = {
190409,
},
["Wirbelnde Gleve"] = {
190410,
196829,
196830,
203482,
203639,
290066,
290067,
314491,
},
["Chakram im Flug - Links"] = {
190412,
},
["Seelenregeneration"] = {
190413,
},
["Erschaffen: Gesundheit auf 1 und Status auf Tot festsetzen"] = {
190425,
},
["Chakram angekommen - Waffenhand"] = {
190431,
},
["Chakram angekommen - Schildhand"] = {
190432,
},
["Ambrosiadunst"] = {
190434,
},
["Kleintierwurf"] = {
190436,
},
["Area Trigger"] = {
190437,
190438,
197825,
212757,
233540,
250444,
287902,
287903,
287904,
287905,
287906,
287907,
287908,
287909,
287910,
287911,
287912,
287913,
287953,
287954,
287955,
287956,
287957,
287958,
287959,
287960,
287961,
287962,
287963,
287964,
287965,
287966,
326959,
327954,
344233,
414860,
422349,
},
["Relikt entziehen"] = {
190442,
},
["Schützendes Chakram"] = {
190443,
},
["Mana entfesseln"] = {
190450,
},
["Zähne zusammenbeißen"] = {
190456,
243355,
316778,
1277297,
},
["Führung der Windläufer"] = {
190457,
378905,
424571,
},
["Die Hintertür"] = {
190465,
},
["Ausgerufener Schuss"] = {
190467,
},
["Occulus"] = {
190476,
},
["Schwebendes Fragment"] = {
190483,
},
["Soul 01"] = {
190484,
},
["Moozy"] = {
190491,
191226,
},
["Work"] = {
190496,
},
["Soul 02"] = {
190500,
},
["Soul 03"] = {
190501,
},
["Nether Portal FX"] = {
190502,
},
["Heilender Panzer"] = {
190503,
203924,
},
["Brodelnde Verderbnis"] = {
190506,
190508,
190510,
190511,
190512,
190513,
190518,
190519,
190521,
190524,
190525,
190530,
190589,
190590,
223490,
224114,
224115,
224116,
316036,
316056,
316062,
},
["Totem des Sturms - Lavaverstärkung"] = {
190507,
},
["Überleben des Stärkeren"] = {
190514,
190515,
203965,
264735,
281195,
400926,
},
["Netherportal beschwören"] = {
190517,
},
["Seelenbewahrer"] = {
190531,
317361,
317984,
318346,
318424,
321415,
324466,
324467,
324470,
327192,
330521,
335791,
335792,
339505,
339506,
343511,
343640,
343977,
343978,
344832,
346784,
350136,
},
["Blubbernder Pusteltrank"] = {
190532,
},
["Baby beschwören"] = {
190545,
},
["Dragon Hologram Visual"] = {
190546,
},
["Eier sammeln"] = {
190547,
},
["Murlocteile sammeln"] = {
190548,
},
["Rulers Hologram Visual"] = {
190549,
},
["Galle"] = {
190551,
190552,
316258,
316259,
},
["Spinneneierbeutel sammeln"] = {
190554,
},
["Hologramm des Spielercharakters"] = {
190556,
},
["Summon Kings Controller"] = {
190557,
},
["Cosmetic - Fel Beam"] = {
190558,
236739,
},
["Glas mit Spinnen"] = {
190559,
239943,
},
["Kriegerkönig beschwören"] = {
190560,
},
["Mystischen König beschwören"] = {
190561,
},
["König der Drachenreiter beschwören"] = {
190562,
},
["Königin der Schildmaiden beschwören"] = {
190563,
},
["Kings Move Trigger"] = {
190564,
},
["Kings Point Trigger"] = {
190565,
},
["Kings Despawn Trigger"] = {
190566,
},
["Demoralisiert"] = {
190570,
228466,
1217530,
1264094,
1264795,
},
["Pallas"] = {
190583,
},
["Rutengängerin Schönbrunn"] = {
190584,
},
["Sonnenpriester Vayx"] = {
190585,
},
["Magnar aktiviert alles"] = {
190588,
},
["Tor"] = {
190592,
190593,
190594,
190846,
190847,
190848,
190849,
191220,
191221,
191223,
191224,
195835,
227391,
229063,
232909,
233475,
253771,
253772,
253773,
253774,
254464,
257872,
323343,
334270,
339417,
341339,
344641,
372267,
1227727,
1227890,
1227899,
1229522,
1230344,
1230367,
1230597,
1230598,
1230806,
1230808,
1233319,
1233363,
1233373,
1234803,
1239568,
1239573,
1239576,
1239580,
1239638,
1239639,
1240107,
1240149,
1240589,
1241130,
1247095,
1247630,
1247631,
1247697,
1247700,
1247704,
1247706,
1247707,
1247708,
1249898,
1249899,
1249900,
1249901,
1249902,
1250249,
1250250,
1251035,
1295293,
1295331,
1299355,
1299362,
1300340,
1301301,
1301630,
1301632,
},
["Yseras Erlösung"] = {
190595,
},
["Alptraumbestie beschwören"] = {
190597,
},
["Engulfed Felstalker Cosmetics"] = {
190600,
},
["Experimentelles Teufelsextrakt"] = {
190603,
},
["Teufelslohenkugel"] = {
190604,
190620,
239320,
239323,
239326,
},
["Ölbohrplattform bauen"] = {
190606,
},
["Fel Orb Cosmetics"] = {
190609,
},
["Angriff auf Mardum: Explosion des Legionsportals"] = {
190610,
},
["Teufelserfüllte Spinnweben"] = {
190611,
190612,
190613,
192573,
},
["Korrosives Teufelsgift"] = {
190616,
},
["Verderbte Überwucherung"] = {
190617,
190624,
192562,
192702,
},
["Temporale Macht"] = {
190623,
},
["Seelenverbindungsheilung"] = {
190625,
},
["Bündel binden"] = {
190626,
},
["Rutengängerin Großfunk"] = {
190631,
},
["Bahnbrecher"] = {
190632,
199921,
231390,
261678,
441347,
441348,
441352,
441355,
441357,
444849,
},
["Saberonlehren: Bahnbrecher"] = {
190633,
},
["Standarte von Vol'jins Kopfjägern"] = {
190634,
},
["Standarte der Hand des Propheten"] = {
190639,
},
["Standarte der Säbelzahnpirscher"] = {
190640,
},
["Standarte des Ordens der Erwachten"] = {
190641,
},
["Sturmverstärkte Waffen"] = {
190648,
},
["Feuerverstärkte Waffen"] = {
190649,
},
["Mal des Lichkönigs"] = {
190652,
191295,
},
["Zeremonielle Roben von Karabor"] = {
190653,
190657,
},
["Schlachtrüstung des Frostwolfkämpfers"] = {
190655,
190660,
},
["Drogbar \"Fishing\" Throw"] = {
190671,
196121,
},
["Drogbar \"Fishing\" Smash"] = {
190672,
},
["Seelengesättigt"] = {
190674,
254341,
254347,
},
["Drogbar \"Fishing\" Mouth Fling"] = {
190675,
196123,
},
["Foliant der Kaldorei"] = {
190677,
},
["Flammender Feuerfalke"] = {
190681,
},
["Wildes Tigerjunges"] = {
190682,
},
["Mystic King Channel"] = {
190685,
},
["Quelle des Chaos beschwören"] = {
190686,
190726,
},
["Stachelhölleneber"] = {
190690,
},
["Seelenvortex"] = {
190693,
204462,
204465,
204493,
204499,
206757,
206765,
206883,
206884,
206885,
208581,
295857,
},
["BOT - Stats - Enchants"] = {
190695,
},
["Teufelskracher"] = {
190697,
190700,
190702,
200538,
200541,
200552,
200559,
},
["Quelle des Chaos"] = {
190698,
190703,
190706,
190721,
},
["Steuerung: Drachenbeschwörung"] = {
190707,
},
["Verzaubertes Huhn"] = {
190710,
},
["Verstärkter Zorn"] = {
190712,
},
["Dragons Powered Visual"] = {
190715,
},
["Bluttotemtauren beschwören"] = {
190716,
},
["Wackliger Schlitten"] = {
190720,
},
["Baine Bluthuf herbeirufen"] = {
190729,
326294,
326295,
},
["Geistwandler Ebenhorn herbeirufen"] = {
190730,
191562,
},
["Mayla ist in der Nähe"] = {
190731,
191564,
},
["Kriegsharnisch"] = {
190732,
193918,
244142,
},
["Meisterschaft: Koryphäe"] = {
190740,
},
["Eye On the Prize: Inquisitor Baleful Dies 01"] = {
190742,
},
["Kings Powered Visual"] = {
190745,
},
["Ansammeln"] = {
190746,
},
["Dragon Roar Trigger"] = {
190749,
},
["Dragon Breath Trigger"] = {
190750,
},
["Entfesselter Wille"] = {
190751,
},
["Drachenatem"] = {
190752,
191773,
},
["Waffenöl des Teufelsbrechers"] = {
190755,
},
["Check for Players Aura - 30 Yards"] = {
190756,
},
["BOT - Universal Potion - 6.x"] = {
190757,
},
["Storm Visual"] = {
190758,
},
["Todesrune aufladen"] = {
190759,
192559,
},
["Zeradar Spawn Visual"] = {
190760,
},
["Zeradar Focus"] = {
190761,
},
["Zeradar"] = {
190762,
},
["Watchers Powered Visual"] = {
190763,
},
["Psi-Schockwelle"] = {
190764,
},
["Passiv (Murkidan)"] = {
190766,
190767,
},
["Hologrammaktivierung"] = {
190773,
},
["Salbe extrahieren"] = {
190775,
},
["Socrethars Notstand"] = {
190776,
},
["Ashbringer Credit"] = {
190777,
},
["Göttliches Ross"] = {
190784,
220509,
221883,
221885,
221886,
221887,
254471,
254472,
254473,
254474,
276111,
276112,
294133,
317911,
348489,
353094,
363608,
433693,
453804,
1253723,
1253874,
1253881,
1272854,
1289616,
1289617,
},
["Teufelsei mit Speck"] = {
190788,
190829,
190834,
},
["Blackout abbrechen"] = {
190790,
},
["6.1 Legendary Cinematic"] = {
190791,
190792,
},
["Enter the Illidari: Coilskar - Play Scene"] = {
190793,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Leichenfänger"] = {
190805,
1264787,
1275454,
},
["Beute suchen"] = {
190809,
190810,
190811,
299843,
},
["Rune Visual"] = {
190814,
223037,
320438,
320440,
320441,
320442,
376897,
376902,
376903,
376904,
},
["Aaswelle"] = {
190816,
208658,
208671,
208672,
},
["Netherfalle"] = {
190820,
},
["Verzerrte Dunkelheit"] = {
190821,
},
["Gnollkostüm"] = {
190826,
},
["Aufblasbarer Donnerzorn"] = {
190831,
},
["Edelkostüm: van Cleef"] = {
190837,
},
["3% Credit"] = {
190839,
},
["2% Credit"] = {
190840,
193190,
},
["Enter the Illidari: Shivarra - Play Scene"] = {
190851,
},
["Erbstück von Haus Windläufer"] = {
190852,
190854,
},
["Trefft Furorion"] = {
190864,
},
["Wort des kritischen Treffers"] = {
190866,
190992,
191009,
},
["Wort des Tempos"] = {
190867,
190993,
191010,
},
["Wort der Meisterschaft"] = {
190868,
190994,
191011,
},
["Wort der Vielseitigkeit"] = {
190869,
190995,
191012,
211546,
},
["Bindung des kritischen Treffers"] = {
190870,
190996,
191013,
},
["Bindung des Tempos"] = {
190871,
190997,
191014,
},
["Bindung der Meisterschaft"] = {
190872,
190998,
191015,
},
["Bindung der Vielseitigkeit"] = {
190873,
190999,
191016,
},
["Wort der Stärke"] = {
190874,
191000,
191017,
},
["Wort der Beweglichkeit"] = {
190875,
191001,
191018,
},
["Wort der Intelligenz"] = {
190876,
191002,
191019,
},
["Bindung der Stärke"] = {
190877,
191003,
191020,
},
["Bindung der Beweglichkeit"] = {
190878,
191004,
191021,
},
["Bindung der Intelligenz"] = {
190879,
191005,
191022,
},
["Chain Dummy Beam"] = {
190880,
},
["Furorions Verwandlung"] = {
190882,
372334,
373043,
373342,
373397,
373399,
373400,
},
["Kill Credit: Ebyssian"] = {
190885,
},
["Lord Maxwell Tyrosus beschwören"] = {
190886,
216037,
216261,
},
["Mal der Klaue"] = {
190888,
190892,
190909,
191006,
191023,
},
["Mal der fernen Armee"] = {
190889,
190893,
191007,
191024,
191380,
},
["Mal des verborgenen Satyrs"] = {
190890,
190894,
191008,
191025,
191080,
191259,
},
["Horn von Helheim"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["Alptraumschuss"] = {
190897,
},
["Wurfmesser"] = {
190898,
191026,
191029,
},
["Oakin Eisenstier beschwören"] = {
190902,
190903,
},
["Yotnars Segen"] = {
190904,
190905,
},
["Trial of Might Credit"] = {
190908,
},
["Lalla Hellzwirn beim Teleportieren zusehen"] = {
190912,
},
["Vrykul Spirit Spawn Cosmetics"] = {
190918,
},
["Wächterkugeln"] = {
190919,
190921,
190940,
190942,
},
["Rotschattige Aura"] = {
190924,
},
["Spinnenbegleiter beschwören"] = {
190926,
},
["Tod des Titanenverteidigers"] = {
190930,
},
["Yotnars Kopf halten"] = {
190939,
},
["Yotnars Kopf werfen"] = {
190941,
},
["Scene Tracker"] = {
190944,
190964,
},
["Create Area Trigger - XP"] = {
190946,
},
["Gottkönig beschwören"] = {
190947,
},
["Gottkönigportal"] = {
190948,
},
["Segen des Plünderers"] = {
190949,
190954,
},
["Segen des Edelsteinsuchers"] = {
190950,
190955,
},
["Segen des Ernters"] = {
190951,
190956,
},
["Segen des Schlächters"] = {
190952,
190957,
},
["Create Area Trigger - Rep"] = {
190961,
},
["Create Area Trigger - Artifact XP"] = {
190962,
},
["Create Area Trigger - Trade Mats"] = {
190963,
},
["Teleport von der Prüfungshöhle zur kleinen Höhle"] = {
190967,
190983,
196790,
},
["Mysteriöses Gebräu"] = {
190968,
},
["Mysteriöses Gebräu entfernt"] = {
190969,
},
["Schnellere Kräuterkunde"] = {
190970,
255034,
},
["Schnellerer Bergbau"] = {
190971,
255037,
},
["Seelensense"] = {
190972,
190975,
205350,
306771,
327967,
333722,
343593,
343597,
343599,
343601,
343603,
},
["Schnelleres Kürschnern"] = {
190973,
255038,
},
["Schnellere Vermessung"] = {
190974,
255039,
},
["Todeshauerteufelseber"] = {
190977,
},
["Fauststoß der Drogbar"] = {
190980,
},
["Kräuterkunde der Verheerten Inseln"] = {
190988,
265832,
},
["Bergbau der Verheerten Inseln"] = {
190989,
265850,
},
["Kürschnerei der Verheerten Inseln"] = {
190990,
265868,
},
["Vermessung der Verheerten Inseln"] = {
190991,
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
["Windpfeil"] = {
191043,
387021,
},
["Lunarmacht - Steuerung"] = {
191046,
},
["test spell for patt"] = {
191047,
},
["Ruf des Jägers"] = {
191048,
191070,
191323,
210642,
301722,
},
["Schwimmrennen"] = {
191049,
},
["Schlafende Statue"] = {
191054,
191821,
},
["In Ketten gelegt"] = {
191057,
229157,
229367,
230347,
235205,
235207,
235208,
235210,
247913,
253251,
270388,
271027,
299155,
300162,
300163,
300165,
301788,
432223,
432231,
432232,
1224585,
},
["Ruf des Jägers, regelmäßig"] = {
191060,
},
["Windpfeilsalve"] = {
191061,
},
["Shadowy Ghost Cosmetic Spell Blue"] = {
191065,
},
["Taurentrommler"] = {
191069,
},
["Verzauberter Kessel"] = {
191071,
191074,
},
["Verzauberte Fackel"] = {
191072,
191075,
},
["Verzauberter Stift"] = {
191073,
191076,
},
["Leyschocker"] = {
191077,
222924,
},
["Leylichtkohlenpfanne"] = {
191078,
223297,
},
["Waffen präsentieren"] = {
191084,
191090,
},
["INTERNAL BOT - 10 Minute Drain"] = {
191085,
},
["Verbannung nach Tiefenheim"] = {
191088,
},
["Give Me Sight Beyond Sight: Clear Spectral Sight Cooldown"] = {
191092,
},
["Give Me Sight Beyond Sight: Cancel Periodic Trigger Aura"] = {
191096,
},
["Wurfwirbel"] = {
191102,
},
["Echo der Titanen"] = {
191103,
},
["Tyrannin Velhari (Winterhauch)"] = {
191105,
},
["Echo von Helheim"] = {
191106,
},
["The Merry Reaver"] = {
191107,
},
["Echo des Sturms"] = {
191108,
},
["Navarrogg beschwören"] = {
191109,
191110,
192536,
192537,
206897,
206898,
233558,
233559,
},
["Give Me Sight Beyond Sight: Jace Darkweaver Option 1 Gossip"] = {
191126,
},
["Wirbelnde Stürme"] = {
191127,
191149,
191160,
191162,
210845,
},
["Uralter Vollstrecker (Winterhauch)"] = {
191128,
},
["Uralter Vorbote (Winterhauch)"] = {
191129,
},
["Uralter Souverän (Winterhauch)"] = {
191130,
},
["Wolf Pack Attack: Critter Taunt 01"] = {
191133,
},
["Wilder Schneeball"] = {
191135,
},
["Spirit Lodge Conversation"] = {
191142,
195622,
},
["Allgemeine magische Unsichtbarkeit"] = {
191143,
},
["Kinder retten"] = {
191145,
},
["Wolf Pack Attack: Critter Taunt 02"] = {
191147,
},
["Mayla Hochberg beschwören"] = {
191148,
207991,
},
["Morashus Geist"] = {
191152,
},
["OLD - Teleport Warrior to Suicide Mission"] = {
191154,
},
["Ebonhorn Escort Control"] = {
191155,
191156,
},
["Kugellicht entziehen"] = {
191159,
191166,
191169,
191171,
},
["Teufelskugel beschwören"] = {
191161,
},
["Kleintierzerstreuung"] = {
191163,
196973,
},
["Schneekugel"] = {
191165,
219624,
219626,
219643,
219644,
219645,
246235,
246236,
252267,
252268,
253969,
253973,
1216698,
},
["Ebonhorn Escort Clean Up"] = {
191172,
},
["Drogbarhanteln - Schulterdrücken"] = {
191173,
},
["Dämonische Unsichtbarkeit"] = {
191174,
191175,
214510,
},
["Endothermischer Strahler"] = {
191176,
},
["Kill Credit: Spoke with Odyn"] = {
191178,
},
["Turnierregeln aktiv"] = {
191180,
},
["Schneeexplosion"] = {
191181,
},
["Teufelskriecher: Netzkanalisierung beim Hinablassen von der Decke"] = {
191183,
},
["Sturmnova"] = {
191186,
191187,
382434,
382449,
385120,
390463,
390464,
390465,
},
["Edelkostüm: Todesschwinge"] = {
191194,
},
["Gargoylekostüm"] = {
191204,
191210,
},
["Neruberkostüm"] = {
191205,
191211,
},
["Kostüm: Modriges Geschöpf"] = {
191206,
191208,
},
["Lodernder Schlag"] = {
191207,
233048,
252005,
288368,
},
["Sprudelnder Apfelmost"] = {
191212,
},
["Gelber Schneeball"] = {
191214,
},
["Illusion: Klauen des Winters"] = {
191215,
217452,
},
["Herz wird herausgerissen"] = {
191217,
},
["Chieftain Escort Clean Up"] = {
191218,
},
["\"Wonniges Wichtelchen\""] = {
191219,
},
["Owl Statue Visual"] = {
191235,
191287,
191297,
},
["Einführung in das Leysteinschmieden"] = {
191237,
},
["Haftbombe"] = {
191241,
191244,
220931,
220932,
275704,
275705,
275707,
275727,
391671,
391673,
1214715,
1214716,
1214718,
1214724,
1262390,
1262391,
},
["Cosmetic - Emote - Eat Cookie"] = {
191242,
},
["Leysteinschmieden für Neulinge"] = {
191243,
},
["Rückenwind der Val'kyr"] = {
191245,
},
["Verbannung Todesschwinges"] = {
191254,
194994,
},
["Create Shipment - Shipyard - Destroyer - Tutorial 2"] = {
191256,
191372,
},
["Clear Valgrin Action Buttons"] = {
191257,
},
["Alptraumwichtel erschaffen"] = {
191262,
},
["Cosmetic - Bomb in Disguise"] = {
191277,
},
["Cosmetic - Dynamite Robot"] = {
191280,
},
["Eisensalpeter"] = {
191282,
},
["Horn der Ehre"] = {
191284,
228012,
228871,
228874,
},
["Merkwürdiges Geschenk"] = {
191285,
191291,
191298,
191299,
},
["Flammender Mörser"] = {
191289,
191290,
},
["Kostümierte Kämpfer aktivieren"] = {
191300,
},
["Schlotterglimmen aktivieren"] = {
191301,
},
["Schaurige Gäste aktivieren"] = {
191302,
},
["Hexenbräu aktivieren"] = {
191303,
},
["Gruselige Kriecher aktivieren"] = {
191304,
},
["Festtagspaket: Lichterloh"] = {
191305,
},
["Bäume und Geschenke"] = {
191306,
},
["Schlitten und Schneekämpfer"] = {
191307,
},
["Wachen und Criswold"] = {
191308,
},
["Mistelzweig und Strümpfe"] = {
191309,
},
["Diener von Grumpus"] = {
191314,
},
["Orders for Your Captains: Play Scene - Ashtongue"] = {
191315,
},
["Horn der Hallen der Tapferkeit"] = {
191318,
191322,
191327,
},
["Pläne: Leysteinbrustplatte"] = {
191324,
},
["Odem der Verderbnis"] = {
191325,
191326,
199329,
199332,
337741,
339393,
339397,
339398,
1305395,
},
["Pläne: Leysteinstulpen"] = {
191330,
},
["Pläne: Leysteinhufplatten"] = {
191331,
},
["Stimmungsbombe"] = {
191332,
},
["Kill Credit: Naval Equipment Gossip"] = {
191333,
},
["Meisterschaft: Jagdbegleiter"] = {
191334,
},
["Jagdbegleiter"] = {
191335,
191336,
201096,
376280,
},
["Liste mit Plänen: Fortgeschrittenes Leyschmieden"] = {
191338,
},
["Tödliche Volltreffer"] = {
191339,
191342,
},
["Spirit Bomb Effect"] = {
191340,
},
["Explosion arkaner Energie"] = {
191343,
},
["Vault Credit"] = {
191346,
},
["Kill Credit: Forged Weapon"] = {
191347,
},
["Pläne: Leysteinarmschützer"] = {
191348,
},
["Kristallzorn"] = {
191350,
},
["Flugzustand des Schreckenslords"] = {
191351,
},
["Pläne: Leysteinbeinschützer"] = {
191354,
},
["Wunden lecken"] = {
191379,
200561,
235060,
},
["Stechende Splitter"] = {
191395,
191396,
191417,
191418,
191422,
226291,
226296,
226303,
226304,
226305,
259959,
259960,
370764,
370765,
},
["Animalische Gerissenheit"] = {
191397,
},
["Theaterszene: Gryan & Tirion - Grabrede"] = {
191398,
191399,
},
["Orders for Your Captains: Play Scene - Coilskar"] = {
191400,
},
["Schnappschuss"] = {
191401,
},
["Orders for Your Captains: Play Scene - Shivarra"] = {
191402,
},
["Teuflisches Donnergrollen"] = {
191403,
},
["Throw Ball Check"] = {
191404,
},
["Königliche Vorladung"] = {
191405,
191467,
},
["Animalische Wildheit"] = {
191413,
},
["Animalische Hartnäckigkeit"] = {
191414,
},
["Und ihr werdet uns erkennen an der Spur der Toten"] = {
191415,
},
["Qualstrahl"] = {
191416,
431333,
},
["Mantel des sicheren Todes"] = {
191419,
334949,
},
["Teuflisches Zischen"] = {
191423,
},
["Send Order Formation Celebration Event"] = {
191424,
},
["Aschenmauljunges"] = {
191425,
},
["Play Scene: Death Knight - Order Pronouncement Speech"] = {
191426,
},
["Svena beschwören"] = {
191431,
},
["Bruch"] = {
191435,
193505,
198752,
198891,
227202,
398447,
398448,
398449,
398450,
398451,
400381,
420939,
420940,
420941,
1269468,
1269469,
1269470,
1270968,
},
["Faule Berührung"] = {
191442,
390275,
390276,
},
["Cleanup Clones"] = {
191445,
},
["Bäm, Bäm Bäm!"] = {
191447,
191448,
191468,
},
["Stoppt das Bombardement: Beschuss durch den Verwüster der Legion"] = {
191454,
},
["Quest Credit - Leyweaver Erenyi"] = {
191458,
},
["Leyschmieden der Eisenhörner"] = {
191462,
},
["Klingentänzer erschaffen"] = {
191463,
},
["Vantusrune: Ursoc"] = {
191464,
192808,
192860,
192891,
208843,
},
["Überflug"] = {
191465,
},
["Illidariverstärkung"] = {
191466,
236780,
237196,
238015,
},
["Himmelssprung nach Dalaran"] = {
191473,
191474,
},
["Himmelssprung des Kriegers - Einschlag visuell"] = {
191477,
},
["Schlachtenfürst Gaardoun befreien"] = {
191481,
},
["INTERNAL BOT - 5 Minute Drain"] = {
191482,
},
["Kreuzzug der Finsternis"] = {
191488,
},
["Geißelt die Ungläubigen"] = {
191492,
191494,
265147,
269357,
},
["Die Erde erzittert"] = {
191499,
},
["Check if Docks are Already Built"] = {
191500,
},
["Lavaüberfluss"] = {
191504,
},
["Elementarist"] = {
191512,
1260667,
},
["Cosmetic - Emote - Eat Snowball"] = {
191518,
},
["Anhänger: Hochlord Darion Mograine"] = {
191521,
},
["Meisterschaft: Unzertrennlich"] = {
191528,
191529,
},
["Black Hole Knockback"] = {
191536,
},
["Nahkampf aussetzen"] = {
191541,
191585,
230045,
296344,
301621,
},
["Helheim"] = {
191542,
191543,
191558,
191559,
191560,
191806,
191835,
191849,
194496,
196024,
196025,
201147,
203081,
203154,
},
["Ass der Herrschaft"] = {
191545,
},
["Schreckensdünger"] = {
191546,
},
["Zwei der Herrschaft"] = {
191548,
},
["Drei der Herrschaft"] = {
191549,
},
["Vier der Herrschaft"] = {
191550,
},
["Fünf der Herrschaft"] = {
191551,
},
["Sechs der Herrschaft"] = {
191552,
},
["Sieben der Herrschaft"] = {
191553,
},
["Acht der Herrschaft"] = {
191554,
},
["Brann Bronzebart herbeirufen"] = {
191561,
226782,
},
["Herrschaftskartenset"] = {
191563,
191654,
},
["Tödliche Widerstandskraft"] = {
191565,
},
["Stoppt das Bombardement: Frostzustand des Verwüsters"] = {
191568,
},
["Schutz der Elemente"] = {
191569,
},
["Schamanistische Heilung"] = {
191580,
191582,
191591,
},
["Bösen Saris erschaffen"] = {
191583,
},
["Unheilige Standhaftigkeit"] = {
191584,
389682,
},
["Virulente Seuche"] = {
191587,
263691,
441277,
},
["Runentätowierungen"] = {
191592,
191593,
191594,
224466,
224467,
224468,
239106,
239107,
},
["Verderben"] = {
191595,
223620,
225042,
245040,
250623,
252250,
252255,
252256,
252257,
252310,
259032,
277169,
277170,
294262,
294263,
294273,
299674,
419144,
421922,
421923,
430443,
451395,
451396,
451397,
},
["Alptraumumschlungen"] = {
191596,
},
["Irdene Einstimmung"] = {
191598,
},
["Wurzeln zerstören"] = {
191601,
},
["Ass des Höllenfeuers"] = {
191603,
},
["Zwei des Höllenfeuers"] = {
191604,
},
["Drei des Höllenfeuers"] = {
191605,
},
["Vier des Höllenfeuers"] = {
191606,
},
["Fünf des Höllenfeuers"] = {
191607,
},
["Sechs des Höllenfeuers"] = {
191608,
},
["Sieben des Höllenfeuers"] = {
191609,
},
["Acht des Höllenfeuers"] = {
191610,
},
["Höllenfeuerkartenset"] = {
191611,
191655,
},
["Humpenschlag"] = {
191614,
},
["Ass der Verheißung"] = {
191615,
},
["Zwei der Verheißung"] = {
191616,
},
["Drei der Verheißung"] = {
191617,
},
["Vier der Verheißung"] = {
191618,
},
["Fünf der Verheißung"] = {
191619,
},
["Sechs der Verheißung"] = {
191620,
},
["Sieben der Verheißung"] = {
191621,
},
["Acht der Verheißung"] = {
191622,
},
["Verheißungskartenset"] = {
191623,
191656,
},
["Ass der Unsterblichkeit"] = {
191624,
},
["Zwei der Unsterblichkeit"] = {
191625,
},
["Drei der Unsterblichkeit"] = {
191626,
},
["Vier der Unsterblichkeit"] = {
191627,
},
["Fünf der Unsterblichkeit"] = {
191628,
},
["Sechs der Unsterblichkeit"] = {
191629,
},
["Sieben der Unsterblichkeit"] = {
191630,
},
["Acht der Unsterblichkeit"] = {
191631,
},
["Unsterblichkeitskartenset"] = {
191632,
191657,
},
["Erhabener Himmelsschrecken"] = {
191633,
},
["Sturmhüter"] = {
191634,
205495,
214864,
320137,
350247,
383009,
392714,
392763,
},
["Portal zur Unterwelt"] = {
191636,
191637,
},
["Infizieren"] = {
191639,
277567,
277774,
277779,
277781,
277786,
277791,
277803,
278440,
278444,
278456,
353189,
360590,
442257,
442259,
443325,
443654,
443655,
443656,
443657,
450528,
1240586,
1308864,
1308865,
1309382,
1309398,
1311050,
1311053,
1312066,
},
["Pfadfinder von Draenor"] = {
191645,
329284,
},
["\"Pfadfinder von Draenor\" erlernen"] = {
191646,
},
["Beginn der Dämonenjäger"] = {
191649,
193284,
223536,
},
["Adaira Schmelzofen herbeirufen"] = {
191658,
},
["Dunkelmond-Karte der Legion"] = {
191659,
192859,
192890,
},
["Mischaura"] = {
191661,
},
["Enter the Illidari: Summon Ashtongue Stalker"] = {
191662,
},
["Enter the Illidari: Shivarra - Soul Missiles 02"] = {
191664,
},
["The Gauntlet Event: Devastator Bombardment to Random StringID 01"] = {
191666,
},
["Verwüsterbombardement"] = {
191667,
243699,
243700,
245035,
245036,
246223,
246231,
250915,
250916,
251186,
251205,
1238442,
},
["Auftritt der Illidari: Meeresruferin der Echsennarbe beschwören"] = {
191668,
},
["Spießrutenlaufereignis: Verwüsterbombardement zum Spieler"] = {
191669,
},
["Auftritt der Illidari: Zerstörerin der Shivarra beschwören"] = {
191671,
},
["Pläne: Leysteintaillenschutz"] = {
191674,
},
["The Invasion Begins: Banner Planted Client-Side Scene"] = {
191677,
},
["Aura des zuckenden Harpyieneis"] = {
191679,
},
["Zuckendes Harpyienei zertreten"] = {
191681,
},
["Virulenter Ausbruch"] = {
191685,
},
["Steinring werfen"] = {
191689,
},
["Pläne: Leysteinstiefel"] = {
191690,
},
["Violette Kerzenflamme"] = {
191695,
197784,
},
["Leuchtstein: Abbrechen"] = {
191699,
205642,
},
["Liste mit Plänen: Großmeisterliches Leyschmieden"] = {
191704,
},
["Kanu fahren"] = {
191714,
},
["Zorn der Stürme"] = {
191717,
268653,
268654,
268655,
268656,
268657,
268658,
268659,
268660,
268662,
268663,
268671,
270129,
270130,
270131,
276914,
276915,
276917,
},
["Gravitationskraft"] = {
191719,
191721,
205984,
214167,
214335,
1263403,
1263449,
1278245,
},
["Hungersnot"] = {
191727,
327092,
},
["Krieg"] = {
191728,
327096,
},
["Pestilenz"] = {
191729,
233614,
233631,
277234,
316278,
316279,
327093,
333413,
344716,
},
["Armeen der Verdammten"] = {
191731,
},
["Flimmern"] = {
191738,
212653,
227422,
227423,
228521,
228524,
236645,
1294067,
},
["Endlose Verdammnis"] = {
191741,
301709,
301716,
301717,
301729,
301748,
},
["Repeat Cast Arcane Intellect"] = {
191744,
},
["Geißel der Welten"] = {
191747,
191748,
},
["Giant Growth - 200%"] = {
191749,
},
["Nekrobombe"] = {
191758,
},
["Der Schlurfer"] = {
191760,
},
["Ping Scout"] = {
191763,
324529,
},
["Vor dem Wind"] = {
191769,
191770,
390865,
},
["6.2 Shipyard - Tutorial Part 4 - Summon - Alliance"] = {
191776,
191796,
},
["Mod Scale 200%"] = {
191779,
},
["Vethir Convo"] = {
191780,
},
["Arator beschwören"] = {
191782,
1232071,
1232073,
1232341,
},
["Verwundeter Wächter"] = {
191788,
},
["7.0 Dalaran - Apply Adverts to Player"] = {
191791,
},
["Verheerende Winde"] = {
191792,
191794,
191797,
191798,
191805,
192649,
217947,
218124,
218141,
218144,
218145,
218537,
218539,
225149,
367243,
451380,
451381,
451382,
451383,
451384,
},
["Duell 2"] = {
191793,
},
["Seuchengötzen"] = {
191795,
191810,
},
["Dämonengeister"] = {
191800,
191892,
201173,
207971,
234152,
240327,
240329,
240340,
},
["Vethir Talk Trigger"] = {
191801,
191802,
193485,
193493,
},
["Azsuna gewählt"] = {
191808,
},
["Val'sharah gewählt"] = {
191809,
},
["Sturmheim gewählt"] = {
191812,
},
["Den Hochberg gewählt"] = {
191813,
},
["Regen-Skybox aktivieren"] = {
191815,
},
["Blitz-Skybox aktivieren"] = {
191816,
},
["Hungerstatus von Silgryn"] = {
191817,
},
["Brücke sprengen"] = {
191819,
},
["Schlafender Geist"] = {
191820,
},
["Heftige Explosion"] = {
191823,
202765,
216833,
234707,
300095,
333225,
333253,
333255,
424913,
1290650,
},
["Schädel des Herumkommandierens"] = {
191824,
201095,
},
["Hungerstatus von Thalyssra"] = {
191825,
},
["Steinige Eruption"] = {
191826,
191834,
191836,
191852,
191854,
},
["Teufelskondensator zerstören"] = {
191827,
207501,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["Mehr Stimmung!"] = {
191830,
},
["Grapple Credit"] = {
191831,
},
["7.0 Dalaran - Rince Winded - Summon Angry Dog"] = {
191832,
},
["Despawn Non-Holiday Guards"] = {
191838,
},
["Tanküberprüfung"] = {
191842,
},
["Blume zum Gedenken"] = {
191846,
},
["Shieldmaiden Spawn Cosmetics"] = {
191851,
},
["Toxische Wunde"] = {
191855,
},
["Toxische Pfütze"] = {
191856,
191858,
1285495,
1286082,
1286084,
1286086,
},
["7.0 Dalaran - Angry Dog Interact"] = {
191860,
},
["Molten Regeneration [NEEDS VISUAL]"] = {
191862,
},
["Kein Schädel"] = {
191872,
},
["Rosalyn herbeirufen"] = {
191874,
},
["Rosalyn ist in der Nähe"] = {
191875,
},
["Demon Detainment: Weaken Demon 02"] = {
191879,
},
["Demon Detainment: Weaken Demon 01"] = {
191880,
},
["Pentaschlag"] = {
191883,
191884,
191885,
},
["Nebelschwall"] = {
191894,
328748,
343819,
347647,
},
["Animation Test - ArtMainLoop"] = {
191895,
192574,
},
["Olmyr The Enlightned - Spawn Cosmetics"] = {
191899,
},
["Gezackter Panzer"] = {
191904,
311121,
},
["Festsetzung"] = {
191905,
191925,
205596,
},
["Ronos' Spitzhacke"] = {
191910,
},
["Animation Test - ArtFistsLoop"] = {
191912,
192575,
},
["Animation Test - ArtDualLoop - Glaives"] = {
191913,
},
["Animation Test - ArtBowLoop"] = {
191914,
192577,
},
["Zuckerstange"] = {
191920,
},
["Death Knight - Order Formation"] = {
191921,
},
["Transformation: Erdzerreißer"] = {
191923,
},
["Mystische Machterfüllung: Heilig"] = {
191924,
192133,
192152,
},
["Runeneffekt"] = {
191926,
},
["Solsten - Spawn Cosmetics"] = {
191932,
192147,
},
["Begrüßung von Amal'thazad"] = {
191936,
191984,
},
["Arru zähmen"] = {
191937,
},
["Begrüßung von Lady Alistra"] = {
191939,
191986,
},
["Begrüßung von Lord Thorval"] = {
191940,
191985,
},
["Dunkelstöße"] = {
191941,
204151,
215658,
215659,
363073,
},
["Abbauverfahren: Leysteinvorkommen"] = {
191943,
191947,
191950,
},
["Abbauverfahren: Leysteinflöz"] = {
191944,
191951,
191952,
},
["Abbauverfahren: Lebender Leystein"] = {
191945,
191953,
191954,
},
["Dunkelstoß"] = {
191948,
191949,
},
["Besudelter Schlag"] = {
191955,
191974,
194242,
201714,
214720,
214721,
215589,
215590,
215591,
215592,
215593,
},
["Abbauverfahren: Teufelsschiefervorkommen"] = {
191956,
191957,
191958,
},
["Abbauverfahren: Teufelsschieferflöz"] = {
191959,
191961,
191963,
},
["Stachelspeer"] = {
191960,
191972,
191980,
192024,
194673,
194674,
198927,
201238,
215400,
265376,
},
["Belagerungssplitter"] = {
191962,
},
["Abbauverfahren: Lebender Teufelsschiefer"] = {
191964,
191965,
191966,
},
["Grumpling"] = {
191967,
},
["Abbauverfahren: Infernoschwefel"] = {
191968,
191969,
191971,
},
["Falscher Tod und Beschwörung des Kriegers"] = {
191979,
205720,
},
["Sturz des Kriegers in den Teleporter"] = {
191983,
193446,
},
["Zurückkehrender Geist"] = {
191993,
191996,
},
["Geschwächter Geist"] = {
191995,
},
["Angekettete Seele"] = {
191998,
305316,
305320,
307266,
307305,
308216,
},
["Dunkle Energien"] = {
191999,
204153,
204154,
},
["Mystische Machterfüllung: Donner"] = {
192008,
192132,
192150,
},
["Amateur Hour: Hunter Invis"] = {
192009,
},
["Hydrabrut beschwören"] = {
192010,
},
["Anhänger stationieren: Lord Maxwell Tyrosus"] = {
192011,
},
["Anhänger stationieren: Verteidiger Boros"] = {
192012,
},
["Anhänger stationieren: Aponi Lichtmähne"] = {
192013,
},
["Laterne der Dunkelheit"] = {
192015,
192019,
195460,
199825,
228619,
228621,
},
["Umhüllung der Konzentration"] = {
192016,
},
["Lichtspeer"] = {
192017,
198058,
198059,
198060,
198072,
198284,
198285,
198396,
200988,
202054,
202055,
202058,
214203,
221872,
227697,
227712,
227785,
228870,
233270,
406977,
406978,
406979,
406980,
423111,
423113,
423115,
423116,
441717,
},
["Kampfüberprüfung Ysera"] = {
192025,
192026,
},
["Wirbelnde Seelen"] = {
192032,
241118,
241645,
242898,
},
["Anhänger stationieren: Lady Liadrin"] = {
192036,
},
["Licht ausstoßen"] = {
192044,
192048,
192067,
192070,
192095,
192102,
214198,
214200,
228028,
228029,
228030,
},
["Zobelkralle erschaffen"] = {
192045,
},
["Ritualaura"] = {
192051,
231328,
231333,
},
["Schreie der Verzweiflung"] = {
192061,
},
["Bone Effect"] = {
192062,
},
["Mograine's Oath Quest Complete"] = {
192064,
},
["Magnar Conversation Finale"] = {
192065,
},
["Leichtfüßig"] = {
192066,
197166,
362510,
},
["Summon Bone Effect"] = {
192069,
},
["Totem des Windsturms"] = {
192077,
192078,
243002,
243003,
},
["Zur Himmelsfeste springen"] = {
192084,
192085,
216016,
},
["Drosseln der Alptraumbestie"] = {
192086,
},
["Brandattacke"] = {
192087,
268429,
},
["Agiler Geist"] = {
192088,
},
["Inaktiver Schredder"] = {
192093,
},
["Instabiler Elementar"] = {
192101,
},
["Gleve zurückholen"] = {
192105,
192107,
},
["Ritualschmettern"] = {
192110,
197731,
},
["Zerreißender Schrei"] = {
192115,
192116,
},
["Köder treten"] = {
192117,
},
["Rationen essen"] = {
192119,
},
["Segen des Nachtsäblers"] = {
192122,
},
["Mystische Machterfüllung: Fährtenleser"] = {
192130,
},
["On Felbat Wings: Unlearned Taxi Illidari Foothold --> The Fel Hammer"] = {
192136,
},
["Rückkehr zum Schwarzen Tempel: Quest abgeschlossen"] = {
192140,
},
["Rückkehr zum Schwarzen Tempel: Teleport"] = {
192141,
},
["Anhänger: Nazgrel"] = {
192144,
},
["Balnazzars Enthüllung"] = {
192145,
192146,
},
["Stein zerbrechen"] = {
192148,
286008,
286009,
},
["Anhängerin: Lynore Vindslag"] = {
192151,
},
["BITTE ÖFFNEN"] = {
192154,
193272,
},
["Beschwörung des Runensteins abbrechen"] = {
192159,
192160,
192161,
},
["Spektralspinner"] = {
192162,
},
["Sack mit Spinnen"] = {
192164,
192165,
},
["Sack mit spektralen Spinnen"] = {
192166,
192167,
},
["Banish (Blue) Chest"] = {
192168,
},
["Havi Conversation"] = {
192170,
},
["Schlachten"] = {
192171,
212436,
474002,
474003,
1234313,
1234317,
1252539,
},
["Rühren"] = {
192172,
192175,
251713,
256523,
257808,
259900,
311655,
412711,
425836,
},
["Boshafter Sturm"] = {
192173,
377466,
394849,
396679,
},
["Eintopf rühren"] = {
192176,
},
["Schreddernder Zyklon"] = {
192177,
192179,
192180,
192181,
192182,
192183,
192184,
},
["Navarrogg Teleport"] = {
192186,
},
["KI-Gehirn - KI-Bedürfnis - Bedürfnis entfernen (Punkte ignorieren)"] = {
192187,
},
["Free Altruis: Master"] = {
192192,
},
["Fragment des Willens"] = {
192197,
192207,
},
["Inhalt verifizieren"] = {
192199,
},
["Teleport: Hochberg"] = {
192201,
},
["Elende Seele"] = {
192209,
192212,
},
["Personal Clone Prevention Aura"] = {
192210,
192213,
},
["Bruchstück beschwören"] = {
192211,
192487,
192490,
},
["Beschwörung des Bruchstücks aufrechterhalten"] = {
192216,
192488,
192491,
},
["Keine Wächter"] = {
192221,
223202,
},
["Totem des flüssigen Magmas"] = {
192222,
192223,
192226,
},
["Münze der vielen Gesichter"] = {
192225,
},
["Their Numbers Are Legion: Bridge TH Conversation + Kill Credit"] = {
192228,
},
["Kanalwächter"] = {
192229,
223203,
},
["Flüssiges Magma"] = {
192231,
},
["7.0 Dalaran - Apply Shopkeeper Greet Advert"] = {
192232,
},
["Teufelsschutztrank"] = {
192233,
},
["Elementare Fusion"] = {
192235,
},
["Pläne: Dämonenstahlbarren"] = {
192236,
},
["Pläne: Dämonenstahlarmschützer"] = {
192239,
},
["PvP aktivieren"] = {
192243,
},
["PvP deaktivieren"] = {
192244,
},
["Cosmetic Holding Barrier"] = {
192245,
},
["Tosender Sturm"] = {
192246,
210797,
372524,
372526,
},
["Geketteter Zorn"] = {
192247,
},
["Personal Clone Event A 1"] = {
192248,
},
["BOT - Player Health Regen"] = {
192251,
},
["Seelenernter zerstören"] = {
192252,
195091,
201623,
231491,
},
["Ihre Zahl ist Legion: 2. Seelenernter zerstört - Geschoss"] = {
192256,
},
["Ihre Zahl ist Legion: Seelenfragment, Dämonenvariante"] = {
192258,
},
["Attrappe eingraben"] = {
192259,
192301,
},
["Mal des Pirschers"] = {
192260,
193548,
193564,
195696,
},
["Generic - Timer Aura - Duration from Points (Override in Milliseconds)"] = {
192261,
},
["Anspornen"] = {
192262,
},
["Sterbender Illidari"] = {
192264,
},
["Zusammenruf des Meisters"] = {
192265,
},
["Riverbend Approach"] = {
192268,
197459,
202106,
},
["Schildkrötenteile sammeln"] = {
192273,
},
["Enter the Illidari: Ashtongue - Quest Complete"] = {
192275,
},
["Blutproben sammeln"] = {
192276,
},
["Ende von 'Attrappe eingegraben'"] = {
192277,
},
["Structure Stabilizer Presence Test"] = {
192279,
},
["Koltira beschwören"] = {
192285,
192286,
192290,
},
["Ein Augenschmaus"] = {
192287,
192333,
},
["Anhänger der Todesritter beschwören"] = {
192292,
},
["Teleport: Die Porträtgalerie"] = {
192293,
},
["Structure Explosion on Random Bunny"] = {
192294,
},
["Strukturexplosion bei allen Bunnies"] = {
192296,
},
["Beschwörung von Ashildir aufrechterhalten"] = {
192299,
192471,
},
["Dummy Burrow (2nd Effect)"] = {
192302,
},
["Ashildir freigeben"] = {
192308,
},
["7.0 Dalaran - Apply Reaction Advert to Player"] = {
192309,
},
["Vergiftete Klingen"] = {
192310,
212061,
212064,
269298,
269302,
389243,
1307348,
},
["Proben abliefern"] = {
192313,
192314,
},
["Austarierte Klingen"] = {
192326,
201470,
},
["Anhänger: Nazgrim"] = {
192332,
},
["Toxine extrahieren"] = {
192334,
},
["Generic - Timer Aura - Duration from Points (Override in Seconds)"] = {
192338,
},
["Ping Test"] = {
192339,
},
["Anhänger: Thassarian"] = {
192341,
},
["Schattenwandler"] = {
192345,
346208,
457057,
},
["Meisterassassine"] = {
192349,
255989,
256735,
470676,
},
["Ihre Zahl ist Legion: Seelenernter - Seelenentzug"] = {
192352,
},
["Frostkanalisierung"] = {
192353,
194346,
258684,
364613,
369405,
374813,
384966,
1221449,
1303852,
},
["Summon Lorna Taxi 1"] = {
192354,
},
["Evan Schaudersson beschwören"] = {
192356,
},
["Larry Test 1"] = {
192360,
},
["Verderbte Saat"] = {
192361,
192371,
192383,
430046,
430047,
430048,
430050,
430426,
430430,
430431,
432845,
},
["Annäherung an die Mesa"] = {
192363,
213725,
},
["Summon Lorna Taxi 2"] = {
192364,
},
["Larry Test 2"] = {
192365,
},
["Summon Lorna Taxi 3"] = {
192368,
},
["Navarrogg Arrival Teleport"] = {
192369,
},
["Objekt ziehen"] = {
192374,
247965,
},
["Explosion Ping"] = {
192375,
222056,
},
["Addie XP Bar"] = {
192381,
195742,
197877,
},
["Tötungsdrang"] = {
192384,
242164,
},
["Anhänger erhalten"] = {
192385,
192386,
},
["Fluch der Tiefen"] = {
192388,
217146,
220565,
220570,
440622,
470588,
},
["Helyas Dominanz"] = {
192395,
},
["Kill Credit: Level Up Journeyman"] = {
192396,
},
["Addie Journeyman Transform"] = {
192397,
},
["Dämonische Verbindung"] = {
192399,
},
["Seuchenproben sammeln"] = {
192408,
},
["Ihr habt verloren"] = {
192413,
},
["Cosmetic - EmoteEat Rat - EJL"] = {
192416,
},
["Cosmetic - SitGround"] = {
192417,
},
["Schattenschnelle"] = {
192422,
},
["Toxinrausch"] = {
192424,
192425,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir"] = {
192426,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir - Follower"] = {
192429,
},
["Spielercharakter markieren"] = {
192430,
},
["Charons Schlüssel verschwinden lassen"] = {
192435,
},
["Kriegstreiberherausforderer beschwören"] = {
192443,
192466,
},
["Besudelter Dolch"] = {
192445,
192469,
},
["Teleport: Val'sharah"] = {
192446,
},
["Grimmige Beharrlichkeit"] = {
192447,
},
["Eisenherz"] = {
192450,
369684,
391395,
},
["Fleischschild"] = {
192453,
319289,
319290,
319357,
323190,
323249,
338435,
338438,
341977,
341983,
356240,
},
["Besudelte Klinge entfernen"] = {
192456,
},
["Adernreißer"] = {
192457,
},
["Koagulophathie"] = {
192460,
391477,
391481,
},
["Alles verschlingender Verfall"] = {
192464,
},
["Teleport: Die Himmelsfeuer"] = {
192465,
},
["Kriegerheld Oro eskortieren"] = {
192467,
192727,
205051,
},
["Dargruls Flucht"] = {
192468,
},
["Ein winziges Vogelscheuchenkostüm"] = {
192472,
},
["Faules Rippchen"] = {
192475,
},
["Teleport: Die Flotte der Dunklen Fürstin"] = {
192477,
},
["Test Subject"] = {
192478,
},
["Seetang"] = {
192483,
217128,
},
["Teufelsübergang"] = {
192484,
},
["Mushroom Brew Side Effects"] = {
192489,
},
["Destilliertes Extrakt sammeln"] = {
192494,
},
["Destilliertes Extrakt tragen"] = {
192496,
},
["Odyns Kugel halten"] = {
192498,
},
["Extrakt werfen"] = {
192499,
},
["Ping Chain Bunnies"] = {
192500,
},
["Fragment des Willens abbrechen"] = {
192509,
},
["Fragment der Macht abbrechen"] = {
192510,
},
["Fragment der Tapferkeit abbrechen"] = {
192512,
},
["Dunkler Tanz"] = {
192514,
},
["Aufrechterhalten der Beschwörung von Ashildir abbrechen"] = {
192518,
192684,
},
["Müll der Schattenseite wiederverwerten"] = {
192528,
},
["Cosmetic - Bear Swipe"] = {
192531,
},
["Larvengeburt"] = {
192532,
192534,
},
["Fluchentfernung"] = {
192533,
},
["Reparatur"] = {
192535,
290637,
316372,
316373,
316374,
316375,
333725,
407304,
445540,
446784,
473148,
},
["Val'kyr reiten"] = {
192541,
},
["Vampirzähne"] = {
192542,
192543,
192544,
208793,
208794,
208795,
238686,
238687,
},
["Blutiges Festmahl"] = {
192548,
219711,
255239,
286050,
287108,
287110,
287112,
},
["Hallow's End Skybox"] = {
192556,
},
["Skelettschmettern"] = {
192558,
225062,
},
["Free Altruis: Check"] = {
192560,
},
["Entflammt!"] = {
192561,
},
["Ping Rotting Jailer"] = {
192564,
},
["Ewiger Durst"] = {
192567,
210081,
210083,
216019,
326982,
333119,
},
["Schlund der Hölle"] = {
192570,
},
["Animation Test - ArtDualLoop"] = {
192576,
},
["Macht von Aegwynn"] = {
192581,
193779,
211002,
},
["Strahl des Inquisitors"] = {
192596,
192597,
},
["Brandblasenbombe"] = {
192598,
},
["Extrakt neu auftragen"] = {
192599,
},
["Pfeiler des Kummers"] = {
192603,
},
["Before We're Overrun: Spire of Woe - Area Trigger"] = {
192604,
},
["Conversation: Illidan's Chamber Arrival"] = {
192605,
},
["Ashildir Talk Trigger"] = {
192606,
},
["Val'kyr regelmäßig"] = {
192616,
},
["Massiver Regenguss"] = {
192617,
192619,
192620,
},
["Vom Nachtschatten entdeckt"] = {
192618,
},
["Pyroklast"] = {
192621,
248604,
},
["Ra-dens Zorn"] = {
192623,
192624,
192625,
210167,
},
["Conversation: Combat A"] = {
192626,
},
["Conversation: Combat B"] = {
192627,
},
["Conversation: Combat C"] = {
192628,
},
["Vulkaninferno"] = {
192630,
205532,
205533,
},
["Wirbelnde Wasser"] = {
192632,
192633,
216197,
288068,
289885,
314150,
314152,
314154,
314162,
},
["Kill Credit - Cursed Vrykul"] = {
192634,
},
["Bifröst"] = {
192635,
215634,
},
["Sturmschmettern"] = {
192636,
},
["Made einfangen"] = {
192638,
},
["Made gefangen"] = {
192639,
},
["Seuchenwerfer"] = {
192641,
},
["Obliterum Test Conversation"] = {
192650,
},
["Armschienenexplosion"] = {
192655,
},
["Elunes Licht"] = {
192656,
197890,
197894,
197897,
197910,
197941,
197953,
198958,
201359,
204294,
204481,
204485,
204491,
204540,
213342,
214997,
215648,
215649,
228210,
228218,
},
["Trickkiste"] = {
192657,
192661,
312411,
318128,
},
["Machterfülltes Schlitzen"] = {
192658,
194528,
},
["Council Credit"] = {
192659,
},
["Council Conversation"] = {
192662,
},
["Conversation: Argument"] = {
192663,
},
["Überrennt sie, bevor sie Euch überrennen: Teufelsstrahl"] = {
192664,
196652,
196653,
196654,
},
["Aegis der Legion"] = {
192665,
221754,
},
["Leaving Helheim Effect"] = {
192668,
},
["Ausgangsteleporter - Helheim"] = {
192669,
192670,
192671,
192672,
},
["Mystischer Tornado"] = {
192673,
192675,
192679,
192680,
192681,
193014,
304170,
304171,
304172,
304175,
304176,
},
["Teufelsirgendwas"] = {
192674,
},
["Levitate Bunny Eject"] = {
192676,
},
["Portal des Grubenlords"] = {
192682,
},
["Ashildir Run Trigger"] = {
192683,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Legionsbrecherbombe"] = {
192686,
192687,
},
["Interact: Uriah"] = {
192690,
},
["Tobende Stürme"] = {
192696,
198361,
},
["Valkyraflugvisualisierung"] = {
192699,
},
["Seelenstrom"] = {
192714,
199514,
199515,
199516,
199519,
318350,
318366,
},
["Ihre Zahl ist Legion: Strahl des Seelenstroms"] = {
192715,
},
["ABLEHNEN!"] = {
192724,
192725,
},
["Blitzschläge"] = {
192728,
192732,
192736,
192737,
192741,
192796,
192989,
192990,
376126,
384450,
384451,
388629,
391402,
397577,
434969,
473333,
1223916,
},
["Schriftrolle des vergessenen Wissens"] = {
192729,
192730,
192731,
192748,
192749,
192802,
},
["Katapultangriff ausgeführt"] = {
192733,
},
["Katapult in der Nähe"] = {
192734,
},
["Val'kyr Spawn Cosmetics"] = {
192735,
},
["Gespräch: Gnomenpilotstichelei"] = {
192738,
},
["Becken des Urteils: Film \"Mahnung der Vergangenheit\" abspielen"] = {
192739,
},
["Pool of Judgement: Trigger Event"] = {
192740,
},
["Überzeugende Kleintierverkleidung"] = {
192744,
194690,
194691,
194692,
194693,
195427,
},
["Helyas Umklammerung"] = {
192747,
},
["Schattenumhüllt"] = {
192750,
204461,
},
["Signalleuchtfeuer (Horde)"] = {
192755,
},
["Conversation: Khadgar"] = {
192756,
},
["Königsmord"] = {
192759,
192760,
192853,
214320,
214905,
222062,
385627,
394095,
435486,
435534,
436596,
436606,
436663,
436664,
436665,
436666,
436671,
436677,
436787,
440676,
},
["Vantusrune: Nythendra"] = {
192761,
192809,
192861,
192892,
208844,
},
["Vantusrune: Il'gynoth, das Herz der Verderbnis"] = {
192762,
192810,
192862,
192893,
208845,
},
["Vantusrune: Drachen des Alptraums"] = {
192763,
192811,
192863,
192894,
208846,
},
["Vantusrune: Xavius"] = {
192764,
192812,
192864,
192895,
208847,
},
["Vantusrune: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
208848,
},
["Vantusrune: Cenarius"] = {
192766,
192814,
192866,
192897,
208849,
},
["Vantusrune: Skorpyron"] = {
192767,
192815,
192867,
192898,
208850,
},
["Vantusrune: Chronomatische Anomalie"] = {
192768,
192816,
192868,
192899,
208851,
},
["Vantusrune: Trilliax"] = {
192769,
192817,
192869,
192900,
208852,
},
["Vantusrune: Aluriel die Zauberklinge"] = {
192770,
192818,
192870,
192901,
208853,
},
["Vantusrune: Tichondrius"] = {
192771,
192819,
192871,
192902,
208854,
},
["Vantusrune: Hochbotaniker Tel'arn"] = {
192772,
192820,
192872,
192903,
208855,
},
["Vantusrune: Krosus"] = {
192773,
192821,
192873,
192904,
208856,
},
["Vantusrune: Sterndeuter Etraeus"] = {
192774,
192822,
192874,
192905,
208857,
},
["Vantusrune: Großmagistrix Elisande"] = {
192775,
192823,
192875,
192906,
208858,
},
["Vantusrune: Gul'dan"] = {
192776,
192824,
192876,
192907,
208859,
235167,
},
["Schlüpfriges Romantikschmökerset"] = {
192804,
211981,
},
["Glyphe 'Geisterhaftes Verblassen'"] = {
192838,
219669,
},
["Grimoire des Teufelswichtels"] = {
192839,
219425,
},
["Glyphe 'Glitzer'"] = {
192840,
219573,
},
["Glyphe 'Schwarz vor Augen'"] = {
192841,
219693,
},
["Glyphe 'Wächtereule'"] = {
192842,
},
["Glyphe 'Knisternder Kranichblitz'"] = {
192843,
219513,
},
["Glyphe 'Spektralraptor'"] = {
192844,
212631,
},
["Glyphe 'Sterneneruption'"] = {
192845,
212462,
},
["Glyphe 'Königin'"] = {
192846,
212642,
},
["Glyphe 'Teufelsberührte Seelen'"] = {
192849,
219713,
},
["Glyphe 'Knisternde Flamme'"] = {
192850,
219831,
},
["Glyphe 'Fahle Flügel'"] = {
192851,
220083,
220179,
},
["Glyphe 'Zerfledderte Flügel'"] = {
192852,
220221,
220226,
},
["Tarot der Prophezeiung"] = {
192854,
192855,
192856,
},
["Kleiner arkaner Verbrauchsgegenstand"] = {
192857,
},
["Thalyssra Rep - Small"] = {
192858,
},
["10 uraltes Mana"] = {
192922,
},
["Blut der Ermordeten"] = {
192923,
192925,
},
["Großer arkaner Verbrauchsgegenstand"] = {
192926,
},
["Riesiger arkaner Verbrauchsgegenstand"] = {
192927,
},
["Teleport to Huln Flashback"] = {
192934,
193751,
},
["Hand von Dargrul"] = {
192936,
195593,
195596,
195602,
},
["Teufelsmeisterschaft"] = {
192939,
234244,
},
["Aasansturm"] = {
192949,
192950,
192951,
},
["7.0 Dalaran - Push Advert - Mammoth Parade - BJI"] = {
192957,
},
["7.0 Dalaran - Impose Need - Mammoth Parade - BJI"] = {
192958,
},
["Rezept: Klassenglyphe"] = {
192962,
},
["Council Conversation - Quest Accept"] = {
192965,
},
["Gezielte Blitzschläge"] = {
192966,
},
["Meisterschlag"] = {
192967,
},
["Wurfscheibe werfen"] = {
192968,
},
["Wurfscheibe zurückwerfen"] = {
192982,
},
["Währung hinzufügen"] = {
192983,
},
["Schrei des Zorns"] = {
192985,
},
["Währung abziehen"] = {
192994,
},
["Huln Flashback: Summon Vehicle"] = {
192995,
193750,
194244,
},
["Wildes Schnitzen"] = {
192997,
193237,
321818,
321819,
},
["Red Aura - Self"] = {
193000,
},
["7.0 Dalaran - Mammoth Parade Initialize - BJI"] = {
193003,
},
["Rezept: Tarot der Prophezeiung"] = {
193005,
193386,
193527,
},
["Gefängnis des Wärters"] = {
193006,
193009,
193010,
193057,
193059,
203923,
},
["Entweiher des Hains"] = {
193007,
},
["Harpunenstampfen"] = {
193008,
193718,
193719,
193722,
225478,
},
["Bocksturm"] = {
193016,
193091,
194564,
452828,
452830,
454726,
},
["Gasige Blasen"] = {
193018,
},
["Obliterumeinklang"] = {
193020,
},
["Obliterum Helper (DO NOT DISPLAY)"] = {
193021,
},
["Macht des Artefakts kanalisieren"] = {
193025,
},
["Thalyssra nähren"] = {
193044,
193123,
223434,
},
["Thalyssra ermächtigen"] = {
193045,
193126,
},
["Gasige Explosion"] = {
193047,
214972,
},
["Rezept: Glyphe 'Fahle Flügel'"] = {
193049,
},
["Rezept: Glyphe 'Teufelsberührte Seelen'"] = {
193050,
},
["Gezeiten rufen"] = {
193051,
193054,
193055,
},
["Sturmdrachen beschwören"] = {
193052,
},
["[DNT] Camera Shake"] = {
193053,
199586,
322075,
},
["Heilender Sturm"] = {
193058,
215257,
},
["Sanddüne"] = {
193060,
193061,
193064,
193066,
},
["Ping Thrall"] = {
193062,
193321,
},
["Schützendes Licht"] = {
193063,
193065,
198745,
1258877,
1258878,
},
["Generic Dismount Flyer Area Aura"] = {
193068,
369240,
},
["Leerenkammerkanalisierung"] = {
193071,
193084,
193087,
},
["Reuse"] = {
193072,
296052,
349124,
394533,
395149,
396240,
408169,
414369,
473970,
474567,
},
["Der aufziehende Sturm"] = {
193073,
1300374,
1300376,
1301993,
1304644,
},
["Generic Teleport Safe Loc"] = {
193074,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura"] = {
193076,
},
["Wunden verbinden"] = {
193077,
},
["30 uraltes Mana"] = {
193080,
},
["70 uraltes Mana"] = {
193081,
},
["Verwundendes Fegen"] = {
193083,
193092,
},
["Barics Ritual - Runen anzeigen"] = {
193086,
},
["Summon Finale Vehicle"] = {
193094,
265479,
},
["Den Hammer fallenlassen"] = {
193100,
},
["TBC Timewalking Marker"] = {
193101,
196969,
},
["WLK Timewalking Marker"] = {
193102,
196970,
},
["Max-Level Quest Event Marker"] = {
193103,
},
["Skirmish Event Quest Marker"] = {
193104,
},
["Dungeon Event Quest Marker"] = {
193105,
},
["Battleground Event Quest Marker"] = {
193106,
},
["Pet Battle Event Quest Marker"] = {
193107,
196645,
},
["Machterfüllte Mahlstromsäule"] = {
193114,
},
["Klinge des Lichts"] = {
193115,
214081,
288791,
},
["Suche nach dem Licht"] = {
193116,
193117,
},
["Darahir beschwören"] = {
193122,
},
["Zauberschutz zerstören"] = {
193124,
},
["Silgryn nähren"] = {
193129,
193130,
},
["Aufseher Felorax erschaffen"] = {
193131,
},
["Silgryn ermächtigen"] = {
193132,
193133,
},
["Mograine beschwören"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["Versteinerter Tauren"] = {
193139,
},
["Anhänger stationieren: Hochlord Darion Mograine"] = {
193140,
},
["Anhänger stationieren: Thassarian"] = {
193141,
},
["Anhänger stationieren: Koltira Todesweber"] = {
193142,
},
["Götze des Zorns"] = {
193143,
193144,
200933,
273809,
},
["Ermutigen"] = {
193145,
193146,
193151,
233844,
243486,
251542,
467003,
1289853,
},
["Animation Test - ArtDualLoop - Sword + Shield"] = {
193156,
},
["Rückkehr des Lichts"] = {
193157,
},
["Animation Test - ArtDualLoop - Swords"] = {
193158,
},
["Animation Test - ArtDualLoop - Daggers"] = {
193160,
},
["Animation Test - ArtDualLoop - Mace + Offhand"] = {
193161,
},
["Animation Test - ArtDualLoop - Maces"] = {
193162,
},
["Wolfsrudelwächter"] = {
193170,
},
["Mahlstromermächtigter Elementarschlag"] = {
193172,
193197,
},
["Kill Credit: Illidari Prisoner"] = {
193174,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["What spell number are we on?"] = {
193181,
},
["Turbolader"] = {
193187,
193188,
465456,
465462,
465463,
465497,
465503,
465506,
465507,
466124,
},
["5% Credit"] = {
193191,
197885,
},
["Becher treten"] = {
193194,
193203,
},
["Festung des Geistes"] = {
193195,
},
["Sturmleiter"] = {
193196,
261746,
261747,
329530,
1217092,
1223529,
},
["Teleport: Aus Priesterleere"] = {
193198,
},
["Teleport: Priesterleere"] = {
193199,
},
["Spielercharakter mitteilen, 'Elementarschlag' zu wirken"] = {
193200,
},
["Text bei zerstörter Kaserne"] = {
193201,
193204,
},
["Malfurion Holdout Kill Credit"] = {
193202,
},
["Tichondrius Kill Credit"] = {
193212,
232584,
232585,
},
["Blutnabel"] = {
193213,
193249,
193320,
391517,
391519,
391527,
},
["Tanzende Klinge"] = {
193214,
193233,
193234,
193235,
228003,
228004,
228006,
228007,
229115,
241859,
241860,
241861,
241862,
247261,
247262,
247264,
247269,
247270,
423082,
423086,
423089,
423092,
423100,
423103,
423106,
423107,
},
["Kvaldirkäfig"] = {
193215,
204001,
204002,
204003,
204005,
204057,
204058,
204059,
204060,
},
["Kelch mit Teufelsblut"] = {
193217,
},
["Attrappe von Eche'ro"] = {
193220,
},
["Kriegsgleven anlegen"] = {
193228,
193780,
},
["Our Last Hope: On Abandon"] = {
193230,
},
["Abwehrende Kranichwinde"] = {
193231,
193232,
},
["Refugee Conversation"] = {
193246,
},
["Test State Spell"] = {
193247,
},
["Kranichschriftrollen"] = {
193248,
193250,
},
["Get to High Ground - Abandon"] = {
193251,
},
["Beute gesichtet"] = {
193252,
251987,
},
["Credit - Shard Collected"] = {
193253,
},
["Starke Blutung"] = {
193261,
},
["Credit - Vethir Freed"] = {
193262,
},
["Gedächtnis der Natur"] = {
193264,
},
["Verwandlung: Speerkämpfer des Meeresfluchs"] = {
193266,
},
["Greifkracher"] = {
193268,
193276,
209824,
},
["Essenzbrunnen aktivieren"] = {
193269,
193277,
193278,
},
["Wandkracher"] = {
193275,
209827,
},
["Blutgeweihs Sohn"] = {
193279,
},
["Lebenskraft der Vrykul"] = {
193283,
},
["Cancel Huln Charge"] = {
193286,
},
["Antlitz der Vrykul"] = {
193287,
},
["Cosmetic - Alpha State 10%"] = {
193288,
272647,
},
["Zurückstoßender Nebel"] = {
193289,
},
["Kräuterkundetagebuch"] = {
193290,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Aethril"] = {
193292,
193293,
193294,
211262,
211268,
},
["Traumlaub"] = {
193295,
193296,
193297,
211263,
211269,
},
["Fuchsblume"] = {
193298,
193299,
193300,
211085,
211264,
},
["Fjarnskaggl"] = {
193301,
193302,
193303,
211098,
211266,
},
["Sternlichtrose"] = {
193304,
193305,
193306,
211100,
211267,
},
["Teufelswurz"] = {
193307,
193308,
193309,
211090,
211265,
},
["Spielzeugboot der Vrykul werfen"] = {
193310,
},
["Avianas Gabe"] = {
193313,
296240,
},
["Schicksalswürfel"] = {
193316,
208244,
285171,
315508,
473248,
1214909,
},
["Vethir rufen"] = {
193327,
193328,
193329,
193330,
193336,
193341,
193342,
},
["Erinnerung des Geistes aus Helheim"] = {
193333,
},
["Sprung zum Furorszenario"] = {
193334,
193335,
232639,
232731,
232825,
},
["Fenris Biss"] = {
193339,
193340,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Seepockenverkrusteter Edelstein"] = {
193345,
},
["Unbarmherzige Präzision"] = {
193357,
},
["Handgemenge"] = {
193358,
315997,
1259469,
},
["Kurs halten"] = {
193359,
},
["ABuczacki Test Spell"] = {
193360,
},
["Ping Vethir"] = {
193362,
},
["Rezept: Schriftrolle des vergessenen Wissens"] = {
193363,
},
["Geerdetes Mana"] = {
193366,
},
["Knusper"] = {
193368,
},
["Arcane Orb Visual"] = {
193369,
},
["Kaulquappenverhandlung"] = {
193370,
194133,
},
["Anrufung der Leere"] = {
193371,
247795,
281032,
281033,
316826,
1227304,
},
["Dröhnen der Tiefen"] = {
193375,
193376,
},
["Astrales Portal"] = {
193377,
204688,
206486,
210252,
},
["Herbalism Trap - Aethril"] = {
193378,
},
["Kräuterkundefalle - Traumlaub (Gesund)"] = {
193379,
},
["Kräuterkundefalle - Traumlaub (Alptraum)"] = {
193380,
},
["Kräuterkundefalle - Fuchsblume"] = {
193381,
},
["Kräuterkundefalle - Fjarnskaggl"] = {
193382,
},
["Kräuterkundefalle - Sternlichtrose"] = {
193383,
},
["Kräuterkundefalle - Teufelswurz"] = {
193384,
},
["Beworfen"] = {
193385,
},
["The Keystone: Quest Completion -  Play Metamorphosis Scene"] = {
193387,
},
["Emmigosa"] = {
193388,
},
["Spiegel entfernen"] = {
193389,
},
["Startender wendete sich nach links"] = {
193390,
},
["Startender wendete sich nach rechts"] = {
193391,
},
["Winziges Feuer"] = {
193401,
},
["Objekt aktivieren - Angepasst"] = {
193405,
},
["Spielerverbindung"] = {
193407,
},
["Ruhelosen Vorfahren beschwören"] = {
193410,
},
["Player Teather Visual"] = {
193413,
},
["Ghost State V2 (Blue)"] = {
193414,
246418,
},
["Kräuterkundetechnik: Aethril (Rang 1)"] = {
193415,
},
["Kräuterkundetechnik: Aethril (Rang 2)"] = {
193416,
},
["Kräuterkundetechnik: Aethril (Rang 3)"] = {
193417,
},
["Kräuterkundetechnik: Traumlaub (Rang 1)"] = {
193418,
},
["Kräuterkundetechnik: Traumlaub (Rang 2)"] = {
193419,
},
["Kräuterkundetechnik: Traumlaub (Rang 3)"] = {
193420,
},
["Kräuterkundetechnik: Fuchsblume (Rang 1)"] = {
193421,
},
["Kräuterkundetechnik: Fuchsblume (Rang 2)"] = {
193422,
},
["Kräuterkundetechnik: Fuchsblume (Rang 3)"] = {
193423,
},
["Kräuterkundetechnik: Fjarnskaggl (Rang 1)"] = {
193424,
},
["Kräuterkundetechnik: Fjarnskaggl (Rang 2)"] = {
193425,
},
["Kräuterkundetechnik: Fjarnskaggl (Rang 3)"] = {
193426,
},
["Kräuterkundetechnik: Sternlichtrose (Rang 1)"] = {
193427,
},
["Kräuterkundetechnik: Sternlichtrose (Rang 2)"] = {
193428,
},
["Kräuterkundetechnik: Sternlichtrose (Rang 3)"] = {
193429,
},
["Kräuterkundetechnik: Teufelswurz (Rang 1)"] = {
193430,
},
["Kräuterkundetechnik: Teufelswurz (Rang 2)"] = {
193431,
},
["Kräuterkundetechnik: Teufelswurz (Rang 3)"] = {
193432,
},
["Ödwasserqualle"] = {
193434,
},
["Eche'ros Beschwörung"] = {
193436,
193437,
},
["Fall of Ysera Kill Credit"] = {
193441,
193519,
},
["ABuczacki Test Spell 2 (AJB)"] = {
193442,
},
["Air Bubble Area Trigger"] = {
193447,
},
["Shaman Events Debug"] = {
193450,
},
["Blick der Legion"] = {
193456,
224804,
224805,
230150,
230152,
},
["Eche'ros Rankenwuchs"] = {
193464,
},
["Verbeugen"] = {
193466,
197431,
197434,
312977,
433684,
},
["Meisterschaft: Heckenschützentraining"] = {
193468,
},
["Ewige Anrufung der Leere"] = {
193470,
336214,
336216,
344751,
344753,
},
["Söldnervertrag"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["Ich bin DER SCHICKSALSHAMMER!"] = {
193474,
},
["Rezept: Dunkelmond-Karte der Legion"] = {
193479,
},
["König Tor herausfordern"] = {
193481,
},
["König Ranulf herausfordern"] = {
193482,
},
["König Björn herausfordern"] = {
193483,
},
["König Haldor herausfordern"] = {
193484,
},
["Eins mit dem Sturm"] = {
193491,
197150,
197153,
211882,
},
["OLD -  Fly to Broken Shore"] = {
193492,
},
["Fathnyrs Rache"] = {
193495,
},
["Brausende Flut"] = {
193497,
201977,
201981,
264820,
264825,
268690,
268691,
270892,
287519,
371425,
},
["Fathnyr's Revenge Proc"] = {
193498,
},
["In Ashran für die Gegenfraktion anmelden"] = {
193499,
},
["Damage Self 20%"] = {
193500,
},
["Nach Valhallas zurückkehren"] = {
193501,
},
["Doomhammer Rocks Visual"] = {
193503,
},
["Vethir Land Trigger"] = {
193504,
},
["Teufelsbombardement"] = {
193506,
193507,
194689,
221129,
221130,
221133,
221134,
221135,
234067,
234068,
235083,
235084,
235085,
235982,
235998,
242723,
242728,
242729,
244150,
244532,
244533,
244536,
245219,
246220,
251092,
251093,
337775,
337849,
345604,
360850,
360852,
360854,
360855,
371764,
389969,
389972,
389973,
},
["Scharfkantige Splitter"] = {
193508,
193509,
193511,
193512,
193999,
},
["Sturmgeborener Welpling"] = {
193514,
},
["Valarjar Ghost Visual"] = {
193515,
},
["Torgus beschwören"] = {
193516,
193699,
},
["Nightmare Flight Test"] = {
193517,
},
["Havitransformation"] = {
193518,
230410,
},
["Start: Demon Hunters - Play Scene"] = {
193525,
},
["Tharillon beschwören"] = {
193528,
},
["Totholz"] = {
193529,
},
["Aspekt der Wildnis"] = {
193530,
},
["Meisterlicher Stratege"] = {
193531,
},
["Beständiger Fokus"] = {
193533,
193534,
},
["Rezept: Schlüpfriger Romantikschmöker"] = {
193542,
},
["Näherungsaura von Schicksalshammer"] = {
193544,
},
["Eiserner Magen"] = {
193546,
},
["Teufelskristallinfusion"] = {
193547,
},
["Bloodtotem War Harness Visual"] = {
193551,
},
["Mount Vehicle"] = {
193555,
},
["Nachtsüchtigen beschwören"] = {
193560,
193561,
},
["Alptraumkriecher beschwören"] = {
193562,
},
["Schwerer Fisch"] = {
193563,
},
["Erhebt Euch, Gefallene"] = {
193566,
193594,
203775,
},
["Fuchsblumenreste"] = {
193567,
193568,
193569,
193570,
},
["Verspottet!"] = {
193571,
},
["Aufgeladener Manafresser"] = {
193572,
},
["Rasenden Fuchs beschwören"] = {
193573,
},
["Hereinbrechende Fluten"] = {
193584,
},
["Berthold Brichts Anweisungen"] = {
193586,
},
["Angereicherter Manafresser"] = {
193588,
},
["Saphirblauer Manafresser"] = {
193589,
},
["Teleport: Suramarintro"] = {
193590,
},
["Ping Havi"] = {
193593,
},
["Statische Nova"] = {
193597,
220079,
},
["Tentakelwirbel"] = {
193598,
193599,
304205,
304207,
304208,
304232,
304248,
},
["Summon Archmage 2"] = {
193602,
},
["Tintenfleck"] = {
193603,
},
["Arcane Shield Visual"] = {
193606,
245698,
},
["Teufelssaat"] = {
193612,
193613,
193615,
},
["Arkansequenz katalysieren"] = {
193618,
},
["Bill Speerfuchtels Anweisungen"] = {
193621,
},
["Hammer von Khaz'goroth"] = {
193622,
194984,
194985,
},
["Schattenspiele"] = {
193623,
},
["Überschüssige Blitzschläge"] = {
193624,
193625,
},
["Teleport: Stormshield Hold (PvP Zone)"] = {
193626,
},
["Teleport: Warspear Outpost (PvP Zone)"] = {
193627,
},
["Düsterer Ansturm"] = {
193628,
193630,
193634,
},
["Drachenzorn"] = {
193638,
193692,
193693,
193791,
193792,
193793,
193794,
193819,
250251,
},
["Knochenkauen"] = {
193639,
},
["Minuziöse Planung"] = {
193640,
193641,
},
["Gedankenbrechung"] = {
193643,
},
["Schmerzgrenze"] = {
193644,
},
["Gedanken des Wahnsinns"] = {
193647,
},
["Cosmetic - Knocked Out"] = {
193649,
193650,
},
["Backwards dash prototype"] = {
193653,
},
["Flamme des Kummers"] = {
193661,
193662,
193706,
193708,
201149,
207509,
207510,
},
["Adler verfluchen"] = {
193666,
},
["Rudern"] = {
193667,
202034,
217888,
274493,
288893,
288908,
},
["Wilde Klinge"] = {
193668,
417033,
417121,
417125,
417129,
417248,
},
["Einfache Dimensionsreisen"] = {
193669,
193671,
193672,
193673,
193674,
193675,
193676,
193677,
},
["Verfluchter Roc"] = {
193670,
},
["Backwards dash prototype B"] = {
193678,
},
["Weißwassertsunami"] = {
193679,
},
["Nestling der Himmelshörner"] = {
193680,
},
["Schreckgespenst"] = {
193681,
195138,
243828,
243904,
244132,
},
["Sturm herbeilocken"] = {
193682,
193683,
},
["Nebel der Beobachter"] = {
193684,
},
["Szene starten: Fall von Ysera, Phase 2 auf 3"] = {
193685,
},
["Teufelsfäule"] = {
193686,
},
["Sandpfeifer beschwören"] = {
193687,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura (Draenor)"] = {
193690,
},
["Generic Teleport Safe Loc (Draenor)"] = {
193691,
},
["Prestigeträchtiges Schlachtross"] = {
193695,
},
["Römms!"] = {
193697,
},
["Fluch der Hexe"] = {
193698,
193700,
193712,
193716,
193717,
193720,
194197,
},
["Höllische Flammen"] = {
193701,
193702,
193704,
193705,
194222,
221094,
221095,
221096,
221097,
221100,
},
["Heiliges Gebet"] = {
193703,
193715,
193725,
193734,
193741,
193823,
193835,
193836,
193855,
193858,
193881,
193882,
193961,
193962,
193994,
193995,
196600,
},
["Reisebereit"] = {
193707,
293893,
},
["Warrior Order Formation Scene"] = {
193709,
},
["Cancel/Complete Scene - Order Formation"] = {
193711,
},
["Schwelender Höllenbestienkern"] = {
193713,
193714,
241200,
241201,
},
["Zensprung"] = {
193721,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel)"] = {
193723,
},
["Zenreise"] = {
193724,
193733,
},
["Geräusche"] = {
193726,
},
["Aggramars Zorn"] = {
193735,
193736,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel Flames)"] = {
193742,
},
["Aegis von Aggramar"] = {
193743,
193765,
193769,
193781,
193783,
193940,
193983,
193988,
193991,
194001,
194043,
194126,
194214,
202709,
202711,
234083,
234104,
234114,
234125,
235062,
235065,
235072,
235469,
235485,
235486,
235550,
235552,
238406,
238410,
239349,
239350,
241387,
},
["Schicksalshammer aufnehmen"] = {
193745,
193746,
193747,
193749,
},
["Rezept: Glyphe 'Zerfledderte Flügel'"] = {
193748,
},
["Pforte: Die Teufelshammer"] = {
193752,
203582,
},
["Traumwanderung"] = {
193753,
204874,
208746,
293887,
},
["Adlergeist rufen"] = {
193756,
194058,
194059,
194060,
205362,
},
["Lichtverschiebung der Naaru"] = {
193757,
205041,
},
["Ritual der Rückkehr"] = {
193758,
205573,
},
["Teleport: Halle des Wächters"] = {
193759,
204287,
214991,
216920,
},
["Besudelte Klinge"] = {
193760,
},
["Extraktion"] = {
193761,
202535,
1286789,
},
["Erschöpfter Zorn"] = {
193763,
},
["Starren der Magna"] = {
193764,
},
["Funkenschlag"] = {
193766,
193770,
},
["Cosmetic - Spell Visuals Test"] = {
193771,
},
["Geschockt"] = {
193772,
194902,
244748,
250224,
268021,
291534,
355683,
358168,
396553,
396556,
413567,
1235615,
1240378,
1261905,
},
["Wurzelproben sammeln"] = {
193775,
},
["Proben extrahieren"] = {
193776,
201044,
},
["Gebäude der Legion zerstören"] = {
193782,
},
["Aethrilwuchs"] = {
193784,
193809,
},
["Traumlaubwuchs"] = {
193785,
193810,
},
["Fuchsblumenwuchs"] = {
193787,
193811,
},
["Fjarnskagglwuchs"] = {
193788,
193812,
},
["Sternlichtrosenwuchs"] = {
193789,
193813,
},
["Teufelswurzwuchs"] = {
193790,
193814,
},
["Aethril pflanzen"] = {
193795,
},
["Traumlaub pflanzen"] = {
193797,
},
["Fuchsblume pflanzen"] = {
193798,
},
["Fjarnskaggl pflanzen"] = {
193799,
},
["Sternlichtrose pflanzen"] = {
193800,
},
["Teufelswurz pflanzen"] = {
193801,
},
["Samen pflanzen"] = {
193802,
251904,
394172,
394183,
394186,
394187,
394190,
394191,
394192,
394193,
442847,
442849,
442851,
442852,
442853,
442870,
442871,
442872,
442873,
442874,
442875,
442877,
442878,
442879,
442880,
442882,
442883,
442884,
442885,
442886,
1223248,
1223249,
1223250,
1223251,
1223252,
1224740,
1224741,
1224742,
1224743,
1224744,
1224745,
1224746,
1224747,
1224748,
1224750,
1224753,
1224754,
1224755,
1224756,
1224757,
},
["Teleport: PvP-Händler am Sturmschild"] = {
193807,
},
["Teleport: PvP-Händler am Kriegsspeer"] = {
193808,
},
["Zonenauren und Phasenverschiebung aktualisieren"] = {
193815,
225956,
},
["Kürzlich Ashran verlassen"] = {
193816,
},
["Zorn entfesseln"] = {
193817,
196799,
},
["Stacheliger Schuhmerang"] = {
193832,
},
["Höllenbestie"] = {
193833,
},
["Murlocwaffe"] = {
193834,
},
["Segen des Hochvaters"] = {
193837,
},
["Zeitverloren"] = {
193838,
},
["Tätowieren"] = {
193839,
},
["Raserei des gebrochenen Herzens"] = {
193843,
},
["Gebräufontäne"] = {
193851,
},
["Teilen"] = {
193852,
347249,
347414,
1245634,
},
["Knochensprechertinte"] = {
193854,
},
["Schale treten"] = {
193856,
209991,
},
["Eonars Gnade"] = {
193857,
193859,
193871,
193873,
},
["Elunes göttliche Gnade"] = {
193860,
},
["Verblasste Gnade"] = {
193867,
},
["Runenbeschriebene Tätowierungen"] = {
193872,
},
["Magie aufheben"] = {
193874,
196297,
196352,
196360,
},
["Mentale Schnelligkeit"] = {
193877,
195305,
213540,
213546,
213549,
213552,
213555,
},
["Initiation"] = {
193878,
213539,
213541,
213547,
213550,
213553,
213556,
225596,
},
["Gedankengang"] = {
193879,
195637,
195640,
213542,
213545,
213548,
213551,
213554,
228775,
},
["Scheibe von Norgannon"] = {
193880,
},
["Zenflucht"] = {
193889,
194151,
},
["Teufelssteinzerstörung"] = {
193890,
},
["DH_Template_Passive"] = {
193891,
},
["Schattenklon"] = {
193892,
193893,
193894,
193895,
197701,
209233,
209234,
209235,
219083,
219085,
227652,
227653,
227654,
249072,
249073,
324979,
325169,
325444,
325928,
326199,
326698,
331820,
332281,
347280,
},
["Jägerbegleiter beschwören - Ebenenschreiter"] = {
193917,
},
["A Final Offer: Kil'jaeden Base FX"] = {
193920,
},
["Arkane Wachposten"] = {
193936,
},
["Pfählender Splitter"] = {
193941,
},
["Schlammpfütze"] = {
193942,
194006,
},
["Gruht"] = {
193943,
},
["Statische Feldfalle erzeugen"] = {
193945,
},
["Huln Flashback: Eche'ro Found"] = {
193946,
},
["Murlocwikinger"] = {
193947,
193948,
193949,
193950,
},
["Dornenspeien"] = {
193951,
275113,
},
["Dornennetz"] = {
193953,
193956,
215023,
260044,
},
["Bär"] = {
193954,
1266182,
},
["Dust Bunny Visual"] = {
193955,
},
["Einschlag von Spielzeugboot der Vrykul werfen"] = {
193957,
},
["Bärenfalle der Kvaldir"] = {
193958,
},
["Vergessene Überlieferung"] = {
193959,
},
["Zorn des Golganneth"] = {
193960,
},
["Vrykulwaffe"] = {
193965,
193971,
193974,
},
["Klingenklauen"] = {
193967,
193968,
193969,
193973,
203303,
203304,
207174,
222790,
},
["Söldnerverwandlung"] = {
193970,
},
["Titanische Erschöpfung"] = {
193972,
},
["Skovald Intro Conversation"] = {
193975,
201938,
},
["Da-Nel beschwören"] = {
193978,
224344,
},
["Feuereffekt"] = {
193981,
392736,
},
["Der aufziehende Sturm 1"] = {
193982,
},
["Cosmetic - Channel - Shackled Spirit Beam"] = {
193990,
},
["Bollwerk von Khaz'goroth"] = {
193993,
194012,
},
["Widerrufene Macht"] = {
193996,
},
["Erzittert vor Angst"] = {
194005,
},
["Berührung der Finsternis"] = {
194007,
245303,
418128,
},
["Test for the Aegis"] = {
194008,
},
["Test for Aegis"] = {
194009,
},
["Handbuch des Pirschers"] = {
194013,
},
["Ghost State V2 (Blue w/ Alpha)"] = {
194014,
310785,
},
["Ich hatte die Aegis"] = {
194015,
},
["Leerenverderbnis"] = {
194016,
307019,
313283,
316821,
316822,
427329,
427433,
427461,
430511,
449292,
464919,
471002,
471024,
1237906,
1239052,
1256268,
1262937,
},
["Mentale Stärke"] = {
194018,
194022,
236771,
377065,
377066,
},
["Before the Storm Credit"] = {
194020,
},
["Gedeiht in den Schatten"] = {
194024,
194025,
},
["Düstere Gedanken"] = {
194026,
},
["7.0 Stalker's Mark Special Loot - JPCH"] = {
194028,
},
["Free Kayn: Master"] = {
194029,
},
["Attachment Test"] = {
194045,
},
["Schneller Spektralrylak"] = {
194046,
},
["Thalyssras Blitz"] = {
194047,
},
["Arkanes Qualmen"] = {
194049,
237253,
},
["Manasog"] = {
194050,
194617,
},
["Todesraserei"] = {
194053,
},
["Sicht des Pirschers"] = {
194054,
},
["Thalyssras Blitzsperrfeuer"] = {
194055,
195220,
195235,
},
["Steinausbruch"] = {
194056,
},
["Habseligkeiten packen"] = {
194057,
},
["Ping Nearby Stag"] = {
194061,
},
["Hirsch rufen"] = {
194062,
},
["Dämonischer Boden"] = {
194073,
194091,
203527,
211833,
216689,
218157,
232128,
232129,
232130,
247267,
},
["Gravitation"] = {
194074,
194081,
213038,
213039,
213040,
1227548,
1228525,
1261173,
1261174,
1273103,
1273105,
},
["Trank der feigen Flucht"] = {
194076,
},
["Alptraumausbruch"] = {
194080,
},
["Träume quälen"] = {
194085,
},
["Cosmetic - Kvaldir Fog Shield"] = {
194087,
},
["Entfesselt die Schatten"] = {
194093,
377814,
},
["Huln Kill Stack"] = {
194094,
},
["Höllenausbruch"] = {
194098,
194100,
},
["Galliger Atem"] = {
194099,
},
["Giftiger Schlick"] = {
194101,
194102,
1309471,
},
["Giftiges Schmettern"] = {
194106,
},
["Skyhorn War Harness Visual"] = {
194109,
},
["Gabe des Sturms"] = {
194110,
},
["Erobert die Aegis!"] = {
194112,
},
["Huln Flashback: Huln Eche'ro Credit"] = {
194115,
},
["Cinderwitch Phase"] = {
194117,
},
["Rasendes Aufspießen"] = {
194118,
},
["Selbstverlangsamung"] = {
194125,
},
["7.0 Dalaran - Shoe Shiner Disappear"] = {
194127,
},
["Sturmruferin Mylra"] = {
194134,
194212,
218153,
},
["Checkaura für Mylras Reittier und Erdschild"] = {
194135,
},
["Desorientierender Stampfer"] = {
194136,
194138,
194139,
},
["Kletterseil werfen"] = {
194137,
},
["Teufelssteinzerstörungsereignis"] = {
194141,
},
["Mod Scale -80%"] = {
194145,
},
["Legionshologramm"] = {
194150,
},
["Zenfluchtverblassung"] = {
194152,
},
["Auftauchen - Urahn"] = {
194159,
},
["Steinbalgleder"] = {
194161,
194162,
194163,
},
["Sturmschuppe"] = {
194164,
194165,
194166,
},
["Teufelsbalg"] = {
194167,
194168,
194169,
},
["Intakter Zahn"] = {
194170,
},
["Intakte Kralle"] = {
194171,
},
["Alptraumschrecken"] = {
194172,
},
["Schlachten der Verheerten Inseln"] = {
194173,
},
["Kürschnertagebuch"] = {
194174,
},
["Hologramm beschwören"] = {
194177,
231698,
},
["Urtumbeschützer herbeirufen"] = {
194178,
},
["Sphäre des Wahnsinns"] = {
194179,
194182,
194200,
194225,
194230,
194238,
},
["Vor dem Sturm - Abbrechen"] = {
194181,
},
["Mylras Magmatotem"] = {
194183,
194188,
},
["Mylras Magmatotem, passiv"] = {
194187,
},
["Spinnenüberraschung"] = {
194189,
},
["Überraschung: Ihr seid es"] = {
194195,
},
["Die Kriegsschwerter ergreifen"] = {
194198,
194199,
194201,
},
["Cenarius' Beschwörung"] = {
194202,
},
["Ausweidung der Verheerten Inseln"] = {
194203,
},
["6TD_Web_B03 State"] = {
194204,
},
["Teufelsstacheln"] = {
194208,
194211,
194217,
194219,
194297,
199094,
199096,
199099,
199188,
199447,
},
["Fall von Ysera"] = {
194213,
232602,
298921,
},
["Kosmische Sense"] = {
194216,
194218,
194666,
194667,
198580,
205330,
227038,
},
["Stechender Splitter"] = {
194220,
194221,
1216204,
},
["Feuer frei"] = {
194224,
263214,
264648,
},
["Todesklage"] = {
194228,
194241,
215588,
},
["Gefesselten Diener beschwören"] = {
194231,
},
["Zeitverlorener Spiegel"] = {
194233,
194812,
},
["Wiederentzündungsturbogang"] = {
194234,
},
["Interdimensionaler Spiegel"] = {
194236,
194292,
194334,
194335,
194342,
194343,
194351,
194368,
194371,
194372,
194373,
194374,
194388,
194389,
194395,
194396,
194399,
194400,
194404,
194405,
194409,
194410,
194411,
194412,
194416,
194420,
194491,
194492,
194518,
194520,
195307,
195308,
195818,
195819,
},
["Pyroklasmische Paranoia"] = {
194239,
},
["Faule Aura"] = {
194243,
},
["Todesgesang"] = {
194245,
},
["Aviash herbeirufen"] = {
194255,
194256,
194359,
198214,
198216,
283259,
283264,
},
["Lasan Himmelshorn herbeirufen"] = {
194258,
},
["Gefesselter Diener"] = {
194259,
194260,
},
["The Witchqueen - Clean Up"] = {
194263,
},
["Kodo fangen"] = {
194264,
194271,
},
["Leerenschnappen"] = {
194266,
},
["Zephyriumsprengladung"] = {
194267,
194268,
194270,
194299,
194302,
194303,
194304,
194307,
194336,
194337,
},
["Windender Schmerz"] = {
194273,
194274,
},
["Wyvernbeil werfen"] = {
194275,
},
["Krähenfüße"] = {
194278,
352936,
353071,
357306,
453458,
453459,
453460,
453461,
453462,
453464,
453465,
453466,
453467,
453468,
453469,
459998,
460004,
460005,
460006,
1294900,
1294910,
1294916,
1294917,
1294925,
1309846,
1309850,
1309856,
1315057,
},
["Priesterin Driana beschwören"] = {
194285,
},
["Arkanes Konstrukt reaktivieren"] = {
194290,
},
["Teufelsferkel"] = {
194294,
},
["Herauspicken"] = {
194296,
},
["Axteinschlag"] = {
194300,
},
["Furor des Wildtiers"] = {
194306,
256971,
256986,
},
["Große Feuerbälle"] = {
194313,
},
["Immerflammenverderbnis"] = {
194314,
},
["Geschmolzene Haut"] = {
194315,
},
["Kauterisierendes Blinzeln"] = {
194316,
194318,
280015,
280173,
280177,
},
["Abscheulicher Atem"] = {
194317,
231340,
231351,
231353,
231354,
231356,
231359,
},
["Test Periodc"] = {
194322,
},
["Hidden No More: Eye Beam 01 [Male]"] = {
194326,
},
["Pyretische Zauberformel"] = {
194329,
194331,
},
["Pummeliger Glibber"] = {
194330,
},
["Angestrahlt"] = {
194333,
},
["Reward 1 Invasion Credit"] = {
194338,
},
["Der aufziehende Sturm 2"] = {
194339,
},
["Der aufziehende Sturm 3"] = {
194340,
},
["Der aufziehende Sturm 4"] = {
194341,
},
["Fokus löschen"] = {
194350,
},
["Geth'xun Attempts to Grab Doomhammer - Scene"] = {
194353,
},
["Flammengrolls Aura"] = {
194354,
},
["Düsteres Schicksal"] = {
194356,
367932,
},
["Nistspinne"] = {
194357,
},
["Fürsorgen"] = {
194361,
194370,
342614,
},
["Scene Cleanup"] = {
194362,
228584,
},
["Hidden No More: Eye Beam 02"] = {
194366,
},
["Hidden No More: Quest Abandon"] = {
194376,
},
["Zeitverlorenes Echo"] = {
194380,
194391,
194671,
},
["Leyaffinität"] = {
194383,
},
["Durchfluten"] = {
194390,
238431,
315453,
326968,
326983,
329328,
329334,
329337,
332921,
},
["Nachtwächtersturzflieger"] = {
194393,
},
["Murky Slime Start"] = {
194394,
},
["Weg der Kobra"] = {
194397,
},
["Verrottende Wurzeln"] = {
194401,
373897,
373899,
},
["Speiende Kobra"] = {
194407,
237838,
257891,
},
["Deathwing Fiery Ghost Visual"] = {
194413,
},
["Suramar Cinematic"] = {
194415,
298925,
},
["Saylannas Infusion"] = {
194417,
194418,
194419,
},
["Saylannas Infusion entfernen"] = {
194422,
},
["Skull Artifact Visual"] = {
194428,
},
["Nightmare Bomb [PH EFFECT]"] = {
194433,
},
["Verseuchter Stich"] = {
194436,
},
["Sechspfündiges Fass"] = {
194442,
194443,
},
["Eyirs Speer"] = {
194444,
194454,
},
["Vision der Waagschalen"] = {
194448,
},
["Teufelsgischt"] = {
194452,
418034,
1253811,
1253813,
},
["Wille der Hochklinge"] = {
194462,
},
["Drachenfalke der Mondfinsternis"] = {
194464,
},
["Konvaleszenz"] = {
194465,
194507,
},
["Tortransfer"] = {
194471,
194474,
194477,
194479,
},
["Teleport from Huln Flashback"] = {
194472,
194587,
231726,
},
["Höllisches Spalten"] = {
194473,
219020,
239166,
252007,
},
["Heilige Rune"] = {
194475,
194476,
1327807,
1327832,
1327833,
1327834,
1328016,
},
["Verband werfen"] = {
194478,
},
["Mal der Aschenzungen"] = {
194481,
},
["Belamys Briganten beschwören"] = {
194483,
},
["Spielercharaktere zum Beschwören von Mylra zwingen"] = {
194485,
},
["Umkreisende Winde"] = {
194486,
194493,
},
["Speersprung"] = {
194489,
194490,
277495,
277496,
286377,
286386,
286389,
286391,
},
["Force Cast - Encircling Winds"] = {
194494,
},
["Schraubenschlüssel schleudern"] = {
194498,
},
["Gefangene Schildmaid"] = {
194499,
},
["Verwüstendes Stampfen"] = {
194500,
225249,
313967,
},
["Quälender Atem"] = {
194501,
},
["Verhüllter Stoß"] = {
194506,
202174,
202434,
226245,
226493,
277046,
},
["Machtwort: Glanz"] = {
194509,
218589,
},
["Fokussiertes Licht"] = {
194513,
339984,
1238436,
1238705,
1238712,
1241688,
1280061,
1281669,
},
["Sprung des Aspiranten"] = {
194515,
194516,
},
["Wille der Vrykul"] = {
194524,
},
["Wille der Eisenzwerge"] = {
194525,
},
["Wille der Taunka"] = {
194526,
},
["Mit Wahnsinn schlagen"] = {
194529,
194533,
},
["Testing Lock"] = {
194530,
},
["Gefangener Runenmetz"] = {
194532,
},
["Segenswort: Refugium"] = {
194536,
194537,
},
["Brackwasserschwall beschwören"] = {
194540,
},
["Leyaffinität entfernen"] = {
194542,
},
["Der Wille Nordends"] = {
194544,
},
["Nach links rutschen"] = {
194549,
},
["Nach rechts rutschen"] = {
194550,
},
["Set Self to Pit Lord Death Phase"] = {
194551,
},
["Belobigung der Kirin Tor"] = {
194553,
},
["Ei-senharte Explosion"] = {
194555,
},
["Phönixei beschwören"] = {
194556,
194567,
},
["Belobigung der Schwarzen Klinge"] = {
194558,
},
["Belobigung des Argentumkreuzzugs"] = {
194559,
},
["Belobigung der Söhne Hodirs"] = {
194561,
},
["Belobigung des Wyrmruhpakts"] = {
194562,
},
["Kopfstoßkriegstreiber beschwören"] = {
194563,
},
["Kuschelsofa"] = {
194565,
194582,
194623,
},
["Conversation: Khadgar & Saurfang"] = {
194566,
},
["Belobigung des Konsortiums"] = {
194568,
},
["Belobigung der Sha'tar"] = {
194569,
},
["Belobigung von Thrallmar"] = {
194570,
},
["Infusion Credit"] = {
194572,
217196,
},
["Flammen des Lebens"] = {
194573,
},
["Belobigung der Ehrenfeste"] = {
194574,
},
["Belobigung der Expedition des Cenarius"] = {
194575,
},
["Belobigung der Hüter der Zeit"] = {
194576,
},
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["Belobigung des Unteren Viertels"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["'Unbewaffnet' mit 1H ersetzen"] = {
194580,
},
["Item - Hourglass of Eternity Force Player Cast"] = {
194581,
},
["Knochenhammer"] = {
194583,
},
["Sichern und Laden"] = {
194594,
194595,
371952,
474190,
},
["Morphaels Wahnsinn"] = {
194596,
},
["Ursprüngliche Folter"] = {
194598,
},
["Amateur Hour: Confront Hunter"] = {
194600,
},
["Verseuchung des Meeres"] = {
194602,
197262,
197264,
197517,
198110,
215670,
215672,
215695,
227937,
228054,
228088,
228102,
228515,
230268,
231329,
231459,
232375,
},
["Seelenloser Schrei"] = {
194603,
194841,
},
["Speer der Pein"] = {
194604,
235923,
235924,
235932,
235933,
238442,
242605,
242606,
242607,
242608,
242796,
243644,
246708,
332251,
},
["Belobigung der Expedition der Horde"] = {
194609,
},
["Verhüllter Blitz"] = {
194610,
},
["Peinigender Prankenhieb"] = {
194612,
},
["Belobigung der Vorhut der Allianz"] = {
194613,
},
["Wilder Schuss"] = {
194614,
},
["Harpyienschrei"] = {
194616,
},
["Auge des Seelenschmerzes beschwören"] = {
194620,
},
["Augen des Seelenschmerzes beschwören"] = {
194621,
},
["Bug Testing - Tier Transition"] = {
194622,
},
["Beam TEST"] = {
194628,
},
["Ausmerzen"] = {
194629,
194630,
194631,
244994,
245525,
329719,
329725,
329742,
329758,
432601,
1245453,
1245455,
},
["Mana Siphon Shrink"] = {
194634,
},
["Item - Hourglass of Eternity - Spawn Whisper"] = {
194635,
},
["Verfluchtes Verwunden"] = {
194636,
},
["Fluch der Hoffnung"] = {
194640,
},
["Play drum 3, summon NPCs, kill credit"] = {
194647,
},
["Item - Hourglass of Eternity - Despawn Whisper"] = {
194652,
},
["Langlebige Runen"] = {
194653,
},
["Mana Siphon Shrink Stack"] = {
194654,
},
["Schnelle Verwesung"] = {
194662,
255203,
},
["Geisterhafte Wut"] = {
194663,
228611,
},
["Geistreise"] = {
194669,
208158,
214530,
256697,
368054,
368071,
368793,
368812,
},
["Zeitspalt"] = {
194670,
194672,
},
["Durch Feuer und Flamme"] = {
194676,
194677,
},
["Faulende Galle"] = {
194686,
194687,
194688,
208044,
},
["Kriegsbalgbindungen"] = {
194695,
194703,
194711,
},
["Kriegsbalggürtel"] = {
194696,
194704,
194716,
},
["Kriegsbalgschulterschutz"] = {
194697,
194705,
194717,
},
["Kriegsbalghose"] = {
194698,
194706,
194712,
},
["Kriegsbalgmaske"] = {
194699,
194707,
194713,
},
["Kriegsbalghandschuhe"] = {
194700,
194708,
194714,
},
["Kriegsbalgfußpolster"] = {
194701,
194709,
194715,
},
["Kriegsbalgwams"] = {
194702,
194710,
194718,
},
["Schreckenslederbindungen"] = {
194719,
194727,
194787,
},
["Schreckensledergürtel"] = {
194720,
194728,
194788,
},
["Schreckenslederschulterschutz"] = {
194721,
194729,
194789,
},
["Schreckenslederhose"] = {
194722,
194730,
194786,
},
["Schreckensledermaske"] = {
194723,
194731,
194784,
},
["Schreckenslederhandschuhe"] = {
194724,
194732,
194790,
},
["Schreckenslederfußpolster"] = {
194725,
194733,
194785,
},
["Schreckenslederwams"] = {
194726,
194734,
194791,
},
["Kampfschwurarmbinden"] = {
194735,
194743,
194751,
},
["Kampfschwurgurt"] = {
194736,
194744,
194756,
},
["Kampfschwurschiftung"] = {
194737,
194745,
194757,
},
["Kampfschwurgamaschen"] = {
194738,
194746,
194752,
},
["Kampfschwurkriegshelm"] = {
194739,
194747,
194753,
},
["Kampfschwurhandschutz"] = {
194740,
194748,
194754,
},
["Kampfschwurtreter"] = {
194741,
194749,
194755,
},
["Kampfschwurhalsberge"] = {
194742,
194750,
194758,
},
["Gravurschuppenarmbinden"] = {
194759,
194767,
194796,
},
["Gravurschuppengurt"] = {
194760,
194768,
194797,
},
["Gravurschuppenschiftung"] = {
194761,
194769,
194798,
},
["Gravurschuppengamaschen"] = {
194762,
194770,
194792,
},
["Gravurschuppenkriegshelm"] = {
194763,
194771,
194794,
},
["Gravurschuppenhandschutz"] = {
194764,
194772,
194799,
},
["Gravurschuppentreter"] = {
194765,
194773,
194793,
},
["Gravurschuppenhalsberge"] = {
194766,
194774,
194795,
},
["Brennender Reifen"] = {
194775,
213325,
},
["Ledernes Haustierbett"] = {
194776,
},
["Lederne Haustierleine"] = {
194778,
213314,
445569,
},
["Ledernes Kuschelsofa"] = {
194779,
},
["Urhornzaumzeug"] = {
194780,
},
["General Trigger 10 to Chained Stuff"] = {
194802,
},
["Play drum 2, summon NPC, kill credit"] = {
194804,
},
["Play drum 1, summon NPCs, kill credit"] = {
194805,
},
["Wichtelmutter"] = {
194806,
},
["Gräuelschnauzes Reißzahn"] = {
194807,
},
["Liste mit Mustern: Stiefel der Verheerten Inseln"] = {
194813,
},
["Drelanim Wisperwind"] = {
194814,
194816,
205733,
205737,
205738,
},
["Kürschnertechnik: Steinbalgleder (Rang 1)"] = {
194817,
},
["Kürschnertechnik: Steinbalgleder (Rang 2)"] = {
194818,
},
["Kürschnertechnik: Steinbalgleder (Rang 3)"] = {
194819,
},
["Kürschnertechnik: Sturmschuppen (Rang 1)"] = {
194820,
},
["Kürschnertechnik: Sturmschuppen (Rang 2)"] = {
194821,
},
["Kürschnertechnik: Sturmschuppen (Rang 3)"] = {
194822,
},
["Kürschnertechnik: Teufelsbalg (Rang 1)"] = {
194823,
},
["Kürschnertechnik: Teufelsbalg (Rang 2)"] = {
194824,
},
["Kürschnertechnik: Teufelsbalg (Rang 3)"] = {
194825,
},
["Kürschnertechnik: Intakter Zahn"] = {
194826,
},
["Kürschnertechnik: Intakte Kralle"] = {
194827,
},
["Kürschnertechnik: Schlachten der Verheerten Inseln"] = {
194828,
},
["Kürschnertechnik: Ausweidung der Verheerten Inseln"] = {
194829,
},
["Muster: Kriegsbalgwams"] = {
194830,
},
["Exhumierung"] = {
194837,
},
["Test Legion Creep"] = {
194838,
},
["Energiefalle"] = {
194845,
194848,
194863,
194867,
},
["Szenario starten"] = {
194854,
195504,
199359,
199362,
200171,
200172,
200213,
200224,
200574,
201617,
201618,
202500,
202501,
203241,
203243,
215653,
218015,
232169,
233202,
292027,
389597,
389621,
397735,
401289,
405490,
412898,
1293798,
},
["Drachenfeuergranate"] = {
194855,
194858,
},
["Ping Nearby Bear"] = {
194857,
},
["Drachenfeuersbrunst"] = {
194859,
},
["Liste mit Mustern: Kriegsbalgrüstung"] = {
194862,
},
["Toxischer Pfeil"] = {
194868,
},
["Mana Siphon Controller"] = {
194869,
194870,
},
["Stürzen"] = {
194871,
210465,
266988,
266989,
287135,
287136,
346953,
448147,
448151,
450149,
451408,
451410,
1271142,
},
["Ritssyns Convo 01"] = {
194876,
},
["Test Legion Spike"] = {
194877,
},
["Eisige Klauen"] = {
194878,
194879,
241267,
258082,
},
["Drogbar für Trommelquest beschwören"] = {
194889,
},
["Muster: Kampfschwurrüstung"] = {
194891,
},
["Muster: Kampfschwurhalsberge"] = {
194892,
},
["Brutattrappe"] = {
194894,
},
["Verkrüppelndes Heulen"] = {
194896,
},
["Drum 3, summon NPC 2"] = {
194897,
},
["Pläne: Helme der Verheerten Inseln"] = {
194898,
},
["Vom Himmel geholt"] = {
194899,
204719,
},
["Dunkler Pfeil"] = {
194900,
194943,
443605,
443617,
448569,
448571,
},
["Stufenaufstieg: Lehrling"] = {
194901,
},
["Teufelsbestie kontrollieren"] = {
194903,
},
["Play drum 3 summon drogbar"] = {
194905,
},
["Aura von Trommel 3"] = {
194906,
},
["Unter null"] = {
194907,
195752,
},
["Kein Reue"] = {
194910,
},
["Beißende Winde"] = {
194911,
289625,
314132,
314134,
},
["Aufziehender Sturm"] = {
194912,
211805,
260084,
260086,
260090,
273409,
273412,
273414,
273415,
276674,
288131,
376098,
376117,
376118,
376144,
376151,
376154,
377705,
385312,
394864,
454907,
1242203,
1251356,
1251357,
1251366,
1251367,
1254864,
1254867,
1254869,
1254870,
1258587,
1258589,
1258591,
1258592,
1258593,
1258767,
1258768,
1258769,
1258770,
1258771,
1258892,
1264790,
1264791,
1264796,
1284022,
1284023,
1284024,
1284025,
1284026,
1284027,
1284029,
1284030,
1284098,
1285602,
1285604,
1285622,
1285665,
1285988,
1286658,
1288778,
1289077,
1289204,
1289299,
1289333,
},
["Unaufhaltbarer Gletscher"] = {
194913,
195975,
232752,
281491,
391892,
394500,
},
["Alle werden dienen"] = {
194916,
},
["Pestilenzpusteln"] = {
194917,
220211,
},
["Verseuchte Runenwaffe"] = {
194918,
195758,
},
["Verbesserte eisige Gegenwehr"] = {
194920,
},
["Wächter verspotten"] = {
194923,
194967,
194968,
},
["Jenseits der Tore"] = {
194926,
},
["Dämonengeheimnisse: Wahl zwischen Verwüstung und Rachsucht"] = {
194938,
},
["Dämonengeheimnisse: Verwüstungsspezialisierung gewählt"] = {
194939,
},
["Dämonengeheimnisse: Rachsuchtspezialisierung gewählt"] = {
194940,
},
["Entfesselte Dominanz"] = {
194947,
245058,
245061,
},
["Muster: Kriegsbalgschulterschutz"] = {
194948,
},
["Liste mit Mustern: Hochberglederverarbeitung"] = {
194952,
},
["Genn Taunt Dreadguard 04"] = {
194954,
},
["Genn Taunt Dreadguard 01"] = {
194955,
},
["Stufenaufstieg: Geselle"] = {
194957,
},
["Liste mit Mustern: Azsunianische Lederverarbeitung"] = {
194959,
},
["Seelenechos"] = {
194960,
194966,
194969,
194981,
330462,
},
["Einsatz in Ashran"] = {
194961,
},
["Stufenaufstieg: Experte"] = {
194962,
},
["Muster: Kampfschwurschiftung"] = {
194965,
},
["Play drum 2, summon NPC 2, cast"] = {
194974,
},
["Play drum 2, summon NPC 3"] = {
194975,
},
["Muster: Kriegsbalgwams (Rang 2)"] = {
194976,
},
["Gefallener Vrykul"] = {
194988,
203058,
},
["Play drum 1, summon NPC 2"] = {
194989,
},
["Teufelsfalle"] = {
194990,
194991,
214735,
214806,
254943,
},
["Cry Havoc and Let Slip the Illidari!: Allari Taught"] = {
194996,
},
["Liste mit Mustern: Fortgeschrittene Hochberglederverarbeitung"] = {
194997,
},
["Quest Complete: Exorcism"] = {
195002,
},
["Liste mit Mustern: Fortgeschrittene azsunianische Lederverarbeitung"] = {
195003,
},
["Zum Zweiten teleportieren"] = {
195009,
},
["Chi - Zum Ersten teleportieren"] = {
195010,
},
["Zum Dritten teleportieren"] = {
195012,
},
["Cry Havoc and Let Slip the Illidari!: Cyana Taught"] = {
195019,
},
["Cry Havoc and Let Slip the Illidari!: Kayn Taught"] = {
195020,
},
["Cry Havoc and Let Slip the Illidari!: Kor'vas Taught"] = {
195021,
},
["Cry Havoc and Let Slip the Illidari!: Mannethrel Taught"] = {
195022,
},
["Zeitsiegel"] = {
195023,
},
["Maylas Aufstieg"] = {
195026,
},
["Wogende Rauchwolke"] = {
195027,
},
["Bergen"] = {
195028,
215656,
259224,
259368,
260491,
330831,
360204,
360205,
360208,
423164,
468749,
1236722,
1238220,
1238222,
1238223,
1238224,
1238225,
1238226,
1302710,
1303355,
},
["Schredderpilot"] = {
195029,
},
["Unbeugsamer Stoß"] = {
195031,
195033,
195035,
195036,
195038,
224473,
260040,
},
["Strahlungsstufe"] = {
195034,
},
["Verjüngende Wasser"] = {
195043,
195046,
195060,
267602,
267606,
300557,
},
["Zinnin beschwören"] = {
195044,
195045,
},
["Schrecklicher Krallenhieb"] = {
195047,
},
["Navarrogg Exit Teleport"] = {
195048,
},
["Grabende Maden"] = {
195049,
},
["Starrender Strahl"] = {
195051,
195054,
195058,
195061,
210156,
210157,
210160,
210161,
235826,
235828,
235829,
235831,
253990,
253991,
253993,
253994,
},
["Slimeweed Trigger"] = {
195053,
},
["Ping Slimeweed"] = {
195055,
},
["Ruf der Kriegsklingen"] = {
195057,
195151,
195154,
208338,
208464,
},
["Cosmetic - Channel - Helya Empowers Warswords"] = {
195062,
},
["Jubeka beschwören"] = {
195065,
195066,
},
["Shinfel beschwören"] = {
195067,
195068,
},
["Die Führung über den Irdenen Ring übernehmen"] = {
195070,
},
["Kayn und Altruis befreien"] = {
195075,
},
["Orden des Irdenen Rings"] = {
195078,
},
["Gnomenverwandlung"] = {
195086,
},
["Faulbeschuss"] = {
195087,
195088,
},
["Begrüßung von Schwester Yang"] = {
195089,
195090,
},
["Lederverarbeitungsrezept erschaffen"] = {
195093,
},
["Korallenschlitzer"] = {
195094,
},
["Liste mit Mustern: Kunstvolle Hochberglederverarbeitung"] = {
195098,
},
["Scout It Out: Back to Camp"] = {
195100,
},
["Liste mit Mustern: Fachmännische azsunianische Lederverarbeitung"] = {
195101,
},
["Vorräte der Verteidiger platzieren"] = {
195102,
},
["Stachelpanzer"] = {
195103,
195104,
219171,
219174,
298909,
298938,
369823,
369826,
457872,
457873,
},
["Schemen von Xavius"] = {
195106,
208728,
209014,
},
["Dungeon Temp Nightmare Shader"] = {
195110,
},
["Vision des Hammers"] = {
195111,
},
["Vision der Hoffnung"] = {
195117,
},
["Force General Trigger to Kayn"] = {
195124,
},
["Kern reparieren"] = {
195130,
},
["Brandmal der Aldrachi"] = {
195131,
},
["Die Geister der Erde rufen"] = {
195132,
195134,
},
["Die Invasion von Niskara: Questabbruch"] = {
195133,
},
["Ebyssian Conversation"] = {
195135,
},
["Rote Wolke beschwören"] = {
195136,
},
["Die Dunkelsteine herbeirufen"] = {
195144,
195145,
},
["Die Himmelshörner herbeirufen"] = {
195146,
195148,
},
["Die Flussmähnen herbeirufen"] = {
195149,
195150,
},
["Stop the Bombardment: Illidari Foothold Demon Ward Area Trigger"] = {
195152,
},
["Stoppt das Bombardement: Verteidigungsrakete des Dämonenzauberschutzes 01"] = {
195153,
},
["Cosmetic - Skin Hippogryph"] = {
195156,
},
["Gegenstand anstoßen - Eisheulers Balg"] = {
195157,
},
["Gegenstand anstoßen - Occu'thars Balg"] = {
195158,
},
["Gegenstand anstoßen - Horridons Balg"] = {
195159,
},
["Gegenstand anstoßen - Fenryrs Balg"] = {
195160,
},
["Gegenstand anstoßen - Schuppe von Drakol'nir"] = {
195161,
},
["Gegenstand anstoßen - Schuppe von Nethergroll"] = {
195162,
},
["Gegenstand anstoßen - Schuppe von Sartharion"] = {
195163,
},
["Gegenstand anstoßen - Schuppe von Garalon"] = {
195164,
},
["Gegenstand anstoßen - Schuppe von Serpentrix"] = {
195165,
},
["Gegenstand anstoßen - Gewaltige Hippogryphenschuppe"] = {
195166,
},
["Wirbelnder Strudel"] = {
195167,
},
["Piratenhut"] = {
195175,
195184,
195208,
195209,
240354,
252046,
257086,
258160,
272859,
283236,
344769,
},
["Dreizack der Sashj'tar"] = {
195179,
195186,
},
["Markzerfetzer"] = {
195182,
290541,
290558,
316746,
},
["Mit dem schiffbrüchigen Gefangenen sprechen"] = {
195183,
},
["Sprengen"] = {
195187,
200201,
202663,
204073,
204218,
204260,
219690,
219816,
},
["Gegenmaßnahme"] = {
195189,
1298988,
},
["Gegenmaßnahmen aktivieren"] = {
195213,
196169,
200364,
204588,
},
["Augenklappe"] = {
195219,
284907,
},
["Startquest Choice 1"] = {
195221,
},
["Sturmpeitsche"] = {
195222,
207835,
213430,
},
["Startquest Choice 2"] = {
195223,
},
["Startquest Choice 3"] = {
195224,
},
["Stop the Bombardment: Legion Devastator Missile Visual"] = {
195226,
},
["Raum einfrieren"] = {
195227,
198229,
},
["Summon Archmage 3"] = {
195228,
},
["Permanentes Totstellen (verbrannt, betäubt, nicht aufspürbar, unbenutzbar, immun)"] = {
195230,
},
["Helya taucht auf"] = {
195231,
},
["Verzehrte Seelen"] = {
195233,
},
["Mod Scale -90%"] = {
195239,
},
["Klingenkiemen"] = {
195240,
},
["Muster: Brennender Reifen"] = {
195241,
},
["Gesammelte Seelen"] = {
195242,
254974,
},
["Interact demon vellum, summon NPCs, kill credit"] = {
195246,
},
["Doppel"] = {
195250,
219051,
},
["Gefängnisblase"] = {
195253,
},
["Wirbelnde Sense"] = {
195254,
196517,
224718,
},
["Larry Test Polymorph Blue Jewel"] = {
195257,
},
["Mutters gutes Kürschnermesser"] = {
195258,
195260,
},
["Erzmagierin Moderas Vorladung"] = {
195264,
},
["Dunkle Himmel"] = {
195265,
},
["Kunst des Todes"] = {
195266,
},
["Stärke von Xuen"] = {
195267,
},
["Kraft der tausend Kraniche"] = {
195269,
},
["Strudel betreten"] = {
195271,
196756,
},
["Verstärkte Rüstung"] = {
195282,
212277,
232046,
232244,
253084,
267279,
},
["Kampfeshitze"] = {
195283,
1224108,
1224110,
},
["Kor'vas Blutdorn beschwören"] = {
195286,
},
["Kayn Sonnenzorn beschwören"] = {
195287,
222951,
},
["Fäuste des Windes"] = {
195291,
},
["Entkräftender Schrei"] = {
195293,
219053,
258128,
},
["Gutes Karma"] = {
195295,
195312,
195318,
280195,
285594,
},
["Großen Strudel betreten"] = {
195296,
},
["Spiritueller Fokus"] = {
195298,
280197,
},
["Kraftübertragung"] = {
195300,
195321,
395342,
},
["Arkane Projektion"] = {
195301,
225212,
303674,
1303983,
},
["Wirbelndes Wasser"] = {
195309,
453407,
465843,
},
["Erasmus' Sprung"] = {
195310,
},
["Interact Dormant Quill, kill credit"] = {
195313,
},
["Muster: Ledernes Reitzaumzeug"] = {
195314,
},
["Eisige Liebkosung"] = {
195315,
},
["Eiszeit"] = {
195317,
235227,
},
["Interact Dormant Broom, kill credit"] = {
195319,
},
["Die Kälte, sie ist nun ein Teil von mir"] = {
195322,
212378,
212416,
},
["Verdorrte eliminieren"] = {
195325,
197242,
},
["Liste mit Mustern: Teufelslederverarbeitung"] = {
195326,
},
["Beschützer der Schwachen"] = {
195329,
195330,
373035,
373036,
},
["Dämonengeschmiedet"] = {
195333,
},
["Interact Dormant Lantern, kill credit"] = {
195337,
},
["Finish druid quest, kill credit"] = {
195339,
},
["Ruf des Artefakts"] = {
195343,
},
["Kristallruf"] = {
195344,
},
["Gefrorene Adern"] = {
195345,
},
["Brandblase"] = {
195346,
},
["Klarheit der Gedanken"] = {
195351,
336067,
},
["Der Sturm wütet"] = {
195352,
},
["Schild von Alodi"] = {
195354,
},
["Einberufung des Magierordens"] = {
195356,
},
["GoGoGo Cancel"] = {
195358,
},
["Eid des Scharfsehers"] = {
195359,
381785,
381786,
},
["Flugzeug fliegen"] = {
195361,
},
["Nachtbrunnenenergie"] = {
195362,
214571,
214572,
214577,
},
["Wütender Zorn"] = {
195363,
197156,
222266,
451327,
463457,
},
["Fauliger Wogling"] = {
195368,
},
["Distelblattabenteurer"] = {
195369,
},
["Auferstandenes Säblerkätzchen"] = {
195370,
},
["Leave satyr at Felblaze, kill credit"] = {
195371,
},
["Leave satyr at temple, kill credit"] = {
195373,
},
["Demon Flyover Scene"] = {
195374,
},
["Periodic Bubble"] = {
195375,
},
["Zu den Wassergeistern sprechen"] = {
195376,
},
["Leylichtbinder"] = {
195379,
},
["Murky mit Murlocs befreundet"] = {
195382,
},
["Leylichtbinder - Rot"] = {
195384,
},
["Leylichtbinder - Orange"] = {
195385,
},
["Turniersouvenir"] = {
195386,
},
["Stoßdämmung"] = {
195389,
},
["Dämonen erschaffen"] = {
195390,
},
["Tjoster"] = {
195391,
214626,
},
["Create TH Conversation"] = {
195398,
195404,
195406,
195408,
195411,
195413,
195415,
195426,
195436,
195443,
197276,
197389,
197404,
197405,
198671,
198701,
198705,
198707,
198710,
198711,
199122,
199123,
199124,
199125,
199583,
199608,
200668,
200670,
200673,
200690,
200792,
200801,
200893,
200894,
200895,
200971,
201029,
201034,
201103,
201104,
201105,
201106,
201107,
201254,
201282,
201338,
201339,
201341,
201851,
201878,
201912,
201914,
201916,
201955,
202050,
202185,
202738,
203799,
204096,
204097,
204098,
204103,
204104,
204105,
204106,
204107,
204108,
204111,
204112,
204113,
204115,
204116,
204117,
204187,
204188,
204189,
204296,
204297,
204298,
206571,
206713,
206772,
206773,
206990,
207008,
207153,
207464,
207468,
207470,
207474,
207475,
207476,
207478,
207521,
207522,
207530,
207539,
207585,
207660,
207661,
208241,
208356,
208358,
208360,
208374,
208389,
208390,
208393,
208395,
208404,
208455,
208456,
208476,
208477,
209147,
209295,
209299,
209319,
209320,
209345,
209362,
209372,
209382,
209383,
209384,
209392,
209445,
209451,
209535,
210459,
210473,
210497,
210640,
210668,
210717,
211216,
211420,
211456,
211463,
211560,
211564,
211688,
211690,
211694,
211728,
211730,
211731,
211738,
211753,
211820,
211823,
211824,
211826,
211827,
211960,
212050,
214080,
214874,
215162,
215163,
215379,
215408,
215609,
216237,
218937,
218939,
228475,
228498,
228680,
228681,
231307,
232540,
232570,
232571,
246077,
246079,
246226,
246227,
247047,
247052,
247053,
247055,
250200,
250202,
251632,
251633,
251848,
251850,
251886,
251887,
262866,
268661,
275716,
},
["Orkanstoß"] = {
195399,
195403,
356335,
},
["Schattenrückzug"] = {
195402,
196625,
},
["PvP-Schmuckstück des Söldners"] = {
195405,
},
["Turnierprahlerei"] = {
195407,
},
["Magie kanalisieren"] = {
195417,
195421,
196658,
196660,
196676,
196706,
196711,
196715,
200274,
200447,
},
["Dienstverweigerung"] = {
195431,
195437,
},
["Runengefängnis"] = {
195442,
195464,
},
["Nachtklinge"] = {
195452,
203867,
222018,
224991,
},
["Effekte der Syxsehnzrute"] = {
195461,
},
["Thieving Thistleleaf Start Credit"] = {
195468,
},
["Fallenkiste platzieren"] = {
195470,
},
["Schleifschleim"] = {
195473,
},
["Zerschmetterte Rune"] = {
195474,
195493,
198962,
228391,
277486,
},
["Ich bin eine Harpune"] = {
195476,
},
["Leave Murky Vehicle"] = {
195477,
231127,
},
["Leave Murky Vehicle Condition"] = {
195478,
231161,
},
["Mit Schwung und Elan"] = {
195483,
195488,
195497,
},
["Nicht ganz so unschuldige Kiste"] = {
195484,
},
["Entschärfte Schatztruhenfalle"] = {
195492,
},
["Spinnen beschwören"] = {
195494,
197408,
},
["Gilnearische Silberbrosche"] = {
195498,
},
["Bilgewasser Spezial"] = {
195499,
195500,
195502,
},
["Kammer blockieren"] = {
195501,
},
["Kurze Lunte"] = {
195505,
196326,
473115,
473117,
473119,
},
["Rasiermesserscharfe Axt"] = {
195506,
195508,
},
["Verderbte Wunden"] = {
195507,
205631,
},
["Distelblattverkleidung"] = {
195509,
},
["SCHLEUDERSITZ!"] = {
195510,
},
["Die Invasion beginnt: Gleven werfen"] = {
195514,
},
["Energieausbruch"] = {
195516,
195523,
365835,
381308,
390329,
390487,
390500,
390506,
390526,
390565,
391656,
405267,
451498,
451500,
},
["Dunkles Verwunden"] = {
195520,
},
["Seepferd der Sashj'tar reiten"] = {
195527,
},
["Sturmschauer"] = {
195531,
195538,
},
["Die gefrorene Sonne"] = {
195532,
195533,
195536,
},
["Vampirische Teufelsfledermaus beschwören"] = {
195537,
},
["Wildes Zerhacken"] = {
195540,
},
["Winziges Alptraumtotem"] = {
195545,
},
["Remove Passive Health Regen (70%)"] = {
195548,
},
["Nach Eiskrone teleportieren"] = {
195549,
},
["Rat verschwinden lassen"] = {
195550,
196044,
},
["Rat erneut erschaffen"] = {
195551,
196045,
},
["Nobundo ist in Bewegung"] = {
195552,
},
["Ping Council"] = {
195553,
196042,
199318,
},
["Magierportal beschwören"] = {
195555,
},
["Schwache Furcht"] = {
195556,
},
["Phasenvorbereitung"] = {
195557,
196043,
199195,
199876,
200488,
219076,
259785,
261016,
263954,
},
["Hammer der allwaltenden Gerechtigkeit"] = {
195558,
195583,
},
["Innere Erneuerung"] = {
195559,
195606,
},
["Feuerwolke"] = {
195560,
195566,
},
["Blendendes Picken"] = {
195561,
233400,
258822,
291399,
394746,
},
["Erdnussbuttermarmeladensandwich"] = {
195562,
},
["Verbannt"] = {
195564,
364829,
},
["Faulschmettern"] = {
195571,
},
["Ertränkendes Schmettern"] = {
195575,
},
["Wirbelnder Nebel"] = {
195576,
195577,
},
["Phantomlanze"] = {
195579,
},
["Speer der Verdammten"] = {
195580,
},
["Helbiss"] = {
195581,
198603,
},
["Schwelendes Fass"] = {
195586,
195598,
195603,
},
["Feuriges Blinzeln"] = {
195590,
195631,
195632,
195669,
},
["Schnell wie der Wind"] = {
195599,
195605,
},
["Schwarzer Eiszapfen"] = {
195600,
195609,
195611,
},
["Legionsportal öffnen"] = {
195604,
},
["Beute: Söldnermedaillon"] = {
195607,
},
["Kill Credit: \"Bad Intentions\" Feathersong Quest Gossip"] = {
195612,
},
["Item - Pocket Portal Imp Summon"] = {
195613,
},
["Kiste mit Kettenrüstungen erschaffen"] = {
195614,
},
["Schwarzes Eis"] = {
195615,
},
["Söldnerreittier"] = {
195616,
195714,
195715,
195716,
195717,
195718,
195719,
195721,
195722,
195723,
195725,
195729,
195730,
261409,
261410,
261411,
261412,
281140,
281141,
},
["Path of Huln - Start Ping"] = {
195623,
},
["Geistreise abbrechen"] = {
195624,
256704,
},
["Taschenalptraumportal - Regelmäßiger Effekt"] = {
195626,
},
["Gelegenheit"] = {
195627,
279876,
473192,
1254567,
},
["Flüchtiger Kämpfer"] = {
195630,
},
["Präparierter Schatz"] = {
195633,
},
["Feuerwerk für den präparierten Schatz"] = {
195634,
},
["Hin und zurück"] = {
195639,
},
["Entschärfte Schatztruhe"] = {
195641,
},
["Staubausbruch"] = {
195642,
242050,
246559,
262758,
262845,
319737,
322346,
322910,
},
["The Gauntlet Event: The Gauntlet Event TH Warning Conversation"] = {
195644,
},
["Nobundos Aura abbrechen"] = {
195648,
},
["Endloser Schatz"] = {
195649,
},
["Scherwinde"] = {
195650,
195651,
195653,
196061,
196062,
321344,
388369,
388398,
388401,
388407,
388410,
388988,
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
["Konvergenzausrichtung"] = {
195655,
},
["Schatzende"] = {
195663,
},
["Torauslöser"] = {
195670,
},
["Hohe Trommel"] = {
195672,
206155,
206159,
},
["Geschärfte Hörner"] = {
195673,
},
["Verzerrung"] = {
195676,
196262,
212801,
409038,
414462,
1295381,
1295383,
},
["Blazesight Occulus Summon Cosmetics"] = {
195678,
},
["Letzte Schatztruhe"] = {
195680,
},
["Drum Medium"] = {
195681,
},
["Brennendes Starren"] = {
195682,
195688,
195703,
},
["Drum Low"] = {
195685,
},
["Drum Lower"] = {
195686,
},
["Lower Drum Aura"] = {
195687,
},
["Low Drum Aura"] = {
195689,
},
["Medium Drum Aura"] = {
195690,
},
["High Drum Aura"] = {
195691,
},
["Endlosen Schatz platzieren"] = {
195692,
},
["Drum Jump Aura"] = {
195695,
},
["Teufelsaszendenz"] = {
195697,
195705,
},
["Drump Jump Aura"] = {
195698,
},
["Erhebt Euch!"] = {
195699,
},
["Manifestation des Zorns beschwören"] = {
195700,
},
["Kleintier aufspüren"] = {
195702,
},
["Kleintier gefunden"] = {
195704,
},
["Vision des grünen Aspekts"] = {
195708,
},
["Ehrenhaftes Medaillon"] = {
195710,
},
["Lohfal Flusspelz beschwören"] = {
195711,
},
["Kill Credit: Level Up Expert"] = {
195713,
},
["Wilde Klauen"] = {
195720,
253984,
369157,
369160,
},
["Wildes Zermalmen"] = {
195724,
270121,
275086,
1303481,
1303488,
1303490,
},
["Item - Pocket Portal Imp Instakill"] = {
195733,
},
["Sargeras' Erwählter"] = {
195734,
195735,
197436,
},
["Red Cloud Cosmetic"] = {
195736,
},
["Schattenvolumennebel"] = {
195741,
},
["Rosaroter Strahl"] = {
195743,
},
["Luftabwehrbeschuss"] = {
195744,
},
["Rivermane War Harness Visual"] = {
195746,
},
["Halewa Leuchtwind beschwören"] = {
195749,
},
["Verschlissene Puppe beschwören"] = {
195753,
},
["Garuu Steinschweif beschwören"] = {
195754,
},
["Ewige Bindung"] = {
195755,
377668,
},
["Untersucht die Leiche"] = {
195759,
},
["Scheiben der Titanen"] = {
195762,
195763,
},
["Läuternder Schuss"] = {
195764,
195770,
218842,
},
["Wächterkugel aktivieren"] = {
195765,
},
["Wrathion Conversation"] = {
195766,
},
["Titan Orb Cosmetics"] = {
195768,
},
["Verringerung der Mahlstrommacht"] = {
195769,
},
["Teufelsbande"] = {
195772,
195773,
226351,
},
["Mondfederpräsenz"] = {
195775,
},
["Mondfederfieber"] = {
195776,
},
["Mondfederstatue beschwören"] = {
195782,
},
["Einsame Tränen"] = {
195784,
195786,
195787,
},
["Ping Jubeka"] = {
195785,
199213,
},
["Brennender Schlitzer"] = {
195789,
204669,
204694,
270368,
},
["Quarantäne"] = {
195791,
195804,
195808,
195820,
195846,
},
["Drum 1 Visual Aura"] = {
195792,
},
["Drum 2 Visual Aura"] = {
195796,
},
["Drum 3 Visual Aura"] = {
195797,
},
["Flüsternde Winde sprechen zu dem Spielercharakter"] = {
195798,
},
["Lichtgeschmiedete Verteidigungsmatrix"] = {
195799,
195807,
195811,
195824,
},
["Mondkinfeder"] = {
195802,
},
["Torgrul beschwören"] = {
195803,
},
["Mondkinmauser"] = {
195805,
},
["Segen des Wegbehüters"] = {
195806,
},
["Juwelenbesetzter Dietrich"] = {
195809,
195881,
},
["Mondkinstimmung"] = {
195810,
},
["Korpuskristall"] = {
195814,
},
["Mondkinwahn"] = {
195816,
},
["Ping Zinnin"] = {
195817,
196041,
199209,
},
["Seat of Command: Jace's Demon Ward Area Trigger"] = {
195821,
},
["Lichtgeschmiedete Schildwache"] = {
195822,
},
["Kill Credit: \"End of the Line\" Feathersong Quest Gossip"] = {
195825,
},
["Quarantäne zerschmettern"] = {
195826,
},
["Illidari Area Trigger"] = {
195834,
},
["Ausbreitung des Mondfederfiebers"] = {
195837,
},
["Unused - Moonfeather Fever Spread"] = {
195839,
},
["Unused - Moonfeather Presence"] = {
195841,
},
["Hub Intro Ping"] = {
195844,
},
["Portalverbindung"] = {
195847,
},
["Tödlicher Tiefenbernstein"] = {
195848,
},
["Spiegelnder Azsunit"] = {
195849,
},
["Vielseitiger Himmelsstein"] = {
195850,
},
["Meisterlicher Königinnenopal"] = {
195851,
},
["Tödliches Auge der Prophezeiung"] = {
195852,
},
["Spiegelndes Morgenlicht"] = {
195853,
},
["Vielseitiger Mahlstromsaphir"] = {
195854,
},
["Meisterlicher Schattenrubin"] = {
195855,
},
["Tiefenbernsteinring"] = {
195856,
195902,
195923,
},
["Himmelssteinring"] = {
195857,
195903,
195924,
},
["Azsunitring"] = {
195858,
195904,
195925,
},
["Tiefenbernsteinanhänger"] = {
195859,
195905,
195926,
},
["Himmelssteinanhänger"] = {
195860,
195906,
195927,
},
["Azsunitanhänger"] = {
195861,
195907,
195928,
},
["Prophetisches Band"] = {
195862,
195908,
195929,
},
["Mahlstromband"] = {
195863,
195909,
195930,
},
["Morgenlichtband"] = {
195864,
195910,
195931,
},
["Magischer Schattenrubinanhänger"] = {
195865,
195911,
195932,
},
["Gesegnetes Morgenlichtmedaillon"] = {
195866,
195912,
195933,
},
["Verschlungener Pandemonithalsreif"] = {
195867,
195913,
195934,
},
["Verstohlener Schattenrubinanhänger"] = {
195868,
195914,
195935,
},
["Stille Prophezeiungshalskette"] = {
195869,
195915,
195936,
},
["Rachsüchtiger Pandemonithalsreif"] = {
195870,
195916,
195937,
},
["Laubgrünes Mahlstromamulett"] = {
195871,
195917,
195938,
},
["Kühne Prophezeiungshalskette"] = {
195872,
195918,
195939,
},
["Uraltes Mahlstromamulett"] = {
195873,
195919,
195940,
},
["Rechtschaffenes Morgenlichtmedaillon"] = {
195874,
195920,
195941,
},
["Tobendes Wutsteinkehlstück"] = {
195875,
195921,
195942,
},
["Finsteres Wutsteinkehlstück"] = {
195876,
195922,
195943,
},
["Säblerauge"] = {
195877,
},
["Säblerauge der Stärke"] = {
195878,
},
["Säblerauge der Beweglichkeit"] = {
195879,
},
["Säblerauge der Intelligenz"] = {
195880,
},
["JewelCraft"] = {
195882,
196067,
},
["Plapperstein"] = {
195883,
},
["Mystischer Nebel"] = {
195886,
196026,
1237990,
1238023,
1238029,
1284993,
},
["Thalyssra, Übergang, Wächteraura"] = {
195888,
},
["Missionskarte"] = {
195894,
},
["Angepasst"] = {
195901,
336139,
},
["Blutruf"] = {
195947,
195959,
203381,
203405,
203452,
276659,
},
["Pfad der Elothirblätter"] = {
195948,
},
["Pfad Elothirs"] = {
195949,
},
["Frostblock"] = {
195962,
},
["Nebelvulpes, passiv"] = {
195974,
},
["Schmiedehammer"] = {
195978,
389594,
},
["Fragiles Eis"] = {
195983,
201155,
},
["Gespenstischer Sturm"] = {
195986,
195996,
197852,
197853,
},
["7.0 Stalker's Mark Special Loot Bomb- JPCH"] = {
195990,
},
["Taschenfreund"] = {
195991,
195994,
},
["Wahrer Schurke"] = {
196000,
196001,
},
["Dämonenjäger: Anfänglicher Zauber"] = {
196002,
228520,
298915,
},
["Die Invasion von Niskara: Phasierbaren MO-Teufelshammer sehen"] = {
196003,
},
["Flammenbrockenschmettern"] = {
196011,
},
["Fire Boulder 00"] = {
196012,
196014,
196016,
196018,
},
["Fire Boulder 01"] = {
196013,
196015,
196017,
196019,
},
["Felo'melorn ergreifen"] = {
196020,
196021,
196022,
},
["Felo'melorn"] = {
196023,
},
["_JKL Hover Test"] = {
196032,
},
["Bombardementexplosion"] = {
196034,
},
["_JKL Speed Cap low"] = {
196036,
},
["_JKL Speed Cap high"] = {
196037,
},
["_JKL High Speed"] = {
196038,
},
["Ping Shinfel"] = {
196040,
},
["Federsangs Elixier"] = {
196046,
},
["Unterdrückungsprotokoll"] = {
196047,
196068,
196070,
196072,
196074,
196213,
245276,
},
["Interagieren: Fjolrik"] = {
196048,
203190,
},
["Interagieren: Stokalfr"] = {
196049,
203198,
},
["Furorfäustespiegelbild"] = {
196050,
},
["FOF Visual Dummy"] = {
196051,
},
["Blaue Drachenschuppe erschaffen"] = {
196054,
},
["Doppelsprung"] = {
196055,
205354,
371587,
396850,
396853,
404605,
404606,
},
["Huln Flashback: Longer Blackout"] = {
196056,
},
["Muster: Kampfschwurhalsberge (Rang 2)"] = {
196065,
},
["Klippendorn sammeln"] = {
196069,
},
["Teufelspirscher"] = {
196075,
196077,
208736,
},
["Seelen rufen"] = {
196078,
196925,
},
["Tornadotritte"] = {
196082,
261683,
},
["Abstieg nach Tiefenheim"] = {
196083,
207282,
},
["Portalexplosion"] = {
196084,
231916,
235046,
},
["Läuternde Macht"] = {
196088,
196115,
318465,
},
["Taschenfreund verbrauchen"] = {
196089,
},
["Kel'danaths Notiz 01-02"] = {
196091,
},
["Kel'danaths Notiz 03"] = {
196092,
},
["Teleport to Stonedark Grotto"] = {
196094,
196095,
},
["Hält einen drogbarischen Kessel"] = {
196096,
},
["Höllenqual"] = {
196102,
},
["Absolute Verderbnis"] = {
196103,
260997,
},
["Ansteckung"] = {
196105,
267242,
337959,
337961,
453096,
},
["Mrrglrr!"] = {
196107,
196108,
},
["Gezackte Klauen"] = {
196111,
200409,
273624,
286673,
286674,
334971,
1237601,
1269908,
},
["Kill Credit for Scenario Completion"] = {
196116,
},
["Liest Tagebuch"] = {
196117,
},
["Trennender Hieb"] = {
196122,
275090,
},
["Brennende Klauen"] = {
196126,
401325,
401327,
401330,
401339,
403120,
417928,
424646,
1253519,
1253520,
1253521,
},
["Sandfontäne"] = {
196127,
196129,
386993,
392285,
395174,
},
["Raubzug in Hochfels"] = {
196130,
},
["Donnertrommelstapel"] = {
196131,
},
["Thunder Drum Circle Credit"] = {
196132,
},
["Gezeitenwirbel"] = {
196133,
196135,
405893,
456320,
},
["Raubzug in der Schwarzfelsgießerei"] = {
196134,
},
["Instabile Runenmacht"] = {
196136,
},
["Schwarzfelsbrecher"] = {
196138,
},
["Blendende Sande"] = {
196154,
},
["Erkennen des Aschenbringers"] = {
196163,
196168,
196193,
196212,
196323,
196324,
},
["Kanalisiertes Ducken"] = {
196167,
},
["Kel'danaths Notiz 04"] = {
196172,
},
["Kel'danaths Notiz 07"] = {
196173,
},
["Kel'danath Note 08"] = {
196174,
},
["Rüstpanzerung"] = {
196175,
},
["Wächter beschwören - Taldranis"] = {
196176,
},
["Beschwörung des Wächters aufrechterhalten - Taldranis"] = {
196177,
},
["Testing the Metal - Kill Credit"] = {
196182,
},
["Rüstpanzerungsschrapnell"] = {
196183,
},
["Kontrolle übernehmen"] = {
196184,
203269,
203438,
203442,
203459,
1220421,
1231305,
1232586,
},
["Kel'danath Note Cover Spell"] = {
196185,
},
["Blutige Krallen"] = {
196189,
239543,
239545,
},
["Sprung von der Brücke"] = {
196191,
},
["Vorgetäuschtes Verbannen"] = {
196192,
},
["Donnerndes Keuchen"] = {
196198,
},
["Prügelklauen"] = {
196201,
196203,
},
["Zerrüttung von Raum und Zeit"] = {
196204,
},
["Rat erneut beschwören"] = {
196205,
},
["Meister des Chaos"] = {
196211,
},
["Chaotische Instabilität"] = {
196217,
},
["Conversation: Rivermane Refugees 001"] = {
196219,
},
["Wogende Klinge"] = {
196220,
196221,
},
["Restflammen"] = {
196227,
411894,
411895,
411896,
},
["Beschwörungseffekt"] = {
196229,
199249,
238424,
},
["Seelenräuber"] = {
196234,
196236,
},
["Thron der Befehlsgewalt"] = {
196235,
196288,
196404,
},
["Verbesserte Heilung der Natur"] = {
196240,
392378,
},
["Conversation: Bloodtotem Civilians 001"] = {
196241,
},
["Verbesserte Läuterung"] = {
196248,
393024,
},
["Verbesserte Geistreinigung"] = {
196250,
383016,
},
["Herrin des Elends beschwören"] = {
196251,
202726,
},
["Grimmwache beschwören"] = {
196252,
202728,
},
["Seelenreinigung"] = {
196257,
},
["Feuer vom Himmel"] = {
196258,
},
["Doppelte Entgiftung"] = {
196260,
},
["Schnellentgiftung"] = {
196261,
},
["Unheilige Energie"] = {
196263,
},
["Send Event - Objective Complete"] = {
196264,
199498,
200135,
200263,
},
["G'Hanirs Wiedererkennung"] = {
196265,
196266,
},
["Apfelwurf"] = {
196267,
196268,
},
["Schattenhafte Inspiration"] = {
196269,
196606,
},
["Verbesserte Schreckenspirscher"] = {
196272,
196275,
},
["Hand der Verdammnis"] = {
196283,
},
["Mod Scale 85-100%"] = {
196285,
},
["Ungeschicktes Schlitzen"] = {
196289,
},
["Chaotisches Sturmgewitter"] = {
196290,
196292,
196293,
196294,
196295,
},
["Grollender Sturm"] = {
196296,
196298,
196299,
278719,
279513,
279515,
},
["Dämonenblitz"] = {
196300,
242955,
264178,
280127,
280381,
403090,
418539,
464915,
},
["Verschlinger des Lebens"] = {
196301,
215165,
},
["Ewiger Konflikt"] = {
196304,
196305,
},
["Mittleres Kegelsegment"] = {
196310,
},
["Entferntes mittleres Kegelsegment"] = {
196311,
},
["Entferntes Kegelsegment"] = {
196312,
},
["Aufschlitzende Krallen"] = {
196313,
203578,
},
["Sammler beschwören"] = {
196315,
196405,
},
["Feldfrüchte ernten"] = {
196317,
},
["Sturzschmettern"] = {
196319,
},
["Phönixflamme"] = {
196325,
},
["Wiedergeborener Phönix"] = {
196327,
205393,
205409,
215773,
215775,
328736,
453123,
1219304,
1219305,
},
["Azurwinddelikatesse"] = {
196328,
},
["Mörder beschwören"] = {
196329,
196407,
},
["Toten Basilisken des Mörders beschwören"] = {
196330,
},
["Besuch von Magni"] = {
196333,
},
["[PH] Mana Missile"] = {
196334,
196336,
},
["Brüllen des Drachen"] = {
196335,
},
["Kerzenkerl beschwören"] = {
196337,
},
["Gebräu des Meereswandelns"] = {
196338,
196344,
206905,
},
["Teleport verlassen"] = {
196340,
290763,
292712,
362201,
364414,
},
["Zanzils Umarmung"] = {
196342,
},
["Zanzils schmerzhafte Umarmung"] = {
196343,
},
["Schmerzhafter Sprung"] = {
196346,
196348,
196354,
197709,
198095,
198269,
203600,
},
["Zauberbinden"] = {
196347,
264390,
},
["Ein besonderer Besuch"] = {
196350,
},
["Besuch von Etrigg"] = {
196351,
},
["Vertraut auf das Licht"] = {
196355,
196356,
},
["Sprecht Eure Gebete"] = {
196358,
391186,
},
["[PH] Arcane Nova"] = {
196359,
},
["Läuternde Entgiftung"] = {
196365,
196369,
},
["Bergarbeiterkerl beschwören"] = {
196367,
},
["Artifact Shrine XP Boost"] = {
196374,
},
["Rasierter Steinbalgpelz"] = {
196375,
},
["Schmerzhafter Riss"] = {
196376,
},
["Gegerbtes Steinbalgleder"] = {
196379,
},
["Basiliskenschleppseil"] = {
196380,
},
["Arkaner Rückprall"] = {
196381,
211773,
},
["Steinbalglederfutter"] = {
196382,
},
["Steinbalgoberleder"] = {
196383,
},
["Steinbalgschuhschaft"] = {
196384,
},
["Steinbalglederstreifen"] = {
196385,
208615,
},
["Ping Player"] = {
196386,
196389,
220707,
234666,
235024,
235203,
235577,
244648,
317232,
},
["Rasierter Teufelsbalg"] = {
196387,
},
["Gegerbtes Teufelsleder"] = {
196388,
},
["Basiliskenstaub"] = {
196390,
},
["Mana überladen"] = {
196392,
296072,
296074,
296075,
299522,
299624,
299875,
299876,
},
["Teufelsledergurtstreifen"] = {
196395,
},
["Steinbalglederharnisch"] = {
196397,
196648,
208705,
},
["Weisheit der Wellen"] = {
196398,
196915,
},
["Calydus beschwören"] = {
196400,
196401,
215979,
},
["Steinscheibe"] = {
196402,
197483,
},
["Göttliches Wunder"] = {
196409,
226277,
},
["Ausrottung"] = {
196412,
196414,
224943,
244969,
246408,
249114,
269456,
269484,
329107,
1236150,
1238764,
1238765,
1238766,
1238773,
1238774,
1238775,
1245734,
1252455,
1281727,
},
["Licht im Dunkeln"] = {
196415,
471668,
},
["Sofortiger Gleichmut"] = {
196416,
},
["Aufspüren entfernen"] = {
196417,
},
["Andacht"] = {
196418,
219874,
},
["Fokussierung des Lichts"] = {
196419,
210979,
210980,
},
["Sonnenwanderung"] = {
196420,
},
["Ewige Aufopferung"] = {
196423,
},
["Die Schlacht um die Schneeblinde Hochebene"] = {
196424,
},
["Steinbalgschuhboden"] = {
196425,
},
["Candle Dude After Credit"] = {
196426,
},
["Robuste Steinbalgstiefel"] = {
196427,
},
["Grobe Kriegsbalgmaske"] = {
196428,
},
["Worte der Heilung"] = {
196430,
},
["Folianten entfernen"] = {
196431,
196433,
196435,
196436,
},
["Heilige Führung"] = {
196434,
},
["Wächter des Lichts"] = {
196437,
196463,
},
["Zorn der Flammen"] = {
196438,
409964,
},
["Steinbalgledersohle"] = {
196442,
},
["Muster: Haustierbett"] = {
196443,
},
["Muster: Haustierleine"] = {
196445,
},
["Die Messerfaust"] = {
196446,
},
["Dämonenfeuer kanalisieren"] = {
196447,
196448,
196449,
224322,
281362,
409889,
409890,
1217771,
1217786,
1217787,
},
["Helya"] = {
196450,
196522,
197022,
197067,
197088,
197710,
197717,
197734,
198180,
201126,
228546,
228772,
228778,
228847,
231269,
232229,
232230,
234204,
234205,
243200,
},
["Silbernes Knappenhorn"] = {
196454,
},
["Fire - Intro Boss"] = {
196455,
},
["Teufelsbalgarmschienen"] = {
196456,
},
["Teufelsledermanschette"] = {
196457,
},
["Eile des Windes"] = {
196458,
},
["Belagerungswurf"] = {
196459,
196465,
},
["Latente Macht"] = {
196461,
196541,
196573,
197284,
197285,
197286,
197287,
197288,
197289,
197290,
197291,
197292,
197293,
197294,
197295,
197296,
197297,
197298,
197299,
197300,
197301,
197302,
197303,
197304,
197305,
197306,
197307,
197308,
197309,
197310,
197311,
197312,
197313,
197314,
197315,
197316,
197317,
197318,
197319,
},
["Conversation: Torok Frag Taunt"] = {
196464,
},
["Conversation: Torok Kill Quest Taunt"] = {
196466,
},
["Steinbalgrosskopf"] = {
196467,
},
["Steinbalgcrinet"] = {
196468,
},
["Steinbalgschabracke"] = {
196469,
},
["Violettglasgefäß"] = {
196470,
},
["Inaktiver Leysteinglücksbringer"] = {
196471,
},
["Stillrebenphiole"] = {
196472,
},
["Vorkriegswandschmuck der Hochgeborenen"] = {
196473,
},
["Brieföffner eines Adligen"] = {
196474,
},
["Trommel des Aufbruchs"] = {
196475,
},
["Angelhaken aus Elchknochen"] = {
196476,
},
["Handgeschliffener Pyrostein"] = {
196477,
},
["Edelsteinschleifer der Drogbar"] = {
196478,
},
["Steinholzbogen"] = {
196479,
},
["Wichtelkelch"] = {
196480,
},
["Auf Haut geschriebene Chronik"] = {
196481,
},
["Deformierter Abyssal"] = {
196482,
},
["Kugel des inneren Chaos"] = {
196483,
},
["Hundebisshalsberge"] = {
196484,
},
["Lederverarbeitung erzwingen"] = {
196485,
},
["Geläuterte Erneuerung"] = {
196487,
196488,
},
["Geheiligte Gebete"] = {
196489,
196490,
},
["Blase der Sashj'tar"] = {
196491,
},
["Stärkung des Glaubens"] = {
196492,
196529,
196532,
210994,
},
["Channel Magic - Small Artifact XP"] = {
196493,
},
["Blase der Sashj'tar durchstechen"] = {
196494,
},
["Ruhelose Erde"] = {
196498,
366102,
366104,
366111,
366114,
366115,
395559,
395560,
395561,
395562,
395563,
395565,
},
["Channel Magic - Medium Artifact XP"] = {
196499,
},
["Channel Magic - Large Artifact XP"] = {
196500,
},
["Zwiesprache mit der Erde"] = {
196505,
},
["Spielercharakter zwingen, mit der Erde Zwiesprache zu halten"] = {
196507,
},
["Klauenzorn"] = {
196512,
213735,
213736,
268739,
268741,
268744,
283067,
283072,
456255,
467021,
},
["Magische Bindung"] = {
196515,
},
["Fire - Boss Defeated"] = {
196520,
},
["Sternenlichtfokus beschwören"] = {
196521,
},
["Demon Detainment: Quest Complete"] = {
196523,
},
["Sternenleuchtfeuer"] = {
196525,
196531,
196535,
196554,
196572,
},
["Starlight Focus Visual"] = {
196527,
},
["Falle der Wächterin"] = {
196533,
196544,
196579,
196580,
196584,
196585,
226093,
226098,
226099,
227215,
227216,
228624,
},
["Rettung der Gefallenen"] = {
196537,
196539,
196547,
196548,
196551,
},
["Ehrfurcht der Sargerai"] = {
196540,
},
["Fokussierter Glaube"] = {
196542,
},
["Chaosfeuersbrunst"] = {
196546,
219195,
387108,
},
["Verdorrende Verzehrung"] = {
196549,
215884,
},
["Versorgen..."] = {
196556,
},
["Tobende Erde beschwören"] = {
196557,
},
["Schnellheilung"] = {
196559,
},
["Wurmlaut"] = {
196560,
196564,
},
["Fire - Boss Fight"] = {
196561,
},
["Abyssal erscheint"] = {
196565,
196568,
},
["Fire - Boss Shout"] = {
196571,
},
["Muster: Steinbalgharnisch"] = {
196574,
},
["Besänftigender Strahl"] = {
196577,
},
["T'uures Segen"] = {
196578,
196644,
},
["Kristallines Auge von Undravius"] = {
196583,
},
["Dimensionsriss"] = {
196586,
214869,
364396,
387976,
1280868,
},
["Seelenbersten"] = {
196587,
239409,
257395,
270160,
270161,
307023,
},
["Summon Miniboss A"] = {
196588,
196619,
},
["Summon Miniboss B"] = {
196589,
196620,
},
["Summon Miniboss C"] = {
196590,
196646,
},
["Üppige Heilung"] = {
196596,
},
["Erneuerter Glaube"] = {
196601,
341997,
},
["Göttliches Geleit"] = {
196602,
},
["Machtrausch"] = {
196605,
216125,
},
["Monsun"] = {
196609,
196610,
196613,
196614,
196622,
196624,
196629,
196630,
196632,
196634,
196635,
},
["Erlöst vom Bösen"] = {
196611,
},
["Conversation: Kor'vas Quest Accept"] = {
196626,
},
["Adventuring Anxieties - Kill Credit"] = {
196628,
},
["Kel'danaths Notiz 06"] = {
196631,
},
["Kel'danaths Notiz 05"] = {
196636,
},
["Rammeeeeen!"] = {
196637,
196638,
},
["Schattenhafter Riss"] = {
196639,
219107,
394235,
440208,
},
["Beruhigte Erde beschwören"] = {
196640,
},
["Kampfwidder"] = {
196641,
},
["Kampfkodo"] = {
196642,
},
["Schmeeee-tteeeer"] = {
196647,
},
["Syzygie"] = {
196649,
196663,
},
["A New Direction: Choice - Kayn/Altruis"] = {
196650,
},
["Durchdringender Stich"] = {
196656,
226783,
},
["Frischer Wind: Kayn gewählt"] = {
196661,
},
["Frischer Wind: Altruis gewählt"] = {
196662,
},
["Magische Resonanz"] = {
196665,
},
["Frostresonanz"] = {
196666,
},
["Stoff des Universums"] = {
196667,
},
["Stuff of the Universe Trigger"] = {
196668,
},
["Rupfen"] = {
196672,
220599,
262751,
},
["Messerkrallen"] = {
196673,
196682,
256261,
},
["Ebenenwandler"] = {
196674,
196675,
},
["Kill Credit: Hunting Skill"] = {
196679,
196680,
212840,
},
["Geist von Eche'ro"] = {
196681,
},
["Ruf der Naaru"] = {
196684,
196685,
196687,
},
["Send Victory Ping"] = {
196689,
},
["Send Defeat Ping"] = {
196690,
},
["Level Up Eligible Shaman - Earth"] = {
196692,
},
["Psychische Stimme"] = {
196704,
},
["Göttliches Abbild"] = {
196705,
336400,
336401,
392988,
392990,
405216,
405963,
409387,
409395,
},
["Jenseits"] = {
196707,
},
["Aethas"] = {
196708,
},
["Herr der Flammen"] = {
196710,
215320,
224103,
224105,
226802,
226804,
},
["50 Punkte werfen"] = {
196712,
},
["50-Punkte-Fackel (Fangen)"] = {
196713,
},
["Fasshieb!"] = {
196720,
},
["Leichtbrauweise"] = {
196721,
325093,
},
["Seele des Mystikers opfern"] = {
196724,
},
["Speziallieferung"] = {
196730,
196732,
196733,
196734,
287049,
287054,
1217874,
},
["Sevis Leuchtflamme opfern"] = {
196731,
},
["Sevis opfert Euch"] = {
196735,
},
["Blackout-Combo"] = {
196736,
228563,
},
["Nehmerqualitäten"] = {
196737,
},
["Treffercombo"] = {
196740,
196741,
},
["Chiorbit"] = {
196743,
196744,
196745,
196746,
196747,
196748,
},
["Verärgerter Wichtel"] = {
196753,
},
["Den Luchs beschwören"] = {
196754,
},
["Himmelshorndrachen bauen"] = {
196757,
},
["Flugunfähiger Himmelshorndrachen"] = {
196759,
},
["Wichtelportal"] = {
196760,
},
["Kill Credit: Level Up Apprentice"] = {
196761,
},
["Innerer Fokus"] = {
196762,
196773,
390693,
},
["Portalaura des Wichtelgenerators"] = {
196763,
},
["Verärgerte Wichtel"] = {
196765,
},
["Beschwören: Brandolf"] = {
196766,
},
["Beschwörung aufrechterhalten: Brandolf"] = {
196767,
},
["Himmelshorndrachen aus Rocfedern"] = {
196768,
},
["Kristallwuchs"] = {
196776,
196783,
201165,
309442,
309456,
},
["Wichtelgenerator"] = {
196777,
},
["Geformter Adlerknochenring"] = {
196784,
},
["Blitzhände"] = {
196786,
220062,
},
["Netherverbindung"] = {
196789,
196804,
196805,
196806,
196824,
196835,
203583,
203584,
203585,
203586,
203587,
203588,
203589,
203590,
},
["Steinverschiebung"] = {
196791,
246935,
},
["Karpfen platzieren"] = {
196792,
},
["Teufelsblick"] = {
196796,
196797,
200594,
213198,
},
["Barrikade der Drogbar tragen"] = {
196803,
},
["Kracher der Mo'arg"] = {
196808,
},
["Lichteruption"] = {
196812,
220285,
235510,
235511,
235512,
235518,
235520,
452204,
452206,
464047,
1243852,
1246583,
1246729,
1282416,
},
["Gesegnetes Licht"] = {
196813,
},
["Barrikade der Drogbar errichten"] = {
196815,
},
["Beruhigendes Licht"] = {
196816,
236846,
},
["Carp Toy Water Validate"] = {
196820,
},
["Gefängnisse öffnen"] = {
196821,
196992,
196993,
197009,
197010,
},
["A Hunter at Heart: Conceal Trap"] = {
196823,
},
["Instabiles Fass"] = {
196827,
},
["Sled Vehicle Visual"] = {
196831,
},
["Barrel Vehicle Visual"] = {
196832,
},
["Seelenkammer"] = {
196833,
},
["Carp Toy Timeout Despawn"] = {
196837,
},
["Seelenkammer werfen"] = {
196841,
},
["Barrikade der Drogbar werfen"] = {
196842,
196843,
},
["Zerschmetterte Seele"] = {
196844,
196845,
218886,
321127,
1226493,
1296107,
},
["Majestät der Urhörner"] = {
196847,
},
["Treibendes Fass"] = {
196848,
},
["Aufgespießter Verdorrter"] = {
196849,
},
["Szene starten: Ysera beschwören"] = {
196850,
},
["Eisendraht"] = {
196861,
256148,
},
["Battle Bonds - Kill Credit"] = {
196863,
},
["Meister der Gifte"] = {
196864,
378436,
},
["Ping Oakin Ironbull"] = {
196865,
},
["Pilfered Provisions Start Credit"] = {
196872,
},
["Cosmetic - Druid Morph Impact (5x)"] = {
196873,
},
["Heilige Konzentration"] = {
196874,
221660,
221661,
},
["Conversation: Torok Stonedark Crystal Taunt"] = {
196878,
},
["Inständiges Gebet"] = {
196879,
},
["Schonungslos"] = {
196885,
198324,
198330,
228631,
228632,
228633,
},
["Schwade des Schreckenslords"] = {
196890,
196891,
196934,
},
["Unruhige See"] = {
196900,
},
["Dämonensteinaura"] = {
196904,
},
["Haierkennungsradius"] = {
196906,
},
["Schneefeder beschwören"] = {
196908,
219906,
224263,
},
["Hunter Artifacts - Dalaran Aura"] = {
196909,
},
["Schleicher erwecken"] = {
196910,
198832,
198837,
248312,
},
["Schattentechniken"] = {
196911,
196912,
426595,
},
["Genie und Wahnsinn"] = {
196920,
},
["Fanatischer Märtyrer"] = {
196923,
223316,
225833,
},
["Macht des Kreuzfahrers"] = {
196926,
},
["Enterkommando"] = {
196927,
209752,
209754,
},
["Seelensättigung"] = {
196930,
212746,
213003,
},
["Mit Haken und Ösen"] = {
196931,
},
["Voodoototem"] = {
196932,
196935,
268984,
268990,
269050,
297423,
},
["Sprengstoff"] = {
196933,
240444,
243110,
243175,
243180,
341671,
},
["Pistolenheld"] = {
196938,
},
["Finsteres Schicksal"] = {
196943,
327393,
327396,
327397,
},
["Herr der Schatten"] = {
196945,
},
["Schattenflucht"] = {
196948,
196949,
},
["Hai beschwören"] = {
196950,
278136,
},
["Khadgars Zauberstab"] = {
196952,
197024,
},
["Brennender Beschuss"] = {
196956,
196967,
},
["Schlag aus den Schatten"] = {
196958,
222775,
248139,
},
["Frost DK - Entrance"] = {
196966,
},
["[DNT] Feeding Time"] = {
196968,
},
["Suramar Intro - Preload Personal Phase"] = {
196972,
},
["Kleintierschuss"] = {
196974,
},
["Conversation - Disgraced Runecarver"] = {
196975,
},
["Meister der Schatten"] = {
196976,
196980,
252091,
},
["Arkaner Zauber"] = {
196978,
},
["Schattenwichtelerschaffung"] = {
196981,
},
["Kollisionsobjekt beschwören"] = {
196986,
339261,
366152,
367430,
1271468,
1312653,
1312874,
},
["Wilde Teufelsenergie"] = {
196987,
196988,
196989,
197184,
204762,
204763,
},
["Lebendiges Wasser"] = {
196994,
},
["Frosttodesritter - Thron 1"] = {
196999,
},
["Aalglatt"] = {
197000,
197003,
},
["Frost DK - Complete 1"] = {
197001,
197079,
},
["Weiter Schlitzer"] = {
197002,
208582,
334329,
334614,
334615,
334618,
},
["Grünschattige Aura"] = {
197005,
},
["In Balliste der Sashj'tar einsteigen"] = {
197006,
},
["Mörderische Absichten"] = {
197007,
207018,
252191,
252202,
381630,
},
["Feuert die Laser ab!"] = {
197008,
197043,
},
["Living Water Aura Visual and Area Trigger"] = {
197011,
},
["Blutsaugender Biss"] = {
197013,
256475,
262589,
265725,
265735,
314451,
361313,
},
["Shark Summon Aura"] = {
197015,
},
["Jeremy's Roots"] = {
197018,
},
["Kleiner Stinker"] = {
197019,
197028,
},
["Roboschreiten"] = {
197021,
},
["Immer einen Schritt voraus"] = {
197023,
},
["Schwaches Arkanecho"] = {
197027,
},
["Ping für Echo"] = {
197029,
197094,
197095,
},
["Bluttentakel"] = {
197035,
},
["Gefängnisobjekte aktivieren"] = {
197037,
},
["Wildnisexperte"] = {
197038,
},
["Im Blut baden"] = {
197039,
474001,
},
["Feuert die Laser ab"] = {
197041,
},
["Tor anstürmen"] = {
197048,
},
["Tyrosus verstecken"] = {
197057,
197058,
},
["Steinborke"] = {
197061,
},
["Frost DK - Complete 2"] = {
197063,
},
["Frosttodesritter - Abgeschlossen 3"] = {
197065,
},
["Kriegerheldenansturm"] = {
197066,
197508,
},
["Collecting Spirits Credit"] = {
197068,
},
["Inkubator zerstören"] = {
197069,
},
["Brockenbeschuss"] = {
197070,
197074,
197077,
},
["Echo entschlüsseln"] = {
197071,
},
["Regelmäßiger Schaden von 'Bluttentakel'"] = {
197072,
},
["Gespräch zum Start der Teilung"] = {
197075,
},
["Stohp"] = {
197087,
},
["Flimmerndes Arkanecho"] = {
197089,
},
["Pulsierendes Arkanecho"] = {
197090,
},
["Neurotoxin"] = {
197091,
206328,
273563,
280032,
},
["Blade Credit"] = {
197092,
},
["Restless Sea Victory Reward (Shrine 01)"] = {
197093,
},
["Flüstern der Toten"] = {
197096,
197097,
228417,
228570,
228587,
228589,
228591,
},
["Cosmetic - Magic Channel Omni (State)"] = {
197100,
},
["Verwandlung: Fisch"] = {
197105,
197106,
197109,
197110,
197113,
254177,
},
["Kampfschaden"] = {
197108,
286932,
},
["Durchstechendes Tentakel"] = {
197112,
197117,
197186,
197596,
197597,
},
["Tormented Earth Visual"] = {
197116,
},
["Mardumszenario starten"] = {
197118,
},
["General Trigger 10 to Hunter NPCs"] = {
197122,
},
["Verweilende Bosheit"] = {
197126,
},
["Heilig"] = {
197128,
199701,
222872,
223840,
226350,
226633,
},
["Messerwurf"] = {
197131,
440105,
440107,
448030,
},
["Messerwurf - Punkte +1"] = {
197132,
},
["Messerwurf - Punkte +5"] = {
197133,
},
["Unterstand"] = {
197134,
310841,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Natürliche Reflexe"] = {
197138,
},
["Fokus der Titanen"] = {
197139,
},
["Speiende Kobras"] = {
197140,
},
["Tektonisches Schmettern"] = {
197145,
275905,
275907,
1307110,
},
["Summon Tormentor 01 (Minion)"] = {
197146,
},
["Haupthandschlag"] = {
197148,
315414,
},
["General Trigger 20 to Hunter NPCs"] = {
197149,
},
["Spiegel erschaffen"] = {
197151,
225816,
},
["Summon Tormentor 02 (Minion)"] = {
197158,
},
["Summon Tormentor 03 (Boss)"] = {
197159,
},
["Mimirons Panzer"] = {
197160,
197161,
},
["Donnerkiefer"] = {
197162,
197163,
392395,
395303,
},
["Bebende Sande"] = {
197164,
197165,
213743,
213748,
},
["Wurmgalle"] = {
197168,
216082,
221368,
221372,
221376,
221378,
449765,
449767,
449769,
449770,
},
["Erde bändigen"] = {
197169,
197223,
},
["Send Disgraved Runecarver Event"] = {
197170,
},
["Before the Storm - Abandon"] = {
197174,
197175,
},
["Peiniger entlarven"] = {
197176,
},
["Kill Credit: \"A Way Back In\" Astoril Quest Gossip"] = {
197177,
},
["Vorteil des Jägers"] = {
197178,
211138,
},
["Teufelsbohrer"] = {
197185,
199105,
224081,
},
["Würmermahl"] = {
197196,
197212,
},
["Dakaar Shadow Visual"] = {
197200,
},
["Frostmourne Aura 2"] = {
197202,
},
["Zorn der Luft"] = {
197211,
400972,
},
["Zerschlagung"] = {
197214,
197619,
216170,
417447,
451385,
451386,
457531,
467283,
},
["Yseraportal"] = {
197216,
},
["Hilfe, ich falle!"] = {
197225,
},
["Play Scene: Monk - Order Pronouncement Speech"] = {
197229,
},
["Monk - Order Formation"] = {
197230,
},
["Die Lautlose Klinge"] = {
197231,
},
["Ertränkender Fluss"] = {
197232,
},
["Dämonenkuss"] = {
197233,
},
["Magenfetzer"] = {
197234,
222491,
257790,
266937,
269031,
270668,
},
["Energisches Stechen"] = {
197237,
197239,
},
["Übler Atem"] = {
197240,
197247,
197360,
219254,
219255,
1246182,
1246185,
1246190,
},
["Katzenhafte Reflexe"] = {
197241,
202624,
202627,
210144,
210145,
210146,
210147,
210148,
239290,
239291,
263892,
1258404,
},
["Geisterrüstung"] = {
197244,
274969,
},
["Meister der Wildtiere"] = {
197248,
},
["Hati HP Tracker"] = {
197249,
},
["Hakenbesetzte Zunge"] = {
197252,
197253,
},
["The Frozen Flame - Abandon"] = {
197254,
197255,
},
["Flackernde Schatten"] = {
197256,
220136,
},
["Brecheisen"] = {
197257,
},
["Teufelsgleve"] = {
197258,
197263,
197327,
197328,
197333,
197334,
},
["Hoffnungsstrahl"] = {
197268,
197336,
197341,
232707,
232708,
},
["Malfurionstrahl"] = {
197269,
},
["Faster Than Light Trigger"] = {
197270,
},
["Geistraubende Nebel"] = {
197273,
},
["Sturmschuss"] = {
197278,
197370,
197371,
},
["Test - Tic Tac Toe interact"] = {
197280,
},
["CSA Test Spell"] = {
197320,
},
["Blitzschlagarena"] = {
197325,
},
["Cancel Client-Side Scene: Pre-Huln Flashback"] = {
197331,
},
["Wanderndes Fass"] = {
197332,
197362,
212045,
212046,
212083,
},
["Eche'ros Segen"] = {
197342,
},
["Pfadfinder"] = {
197343,
228350,
},
["Hatis Bande"] = {
197344,
197401,
282143,
},
["Skalierung nach Gegenstandsstufe"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["Chen hält das Fass und den Stab"] = {
197347,
},
["Grausame Falle"] = {
197348,
197349,
197379,
197757,
204348,
204384,
204435,
204436,
204440,
395834,
395835,
395836,
395837,
},
["Zange"] = {
197350,
},
["Wolkenschlange beschwören"] = {
197353,
211870,
},
["Donnerblitz des Sturmgottes"] = {
197354,
197465,
197466,
},
["Cat Boss Reveal Scene"] = {
197355,
},
["Cancel/Complete Scene - Hunter Boss"] = {
197356,
},
["AoE Dummy"] = {
197357,
},
["An Sturmwind binden"] = {
197364,
},
["Erdrückende Tiefen"] = {
197365,
292227,
303825,
303828,
428542,
1280155,
1280858,
1280860,
1280861,
1280863,
},
["An Orgrimmar binden"] = {
197366,
},
["Überschreibung der Zornesmacht"] = {
197367,
},
["Biss des Schicksals"] = {
197369,
},
["Donner Spezial"] = {
197373,
},
["Bug Sprayer Cosmetic"] = {
197377,
},
["Geschärfte Bewaffnung"] = {
197382,
},
["Alptraumschrei"] = {
197384,
},
["Beuteldetails"] = {
197387,
},
["Sturmgebunden"] = {
197388,
211145,
211146,
211147,
211148,
215771,
255028,
255127,
258300,
},
["Abschluss: Ausweiden"] = {
197393,
197496,
340600,
385949,
},
["Energie gewinnen"] = {
197394,
},
["Abschluss: Nachtklinge"] = {
197395,
197498,
},
["Schattenfessel"] = {
197396,
197400,
243395,
243396,
269935,
273432,
},
["Manablitz"] = {
197397,
211169,
389583,
},
["Heilendes Gebräu"] = {
197403,
198339,
202519,
204341,
305959,
},
["Endgültigkeit"] = {
197406,
340089,
382525,
395717,
395718,
395721,
395722,
},
["Shadow Cosmetic"] = {
197407,
},
["Bestattungsvideosequenz"] = {
197410,
},
["Skalare Sicht"] = {
197412,
},
["Leykondensator"] = {
197413,
197417,
},
["Riverbend Phase Nixxer"] = {
197416,
},
["Rachsüchtiges Scheren"] = {
197418,
197429,
},
["Stürmisches Wetter"] = {
197420,
200699,
398498,
398512,
398515,
398520,
398521,
398522,
398589,
398590,
404503,
404506,
404566,
404568,
404570,
404572,
404581,
404582,
},
["Riverbend Approach - Clean-Up"] = {
197424,
},
["Tödlicher Sprung"] = {
197425,
197426,
},
["Teufelsschlitzen"] = {
197427,
203637,
203641,
205046,
217939,
219047,
226730,
240202,
241212,
248509,
1293415,
1293418,
1294763,
},
["Mesa Approach - Clean-Up"] = {
197435,
},
["Avatar der Rache"] = {
197438,
197796,
197802,
204984,
},
["Notfallaktivierung"] = {
197440,
197441,
},
["Schwerelosigkeit"] = {
197443,
1263410,
},
["Rachsucht"] = {
197444,
197454,
201094,
205004,
226415,
1224551,
1235620,
},
["Kodastrahl"] = {
197445,
},
["Flamme des Lichtbringers"] = {
197446,
},
["Dämonisches Schlitzen"] = {
197450,
232212,
},
["Elothirstrahl"] = {
197452,
},
["Blendender Wind"] = {
197455,
305046,
},
["Wächterschild"] = {
197456,
},
["An die Front"] = {
197457,
},
["Kill Credit: Understone Breacher"] = {
197458,
},
["Flug zu den Sylvanfällen"] = {
197460,
},
["Mesa Approach - Teleport 05"] = {
197461,
},
["Unterirdischer Fluss"] = {
197462,
},
["Endlose Tiefe"] = {
197467,
},
["Erneuerte Hoffnung"] = {
197469,
},
["Kraftvolle Seele"] = {
197470,
197535,
197548,
309525,
},
["Ael'yith - Intro"] = {
197472,
197522,
},
["Nebelgespinst beschwören"] = {
197473,
},
["Ael'yith - Tyndrissen"] = {
197474,
},
["Ael'yith - Ishkaneth"] = {
197475,
},
["Ael'yith - Es wird verrückter"] = {
197476,
},
["Ael'Yith - Kondensator vernichtet"] = {
197477,
},
["Dunkler Ansturm"] = {
197478,
197484,
212740,
212741,
212742,
},
["Object Placement Visual"] = {
197485,
},
["Biss der Königin"] = {
197486,
197493,
},
["Kill Credit/Teleport - Summon Ysera Scene"] = {
197487,
},
["Gleichgewichtsaffinität"] = {
197488,
197632,
},
["Wildheitsaffinität"] = {
197490,
202155,
202157,
},
["Wächteraffinität"] = {
197491,
217615,
},
["Wiederherstellungsaffinität"] = {
197492,
},
["Zürnendes Blut"] = {
197500,
1331260,
},
["Ashran - aktives Freischalten von Flugreittieren"] = {
197510,
},
["Detonierende Mondgleve"] = {
197513,
},
["Credit - Revil Convinced"] = {
197516,
},
["Astraler Einfluss"] = {
197524,
},
["Entkräftender Biss"] = {
197525,
197534,
},
["General Trigger 40 to Hunter NPCs"] = {
197533,
},
["General Trigger 30 to Hunter NPCs"] = {
197536,
},
["Kondensator vernichtet"] = {
197544,
},
["Brutale Gleve"] = {
197546,
},
["General Trigger 45 to Hunter NPCs"] = {
197553,
},
["General Trigger 99 to Hunter NPCs"] = {
197555,
},
["Dämonentöten 500"] = {
197557,
},
["Oro's Overlook: Event Start"] = {
197559,
},
["Heldenmut des Rächers"] = {
197561,
290495,
},
["Dunkler Strom"] = {
197562,
197564,
197565,
250318,
250319,
250324,
254046,
254047,
254049,
260216,
1289595,
1289597,
1289598,
1289600,
},
["Teleport zu den Jagdgründen"] = {
197575,
},
["Teleport zur Methalle"] = {
197577,
},
["Teufelseruption"] = {
197579,
211881,
218621,
223800,
223801,
225084,
225238,
225256,
225258,
225266,
225267,
228896,
228903,
228904,
228905,
230120,
230123,
234346,
238492,
240361,
240494,
241555,
250903,
250906,
251748,
251749,
251750,
1218093,
1294766,
},
["Gallschuss"] = {
197582,
197594,
},
["Hess 3 Tribes Complete"] = {
197585,
197588,
},
["Wurm markiert"] = {
197591,
},
["Malgalor trifft ein"] = {
197593,
197685,
},
["Kill Credit: \"Quality of Life\" Iadreth Found"] = {
197600,
},
["Umarmung der Finsternis"] = {
197603,
197604,
233263,
233264,
},
["Menge"] = {
197607,
225288,
},
["Dämonenblut"] = {
197608,
197609,
},
["Zweiter Shuriken"] = {
197610,
197611,
},
["General Trigger 50 to Hunter NPCs"] = {
197612,
},
["Cat Boss Runs To Cave Scene"] = {
197615,
},
["Cancel/Complete Scene - Boss To Cave"] = {
197616,
},
["Schwarmbrut"] = {
197627,
},
["Flugpunkte lehren"] = {
197631,
197633,
197634,
244467,
244468,
244469,
244470,
387233,
},
["Corrupted Wounds - AI Cast"] = {
197635,
},
["The Dawning Light - Abandon"] = {
197636,
},
["Strahl der Bewahrung"] = {
197642,
},
["Einmannarmee"] = {
197643,
333672,
},
["Explosive Schatten"] = {
197645,
201025,
201028,
229160,
229161,
},
["Den Speer nehmen"] = {
197649,
197650,
197651,
},
["Amateur Hunter Conversation"] = {
197652,
},
["Val'sharah Playtest"] = {
197654,
},
["Conversation: Amateur Hunters"] = {
197655,
},
["Force Reaction 1 = Enemy"] = {
197656,
},
["Ebonhorn Air Event"] = {
197657,
},
["Koda Green Shout FX"] = {
197665,
},
["Kodaportaleinschlag"] = {
197667,
},
["Portal Precast Visual"] = {
197669,
},
["Verdammnisklinge"] = {
197670,
340082,
381673,
},
["Elothirs Naturhände"] = {
197671,
},
["I will"] = {
197672,
},
["Augenstrahlen"] = {
197674,
197687,
197696,
197703,
},
["Juwelierskunst erzwingen"] = {
197676,
},
["Genn Greymane Follow-Up Conversation"] = {
197678,
},
["'Verderbte Wunden' entfernen"] = {
197679,
},
["Play Summon Ysera Scene REVISED"] = {
197680,
},
["Unerschütterlicher Schrecken"] = {
197681,
347286,
},
["Scenario - Advance Step Dummy Spell"] = {
197682,
},
["Phase"] = {
197683,
277711,
279699,
279700,
280644,
285821,
327483,
330724,
331910,
1230315,
1230941,
1231865,
1285715,
1290577,
1292887,
1293658,
},
["Reactivate Ward Credit"] = {
197684,
},
["Dunkelsplitterkristall beschwören"] = {
197686,
},
["Wildheit überschreibt Passiv"] = {
197692,
},
["Conversation: Kindle Spawns"] = {
197693,
},
["Candle of Command: Complete"] = {
197698,
},
["Teufelsvergiftet"] = {
197702,
237887,
},
["Jareds Test"] = {
197705,
},
["Gewänder der Disziplin"] = {
197711,
216135,
},
["Schmerz ist nur im Kopf"] = {
197713,
},
["Ältestenansturm"] = {
197714,
197718,
197719,
197720,
},
["Die Schwelle von Finsternis und Licht"] = {
197715,
},
["Generic - Small Camera Shake on Impact (Players only - 150 yard radius)"] = {
197722,
},
["Verhinderungsaura"] = {
197723,
197725,
214658,
227084,
231603,
236783,
246117,
258370,
258732,
258733,
258734,
305265,
},
["Force EyeBeam"] = {
197726,
197732,
},
["Weltuntergangsverkünder"] = {
197727,
205755,
},
["Anduin Intro Conversation"] = {
197728,
197865,
},
["Schild des Glaubens"] = {
197729,
368424,
368861,
},
["Ping Anduin for Reaction on Enter"] = {
197730,
},
["Brutaler Aufwärtshaken"] = {
197733,
},
["Blick des Raubtiers"] = {
197736,
197737,
197738,
289418,
298073,
298075,
},
["Kristall auflösen"] = {
197741,
},
["Teufelsbrennen"] = {
197747,
216829,
},
["Aufgewühltes Wasser"] = {
197752,
197753,
197858,
293656,
358298,
394493,
394495,
394497,
394507,
1245323,
1245328,
1245333,
1245382,
},
["Summon Taxi to Val'sharah"] = {
197754,
},
["Conversation - Player Intro"] = {
197755,
},
["Kill Credit: Portal to Val'sharah"] = {
197756,
},
["Fire - Boss Talk"] = {
197760,
},
["Template Spell"] = {
197761,
},
["Zeit schinden"] = {
197762,
197763,
221723,
390691,
390692,
392663,
},
["Geschwindigkeit des Frommen"] = {
197766,
197767,
},
["Kristallfalle"] = {
197769,
197771,
197773,
},
["Auserwählter des Lichts"] = {
197772,
197775,
},
["Test Client Scene"] = {
197777,
},
["Zähmung der Schatten"] = {
197779,
},
["Verbreitung des Lichts"] = {
197781,
210027,
},
["Nachthaut"] = {
197782,
},
["Die eigene Rettung: Hineinteleportieren, Zwischenposition"] = {
197790,
},
["Die eigene Rettung: Farondis' Fahrzeug beschwören, Zwischenposition"] = {
197791,
},
["Leaders Conversation + Kill Credit"] = {
197794,
},
["Vorzauber für 'Malfurions Naturhände'"] = {
197808,
},
["Malfurions Naturhände"] = {
197809,
},
["Tückisches Zerschmettern"] = {
197810,
},
["Barriere der Hingebungsvollen"] = {
197815,
},
["Flamme löschen"] = {
197819,
},
["Enveloping Darkness: Periodic Aura"] = {
197820,
},
["Enveloping Darkness: Periodic Trigger"] = {
197822,
},
["Give Varian's Letter to Player"] = {
197826,
},
["Sigurd Kill Credit"] = {
197830,
},
["Entstellter Glaube"] = {
197831,
197832,
},
["The Fel Hammer Beam Event: Fel Beam from Top to Bottom Bunny"] = {
197833,
},
["Shurikensturm"] = {
197835,
203869,
212743,
224990,
235847,
1269340,
1269678,
1279401,
},
["The Fel Hammer Beam Event: Bottom Bunny Fel Orb & Grow Aura"] = {
197836,
},
["The Fel Hammer Beam Event: Shrink Aura"] = {
197843,
},
["The Fel Hammer Beam Event: Top Bunny Grow Aura"] = {
197844,
},
["The Fel Hammer Beam Event: Top Bunny Orb Aura"] = {
197845,
},
["Hellste Lichter, dunkelste Schatten"] = {
197846,
},
["The Fel Hammer Beam Event: Lady-in-Waiting Beam"] = {
197847,
},
["Machterfülltes ertränkendes Schmettern"] = {
197854,
},
["Helhauen"] = {
197856,
197857,
},
["Nach Pandaria reisen"] = {
197869,
201202,
206575,
220623,
220907,
},
["Eiternder Schlamm"] = {
197870,
200422,
},
["Genn Outdoor Approach Conversation"] = {
197872,
197876,
},
["Runengeätzte Axt"] = {
197880,
197882,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Schleimgrasexplosion"] = {
197887,
},
["Send General Trigger 89"] = {
197888,
197893,
},
["Fokussierter Donner"] = {
197895,
},
["Set Self to Clawdayshus Phase"] = {
197898,
},
["Silhouette"] = {
197899,
},
["Nebelhülle"] = {
197900,
},
["Warrior Order Formation - Dalaran Aura"] = {
197902,
},
["Seelenfrieden"] = {
197903,
},
["Staubiger Stiefel"] = {
197906,
},
["Kobold Quests: Leave Throne"] = {
197907,
},
["Astrale Macht"] = {
197911,
},
["Fokussierter Gegenzauber"] = {
197913,
},
["Dunkelste Schatten"] = {
197914,
197917,
216212,
},
["Lebenszyklus"] = {
197915,
197916,
197919,
},
["Hellste Lichter"] = {
197918,
},
["Meet with Saurfang Credit"] = {
197921,
},
["Schneiden"] = {
197924,
231006,
270544,
282784,
285681,
327194,
1231428,
1259446,
1266789,
},
["Verfluchter Schädel"] = {
197926,
201841,
201861,
1299730,
1299732,
1299733,
1299736,
1303876,
1303886,
1305344,
1305352,
1305353,
},
["\"Meet with Vol'jin\" Credit"] = {
197927,
},
["Wut des Sturms"] = {
197929,
197930,
214713,
217365,
},
["Vorlage: Vielseitiger Himmelsstein"] = {
197931,
},
["Cosmetic - Healing Wave"] = {
197935,
},
["Vrykulkönige herausfordern"] = {
197940,
},
["Conversation - Horde Leaders"] = {
197944,
},
["Willensentzug"] = {
197950,
},
["Mitgefühl"] = {
197951,
336674,
363566,
},
["Interact: Fjolrik Firm"] = {
197955,
},
["Vorsichtig"] = {
197957,
},
["Interact: Fjolrik Poke"] = {
197958,
},
["Alptraumabbild"] = {
197960,
204969,
204971,
207637,
209647,
},
["Runenbrandmal"] = {
197961,
197963,
197964,
197965,
197966,
197967,
197968,
197971,
197972,
197975,
197977,
198381,
227483,
227484,
227485,
227487,
227488,
227602,
227610,
229197,
229198,
229199,
229200,
229201,
229601,
229602,
229603,
229604,
229605,
229612,
229613,
229614,
229615,
229616,
231297,
231311,
231342,
231344,
231345,
231346,
231384,
},
["Unerträgliches Gebrüll"] = {
197969,
197982,
197984,
197986,
197988,
197989,
208642,
},
["Szene blockieren"] = {
197970,
},
["Rosalyn Speaks: Bridge"] = {
197973,
},
["Knochenzerschmetternder Schlag"] = {
197974,
395810,
395811,
},
["Eskorte starten"] = {
197978,
205692,
235171,
285370,
},
["Revil beschwören"] = {
197979,
197981,
198266,
198267,
198481,
198482,
199625,
199626,
199657,
},
["Kakofonischer Alptraum"] = {
197980,
},
["Außer Reichweite"] = {
197983,
205697,
212822,
235173,
243749,
1290061,
},
["Tornado befehligen"] = {
197987,
},
["Range Check Trigger"] = {
197990,
205693,
235175,
},
["Jackies Hut"] = {
197993,
},
["Accept Saurfang's Offer Credit"] = {
197994,
},
["Lebensquell"] = {
197995,
197997,
198117,
},
["Titanenhüter beschwören"] = {
197998,
},
["Eskorte fortsetzen"] = {
198001,
205700,
235176,
292203,
},
["Unkontrollierte Wucht"] = {
198002,
198003,
198004,
198007,
198009,
198093,
198102,
204881,
},
["Friends For Life (Okay, Neutrals)"] = {
198005,
},
["Waffen"] = {
198008,
223045,
223048,
223049,
226692,
226693,
247917,
247922,
247928,
},
["Eskorte fortsetzen, tief"] = {
198012,
205699,
},
["Das Blatt wenden"] = {
198020,
198023,
198027,
383444,
383448,
},
["Kristalliner Boden"] = {
198024,
198028,
215898,
216470,
216488,
470381,
},
["Göttlicher Hammer"] = {
198034,
198137,
282074,
282077,
287439,
432929,
1236942,
1249047,
},
["Templerstoß"] = {
198036,
407480,
444722,
1260091,
},
["Stage 1 RP"] = {
198043,
},
["Stage 2 RP"] = {
198044,
},
["Stage 3 RP"] = {
198045,
},
["Stage 4 RP"] = {
198046,
},
["Stage 5 RP"] = {
198047,
},
["Stage 6 RP"] = {
198048,
},
["Aura of Haste <NYI>"] = {
198055,
},
["Aura of Mastery <NYI>"] = {
198056,
},
["Aura of Vengeance <NYI>"] = {
198057,
},
["Cue Mylra Spawn Actions"] = {
198061,
},
["Netherwindrüstung"] = {
198062,
},
["Brennende Entschlossenheit"] = {
198063,
221404,
233973,
},
["Prismatischer Mantel"] = {
198064,
198065,
},
["Aura - Mylra has Fallen"] = {
198066,
},
["Die Macht der dunklen Seite"] = {
198068,
198069,
225795,
277905,
},
["Sünden der Vielen"] = {
198074,
198076,
280391,
280398,
},
["Speere zertrümmern"] = {
198077,
231013,
231019,
},
["Leuchtendes Fragment"] = {
198078,
198088,
205807,
227781,
227782,
315671,
315674,
315685,
315690,
315691,
315848,
315894,
},
["Hasserfüllter Blick"] = {
198079,
331209,
339057,
},
["Hasserfüllter Ansturm"] = {
198080,
198250,
224188,
},
["7.0 Jewelcrafting - Startquest Choice 1"] = {
198082,
198218,
199429,
},
["7.0 Jewelcrafting - Startquest Choice 2"] = {
198083,
198219,
199430,
},
["7.0 Jewelcrafting - Startquest Choice 3"] = {
198084,
198220,
199431,
},
["Vorlage: Tödlicher Tiefenbernstein"] = {
198085,
},
["1st Ambush Ping"] = {
198087,
},
["Dunklen Reiter beschwören"] = {
198089,
198090,
198091,
198191,
198192,
198193,
198195,
198205,
198206,
198210,
},
["Verdichtetes Eis"] = {
198096,
},
["Anhänger zurückrufen"] = {
198098,
},
["Kriegsgleve erbeuten"] = {
198101,
},
["Unkontrollierter Aufprall"] = {
198109,
},
["Temporaler Schild"] = {
198111,
401280,
1244673,
},
["Leyfall: Gesehene Szene - Drache hebt großen Kristall"] = {
198113,
},
["Temporale Wellen"] = {
198116,
},
["Rokmora Ability Callout 01"] = {
198122,
},
["Tiefe Zertrümmerung"] = {
198123,
198124,
1247025,
},
["Rokmora Ability Callout 02"] = {
198125,
},
["Fliegende Dolche"] = {
198128,
381631,
},
["Vorlage: Spiegelnder Azsunit"] = {
198129,
},
["Vorlage: Meisterlicher Königinnenopal"] = {
198130,
},
["Tobende Winde"] = {
198133,
384637,
386849,
401178,
401217,
401227,
},
["Rokmora Callout 01"] = {
198135,
},
["Rokmora Callout 02"] = {
198136,
},
["Eisform"] = {
198144,
},
["Zermalmender Wasserstrahl"] = {
198146,
},
["PvP Stats - Set Stats - Script Effect"] = {
198147,
},
["Konzentrierte Kälte"] = {
198148,
441396,
441400,
441402,
},
["Peinigt die Schwachen"] = {
198151,
252906,
252907,
},
["Konzentrierte Macht"] = {
198155,
228790,
414379,
1261448,
},
["Massenunsichtbarkeit"] = {
198158,
327659,
327872,
327876,
328503,
333103,
414664,
},
["Rückkehr zum Schwarzen Tempel: Strahl des aktivierten Schlüsselsteins"] = {
198159,
},
["Flugroute: Donnertotem"] = {
198160,
},
["Zehrende Spinnen beschwören"] = {
198164,
},
["Feld schließen"] = {
198165,
},
["Feld öffnen"] = {
198167,
},
["Der Veteran"] = {
198173,
},
["Zur Feste Grommash teleportieren"] = {
198174,
198175,
},
["Windläuferteleport"] = {
198176,
},
["Eskorte verzögern"] = {
198181,
205701,
235170,
},
["Anhänger: Etrigg"] = {
198182,
},
["Flug zum Himmelswall"] = {
198183,
199305,
199309,
199310,
199506,
},
["2nd Ambush Trigger"] = {
198184,
},
["Blitzrufer"] = {
198186,
},
["Ehrengebunden"] = {
198187,
198188,
468809,
},
["Unwürdig"] = {
198189,
198190,
231755,
334016,
355951,
414022,
1312424,
},
["2nd Ambush Ping"] = {
198196,
},
["Genn Greymane Main Conversation"] = {
198197,
},
["Würdigkeit wiederherstellen"] = {
198198,
},
["Ping Outdoor Genn and Retinue for Departure"] = {
198199,
},
["Escort Flavor Trigger"] = {
198200,
},
["3rd Ambush Trigger"] = {
198203,
},
["Zehrende Spinne"] = {
198204,
},
["Conversation - Alfhild Saves Player"] = {
198208,
},
["Auf gilnearischen Greifen aufsitzen"] = {
198209,
},
["Area Trigger 3"] = {
198212,
},
["Revil freigeben"] = {
198215,
198268,
199627,
},
["Hat vor Kurzem gesprochen"] = {
198223,
366817,
},
["Teamkampf beginnen"] = {
198224,
},
["Kürzliche Ohnmacht"] = {
198225,
},
["Intro Conversation"] = {
198226,
198227,
204004,
204161,
204168,
204173,
204177,
204670,
204673,
204675,
204997,
205010,
205529,
205859,
206322,
206324,
206325,
206437,
206501,
206511,
206518,
206521,
206522,
206582,
206691,
206692,
206693,
206703,
206736,
207015,
207019,
207021,
207024,
207026,
207031,
207211,
207482,
208251,
208254,
208259,
208261,
208263,
208265,
208267,
208303,
208305,
208310,
208441,
208449,
208457,
208484,
208502,
208603,
208632,
208711,
208745,
208750,
208754,
208787,
208810,
208933,
208976,
209051,
209053,
209074,
209077,
209143,
209265,
209305,
209327,
209361,
209397,
209550,
209588,
209710,
209736,
209750,
209759,
209761,
209763,
209770,
209772,
209774,
209776,
209899,
209922,
209995,
210192,
210407,
210440,
210561,
210627,
210709,
210869,
211323,
211351,
211355,
211358,
211360,
211363,
211373,
211518,
211595,
211604,
211608,
211620,
211651,
211889,
212249,
212344,
212345,
212346,
212347,
212417,
212446,
213067,
213069,
213071,
213073,
213346,
213926,
213928,
214387,
214981,
214983,
215340,
215360,
215371,
215473,
215610,
215612,
215614,
215616,
215676,
215823,
215894,
215958,
215989,
216049,
216052,
216061,
216081,
216083,
216102,
216148,
216737,
217405,
217406,
217407,
217408,
217409,
217775,
217797,
218030,
218031,
218032,
218033,
218034,
218037,
218044,
218045,
218046,
218047,
218048,
218049,
218050,
218066,
218067,
218068,
218069,
218070,
218071,
218074,
218364,
218978,
218980,
218981,
218982,
218984,
218985,
219850,
220798,
220800,
220804,
220806,
220809,
220811,
220813,
220818,
220820,
220822,
220824,
220826,
220828,
220830,
220833,
220837,
220858,
220863,
220866,
221066,
221072,
221073,
221074,
221077,
221125,
221644,
221712,
221716,
221717,
221850,
221852,
221854,
221870,
221879,
221888,
221892,
221894,
222107,
222263,
222496,
222698,
222700,
222708,
222718,
222721,
222723,
222729,
222732,
222736,
222739,
222742,
222745,
222750,
222753,
222757,
222765,
222817,
222940,
223072,
223073,
223139,
223293,
223319,
223349,
223367,
223680,
223859,
223877,
223879,
223881,
223883,
223888,
223890,
223906,
223909,
224493,
224644,
224645,
226485,
226488,
226490,
226981,
226985,
226986,
227831,
227835,
227863,
228892,
229047,
229068,
229078,
229364,
229446,
229472,
229482,
229552,
229668,
229672,
229801,
229814,
229891,
229896,
229901,
230019,
230127,
230128,
230129,
230130,
230131,
230151,
230278,
230279,
230393,
230402,
230426,
230427,
230485,
230494,
230856,
230876,
230895,
230938,
231011,
231128,
231274,
231365,
231366,
231471,
231472,
231473,
231474,
231475,
231476,
231477,
231478,
231703,
231712,
231883,
232064,
232288,
232333,
232410,
232420,
232614,
232625,
232970,
233042,
233825,
233889,
234116,
234118,
234465,
234467,
234470,
234471,
234484,
234486,
234601,
234695,
234708,
234961,
234963,
234981,
234982,
234988,
235000,
235066,
235093,
235145,
235147,
235149,
235233,
235244,
235290,
235428,
235481,
235546,
235548,
235549,
235593,
235632,
235634,
235636,
235643,
235668,
235671,
235717,
235771,
235865,
236080,
236083,
236084,
236085,
236090,
236091,
236092,
236096,
236097,
236098,
236099,
236100,
236250,
236266,
236270,
236331,
236342,
236533,
236580,
236759,
237224,
237334,
237556,
237694,
237717,
237877,
238248,
239025,
239028,
239030,
239032,
239034,
239036,
239062,
239332,
239347,
239801,
239839,
239841,
239844,
239848,
239850,
239853,
239857,
239861,
239864,
239866,
239868,
239869,
239872,
239889,
239894,
240282,
240320,
240407,
240489,
240587,
240597,
240615,
240617,
240619,
240714,
240722,
240756,
241029,
241037,
241051,
241054,
241073,
241075,
241080,
241086,
241126,
242095,
245641,
245896,
247657,
247658,
247659,
247662,
247664,
247665,
248569,
251424,
251426,
251428,
251430,
251432,
251434,
251436,
251438,
251440,
253017,
254319,
257080,
257082,
257083,
258268,
258894,
258934,
259118,
262386,
262565,
263000,
263491,
263530,
263804,
263879,
263888,
264043,
264182,
264842,
266302,
267130,
267284,
267392,
267438,
267505,
268289,
269190,
269209,
269211,
270245,
270253,
270255,
270937,
270940,
270943,
270944,
270947,
270948,
271060,
271065,
271067,
271118,
271119,
271122,
271123,
271124,
271125,
271126,
271127,
271128,
271129,
271130,
271131,
271150,
271151,
271153,
271155,
271159,
271161,
272158,
272159,
272160,
272963,
272964,
272965,
272966,
272967,
273158,
273163,
273187,
273205,
273207,
273210,
273212,
273399,
273407,
273425,
273575,
273579,
273638,
273789,
273801,
273877,
273883,
273965,
274028,
274035,
274422,
274950,
274966,
275048,
275114,
275285,
275289,
275501,
275503,
275505,
275519,
275520,
275521,
275533,
275534,
275536,
275626,
275643,
276043,
276044,
276052,
276062,
276063,
276064,
276073,
276075,
276077,
276269,
276271,
276284,
276288,
276843,
276875,
276877,
277368,
277370,
277640,
281337,
281339,
281856,
281857,
305610,
305614,
306966,
306993,
306997,
318284,
324674,
324675,
324711,
324799,
326850,
327537,
327969,
327971,
328810,
329055,
329179,
329356,
329897,
330949,
331358,
331373,
331466,
331625,
332138,
332219,
332348,
332587,
333324,
333822,
335666,
336018,
},
["Hammer der Stürme"] = {
198228,
},
["Schatz ansehen"] = {
198230,
},
["Ei einspinnen"] = {
198231,
},
["Dämonenfallensteller beschwören"] = {
198232,
},
["Spinneneier"] = {
198235,
198237,
214799,
},
["In Lava geschmiedet"] = {
198236,
},
["Geist des Mahlstroms"] = {
198238,
198240,
204880,
},
["Ausschlüpfen"] = {
198239,
219533,
237751,
240319,
241560,
241561,
246850,
254135,
256610,
258735,
260901,
295575,
299400,
311252,
318351,
328067,
435006,
1257110,
1298363,
1298585,
1298586,
},
["Brutaler Schwinger"] = {
198245,
214168,
214169,
228780,
228784,
1257723,
},
["Windwalker - Intro"] = {
198246,
},
["Windwoge"] = {
198247,
},
["Elementarheilung"] = {
198248,
198249,
},
["Strahlender Orkan"] = {
198263,
201006,
201008,
},
["Stück vom Kuchen"] = {
198265,
198368,
},
["Piratenansturm"] = {
198270,
198272,
198336,
228638,
},
["Follow Messenger Grozrug Credit"] = {
198274,
},
["Vorlage: Himmelssteinring"] = {
198280,
},
["Vorlage: Tiefenbernsteinring"] = {
198281,
},
["Vorlage: Azsunitring"] = {
198282,
},
["Credit - Camp Investigated"] = {
198287,
},
["Intro-Erzähler"] = {
198289,
},
["Li Lis juwelenbesetzter Skarabäus"] = {
198291,
},
["Windschläge"] = {
198292,
198293,
262112,
262114,
},
["Gültiges Ziel"] = {
198294,
},
["Kill Credit: \"Mglrgrs Of Our Grmlgrlr\""] = {
198295,
208920,
215134,
},
["Spirituelle Heilung"] = {
198296,
},
["Zusammenströmende Stürme"] = {
198300,
384363,
420305,
},
["Throndyrs Scheiterhaufen aufschichten"] = {
198301,
},
["Cordana Intro"] = {
198309,
198312,
},
["Messers Schneide"] = {
198313,
},
["See Treasure: Tracking Quest"] = {
198316,
198319,
198344,
},
["Jace's Escort Conversation"] = {
198325,
},
["Zeichen für Li Li zum Einsatz von 'Blendender Wind'"] = {
198326,
},
["Den Kompass ausrichten"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["Flammenschuppenbrut"] = {
198338,
},
["Brandolfs Lebenskraft"] = {
198346,
},
["Sammeln des Mahlstroms"] = {
198349,
},
["[UNUSED]Equip Fel-Infused Warglaives"] = {
198352,
},
["Spirituelle Anziehung"] = {
198354,
},
["Conversation: Immolanth Accept"] = {
198359,
},
["Urzeitliche Raserei"] = {
198360,
198376,
198379,
198386,
198387,
},
["Summon Quest Flavor NPC"] = {
198362,
},
["Sturmhagel"] = {
198367,
344357,
429038,
},
["Wehende Winde"] = {
198369,
198370,
},
["Vorgos reiten"] = {
198373,
},
["Dunkelsteinbrulfaust"] = {
198380,
},
["Dunkelsteinkristall werfen"] = {
198382,
198383,
213924,
},
["Runic Brand"] = {
198391,
},
["Echo der Zwietracht"] = {
198392,
},
["Placeholder Completion Button"] = {
198403,
},
["Nekrotischer Blitz"] = {
198407,
259602,
259771,
288210,
304244,
304258,
312674,
318243,
318822,
320170,
320171,
320462,
323724,
325386,
327188,
327532,
329041,
330784,
332650,
333544,
337647,
340365,
348017,
433053,
1216475,
1216476,
1217138,
1250666,
1250668,
1250672,
1250676,
1260738,
1261326,
1297055,
1297086,
},
["Nekrotische Infusion"] = {
198410,
},
["Nekrotischer Beschuss"] = {
198414,
328445,
328446,
339129,
350583,
350588,
361571,
361613,
},
["TBD <NYI>"] = {
198423,
},
["Seelentod"] = {
198426,
},
["An den Lebenden weiden"] = {
198427,
},
["Schlag des Berges"] = {
198428,
198475,
216290,
216292,
},
["Tierherrschaft"] = {
198433,
223727,
226324,
},
["Alphawolf"] = {
198434,
198453,
198455,
198486,
234994,
},
["Überlebenskunst"] = {
198435,
208031,
223729,
226331,
},
["Treffsicherheit"] = {
198436,
223728,
226328,
},
["Schiffbrüchig"] = {
198437,
198438,
198926,
},
["PvP Stats - Spec Stat Template - All Specs"] = {
198439,
},
["Klagen"] = {
198442,
239668,
338468,
344438,
356671,
356673,
356674,
356675,
},
["Point Trigger"] = {
198447,
},
["Point Area Trigger"] = {
198450,
},
["Runenaxt"] = {
198451,
212342,
212368,
},
["Legionstor - Teleporter aktiv"] = {
198452,
},
["Heiligwaffe ausgerüstet, passiv"] = {
198456,
},
["Teufelswaffe ausgerüstet, passiv"] = {
198457,
},
["Schattenwaffe ausgerüstet, passiv"] = {
198458,
},
["Blutwaffe ausgerüstet, passiv"] = {
198459,
},
["Feuerwaffe ausgerüstet, passiv"] = {
198460,
},
["Seelenwaffe ausgerüstet, passiv"] = {
198461,
},
["Blitzwaffe ausgerüstet, passiv"] = {
198463,
},
["Wasserwaffe ausgerüstet, passiv"] = {
198465,
},
["Windwaffe ausgerüstet, passiv"] = {
198466,
},
["Arkanwaffe ausgerüstet, passiv"] = {
198467,
},
["Eiswaffe ausgerüstet, passiv"] = {
198468,
},
["Gebräuwaffe ausgerüstet, passiv"] = {
198469,
},
["Nebelwaffe ausgerüstet, passiv"] = {
198471,
},
["Naturwaffe ausgerüstet, passiv"] = {
198472,
},
["Höllische Macht"] = {
198479,
198488,
228792,
228793,
},
["Donnerbiss"] = {
198485,
},
["Trinkt aus, Matrosen"] = {
198489,
198491,
212210,
354425,
},
["Todestrakt"] = {
198490,
217959,
},
["Blutjagd"] = {
198492,
198498,
198708,
},
["Brutaler Ansturm"] = {
198493,
198497,
198803,
221140,
221141,
221143,
273429,
273431,
453950,
453951,
453954,
453955,
453958,
1214751,
1214752,
},
["Der lange Arm des Todes"] = {
198504,
},
["Schicksalswölfe"] = {
198505,
226015,
},
["Haltung des Berges"] = {
198509,
198510,
198564,
198565,
198569,
198616,
198617,
198619,
198630,
198631,
198713,
214423,
216249,
216250,
225928,
},
["Knochenbrechendes Stampfen"] = {
198511,
},
["Brutaler Aufprall"] = {
198512,
199553,
221144,
},
["Teufelsfledermaussignal"] = {
198515,
},
["AOE Credit"] = {
198516,
198531,
},
["Tote Hunde beißen nicht"] = {
198517,
},
["Val'kyr auslösen"] = {
198522,
198523,
198536,
198539,
198540,
198542,
},
["Rüstung plündern"] = {
198529,
208535,
},
["Conversation - Necromancer Mystics"] = {
198532,
},
["Accept Quest (Ping Questgiver)"] = {
198534,
},
["Mal der Valkyra"] = {
198535,
},
["Conversation - Helarjar Sentry"] = {
198537,
},
["Conversation - Helarjar Commander"] = {
198538,
},
["Ritual des Aufstiegs"] = {
198546,
},
["Revil Talk Trigger"] = {
198554,
},
["Wirbelsäulenbrecher"] = {
198559,
198563,
},
["Conversation - Boss Spawn"] = {
198562,
},
["Attack Ping"] = {
198566,
234050,
},
["Phantasm Area Trigger"] = {
198567,
},
["Phantomteleport"] = {
198570,
},
["Schwert ausrüsten"] = {
198573,
},
["Ysera To Nightmare - Talking Head"] = {
198574,
},
["Conversation - Helya and the Blades"] = {
198575,
},
["Erschütternder Stoß"] = {
198576,
},
["Wilder Schlag"] = {
198577,
214575,
468750,
},
["Ysera Circling Nightmare - Talking Head 01"] = {
198578,
},
["Ysera Circling Nightmare - Talking Head 02"] = {
198581,
},
["Ysera Circling Nightmare - Talking Head 03"] = {
198582,
},
["Flight Conversation 2"] = {
198585,
},
["Flight Conversation 1"] = {
198586,
},
["Flight Conversation 3"] = {
198587,
},
["Flight Conversation 4"] = {
198588,
},
["Catacombs Spirit Visual"] = {
198591,
198721,
},
["Basis der Geisterfalle"] = {
198592,
},
["Ysera At Cave - Talking Head"] = {
198593,
},
["Donnernder Blitz"] = {
198595,
},
["Vorgos töten"] = {
198596,
},
["Kanalisierung der Geisterfalle"] = {
198601,
},
["Azoran verschwinden lassen"] = {
198602,
},
["Hochelfleichnam untersuchen"] = {
198606,
},
["Beschussrundentimer"] = {
198609,
},
["Conversation - Helya Post Fight 1"] = {
198611,
198612,
},
["Wutmonster"] = {
198613,
198614,
},
["Tosender Donner"] = {
198618,
198625,
198626,
198627,
198629,
198632,
198633,
198634,
198636,
198637,
198655,
198656,
198657,
198659,
198660,
198662,
198663,
198667,
198668,
198669,
198672,
198673,
198676,
198677,
198678,
198679,
198680,
198681,
198682,
198683,
198684,
198685,
198686,
198687,
198689,
198690,
198691,
198693,
198694,
198695,
198696,
198697,
198698,
198699,
198700,
393206,
},
["Bruls Before Jewels - Kill Credit"] = {
198620,
},
["Bereit zur Schlacht"] = {
198621,
253900,
},
["Hallen der Tapferkeit - Zu den Jagdgründen"] = {
198624,
},
["Unfehlbares Scheren"] = {
198635,
},
["Victory Line Conversation 1"] = {
198639,
},
["Victory Line Conversation 2"] = {
198640,
},
["Großes Festmahl von Valhallas"] = {
198643,
},
["Victory Line Conversation 3"] = {
198644,
},
["Wächter beschwören - Jabrul"] = {
198645,
},
["Beschwörung des Wächters aufrechterhalten - Jabrul"] = {
198646,
},
["Aggro Line Conversation 1"] = {
198648,
},
["Aggro Line Conversation 2"] = {
198649,
},
["Aggro Line Conversation 3"] = {
198650,
},
["Haschende Geister"] = {
198654,
199568,
199576,
224680,
224733,
},
["Knochengeister"] = {
198661,
},
["Schattenumarmung"] = {
198665,
209427,
209708,
},
["Ein Dolch im Dunkel"] = {
198675,
198688,
337149,
},
["Harpyien beschwören"] = {
198692,
},
["Gepeinigter Geist"] = {
198702,
267226,
267227,
},
["Geisterhafte Macht"] = {
198704,
},
["Summon Harpies 02"] = {
198706,
},
["Val'kyrschlag"] = {
198715,
},
["Tänzelnde Flucht"] = {
198722,
198792,
278079,
},
["Vernichtungsattrappe"] = {
198728,
203000,
205189,
209840,
216288,
216420,
225397,
241704,
263527,
263617,
300669,
},
["Elemente erwecken"] = {
198735,
},
["Schicksal entfesseln"] = {
198736,
199055,
},
["Kugel der Stürme zerstört"] = {
198742,
},
["Licht der Tapferen"] = {
198743,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Odyns Segen"] = {
198747,
202160,
231410,
},
["Zaurac"] = {
198749,
198840,
},
["Quest beenden"] = {
198751,
213132,
220026,
228899,
274764,
274765,
274766,
274767,
274768,
290060,
290061,
290062,
290063,
295644,
302885,
323455,
323456,
323457,
453167,
1301639,
1301640,
},
["Geister"] = {
198753,
263222,
},
["Prancing Escape Target"] = {
198759,
},
["Prancing Escape Validation Aura"] = {
198763,
},
["Vorlage: Vielseitiger Mahlstromsaphir"] = {
198797,
},
["Übler Pilz"] = {
198799,
198910,
198915,
198937,
198953,
220369,
},
["Abrisskommando"] = {
198802,
212991,
},
["Brutaler Ansturm, Aura abbrechen"] = {
198805,
221142,
},
["Kolossaler Sturmangriff"] = {
198807,
429635,
},
["Catacombs Skull Visual"] = {
198809,
},
["Ularogg Ability Callout 03"] = {
198815,
},
["Runenzauberschutzkanalisierung"] = {
198816,
},
["Schmetterecho"] = {
198821,
198827,
},
["Ularogg Callout 01"] = {
198822,
},
["Ularogg Callout 03"] = {
198823,
},
["Ularogg Ability Callout 02"] = {
198824,
},
["Ularogg Ability Callout 01"] = {
198825,
},
["Ularogg Ability Callout 04"] = {
198826,
},
["Vorlage platzieren"] = {
198829,
199694,
},
["Gespräch eröffnen"] = {
198831,
208972,
214522,
214524,
214525,
214526,
214527,
214750,
215268,
215271,
215380,
215399,
215402,
215425,
215780,
215781,
216445,
216446,
216499,
216500,
216694,
216710,
216711,
216712,
216991,
217008,
217032,
217033,
217036,
217478,
217509,
217674,
221221,
223397,
223463,
224342,
224343,
225117,
226278,
228178,
228522,
228529,
228759,
231653,
231656,
231692,
231694,
231744,
231929,
232541,
232542,
232543,
232544,
232545,
232547,
232548,
232551,
232552,
232553,
232554,
232555,
232556,
232601,
232609,
233110,
233135,
256380,
258698,
258855,
262648,
262655,
262713,
262735,
262865,
262880,
262889,
386093,
},
["Totem des irdenen Walls"] = {
198838,
},
["Irdener Wall"] = {
198839,
201633,
201657,
},
["Summon Vereesa, trigger next spell"] = {
198848,
},
["Ausdauernde Wut"] = {
198877,
411764,
412591,
412595,
412598,
},
["Remove Passive Health Regen (50%)"] = {
198879,
},
["Schwer verderbte Wunden"] = {
198880,
},
["Heavily Corrupted Wounds - AI Cast"] = {
198881,
},
["Schwer verderbte Wunden entfernen"] = {
198882,
},
["Gefährliche Nebel"] = {
198883,
},
["Superschwung"] = {
198884,
},
["Absitzen von Zaurac"] = {
198887,
},
["Interact: Stokalfr Quest Accept"] = {
198890,
},
["Knisternder Sturm"] = {
198892,
198895,
198899,
198900,
198901,
198903,
},
["Learn of the Fate of the Horde Credit"] = {
198893,
},
["Zum Begräbnis in Durotar teleportieren"] = {
198896,
198897,
200282,
},
["Lied von Chi-Ji"] = {
198898,
198909,
},
["Giftspeer"] = {
198904,
205736,
273671,
},
["Windläufer"] = {
198905,
223242,
226728,
347504,
347602,
347604,
347605,
347606,
347957,
350426,
350737,
351187,
352211,
352303,
356191,
357216,
358847,
358848,
358964,
358975,
358981,
358990,
358993,
359135,
359471,
1215478,
},
["Auslöser für 'Übler Pilz'"] = {
198907,
},
["Stoppt das Bombardement: Rückstoß des Verwüsters"] = {
198908,
},
["Übler Ausbruch"] = {
198916,
},
["Braumeister"] = {
198921,
223240,
226726,
},
["Beflügelung"] = {
198923,
198924,
215996,
216715,
216831,
216908,
221296,
227380,
231421,
296086,
},
["Funkensturm"] = {
198928,
198929,
1254024,
1254054,
1254865,
},
["Auf ins Abenteuer!"] = {
198932,
},
["Neutral gegenüber Jandvik"] = {
198938,
},
["Blinzelabzugkopfkanone"] = {
198939,
198991,
199005,
},
["Shinfel ergreifen"] = {
198940,
198942,
198949,
198951,
199175,
},
["Flug zur Geisterwacht"] = {
198941,
218564,
},
["Dunkle Infusion"] = {
198943,
265397,
265401,
269006,
269007,
271059,
274456,
274908,
276167,
277074,
277135,
278312,
280596,
1229523,
1229524,
1229526,
},
["Jäger zum Szenario teleportieren"] = {
198946,
},
["Aassturm"] = {
198947,
199032,
199035,
213890,
213902,
213903,
213904,
},
["Flug nach Sturmheim"] = {
198950,
199020,
207807,
209884,
209907,
209908,
210411,
210433,
210450,
224107,
},
["Mitternachtsschleier"] = {
198952,
199027,
},
["Carrion Storm Visual"] = {
198957,
213891,
213893,
213894,
},
["Ätzen"] = {
198959,
263943,
},
["Seelenschwächung"] = {
198961,
200905,
206303,
312582,
},
["Eitriger Himmel"] = {
198963,
},
["Kranich"] = {
198964,
},
["Taktische Kopfkanone"] = {
198965,
198992,
199006,
},
["Kammerverschlusskopfkanone"] = {
198966,
198993,
199007,
},
["Verstärkte Kopfkanone"] = {
198967,
198994,
199008,
},
["Halbautomagische Kranialkanone"] = {
198968,
198995,
199009,
},
["Abgesägte Kranialkanone"] = {
198969,
198996,
199010,
},
["Doppelläufige Kranialkanone"] = {
198970,
198997,
199011,
},
["Fadenkreuzkranialkanone"] = {
198971,
198998,
199012,
},
["Stationärer Kugelspender"] = {
198972,
198999,
199013,
200271,
200297,
200341,
},
["Schwarzpulverladung"] = {
198973,
199000,
199014,
200285,
200299,
202039,
},
["Repetierbandagenflinte"] = {
198974,
199001,
199015,
200287,
200300,
},
["Waffenpaket"] = {
198975,
199002,
199016,
199056,
199059,
199084,
200301,
},
["Automatikhammer"] = {
198976,
199003,
199017,
199109,
},
["Fehlschlagdetektorpylon"] = {
198977,
199004,
199018,
199115,
199117,
199923,
},
["Schießschuhe"] = {
198978,
202844,
},
["Intradalaranischer Wurmlochgenerator"] = {
198979,
},
["Blingtron-Schaltplandesignanleitung"] = {
198980,
200015,
},
["Auslöser"] = {
198981,
210696,
262078,
263870,
312650,
364257,
},
["Reaves' Batterie"] = {
198982,
},
["Reaves-Modul: Wurmlochgeneratormodus"] = {
198983,
200149,
200161,
},
["Reaves-Modul: Reparaturmodus"] = {
198984,
200087,
200158,
},
["Reaves-Modul: Fehlschlagdetektormodus"] = {
198985,
200106,
200159,
},
["Reaves-Modul: Feuerwerkmodus"] = {
198987,
200144,
200160,
},
["Reaves-Modul: Snackautomatmodus"] = {
198988,
200145,
200157,
},
["Reaves-Modul: Blingmodus"] = {
198989,
200146,
200155,
},
["Reaves-Modul: Gesteuerter Kampfmodus"] = {
198990,
200148,
200162,
},
["Irdene Macht"] = {
199019,
199022,
409689,
452472,
},
["Zermürbungstaktik"] = {
199023,
},
["7.0 Artifacts - Dalaran Aura"] = {
199028,
},
["Vorstoß der Valkyra"] = {
199033,
199034,
241840,
358411,
358412,
358423,
358574,
358575,
364967,
},
["Speak to the Warchief Credit"] = {
199039,
},
["Vom Donner gerührt"] = {
199042,
199045,
213913,
217383,
217384,
255817,
257516,
284149,
376238,
392127,
396278,
396342,
1235657,
1242210,
1242356,
1242419,
},
["Speak with Jace Credit"] = {
199046,
},
["Conversation - Funeral"] = {
199047,
},
["Feign Death Ping"] = {
199048,
},
["Tödlicher Schwung"] = {
199050,
318218,
318219,
318268,
318493,
318497,
1250271,
1250272,
},
["General Trigger 99 (Override Points) (AE)"] = {
199052,
},
["Lava entfesseln"] = {
199053,
},
["Blitz entfesseln"] = {
199054,
267205,
},
["Attend the Ceremony Credit"] = {
199057,
},
["Fliegende Apata beschwören"] = {
199065,
},
["Teufelsfratze"] = {
199075,
199081,
199082,
224079,
224080,
},
["Hidden Intentions - Kill Credit"] = {
199083,
},
["Kriegspfad"] = {
199085,
199086,
199088,
},
["Grollendes Stampfen"] = {
199090,
260275,
289511,
289515,
289519,
358475,
358477,
},
["Hypnosewolke"] = {
199092,
199097,
199101,
199141,
199143,
204954,
},
["Kristalle ernten"] = {
199098,
},
["Zerschmetternde Axt"] = {
199102,
199169,
301496,
301498,
301533,
456655,
456656,
456658,
},
["Verdammnisvortex"] = {
199107,
199116,
199121,
},
["Wildes Aufspießen"] = {
199108,
270878,
279136,
},
["Beispiellose Agonie"] = {
199111,
},
["Abscheuliche Verderbnis"] = {
199112,
314387,
314392,
},
["Fehlschlagdetektoraura"] = {
199118,
199119,
},
["Ausmergeln"] = {
199120,
},
["Schwert und Schild"] = {
199127,
273444,
273445,
392533,
397843,
397844,
},
["Wache"] = {
199130,
232176,
232185,
232398,
271783,
298200,
301410,
1298064,
1304368,
1319915,
1319916,
},
["Reine Schatten"] = {
199131,
},
["Creeping Doom / Pinning Spears Conversation 1"] = {
199133,
},
["Creeping Doom / Pinning Spears Conversation 2"] = {
199134,
},
["Creeping Doom / Pinning Spears Conversation 3"] = {
199135,
},
["Creeping Doom / Pinning Spears Conversation 4"] = {
199136,
},
["Petrifying Curse / Penetrating Spears Conversation 1"] = {
199137,
},
["Petrifying Curse / Penetrating Spears Conversation 2"] = {
199138,
},
["Petrifying Curse / Penetrating Spears Conversation 3"] = {
199139,
},
["Petrifying Curse / Penetrating Spears Conversation 4"] = {
199140,
},
["Barbar"] = {
199148,
280745,
280746,
},
["Adam's Hunter's Mark Invisible Camera"] = {
199149,
},
["Jagganoths Schmettern"] = {
199150,
199154,
199156,
199162,
199166,
199170,
199189,
199190,
199191,
199192,
},
["Durchstoßende Hörner"] = {
199151,
},
["Natürliche Instabilität"] = {
199152,
},
["Saat der Verdammnis"] = {
199153,
},
["Stechender Schwarm"] = {
199155,
199157,
201733,
291421,
313988,
313989,
438677,
438687,
438708,
441641,
448663,
448672,
448673,
450728,
452230,
452231,
452233,
456252,
460041,
},
["Untergang"] = {
199158,
314300,
314301,
344324,
},
["Säurespeer"] = {
199159,
199161,
199164,
},
["Stinging Swarm Visual"] = {
199160,
},
["Schattenbeschwörungen"] = {
199163,
},
["Es juckt!"] = {
199168,
},
["Hakenzunge"] = {
199176,
199178,
199187,
199335,
205417,
205418,
216910,
276314,
},
["Elerion Intro Conversation"] = {
199181,
},
["Seelenverbindung aufladen"] = {
199183,
},
["Arglist des Schreckenslords"] = {
199193,
},
["Zerschmettert"] = {
199194,
282010,
294645,
339480,
344874,
428887,
1241844,
},
["Summon Council/Calydus"] = {
199196,
},
["Flammenberührt"] = {
199197,
244054,
453699,
},
["Toryls Szepter"] = {
199200,
},
["Wutkontrolle"] = {
199201,
},
["Schlachtendrang"] = {
199202,
199203,
200847,
410311,
419602,
419603,
419604,
},
["Schlachthaus"] = {
199204,
280747,
352998,
354788,
},
["Schatten des Fleisches"] = {
199212,
},
["Tartarus"] = {
199214,
},
["Ertrunkener Vrykul"] = {
199217,
},
["Süße Seelen"] = {
199220,
199221,
386620,
386621,
},
["Zinnin freigeben"] = {
199223,
},
["Jubeka freigeben"] = {
199224,
},
["Steinernes Herz"] = {
199227,
199230,
199233,
225947,
},
["General Trigger 10 (Target Self and Summons)"] = {
199228,
},
["Teufelsfeuerwand"] = {
199229,
199231,
199234,
},
["Teleport: Hub 1"] = {
199236,
},
["Zerstampfen"] = {
199237,
315413,
466865,
},
["Schreckenslord-Gespräch"] = {
199239,
},
["Ravencrest Ghost Visual"] = {
199243,
},
["Felsen schleudern"] = {
199245,
217010,
217011,
},
["Unersättlich"] = {
199246,
276000,
290705,
294187,
360193,
428750,
428751,
446788,
446794,
446837,
447412,
1252863,
1252865,
},
["Tödliche Echos"] = {
199257,
1260229,
},
["In den Wahnsinn getrieben"] = {
199259,
199260,
},
["Todeswunsch"] = {
199261,
274271,
274272,
274274,
274315,
275433,
275991,
331510,
},
["Tracking Quest - Stage 1 Demon Attack Complete"] = {
199262,
},
["Prophet Velen beschwören"] = {
199263,
},
["Attune: Start to Hub 1"] = {
199264,
},
["Attune: Hub 1 to 1-1a"] = {
199265,
},
["Attune: Hub 1 to 1-2"] = {
199266,
},
["Attune: Hub 1 to Hub 2"] = {
199267,
},
["Attune: Hub 2 to Hub 1"] = {
199268,
},
["Attune: Hub 2 to 2-2"] = {
199269,
},
["Attune: Hub 2 to 2-3"] = {
199270,
},
["Attune: 1-1a to 1-1b"] = {
199271,
},
["Attune: 1-1b to Hub 1"] = {
199272,
},
["Attune: 1-2 to Start"] = {
199273,
},
["Attune: 2-1 to Hub 2"] = {
199274,
},
["Attune: 2-2 to Hub 2"] = {
199275,
},
["Attune: 2-3 to Hub 1"] = {
199276,
},
["Erzdruide Hamuul Runentotem beschwören"] = {
199277,
224335,
},
["Teleport: 1-1a"] = {
199278,
},
["Erneuerndes Gebräu"] = {
199279,
},
["Teufelsgalle"] = {
199280,
208049,
251018,
},
["Fusionierter Schrecken"] = {
199281,
199282,
231489,
},
["Teleport: 1-1b"] = {
199283,
},
["Teleport: 1-2"] = {
199285,
},
["Teleport: Hub 2"] = {
199286,
},
["Teleport: 2-1"] = {
199288,
},
["Allgemeiner Auslöser"] = {
199289,
208872,
208948,
208949,
208950,
216522,
224248,
224334,
224345,
224351,
226545,
263335,
},
["Strahl abstimmen: Gelb"] = {
199291,
},
["Attune Beam: Green"] = {
199293,
},
["Attune Beam: Purple"] = {
199294,
},
["Teleport: Start"] = {
199295,
},
["Großer Mondstein"] = {
199296,
},
["Zauberportal: Natur"] = {
199298,
},
["Ysera Portal State"] = {
199299,
},
["Großen Legionsportalstein herstellen"] = {
199300,
},
["Großes Portal aktivieren"] = {
199301,
222032,
},
["Demon Hunter Glide State"] = {
199303,
},
["Welpling schlüpfen lassen"] = {
199304,
},
["Hai!"] = {
199306,
199308,
199314,
199315,
262541,
262542,
262543,
262544,
},
["Wirbelwind beschwören"] = {
199307,
211461,
},
["Befehl: Angriff!"] = {
199311,
},
["Welpling ausbrüten"] = {
199313,
},
["Tod des Archivbosses"] = {
199317,
},
["Rat freigeben"] = {
199319,
},
["Göttliche Sicht"] = {
199324,
},
["Absolute Freiheit"] = {
199325,
305394,
},
["Sehr finsterer Stoß"] = {
199327,
},
["Läutert die Schwachen"] = {
199330,
199360,
199427,
228473,
236184,
},
["Beshtal versklaven"] = {
199336,
},
["Intro Conversation 2"] = {
199353,
225432,
},
["Intro Conversation 3"] = {
199354,
225433,
},
["Hafenstufe 1"] = {
199358,
225152,
},
["Schnelles Hacken"] = {
199361,
},
["Hasen ergreifen"] = {
199363,
},
["Verdichtete Nebel"] = {
199364,
},
["Nebelschleier"] = {
199365,
214478,
460250,
},
["Weg des Nebelwirkers"] = {
199366,
},
["Schutz von Shaohao"] = {
199367,
},
["Vermächtnis der Rabenkrone"] = {
199368,
},
["Seelen der Verdammten"] = {
199369,
199378,
216463,
216721,
216722,
216724,
244840,
},
["Erweiterte Heilung"] = {
199372,
},
["Beruhigende Arzneien"] = {
199377,
},
["Lebensinfusion"] = {
199380,
315603,
315668,
326683,
356188,
385940,
397354,
},
["Waldläufer Orestes als Wächter beschwören"] = {
199381,
},
["Wutentfachendes Brüllen"] = {
199382,
},
["Geistfessel"] = {
199384,
199387,
199391,
},
["Erderschütterndes Gebrüll"] = {
199385,
199389,
218587,
},
["Trauerndenverwandlung"] = {
199386,
},
["Flüchtige Umarmung"] = {
199388,
},
["Schneepfad"] = {
199390,
},
["Barrel Callout Convo"] = {
199392,
},
["Quetschmalmen"] = {
199394,
199410,
199414,
199462,
199467,
199504,
199505,
},
["Mylra"] = {
199395,
},
["Marsch des Fortschritts"] = {
199398,
},
["Portal Arrive Conversation"] = {
199399,
},
["Leaders Funeral Intro Mourning Conversation"] = {
199400,
},
["Teufelsofen"] = {
199402,
254402,
},
["Spiked Tongue Check Auras"] = {
199403,
},
["Angriffsabsorption"] = {
199404,
},
["Gebrechen"] = {
199405,
223296,
226494,
278860,
},
["Dämonologie"] = {
199406,
223301,
226497,
},
["Schätze von Suramar"] = {
199416,
},
["Vorlage: Tödliches Auge der Prophezeiung"] = {
199417,
},
["Vorlage: Spiegelndes Morgenlicht"] = {
199418,
},
["Vorlage: Meisterlicher Schattenrubin"] = {
199419,
},
["Heiliges Ritual"] = {
199422,
199423,
},
["Reinen Herzens"] = {
199424,
210540,
},
["Teufelsritual"] = {
199426,
199438,
252496,
},
["Lumineszenz"] = {
199428,
199435,
355575,
556606,
},
["High Elf Corpse RP Finished"] = {
199434,
},
["Teleport: 2-2"] = {
199436,
},
["Teleport: 2-3"] = {
199437,
},
["Conversation: Arrival at Moonglade"] = {
199439,
},
["Sense der Totenwinde"] = {
199440,
216708,
},
["Rächendes Licht"] = {
199441,
199443,
},
["Temporale Dissonanz"] = {
199442,
},
["Jace Exit Conversation"] = {
199444,
},
["Gedankentrauma"] = {
199445,
247776,
247777,
},
["Ultimative Aufopferung"] = {
199450,
199452,
},
["Strömungswandeln"] = {
199451,
},
["Strömungssprung"] = {
199453,
},
["Gesegnete Hände"] = {
199454,
},
["Segen des Ruhms"] = {
199455,
},
["Frohe Kunde"] = {
199456,
},
["Helfer für Throndyrs Scheiterhaufen"] = {
199459,
},
["Li Lis Drachen"] = {
199463,
199464,
202474,
202475,
311877,
},
["Windläuferflug nach Hause"] = {
199468,
},
["Springender Rückzug"] = {
199470,
199474,
199551,
373946,
},
["Zorn der Aufzehrung"] = {
199472,
199646,
337128,
337130,
387065,
387066,
},
["Throndyrs Scheiterhaufenflammen"] = {
199473,
},
["Shoulderl Charge Cancel Aura"] = {
199478,
},
["Psychische Verbindung"] = {
199484,
199486,
},
["Essenz der Nebel"] = {
199485,
},
["Traumfaden"] = {
199488,
413486,
413534,
413539,
413540,
413572,
422074,
422076,
422097,
422143,
422147,
422167,
423854,
},
["Jace Intro Conversation"] = {
199489,
},
["\"Die Dämonen unter uns\" starten"] = {
199491,
},
["Ping Jaina for Exit"] = {
199496,
200110,
},
["Fäuste der Himmel nehmen"] = {
199499,
199500,
199501,
200107,
},
["Al'burq"] = {
199502,
224657,
},
["Strömungsladung"] = {
199503,
},
["Frohe Kunde des Schutzes"] = {
199507,
},
["Frohe Kunde der Freiheit"] = {
199508,
},
["Verbesserte Fallen"] = {
199518,
343247,
},
["Zorn des Ritters"] = {
199521,
},
["Weltenwanderer"] = {
199523,
199564,
},
["Tapferkeit des Ritters"] = {
199524,
213613,
},
["Vorlage: Plapperstein"] = {
199526,
},
["Zielsicherheit"] = {
199527,
199803,
338652,
},
["Eins mit dem Rudel"] = {
199528,
},
["Abgerichtete Kobra"] = {
199532,
201422,
},
["Aspect of the Beast - NYI"] = {
199533,
},
["Begin Examining High Elf Corpse, Send Event and Fire Spell"] = {
199534,
},
["Misha, Charge! - NYI"] = {
199535,
},
["Bird of Prey - NYI"] = {
199538,
},
["Ansturm des Kreuzfahrers"] = {
199540,
},
["Glorreiches Ross"] = {
199542,
199544,
199545,
},
["Teleport: Der Hain der Träume"] = {
199549,
204983,
},
["Can See Outdoor Genn"] = {
199550,
},
["Geladene Nova"] = {
199554,
},
["Demon Attack Client Scene"] = {
199555,
},
["Rückzugsende"] = {
199558,
},
["Spürbares Unrecht"] = {
199561,
199566,
},
["Karazhan-Szenario starten"] = {
199562,
},
["Nebel des Lebens"] = {
199563,
199565,
388548,
},
["Dunkle Auslöschung"] = {
199567,
241672,
},
["Vernichtungsprotokoll"] = {
199571,
199580,
},
["Tanzende Nebel"] = {
199573,
388701,
},
["Halluzinationen"] = {
199579,
203152,
203382,
203515,
203516,
280752,
},
["Dämonenjagd"] = {
199585,
},
["Seelenwirbel"] = {
199589,
199594,
199595,
199596,
},
["Macht der brutalen Belagerung"] = {
199590,
},
["Macht der steinigen Klippen"] = {
199591,
},
["Macht des schwarzen Sturms"] = {
199592,
},
["Macht des schreienden Abgrunds"] = {
199593,
},
["Vorlage: Säblerauge"] = {
199597,
},
["Conversation: Meet Arch Druid"] = {
199599,
},
["Vergrabener Schatz"] = {
199600,
},
["Laune des Schicksals"] = {
199603,
},
["The Invasion Begins: Silent Assist - 02 Ping"] = {
199610,
},
["Geisterhafte Visionen"] = {
199612,
199616,
200885,
},
["Einblenden"] = {
199613,
453970,
},
["Bund der Könige"] = {
199614,
199620,
199621,
199622,
},
["Angriff auf Mardum: Teufelsexplosion des Teufelskondensators"] = {
199617,
},
["Dämonenverwandlung der Wache"] = {
199623,
199635,
199637,
199639,
222311,
},
["Mod Scale 15%"] = {
199624,
},
["Damage Self 10%"] = {
199630,
},
["Ping Revil"] = {
199631,
199734,
},
["Legendäre Waffen: Spielerwahl"] = {
199653,
},
["Dummy AOE Rat Alert"] = {
199655,
},
["Große Steinfragmente herstellen"] = {
199659,
},
["Kill Credit: \"One Small step for Magic\" Ritual Complete"] = {
199660,
},
["Forge FX"] = {
199664,
},
["Segen von Yu'lon"] = {
199665,
199668,
199671,
210110,
},
["Bloßgestellt"] = {
199666,
},
["Heimtückischer Dolch"] = {
199674,
},
["Tower Destroyed 2"] = {
199675,
},
["Tower Destroyed 3"] = {
199676,
},
["Arganoth Lands Conversation"] = {
199677,
},
["Zorn des Donners"] = {
199681,
},
["Zerschmetterter Aschenbringer"] = {
199684,
},
["Force Add Advert"] = {
199688,
199692,
199716,
219968,
219971,
219972,
219973,
219974,
224898,
224961,
224962,
224963,
224964,
224965,
224966,
},
["The Adventure Continues - Quest Complete"] = {
199696,
},
["Anhängerin: Li Li Sturmbräu"] = {
199697,
},
["Fallensteller betäubt Spielercharakter"] = {
199698,
},
["Fallensteller löst Betäubung aus"] = {
199702,
},
["Ihre Zahl ist Legion: Teufelsstrahl"] = {
199707,
},
["Their Numbers Are Legion: Fel Beam 001"] = {
199708,
},
["Teleport: Wyrmruhtempel"] = {
199711,
},
["Artifact XP Missile Test Spell"] = {
199712,
},
["Artifact Destroy Object Test Spell"] = {
199713,
},
["Artifact Channel Test Spell"] = {
199714,
},
["Lavawaffe ausgerüstet, passiv"] = {
199715,
},
["Force Add Brain"] = {
199717,
224949,
250785,
},
["Move to Varian Conversation"] = {
199718,
},
["Schleier des Winters"] = {
199719,
214975,
228579,
359011,
372114,
372115,
1235829,
},
["Zersetzungsaura"] = {
199720,
199721,
228581,
232352,
},
["Gruftfieber"] = {
199722,
},
["Leben und Tod"] = {
199723,
288855,
},
["Pandemie"] = {
199724,
199799,
},
["Ungebärdiger Schrei"] = {
199726,
},
["Nehmen..."] = {
199728,
203480,
213015,
},
["Revil würgen"] = {
199735,
},
["Runischer Schutzstein"] = {
199739,
199769,
},
["Ahnen herbeirufen"] = {
199741,
200969,
},
["Parley"] = {
199743,
},
["Macht des Ahnen"] = {
199747,
},
["Alptraumbindungen"] = {
199752,
222687,
},
["Ulthalesh fallengelassen"] = {
199756,
199771,
},
["Teufelsfontäne"] = {
199758,
199760,
199761,
199773,
222902,
230484,
230487,
1297667,
},
["Folianten untersuchen"] = {
199759,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Seelenfalle"] = {
199764,
199766,
201737,
201739,
1293100,
},
["Arkane Falle"] = {
199765,
207137,
223784,
223785,
223787,
232986,
232987,
232988,
235914,
235917,
235922,
287411,
},
["Mächtiger Angriff"] = {
199772,
},
["Seelendiebbasis"] = {
199781,
},
["Flug nach Tirisfal"] = {
199782,
199793,
199794,
},
["Vorlage: Morgenlichtband"] = {
199783,
},
["Vorlage: Prophetisches Band"] = {
199784,
},
["Vorlage: Mahlstromband"] = {
199785,
},
["Leitung"] = {
199787,
272450,
272451,
},
["In den Smaragdgrünen Traum wechseln"] = {
199790,
199791,
200640,
206552,
206553,
},
["Arkane Rune"] = {
199792,
200480,
200483,
200629,
221769,
228518,
254082,
386493,
},
["Ich bin die Waffen des Sturms"] = {
199795,
},
["Ursoc's Lair: Spawn Scenario"] = {
199796,
},
["Schützende Sphäre"] = {
199797,
},
["Energieleiste"] = {
199800,
338726,
429974,
442274,
470364,
1310147,
},
["Shaohaos Nebel der Weisheit"] = {
199806,
199875,
199877,
199878,
199879,
199880,
199881,
199882,
},
["Blinzelstöße"] = {
199809,
199810,
199811,
199812,
199864,
},
["Ursoc's Lair: Stage 1 Conversation"] = {
199821,
},
["Psychoschrecken"] = {
199824,
211522,
},
["Dämonengeist"] = {
199829,
199831,
199836,
},
["Ursoc's Lair: Scenario Credit"] = {
199830,
},
["Immer im Anschlag"] = {
199832,
},
["Aktivierungsrune"] = {
199840,
},
["Interaktionsattrappe"] = {
199841,
},
["Zauber umkehren"] = {
199843,
200467,
391336,
412385,
},
["Gletscherstachel!"] = {
199844,
1222865,
},
["Psyche schinden"] = {
199845,
400572,
},
["Da-Nel abbrechen"] = {
199846,
},
["Massiver Klatscher"] = {
199848,
},
["Bleibender Wahnsinn"] = {
199849,
},
["Seelensammler"] = {
199853,
288307,
440002,
469172,
},
["San'layn"] = {
199855,
},
["Phase Change Conversation 1"] = {
199857,
},
["Phase Change Conversation 2"] = {
199858,
},
["Waffen des Sturms aufnehmen"] = {
199859,
199860,
199862,
199863,
},
["Arkane Stärkung"] = {
199861,
199865,
231250,
},
["Helm"] = {
199867,
246839,
266932,
},
["Credit - Scenario Complete"] = {
199868,
200229,
},
["Runenabsorption"] = {
199871,
},
["Warm Up For Shadow Priest Acquisition Scenario"] = {
199874,
},
["Entfesselter Blitzschlag"] = {
199884,
199886,
},
["Nebel von Sheilun"] = {
199887,
199888,
199894,
},
["Meet with Khadgar Credit"] = {
199889,
},
["Boost 2.0 - UI Call - Unhighlight Spells"] = {
199891,
},
["Ursoc's Lair: Wave 1 Conversation"] = {
199897,
},
["Ursoc's Lair: Wave 2 Conversation"] = {
199898,
},
["Ursoc's Lair: Wave 3 Conversation"] = {
199899,
},
["Ursoc's Lair: Wave 4 Conversation"] = {
199900,
},
["Ursoc's Lair: Wave 5 Conversation"] = {
199901,
},
["Ursoc's Lair: Wave 6 Conversation"] = {
199902,
},
["Ursoc's Lair: Wave 7 Conversation"] = {
199903,
},
["Ursoc's Lair: Stage 4.1 Conversation"] = {
199904,
},
["Ursoc's Lair: Stage 4.3 Conversation"] = {
199906,
},
["Ursoc's Lair: Stage 4.5 Conversation"] = {
199909,
},
["Malfurion Escapes Conversation 1"] = {
199912,
},
["Generic Camera Scene With Text"] = {
199913,
397379,
463887,
},
["Zielfindung des Schattengeschosses"] = {
199919,
288899,
288911,
312685,
},
["Dominanz der Natur"] = {
199922,
},
["Holy FX"] = {
199932,
},
["7.0 Zone Intro - Highmountain"] = {
199942,
},
["Das Auge Azsharas"] = {
199944,
},
["Schattenverstärkt"] = {
199951,
},
["Ursocs Klauen zurückholen"] = {
199953,
199960,
199963,
},
["Bann der Zerbrechlichkeit"] = {
199954,
},
["Gespräch - Khadgar geht die Treppe hinauf"] = {
199955,
},
["Nethergift"] = {
199956,
200024,
200036,
200040,
},
["Plakatwand"] = {
199958,
199959,
},
["Conversation - Summoned Khadgar Part 2 - Alliance"] = {
199961,
},
["Conversation - Summoned Khadgar Part 2 - Horde"] = {
199962,
},
["Vorlagenlehre: Magischer Schattenrubinanhänger"] = {
199968,
},
["Vorlagenlehre: Gesegnetes Morgenlichtmedaillon"] = {
199970,
},
["Verbesserte Lebenslinie"] = {
199973,
199998,
},
["Vorlagenlehre: Verschlungener Pandemonithalsreif"] = {
199974,
},
["Vorlagenlehre: Verstohlener Schattenrubinanhänger"] = {
199975,
},
["Vorlagenlehre: Stille Prophezeiungshalskette"] = {
199976,
},
["Vorlagenlehre: Rachsüchtiger Pandemonithalsreif"] = {
199977,
},
["Intradalaranisches Wurmloch"] = {
199978,
199981,
209230,
},
["Vorlagenlehre: Laubgrünes Mahlstromamulett"] = {
199979,
},
["Pilotenkanone"] = {
199980,
},
["Vorlagenlehre: Kühne Prophezeiungshalskette"] = {
199982,
},
["Vorlagenlehre: Uraltes Mahlstromamulett"] = {
199983,
},
["Vorlagenlehre: Rechtschaffenes Morgenlichtmedaillon"] = {
199984,
},
["Vorlagenlehre: Blutrünstiges Wutsteinkehlstück"] = {
199987,
},
["Vorlagenlehre: Finsteres Wutsteinkehlstück"] = {
199988,
},
["Kanalisierung beenden"] = {
199989,
199990,
},
["Vorlage: Klassen-Halskette"] = {
199991,
},
["Teufelskanonenkugel"] = {
199993,
200009,
203701,
203702,
234463,
234523,
234527,
234546,
234549,
241320,
241325,
242051,
},
["Portalfehlfunktion"] = {
199994,
234815,
},
["Larry Temp"] = {
199995,
},
["Walk with Khadgar Credit"] = {
199996,
},
["Ticks Cosmetic"] = {
199997,
199999,
200000,
},
["Portalwoge"] = {
200005,
200104,
200353,
},
["Teufelsvernichtung"] = {
200006,
200007,
200008,
236277,
241589,
},
["Summoned Khadgar Part 2 Conversation Selector"] = {
200013,
},
["Zelifrax packen"] = {
200016,
200017,
200018,
},
["Conversation - Violet Citadel Leaders"] = {
200019,
},
["Spoils Visuals"] = {
200020,
},
["Camera Shake - Very Large"] = {
200021,
208454,
234539,
},
["Wurmdarm beschwören"] = {
200022,
},
["Leuchtfeuer der Tugend"] = {
200025,
},
["Zerquetschende Schatten"] = {
200026,
200027,
200028,
200066,
200069,
219106,
224613,
224615,
249075,
},
["Korrosive Schleimspur"] = {
200031,
200034,
200037,
200042,
200043,
},
["Wärter beschwören"] = {
200032,
200038,
200039,
202115,
209260,
},
["Eingekerkert"] = {
200033,
361880,
},
["Heiliges dämpfendes Feld"] = {
200035,
},
["Wurmdarm abbrechen"] = {
200044,
},
["Kriegsmobilisierung - Abbrechen"] = {
200045,
},
["Schutzsteinaktivierung"] = {
200047,
},
["Apokalyptischer Alptraum"] = {
200050,
200067,
204502,
221062,
221063,
221068,
221267,
221268,
431587,
431588,
},
["Auge von Azzorok"] = {
200060,
},
["Reaves beschwören"] = {
200061,
200246,
},
["Arcane FX"] = {
200065,
},
["Blut"] = {
200079,
223175,
226514,
412067,
412073,
1245001,
1245012,
1245053,
1245965,
1245969,
1245971,
1253221,
},
["Unheilig"] = {
200080,
223193,
226516,
},
["Teleport: Der Traumpfad"] = {
200083,
200085,
204960,
205045,
206989,
433913,
},
["Conversation - Ritual Announce"] = {
200089,
},
["Die Toten und die Verdammten"] = {
200094,
202243,
},
["Herz entfernen"] = {
200095,
},
["Listen to the Council of Six Credit"] = {
200097,
},
["Seele opfern"] = {
200099,
200105,
},
["Massiver Biss"] = {
200100,
},
["Entliehene Seelen"] = {
200101,
},
["Spielercharakter hört Anführern zu"] = {
200102,
202552,
228893,
},
["Blutige Wunde"] = {
200103,
231999,
},
["Waldläufernetz"] = {
200108,
206755,
},
["Mysteriöses Buch"] = {
200109,
231937,
},
["Apokalyptisches Feuer"] = {
200111,
},
["Teleport zur Küste"] = {
200112,
234325,
234328,
},
["Schlund der Verdammten nehmen"] = {
200114,
200134,
200136,
200143,
201206,
},
["Teleport: Ursocs Höhle"] = {
200117,
},
["Cosmetic - Dalaran Portal"] = {
200127,
},
["Spur des Lichts"] = {
200128,
234946,
},
["Infernalischen Beschützer beschwören"] = {
200129,
},
["Sound Test Object Spell"] = {
200137,
},
["Meet the Envoy Credit"] = {
200138,
},
["Conversation - Kirin Tor Envoy"] = {
200141,
},
["Grizzly Hills: Lea Arrival Conversation"] = {
200147,
},
["Vorlage: Juwelenbesetzter Dietrich"] = {
200151,
},
["Schlund der Verdammten"] = {
200152,
205138,
},
["Teleport: Schrein von Ursoc"] = {
200164,
},
["Conversation - Player Enters First Area"] = {
200165,
},
["Kill Credit: Relic of Ursoc"] = {
200168,
},
["Debris Falls 01"] = {
200169,
},
["Abzeichen der Ersten Arkanistin"] = {
200170,
},
["Debris Falls 02"] = {
200173,
},
["Teufelssäbler"] = {
200175,
200176,
},
["Eiterschlitzer"] = {
200182,
440084,
},
["Apotheose"] = {
200183,
},
["Assign Credit, Despawn Target"] = {
200184,
},
["Durotar Zone Aura"] = {
200187,
},
["Alptraumsekret"] = {
200188,
200190,
200191,
212854,
},
["Wiederverwerten"] = {
200193,
200355,
205775,
209157,
474222,
},
["Nova dunkler Macht"] = {
200194,
},
["Boten beschwören"] = {
200197,
},
["Tadel"] = {
200199,
},
["Automatikhammermodus"] = {
200204,
200205,
},
["[DNT] Pearl Throw"] = {
200207,
},
["Brackwasserwelle"] = {
200208,
201397,
},
["Schutzengel"] = {
200209,
345108,
345201,
440151,
},
["Fehlschlagdetektormodus"] = {
200210,
200211,
414476,
},
["Feuerwerkmodus"] = {
200212,
200214,
367411,
},
["Snackautomatmodus"] = {
200215,
200216,
367415,
},
["Blingmodus"] = {
200217,
200218,
367412,
},
["Gesteuerter Kampfmodus"] = {
200219,
200220,
203465,
203466,
},
["Wurmlochgeneratormodus"] = {
200221,
200222,
414477,
},
["Thermischer Ambossmodus"] = {
200223,
200225,
},
["In den Krieg"] = {
200226,
},
["Verheddertes Netz"] = {
200227,
200230,
200237,
200251,
200284,
200288,
248588,
248590,
248591,
248592,
},
["Occulus beschwören"] = {
200228,
},
["Monkey Test Visual - Primal Rage"] = {
200236,
},
["Die Schwachen aussaugen"] = {
200238,
214224,
214229,
},
["Monkey Test Visual - Bubble Shield"] = {
200240,
},
["Monkey Test Visual - Electrocute"] = {
200241,
},
["Große Verstohlenheit"] = {
200244,
200544,
217930,
},
["Baron Splitter beschwört Teufelswache"] = {
200245,
},
["Unkontrolliertes Feuer"] = {
200249,
200250,
},
["\"Learn the Fate of the Horde\" Credit"] = {
200252,
200253,
},
["Teufelssäbler entgegennehmen"] = {
200255,
},
["Pirscher"] = {
200258,
},
["In Kürze verfügbar"] = {
200259,
264186,
265949,
268044,
270559,
271464,
275459,
279622,
319674,
322117,
432645,
1259001,
1264258,
1264973,
},
["Arkanen Diener beschwören"] = {
200260,
230931,
231261,
235834,
},
["Knochenbrechender Schlag"] = {
200261,
},
["Thas'dorah nehmen"] = {
200262,
200264,
200267,
200269,
},
["Turret Channel Aura"] = {
200266,
},
["Geschützturmschuss"] = {
200268,
203192,
},
["Jabrul in die Kiste stecken"] = {
200270,
},
["Entheddern"] = {
200272,
233673,
253505,
},
["Accept Hitting the Books Quest Credit"] = {
200275,
},
["Conversation - Citadel Khadgar"] = {
200276,
},
["Effekt von 'Entheddern'"] = {
200277,
233674,
},
["Ping Khadgar for Exit"] = {
200278,
},
["Thas'dorah"] = {
200279,
},
["Jabrul versenden"] = {
200280,
},
["Attune: Start to Finale"] = {
200281,
},
["Teleport: Start to Finale"] = {
200283,
},
["Wachsende Paranoia"] = {
200289,
},
["Gebrechen anregen"] = {
200290,
},
["Messertanz"] = {
200291,
200325,
235823,
235824,
241064,
241065,
},
["Gewandte Berührung"] = {
200293,
},
["Anhaltendes Gebrechen"] = {
200295,
},
["Verbannt die Dunkelheit"] = {
200296,
1305429,
1305430,
},
["Segen der Silbernen Hand"] = {
200298,
221653,
221654,
},
["Ritter der Silbernen Hand"] = {
200302,
211422,
218735,
218736,
218737,
},
["Gestaltheiler"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["Gestaltheilereffekt"] = {
200310,
},
["Templer des Lichts"] = {
200311,
},
["Portal-Spawned Demon Visual"] = {
200312,
},
["Gerechtigkeit durch Aufopferung"] = {
200316,
},
["Geschmolzene Kohlhaut"] = {
200318,
},
["Fokussierte Heilung"] = {
200326,
},
["Telemantische Falle"] = {
200330,
296202,
296204,
301204,
301209,
},
["Verschwinden (Katze)"] = {
200334,
},
["Immer im Anschlag, nur rechte Hand"] = {
200336,
},
["_Boost 2.0 - Despawn All"] = {
200337,
},
["Verbesserte dämonische Macht"] = {
200339,
},
["Dämonische Unbeugsamkeit"] = {
200340,
},
["Im Verlauf von 10 Sek. sterben"] = {
200342,
},
["Jabrul im Laden"] = {
200346,
},
["Tosende Flamme"] = {
200350,
},
["Dämonischer Ansturm"] = {
200352,
253036,
253037,
253040,
},
["Eingeflüsterte Paranoia"] = {
200359,
},
["Nach oben drehen"] = {
200360,
},
["Nach unten drehen"] = {
200361,
},
["Nach links drehen"] = {
200362,
},
["Nacht rechts drehen"] = {
200363,
},
["Juwelenschleifvorrichtung verlassen"] = {
200365,
},
["Kristallblocker"] = {
200367,
},
["Earthquake Camera Shake 10s"] = {
200368,
208447,
227997,
242604,
},
["Höllenpeitsche"] = {
200371,
},
["Fight Banter Conversation 01"] = {
200375,
},
["Tracking Quest - W1 - Intro to Illidari Complete"] = {
200377,
228347,
},
["Fight Banter Conversation 02"] = {
200380,
},
["Üppigkeit"] = {
200383,
},
["Wichtelhagel"] = {
200393,
200394,
200398,
},
["Verstärktes Fell"] = {
200395,
393618,
},
["Ursocs Ausdauer"] = {
200399,
280013,
280161,
280165,
393611,
},
["Wildes Fleisch"] = {
200400,
},
["Immerwährender Frühling"] = {
200402,
},
["Verkäuferaufzeichnung löschen"] = {
200403,
},
["Obhut des Lichts"] = {
200407,
220073,
220103,
220108,
},
["Design: JewelCraft"] = {
200410,
},
["Bestialische Stärke"] = {
200414,
},
["Geschärfte Instinkte"] = {
200415,
340553,
340555,
340556,
377847,
382912,
396425,
},
["Totemwoge"] = {
200416,
},
["Scheußliche Teufelsenergie"] = {
200417,
200420,
250302,
250303,
},
["Das Licht schützt"] = {
200421,
200423,
211426,
},
["Summon Wisp Vehicle"] = {
200427,
},
["Schutz des Tyr"] = {
200430,
211210,
},
["Oculeth Talking Head 01"] = {
200432,
},
["Gabe des Mondkin"] = {
200433,
},
["Wildes Stampfen"] = {
200436,
200437,
203916,
203917,
203968,
203971,
204562,
204563,
220959,
220961,
247106,
436205,
436246,
459229,
459230,
1258288,
},
["Heimtückische Bisse"] = {
200440,
},
["Verderbende Qual"] = {
200448,
},
["Bärbeissig"] = {
200450,
},
["Zauberstein"] = {
200451,
212225,
},
["Gesundheitsstein der Legion"] = {
200452,
},
["Hasen ausnehmen"] = {
200454,
},
["Valendrel Quest Credit"] = {
200456,
},
["Hasen fangen"] = {
200457,
},
["Test Force Cast (JAK)"] = {
200458,
},
["Hellfire Cannons Periodic 2"] = {
200462,
},
["Hellfire Cannons Periodic 3"] = {
200464,
},
["Akustischer Stimmungsverbesserer"] = {
200466,
210413,
210437,
210563,
210624,
225005,
225006,
},
["Rekalibrieren"] = {
200468,
200469,
291839,
291845,
291856,
291865,
296243,
299065,
300759,
302377,
302378,
303521,
363152,
389444,
},
["Rune aktivieren"] = {
200471,
259788,
259800,
259801,
259802,
343609,
},
["Schattenschwinge"] = {
200472,
218451,
},
["Macht der Silbernen Hand"] = {
200474,
200656,
200657,
219853,
},
["Mod Scale 25%"] = {
200477,
220520,
},
["Mod Scale 50%"] = {
200478,
},
["Zweiter Sonnenaufgang"] = {
200482,
278074,
431474,
456766,
},
["Hier warten"] = {
200484,
200593,
},
["Imitat eines tödlichen Tiefenbernsteins herstellen"] = {
200485,
},
["Imitat eines spiegelnden Azsunits herstellen"] = {
200486,
},
["Imitat eines meisterlichen Königinnenopals herstellen"] = {
200487,
},
["Raserei des Schreckenspirschers"] = {
200489,
},
["Abyssisches Heulen"] = {
200498,
450756,
464930,
},
["Verbesserter Chaosblitz"] = {
200501,
456951,
},
["Oculeth Talking Head 02"] = {
200505,
},
["Sumpfatem"] = {
200507,
},
["Gespräch: Kipps Geschichte"] = {
200508,
},
["Gequälte Seelen"] = {
200511,
202606,
202607,
202608,
202609,
203697,
203698,
203699,
203700,
203789,
203792,
203918,
204457,
242034,
242035,
242036,
253627,
253629,
1259235,
},
["Blutige Pfoten"] = {
200515,
214995,
},
["Ionenkanone"] = {
200520,
},
["Infernoaxt"] = {
200525,
},
["Gespräch: Koboldwachen"] = {
200534,
},
["Sichel anbieten"] = {
200537,
},
["Valorn erstechen"] = {
200543,
},
["Fluch der Verwüstung"] = {
200546,
200548,
461917,
},
["Metzger"] = {
200554,
280392,
},
["Valorns Tod"] = {
200558,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Mondsichelbrand"] = {
200567,
},
["Herbeifliegende Kreaturen beschwören"] = {
200569,
},
["Lodernde Klinge"] = {
200570,
200573,
403594,
},
["Weapon Trail Test"] = {
200577,
},
["Kill Credit: Mom'zula"] = {
200578,
},
["Unerträgliches Brüllen"] = {
200580,
304101,
357503,
},
["Mit Ardonu sprechen"] = {
200581,
},
["Oculeth Talking Head 03"] = {
200583,
},
["Teleport: Start (From Drift)"] = {
200584,
},
["Boost 2.0 [Mage] - Reduce Cooldowns - Blink, Frost Nova"] = {
200585,
},
["Eitriger Prankenhieb"] = {
200589,
357505,
},
["Titelintro: Ursocs Unterschlupf"] = {
200590,
},
["Teufelsportal öffnen"] = {
200597,
},
["Oculeth Talking Head 04"] = {
200601,
},
["Oculeth Talking Head 05"] = {
200602,
},
["Oculeth Talking Head 06"] = {
200606,
},
["Oculeth Talking Head 07"] = {
200607,
},
["Cloud Cosmetics"] = {
200610,
},
["Portal Cosmetics"] = {
200611,
},
["Camera Cosmetics"] = {
200613,
},
["Teufelsresonanz"] = {
200615,
234464,
234476,
241654,
},
["Wahnsinniges Zerfetzen"] = {
200620,
357827,
},
["Ausblenden"] = {
200621,
204817,
234405,
240188,
260099,
267543,
267544,
268065,
283894,
283895,
287160,
287221,
287934,
288141,
296001,
310198,
313007,
347845,
382682,
382683,
392153,
396550,
407836,
418973,
460120,
1227390,
1239421,
1241663,
1242630,
1256099,
1285146,
},
["Start Credit: Relief for Parim"] = {
200622,
},
["Einflugszone - Meister"] = {
200624,
},
["Enormer Biss"] = {
200626,
},
["Glühwürmchen anlocken"] = {
200628,
},
["Zermürbendes Kreischen"] = {
200630,
200631,
474163,
},
["Dunkle Rage"] = {
200632,
},
["Hallen der Tapferkeit - Von den Jagdgründen"] = {
200633,
},
["Magmaformer"] = {
200637,
200641,
},
["Mohnaroma"] = {
200645,
},
["Unheilige Mutation"] = {
200646,
201934,
222372,
222393,
},
["Assault on Mardum: Destroying Fel Spreader 02"] = {
200649,
},
["Adams Mal des Jägers - Zufallsaura"] = {
200650,
},
["Tyrs Errettung"] = {
200652,
200653,
200654,
214855,
1241275,
},
["Sternenschauer"] = {
200658,
204383,
204402,
204407,
213629,
213631,
213632,
213635,
278117,
278118,
278120,
278121,
417790,
417793,
417795,
424617,
424679,
424680,
440440,
440445,
1299372,
1299375,
1299376,
},
["Schleimiges Speien"] = {
200661,
},
["Spinnengestalt"] = {
200666,
},
["Kristall gesprungen"] = {
200672,
227168,
},
["Drehen wendet Käfer ab"] = {
200676,
},
["Cosmetic - Random 7XP Fel Ground Crack A01 or A02 [scale x0.50]"] = {
200681,
},
["Alptraumtoxin"] = {
200684,
},
["Zerbrochenes Antlitz"] = {
200689,
200691,
200692,
200696,
200701,
200702,
},
["Belobigung der Rächer des Hyjal"] = {
200706,
},
["Belobigung der Wächter von Baradin"] = {
200707,
},
["Belobigung des Drachenmalklans"] = {
200708,
},
["Belobigung der Wächter des Hyjal"] = {
200709,
},
["Belobigung von Höllschreis Hand"] = {
200710,
},
["Belobigung der Ramkahen"] = {
200711,
},
["Belobigung des Irdenen Rings"] = {
200712,
},
["Belobigung von Therazane"] = {
200713,
},
["Belobigung des Wildhammerklans"] = {
200714,
},
["Leerenschritt"] = {
200718,
200719,
236993,
236994,
252771,
287275,
450480,
450483,
450497,
450958,
461040,
473215,
473293,
473294,
473295,
1223157,
1227299,
1227355,
1227359,
1227361,
1237205,
1239520,
1239526,
1246916,
1307163,
1307217,
},
["Geschmolzenes Schmettern"] = {
200723,
200732,
217353,
217357,
241900,
241903,
241904,
247673,
247674,
337552,
412928,
412963,
412995,
413011,
427432,
},
["Himmlischer Wolkenbruch"] = {
200726,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat A - Watcher"] = {
200727,
},
["Mal von Mom'zula"] = {
200730,
},
["Mom'zulas Jäger beschwören"] = {
200731,
},
["Geworfenes Reizmittel"] = {
200733,
},
["Glide (TEST)"] = {
200734,
},
["Spider Scene"] = {
200735,
},
["Spezial auswählen"] = {
200736,
},
["Glide (TEST, FOTF)"] = {
200737,
},
["Teufelsgewebe"] = {
200748,
200750,
},
["Spezialisierung aktivieren"] = {
200749,
218386,
300166,
},
["Wirbelnder Zorn"] = {
200753,
200755,
375079,
375080,
},
["Hidden No More: Eye Beam 01 [Female]"] = {
200754,
},
["Instabiler Diener"] = {
200756,
},
["Explosiver Diener"] = {
200757,
},
["Düstere Klinge"] = {
200758,
246332,
1269214,
1269669,
},
["Labende Finsternis"] = {
200759,
393970,
393971,
},
["Bodenwurzeln"] = {
200760,
},
["Übler Pollenflug"] = {
200764,
200766,
},
["Odyn herausfordern"] = {
200765,
227299,
},
["Treibender Ansturm"] = {
200768,
200769,
200770,
200771,
},
["Gestohlener Manaschild"] = {
200773,
},
["Zauberklinge der Nachtgeborenen"] = {
200777,
200779,
},
["Nachtranken"] = {
200778,
},
["Erweiterte Technik"] = {
200780,
},
["Dämonenauswurf"] = {
200782,
200783,
},
["Uralten Trank \"trinken\""] = {
200784,
},
["Zombifizieren"] = {
200787,
202888,
210128,
},
["Arkane Aktivierung"] = {
200790,
},
["Mount Gilnean Gryphon (Tess)"] = {
200791,
},
["Stab der Nachtgeborenen"] = {
200794,
200795,
},
["Schild der Nachtgeborenen"] = {
200796,
200797,
200823,
},
["Doug Test - Eye Beam"] = {
200798,
},
["Flug zur Wandernden Insel"] = {
200799,
217818,
217819,
217820,
},
["Hölzern"] = {
200807,
},
["Cata Timewalking Marker"] = {
200811,
200812,
},
["Blutige Klauen"] = {
200814,
200815,
296261,
296263,
385737,
},
["Verrottende Erde"] = {
200817,
200822,
},
["Zwillingsmondfeuer"] = {
200818,
372567,
},
["Rankenklammergriff"] = {
200826,
},
["Gepeinigte Seelen"] = {
200827,
200828,
200830,
214744,
216695,
},
["Bittgebet"] = {
200829,
},
["Convo - Marksman - Orestes Dies"] = {
200832,
},
["Alptraumabbilder"] = {
200833,
200834,
},
["Weeping Angel Area Trigger"] = {
200835,
},
["Effekt des weinenden Engels"] = {
200837,
},
["Basilisk füttern"] = {
200842,
},
["Boost 2.0 [Mage|Fire] - Advanced Combat B - Use Hot Streak Timer"] = {
200843,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat B - Watcher"] = {
200844,
},
["Wut der Valarjar"] = {
200845,
241269,
},
["Orestes Torvis"] = {
200848,
},
["Zorn und Rage"] = {
200849,
386045,
392936,
392937,
},
["Wehrhafter Pelz"] = {
200850,
200940,
200941,
200942,
200943,
200944,
200945,
},
["Zorn des Schläfers"] = {
200851,
214844,
219432,
},
["Blutiges Fell"] = {
200854,
201671,
1307881,
},
["Umarmung des Alptraums"] = {
200855,
},
["Unkontrollierte Wut"] = {
200856,
231854,
231881,
231896,
247403,
1286945,
1286946,
1301000,
1301007,
},
["Kriegsnarben"] = {
200857,
200954,
},
["Schild überladen"] = {
200858,
},
["Beispiellose Stärke"] = {
200860,
200977,
},
["Tobender Berserker"] = {
200861,
1269308,
1269309,
1269310,
},
["Konsole überladen"] = {
200862,
},
["Den Tod wittern"] = {
200863,
200979,
},
["Wächter von Oculeth beschwören"] = {
200864,
},
["Beschwörung aufrechterhalten: Wächter von Oculeth"] = {
200865,
},
["Deathstone Visual"] = {
200867,
},
["Meister der Triade"] = {
200868,
},
["Helyas Rage"] = {
200870,
200980,
},
["Präzision des Chaos"] = {
200871,
200876,
383485,
383486,
},
["Odyns Champion"] = {
200872,
200986,
},
["Feuer des Odyn"] = {
200874,
200996,
},
["Bildbindung"] = {
200887,
},
["Dämonenjägerflügel"] = {
200888,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Jace Düsterweber beschwören"] = {
200891,
},
["Telemancer's Trap Cosmetic"] = {
200903,
},
["Night Elf Statue Area Trigger"] = {
200915,
},
["Nachtelfstatueneffekt"] = {
200917,
},
["Teufelsschildexplosion"] = {
200918,
200919,
205080,
205081,
},
["Dämmerndes Licht"] = {
200920,
},
["Das Licht dämpfen"] = {
200923,
},
["Valendrel Quest Credit 3"] = {
200925,
},
["Send Event - Orestes Begin Death RP"] = {
200927,
},
["Sommersonnenwende"] = {
200928,
},
["Chaosschneide"] = {
200930,
222623,
},
["Totenstein"] = {
200932,
200957,
201248,
324346,
324365,
},
["Edelstein herstellen"] = {
200934,
212125,
212134,
212137,
398430,
},
["Stachelbewehrtes Bollwerk"] = {
200936,
200938,
200939,
200950,
},
["Zielerfassung des Totensteins"] = {
200952,
201036,
},
["Anhänger stationieren: Li Li Sturmbräu"] = {
200955,
},
["Sturmgeboren"] = {
200960,
200961,
200966,
212020,
212021,
212024,
212025,
232341,
},
["Götze der Besserung"] = {
200962,
200964,
200965,
},
["Kill Credit: Speak to Dorion"] = {
200967,
},
["Beschwören: Dorion"] = {
200973,
},
["Aufheizen"] = {
200981,
308487,
},
["Valendrel death touch trigger"] = {
200982,
},
["Oculeth kämpft gegen Thwen"] = {
200983,
},
["Schattenverteidigungsfeld"] = {
200984,
},
["Explosive Augen von Kethrazor"] = {
200987,
200998,
200999,
},
["Treasure Goblin Visual"] = {
200989,
},
["Zyklische Macht"] = {
200991,
},
["Grüne Augen"] = {
200995,
},
["Nach den Sternen greifen"] = {
200997,
201000,
},
["Cataclysm Timewalking Marker"] = {
201001,
},
["Schlackenhammer ist bei Euch!"] = {
201002,
201004,
201005,
},
["Warprüstung"] = {
201011,
},
["Cancel Aura: Oculeth Maintain Summon"] = {
201017,
},
["Arkanes Schocken"] = {
201021,
420138,
1215977,
1236263,
1249818,
1250550,
1250553,
1250555,
1277451,
1278882,
},
["Schreckensklinge"] = {
201026,
233403,
},
["Tränende Augen von Kethrazor"] = {
201033,
},
["Tränendes Auge von Kethrazor"] = {
201035,
},
["Brunnen des Wahnsinns"] = {
201040,
},
["Arkanoinfusion"] = {
201053,
201059,
},
["Thwen kämpft gegen Oculeth"] = {
201054,
},
["Rüstung härten"] = {
201055,
},
["Oculeth's Bolt (Dest)"] = {
201056,
},
["Legionsschiff, kosmetisch"] = {
201057,
207004,
},
["Übergang zur Begegnung mit Thwen"] = {
201058,
},
["Trank der Raserei"] = {
201061,
},
["Über den Haufen!"] = {
201062,
},
["Hyperaktiv"] = {
201063,
201064,
},
["Entweihendes Stampfen"] = {
201065,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Lightforged Battery Cleanup"] = {
201069,
},
["Gurboggels funkelnde Kugel"] = {
201072,
201323,
},
["Grasping Roots [NYI]"] = {
201073,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
201074,
230771,
},
["Schlangenjäger (Ersetzen)"] = {
201078,
},
["Taktiken der Mok'Nathal"] = {
201081,
},
["Weg der Mok'Nathal"] = {
201082,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Der Gruppe beitreten"] = {
201087,
201317,
207411,
207770,
210283,
212162,
212218,
235937,
235938,
235939,
},
["Versklavt"] = {
201089,
204831,
211680,
222424,
268192,
299156,
303622,
323961,
},
["Ewiger Zeithäscher"] = {
201098,
},
["Wiederentzündung der Zauberschutze: Zauberschutz der Dämonenjäger - Geschoss"] = {
201109,
},
["Their Numbers Are Legion: Destroying Stabilizer 02 - Dummy"] = {
201111,
},
["Stabilisator zerstören"] = {
201112,
},
["Meeting With the Queen: Quest Accept"] = {
201114,
},
["Orders For Your Captains: Quest Accept"] = {
201115,
},
["Ping Lili"] = {
201116,
},
["Wütender Gewittersturm"] = {
201119,
224865,
224866,
224867,
224868,
227804,
227811,
228674,
367797,
367798,
367801,
375066,
375082,
375424,
376637,
},
["Wurzeleruption"] = {
201123,
201129,
201145,
},
["Explosion Ping 02"] = {
201130,
},
["Tod von Thwen"] = {
201131,
},
["Thwen Kill Credit"] = {
201132,
},
["Ping Legion Portal"] = {
201137,
201144,
206348,
206349,
},
["Hysterie"] = {
201146,
223894,
250505,
292971,
294670,
312677,
456707,
},
["Kill Credit: FTW-001 located"] = {
201154,
},
["Teleportation aus der Begegnung mit Thwen"] = {
201156,
},
["Superklebriger Teer"] = {
201158,
236699,
},
["Fingerlaser Delta X-trem"] = {
201159,
},
["Trigger at Health 11"] = {
201160,
},
["Reaktion - Gesundheit über 11"] = {
201161,
},
["Trigger at Health 99"] = {
201162,
},
["Anhänger: Ritssyn Flammengroll"] = {
201163,
},
["Reaktion - Gesundheit über 99"] = {
201164,
},
["Anhängerin: Lulubell Zischknall"] = {
201166,
207253,
},
["Ein Meisterbeschwörer"] = {
201169,
204551,
},
["Todesschwingesimulator"] = {
201179,
201184,
},
["Grassierende Flora"] = {
201180,
201181,
201182,
201183,
},
["Eiterblüte"] = {
201185,
201186,
},
["Schnapper beschwören"] = {
201187,
},
["Geschmeidigkeit"] = {
201188,
433871,
442254,
442255,
},
["Verwandte Geister"] = {
201190,
},
["Schreckensexplosion"] = {
201191,
},
["Oculeth tragen"] = {
201194,
201195,
225473,
},
["Teleport nach Dalaran"] = {
201197,
},
["Stahlfallenexperte"] = {
201199,
},
["Oculeth aufheben"] = {
201200,
},
["Doppelter Schwung"] = {
201203,
201225,
},
["Kill Credit: \"A Desperate Journey\" Wave 1"] = {
201204,
},
["Übergang zur Ordenshalle"] = {
201205,
205574,
},
["Kurier von Rabenholdt"] = {
201208,
},
["Sturmgeschmiedeten beschwören"] = {
201209,
201221,
},
["Ist doch nur der Bote"] = {
201212,
},
["Sturmgeschmiedeten Vernichter beschwören"] = {
201215,
},
["Wachstum des Winterschläfers"] = {
201216,
},
["Kill Credit: \"A Desperate Journey\" Wave 2"] = {
201218,
},
["Schmetternde Klaue"] = {
201219,
427670,
472544,
},
["Blutattacke"] = {
201226,
201227,
201229,
201231,
436209,
},
["Öffnen..."] = {
201228,
210480,
},
["Timer von 'Wachstum des Winterschläfers'"] = {
201230,
},
["Wirbelnde Tritte"] = {
201233,
},
["Nachricht überbringen"] = {
201234,
323382,
},
["Gabe der Natur"] = {
201236,
424997,
425397,
426983,
426984,
426985,
},
["Elementiumeichhörnchenbombe"] = {
201240,
201241,
201243,
},
["Uralter nachelfischer Helm"] = {
201244,
},
["Stinkender Wasserblitz"] = {
201245,
},
["Fauliger Schwall"] = {
201246,
201247,
},
["Brulschmettern"] = {
201249,
201873,
},
["Käfigexplosion"] = {
201252,
210482,
},
["Versiegelter Brief"] = {
201253,
201264,
214082,
},
["Kollabierende Schatten"] = {
201255,
201256,
201287,
303517,
303519,
},
["Angeketteter Zornwächter"] = {
201258,
},
["Angekettete Teufelswache"] = {
201260,
},
["7.0 Artifacts - Death Knight"] = {
201261,
223398,
226528,
},
["Angeketteter Teufelslord"] = {
201262,
},
["Entschärfen..."] = {
201265,
320140,
},
["Aquäusschild"] = {
201268,
298826,
},
["Teufelsgeifer"] = {
201269,
201299,
211310,
211311,
213594,
213595,
213596,
213597,
213598,
213599,
230063,
230065,
250776,
250777,
253387,
309775,
1214545,
},
["Blutbombe"] = {
201272,
201273,
254153,
254154,
1275964,
1302085,
1308982,
},
["Brief zerstört"] = {
201275,
201292,
},
["Never Leave a Knight Behind"] = {
201277,
},
["Kill Credit: \"A Desperate Journey\" Wave 3"] = {
201280,
},
["Steinhornhirsch"] = {
201284,
},
["Höhlenbrüllen"] = {
201289,
},
["Explosion!"] = {
201291,
394675,
423629,
462877,
464682,
},
["Nebelbrechergeschoss"] = {
201294,
},
["Eichhörnchenbombe sprengen"] = {
201302,
201303,
201305,
201311,
201313,
201443,
},
["Roggsplitter beschwören"] = {
201307,
},
["Heulen der Tiefe"] = {
201309,
},
["Kultiviert"] = {
201314,
},
["Waffenständer"] = {
201315,
},
["Transformation: Bergstreuner"] = {
201316,
},
["Boss Reveal Scene: Shadow Priest"] = {
201321,
},
["Cancel/Complete Scene - Shadow Priest Boss Reveal"] = {
201322,
},
["Geheimtür aktivieren"] = {
201324,
209893,
},
["Permanent Feign Death (Spawn, Untrackable, No Stun)"] = {
201326,
},
["Bonusbuff von 'Folter'"] = {
201327,
},
["Kampf"] = {
201346,
212700,
212702,
223586,
226393,
227005,
227006,
319729,
335780,
336014,
336015,
336016,
361280,
1228173,
1228195,
1228233,
1310134,
},
["Brutargs Schwertspitze"] = {
201348,
},
["Herzhaftes Festmahl"] = {
201351,
201515,
201542,
201562,
462857,
1232247,
},
["Üppiges Festmahl von Suramar"] = {
201352,
201516,
201543,
201563,
},
["Samen einpflanzen"] = {
201353,
205446,
205447,
206787,
208537,
268962,
398599,
418615,
},
["Hühnchenschwärmer"] = {
201356,
201384,
201385,
201386,
201387,
},
["Drachenwirbel"] = {
201357,
},
["Nachtgeborenenportal"] = {
201358,
210559,
},
["Biss der Dunkelseele"] = {
201361,
},
["Eifer des Gefechts"] = {
201362,
},
["Entzug der Dunkelseele"] = {
201365,
},
["Transformation: Steinhornhirsch"] = {
201366,
},
["Transformation: Borstenpelzbär"] = {
201367,
},
["Raketenhühnchenrakete"] = {
201369,
201377,
},
["Göttliches Urteil"] = {
201371,
201378,
271581,
448515,
},
["Beschwörungsportal - Magus Sonnauge"] = {
201373,
},
["Basilisken füttern"] = {
201383,
},
["Thoriumraketenhühnchen"] = {
201392,
201393,
},
["Summon Niskara Portal Visual"] = {
201398,
},
["Schreckensinferno"] = {
201399,
201400,
315252,
315258,
316913,
},
["Dämonenschrecken"] = {
201404,
201405,
201407,
226842,
255653,
473355,
},
["Leerensicht"] = {
201409,
201410,
302419,
1220978,
1221016,
1231432,
1233380,
1293066,
},
["Oculeth absetzen"] = {
201412,
},
["Gesalzene Pfefferhaxe"] = {
201413,
201524,
201544,
},
["Bollwerk der Reinheit"] = {
201414,
202052,
},
["Prototyp A"] = {
201415,
},
["Überschüssige Energie"] = {
201416,
294096,
1254596,
1292280,
1297959,
1297960,
1297965,
},
["Aufgabe des weinenden Engels"] = {
201417,
},
["Fel Hand Cosmetic With Sound"] = {
201418,
},
["Weinender Windstoß"] = {
201419,
},
["Jäger der Seelen"] = {
201424,
218615,
},
["Dämonenfetzer"] = {
201429,
},
["Überladene Elementiumeichhörnchenbombe"] = {
201432,
201433,
},
["Pferch zerbrechen"] = {
201437,
},
["Verstärktes Thoriumraketenhühnchen"] = {
201438,
201439,
},
["Nulltoxin"] = {
201440,
201445,
1227799,
1227800,
},
["Thoriumplatten"] = {
201441,
},
["Hungerstatus von Oculeth"] = {
201446,
},
["Oculeth nähren"] = {
201448,
201449,
1270658,
},
["Oculeth ermächtigen"] = {
201450,
201451,
},
["Nähren des Jähzorns"] = {
201454,
},
["Kritisches Chaos"] = {
201455,
320413,
},
["Chaosvision"] = {
201456,
},
["Geschärfte Gleven"] = {
201457,
},
["Dämonische Wut"] = {
201458,
},
["Wissen der Illidari"] = {
201459,
389696,
},
["Entfesselte Dämonen"] = {
201460,
},
["Piratenjubel"] = {
201461,
201462,
},
["Jähzorn des Betrügers"] = {
201463,
202120,
},
["Zorn der Illidari"] = {
201467,
201627,
201628,
201789,
202796,
202799,
202809,
218924,
218925,
218926,
},
["Seelenfestmahl"] = {
201468,
},
["Flinkheit des Dämons"] = {
201469,
},
["Innere Dämonen"] = {
201471,
202387,
202388,
267216,
279917,
337548,
337549,
337550,
},
["Wut der Illidari"] = {
201472,
217060,
217070,
226948,
},
["Qual des Betrügers"] = {
201473,
},
["Segel setzen"] = {
201474,
201475,
202180,
206911,
206917,
},
["Hinterhalt der Worgen"] = {
201478,
201479,
201480,
201481,
201482,
201483,
201484,
},
["Parasitäres Toxin"] = {
201485,
201487,
},
["Parasitäre Übernahme"] = {
201486,
},
["Weinendes Spalten"] = {
201490,
316621,
},
["Millificents Zorn"] = {
201491,
208114,
},
["Wiedergerinnung"] = {
201495,
202265,
},
["Frittierte Mooskieme"] = {
201496,
201525,
201545,
},
["Eingelegter Sturmrochen"] = {
201497,
201526,
201546,
},
["Faronaarsprudel"] = {
201498,
201527,
201547,
},
["Würziger Rippchenbraten"] = {
201499,
201528,
201548,
},
["Grillrippchen à la Ley"] = {
201500,
201529,
201549,
},
["Meeresschnitzel Suramar"] = {
201501,
201530,
201550,
},
["Barrakuda à la Mrglgagh"] = {
201502,
201531,
201551,
},
["Sturmrochen mit Koiaroma"] = {
201503,
201532,
201552,
},
["Lachs Drogbar"] = {
201504,
201533,
201553,
},
["Der hungrige Magister"] = {
201505,
201534,
201554,
},
["Salat Azshari"] = {
201506,
201535,
201555,
},
["Delikatessenplatte der Nachtgeborenen"] = {
201507,
201536,
201556,
},
["Fischauswahl mit Körnerkruste"] = {
201508,
201537,
201557,
},
["Wisp Area Trigger"] = {
201509,
},
["Irrwischeffekt"] = {
201510,
257948,
},
["Fischbrul Spezial"] = {
201511,
201538,
201558,
},
["Gedörrte Makrelenstreifen"] = {
201512,
201539,
201559,
},
["Bärentatar"] = {
201513,
201540,
201560,
},
["Ausdehnen"] = {
201518,
},
["Auslöschender Angriff"] = {
201519,
},
["Höhlenmutter"] = {
201522,
236180,
236181,
},
["Wirbelnder Schlamm"] = {
201566,
201567,
},
["Erstarrendes Erbrochenes"] = {
201569,
201571,
201592,
201598,
201624,
},
["Set Health 25% with Death Anim (Spawn)"] = {
201570,
},
["Millificents Wut"] = {
201572,
},
["Pfefferatem"] = {
201573,
201580,
225621,
225622,
225623,
225624,
},
["Ätzender Schnitt"] = {
201574,
},
["Conversation - Revil Escort"] = {
201575,
201576,
201577,
202016,
},
["Cosmetic Aura - Warglaive Visual"] = {
201578,
},
["Arkane Verderbnis"] = {
201579,
},
["Mega-Schrumpfturbostrahl"] = {
201581,
},
["Laubwinds Salbe auftragen"] = {
201583,
},
["Bauplan: Automatikhammer"] = {
201584,
},
["Bauplan: Kopfkanonen"] = {
201585,
},
["Bauplan: Stationärer Kugelspender"] = {
201587,
},
["Bauplan: Schwarzpulverladung"] = {
201588,
},
["Bauplan: Reaves' Batterie"] = {
201590,
},
["Bauplan: Reaves-Modul: Reparaturmodus"] = {
201593,
},
["Bauplan: Akustischer Stimmungsverbesserer"] = {
201596,
},
["Kill Credit: Pathfinder Linny"] = {
201601,
},
["Bauplan: Intradalaranischer Wurmlochgenerator"] = {
201602,
},
["Bauplan: Repetierbandagenflinte"] = {
201603,
},
["Zielerfassungseffekt von 'Höhlenmutter'"] = {
201604,
},
["Bauplan: Reaves-Modul: Feuerwerkmodus"] = {
201605,
},
["Bauplan: Schießschuhe"] = {
201606,
},
["Bauplan: Waffenpaket"] = {
201607,
},
["Bauplan: Fehlschlagdetektorpylon"] = {
201608,
},
["Geisterhafter Atem"] = {
201609,
201620,
204825,
},
["Bauplan: Verbesserte Kopfkanonen"] = {
201611,
},
["Bauplan: Auslöser"] = {
201612,
},
["Bauplan: Reaves-Modul: Fehlschlagdetektormodus"] = {
201613,
},
["Bauplan: Reaves-Modul: Gesteuerter Kampfmodus"] = {
201614,
},
["Bauplan: Blingtron-Schaltplandesignanleitung"] = {
201615,
},
["Bauplan: Reaves-Modul: Blingmodus"] = {
201616,
},
["Frostschmettern"] = {
201625,
1249695,
},
["Grenzenlose Sicht"] = {
201626,
238468,
311928,
319629,
},
["Siegel der Mondwache zerstören"] = {
201630,
},
["Kolben des Lichts"] = {
201645,
},
["Verseuchter Ausbruch"] = {
201646,
201654,
201655,
201656,
201662,
},
["Schnee"] = {
201649,
1259783,
},
["Verfluchter Schlag"] = {
201651,
293458,
},
["Dargrul Ability Callout 01"] = {
201659,
},
["Dargrul Ability Callout 02"] = {
201661,
},
["Dargrul Ability Callout 03"] = {
201663,
},
["Dargrul Ability Callout 04"] = {
201665,
},
["Dargrul Ability Callout 05"] = {
201666,
},
["Manafiend Periodic Trigger"] = {
201667,
},
["Teleport nach Niskara"] = {
201674,
201678,
210180,
},
["Ysera To Nightmare - Talking Head Periodic Trigger"] = {
201675,
},
["Speck"] = {
201676,
},
["Schnecken zu verkaufen"] = {
201682,
},
["Knuspriger Speck"] = {
201683,
201684,
201685,
},
["Fleischfressende Schnecken"] = {
201687,
201688,
201689,
},
["Schneckenhaus werfen"] = {
201691,
},
["Bergbauquests neu erlernen"] = {
201696,
280519,
},
["Alchemist der Verheerten Inseln"] = {
201697,
},
["Verzauberer der Verheerten Inseln"] = {
201698,
},
["Schmied der Verheerten Inseln"] = {
201699,
},
["Ingenieur der Verheerten Inseln"] = {
201700,
},
["Sanitäter der Verheerten Inseln"] = {
201701,
},
["Kräuterkundiger der Verheerten Inseln"] = {
201702,
},
["Schreiber der Verheerten Inseln"] = {
201703,
},
["Juwelenschleifer der Verheerten Inseln"] = {
201704,
},
["Lederverarbeiter der Verheerten Inseln"] = {
201705,
},
["Minenarbeiter der Verheerten Inseln"] = {
201706,
},
["Kürschner der Verheerten Inseln"] = {
201707,
},
["Schneider der Verheerten Inseln"] = {
201708,
},
["Archäologie der Verheerten Inseln"] = {
201709,
},
["Koch der Verheerten Inseln"] = {
201710,
},
["Schlüssel zur Akademie"] = {
201711,
201712,
},
["Pilze zu verkaufen"] = {
201713,
},
["Lecker!"] = {
201715,
},
["Platzender Schlamm"] = {
201716,
201949,
201950,
320113,
320115,
334579,
341593,
341595,
343999,
344000,
},
["Manageist von Mondfall beschwören"] = {
201717,
227375,
},
["Tiefgrüne Hüterin heilen"] = {
201718,
},
["Verfluchten Haufen beschwören"] = {
201719,
},
["Ausrüstung für Unterwasserforscher"] = {
201720,
201721,
},
["Giftimmunität"] = {
201723,
},
["Schlachtzugheilung"] = {
201725,
},
["Viridiane Fürsorge"] = {
201726,
},
["Hammer von Khaz'goroth aktiviert"] = {
201727,
},
["Tränen von Elune aktiviert"] = {
201728,
},
["Oh-oh..."] = {
201729,
201751,
},
["Aegis von Aggramar aktiviert"] = {
201730,
},
["Golganneths Gezeitenstein aktiviert"] = {
201731,
},
["Hurrikanruf"] = {
201736,
201954,
},
["Schleppschiffschwimmer"] = {
201741,
231338,
},
["Ritual des Knochenspeiens"] = {
201743,
201744,
},
["Zielfernrohr"] = {
201746,
215274,
},
["Blinde Furcht"] = {
201747,
},
["Ritualschädel"] = {
201748,
},
["Kanalisieren mit Klinge"] = {
201750,
},
["Hypnopilz"] = {
201755,
},
["Wurmstängel"] = {
201757,
},
["Mal der Dunklen Reiter"] = {
201763,
},
["Hirnpilz"] = {
201766,
},
["Grünkappe"] = {
201767,
},
["Knochenjäger"] = {
201768,
},
["Ausladendes Lähmen"] = {
201769,
},
["Die Klinge ergreifen"] = {
201775,
201776,
201777,
201778,
204771,
206357,
206360,
},
["Klinge des Schwarzen Imperiums"] = {
201780,
205774,
285297,
291288,
},
["Pilz!"] = {
201781,
201782,
},
["Eindringlingsalarm!"] = {
201785,
201786,
282974,
},
["Schwerfällige Schläge"] = {
201787,
205003,
232054,
},
["Conversation - Death of the Deacon"] = {
201791,
},
["Aufdeckung von Schreckensadmiralin Eliza"] = {
201794,
},
["Kurzstängelpilz"] = {
201798,
},
["Riesenhutpilz"] = {
201799,
},
["Gesteinpilz"] = {
201800,
},
["Wurmstängelpilz"] = {
201801,
201802,
},
["Schwebfungus"] = {
201803,
},
["Skrogzehennagel"] = {
201804,
202047,
},
["Aromatischer Murlocschleim"] = {
201805,
},
["Perlmuttmuschel"] = {
201806,
},
["Rostige Königinnenfischbrosche"] = {
201807,
},
["Verweste Fischgräte"] = {
201808,
202082,
},
["Miauen der Katze"] = {
201809,
},
["Alptraumnachtkriecher"] = {
201810,
},
["Ertrunkener Distelblattwaldgeist"] = {
201811,
},
["Abgefahrene Seeschnecke"] = {
201812,
202078,
},
["Lachsköder"] = {
201813,
},
["Geschwollenes Murlocei"] = {
201814,
},
["Frostwurm"] = {
201815,
},
["Elchhornhaken"] = {
201816,
},
["Silberschuppenelritze"] = {
201817,
},
["Uralter Vrykulring"] = {
201818,
},
["Glitschige Drachenschuppe"] = {
201819,
},
["Verzauberter Köder"] = {
201820,
},
["Schlummernden Murloc ohrfeigen"] = {
201821,
},
["Dämonenunrat"] = {
201822,
},
["Axtfischköder"] = {
201823,
},
["Betäubter wütender Hai"] = {
201824,
},
["Verwester Walspeck"] = {
201825,
},
["Zurückwerfen"] = {
201826,
221474,
228539,
240138,
241501,
241504,
241515,
241516,
241517,
},
["Verzauberte Axt"] = {
201827,
},
["Verfluchte Dunkelklinge"] = {
201830,
},
["Phantomsense"] = {
201831,
201833,
201947,
201984,
224724,
},
["Dunkler Zorn"] = {
201834,
202074,
},
["Fluch der Verstoßung"] = {
201839,
201842,
225568,
},
["Taschenskelett"] = {
201840,
201843,
},
["Schnelle Ausbrütung"] = {
201844,
},
["Spawn Fake Artifact"] = {
201849,
},
["Käfersprühen"] = {
201854,
201857,
204482,
},
["Demon Lord Despawn"] = {
201855,
},
["Blutsegelbombardement"] = {
201856,
201860,
201871,
201906,
201907,
201908,
},
["Teleportationportal Bild"] = {
201859,
},
["Ruf des Schwarms"] = {
201863,
201866,
201868,
438249,
438801,
},
["Verfluchter Geist"] = {
201870,
215840,
409465,
},
["In Schwung kommen"] = {
201874,
201876,
},
["Angeln von verfluchten Königinnenfischen"] = {
201880,
201921,
201927,
},
["Angeln von Mooskiemenbarschen"] = {
201881,
201922,
201928,
},
["Angeln von Hochberglachsen"] = {
201882,
201923,
201929,
},
["Angeln von Sturmrochen"] = {
201883,
201924,
201930,
},
["Angeln von Runenschuppenkois"] = {
201884,
201925,
201931,
},
["Angeln von schwarzen Barrakudas"] = {
201887,
201926,
201932,
},
["Schattenköderstatus"] = {
201888,
},
["Algensporen"] = {
201890,
201895,
},
["Unterströmung"] = {
201891,
216426,
216438,
382194,
383235,
},
["Brackwasser"] = {
201893,
},
["Feral Kin - NYI"] = {
201894,
},
["Ruf der Tiefe"] = {
201896,
266494,
270183,
270184,
270185,
270186,
270187,
270483,
270484,
271028,
278313,
290183,
369605,
},
["Cosmetic - Artifact Soul Attack"] = {
201899,
},
["Heiße Hand"] = {
201900,
215785,
},
["Versengender Schuss"] = {
201902,
203948,
220080,
220086,
220088,
383670,
383671,
393974,
},
["Quetsch!"] = {
201903,
299182,
432474,
432480,
444349,
1251018,
},
["Dunkler Entzug"] = {
201904,
202747,
245442,
},
["Dark Drain 2"] = {
201905,
},
["Totemic Warrior - NYI"] = {
201911,
},
["Conversation - Death to Zakajz"] = {
201917,
},
["Basiliskenheiler"] = {
201936,
},
["Basiliskenfleisch"] = {
201937,
},
["Brüllen des Beschützers"] = {
201939,
201940,
},
["Spawn Saboteur Visual"] = {
201942,
},
["Mehr Glück beim nächsten Mal"] = {
201943,
},
["Blutangeln"] = {
201945,
},
["Ködermeister"] = {
201946,
},
["Weg der Flunder"] = {
201952,
216425,
},
["Frischer Fleischhaufen"] = {
201958,
},
["Flintlockes Kopfkanonenprototyp"] = {
201963,
},
["Reaktivierung"] = {
201976,
397702,
},
["Kopfkanonenschutzbrille"] = {
201979,
},
["Schleimgefüllter Krug"] = {
201980,
201999,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Leichenhafte Blässe"] = {
201995,
213726,
},
["Beobachter rufen"] = {
201996,
},
["Gabe der Verfluchten"] = {
201997,
201998,
},
["Festerface Aggro VO"] = {
202000,
},
["Besudelte Hände"] = {
202001,
},
["Spinnenbaukasten"] = {
202008,
202009,
202010,
},
["Cosmetic - Holy Wards"] = {
202014,
202015,
},
["Raubtier"] = {
202021,
260257,
421693,
422137,
430664,
449864,
},
["Großes Glas mit Spinnen"] = {
202027,
},
["Send Event & Cancel Aura"] = {
202029,
},
["Angelfertigkeit"] = {
202030,
456078,
1258847,
1258989,
1269417,
1290196,
},
["Säbelzahn"] = {
202031,
391722,
},
["Reißwunden"] = {
202032,
1265044,
},
["Gesundheit auf 10% festsetzen"] = {
202035,
1224715,
},
["Szenario der Hallen der Tapferkeit - Gespräch beginnen"] = {
202036,
},
["Folianten zerstören"] = {
202038,
295970,
},
["Die Schreckensklingen"] = {
202040,
202049,
202182,
202183,
224571,
224582,
232684,
343142,
343143,
343145,
},
["Beschützer des Rudels"] = {
202043,
378986,
378987,
395336,
400202,
400204,
},
["Priesterboten beschwören"] = {
202051,
226409,
226412,
},
["Cosmetic - Holy Precast and Holy Flash Cast"] = {
202053,
},
["Segen der Murlocs"] = {
202056,
},
["Elunes Führung"] = {
202060,
273609,
393991,
},
["Knochenwaffe"] = {
202061,
255265,
},
["Legionsportal zerstören"] = {
202064,
221472,
224094,
224095,
224096,
233170,
243550,
},
["Segen der Distelblatt"] = {
202067,
},
["Tiefe Fleischwunden"] = {
202070,
},
["Knochiger Schlag"] = {
202071,
208139,
},
["Schienbeinknochen"] = {
202072,
208140,
},
["Rasendes Zerfleischen"] = {
202076,
202085,
},
["Verkleidung"] = {
202080,
},
["Brackwasserbeschuss"] = {
202088,
202098,
},
["Druide von Lorlathil"] = {
202091,
},
["Verkleidung02"] = {
202096,
},
["Fische fallenlassen"] = {
202099,
},
["Mikrogebräu"] = {
202107,
},
["Faol in Tirisfal beschwören"] = {
202109,
202112,
},
["Dämonisches Zerfetzen"] = {
202111,
202114,
202610,
216950,
},
["Mephistos 1"] = {
202116,
},
["Mephistos 2"] = {
202117,
},
["Mephistos 3"] = {
202118,
},
["Bastillax 4"] = {
202119,
},
["Aufladung für Hypnosewolke"] = {
202121,
},
["Heißer Trub"] = {
202126,
202127,
202274,
410346,
410364,
},
["Seele abtrennen"] = {
202128,
202177,
232706,
},
["Verkleidungsdrog"] = {
202129,
},
["Unersättliche Fliege"] = {
202130,
202132,
},
["Unersättliches Fliegenfischen"] = {
202131,
},
["Erschreckende Metamorphose"] = {
202135,
220841,
},
["Zeichen der Stille"] = {
202137,
204490,
207682,
208709,
320417,
389809,
},
["Zeichen der Ketten"] = {
202138,
204834,
204843,
207665,
208673,
208674,
389807,
1214200,
1223592,
1223599,
1223621,
1223624,
1223637,
1223639,
1240890,
1240891,
1240897,
1240900,
1241210,
1245529,
},
["Zeichen des Elends"] = {
202140,
207684,
207685,
208714,
389813,
1223443,
1223451,
1223452,
1225303,
},
["Eiszapfen schmelzen"] = {
202141,
},
["Trigger: Mal'kess Killed"] = {
202144,
},
["Empty Energy [DNT]"] = {
202146,
205270,
205283,
247142,
347774,
},
["Anmut der Nachtgeborenen"] = {
202148,
},
["Doug Test - Frontal Cone AOE Blizzard"] = {
202150,
},
["Beschwören: Brandolf zu Jarl"] = {
202151,
},
["Gespräch nach Sieg über Hymdall"] = {
202152,
},
["Odyn VO - Jagdgründeintro"] = {
202153,
},
["Ätzend"] = {
202158,
300954,
1289611,
},
["Odyn VO - Fenryr & Hymdall Defeated"] = {
202159,
},
["Schaden abwenden"] = {
202162,
},
["Riesenschritte"] = {
202163,
202164,
},
["Bevorstehender Sieg"] = {
202166,
202168,
283429,
296920,
458055,
1217880,
1235382,
},
["Legion Invasion (Small) Criteria Spell"] = {
202170,
},
["Cancel Legion Invasion (Small) Criteria Spell"] = {
202172,
},
["Goliaths Fluch"] = {
202173,
202323,
},
["Reset Invasion Quests (Small)"] = {
202176,
},
["Apokalyptisches Spalten"] = {
202179,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Riesenbrecherspeer"] = {
202187,
202189,
202190,
202191,
202194,
202201,
202259,
203117,
},
["Totem der Resonanz"] = {
202188,
202192,
262417,
262419,
},
["Geführte Meditation"] = {
202200,
202248,
},
["Basilisken beschwören (Jäger)"] = {
202203,
},
["Schreckensbombardement"] = {
202210,
202211,
202215,
},
["Cosmetic - Purple Cat Mark State (5.00)"] = {
202212,
},
["Players Cast VO Spell"] = {
202213,
},
["Himmel"] = {
202216,
207069,
280528,
281433,
},
["Mandibelschlag"] = {
202217,
221380,
258222,
315947,
450718,
},
["Kill Credit: Toryl Found (Threat List)"] = {
202219,
},
["Verwandlung von Toryl"] = {
202221,
202865,
},
["Umschlingende Klauen"] = {
202226,
},
["Kill Credit: Toryl Found (Aura Threat List)"] = {
202234,
},
["Preisgekrönte Rennschnecke"] = {
202241,
},
["Giftbiss"] = {
202245,
367652,
368155,
432125,
458311,
459565,
1265527,
},
["Conversation - Returned With Artifact"] = {
202250,
},
["Zorn des Riesentöters"] = {
202258,
},
["Warpdolch"] = {
202260,
},
["Sternenstaubspur"] = {
202263,
},
["Ekliger Glibber"] = {
202266,
},
["Flammender Atem"] = {
202272,
},
["Holy Wrath <NYI>"] = {
202275,
},
["Calders Aura entfernen"] = {
202276,
},
["Irrlichtspur"] = {
202279,
},
["Eynar beschwören"] = {
202281,
202549,
},
["Eynars Aura entfernen"] = {
202282,
},
["Conversation - Revil Intro"] = {
202283,
},
["Metkrug"] = {
202284,
202285,
202287,
202298,
},
["Braumeisterstabhülle, passiv"] = {
202286,
},
["Erneuerte Wut"] = {
202288,
202289,
},
["Unerschrocken"] = {
202297,
222040,
352954,
352955,
352956,
352957,
352958,
},
["Messerscharfe Federn"] = {
202302,
},
["Schleichendes Gemetzel"] = {
202306,
202309,
227585,
},
["Gefangener der Legion"] = {
202308,
},
["Hyperschockmatik Ultima Mark III"] = {
202310,
},
["Schildzerstörung"] = {
202312,
},
["Eisfontäne"] = {
202313,
},
["Schlachteifer"] = {
202316,
316045,
},
["Ausgehext"] = {
202318,
},
["Teleport: Ordenshalle der Priester"] = {
202324,
},
["Millhaus' Amüsement"] = {
202329,
},
["Larry Test"] = {
202334,
202336,
235545,
},
["Fass aufmachen"] = {
202335,
202346,
},
["Vergrabene Stacheln"] = {
202337,
},
["Sternenlord"] = {
202345,
279709,
},
["Sterneneruption"] = {
202347,
212463,
366653,
1223418,
1223420,
},
["Kochexperiment - Magere Haxe"] = {
202349,
},
["Natures Balance - NYI"] = {
202356,
},
["Kristalline Qual"] = {
202358,
},
["Astrale Vereinigung"] = {
202359,
400636,
450598,
450599,
},
["Segen der Urtume"] = {
202360,
206492,
206498,
},
["Hastig ausgehobenes Grab"] = {
202363,
},
["Odyns Segen abbrechen"] = {
202366,
225585,
},
["Tritt des mächtigen Ochsen"] = {
202370,
202372,
227996,
361618,
397248,
397249,
397250,
},
["Schurken beschwören"] = {
202373,
202374,
202375,
202376,
202377,
202378,
202379,
202380,
397586,
397587,
},
["Die dunkle Seite des Mondes"] = {
202384,
213062,
213063,
227688,
227689,
227690,
227691,
227692,
234668,
239306,
239307,
},
["Ich bin Sheilun, Stab der Nebel"] = {
202385,
},
["Blaue Stunde"] = {
202386,
310741,
},
["Feuer des Kreuzfahrers"] = {
202390,
},
["Fesseln zerstören"] = {
202391,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Brandolfs Inspiration"] = {
202393,
},
["Kochexperiment - Wildvogelei"] = {
202395,
},
["Kochexperiment - Große Wildrippchen"] = {
202396,
},
["Kochexperiment - Fettiges Bärensteak"] = {
202397,
},
["Kochexperiment - Leyblut"] = {
202398,
},
["Kochexperiment - Verfluchter Königinnenfisch"] = {
202399,
},
["Kochexperiment - Mooskiemenbarsch"] = {
202400,
},
["Kochexperiment - Hochberglachs"] = {
202401,
},
["Kochexperiment - Sturmrochen"] = {
202402,
},
["Kochexperiment - Runenschuppenkoi"] = {
202403,
},
["Kochexperiment - Schwarzer Barrakuda"] = {
202404,
},
["Kochexperiment - Speckstreifen"] = {
202405,
},
["Zum Dämmernden Riff reisen"] = {
202407,
},
["Arzneitee"] = {
202415,
},
["Orden formieren"] = {
202418,
},
["Verpuppung"] = {
202424,
},
["Krieger der Elune"] = {
202425,
},
["Sonnenstich"] = {
202426,
},
["Mod Scale 150%"] = {
202427,
},
["Magie aushebeln"] = {
202428,
353502,
353503,
},
["Katarine zu Brandolf"] = {
202429,
},
["Gleichgewicht der Natur"] = {
202430,
279649,
279652,
},
["Popcorn essen"] = {
202432,
},
["Sternensense"] = {
202433,
},
["Sheilun, Stab der Nebel aufnehmen"] = {
202435,
202436,
202437,
202438,
},
["Bindung der Sashj'tar"] = {
202450,
},
["Bindung der Sashj'tar zerstört"] = {
202452,
},
["Splash FX"] = {
202456,
},
["Einberufung des Priesterordens"] = {
202457,
},
["Fjolrik zu Brandolf"] = {
202459,
},
["Abgewendetes Schicksal"] = {
202460,
202468,
216913,
216915,
},
["Verfluchte Schneide"] = {
202463,
},
["Lichterloh"] = {
202466,
},
["Laith Spawn Effect"] = {
202467,
},
["Criteria - Complete Criteria Dummy"] = {
202469,
},
["Besudelte Essenz"] = {
202470,
202472,
228051,
228052,
232679,
232681,
240728,
242081,
},
["Teleport zu Solsten"] = {
202471,
202479,
},
["Tollwütig"] = {
202476,
204581,
204582,
256085,
},
["Maskerade"] = {
202477,
211086,
211135,
213213,
230370,
232767,
232951,
232967,
232968,
1298957,
},
["Flug nach Uldum"] = {
202478,
},
["Flug in die Wüste"] = {
202481,
},
["Blasenbildender Schlamm"] = {
202483,
202485,
202487,
},
["Telemantischer Signalgeber"] = {
202488,
202489,
202581,
222981,
223069,
223077,
230914,
230915,
230916,
298713,
},
["Leichnam verzehren"] = {
202490,
},
["Teleport: Nach Einberufung des Ordens"] = {
202491,
},
["Heilung der Ahnen"] = {
202495,
},
["Revil überzeugt"] = {
202502,
204809,
},
["Revil besiegt"] = {
202503,
202504,
204810,
204811,
},
["Klingentänzer"] = {
202507,
},
["Die Ernte"] = {
202509,
202511,
391760,
},
["Nomi beschwören"] = {
202510,
},
["Schleimigen Käfer beschwören"] = {
202513,
202526,
},
["Tribut des Schicksals"] = {
202514,
},
["Wegschicken"] = {
202515,
},
["Glücklicher Treffer"] = {
202521,
},
["Revolverheld"] = {
202522,
},
["Erfrischender Windhauch"] = {
202523,
353508,
353509,
353557,
},
["Gabe der Schatten"] = {
202533,
202534,
202536,
},
["Orden formiert"] = {
202537,
},
["Champion: Vanessa van Cleef"] = {
202538,
},
["Toryl Random Lines Trigger"] = {
202546,
},
["Toryl Random Lines Event"] = {
202547,
},
["Verband anlegen"] = {
202550,
261622,
},
["Entzug der Sashj'tar"] = {
202551,
},
["Schatzkarte"] = {
202554,
277457,
277460,
277506,
277513,
286788,
286792,
286793,
286794,
286795,
286796,
286797,
286798,
286830,
291150,
},
["Zwiesprache mit der Natur"] = {
202556,
},
["Dunkle Wasser Credit"] = {
202558,
},
["Rache ist süß"] = {
202560,
},
["Keine Kapitulation"] = {
202561,
279996,
},
["Leiche erschaffen"] = {
202564,
202565,
},
["Blutrache"] = {
202572,
},
["Blutrache: Rache"] = {
202573,
},
["Blutrache: Zähne zusammenbeißen"] = {
202574,
},
["Kuppel des Nebels"] = {
202577,
205655,
},
["Gebräu des Meereswandelns trinken"] = {
202578,
},
["Kochexperiment - Gedörrte Makrelenstreifen"] = {
202580,
},
["Forgalashs Schiffsbug ziehen"] = {
202582,
},
["Beschwören: Forgalashs Schiffsbug"] = {
202584,
},
["Drachenschuppenrüstung"] = {
202589,
},
["Tödliche Combo"] = {
202593,
262029,
262144,
339386,
401308,
401309,
},
["Odem der Teufelsflamme"] = {
202598,
},
["Teleport: Zentrum"] = {
202605,
224236,
232241,
263029,
},
["Kraftvoller Äther"] = {
202611,
},
["Bauplan: Reaves-Modul"] = {
202616,
},
["[DND]Boost 2.0 - Target Dummy NPC Pointer"] = {
202617,
},
["Second Sight: Conversation"] = {
202620,
},
["Käfig des Wärters"] = {
202621,
},
["Gefangennahme"] = {
202622,
202625,
363886,
},
["Into The Heavens - Abandon"] = {
202629,
202632,
},
["Into the Heavens  - Abandon"] = {
202630,
},
["Erschreckt!"] = {
202637,
1233788,
},
["Ohn'ahra beschwören"] = {
202640,
},
["Credit - Karazhan Portal"] = {
202641,
},
["Oculeth Talking Head 08"] = {
202643,
},
["Zum Frostthron teleportieren"] = {
202645,
205923,
},
["Prototype Pump-Action Bandage Gun - Heal Effect"] = {
202647,
},
["Prototype Pump-Action Bandage Gun - Version 1"] = {
202649,
},
["Schattenschwung"] = {
202650,
202677,
202682,
202694,
234440,
234441,
234920,
234922,
238315,
257317,
443837,
},
["Prototype Pump-Action Bandage Gun - Version 2"] = {
202651,
},
["Kuss des Vampyrs"] = {
202652,
202676,
202766,
215206,
},
["Flinte kalibrieren"] = {
202653,
202655,
},
["Prototype Pump-Action Bandage Gun - Version 3"] = {
202657,
},
["Entzug"] = {
202658,
202706,
202707,
202716,
202717,
212568,
214427,
215482,
216433,
216435,
222487,
222488,
244583,
247739,
247742,
248819,
255110,
255111,
255112,
294129,
294162,
308055,
318242,
322065,
326077,
326079,
329085,
330746,
334732,
339460,
339472,
346490,
},
["Blutschwarm"] = {
202659,
202785,
202944,
202947,
203364,
},
["Teleport: Ruinen von Elune'eth"] = {
202664,
},
["Fluch der Schreckensklingen"] = {
202665,
202668,
202669,
208245,
214862,
},
["Leerengottumwandlung"] = {
202678,
},
["Hydrakopf"] = {
202680,
202681,
},
["Entschlossenheit des Helden"] = {
202685,
419265,
},
["Prototyp einer Repetierbandagenflinte - Deckung"] = {
202686,
},
["Finstere Verjüngung"] = {
202691,
},
["Bandagenflintenaura"] = {
202692,
},
["Tak-Taks Drachen beschwören (TO-Szenario)"] = {
202693,
},
["Magiesucher beschwören"] = {
202696,
},
["Spell Seeker Dummy Aura"] = {
202699,
},
["Besudelte Weihe"] = {
202703,
202704,
239008,
239010,
},
["Los der Schreckensklinge"] = {
202710,
202732,
},
["Schicksal der Schreckensklinge"] = {
202712,
202730,
},
["Nähren"] = {
202715,
207715,
207722,
213958,
213959,
216889,
305332,
321235,
322299,
},
["Kill Credit: \"A Desperate Journey\" Final Escort"] = {
202720,
},
["Leuchtender Zustand"] = {
202722,
204258,
},
["Katarine's Trigger"] = {
202723,
},
["Fjolrik's Trigger"] = {
202724,
},
["Stokalfr's Trigger"] = {
202725,
},
["Verrotten und vergehen"] = {
202727,
343713,
},
["Schleichender Tod"] = {
202731,
212610,
264000,
},
["Ein Angebot, das sie nicht ablehnen können"] = {
202734,
202735,
},
["Schleimgebundene Luftblase"] = {
202736,
},
["Segen von An'she"] = {
202739,
445200,
445206,
},
["Spell Seeker Dummy Aura 2"] = {
202741,
},
["Auf dem Drachen nach Pandaria reisen"] = {
202742,
224985,
},
["Verfluchte Seelenstärke"] = {
202744,
202745,
},
["Überlebenstaktik"] = {
202746,
202748,
},
["Zauberleiste für 'Dunkler Entzug' beim Leerengott"] = {
202749,
204919,
},
["Federstein"] = {
202750,
},
["Teach Taxi Path to Hunter Lodge"] = {
202752,
},
["Verborgene Klinge"] = {
202753,
202754,
},
["Priesterzauberleiste zuweisen"] = {
202756,
},
["Spell Seeker Dummy Aura 3"] = {
202759,
},
["Spell Seeker Dummy Aura 4"] = {
202760,
},
["Pesthauch der Banshee"] = {
202761,
202762,
357595,
358090,
358126,
358135,
359180,
},
["Stokalfrs Schrei"] = {
202764,
},
["Vollmond"] = {
202771,
274283,
373258,
1283447,
1283448,
1327569,
},
["Essenz der Blutprinzessin"] = {
202779,
202781,
202810,
232617,
},
["Laserstrahlziel beschwören"] = {
202780,
},
["Basiliskenharnisch"] = {
202786,
},
["Neumondüberschreibung"] = {
202787,
274295,
373256,
},
["Halbmondüberschreibung"] = {
202788,
274297,
373259,
},
["Vollmondüberschreibung"] = {
202789,
},
["Sprunghiebe"] = {
202790,
390772,
},
["Aufladungseffekt von 'Sprunghiebe'"] = {
202794,
},
["Blutprinzessin - Kontrolliert meine Gedanken"] = {
202798,
},
["Brulzerkönig"] = {
202806,
},
["Gorelix spricht"] = {
202807,
202884,
203301,
203302,
},
["Urvitalität"] = {
202808,
202812,
},
["Der Knatzelfiddler"] = {
202811,
202813,
},
["Tiefe Verjüngung"] = {
202814,
},
["Agent: Lilian Voss"] = {
202815,
},
["Kaulquappen befreien"] = {
202816,
},
["Gier"] = {
202820,
202822,
202823,
202824,
206356,
220050,
284940,
284943,
345595,
},
["Regelmäßiges Eliteportal"] = {
202827,
},
["Summon Tak-Tak's Kite (FROM Scenario)"] = {
202828,
},
["Aufwärmen von Szenario: Apokalypse"] = {
202830,
},
["Auf dem Drachen zur Schildkröte reisen"] = {
202831,
},
["Tiefe Schatten"] = {
202832,
228668,
},
["Kann Ritualzauber wirken"] = {
202835,
204544,
},
["Samtiger Kadavernet"] = {
202836,
202838,
},
["Stellagosas Atem"] = {
202840,
202841,
202845,
},
["Schnelles Anregen"] = {
202842,
202890,
},
["Blut für Blut"] = {
202846,
233411,
356450,
356456,
},
["Impuls des Netherdrachen"] = {
202847,
},
["Donnerbüchse"] = {
202848,
202895,
202897,
},
["Schießschuhprototypen"] = {
202851,
},
["Seidengewebter Verband"] = {
202853,
202855,
202857,
},
["Seidengewebte Schiene"] = {
202854,
202856,
202858,
},
["Niederen Dämon beschwören"] = {
202860,
224475,
233304,
},
["Teufelsbrenner"] = {
202861,
},
["Wintereinbruch"] = {
202864,
},
["Xavius Intro Conversation"] = {
202867,
},
["Zornsplitter beschwören"] = {
202868,
204769,
},
["Leysog"] = {
202874,
202879,
1285923,
1285925,
},
["Priesterritualereignis"] = {
202881,
},
["Boss 1 Death Conversation"] = {
202882,
},
["Boss 2 Death Conversation"] = {
202883,
},
["Dämonensprache"] = {
202885,
},
["Bollwerk des Sturmbrechers"] = {
202889,
202891,
},
["Yang's Test Spell 01"] = {
202892,
},
["Uriahs Segen"] = {
202898,
202899,
},
["Navarroggs Führung"] = {
202904,
202905,
},
["Gnade des Schicksals"] = {
202907,
},
["Läuterung der Flussmähnen"] = {
202908,
202909,
},
["Teufelsmörser"] = {
202913,
202920,
229595,
229597,
254400,
},
["Spinnengift"] = {
202914,
202933,
233022,
356727,
},
["Licht der Sonne"] = {
202918,
},
["Flachping rasieren"] = {
202921,
},
["Gemetzel"] = {
202922,
244106,
244122,
329875,
329906,
356924,
356925,
458752,
459269,
459283,
},
["Gesprächsstarter"] = {
202923,
202938,
1265905,
},
["Xavius-Vorzauber"] = {
202924,
},
["Gedämpft"] = {
202925,
202981,
},
["AI Cast - Player Cast - Shaving Lowping"] = {
202926,
},
["Zufälliger Teufelsschlag"] = {
202927,
},
["Bauplan kopieren"] = {
202929,
},
["AI Cast - Player Cast - Copy Head"] = {
202930,
},
["Gespräch: Wilderer 01"] = {
202931,
},
["Harpune der Sashj'tar tragen"] = {
202932,
},
["World Generic NPC Area Trigger - Player-Triggered - General Trigger 1 to Self - 120s Personal C/D"] = {
202935,
},
["Niedere Dämonen beschwören"] = {
202936,
224480,
233305,
},
["Mondsucht"] = {
202937,
},
["Gespräch: Wilderer 02"] = {
202939,
},
["Mond und Sterne"] = {
202940,
202941,
233750,
233756,
234084,
},
["Sternenmacht"] = {
202942,
},
["Zornsplitter geben"] = {
202943,
},
["Kill Credit: Priest Promoted"] = {
202945,
},
["Ihre Zahl ist Legion: Teufelsexplosion des Stabilisators"] = {
202948,
},
["Ihre Zahl ist Legion: Teufelsexplosion des Seelenernters"] = {
202951,
},
["Fell Emerge FX"] = {
202952,
},
["Murlocsklaven beschwören"] = {
202954,
219344,
221398,
},
["Verseuchter Atem"] = {
202968,
202977,
202978,
204163,
332646,
},
["Machtbombe"] = {
202974,
202975,
},
["Wyrmzunge beschwören"] = {
202979,
202983,
202984,
205772,
205819,
205823,
205824,
205825,
},
["Rohedelstein"] = {
202980,
203005,
242152,
},
["Faols Lebensgriff"] = {
202982,
},
["Gespräch: Wilderer 03"] = {
202985,
},
["Gespräch: Wilderer 04"] = {
202986,
},
["Gespräch: Wilderer 05"] = {
202987,
},
["Gespräch: Wilderer 06"] = {
202988,
},
["Mo'arg beschwören"] = {
202989,
202994,
},
["Gespräch: Wilderer 07"] = {
202990,
},
["Gespräch: Wilderer 08"] = {
202991,
},
["Hippogryph Drop Dummy"] = {
202992,
},
["Cosmetic - Chains v2 (Left Hand --> Right Foot)"] = {
202993,
},
["Goldrinns Macht"] = {
202996,
394046,
},
["Arkane Ausrottung"] = {
202998,
210025,
},
["BlizzCon 15: Eye Beam for Gary"] = {
202999,
},
["Goldrinns Reißzahn"] = {
203001,
394047,
},
["Geist von Goldrinn"] = {
203002,
204628,
},
["Hippogryphen beschwören"] = {
203004,
229743,
279480,
285745,
311750,
337767,
},
["Trümmer fallen 01"] = {
203006,
},
["Finstere Welt"] = {
203007,
},
["Kaulquappenrettung"] = {
203008,
203009,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Arkane Abtrennung"] = {
203011,
210026,
390305,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 2 - Start Conversation"] = {
203015,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 3 - Start Conversation"] = {
203016,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 4 - Start Conversation"] = {
203017,
},
["Berührung des Mondes"] = {
203018,
213672,
},
["Spross des Nachthimmels"] = {
203019,
},
["Balliste der Sashj'tar abfeuern"] = {
203021,
},
["Blade Dancer Spawn (B)"] = {
203022,
},
["Rohedelsteine"] = {
203023,
},
["Verderbter Atem"] = {
203028,
204767,
228564,
228565,
228566,
232418,
},
["Befreiung des Markgrafen"] = {
203030,
},
["Reverse Cast Ride Seat 1 Custom"] = {
203031,
},
["Ride Vehicle Custom"] = {
203032,
},
["Reithippogryphen beschwören"] = {
203034,
219844,
222257,
222258,
222259,
222260,
},
["Gefallene Vrykul"] = {
203038,
},
["Erdteleport"] = {
203039,
},
["Kristall schleudern"] = {
203041,
},
["Boost 2.0 - Imp Spawn Point Effect"] = {
203042,
},
["Stokalfr zu Brandolf"] = {
203043,
},
["Befallener Boden"] = {
203044,
203045,
203078,
203537,
204377,
204476,
221803,
221804,
},
["Geschützturm platzieren"] = {
203046,
203183,
203184,
203185,
203187,
203188,
},
["Ping Slaves for Escape"] = {
203047,
},
["Schattenblitze"] = {
203049,
},
["Fragmente zerstören"] = {
203051,
},
["Plunder"] = {
203053,
1223513,
},
["Archäologiefalle - Hochbergtauren"] = {
203082,
238528,
},
["Mal von Ysondre"] = {
203083,
203102,
},
["Mal von Smariss"] = {
203084,
203125,
224625,
},
["Mal von Taerar"] = {
203085,
203121,
224627,
},
["Mal von Lethon"] = {
203086,
203124,
224626,
},
["Machtdetonation"] = {
203087,
},
["Boost 2.0 - General Aura"] = {
203089,
},
["Auffächernder Schuss"] = {
203092,
},
["Persönliche Geschütztürme verschwinden lassen"] = {
203093,
},
["Zürnenden Taurengeist beschwören"] = {
203094,
238299,
},
["Archäologiefalle - Hochgeborene"] = {
203098,
238530,
},
["Zornigen Hochgeborenengeist beschwören"] = {
203099,
},
["Archäologiefalle - Dämonen"] = {
203100,
238531,
},
["Wyrmzungensammler herbeirufen"] = {
203101,
},
["Zum Beschwörungsstein beamen"] = {
203103,
},
["Phiole werfen"] = {
203104,
211994,
292446,
306959,
473642,
473644,
473647,
1224411,
1224412,
1224548,
1226530,
},
["Leystationsstrahl niedrig"] = {
203106,
},
["Kristallines Spalten"] = {
203107,
},
["Schattenverwundung"] = {
203108,
203109,
228252,
430177,
},
["Schlummernder Alptraum"] = {
203110,
210034,
},
["Häuptling erschaffen"] = {
203111,
},
["Larry Test Polymorph Morag Brute"] = {
203113,
281383,
},
["Zwielichtwirbel"] = {
203114,
203115,
448101,
448103,
448104,
},
["Bluttrauma"] = {
203116,
},
["Zwielichtschneide"] = {
203118,
203119,
},
["Hochrangige Ziele"] = {
203120,
260912,
},
["Häuptling entfernen"] = {
203122,
},
["Convo Aggro Line"] = {
203127,
},
["Volltreffermeisterschaft"] = {
203129,
203132,
},
["Aufs Geratewohl"] = {
203133,
203135,
466544,
466545,
466546,
469369,
1221299,
1225930,
},
["Convo Ability Callout 01"] = {
203134,
},
["Convo MC 01"] = {
203136,
},
["Convo MC 02"] = {
203137,
},
["Convo Death"] = {
203138,
},
["Entziehender Riss"] = {
203146,
},
["Instabiles Mana"] = {
203148,
203439,
220871,
220872,
220875,
227502,
},
["Tierinstinkte"] = {
203149,
204315,
232646,
},
["Treueeid ablegen"] = {
203156,
203240,
},
["Kristallstrahl"] = {
203158,
},
["Leiter zerschmettern"] = {
203159,
},
["Kristallleiter"] = {
203162,
},
["Fasst, Fledermäuse!"] = {
203163,
},
["Fixiert!"] = {
203164,
445215,
},
["Dämonenjäger beschwören"] = {
203165,
203167,
203169,
203170,
},
["Todeskette"] = {
203173,
203174,
203203,
},
["Erliegen"] = {
203175,
396071,
},
["Beschleunigende Explosion"] = {
203176,
},
["Heftige Rückwirkungen"] = {
203177,
},
["Cancel/Complete Scene - Margrave's Release"] = {
203181,
},
["Kanalisierungsaura für Geschützturm"] = {
203193,
},
["Dreispaltung"] = {
203195,
},
["Zornhiebe"] = {
203197,
203199,
},
["Kaltwasserschuss"] = {
203200,
},
["Meister der Wildnis"] = {
203205,
},
["Torsicht"] = {
203211,
203220,
203221,
203222,
203223,
},
["Hin und weg"] = {
203213,
203214,
457034,
},
["Cosmetic - Earth Channel (ReadyUnarmed w/World effects)"] = {
203216,
},
["In Eis eingeschlossen"] = {
203218,
213621,
213622,
},
["Ausbrechen"] = {
203219,
388558,
},
["Frische Wunde"] = {
203224,
},
["Drachenhaut"] = {
203225,
},
["Intoleranz"] = {
203227,
},
["Licht des Ausgucks"] = {
203229,
},
["Gigantensprünge"] = {
203230,
},
["Reflect Generates Rage Proc Trigger"] = {
203231,
},
["Jagdrudel"] = {
203235,
},
["Fleisch ernten"] = {
203236,
},
["Enraged Darkshard Spawn Visual"] = {
203237,
},
["Tückische Klauen"] = {
203242,
},
["Blasenleiden"] = {
203251,
},
["Ei-ei-ei"] = {
203253,
},
["Chronosplitter"] = {
203254,
},
["Ei halten"] = {
203255,
},
["Riesiger Schild"] = {
203257,
},
["Conversation - Dreadlord Fight"] = {
203262,
203265,
203417,
203420,
203421,
203422,
203424,
203444,
203446,
203488,
204489,
205514,
},
["Brandbeschleuniger"] = {
203275,
203277,
203278,
272955,
272956,
272957,
453282,
453283,
},
["Pyrokinese"] = {
203283,
},
["On Accept: Testing the Waters"] = {
203287,
},
["Babylisken befreien"] = {
203293,
},
["Harpune abfeuern"] = {
203298,
213118,
282887,
1253023,
1256708,
},
["Harpunentreffer"] = {
203299,
},
["Langboot von Jandvik beschwören"] = {
203305,
},
["Infested Breath - Grid Test Trigger"] = {
203307,
},
["Ein Fisch für Murky"] = {
203308,
203309,
},
["Gierigen Shed-Ling beschwören"] = {
203310,
},
["Wächter von Mondfall"] = {
203314,
},
["Feuer der Gerechtigkeit"] = {
203316,
209785,
},
["Ernte erscheint, puff"] = {
203322,
},
["Keulenkrachen"] = {
203323,
275882,
},
["Wackeln"] = {
203324,
203325,
1249735,
},
["Wachsen und Verspotten 1"] = {
203334,
},
["Diamanteis"] = {
203340,
},
["Springendes Gemüse ergreifen"] = {
203344,
},
["Jandvik Boat: End of Enter Spline"] = {
203345,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Provozierendes Gebrüll"] = {
203348,
},
["Attack and Assail Combat Aura"] = {
203349,
},
["Remove Aura: Attack and Assail"] = {
203350,
},
["Control Panel FX"] = {
203351,
},
["Schattenflammen rufen"] = {
203352,
203353,
},
["Mal des Wächters"] = {
203363,
203390,
},
["Infektiöser Dreck"] = {
203366,
},
["Matronenmutter Malicia beschwören"] = {
203369,
},
["Auraerkennung"] = {
203370,
},
["Baum ergreifen"] = {
203371,
},
["Schatten ausstoßen"] = {
203373,
205412,
215466,
215471,
215475,
223641,
223643,
234217,
234283,
234529,
234875,
243618,
317359,
},
["Anhängerin: Emmarel Schattenwächter"] = {
203376,
},
["Well of Souls FX"] = {
203380,
},
["Chen hält das Fass"] = {
203383,
},
["Schattenbild"] = {
203384,
203385,
203514,
217208,
217209,
217468,
226085,
226089,
310662,
310762,
},
["Chen hält den Stab"] = {
203386,
},
["Helfer beschwören"] = {
203387,
203391,
203426,
203431,
203432,
203434,
203435,
443077,
443078,
},
["Siegel aktivieren"] = {
203389,
},
["Reaktives Harz"] = {
203399,
203406,
203407,
409785,
410063,
410065,
468146,
468152,
},
["Zorn des Adlers"] = {
203413,
203415,
214848,
},
["Cosmetic - Fel Meteor (KMS)"] = {
203425,
},
["Mama Sturmbräu"] = {
203427,
},
["Alchemist Jung"] = {
203428,
},
["Ponshu"] = {
203430,
},
["Labyrinthe"] = {
203433,
203599,
},
["Meryl würgen"] = {
203440,
},
["Hochprozentiger Drog"] = {
203441,
203575,
},
["Mammutmilch"] = {
203443,
},
["Portalwartung"] = {
203448,
},
["Verkleidung herstellen"] = {
203449,
},
["Energiegeladener Elektroschock"] = {
203450,
},
["Blauer Drog"] = {
203451,
},
["Verhärtete Rinde"] = {
203453,
203454,
},
["Congealed Blood Trigger"] = {
203456,
},
["Mal bannen"] = {
203458,
203461,
471499,
},
["Infernaler Wille"] = {
203463,
},
["Spell Seeker Portal Area Trigger Summon"] = {
203464,
},
["Endlose Jagd"] = {
203467,
},
["Flüchtiger Blick"] = {
203468,
354489,
354610,
},
["Congealed Blood Destruct Trigger"] = {
203469,
},
["Congealed Blood Destruct Effect"] = {
203471,
},
["Trinkgefährten beschwören"] = {
203472,
},
["Summon Portal Bunny"] = {
203473,
},
["Meldir"] = {
203474,
},
["Schlüssel eingesammelt"] = {
203475,
},
["Ash'alah Kill Credit"] = {
203476,
},
["Tyrande beschwören"] = {
203477,
},
["Schlüsselstein beschwören"] = {
203481,
},
["Mission Control FX"] = {
203483,
},
["DrogLeicht"] = {
203491,
},
["Meeresriesen ermächtigen"] = {
203492,
},
["Kill Credit: Primal Payback"] = {
203496,
},
["Krug Drog"] = {
203501,
},
["Ping Communication Orb"] = {
203502,
203503,
},
["Aegira beschwören"] = {
203504,
},
["Einschlag wechseln"] = {
203506,
},
["Saures Sturmgebräu"] = {
203507,
},
["Mildes Sturmgebräu"] = {
203508,
},
["Loderndes Sturmgebräu"] = {
203510,
},
["Tückische Früchte"] = {
203511,
},
["Dämonischer Schutz"] = {
203513,
278386,
320381,
320382,
1227146,
1227161,
1277736,
},
["Loderndes Sturmgebräu probieren"] = {
203517,
},
["Mildes Sturmgebräu probieren"] = {
203521,
},
["Saures Sturmgebräu probieren"] = {
203522,
},
["Neltharions Zorn"] = {
203524,
203526,
214872,
1223268,
1223269,
},
["Spielzeugumwandlung wiederverwenden"] = {
203531,
203532,
},
["Zierde des schwarzen Eises"] = {
203533,
},
["Alptraumsphäre"] = {
203540,
},
["Wütende Arkanexplosion"] = {
203542,
},
["Champions: Fahrzeug beschwören (Überlebensjäger)"] = {
203544,
},
["Champions: Fahrzeug beschwören (Schamane)"] = {
203547,
},
["Flusswelle"] = {
203548,
203549,
},
["Blinder Jähzorn"] = {
203550,
},
["Vorbereitet"] = {
203551,
203650,
},
["Das Herz des Schwarms"] = {
203552,
203561,
203635,
203636,
203647,
204545,
364152,
364155,
},
["Fokussiertes Wachstum"] = {
203553,
203554,
347621,
351236,
},
["Dämonenklingen"] = {
203555,
203796,
290272,
},
["Glevenmeister"] = {
203556,
213405,
389763,
},
["Geschärfter Reißzahn"] = {
203566,
},
["Schuppe des Erdwächters"] = {
203567,
203568,
205340,
208562,
208571,
},
["Cosmetic - Frosty Circle (Small)"] = {
203570,
},
["Manafokussierer verschwinden lassen"] = {
203572,
},
["Vergiftete Äpfel"] = {
203573,
},
["Drachenschuppen"] = {
203576,
203581,
},
["Mein geliebtes Monster"] = {
203577,
},
["Champions: Fahrzeug beschwören (Himmelshorn, in der Luft)"] = {
203598,
},
["Feuerbrandschlag"] = {
203603,
203609,
},
["Credit - Speak to Meryl"] = {
203604,
},
["Fechten"] = {
203605,
},
["Conversation - Formation Intro"] = {
203606,
204503,
},
["Schlackenschlag"] = {
203607,
203608,
},
["Cosmetic - Fel Explosion"] = {
203612,
240894,
},
["Reaves-Blasen"] = {
203614,
},
["Sengende Schattenflamme"] = {
203615,
},
["Lady S'theno beschwören"] = {
203616,
},
["Schattenflammenbrand"] = {
203617,
470225,
},
["Chaotische Energie"] = {
203618,
203619,
203622,
205048,
205049,
205050,
214829,
214831,
234107,
236482,
236551,
239339,
239340,
324989,
324990,
324991,
324998,
},
["Geübtes Spalten"] = {
203621,
},
["Rasche Frühlingsreife"] = {
203624,
428937,
},
["Schattenschlackenexplosion"] = {
203625,
203626,
},
["Shaman Puzzle Level 01 Complete"] = {
203627,
},
["Shaman Puzzle Level 02 Complete"] = {
203628,
},
["Shaman Puzzle Level 03 Complete"] = {
203629,
},
["Shaman Puzzle Level 04 Complete"] = {
203630,
},
["Shaman Puzzle Level 05 Complete"] = {
203631,
},
["Dienerin: Lady S'theno"] = {
203633,
203663,
},
["Schrei des Raptors"] = {
203638,
203640,
},
["Arkan"] = {
203642,
219834,
226028,
226029,
226030,
1239154,
},
["Elitärer Elementiumsiegelring"] = {
203657,
},
["Champions: Fahrzeug beschwören (Krieger)"] = {
203658,
},
["Start Interrogation Scene"] = {
203660,
},
["Nachtgeborenen anlocken"] = {
203662,
},
["In Fetzen reißen"] = {
203666,
215920,
},
["Alptraumblüte"] = {
203667,
203672,
203686,
203687,
203690,
205278,
205945,
207681,
211497,
220938,
225699,
},
["Los, Flauschie"] = {
203669,
218955,
},
["Explosive Kraft"] = {
203670,
},
["Keulenschmettern"] = {
203671,
},
["Höllischer Schwung"] = {
203673,
},
["Senegos-Szene"] = {
203674,
214276,
},
["Transportieren"] = {
203675,
241271,
245565,
245573,
279678,
},
["Schlachtenfürst Gaardoun beschwören"] = {
203676,
203721,
},
["Teufelsfeuerermächtigung"] = {
203682,
},
["Teufelsfeuerberührt"] = {
203683,
},
["Cosmetic - Shine Bright"] = {
203692,
},
["Plattenwurf"] = {
203694,
203695,
},
["Bärentatzenstatus"] = {
203696,
},
["Freunde gewinnen"] = {
203703,
203705,
336657,
},
["Hornstatus"] = {
203708,
},
["Gabe der Wildnis"] = {
203709,
},
["Raketenraser"] = {
203711,
},
["Raketenstoß"] = {
203713,
287586,
},
["Level 01 Victory"] = {
203714,
},
["Level 02 Victory"] = {
203715,
},
["Level 03 Victory"] = {
203716,
},
["Level 04 Victory"] = {
203717,
},
["Level 05 Victory"] = {
203718,
},
["Dämonenstachel"] = {
203720,
203819,
391159,
},
["Ordenshalle der Jäger"] = {
203722,
},
["Krieger der Aschenzungen beschwören"] = {
203725,
203726,
},
["Affenkönig beschwören"] = {
203730,
217304,
},
["Abstieg des Meisters"] = {
203732,
203734,
},
["Aufstieg des Meisters"] = {
203733,
203735,
},
["In Getränk spucken"] = {
203739,
},
["Avianas Segen"] = {
203740,
203741,
},
["Smaragdring"] = {
203743,
203744,
},
["Sanfter Stoß"] = {
203745,
},
["Meisterschaft: Dämonenblut"] = {
203747,
321299,
},
["Gestutzte Flügel"] = {
203748,
215094,
350748,
},
["Ziel des Jägers"] = {
203749,
},
["Illusionen bannen"] = {
203750,
203887,
217756,
230392,
},
["Fallenprofi"] = {
203751,
},
["List des Jägers"] = {
203752,
},
["Die Regeln des Gefechts"] = {
203754,
265895,
265896,
265898,
},
["Aspekt des Himmelsfürsten"] = {
203755,
203927,
},
["Von hinten"] = {
203756,
},
["Adlerbiss"] = {
203757,
},
["Aufspüren"] = {
203759,
375338,
391521,
391565,
404923,
406605,
423477,
},
["Detektor"] = {
203761,
230368,
248705,
276675,
298085,
307007,
309748,
333670,
339781,
351410,
442041,
},
["Zauber umkehren: Boot von Jandvik benutzen"] = {
203763,
},
["Boot von Jandvik benutzen"] = {
203764,
},
["Entweihten Geist rufen"] = {
203766,
207573,
},
["Entweihter Geist"] = {
203768,
203772,
},
["Besudelte Ranken"] = {
203770,
},
["Besudelte Eruption"] = {
203771,
219799,
219800,
219804,
219805,
365853,
},
["Kill Credit: Attack and Assail"] = {
203773,
},
["Erster Rächer"] = {
203776,
327225,
},
["Passagier in der Kanone von Jandvik auswerfen"] = {
203781,
},
["Letzter Verteidiger"] = {
203791,
},
["Fangklauenmarker"] = {
203807,
},
["Ehrenbanner"] = {
203808,
203812,
203814,
},
["Die Verderbnis des Traums"] = {
203809,
204008,
204009,
204010,
204245,
205528,
},
["Schlaftrunken"] = {
203810,
206006,
388053,
460879,
460881,
},
["Kaninchen aus dem Hut"] = {
203811,
203818,
239529,
239540,
239560,
239561,
},
["Verderbnisexplosion"] = {
203817,
203827,
203828,
},
["Ewiger schwarzer Diamantring"] = {
203820,
},
["Yalias Ankunft"] = {
203821,
},
["Hainausweisung"] = {
203822,
},
["Chrono Shard Spawn Visual"] = {
203823,
},
["Akazamzaraks Hut"] = {
203826,
239526,
},
["Nichts in meinem Ärmel"] = {
203830,
},
["Zeitteilung"] = {
203833,
},
["Chrono Shard Pulse Visual"] = {
203835,
203878,
},
["Despawn Dummy"] = {
203841,
},
["Prestigebanner"] = {
203843,
203846,
203849,
},
["Elitebanner"] = {
203844,
203847,
203850,
},
["Würdebanner"] = {
203845,
203848,
203852,
},
["Flitzer des Abenteurers"] = {
203853,
},
["Vertraut nie einem Magier"] = {
203857,
203863,
},
["Gemeinsames Bestreben"] = {
203860,
},
["Pandarischer Ballon"] = {
203866,
},
["Segen von Shaohao"] = {
203870,
},
["Valtrois Talking Head 01"] = {
203873,
},
["Diener: Kayn Sonnenzorn"] = {
203874,
},
["Diener: Altruis der Leidende"] = {
203875,
},
["Teleport: Ordenshalle der Mönche"] = {
203876,
},
["Ballon beschwören"] = {
203877,
},
["Funkenentladung"] = {
203879,
203880,
},
["Chronosplitter beschwören"] = {
203881,
},
["In der Zeit verbannen"] = {
203882,
203883,
203922,
203941,
215627,
},
["Katzengestalt verlassen"] = {
203885,
},
["Arkane Sinne"] = {
203886,
},
["Bürger von Jandvik 01 beschwören"] = {
203889,
},
["Wache der Schattenseite herbeirufen"] = {
203892,
},
["Flankierendes Schreddern"] = {
203898,
294335,
},
["Summon Jandvik Citizen 02"] = {
203899,
},
["Summon Jandvik Citizen 03"] = {
203900,
},
["Summon Jandvik Citizen 04"] = {
203901,
},
["Summon Jandvik Citizen 05"] = {
203902,
},
["Summon Jandvik Citizen 06"] = {
203903,
},
["Summon Jandvik Citizen 07"] = {
203904,
},
["Summon Jandvik Citizen 08"] = {
203905,
},
["Summon Jandvik Citizen 09"] = {
203906,
},
["Summon Jandvik Citizen 10"] = {
203907,
},
["Meister der Bürger von Jandvik beschwören"] = {
203908,
},
["Schild & Helm"] = {
203910,
},
["Arenateleport"] = {
203911,
},
["Prototyp V"] = {
203912,
383668,
},
["Prototyp L"] = {
203913,
},
["In der Zeit verbannt"] = {
203914,
},
["Thar She Blows Marker"] = {
203915,
},
["Talonclaw Debuff Driver"] = {
203919,
},
["Sprung zum Waffenszenario"] = {
203920,
203921,
},
["Macht entreißen"] = {
203925,
210093,
210105,
210453,
210467,
210485,
210489,
210499,
210502,
},
["Linsenerschaffungszauber"] = {
203926,
},
["Krieger von Jandvik 01 beschwören"] = {
203929,
},
["Krieger von Jandvik 02 beschwören"] = {
203930,
},
["Krieger von Jandvik 03 beschwören"] = {
203931,
},
["Krieger von Jandvik 04 beschwören"] = {
203932,
},
["Krieger von Jandvik 05 beschwören"] = {
203933,
},
["Meister der Krieger von Jandvik beschwören"] = {
203934,
},
["In der Zeit verloren"] = {
203935,
1246797,
},
["Summon Jandvik Warrior 06"] = {
203936,
},
["Summon Jandvik Warrior 07"] = {
203937,
},
["Summon Jandvik Warrior 08"] = {
203938,
},
["Summon Jandvik Warrior 09"] = {
203939,
},
["Summon Jandvik Warrior 10"] = {
203940,
},
["Verkleidung entfernen"] = {
203944,
339125,
},
["Geisteraura"] = {
203950,
267881,
},
["Bresche"] = {
203952,
203954,
274570,
274571,
390362,
},
["Erdspaltendes Schlitzen"] = {
203956,
278720,
},
["Zeitschloss"] = {
203957,
232636,
375500,
375604,
375616,
417866,
419163,
424609,
},
["Vor aller Augen verbergen"] = {
203959,
},
["Valtrois Talking Head 02"] = {
203960,
},
["Galaktischer Wächter"] = {
203964,
213708,
},
["Alptraumfessel"] = {
203966,
203969,
},
["Throndyrs Scheiterhaufen entfachen"] = {
203967,
},
["Custom AI"] = {
203970,
208726,
208740,
211407,
211492,
},
["Valtrois Talking Head 03"] = {
203973,
},
["Erdenwächter"] = {
203974,
203975,
},
["Reisegestalt rückgängig machen"] = {
203979,
255543,
287120,
},
["Seelenfragmente"] = {
203981,
210788,
1245577,
1245584,
},
["Thisalee sehen"] = {
203984,
},
["Vom Legionsschiff teleportieren"] = {
203985,
},
["Zum Legionsschiff teleportieren"] = {
203986,
217014,
},
["Ruf der Wildnis abbrechen"] = {
203987,
},
["Magischer Staub"] = {
203988,
},
["Bibliotheksportal entfernen"] = {
203990,
},
["Cosmetic Phase Aura"] = {
203991,
204519,
204535,
},
["Dunkelsplitterkristalle werfen"] = {
203993,
},
["Hopfen werfen"] = {
203994,
204392,
},
["Schwarzwurz werfen"] = {
203995,
},
["Perfektes Sturmgebräu"] = {
203997,
},
["Anhänger: Chen Sturmbräu"] = {
203998,
},
["Sack werfen"] = {
203999,
},
["HMC TEST - KURT"] = {
204000,
},
["Outro Conversation"] = {
204007,
204164,
204169,
204174,
204183,
204672,
204674,
204676,
204998,
205008,
205068,
205530,
205861,
206321,
206326,
206327,
206438,
206502,
206512,
206520,
206523,
206524,
206584,
206694,
206695,
206696,
206708,
206752,
207016,
207020,
207022,
207023,
207027,
207032,
207213,
207486,
208252,
208256,
208260,
208262,
208264,
208266,
208268,
208304,
208306,
208318,
208442,
208450,
208458,
208485,
208503,
208604,
208633,
208712,
208747,
208751,
208756,
208788,
208812,
208975,
208977,
209052,
209054,
209075,
209078,
209144,
209266,
209306,
209328,
209398,
209551,
209589,
209711,
209738,
209751,
209760,
209762,
209766,
209771,
209773,
209775,
209777,
209900,
209924,
210193,
210408,
210442,
210564,
210629,
210710,
210870,
211324,
211352,
211356,
211359,
211361,
211365,
211374,
211597,
211606,
211609,
211622,
211652,
211909,
212239,
212348,
212349,
212350,
212351,
212419,
212447,
213068,
213070,
213072,
213074,
213347,
213927,
213929,
214389,
214982,
214984,
215341,
215361,
215372,
215474,
215611,
215613,
215615,
215617,
215677,
215831,
215897,
215959,
215990,
216051,
216053,
216063,
216084,
216104,
216147,
216742,
217418,
217419,
217420,
217422,
217423,
218038,
218039,
218040,
218041,
218042,
218043,
218051,
218053,
218054,
218055,
218056,
218057,
218058,
218059,
218060,
218061,
218062,
218063,
218064,
218065,
218970,
218971,
218972,
218973,
218974,
218975,
219851,
220797,
220801,
220805,
220808,
220810,
220812,
220815,
220819,
220821,
220823,
220825,
220827,
220829,
220832,
220834,
220838,
220859,
220864,
220867,
221108,
221109,
221110,
221111,
221112,
221650,
221851,
221853,
221855,
221871,
221880,
221889,
221893,
221895,
222264,
222498,
222699,
222704,
222710,
222720,
222722,
222724,
222731,
222734,
222737,
222740,
222743,
222747,
222751,
222756,
222758,
222768,
222821,
222941,
223074,
223075,
223140,
223294,
223320,
223351,
223368,
223502,
223681,
223860,
223878,
223880,
223882,
223885,
223889,
223891,
223907,
223910,
224494,
226487,
226983,
229049,
229070,
229089,
229365,
229474,
229483,
229669,
229673,
229883,
229892,
229897,
229910,
230020,
230132,
230133,
230134,
230135,
230136,
230157,
230281,
230282,
230321,
230409,
230429,
230430,
230486,
230495,
230857,
230879,
230897,
230939,
231223,
231369,
231370,
231479,
231480,
231481,
231482,
231483,
231484,
231485,
231486,
231714,
231743,
231887,
231888,
232035,
232065,
232289,
232334,
232411,
232422,
232622,
232969,
233142,
233145,
233826,
233890,
234117,
234120,
234466,
234468,
234469,
234474,
234485,
234487,
234605,
234699,
234709,
234962,
234964,
234983,
234984,
234992,
235001,
235067,
235094,
235146,
235148,
235184,
235238,
235282,
235291,
235441,
235482,
235547,
235594,
235633,
235635,
235637,
235644,
235670,
235672,
235718,
235772,
235867,
236081,
236087,
236088,
236089,
236093,
236094,
236095,
236101,
236102,
236103,
236104,
236105,
236260,
236268,
236271,
236332,
236534,
236579,
236581,
236760,
237225,
237335,
237557,
237695,
237701,
237718,
237878,
238249,
239027,
239029,
239035,
239067,
239333,
239348,
239802,
239840,
239845,
239849,
239851,
239854,
239858,
239862,
239865,
239867,
239870,
239873,
239890,
239895,
240283,
240321,
240408,
240491,
240589,
240613,
240616,
240618,
240620,
240715,
240723,
240757,
241031,
241038,
241052,
241053,
241071,
241074,
241079,
241085,
241127,
242096,
245643,
245897,
249021,
251017,
251425,
251427,
251429,
251431,
251433,
251435,
251437,
251439,
251441,
253016,
257081,
263805,
263880,
263890,
264843,
267131,
267285,
267393,
267439,
267506,
269189,
269210,
269212,
270941,
270942,
270945,
270946,
270950,
270951,
271061,
271064,
271066,
271152,
271154,
271156,
271158,
271160,
271162,
272161,
272162,
272163,
273160,
273165,
273188,
273206,
273208,
273211,
273213,
273400,
273410,
273426,
273576,
273580,
273639,
273793,
273802,
273966,
274029,
274037,
274423,
274953,
274967,
275088,
275115,
275286,
275290,
275627,
275645,
276270,
276273,
276285,
276287,
277642,
281347,
306967,
306994,
306999,
324712,
326852,
326861,
327538,
327970,
327972,
328811,
329057,
329180,
329357,
329899,
330950,
331361,
331374,
331467,
331626,
332139,
332220,
332349,
332589,
333823,
334426,
335667,
336019,
},
["Kehlgebrüll"] = {
204012,
1258509,
},
["Segen der Rettung"] = {
204013,
204015,
},
["King Mrgl Mrgl Intro Convo"] = {
204014,
204671,
},
["Fisch sehen"] = {
204016,
},
["King Mrgl Mrgl Outro Convo"] = {
204017,
204678,
},
["Gesegneter Hammer"] = {
204019,
204301,
229976,
250711,
250712,
250713,
250714,
264086,
264089,
290490,
332894,
332895,
343031,
343032,
343035,
343036,
343039,
343044,
362914,
362915,
397660,
397661,
397662,
397663,
397664,
397665,
420091,
420092,
},
["Flammendes Brandmal"] = {
204021,
204022,
207744,
207771,
209245,
209247,
320962,
343010,
},
["Richturteil des Kreuzfahrers"] = {
204023,
343113,
},
["Summon Test Vehicle"] = {
204026,
},
["Elch beschwören"] = {
204027,
},
["Verhungern"] = {
204029,
252322,
313662,
338351,
},
["Augenbombe"] = {
204032,
204039,
204118,
204121,
204123,
},
["Farmer Vehicle: Maintain"] = {
204033,
204047,
204049,
},
["Farmer Vehicle: Summon"] = {
204034,
204037,
},
["_JKL - push action set to player"] = {
204038,
},
["Schwelende Flamme"] = {
204050,
},
["Geweihter Boden"] = {
204054,
268918,
268923,
343095,
343096,
343097,
400643,
402254,
403724,
414554,
414555,
419277,
419280,
419281,
436980,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Geisterhaftes Flimmern"] = {
204063,
204064,
1270630,
},
["Seelenstachelermächtigung"] = {
204072,
},
["Beschützer der Rechtschaffenen"] = {
204074,
},
["Reward Chest FX"] = {
204076,
},
["Glanzstunde"] = {
204077,
204079,
326329,
406984,
},
["Auf den Fersen"] = {
204081,
},
["Ins Schwarze"] = {
204089,
204090,
},
["Seelensteinermächtigung"] = {
204091,
},
["Schattengebunden"] = {
204093,
},
["Taerars Schemen"] = {
204100,
204109,
204110,
},
["Galarthus and NB Ping"] = {
204102,
},
["Feuriger Hieb"] = {
204114,
},
["Haftsprengstoff"] = {
204120,
},
["Schattenmarter"] = {
204125,
},
["Lockvogel beschwören"] = {
204126,
},
["Dungeontankheilung"] = {
204127,
},
["aedm2"] = {
204128,
},
["Tundrapirscher"] = {
204132,
279941,
279942,
},
["Conversation - Thoradin Torture"] = {
204134,
},
["Konzentrierter Sturm"] = {
204135,
232520,
393337,
393532,
393533,
},
["Larvenerschaffung"] = {
204137,
},
["Machterfüllter Manaschild"] = {
204138,
},
["Tempelritter"] = {
204139,
},
["Augenschild"] = {
204140,
},
["Überspringende Flammen"] = {
204142,
204144,
},
["Mordmaschine"] = {
204143,
},
["Benutzerdefinierte KI-Deaktivierung"] = {
204145,
},
["Summon Reward Chest FX"] = {
204146,
},
["Baby Winston"] = {
204148,
},
["Flinker Schritt"] = {
204149,
401013,
},
["Aegis des Lichts"] = {
204150,
204335,
215995,
216109,
227558,
237379,
237384,
241186,
243393,
243598,
244085,
248691,
248850,
353367,
358934,
},
["Slifna beschwören"] = {
204152,
},
["Spotlight (Blue - World)"] = {
204158,
},
["Resonanzstoß"] = {
204159,
204170,
},
["Kettenunterkühlung"] = {
204160,
204165,
204167,
204199,
305392,
},
["Lockvogel aufstellen"] = {
204162,
},
["Prestigeträchtiger Kriegswolf"] = {
204166,
},
["Eingenebelt"] = {
204171,
207154,
207155,
},
["Valtrois ermächtigen"] = {
204176,
204178,
},
["Valtrois nähren"] = {
204182,
204184,
},
["Hungerstatus von Valtrois"] = {
204185,
},
["Lockvogelspott"] = {
204186,
},
["Wilder Beschützer"] = {
204190,
204205,
204358,
},
["Fallenrune beschwören"] = {
204192,
227722,
229048,
},
["Läuterung des Bösen"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
1307453,
1307454,
1320475,
},
["Unterkühlt"] = {
204206,
206589,
287295,
322686,
328664,
1219698,
},
["Balliste demontieren"] = {
204214,
},
["Wuchernde Schatten"] = {
204215,
251031,
307312,
307314,
307316,
307317,
307318,
307319,
391235,
449332,
449335,
449685,
453869,
453870,
472568,
},
["Von hinten!"] = {
204216,
},
["Mal der Windläufer"] = {
204219,
},
["Tollwütige Raserei"] = {
204222,
204223,
322930,
322931,
323640,
323641,
},
["Wut des Sargeras"] = {
204225,
207417,
},
["Blutige Klinge"] = {
204227,
214967,
241093,
260401,
458753,
460499,
460500,
},
["Naralex' Witterung"] = {
204228,
},
["Tür aktivieren"] = {
204229,
},
["Naralex' Lager"] = {
204230,
},
["Der Witterung folgen"] = {
204231,
204233,
204234,
},
["Aal von Rok'nash beschwören"] = {
204232,
},
["Quälendes Auge"] = {
204243,
234428,
240548,
},
["Aal von Rok'nash beschwören (Spontanzauber)"] = {
204244,
},
["Quälende Furcht"] = {
204246,
},
["Event - Spawn Portals"] = {
204249,
},
["'Der Witterung folgen' abbrechen"] = {
204250,
},
["Treibgutschlaf"] = {
204253,
},
["Klone bereinigen"] = {
204259,
345758,
},
["Strahlende Kraft"] = {
204263,
},
["Augen auf das Ziel: Macht entreißen 02"] = {
204265,
},
["Voodoomeisterschaft"] = {
204268,
},
["Wasserwogen"] = {
204269,
204281,
},
["World - Send General Trigger 1 To Self - 120s - 50% fail - Spawn"] = {
204272,
233476,
233477,
233478,
233479,
},
["Klonjubel"] = {
204274,
},
["Arkanschlitzen"] = {
204275,
205200,
},
["Dschungelwut"] = {
204276,
288267,
288269,
289520,
},
["Barrierenprojektor"] = {
204278,
230366,
230369,
},
["Portale beschwören"] = {
204279,
},
["Teslakanone"] = {
204280,
230372,
},
["Dunkle Falle"] = {
204282,
},
["Splitterbruchstück"] = {
204284,
},
["LOS-Blockade"] = {
204289,
204291,
},
["Kristallene Fragmente"] = {
204292,
204306,
204509,
209696,
209958,
},
["Serpent Queen Spawn Conversation"] = {
204299,
},
["Conversation - Tomb Intro"] = {
204318,
},
["Totem des Gegenschlags"] = {
204331,
208990,
208997,
},
["Geldbeutelschlag"] = {
204334,
},
["Tobender Biss"] = {
204339,
},
["Har'kesshappen"] = {
204340,
},
["Frostbolt (Sarah test missile)"] = {
204342,
},
["Conversation: Valtrois and Leylines (\"Feeding Shal'Aran\")"] = {
204346,
},
["Conversation: Quest Accept (\"Feeding Shal'Aran\")"] = {
204347,
},
["Donnerwolf"] = {
204352,
204354,
},
["Auren abbrechen"] = {
204353,
292342,
292470,
300352,
387891,
430210,
},
["Aufgabe abgeschlossen"] = {
204355,
350493,
},
["Cosmetic - Big Shadow Explosion"] = {
204356,
},
["Stromkreis"] = {
204357,
},
["Cosmetic - Soulgorged"] = {
204360,
},
["Conversation - Tomb Corruption"] = {
204363,
},
["Conversation - Miniboss Emerges"] = {
204364,
},
["Anführer des Klans"] = {
204365,
},
["Gefangene von Graustein"] = {
204367,
204368,
207243,
207245,
},
["Einbruch in die Beißsteinenklave"] = {
204369,
204370,
},
["Ruf des Skorpiden"] = {
204371,
204372,
210080,
210172,
},
["Arkane Leine"] = {
204373,
204378,
204529,
204531,
211659,
214966,
214977,
},
["Steinbinderprämie"] = {
204374,
204375,
},
["Skorpidschwanz"] = {
204376,
209787,
209791,
},
["Ätzende Fragmente"] = {
204381,
214651,
214652,
214654,
214657,
214718,
},
["Abstimmung auf die Elemente"] = {
204385,
1263288,
},
["Aquatische Affinität"] = {
204388,
},
["Feuer und Eis"] = {
204389,
204391,
247526,
382886,
},
["Cosmetic - Miniboss Reveal"] = {
204394,
},
["Kontrolle über Lava"] = {
204395,
236746,
},
["Chens Boot beschwören"] = {
204396,
},
["Erdenwut"] = {
204398,
204399,
429051,
429052,
429054,
429057,
},
["Teleport: Aegiras Metbrauerei"] = {
204401,
},
["Ziehende Stürme"] = {
204403,
},
["Chen hält den Sack"] = {
204404,
},
["Teuflische Machenschaften: Seelenvortex"] = {
204405,
227056,
},
["Blitzschlaglasso"] = {
204437,
305483,
305484,
305485,
371792,
},
["Aegira Talking Head 1"] = {
204438,
},
["Chen Talking Head 2"] = {
204439,
},
["Phasenbewegung"] = {
204441,
204442,
},
["Gewitterschlitzer"] = {
204443,
204444,
},
["Heilige Lache"] = {
204445,
},
["Chitinexoskelett"] = {
204448,
204975,
206947,
},
["Akazamzaraks Portal"] = {
204454,
},
["Rückkehr des Champions starten"] = {
204458,
},
["Verwundbarkeit des Exoskeletts"] = {
204459,
},
["Explosive Fäulnis"] = {
204463,
204470,
204777,
},
["Verseuchtes Gel schießen"] = {
204464,
},
["Safarihelmtest"] = {
204467,
},
["Seuche verspritzen"] = {
204469,
204478,
},
["Kaltes Dunkel"] = {
204472,
204479,
},
["Beschwörer unterbrechen"] = {
204474,
},
["Kugel entleeren"] = {
204487,
},
["Nebelgetränkter Windzorn"] = {
204495,
204496,
204505,
},
["Zeichen der Flamme"] = {
204513,
204596,
204598,
208710,
228973,
320794,
389787,
389810,
425672,
430644,
430645,
430646,
430647,
430648,
},
["Azsharas Wille"] = {
204515,
},
["Seelenerschöpfung"] = {
204517,
242037,
348434,
348978,
348983,
355376,
358164,
1300235,
1300516,
},
["Einberufung des Druidenordens"] = {
204538,
},
["Reinigender Blick"] = {
204539,
220640,
},
["Nature's Confluence 2"] = {
204541,
},
["Zusammenkunft der Natur"] = {
204542,
},
["Druidenzauberleiste zuweisen"] = {
204543,
},
["Anhänger: Mog'dorg der Weise"] = {
204547,
},
["Anhänger: Der Große Akazamzarak"] = {
204570,
},
["Fallenrune erschaffen"] = {
204575,
},
["Nagaharpune"] = {
204579,
204580,
204586,
204587,
},
["Aufgespießter Nagadreizack"] = {
204589,
},
["Knisternde Splitter"] = {
204592,
204602,
204603,
204609,
204692,
217611,
},
["Aufgespießte Vrykulaxt"] = {
204594,
},
["Conversation - Madness Conversation"] = {
204595,
},
["Ping Apothecary Curseheart"] = {
204600,
},
["Khadgars Schild"] = {
204601,
},
["Fel Prison Summon Trigger"] = {
204606,
},
["Quelle von 'Todesgriff'"] = {
204610,
},
["Zerquetschender Griff"] = {
204611,
204613,
204643,
204644,
204645,
204646,
204649,
204650,
204651,
204658,
258149,
258151,
258152,
},
["Falscher Schatten von 'Todesgriff'"] = {
204612,
204615,
204620,
},
["Sofortiger Teufelsgefängnistod"] = {
204618,
},
["Luftakrobat"] = {
204624,
204626,
221171,
},
["Ping Captured Vrykul Aura"] = {
204634,
},
["Ping Captured Vrykul"] = {
204639,
},
["Großes Bollwerk"] = {
204640,
458167,
},
["Embedded Artifact Visual on Corpse"] = {
204641,
},
["Schockende Erde"] = {
204647,
},
["Geringes Bollwerk"] = {
204648,
375995,
375996,
1239002,
},
["Tollkühn"] = {
204653,
458580,
458592,
},
["Ausbalanciert"] = {
204654,
},
["Bluternte"] = {
204659,
204660,
265015,
265016,
},
["Runentotemabschied"] = {
204662,
},
["Runentotem im Flug"] = {
204663,
},
["'Runentotem im Flug' entfernen"] = {
204664,
},
["Naga Intro Convo"] = {
204679,
},
["Erholung der Natur"] = {
204680,
267277,
},
["Naga Outro Convo"] = {
204681,
},
["Dunkles Flüstern"] = {
204683,
214927,
1295451,
1301667,
},
["Startmission abgeschlossen"] = {
204687,
204826,
},
["Feuererfüllt"] = {
204690,
409175,
409185,
410671,
},
["Steinanrufung"] = {
204693,
},
["Skorpidschwarm"] = {
204697,
204698,
},
["Galar'thus für Mikro beschwören"] = {
204699,
},
["NSC beschwören"] = {
204701,
210441,
210620,
212664,
316409,
339110,
340044,
},
["Rostiger Haken"] = {
204702,
},
["Eisblock 1,5"] = {
204704,
},
["Warrior Vehicle: Maintain"] = {
204705,
},
["Championfahrzeug: Teleportieren"] = {
204706,
211273,
},
["Zyklonischer Vortex"] = {
204713,
204851,
204854,
247049,
247051,
},
["Weiblicher Zwerg trägt Sack"] = {
204716,
},
["Fliegend"] = {
204720,
434138,
434140,
434910,
446870,
455561,
455566,
455570,
455575,
455581,
455603,
455605,
455607,
1243609,
1243617,
1243621,
1243662,
1243665,
1243666,
1243670,
},
["Dummy Ping"] = {
204721,
258849,
},
["Mampf! Mampf! Mampf!"] = {
204726,
336185,
},
["Instabiles Chitin"] = {
204733,
210165,
},
["Pfeil des Phönix"] = {
204734,
204850,
247048,
},
["Toxisches Chitin"] = {
204742,
204744,
204748,
204751,
},
["Boss Reveal Scene: Arms Warrior"] = {
204743,
},
["Cancel/Complete Scene - Arms Warrior Boss Reveal"] = {
204746,
},
["Ride Vehicle (Cancel Shapeshift)"] = {
204749,
},
["Banner von Jandvik platzieren"] = {
204753,
204803,
204804,
204805,
204806,
204807,
205732,
},
["Einsatz von 'Verrotten' gestatten"] = {
204755,
},
["Brennende Explosion"] = {
204757,
288221,
288393,
289469,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune) var2"] = {
204758,
},
["Von Elune verflucht"] = {
204764,
},
["Maelstrom Fly In Intro Scene"] = {
204772,
},
["Selbst entfernen"] = {
204776,
},
["Wegtreiben"] = {
204779,
},
["Mit Mylra zum Mahlstrom reisen"] = {
204780,
210079,
},
["Abandon Quest - Warrior Order Formation"] = {
204781,
205548,
},
["Abandon Quest - Prot Warrior"] = {
204782,
204783,
},
["Abandon Quest - Fury Warrior"] = {
204784,
204785,
},
["Abandon Quest - Shadow Priest"] = {
204786,
204787,
},
["Abandon Quest - Survival Hunter"] = {
204788,
204789,
},
["Fluch der Nebel"] = {
204795,
204802,
},
["Summon Test Burd DNT"] = {
204812,
},
["Aufwärmen des Ulthalesh-Szenarios"] = {
204816,
},
["'Ausblenden' abbrechen"] = {
204818,
},
["Ulthalesh"] = {
204819,
},
["Ride Sea Giant Vehicle"] = {
204821,
},
["Reverse Cast Ride Sea Giant Vehicle"] = {
204823,
},
["Summon Sea Giant Vehicle"] = {
204824,
},
["Teufelsschleim"] = {
204828,
204829,
204840,
209020,
209021,
209139,
236359,
},
["Zyklon"] = {
204832,
268341,
373248,
400816,
427556,
427557,
427564,
427567,
1276377,
1276378,
1276380,
1276381,
1277308,
1291220,
1291231,
1291232,
1291233,
1291234,
1291235,
1291236,
1291237,
1291366,
1292404,
1293073,
1293074,
1293075,
1293076,
1319454,
1320148,
1326599,
1326602,
1327110,
1327112,
1327113,
},
["Remulos beschwören"] = {
204836,
205654,
205709,
},
["KI-Zauber"] = {
204838,
216206,
216219,
216222,
216405,
223321,
223450,
224157,
224358,
234122,
236735,
236736,
236738,
245758,
245892,
248161,
249811,
259573,
339418,
342225,
342343,
342567,
344628,
},
["Wirbelnder Mahlstrom"] = {
204839,
205318,
384359,
},
["Teuflische Vereinigung"] = {
204845,
204846,
204847,
228665,
228666,
228667,
},
["Erwachende Wurzeln"] = {
204852,
},
["Zur Flusswindung teleportieren"] = {
204855,
},
["Machterfüllter Schleim"] = {
204856,
},
["Ritssyns Portal"] = {
204857,
231030,
},
["Ritssyns Portal beschwören"] = {
204858,
},
["Ritssyn beschwören"] = {
204860,
},
["Ping Risstyn - Exit Portal"] = {
204861,
},
["Mütterliches Gebrüll"] = {
204866,
204869,
204907,
204908,
},
["Arkanen Zauberschutz aktivieren"] = {
204867,
},
["Arkaner Zauberschutz"] = {
204868,
204870,
204887,
216836,
240706,
1234367,
1234368,
1234369,
1234370,
1234371,
1242202,
1242204,
1242205,
1242207,
1242209,
1296546,
1296948,
},
["Eulenkätzchenumkreis"] = {
204871,
211795,
},
["Eulenkätzchenfurcht"] = {
204872,
},
["Gefrorene Haut"] = {
204875,
},
["Gallschleuderer beschwören"] = {
204882,
},
["Seiten zusammenfügen"] = {
204888,
},
["Arkaner Zauberschutz, visuell"] = {
204889,
},
["Kapitel zusammenfügen"] = {
204890,
},
["Cosmetic - Shadow Wall Flame"] = {
204891,
},
["Hauptader"] = {
204893,
204924,
204931,
},
["Käfer verwandeln"] = {
204894,
220976,
},
["Seelenschlitzer"] = {
204895,
},
["Apokalyptische Todesklinge"] = {
204897,
},
["Champions: Summon Vehicle (Miner)"] = {
204900,
227017,
},
["Seelenreißer"] = {
204909,
217996,
409606,
},
["Galle schleudern"] = {
204913,
},
["Göttlicher Bestrafer"] = {
204914,
216762,
},
["Fauligen Todespirscher beschwören"] = {
204915,
},
["Ping für Hirnsauger der Sashj'tar"] = {
204916,
},
["Bergarbeiterfalle - Enormes Leysteinflöz"] = {
204918,
},
["Reichweite des Rächers"] = {
204920,
},
["Segen der Seraphim"] = {
204927,
205069,
210532,
213646,
225057,
225120,
248878,
290788,
290789,
},
["Kobratoxin"] = {
204928,
204937,
},
["Recht und Ordnung"] = {
204934,
},
["Arkaner Furor"] = {
204935,
212004,
304180,
389686,
},
["Mal des Schreckens"] = {
204936,
},
["Naralex beschwören"] = {
204938,
205869,
219470,
},
["Mal der Verfluchten"] = {
204943,
204944,
},
["Schicksalswinde"] = {
204945,
214284,
335902,
335903,
335904,
384352,
466772,
469270,
},
["Aura des Hains der Träume"] = {
204949,
},
["Schattenbestien beschwören"] = {
204965,
204966,
},
["Dorniger Biss"] = {
204967,
},
["Blutvergießende Dornen"] = {
204968,
},
["Meeresriesenkanonenschuss"] = {
204977,
},
["Einschlag eines Meeresriesenkanonenschusses"] = {
204978,
},
["Jurisdiktion"] = {
204979,
204980,
402971,
},
["Bergarbeiterfalle - Großes Leysteinvorkommen"] = {
204981,
},
["Cosmetic - Oozeling"] = {
204985,
},
["Eisschmettern"] = {
204989,
},
["Blitzschmettern"] = {
204991,
222008,
},
["Truhe der Sashj'tar aufschließen"] = {
204992,
},
["Fortuna"] = {
204993,
204994,
},
["Weltzerbrechendes Stampfen"] = {
205006,
205303,
},
["Bergarbeiterfalle - Leysteinablagerung"] = {
205009,
},
["Im Verlauf von 3 Sek. sterben"] = {
205012,
},
["Teleport: Dämmerwald"] = {
205013,
},
["Wandboxer"] = {
205017,
},
["Infested Corruptor Visuals"] = {
205018,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Arkaner Familiar"] = {
205022,
210126,
},
["Einsamer Winter"] = {
205024,
},
["Knochenkälte"] = {
205027,
205766,
1308659,
},
["Kontrolliertes Feuer"] = {
205033,
280450,
421971,
421972,
421973,
422091,
424719,
},
["Eisschutz"] = {
205036,
},
["Arktischer Sturm"] = {
205038,
},
["Erosion"] = {
205039,
210134,
210154,
215702,
},
["Dalaranportalstein"] = {
205040,
},
["Befallener Geist"] = {
205043,
225943,
},
["Cosmetic Empowering Aura"] = {
205052,
},
["Kern eines Schwefelzerstörers"] = {
205053,
206528,
206529,
206530,
206531,
206532,
206533,
206534,
206535,
206536,
206537,
206538,
206539,
206540,
206541,
},
["Lichtstatus"] = {
205056,
},
["Verborgene Macht"] = {
205057,
216864,
},
["Bergarbeiterfalle - Kern eines Schwefelzerstörers"] = {
205060,
},
["Halsreif der Dominanz"] = {
205061,
},
["Fraktionswechsel: Allianz"] = {
205062,
},
["Fraktionswechsel: Horde"] = {
205063,
},
["Leerenstrom"] = {
205065,
214860,
263165,
289577,
304969,
305036,
307863,
307866,
317581,
317582,
317583,
1214665,
1214714,
1215010,
1215786,
1270344,
},
["Befall verbreiten"] = {
205070,
},
["Kontrolle entfernen"] = {
205072,
},
["DW Weapon Equipped Passive"] = {
205075,
},
["2H Weapon Equipped Passive"] = {
205076,
},
["1H Weapon Equipped Passive"] = {
205077,
},
["Schild des Zorns"] = {
205082,
},
["Schrecken der Leere"] = {
205084,
},
["Loderndes Höllenfeuer"] = {
205088,
205089,
205258,
205259,
206881,
206882,
218624,
218625,
233160,
233161,
1246804,
1246805,
1297071,
1297074,
},
["Teuflisches Blenden"] = {
205097,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Alliance"] = {
205098,
},
["Down to Azsuna: Zone Title Client-Side Scene"] = {
205104,
},
["Klingenwirken"] = {
205106,
},
["Unersättlicher Angriff"] = {
205107,
205108,
},
["Entzogene Essenz"] = {
205110,
354122,
1228086,
},
["Zerstörerischer Wirbelwind"] = {
205115,
205116,
226386,
226389,
232208,
232211,
},
["Jägerretter beschwören"] = {
205137,
},
["Kräuterkundefalle - Blühende Fuchsblume"] = {
205139,
},
["Archavons schwere Hand"] = {
205144,
},
["Dämonischer Ruf"] = {
205145,
205146,
1276947,
},
["Unheimliche Gärung"] = {
205147,
243943,
},
["Entropieumkehrung"] = {
205148,
266030,
},
["Anlegen erzwingen"] = {
205152,
208779,
211764,
214715,
447467,
1246071,
},
["Elfenbann greift Gebäude an"] = {
205153,
},
["Mechanische Prägungsmatrix"] = {
205154,
209646,
},
["Green Slime Cosmetics"] = {
205156,
},
["Beobachter"] = {
205158,
205162,
},
["Inspirierender Ruf"] = {
205163,
},
["Teufelswurzstrahl"] = {
205166,
},
["TEST Sea Giant Cannon Scatter Shot"] = {
205167,
},
["TEST Sea Giant Cannon Scatter Shot Controller"] = {
205168,
},
["Ettin Custom Walk"] = {
205174,
},
["Fuchsblumenbüschel"] = {
205177,
},
["Seelenbildnis"] = {
205178,
205247,
205260,
205277,
},
["Phantomsingularität"] = {
205179,
205246,
205276,
},
["Dunkelblick beschwören"] = {
205180,
334183,
387278,
},
["Down to Azsuna: Teleport at End of Client-Side Scene"] = {
205182,
},
["Aufstand"] = {
205186,
205197,
},
["Schreckensbiss"] = {
205196,
271971,
1213251,
1213884,
},
["Todesstrafe"] = {
205201,
348619,
403607,
403608,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Horde"] = {
205203,
},
["Nach Azsuna: Khadgar in Rabengestalt beschwören"] = {
205204,
},
["Down to Azsuna: Naga Invasion Client-Side Scene"] = {
205206,
},
["Grabeskühle"] = {
205209,
},
["Secret Door Channel - Staellis Left"] = {
205210,
},
["Secret Door Channel - Lady V Mid"] = {
205211,
},
["Secret Door Channel - Lord E Right"] = {
205212,
},
["Verzauberte Kugel"] = {
205213,
},
["Verzaubertes Kugelgeschoss"] = {
205214,
},
["Empowered Globule Missile 02"] = {
205215,
},
["Verzauberte Kugel beschwören"] = {
205216,
},
["Schwindsucht"] = {
205223,
205224,
214837,
224685,
274156,
274893,
1248734,
1263824,
1263825,
1263861,
1263872,
1316452,
1316453,
1328135,
},
["Stasiskristall"] = {
205225,
205226,
205230,
205346,
},
["Kristall zerbrechen"] = {
205227,
},
["Water Spout Spawn Aura"] = {
205229,
},
["Teufelsbalgkolosstod"] = {
205241,
206588,
206590,
206591,
206592,
206593,
206594,
206595,
206596,
206597,
206598,
206599,
206600,
206601,
206602,
},
["Zephyriumwasserbombe"] = {
205244,
},
["TEST Sea Giant Charge"] = {
205249,
205262,
},
["Ritualzauberleiste abbrechen"] = {
205263,
},
["Zauber umkehren: Pulverfass"] = {
205269,
},
["Boss 3 Defeated Convo"] = {
205271,
},
["Aschewelle"] = {
205273,
205290,
209122,
214083,
218001,
255937,
255941,
316993,
322723,
357856,
405345,
405350,
430476,
453868,
},
["Boss 4 Intro Convo"] = {
205275,
},
["Energize (Long, DNT)"] = {
205281,
},
["Energize (Short, DNT)"] = {
205282,
},
["Energize (+Energy, DNT)"] = {
205284,
},
["Kürschnereifalle - Teufelsbalgkoloss"] = {
205285,
},
["Pulverfassexplosion"] = {
205286,
},
["Wurm - Sicheres Fallen"] = {
205288,
},
["Gabe des Skorpiden"] = {
205289,
},
["Haardgrim"] = {
205295,
},
["Alrik"] = {
205296,
},
["Flammen von Azzinoth"] = {
205312,
},
["Teufelslanze"] = {
205313,
205315,
206966,
233810,
233821,
},
["Black Rook Hold Sun Test"] = {
205314,
},
["Schlag des Windlords"] = {
205320,
205414,
214854,
222029,
392983,
395519,
395521,
},
["Set Health (Random 15%-55%)"] = {
205322,
244971,
},
["Fehlgeschlagener Zauber"] = {
205323,
},
["7.0 Artifacts - Druid"] = {
205324,
223830,
226769,
226780,
},
["Wächteraura von Sylvanas"] = {
205325,
},
["Belebender Ruf"] = {
205326,
205327,
},
["Düsternis"] = {
205329,
205866,
205868,
205870,
206758,
222873,
222876,
223197,
223200,
223201,
223205,
364031,
443399,
443403,
443724,
444523,
448078,
449374,
449795,
1245391,
1245417,
1245500,
1265877,
},
["Ping Jale"] = {
205333,
},
["Flug zur Schiffbruchgrotte"] = {
205336,
},
["Harziger Schleim"] = {
205338,
},
["Höllenkalmarstich"] = {
205339,
},
["Auflodern des Großbrands"] = {
205345,
},
["Phase Nixxer Tracking Flag"] = {
205349,
},
["Dämonenjäger"] = {
205356,
212611,
217311,
462065,
},
["Bolaschuss"] = {
205365,
},
["Zur Volltrefferhütte fliegen"] = {
205366,
},
["Teleport: Die Rabenwehr"] = {
205373,
426400,
},
["Teleport: Finsterherzdickicht"] = {
205374,
},
["Steuern"] = {
205375,
288065,
385340,
},
["Teleport: Das Auge Azsharas"] = {
205376,
},
["Teleport: Die Hallen der Tapferkeit"] = {
205377,
213529,
228931,
232624,
},
["Teleport: Neltharions Hort"] = {
205379,
},
["Summon Guardian - Luron"] = {
205381,
},
["Luron verschwinden lassen"] = {
205382,
},
["Sichel von Elune"] = {
205387,
},
["Treibender Krug der Sashj'tar"] = {
205388,
},
["Luron - Assign Kill Credit"] = {
205389,
},
["Teleport: Die Katakomben von Suramar"] = {
205390,
},
["Teleport: Der Seelenschlund"] = {
205392,
},
["Teleport: Violette Festung"] = {
205394,
},
["Teleport: Das Verlies der Wächterinnen"] = {
205395,
},
["Kätzchen klonen"] = {
205396,
},
["Teleport: Der Palast von Suramar"] = {
205397,
},
["Teleport: Der Smaragdgrüne Alptraum"] = {
205399,
},
["Spearfishing Credit"] = {
205401,
},
["Luron - Beschwörungsaura"] = {
205402,
},
["Sheiluns Gabe"] = {
205406,
214483,
214501,
214502,
399491,
399494,
399496,
399497,
399510,
},
["Große Konjunktion"] = {
205408,
},
["Notinstinkte"] = {
205411,
205478,
358528,
},
["Jägernahkampf"] = {
205413,
},
["Schmetteraura"] = {
205416,
},
["Baustelle"] = {
205419,
315336,
},
["Klagender Pfeil"] = {
205421,
205425,
278019,
347609,
348055,
348056,
348064,
354831,
355589,
355596,
355839,
357616,
357617,
357618,
392058,
392060,
392061,
398388,
459805,
459806,
459808,
},
["Globe of Azeroth Visual"] = {
205422,
},
["Mit Helya Zwiesprache halten"] = {
205424,
209587,
},
["Aufwärmen für Sichelszenario"] = {
205426,
},
["Flag Treasure Quests"] = {
205427,
},
["Bitestone Enclave Crystal - Assign Kill Credit"] = {
205428,
},
["Sternzeichen: Krabbe"] = {
205429,
},
["Stonedark Grotto Crystal - Assign Kill Credit"] = {
205430,
},
["Rockcrawler Chasm Crystal - Assign Kill Credit"] = {
205431,
},
["Greystone Enclave Crystal - Assign Kill Credit"] = {
205432,
},
["Mucksnout Den Crystal - Assign Kill Credit"] = {
205433,
},
["Im Visier"] = {
205441,
382753,
},
["Distanzjäger"] = {
205442,
},
["Kriegsschwerter der Tapferkeit"] = {
205443,
208578,
},
["Dämonische Rüstung"] = {
205444,
},
["Sternzeichen: Wolf"] = {
205445,
},
["Conversation - Kathra Fight"] = {
205450,
205451,
205452,
205453,
205454,
205455,
205456,
},
["Despawn Kitten Ping"] = {
205463,
},
["Fischen mit Raketenstiefeln"] = {
205466,
222262,
},
["Id"] = {
205477,
205535,
},
["Nathanos Talking Head: Step 2"] = {
205479,
},
["Nathanos Talking Head: Step 3"] = {
205480,
},
["Nathanos Talking Head: Step 4 Part 1"] = {
205481,
},
["Nathanos Talking Head: Step 5 Part 1"] = {
205482,
},
["Nathanos Talking Head: Step 5 Part 2"] = {
205483,
},
["Sternenexplosion"] = {
205486,
},
["Leichnam vom Zorn des Dargrul sehen"] = {
205489,
},
["Play Hub Intro Finale Scene"] = {
205490,
},
["Owlcat King Escort Dummy 1"] = {
205494,
},
["Owlcat King Escort Dummy 2"] = {
205496,
},
["Owlcat King Escort Dummy 3"] = {
205498,
},
["Kürschnereiquests neu erlernen"] = {
205500,
280520,
},
["Kräuterkundequests neu erlernen"] = {
205501,
280517,
},
["Alchemiequests neu erlernen"] = {
205502,
},
["Schmiedekunstquests neu erlernen"] = {
205503,
},
["Verzauberkunstquests neu erlernen"] = {
205504,
},
["Ingenieurskunstquests neu erlernen"] = {
205505,
},
["Owlcat King Escort Dummy 4"] = {
205506,
},
["Inschriftenkundequests neu erlernen"] = {
205507,
},
["Juwelierskunstquests neu erlernen"] = {
205508,
},
["Lederverarbeitungsquests neu erlernen"] = {
205509,
},
["Schneidereiquests neu erlernen"] = {
205510,
},
["Owlcat King Escort Dummy 5"] = {
205511,
},
["Kauterisierendes Gebräu"] = {
205516,
},
["Nathanos Talking Head: Step 4 Part 2"] = {
205519,
},
["Feldbandage"] = {
205522,
236262,
1271926,
},
["1H Weapon Equipped Passive - Dagger"] = {
205524,
},
["Zum Tode verurteilen"] = {
205531,
205616,
205619,
217376,
217377,
356690,
356692,
356712,
1293340,
},
["Nebelblitzschlag"] = {
205534,
},
["Mahlstromsäulenermächtigung"] = {
205538,
},
["Abandon Quest - Marks"] = {
205540,
},
["Oberhäuptlinge - Aufräumen"] = {
205542,
},
["Geistaura"] = {
205543,
205544,
329441,
},
["Odyns Zorn"] = {
205545,
205546,
205547,
210935,
210937,
211316,
211393,
214871,
227625,
228902,
353012,
354128,
385059,
385060,
385062,
1223155,
1223156,
},
["Wyrmi Schleck beschwören"] = {
205550,
},
["Koronaler Massenauswurf"] = {
205554,
205556,
206464,
208276,
},
["Lorna Talking Head 01"] = {
205555,
},
["Lorna Talking Head 02"] = {
205557,
},
["Lorna Talking Head 03"] = {
205558,
},
["Lorna Talking Head 04"] = {
205559,
},
["Lorna Talking Head 05"] = {
205560,
},
["Lorna Talking Head 07"] = {
205561,
},
["Coronal Ejection Visual"] = {
205563,
},
["Lorna Talking Head 06"] = {
205564,
},
["Rogers Talking Head 01"] = {
205565,
},
["Rogers Talking Head 02"] = {
205566,
},
["Rogers Talking Head 03"] = {
205568,
},
["Rogers Talking Head 04"] = {
205569,
},
["Lorna Talking Head 08"] = {
205570,
},
["Lorna Talking Head 09"] = {
205571,
},
["Kill Credit: Return to Dalaran"] = {
205575,
},
["The Dead and the Damned - Abandon"] = {
205576,
205577,
},
["Look at me"] = {
205578,
},
["Prahlen"] = {
205579,
},
["Stop looking at me"] = {
205583,
},
["Stärkungszauber des Aspiranten entfernen"] = {
205586,
},
["Ruf der Alpträume"] = {
205588,
223117,
223120,
},
["Fangklaue"] = {
205589,
208601,
208602,
},
["Caster Revamp - Precast Animation Test - Shaman"] = {
205590,
},
["Maelstrom Pillar Empowerment FX"] = {
205591,
},
["Echo der Valkyra"] = {
205592,
205593,
},
["PH - No Charge CD During Battle Cry/Berserker Rage"] = {
205597,
205620,
},
["Inneren Dämon erwecken"] = {
205598,
207128,
},
["Coming Soon"] = {
205599,
205623,
205624,
},
["Wasserbombe werfen"] = {
205600,
},
["Berauschender Sprung"] = {
205601,
},
["Stürmisches Chaos"] = {
205602,
207532,
211495,
},
["Magie umkehren"] = {
205604,
},
["Spawn Aura - Wyrmy Tunkins"] = {
205608,
},
["Miasma"] = {
205611,
212238,
272540,
341357,
341457,
358624,
358633,
358634,
377582,
1276325,
1276326,
1276327,
1276329,
1276330,
1276676,
1290231,
1290232,
},
["Geschwärzt"] = {
205612,
},
["Summon Sea Turtle Vehicle"] = {
205615,
},
["Ride Sea Turtle Vehicle"] = {
205617,
},
["Reverse Cast Ride Sea Turtle Vehicle"] = {
205618,
},
["TEST Throw Depth Charge"] = {
205622,
},
["Im Feuer gereinigt"] = {
205625,
208770,
},
["Ewige Jagd"] = {
205626,
208769,
1273319,
},
["Dämonisches Trampeln"] = {
205629,
208645,
213491,
280744,
},
["Illidans Griff"] = {
205630,
208175,
208618,
208813,
1233409,
1233417,
1233418,
1233579,
1233589,
},
["TEST Impact Depth Charge"] = {
205634,
},
["Leuchtpistole des Assassinen"] = {
205635,
},
["Teufelsseelenspalten"] = {
205646,
205811,
236543,
239352,
},
["Teuflischer Ausstoß"] = {
205649,
},
["Zeitenfluss"] = {
205653,
206819,
206828,
208640,
},
["Toravons Schneesturmbindungen"] = {
205658,
205659,
},
["Schattenfrostsplitter"] = {
205660,
208414,
341852,
},
["Wilder Elan"] = {
205673,
},
["Chronomatische Anomalie"] = {
205674,
},
["Alythess' Pyrogenik"] = {
205675,
205678,
},
["Aethrilbüschel"] = {
205685,
},
["Traumlaubbüschel"] = {
205686,
},
["Fjarnskagglbüschel"] = {
205687,
},
["Sternlichtrosenbüschel"] = {
205688,
},
["Alphatier: Basilisk"] = {
205691,
209967,
1218223,
},
["Alphatier: Gorilla"] = {
205694,
208548,
},
["Kräuterkundefalle - Blühendes Aethril"] = {
205695,
},
["'Aufladen' der Säule und 'Weg der Zerstörung' aneinanderreihen"] = {
205696,
},
["Bahre der Seelen"] = {
205702,
},
["Glimmlampe platzieren"] = {
205703,
},
["Feurige Seele"] = {
205704,
337547,
391144,
},
["Heimgesuchte Schatten"] = {
205706,
},
["Temporalkugel"] = {
205707,
212874,
213000,
213001,
216030,
216032,
216033,
227217,
376329,
},
["Kräuterkundefalle - Blühendes Traumlaub"] = {
205712,
},
["Kräuterkundefalle - Blühender Fjarnskaggl"] = {
205713,
},
["Kräuterkundefalle - Blühende Sternlichtrose"] = {
205714,
},
["Abbrechen: Zum Hain der Träume"] = {
205717,
205722,
},
["Angus Sturmbräu"] = {
205719,
},
["Regelmäßiges Ritual"] = {
205721,
214811,
},
["Roter Durst"] = {
205723,
},
["Falsches Artefakt beschwören"] = {
205724,
},
["PH - Can Attack During Aspect of the Turtle"] = {
205730,
},
["Den Undenkbaren erschaffen"] = {
205739,
},
["Schlummernde Eruption"] = {
205741,
208237,
208322,
341544,
341547,
341548,
342497,
342498,
342499,
},
["Morgalashs Aegis"] = {
205742,
205776,
},
["Himmelssprung des Kriegers - Sprung beenden"] = {
205744,
},
["\"Herr Mopsig von und zu Streuner\""] = {
205751,
},
["Lethtendris' Machtkordel"] = {
205753,
205756,
},
["Arcane Barrier Post Visual"] = {
205764,
},
["Aspect of the Turtle - Pacify Aura"] = {
205769,
},
["Quälende Fixierung"] = {
205770,
205771,
},
["Form abkühlen"] = {
205778,
},
["Metallbarren einschmelzen"] = {
205779,
},
["Quälende Detonation"] = {
205780,
205782,
205794,
},
["Metallbarren herstellen"] = {
205781,
},
["Elementar"] = {
205787,
223054,
},
["Kel'danaths Notiz 09-10"] = {
205789,
},
["Player Choice - Clear"] = {
205793,
227834,
},
["Kapuze der ewigen Verachtung"] = {
205797,
},
["Ultradichter Energieriegel"] = {
205798,
},
["Unterdrücker"] = {
205800,
},
["Bergarbeiterfalle - Teufelsschieferablagerung"] = {
205802,
},
["Bergarbeiterfalle - Enormes Teufelsschieferflöz"] = {
205804,
},
["Bergarbeiterfalle - Großes Teufelsschiefervorkommen"] = {
205805,
},
["Larry Test Polymorph Keeper"] = {
205808,
},
["Elementiumladung tragen"] = {
205810,
},
["Himmelssprung zum Hochberg"] = {
205813,
205814,
},
["Tracking Quest - Highmountain Teleport"] = {
205815,
},
["Blutrippenknochenbeinplatten"] = {
205816,
216140,
},
["Dark Secrets - Brann Instruction 03"] = {
206453,
},
["Sylvanas Attack Conversation - Intro 01"] = {
205831,
},
["Sylvanas Attack Conversation - Outro 01"] = {
205832,
},
["Greymane Attack Conversation - Intro 01"] = {
205833,
},
["Greymane Attack Conversation - Outro 01"] = {
205834,
},
["Tame Beast (Mechanical) Visual"] = {
205835,
},
["Balliste reparieren"] = {
205836,
},
["Balliste repariert"] = {
205837,
},
["Balliste beschädigt"] = {
205839,
},
["Abklatschbuckliger"] = {
205840,
},
["Ballista Spawn Effect"] = {
205841,
205845,
},
["Der Traumgang"] = {
205843,
206000,
206001,
206243,
},
["Cast - Plant Explosives"] = {
205846,
},
["Schlachtschiff zu Wasser lassen"] = {
205847,
205966,
},
["Schlachtschiff der Allianz"] = {
205860,
},
["TEST Ride Ballista"] = {
205864,
},
["TEST Ballista Vehicle Missile"] = {
205867,
},
["Schlüssel zur Rabenwehr beschwören"] = {
205873,
},
["Slam - Right Hand Aura"] = {
205879,
},
["Slam - Left Hand Aura"] = {
205882,
},
["TEST Flight Aura"] = {
205883,
},
["Entladen"] = {
205886,
221164,
369101,
413467,
1277548,
1310724,
},
["TEST Missile"] = {
205887,
},
["TEST Missile IMPACT"] = {
205889,
},
["Verhüllt"] = {
205900,
209714,
212229,
212230,
305628,
309353,
312017,
356352,
411254,
411542,
},
["Pestilenter Wuchs"] = {
205902,
205903,
205931,
},
["Volle Segel"] = {
205909,
},
["Tiefe Klomptrommel"] = {
205911,
},
["Mittlere Klomptrommel"] = {
205914,
},
["Hohe Klomptrommel"] = {
205915,
},
["Artefaktbeschwörungen wirken"] = {
205920,
},
["Steuerbordkanonen"] = {
205921,
},
["Hartroggs Aufmachung"] = {
205925,
},
["Gut gestärkt"] = {
205929,
},
["Schadenskontrolle"] = {
205932,
},
["Immunität der Legion"] = {
205940,
},
["Mal des Erzdruiden"] = {
205944,
},
["Energieerfülltes Exoskelett"] = {
205947,
},
["Hohe Boptrommel"] = {
205949,
},
["Mittlere Boptrommel"] = {
205950,
},
["Tiefe Boptrommel"] = {
205951,
},
["Zippys Kanone"] = {
205959,
206163,
},
["Heiße Luft"] = {
205960,
},
["Backbordkanonen"] = {
205961,
},
["Gas entweichen lassen"] = {
205962,
},
["Tiefe Tinktrommel"] = {
205973,
},
["Mittlere Tinktrommel"] = {
205974,
},
["Hohe Tinktrommel"] = {
205975,
},
["Schlachtschiff der Horde"] = {
205977,
},
["Verkaufen"] = {
205997,
},
["Der Traum, Spielercharaktererscheinung"] = {
206002,
},
["Simulakrum des Traums"] = {
206005,
},
["Klompruls Aufmachung"] = {
206007,
},
["Ewiger Traum"] = {
206008,
},
["Bopruls Aufmachung"] = {
206009,
},
["Tinktuls Aufmachung"] = {
206010,
},
["Cancel/Complete Scene - Druid Cheers"] = {
206018,
},
["Im Schiff"] = {
206024,
},
["Hackathon Racing Prototype (Sarah)"] = {
206025,
},
["Tinkerbell beschwören"] = {
206026,
},
["Glitzer gedenken"] = {
206028,
},
["Fauststoß"] = {
206029,
},
["Schiff zerstört"] = {
206048,
209429,
},
["Pfeildurchbohrung"] = {
206061,
},
["Alptraumset"] = {
206068,
},
["Larry Test Polymorph Nymph"] = {
206098,
},
["Das Erwachen aus dem Alptraum"] = {
206101,
206103,
206109,
207636,
207814,
},
["Jeremys 'Besitz ergreifen'"] = {
206124,
},
["Macht des Herausforderers"] = {
206150,
},
["Bürde des Herausforderers"] = {
206151,
},
["Mittlere Trommel"] = {
206156,
},
["Robusten Stein abliefern"] = {
206157,
206158,
},
["Mal des Verrats"] = {
206181,
206188,
206191,
206196,
206270,
},
["Teleport zum Postamt"] = {
206185,
260816,
260819,
},
["TURTLE 02 Bomb Create Bomb Creature"] = {
206199,
},
["Pulverfass sprengen"] = {
206202,
},
["TURTLE 06 Bomb Time Cast at Bunny"] = {
206203,
},
["Flüssiges Höllenfeuer"] = {
206204,
206219,
206554,
206555,
206561,
206611,
206616,
206621,
206622,
206624,
243503,
243527,
280263,
280264,
280265,
},
["Selbsttätige Pulverfassexplosion"] = {
206205,
},
["Powder Keg Visual Aura"] = {
206208,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Mächtiges flüssiges Höllenfeuer"] = {
206220,
206581,
206586,
209191,
},
["Mächtige Teufelsfesseln"] = {
206221,
206366,
206367,
206370,
206384,
209029,
209086,
},
["Nachtbrunnenwesen"] = {
206225,
206255,
},
["Auge von Gul'dan"] = {
206226,
207718,
209270,
209277,
209324,
209454,
209463,
209518,
211133,
272131,
272142,
340761,
340762,
340764,
342535,
342536,
342537,
1250197,
1250208,
1250265,
1276700,
},
["Zeitstoppfeld"] = {
206228,
208917,
211832,
},
["Rückkehr zur Meeresschildkröte"] = {
206240,
},
["Hypnophobie"] = {
206242,
},
["Kistenbeschwörungen wirken"] = {
206244,
},
["Seuchen-Skybox"] = {
206253,
},
["Encounter Bounds Aura (Intact Room)"] = {
206261,
},
["Erzdruide"] = {
206300,
},
["Toogus Spawn Aura"] = {
206301,
},
["Toogus Vehicle Spawn Aura"] = {
206302,
},
["Azzinoth manifestieren"] = {
206305,
221148,
221149,
221151,
226932,
227264,
227277,
227281,
},
["Gebundenen Elementar beschwören"] = {
206306,
},
["Verderbnismeteor"] = {
206308,
206341,
206369,
207849,
224508,
},
["Illusionäre Nacht"] = {
206311,
206365,
206385,
206391,
465212,
466073,
467378,
},
["Unfairer Vorteil"] = {
206317,
209417,
},
["Verderbende Verwüstung"] = {
206323,
206362,
207834,
207983,
207984,
},
["Ruf der Wildnis"] = {
206332,
336742,
359844,
361582,
361641,
361709,
361712,
362753,
362754,
},
["Thrayns Kette"] = {
206338,
281573,
},
["Mal des Malfurion"] = {
206353,
},
["Energienova"] = {
206358,
},
["Artefaktfragmente beschwören"] = {
206359,
},
["Portalerschaffung"] = {
206368,
272991,
},
["Sprudelnder Seuchentrunk"] = {
206372,
},
["Cosmetic - Spawn Legion Structure"] = {
206375,
},
["Artefaktfragmentgeschoss"] = {
206379,
},
["Tyrs Hand des Glaubens"] = {
206380,
},
["Artefaktexplosion auslösen"] = {
206381,
},
["Lichtdiebstahl"] = {
206387,
216944,
},
["PH - Healing Touch/Regrowth Reduce Swiftmend CD"] = {
206389,
},
["Status der Wiedergeburt von Zakajz"] = {
206390,
},
["Conversation - Boss Fight Start Conversation"] = {
206394,
},
["Kugel erschaffen"] = {
206395,
},
["Explosivköder"] = {
206396,
226650,
},
["Reise der Zann'esu"] = {
206397,
226852,
},
["Wächter beschwören - Brann Bronzebart"] = {
206404,
},
["Beschwörung des Wächters aufrechterhalten - Brann Bronzebart"] = {
206405,
},
["Kill Credit: The Skyhorn"] = {
206410,
},
["Marksman - Orestes Captured"] = {
206411,
},
["Kreischen der Gezeitenherrin"] = {
206413,
},
["Location Kill Criteria"] = {
206414,
},
["Death Aura: Test Location"] = {
206415,
},
["Erstes Blutvergießen"] = {
206416,
462151,
},
["Fischbombe"] = {
206417,
206419,
206421,
206422,
206423,
206425,
242043,
242046,
242048,
242052,
242054,
},
["Cancel Criteria Spell"] = {
206418,
},
["Conversation - Boss Fight Final Phase Conversation"] = {
206426,
},
["Jandvik's Last Hope Update Aura"] = {
206428,
},
["Der Kriegsbrecher"] = {
206429,
206436,
206439,
},
["Kältewelle"] = {
206431,
206432,
228365,
228366,
},
["Shadowy Ghost Cosmetic Spawn Spell Green"] = {
206435,
},
["Abandon Quest - Arms Warrior"] = {
206441,
206445,
},
["Begrüßungsaura"] = {
206443,
206449,
206450,
},
["Tränen"] = {
206447,
},
["Zauberleiste für Hinrichtung des Alten Gottes"] = {
206448,
},
["Dark Secrets - Brann Instruction 01"] = {
206451,
},
["Dark Secrets - Brann Instruction 02"] = {
206452,
},
["Boost 2.0 - Wait For Player - Cover"] = {
206454,
},
["Hinrichten!"] = {
206455,
206456,
},
["Boost 2.0 - Wait For Player"] = {
206457,
},
["Abgeschorene Seele"] = {
206458,
206822,
227042,
},
["Hess Hochberg beschwören"] = {
206461,
},
["Irdene Schläge"] = {
206463,
207727,
},
["Dark Secrets - Kill Credit A"] = {
206465,
},
["Zakajz ausgesaugt"] = {
206467,
},
["Kill Credit: Test Location"] = {
206468,
},
["Wabernden Willenbrecher entfernen"] = {
206469,
},
["TalentName"] = {
206471,
},
["Schröpfung"] = {
206473,
207690,
},
["Sucherschwarm"] = {
206474,
213238,
465204,
465205,
466147,
},
["Chaosspalten"] = {
206475,
236237,
},
["Exergie"] = {
206476,
208628,
},
["Dämonischer Appetit"] = {
206478,
210041,
},
["Aasseuche"] = {
206480,
212997,
223021,
465201,
465202,
},
["Arkanes Leck"] = {
206482,
206484,
206487,
206488,
208875,
214182,
1238002,
},
["Despawn von Legionsobjekten"] = {
206493,
206619,
},
["Phiole voll Betäubungsgas"] = {
206494,
},
["Death Aura: Crossroads Portal #1"] = {
206495,
},
["Kill Credit: Crossroads Portal #1"] = {
206496,
},
["Resonante Barriere"] = {
206497,
210296,
210336,
},
["Flammen von Sargeras"] = {
206499,
206503,
212686,
221603,
221605,
221606,
221783,
221784,
221785,
228190,
238074,
},
["Teufelsausfluss"] = {
206513,
206514,
206515,
206525,
216952,
216953,
243505,
243506,
280248,
418122,
},
["Despawn Creep"] = {
206542,
},
["Der Smaragdgrüne Traum"] = {
206556,
206812,
},
["Der Wahnsinnige"] = {
206557,
},
["Der Betreuer"] = {
206559,
208095,
208098,
},
["Der Aufräumer"] = {
206560,
206570,
},
["Gestohlenes Licht"] = {
206567,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Ansturm des Drachen"] = {
206572,
206579,
1217487,
},
["Resonantes Schlitzen"] = {
206574,
206580,
207261,
219617,
257703,
},
["Kometeneinschlag"] = {
206577,
206628,
},
["Zeitenfluss beschleunigen"] = {
206578,
},
["Zeitenfluss verlangsamen"] = {
206587,
},
["Wagen aufrichten..."] = {
206605,
209013,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Chronometrische Partikel"] = {
206607,
},
["Zeitentfesselung"] = {
206608,
206609,
206610,
219964,
219965,
219966,
},
["Ausbruch der Zeit"] = {
206612,
206613,
206614,
214049,
214050,
219982,
219984,
},
["Alptraumwurzeln"] = {
206625,
218397,
},
["Kill Credit- Wagon Bunny"] = {
206626,
},
["Kill Credit- Barrel Bunny"] = {
206630,
},
["Korn sammeln..."] = {
206631,
209039,
},
["Kiste aufräumen..."] = {
206632,
209040,
},
["Kill Credit- Crate Bunny"] = {
206633,
},
["Bank korrigieren..."] = {
206634,
209038,
},
["Kill Credit- Bench Bunny"] = {
206635,
},
["Manaausbruch"] = {
206645,
206711,
206748,
206749,
},
["Auge von Leotheras"] = {
206649,
206650,
},
["Verdunkelnde Seele"] = {
206651,
222207,
222209,
222222,
440042,
441572,
},
["Finstere Besudelung"] = {
206652,
},
["Alptraumklingen"] = {
206653,
206654,
206655,
206656,
209000,
209001,
209118,
211579,
211802,
341552,
341553,
341554,
341560,
341562,
342312,
342486,
342488,
},
["Basar der Beißsteinenklave"] = {
206659,
206660,
},
["Erfahrung eliminiert"] = {
206662,
306600,
306715,
348443,
},
["Grenzverstärkungen"] = {
206666,
206667,
},
["Despawn Kitten Ping 2"] = {
206669,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["Steine essen"] = {
206671,
},
["Essenz zertrümmern"] = {
206675,
212519,
332239,
332250,
332255,
445466,
1235731,
},
["Sengendes Brandmal"] = {
206677,
206678,
206679,
211633,
213145,
213148,
213152,
213157,
213166,
213179,
213181,
213182,
213227,
213566,
214341,
1235582,
},
["Reinigung der Natur"] = {
206681,
},
["Resonanz des Nachtbrunnens"] = {
206682,
211452,
},
["Temporale Zunahme"] = {
206683,
},
["Temporale Abnahme"] = {
206684,
},
["Kobraspeichel"] = {
206685,
264059,
},
["Boost 2.0 [Rogue|Sub] - Event - On Eviscerate With 5 Combo Points"] = {
206686,
},
["Summon Haste Add"] = {
206697,
206699,
},
["Summon Slow Add"] = {
206698,
206700,
},
["Bossflammen"] = {
206705,
},
["Skyhorn Vehicle: Maintain"] = {
206714,
},
["Survival Hunter Vehicle: Maintain"] = {
206715,
},
["Shaman Vehicle: Maintain"] = {
206716,
},
["Zufälliges Fahrzeug beschwören"] = {
206718,
211271,
},
["Teleportation aus dem Krieg der Ahnen (Hochberg)"] = {
206720,
234251,
234252,
234253,
},
["Miner Vehicle: Maintain"] = {
206721,
},
["Belagerung der Scharrfurien"] = {
206724,
206726,
},
["Player Cast Scene Summon"] = {
206734,
208443,
},
["Heilige Flammen"] = {
206735,
207036,
406545,
},
["Teufelsobelisk"] = {
206737,
206841,
206875,
210273,
229945,
229946,
229947,
229948,
229951,
229952,
229953,
229990,
353601,
353602,
353646,
},
["Schwarze Ernte"] = {
206744,
208806,
221807,
227757,
},
["Durchbrechende Flammen"] = {
206750,
206753,
224249,
},
["Zap2"] = {
206754,
},
["Random Vehicle Pre (Zone Aura)"] = {
206759,
},
["Griff des Schattens"] = {
206760,
263656,
263658,
306965,
},
["Läuternde Erneuerung"] = {
206761,
},
["Fürchterliches Kreischen"] = {
206762,
332165,
},
["Fetisch zerstören"] = {
206766,
},
["Konzentrierter Alptraum"] = {
206767,
},
["Schleimige Verderbnis"] = {
206774,
206846,
},
["Essenz abtrennen"] = {
206775,
278501,
279449,
279450,
},
["Alptraumleere"] = {
206776,
206777,
206778,
},
["Schattenverhüllung"] = {
206779,
208880,
426736,
1233735,
},
["Azurwindpaddlerritt abbrechen"] = {
206781,
},
["Verderbende Präsenz"] = {
206782,
207581,
207607,
267508,
271198,
273295,
},
["Giftiges Stück"] = {
206788,
206789,
206792,
206796,
206798,
215062,
},
["Brytag-Quests abgeschlossen"] = {
206790,
},
["Arenabande"] = {
206797,
},
["Brytags Freilassung"] = {
206800,
},
["Teuflischer Niederschlag"] = {
206803,
206804,
206959,
1233185,
1233187,
1233188,
1247163,
1247171,
1247188,
1247195,
1247199,
1247201,
},
["Astralblitz"] = {
206814,
},
["Wachsamer Schütze"] = {
206817,
236348,
},
["Läuternde Wut"] = {
206820,
206821,
206824,
206834,
215072,
},
["Alchemistische Bombe"] = {
206831,
206832,
206833,
},
["Saftiges Festmahl"] = {
206835,
206838,
207502,
207503,
207505,
},
["Blick von Vethriz"] = {
206840,
207627,
208533,
213910,
217770,
217771,
228286,
},
["Send Event - Orestes Death RP"] = {
206842,
},
["Leerenbesudelte Klinge"] = {
206845,
},
["Schädliche Wunde"] = {
206847,
212294,
227035,
227036,
227037,
},
["Berührung des Alptraums"] = {
206855,
},
["Verderbten G'Hanir aufnehmen"] = {
206858,
206859,
},
["Ursol erscheint"] = {
206862,
},
["Erwachen des Wächters"] = {
206863,
},
["Gehirnzellentoxin"] = {
206869,
206870,
206871,
},
["In die Realität wechseln"] = {
206872,
},
["Verderbnis: Unergründliche Realität"] = {
206876,
206878,
206879,
207160,
225900,
},
["Ullrs federleichte Schneeschuhe"] = {
206889,
},
["Besudeltes Wasser"] = {
206890,
},
["Zerrissene Seele"] = {
206896,
319416,
351281,
},
["Entropische Regeneration"] = {
206899,
},
["Petrichorgeschenk"] = {
206902,
},
["Verkümmern"] = {
206904,
206909,
236131,
236135,
236138,
334293,
},
["Entfesselt das Tier"] = {
206910,
},
["Willkürlicher Beschuss"] = {
206912,
208839,
209279,
},
["Abbild von Kalec beschwören"] = {
206916,
},
["Eisexplosion"] = {
206921,
213796,
213807,
},
["PH - Serendipity Has Chance To Fully Reset CD"] = {
206924,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Arkane Rüstung"] = {
206932,
206952,
221510,
},
["Blutige Vergeltung"] = {
206935,
},
["Eisiger Ausstoß"] = {
206936,
},
["Leerenklüfte"] = {
206941,
206944,
206946,
206948,
},
["Schleimgrasauslöser"] = {
206943,
},
["Eisige Nova"] = {
206949,
206953,
206954,
231205,
},
["PH Holy Words Trigger Serendipity On Other Holy Words"] = {
206950,
},
["Panzerfisch"] = {
206955,
206956,
},
["Großer Schleim"] = {
206957,
},
["Erzittert"] = {
206961,
206962,
212390,
},
["Wille der Nekropole"] = {
206967,
},
["Hüllenbruch"] = {
206972,
},
["Übles Bollwerk"] = {
206974,
},
["Wächter von G'Hanir beschwören"] = {
206979,
206981,
206982,
},
["Schattenhafter Blick"] = {
206983,
},
["Wilde Teufelsbrut"] = {
206984,
208869,
208882,
},
["Streuungsfeld"] = {
206985,
210332,
217830,
},
["Teleport: Der Hyjal"] = {
206987,
206988,
228274,
},
["Angriff auf Donnertotem"] = {
206992,
206993,
224824,
224827,
},
["Gezeiteneruption"] = {
206995,
206996,
206997,
206998,
206999,
207000,
208986,
208987,
208988,
208989,
208991,
208992,
208993,
208994,
},
["Überraschungsblitz"] = {
207001,
},
["Ursol"] = {
207007,
207937,
},
["Geschwindigkeit: Langsam"] = {
207011,
},
["Geschwindigkeit: Normal"] = {
207012,
},
["Geschwindigkeit: Schnell"] = {
207013,
},
["Herausforderung des Alphas"] = {
207017,
},
["Tadelung"] = {
207025,
},
["Quäler"] = {
207029,
240798,
},
["Tentakelpeitsche"] = {
207041,
},
["Sashj'tar Cannon Aura"] = {
207050,
},
["Sashj'tar Cannon Aura Dead"] = {
207054,
},
["Pfeifende Winde"] = {
207055,
207056,
},
["Harpune der Sashj'tar"] = {
207059,
},
["Gefrierender Nebel"] = {
207060,
222532,
222537,
239891,
},
["Mörderische Effizienz"] = {
207061,
207062,
},
["Tachyonenschub"] = {
207063,
},
["Explosion der Sashj'tar"] = {
207064,
},
["Instabile heilige Energie"] = {
207066,
},
["Titanendonner"] = {
207068,
207081,
207094,
207097,
218635,
218638,
},
["Kleine Auffüllung von 'Heiliger Zorn'"] = {
207070,
223673,
223675,
},
["Trigger at Health 34%"] = {
207075,
},
["Trigger at Health 99%"] = {
207077,
207107,
207534,
209379,
209380,
},
["Gesundheit bei 99%"] = {
207078,
},
["Gesundheit bei 34%"] = {
207080,
},
["Beschwören: Wächter von Theryn"] = {
207082,
},
["Beschwörung aufrechterhalten: Theryn"] = {
207083,
},
["Brand von 'Heiliger Zorn'"] = {
207086,
},
["Gezeitenketten"] = {
207088,
},
["_JKL - No Agro"] = {
207089,
},
["Peitschende Wellen"] = {
207092,
},
["Hand der Teufelsflamme"] = {
207098,
},
["'Heiliger Zorn' kanalisieren"] = {
207099,
},
["Kurzes Leben"] = {
207100,
},
["Teufelshände"] = {
207101,
218209,
},
["'Reaves steuern' umkehren"] = {
207102,
224977,
},
["Reaves steuern"] = {
207103,
},
["Runischer Kreislauf"] = {
207104,
221322,
},
["Health At 16%"] = {
207105,
},
["Trigger at Health 16%"] = {
207106,
},
["Health At 99%"] = {
207109,
207535,
},
["Dreifach gewebte Verbände"] = {
207112,
},
["Stapel Verbände"] = {
207115,
},
["Verzweiflung der Grube"] = {
207117,
208483,
},
["Sog der Meere"] = {
207118,
210029,
210030,
210031,
210032,
210033,
},
["Fleischbrut beschwören"] = {
207121,
},
["Mylra in Dalaran beschwören"] = {
207124,
},
["Sturmschnabel in Dalaran beschwören"] = {
207125,
},
["Eiskappe"] = {
207126,
},
["Hungernde Runenwaffe"] = {
207127,
},
["Random Power Boost Variant"] = {
207138,
},
["Läuternde Zerstörung"] = {
207141,
207327,
207328,
},
["In die Enge treiben"] = {
207144,
207149,
},
["Leereneruption"] = {
207145,
207148,
207381,
208345,
228360,
228361,
284506,
284511,
284512,
285431,
296492,
303870,
304709,
309819,
310003,
310004,
310005,
310011,
310012,
310015,
426315,
458153,
458158,
458160,
467998,
468008,
1228248,
1228250,
1228263,
1243854,
1250212,
1250214,
1250215,
1250427,
1252102,
1252104,
1252105,
1252107,
1264806,
1264931,
1264941,
1264943,
1264951,
1281524,
1282415,
1290937,
1310208,
1310209,
},
["Gespräch: Valtrois' Ankunft"] = {
207152,
},
["Schleimschnauzenpest"] = {
207156,
207157,
},
["Geben"] = {
207158,
227027,
227029,
},
["Koboldüberraschungsangriff"] = {
207159,
},
["Stärke der Monstrosität"] = {
207161,
207165,
211831,
},
["Blendender Eisregen"] = {
207167,
317898,
},
["Der Winter naht"] = {
207170,
207171,
211794,
391805,
},
["Destroy Artifact: Outlaw Rogue"] = {
207176,
},
["Destroy Artifact: Ret Paladin"] = {
207177,
},
["Destroy Artifact: Resto Druid"] = {
207178,
},
["Destroy Artifact: Vengeance Demon Hunter"] = {
207179,
},
["Mirror Image Spawn Cosmetic"] = {
207180,
},
["Destroy Artifact: Havoc Demon Hunter"] = {
207181,
},
["Mirror Image Death Cosmetic"] = {
207182,
},
["Rückeroberung des Himmelshorns"] = {
207183,
207184,
},
["Sprungrückzieher"] = {
207186,
},
["Antimagische Rückkopplung"] = {
207188,
},
["Ping Tyrande 1"] = {
207189,
},
["Anhänger: Taran Zhu"] = {
207190,
207217,
},
["Ping Tyrande 2"] = {
207191,
},
["Ping Tyrande 3"] = {
207192,
},
["Ping Tyrande 4"] = {
207193,
},
["Kell Quests Accepted"] = {
207198,
},
["Todesschwinges Waffen"] = {
207201,
207202,
207204,
207205,
},
["Frostschild"] = {
207203,
440857,
},
["Wellenbruch"] = {
207206,
},
["Ping Tyrande 0"] = {
207208,
},
["Ritual der Läuterung"] = {
207215,
},
["Artefakt zerstören: Thas'dorah"] = {
207216,
},
["Artefakt zerstören: Titanenblitz"] = {
207218,
},
["Anhänger: Der Affenkönig"] = {
207219,
},
["Anhänger: Angus Eisenfaust"] = {
207220,
},
["Anhänger: Hiro"] = {
207222,
},
["Anhängerin: Sylara Stahlsang"] = {
207223,
},
["Anhängerin: Aegira"] = {
207225,
},
["Keuchen der Auslöschung"] = {
207226,
207229,
215705,
},
["Balliste bauen"] = {
207227,
},
["Nachtbrunnen verzerren"] = {
207228,
207234,
220925,
228335,
},
["Improvisierte Harpune"] = {
207231,
},
["Anhängerin: Sturmruferin Mylra"] = {
207232,
211710,
},
["Anhänger: Lord Hydraxis"] = {
207233,
},
["Anhänger: Celestos"] = {
207235,
},
["Anhänger: Nobundo"] = {
207236,
},
["Anhänger: Rehgar Erdenwut"] = {
207237,
},
["Anhänger: Scaldius"] = {
207238,
},
["Anhänger: Lavinius"] = {
207239,
},
["Anhänger: Muln Erdenwut"] = {
207240,
},
["Schattenhafte Teilung"] = {
207244,
207249,
207297,
207299,
},
["Anhänger: Calydus"] = {
207247,
},
["Anhängerin: Jubeka Schattenbrecher"] = {
207248,
},
["Anhängerin: Kira Zornseele"] = {
207250,
},
["Anhängerin: Shinfel Pestschwur"] = {
207251,
},
["Anhänger: Zinnin Smythe"] = {
207252,
},
["Anhänger: Eredarzwillinge"] = {
207254,
},
["Mächtige Tropfen"] = {
207255,
},
["Fledermauserschaffer"] = {
207257,
},
["Drohende Verrottung"] = {
207258,
207274,
207275,
},
["Spielercharakter beschwört Vanessa"] = {
207259,
207270,
},
["Trigger at Health 5%"] = {
207262,
},
["Health At 5%"] = {
207263,
},
["Platzende Geschwüre"] = {
207264,
207267,
295878,
},
["Smaragdgrüner Geist"] = {
207266,
},
["Schwarzes Fieber"] = {
207269,
},
["Der Rat des Dunklen Titanen"] = {
207271,
},
["Todeswärter"] = {
207273,
},
["Aufdeckung von Destromath"] = {
207276,
},
["Belo'virs letztes Gefecht"] = {
207277,
207283,
},
["Arkane Abriegelung"] = {
207278,
},
["Boost 2.0 - Drop Combat"] = {
207279,
},
["Brüllen der sieben Löwen"] = {
207280,
207318,
},
["Aufstieg der Königin"] = {
207285,
207288,
},
["Suramar"] = {
207286,
455253,
},
["Set Self to Deathwarder Phase"] = {
207287,
},
["Unheiliger Angriff"] = {
207289,
},
["Einschüchterndes Starren"] = {
207293,
207488,
},
["Beschworene verschwinden lassen"] = {
207301,
208217,
256020,
259334,
267582,
304458,
305417,
},
["Artefakt zerstören: Bluttodesritter"] = {
207303,
},
["Züchtiger"] = {
207305,
},
["Destroy Artifact: Frost Death Knight"] = {
207306,
},
["Destroy Artifact: Unholy Death Knight"] = {
207307,
},
["Destroy Artifact: Balance Druid"] = {
207308,
},
["Destroy Artifact: Feral Druid"] = {
207309,
},
["Destroy Artifact: Guardian Druid"] = {
207310,
},
["Reißende Schatten"] = {
207311,
1241567,
1241569,
},
["Gespräch: Saurfang"] = {
207312,
},
["Schlickspucker"] = {
207313,
212027,
},
["Artefakt zerstören: Fangklaue"] = {
207314,
231089,
},
["Schlackeblitz"] = {
207315,
},
["Leichenschild"] = {
207319,
212753,
},
["Folter der tausend Seelen"] = {
207320,
207324,
207325,
},
["Zauberfresser"] = {
207321,
},
["Tyrande and Elothir 1"] = {
207322,
},
["Destroy Artifact: Arcane Mage"] = {
207329,
},
["Destroy Artifact: Fire Mage"] = {
207330,
},
["Destroy Artifact: Frost Mage"] = {
207331,
},
["Destroy Artifact: Brewmaster Monk"] = {
207332,
},
["Destroy Artifact: Mistweaver Monk"] = {
207334,
},
["Destroy Artifact: Windwalker Monk"] = {
207335,
},
["Destroy Artifact: Holy Paladin"] = {
207336,
},
["Destroy Artifact: Protection Paladin"] = {
207337,
},
["Destroy Artifact: Discipline Priest"] = {
207338,
},
["Destroy Artifact: Holy Priest"] = {
207339,
},
["Destroy Artifact: Shadow Priest"] = {
207340,
},
["Geist von Zephyrus"] = {
207341,
},
["Formgebung der Aldrachi"] = {
207343,
391409,
},
["Gestohlene Essenz"] = {
207345,
347046,
1244626,
1248061,
},
["Aura der Schmerzes"] = {
207347,
},
["Flutwasser"] = {
207348,
409354,
462424,
462425,
},
["Dunkle Richterin"] = {
207349,
212412,
},
["Geist im Nebel"] = {
207351,
207524,
207527,
},
["Geschärfte Kriegsklingen"] = {
207352,
},
["Liebkosung der Gezeitenmutter"] = {
207354,
209950,
},
["Panikinstinkt"] = {
207355,
208416,
},
["Erfrischende Strömungen"] = {
207356,
},
["Gezeitenbecken"] = {
207358,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Dekret der Königin"] = {
207360,
208899,
},
["Artefakt zerstören: Klingen des gefallenen Prinzen"] = {
207361,
},
["Kumulative Erhaltung"] = {
207362,
208205,
228948,
},
["Artefakt zerstören: Schlund der Verdammten"] = {
207363,
},
["Macht der Wellen"] = {
207364,
209842,
209843,
},
["Artefakt zerstören: Felo'melorn"] = {
207365,
},
["Teleport: Turm der Violetten Zitadelle (oben) - Verheerte Inseln"] = {
207368,
},
["Artefakt zerstören: Fäuste der Himmel"] = {
207369,
},
["Teleport: Turm der Violetten Zitadelle (unten) - Verheerte Inseln"] = {
207370,
},
["Teleport: Turm der Violetten Zitadelle (unten) - Totenwinde"] = {
207371,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat A - Watcher"] = {
207372,
},
["Teuflischer Himmel"] = {
207373,
225515,
},
["Teleport: Turm der Violetten Zitadelle (oben) - Totenwinde"] = {
207374,
},
["Höllenmacht"] = {
207375,
},
["Artefakt zerstören: Apokalypse"] = {
207377,
},
["Artefakt zerstören: Sense der Totenwinde"] = {
207378,
},
["Artefakt zerstören: Sichel von Elune"] = {
207379,
},
["Überfluss"] = {
207383,
207640,
396720,
396721,
1220518,
1248190,
1251294,
},
["Frühlingsblüten"] = {
207385,
207386,
},
["Peinbringer"] = {
207387,
212988,
225413,
},
["Destroy Artifact: Assassination Rogue"] = {
207388,
},
["Destroy Artifact: Subtlety Rogue"] = {
207389,
},
["Destroy Artifact: Elemental Shaman"] = {
207390,
},
["Destroy Artifact: Enhancement Shaman"] = {
207391,
},
["Destroy Artifact: Restoration Shaman"] = {
207392,
},
["Destroy Artifact: Affliction Warlock"] = {
207393,
},
["Destroy Artifact: Demonology Warlock"] = {
207394,
},
["Destroy Artifact: Destruction Warlock"] = {
207395,
},
["Destroy Artifact: Arms Warrior"] = {
207396,
},
["Destroy Artifact: Fury Warrior"] = {
207397,
},
["Destroy Artifact: Protection Warrior"] = {
207398,
},
["Totem des Schutzes der Ahnen"] = {
207399,
},
["Zauberstein von Kel'danath"] = {
207402,
207404,
207862,
223622,
223768,
224552,
224553,
},
["Withered Guardian Aura Timer"] = {
207403,
},
["Alle Artefakte zerstören"] = {
207405,
},
["Seelenschnitzer"] = {
207407,
214740,
214743,
216188,
216192,
216196,
216218,
},
["Verderbnis: Wahnsinn"] = {
207409,
},
["Leerennova"] = {
207410,
207439,
224055,
271724,
274842,
302319,
329740,
446858,
446859,
1233962,
1234195,
},
["Zakajz Phase 2 Handler"] = {
207414,
},
["Area Trigger Cylinder Increment Scale Test"] = {
207415,
},
["Mal des Alptraums"] = {
207419,
},
["Ping Tyrande 5"] = {
207425,
},
["Ping Tyrande 6"] = {
207426,
},
["Tyrande Ride AshAlah"] = {
207427,
},
["Xavarics Magnum Opus"] = {
207428,
207472,
},
["Betörter Verdorrter"] = {
207429,
},
["Energie 100%"] = {
207430,
285891,
},
["Verderbten G'Hanir anlegen"] = {
207431,
},
["Ersatz für verderbten G'Hanir erschaffen"] = {
207432,
208482,
},
["Energie 50%"] = {
207434,
},
["Temp Cleansing Orb Visual"] = {
207435,
},
["Betäubung bei entfernter Bezauberung"] = {
207436,
},
["Energie 75%"] = {
207437,
},
["Aggramars Schritte"] = {
207438,
226974,
1221407,
1221408,
},
["Credit - Breach Absorbed"] = {
207449,
211693,
},
["Heiliger Riss"] = {
207452,
},
["Kosmetische Auflösung"] = {
207454,
},
["Alptraumsaat erschaffen"] = {
207455,
},
["Fahrzeug beschwören"] = {
207456,
207506,
207574,
207575,
209635,
267258,
267453,
332712,
339160,
345064,
1250260,
1250261,
1253883,
},
["Geistreise der Flusswindung"] = {
207457,
},
["Alptraumsporen"] = {
207458,
223423,
223427,
228509,
},
["Alptraumsaat säen"] = {
207460,
207471,
},
["Jagdwette"] = {
207461,
207473,
},
["Conversation: Saurfang"] = {
207463,
207466,
207747,
207848,
214279,
214958,
216190,
216191,
216199,
216201,
216202,
216203,
216207,
216208,
216238,
216239,
216280,
216281,
216283,
216284,
216285,
216286,
216287,
},
["Große Auffüllung von 'Heiliger Zorn'"] = {
207477,
},
["Health At 35%"] = {
207479,
},
["Trigger at Health 35%"] = {
207480,
},
["Teleportation von der Geisteswanderung"] = {
207483,
},
["Bärengestalt abbrechen"] = {
207484,
},
["Abandon Aura Cancels"] = {
207485,
},
["Hunting Challenge Complete"] = {
207489,
},
["Chronometrische Überladung"] = {
207491,
},
["Fokussierte Leere"] = {
207492,
244817,
244823,
244828,
244832,
244859,
244861,
244862,
},
["Energie ausstoßen"] = {
207493,
393599,
393602,
400852,
400853,
},
["Credit - Energy Expelled"] = {
207494,
},
["Schutz der Ahnen"] = {
207495,
207498,
465022,
465023,
465024,
},
["'Fokussierte Leere' überladen"] = {
207496,
},
["In Kanone einsteigen"] = {
207497,
},
["Harpunenschlag"] = {
207499,
207500,
207504,
455430,
},
["Teufelskondensatorexplosion"] = {
207508,
},
["Aufräumen"] = {
207513,
207531,
238407,
291565,
321829,
328014,
334976,
336662,
337923,
344584,
344585,
357147,
363040,
363177,
372531,
418032,
1240460,
1250159,
},
["Trigger at Health 65%"] = {
207515,
},
["Health At 65%"] = {
207517,
},
["Trigger at Health 90%"] = {
207518,
},
["Health At 90%"] = {
207519,
},
["Schillerndes Signet"] = {
207523,
},
["Unendlicher Hass"] = {
207528,
213479,
213480,
},
["Credit - Any Needle Destroyed"] = {
207529,
},
["PH - Penance Mana Cost Reduction"] = {
207538,
},
["Darcklis Drachenfeuerdiadem"] = {
207547,
},
["Schmerztoleranz"] = {
207549,
},
["Teleportieren - Nexuskammer"] = {
207551,
208013,
211719,
},
["Totemische Wiederbelebung"] = {
207553,
255234,
},
["An'junas Trance"] = {
207555,
},
["Uthers Schutz"] = {
207558,
207559,
},
["G'Hanir, der Mutterbaum"] = {
207560,
},
["G'Hanir"] = {
207561,
207562,
207563,
},
["Der Kreischende Felsen"] = {
207571,
207572,
},
["Ruf des Mutterbaums"] = {
207582,
207583,
},
["Artefaktwissen erhöhen"] = {
207586,
219978,
227852,
236302,
236477,
236488,
236489,
236490,
240745,
243176,
243177,
243178,
243182,
243183,
243187,
245133,
},
["Ilterendi, Kronjuwel von Silbermond"] = {
207587,
207589,
},
["Verhexungsfetisch herstellen"] = {
207596,
},
["Update Player Zone Auras"] = {
207597,
},
["Heathcliffs Unsterblichkeit"] = {
207599,
},
["Schwärendes Schlitzen"] = {
207601,
},
["Unsterbliches Object"] = {
207603,
},
["Licht des Aschenbringers"] = {
207604,
},
["Kill Credit: \"Apex Predator\""] = {
207605,
},
["Ferren Marcus' Stärke"] = {
207614,
},
["Gabe der goldenen Val'kyr"] = {
207628,
378279,
393879,
},
["Fintensprung"] = {
207629,
207706,
},
["Todd Borden Tribute - Spell Visual"] = {
207632,
},
["Flüstern der Nathrezim"] = {
207633,
207635,
},
["Das Erwachen aus dem Traum"] = {
207634,
},
["Wildes Küken beschwören"] = {
207638,
},
["Summon Tak-Tak's Kite (TO Jade Forest 1)"] = {
207641,
},
["Summon Tak-Tak's Kite (TO Jade Forest 2)"] = {
207651,
},
["Kurier nach Szenario beschwören"] = {
207653,
},
["Alptraumwunden"] = {
207662,
},
["Alptraumstarren"] = {
207663,
210931,
219030,
219031,
},
["PH - Mind Blast Refreshes Shadow Word: Pain"] = {
207664,
},
["Konzentrierte Zeichen"] = {
207666,
},
["Drachenpirscher"] = {
207670,
207671,
},
["Präsenz des Wächters"] = {
207672,
},
["Energieverfolger"] = {
207677,
234632,
236630,
236633,
236634,
239338,
268745,
270561,
287213,
287243,
296465,
348739,
},
["Abstieg zum Thron der Gezeiten"] = {
207683,
},
["Fallenranke"] = {
207686,
},
["Fallenrankentotem beschwören"] = {
207687,
},
["Kaserne"] = {
207688,
218416,
227295,
282317,
285158,
},
["Dahinwelken"] = {
207689,
254360,
254361,
1269304,
},
["Ursol beschwören"] = {
207691,
},
["Cinidaria der Symbiont"] = {
207692,
},
["Symbiontenstoß"] = {
207694,
},
["Wurmdosenschwimmer"] = {
207695,
231291,
},
["Spielzeugkatzenkopfschwimmer"] = {
207696,
231319,
},
["Entenschwimmer"] = {
207698,
231341,
},
["Murlocschwimmer"] = {
207699,
231349,
},
["Übergroßer Schwimmer"] = {
207700,
},
["Mangazas Wahnsinn"] = {
207701,
},
["Verschleiern"] = {
207702,
},
["Entschleiern"] = {
207703,
},
["Dämon der Geschwindigkeit"] = {
207704,
},
["Wölfe erschaffen"] = {
207708,
},
["ChannelCastDirected"] = {
207710,
},
["Gegenstandsstufe erhöhen"] = {
207713,
208142,
211996,
211997,
240855,
240857,
240858,
428324,
436448,
436449,
436450,
436451,
436452,
436453,
436454,
440514,
440538,
1219105,
},
["Sehet die Leere"] = {
207720,
},
["Die schmerzhafte Berührung der Zwillinge"] = {
207721,
207724,
237373,
},
["Reiserucksack"] = {
207725,
},
["Kill Credit: Kira Iresoul"] = {
207726,
209987,
},
["Widerwärtiges Geschoss"] = {
207729,
},
["Ich habe, was Ihr braut!"] = {
207733,
},
["Dreckdurchtränkung"] = {
207734,
},
["Cosmetic - Combat Attack 2HL - With Impact"] = {
207735,
},
["Schattenhaftes Duell"] = {
207736,
207756,
210558,
},
["Den Untergang einläuten"] = {
207737,
},
["Lebendig verbrannt"] = {
207739,
207760,
},
["Gasmaske des Dämonenpakts"] = {
207743,
},
["Schlüssel von Kalyndras"] = {
207745,
},
["Event - Azuregos Freed"] = {
207746,
},
["Ping Storm Drake"] = {
207749,
207751,
},
["Ereignis - Azuregos geheilt"] = {
207750,
},
["Azuregos' Verwandlung"] = {
207752,
207763,
207897,
},
["Azuregos beschwören"] = {
207754,
207755,
207838,
211724,
211725,
},
["Conversation - Azuregos Greeting"] = {
207758,
},
["Dunkel"] = {
207759,
278372,
},
["Blutsteinkontrolle"] = {
207761,
209985,
},
["Alptraumserum"] = {
207764,
},
["Ayalas steinernes Herz"] = {
207767,
},
["Leereneinschlag"] = {
207768,
207813,
1223166,
1223167,
1248084,
},
["Befreiung des Grauen"] = {
207774,
207828,
},
["Fujiedas Zorn"] = {
207775,
207776,
},
["Platzregen"] = {
207778,
252159,
363895,
363897,
462486,
462488,
462603,
1252978,
},
["Ceann-Ars Wut"] = {
207779,
207780,
},
["Ritual der Winde"] = {
207781,
},
["Conversation - Azuregos Trapped"] = {
207782,
207783,
207784,
207785,
207786,
},
["Conversation - Azuregos Freed"] = {
207787,
207788,
207789,
207790,
211721,
211726,
},
["Ping Azuregos - Run to Librarium"] = {
207793,
},
["Allari die Seelenfresserin beschwören"] = {
207795,
},
["Event - Energy Boss Pre-Spawn"] = {
207797,
},
["Event - Energy Boss Spawn"] = {
207798,
},
["Göttliches Urteil erschaffen"] = {
207799,
},
["Von der Dunkelheit ergriffen"] = {
207801,
},
["Leuchtfeuersignal"] = {
207806,
},
["Trigger at Health 40"] = {
207808,
},
["React - Health Over 40"] = {
207809,
},
["Netherbindung"] = {
207810,
207811,
207812,
},
["Fläschchen der ehrwürdigen Nacht"] = {
207815,
208182,
210385,
215224,
},
["Pistolenaura"] = {
207817,
},
["Bund der Stärke"] = {
207819,
207850,
},
["Initialize - Normal"] = {
207821,
},
["Boost 2.0 - Temp - Damage Compensation"] = {
207822,
},
["Verderbende Nova"] = {
207830,
225896,
},
["Großes Trigon"] = {
207831,
},
["Konjunktion"] = {
207832,
},
["Trennung"] = {
207833,
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["Ping Azuregos - Run to Rift"] = {
207836,
},
["Conversation - Rift"] = {
207837,
211763,
},
["Event - Rift Reached"] = {
207839,
},
["Ping Azuregos - Post-Librarium RP"] = {
207840,
},
["Kakushans Sturmschuppenstulpen"] = {
207841,
207844,
},
["Kargaths geopferte Hände"] = {
207845,
207846,
},
["Teuflischer Feger"] = {
207847,
},
["Das Tier im Mann"] = {
207852,
207854,
207855,
},
["Geschwärzte Besudelung"] = {
207853,
},
["Die zweite Prüfung"] = {
207858,
},
["Verfinsterte Entladung"] = {
207859,
},
["Abbruch"] = {
207860,
208172,
210060,
},
["Sturmaura"] = {
207864,
207869,
207875,
},
["Tosen"] = {
207867,
},
["Adam's Hunter's Mark Aura Player Name"] = {
207874,
},
["PH - Blocks Generate Rage"] = {
207877,
},
["PH - Blocks Generate Rage - Energize"] = {
207878,
},
["Gefäß einfordern"] = {
207882,
208364,
},
["Klagegeistverwandlung"] = {
207884,
},
["Kristallin"] = {
207885,
309463,
},
["Erunak und Murky treffen sich"] = {
207894,
},
["Ping Azuregos - Nexus Portal RP"] = {
207896,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate"] = {
207899,
},
["Build Troop - Student of Niuzao - Ox Initiate"] = {
207900,
},
["Teleport - Nexus Vault"] = {
207901,
},
["Verteidigungsziel beschwören"] = {
207902,
},
["Eisbrechende Lavaeruption"] = {
207904,
},
["Lea als Gruppenmitglied"] = {
207905,
208528,
},
["Brennende Intensität"] = {
207906,
207907,
215813,
215815,
215816,
},
["Aft Rope Beam Beam"] = {
207910,
},
["Wolkensturzrede"] = {
207911,
},
["Bilaals Erschaffung"] = {
207916,
},
["Prüfung bestanden"] = {
207918,
},
["Verseuchte Breitseite"] = {
207920,
207978,
},
["Ping Tyrande 7"] = {
207921,
},
["Fore Rope Beam Beam"] = {
207922,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 1)"] = {
207924,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 2)"] = {
207928,
},
["Imp Hands State"] = {
207929,
},
["Spellbar Aura: Metal Bar"] = {
207931,
},
["Tränenstein der Elune"] = {
207932,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat B - Watcher"] = {
207933,
},
["Schlacke gießen"] = {
207934,
},
["Spellbar Aura: Molten Slag"] = {
207935,
},
["Spellbar Aura: Mold"] = {
207936,
},
["Edraith, Bindungen von Aglaya"] = {
207943,
},
["Zorn des Lichts, Standard"] = {
207945,
},
["Kontrollieren"] = {
207949,
211759,
251385,
251387,
251566,
255574,
263791,
272689,
321675,
442390,
},
["Sacrolashs Dunkelstoß"] = {
207952,
207953,
337111,
386986,
},
["Zurechtweisende Flammen"] = {
207960,
},
["Kill Credit: The Grey One"] = {
207962,
},
["Funke des Zorns"] = {
207966,
257298,
257299,
257300,
},
["Splitter der Exodar"] = {
207970,
},
["Volle Macht"] = {
207972,
207973,
207974,
207975,
207976,
207977,
},
["Schattenwolke"] = {
207986,
207987,
},
["Criteria: Barracks #1"] = {
207989,
},
["Cancel Aura: Barracks #1"] = {
207990,
},
["Mayla Hochberg ist in der Nähe"] = {
207992,
},
["'Zorn des Lichts', kontrolliert"] = {
207993,
207996,
},
["Auge des Wirbelnden Nethers"] = {
207994,
},
["Feuer des Wirbelnden Nethers"] = {
207995,
},
["Eisige Ketten"] = {
207997,
208003,
232730,
414191,
414192,
},
["Kälte des Wirbelnden Nethers"] = {
207998,
},
["Schock des Wirbelnden Nethers"] = {
207999,
},
["Prüfung beginnen"] = {
208000,
228814,
},
["Macht in einem Gefäß"] = {
208002,
246978,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Initiate"] = {
208016,
},
["Build Troop - Student of Xuen - Tiger Initiate"] = {
208017,
},
["Create Shipment - Troop - Monk - Chi-Ji - Crane Initiate"] = {
208018,
},
["Build Troop - Student of Chi-Ji - Crane Initiate"] = {
208019,
},
["Ping Tyrande 6.5"] = {
208020,
},
["Kill Credit: Ritssyn Flamescowl"] = {
208021,
211645,
},
["Mayla beschwören"] = {
208022,
208023,
},
["Grauhimmel beschwören"] = {
208024,
208025,
},
["Leerebindung"] = {
208026,
1243863,
1243881,
},
["Ping Azuregos - Zum Librarium rennen"] = {
208029,
},
["Katsuos Finsternis"] = {
208045,
},
["Sephuz' Geheimnis"] = {
208051,
208052,
226262,
228005,
234867,
236763,
},
["Kal beschwören"] = {
208053,
},
["Chronometrische Befreiung"] = {
208061,
},
["Tiere beschwören"] = {
208062,
},
["Angus Eisenfaust beschwören"] = {
208063,
208417,
},
["Licht von T'uure"] = {
208065,
},
["Bären beschwören"] = {
208066,
210585,
423783,
471990,
471993,
1225858,
},
["Artefakt zerstören: Zorn des Lichts"] = {
208067,
},
["'Bären beschwören' abbrechen"] = {
208070,
208074,
208077,
},
["Roc beschwören"] = {
208073,
},
["Katze beschwören"] = {
208076,
329850,
329851,
329885,
329888,
423802,
},
["Schädlicher Schattendämon"] = {
208079,
208641,
210425,
221087,
221089,
},
["Rhonins Angriffsarmwickel"] = {
208080,
208081,
},
["Sylara Schattenherz beschwören"] = {
208084,
},
["Credit - Portal Taken"] = {
208087,
},
["Schattenfrostspalten"] = {
208088,
},
["Zeitloses Manöver"] = {
208091,
},
["Kill Credit: Shinfel Blightsworn"] = {
208092,
},
["Adelee spricht mit Erunak"] = {
208096,
},
["Abbild von Kalec"] = {
208097,
},
["Koralons brennende Berührung"] = {
208099,
},
["Gespräch bei Kampfbeginn"] = {
208104,
},
["Gespräch nahe am Beginn"] = {
208105,
},
["Gespräch in der Mitte"] = {
208106,
},
["Gespräch nahe dem Ende"] = {
208107,
},
["Gespräch zu Yseras Tod"] = {
208108,
},
["Gespräch - Nexusprinz"] = {
208110,
208111,
208112,
208113,
},
["Sauer"] = {
208115,
},
["Sehr sauer"] = {
208117,
},
["Ihr macht es NUR NOCH SCHLIMMER!"] = {
208122,
},
["Cancel Tracking Aura"] = {
208124,
},
["Gemeinsamer Zauber für Abschluss/Abbruch der Legionsinvasion"] = {
208129,
},
["Dämpfenden Kristall beschwören"] = {
208132,
208136,
},
["Gemeinsamer Zauber 2 für Abschluss/Abbruch der Legionsinvasion"] = {
208138,
},
["Feuer anzünden"] = {
208143,
1275548,
},
["Anfangen"] = {
208144,
},
["Startsignal senden"] = {
208145,
228476,
},
["Lady Vashjs Griff"] = {
208146,
208147,
},
["Geistreise einblenden"] = {
208150,
},
["Cancel T1 Tracking Aura"] = {
208152,
},
["Kill Credit: Ernest Carlisle"] = {
208153,
},
["'Dämpfenden Kristall beschwören' abbrechen"] = {
208155,
},
["Zur Mesa teleportieren"] = {
208156,
},
["Nebel der Geistreise"] = {
208160,
},
["Draugr, Gurt des ewigen Königs"] = {
208161,
224166,
},
["Zum Grabmal teleportieren"] = {
208162,
},
["Sturmgebräu"] = {
208163,
208169,
208187,
218569,
218574,
233192,
},
["Gefäß freigeben"] = {
208164,
},
["Verdorrende Seele"] = {
208165,
1253842,
1253844,
1293781,
},
["Illidans Griff: Werfen"] = {
208173,
},
["Gewicht der Erde"] = {
208177,
},
["Brachland - Rettungsort 1"] = {
208178,
208180,
},
["Gemeinsamer Zauber 2 für Abschluss/Abbruch"] = {
208183,
},
["Gemeinsamer Zauber 1 für Abschluss/Abbruch"] = {
208184,
},
["Grauhornziege"] = {
208185,
},
["Dunkle Präsenz"] = {
208186,
208196,
216264,
216265,
368986,
1227624,
},
["TEMPLATE - Hearth Return Tech"] = {
208188,
},
["Der Smaragdgrüne Traumfänger"] = {
208190,
224706,
},
["Essenz der Infusion"] = {
208191,
},
["Alteisenmuskete"] = {
208193,
},
["Isolierte Wut"] = {
208194,
208201,
208203,
208211,
},
["Angeleinte Ziege"] = {
208198,
},
["Manipulierte Teufelsenergie"] = {
208199,
},
["Seil entfernen"] = {
208204,
},
["Intakte Nazjatarhaut"] = {
208207,
},
["Feline Schleicher"] = {
208209,
226014,
},
["Hiro-Ereignis speichern"] = {
208212,
208233,
208234,
208235,
208236,
},
["Norgannons Weitsicht"] = {
208213,
208215,
234797,
236373,
236374,
236375,
236380,
236430,
236431,
1221409,
1221410,
1221413,
1221414,
1221415,
},
["Skysecs Trutz"] = {
208218,
208219,
},
["Aman'thuls Weisheit"] = {
208220,
208221,
214062,
},
["Durchstoßen"] = {
208224,
208225,
261231,
261232,
273301,
277571,
301525,
301530,
301536,
301580,
301581,
323943,
341178,
341185,
1239396,
1239405,
1239407,
},
["Musketenbeschuss"] = {
208226,
208227,
},
["Doppelte Entschlossenheit"] = {
208228,
},
["Conversation: Give Elixir"] = {
208231,
},
["Summon Hiro: Summon"] = {
208238,
},
["Hiro beschwören"] = {
208239,
208421,
},
["Sprechender Kopf von Kanthor"] = {
208249,
},
["Essenz von G'Hanir"] = {
208253,
214845,
218889,
},
["Arkane Energieleitung"] = {
208274,
210466,
},
["Schwächende Verseuchung"] = {
208278,
},
["Versprechen Elunes, der Mondgöttin"] = {
208283,
},
["Macht Elunes, der Mondgöttin"] = {
208284,
},
["Alptraumform"] = {
208288,
208289,
},
["Alptraumstaub"] = {
208290,
},
["Spiegel, negativ, Klon"] = {
208293,
},
["Spiegel, negativ, Klon, einsteigen"] = {
208296,
208297,
},
["Death Aura: Rescue Site #1"] = {
208298,
},
["Kriegsklingen der Aldrachi"] = {
208299,
208300,
208301,
208302,
208325,
225107,
},
["Possessed Murloc Conversation"] = {
208309,
},
["Shared Completion/Abandon Spell 1"] = {
208311,
},
["Barrens - Portal #1"] = {
208313,
208314,
},
["Die Umklammerung des Wildformers"] = {
208319,
},
["Toranaars Widerstand"] = {
208323,
},
["Ring beschaffen"] = {
208327,
},
["Combat Logger"] = {
208328,
},
["Gedankenkontrolliert"] = {
208330,
232759,
},
["Gift hinzufügen"] = {
208331,
208333,
},
["Entziehen..."] = {
208334,
208335,
234072,
234073,
},
["Elizes ewigwährende Einhüllung"] = {
208342,
},
["Besudelte Entladung"] = {
208355,
208362,
208363,
208385,
208386,
208387,
212124,
},
["Skelettadler rufen"] = {
208357,
},
["Held der Allianz"] = {
208359,
},
["Sprengladungen anbringen"] = {
208365,
208366,
1264533,
1264627,
},
["Echos der Leere"] = {
208369,
208413,
213531,
213534,
213650,
215668,
215669,
215875,
215879,
215906,
215918,
216295,
317092,
},
["Stage 3 Intro Conversation"] = {
208377,
224967,
},
["Verschrotten"] = {
208378,
211151,
211154,
265742,
269855,
269856,
291207,
},
["End of Stage Conversation"] = {
208379,
},
["Unbezwingbarer Wille"] = {
208380,
323775,
324650,
324928,
},
["Trigger at Health 49%"] = {
208381,
},
["Nekrodunkle Finsternis"] = {
208392,
250243,
},
["Sterbend"] = {
208394,
208396,
384640,
436197,
436198,
},
["Li Li Sturmbräu beschwören"] = {
208397,
},
["Valeeras Wille"] = {
208402,
208403,
},
["Flüchtiges Schatteneis"] = {
208405,
208406,
208409,
},
["Pfeil"] = {
208407,
372516,
373099,
373100,
373102,
373103,
373104,
373105,
373115,
373117,
373118,
373119,
},
["Liadrins entfesselter Zorn"] = {
208408,
208410,
},
["Sylara beschwören"] = {
208419,
},
["Effekt der Scheibe als Reittier"] = {
208423,
},
["Alptraumschleier"] = {
208424,
209951,
209957,
},
["Stage 3 Outro Conversation"] = {
208425,
},
["Tüfteln"] = {
208428,
210922,
304824,
395769,
462835,
464961,
464963,
1250967,
1251644,
1323439,
},
["Conversation: Mayla & Ulan 01"] = {
208429,
},
["Conversation: Mayla & Ulan 02"] = {
208430,
},
["Verderbnis: Abstieg in den Wahnsinn"] = {
208431,
},
["Gang der Schattensatyrn"] = {
208436,
208440,
224914,
},
["Val'sharah - Tyrande's Choice Scene - JSB"] = {
208444,
},
["Malfurion Kill Credit"] = {
208446,
},
["Blutklaue"] = {
208451,
208465,
},
["Götze der Schatten"] = {
208462,
208463,
},
["Nekrotischer Schlag"] = {
208470,
},
["Alptraumaura"] = {
208474,
212515,
212521,
},
["Misstrauen erregen"] = {
208478,
248709,
254335,
276677,
307006,
333669,
351415,
442045,
},
["Rat beschwören"] = {
208479,
},
["Felflame Bug Test"] = {
208481,
},
["The Necrodark - Wrap Up"] = {
208487,
},
["Held der Horde"] = {
208489,
253081,
},
["Stage 4 Intro Conversation"] = {
208490,
},
["Power in a Vessel 01"] = {
208492,
},
["Power in a Vessel 02"] = {
208493,
},
["Power in a Vessel 03"] = {
208494,
},
["Krosus taucht auf"] = {
208495,
},
["~Power in a Vessel - Convesration Trigger~"] = {
208497,
},
["Earthquake Camera Shake 3s"] = {
208509,
},
["Kristallisierte Seele"] = {
208510,
},
["Tschüss Legion"] = {
208511,
},
["Stage 4 Krosus Conversation"] = {
208512,
},
["Verheerte Küste abgeschlossen"] = {
208513,
208516,
},
["Generic - Register with Target as Health Listener"] = {
208518,
},
["Generic - Unregister with Target as Health Listener"] = {
208519,
},
["Lea beschwören"] = {
208521,
},
["Cancel Lea Aura"] = {
208526,
},
["Sylvanas Attack Conversation - Intro 02"] = {
208530,
},
["Greymane Attack Conversation - Intro 02"] = {
208531,
},
["Greymane Attack Conversation - Outro 02"] = {
208532,
},
["Überspannungsschutz"] = {
208534,
},
["Smaragdgrüner Lauf"] = {
208538,
},
["Runenbollwerk"] = {
208542,
208544,
208547,
209177,
209307,
},
["Hemet Nesingwary - No Pants"] = {
208543,
},
["Gepeinigte Geister"] = {
208545,
208546,
213897,
213898,
216961,
},
["Bubble FX"] = {
208553,
},
["Vortex beschwören"] = {
208554,
},
["Ping Tyrande 1 (Horde)"] = {
208555,
},
["Ping Tyrande 2 (Horde)"] = {
208556,
},
["Ping Tyrande 3 (Horde)"] = {
208557,
},
["Ping Tyrande 4 (Horde)"] = {
208558,
},
["Aufzugvehikel beschwören"] = {
208560,
},
["Ping Tyrande 5 (horde)"] = {
208563,
},
["Ping Tyrande 6.5 (Horde)"] = {
208564,
},
["Aufzug verlassen"] = {
208565,
},
["Verderbende Essenz"] = {
208568,
208569,
317358,
1233526,
1241520,
1242262,
1242264,
1261531,
},
["Alptraumtor"] = {
208573,
208725,
},
["Kanthor Talking Head 1"] = {
208575,
},
["Kanthor Talking Head 2"] = {
208576,
},
["Kanthor Talking Head 3"] = {
208577,
},
["Nemesis"] = {
208579,
208605,
208607,
208608,
208609,
208610,
208611,
208612,
208613,
208614,
270471,
},
["Aufzugkamera"] = {
208580,
},
["Essen..."] = {
208584,
208585,
398851,
},
["Alptraumschritt"] = {
208586,
208688,
},
["Teleport: Gestaltwandlerboss"] = {
208587,
},
["Teleport: Böser Baumboss"] = {
208588,
},
["Teleport: Pestilenzdrachenboss"] = {
208591,
},
["Teleport: Drachen des Alptraumbosses"] = {
208592,
},
["Teleport: Xaviusboss"] = {
208593,
},
["Teleport: Cenariusboss"] = {
208594,
},
["Teleport: Ursocboss"] = {
208595,
},
["Gegerbter Steinbalgpelz"] = {
208596,
},
["Verzerrte Sicht"] = {
208597,
},
["Verderbende Explosion"] = {
208599,
},
["Alptraumkeuchen"] = {
208620,
},
["Ursoc's Lair: Reached Ursoc Conversation"] = {
208623,
},
["Einschläfernder Atem"] = {
208627,
},
["Einschläfernder Rauch"] = {
208629,
},
["Boot beschwören"] = {
208631,
258829,
262443,
270682,
271790,
287708,
},
["Rare Spawn Affix Selector"] = {
208636,
},
["Ersatz für Kalecs Kristall"] = {
208638,
},
["Adlerwache"] = {
208643,
},
["_JKL - Absorb Proc Test"] = {
208644,
},
["Adlerverbannung"] = {
208649,
},
["Vom Flug benebelt"] = {
208651,
},
["Alphatier: Falke"] = {
208652,
208679,
208684,
208819,
240698,
},
["Arkanetischer Ring"] = {
208659,
208666,
208675,
208807,
208808,
208809,
209330,
225650,
228877,
228881,
229107,
229109,
232881,
232882,
},
["Teleport: Kristallskorpion"] = {
208660,
},
["Teleport: Chronomatische Anomalie"] = {
208661,
},
["Teleport: Arkaner Wachposten"] = {
208662,
},
["Teleport: Zauberklinge"] = {
208663,
},
["Teleport: Schreckenslord"] = {
208664,
},
["Teleport: Astromant"] = {
208665,
},
["Teleport: Botaniker"] = {
208667,
},
["Teleport: Verdammnislord"] = {
208668,
},
["Teleport: Magistrix"] = {
208669,
},
["Teleport: Gul'dan"] = {
208670,
},
["Erzähler beschwören"] = {
208676,
215170,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Test Grip"] = {
208680,
},
["Luffawickel"] = {
208681,
},
["Medaillon des Gladiators erlernen"] = {
208682,
},
["Medaillon des Gladiators"] = {
208683,
277179,
336126,
},
["Zerrüttendes Gebrüll"] = {
208685,
},
["Formelsammlung: Umhangverzauberungen"] = {
208686,
},
["Dungeonintrokonversation"] = {
208687,
},
["Erdpeitsche"] = {
208689,
212723,
217326,
},
["Boss 03 Defeated Convo"] = {
208691,
},
["Die List des Schreckenslords"] = {
208692,
208693,
228224,
},
["Nightmare Spawn Cosmetics"] = {
208694,
},
["Formel: Leyschocker"] = {
208698,
},
["Al'Akirs Verbitterung"] = {
208699,
},
["Dryade und Treant beschwören"] = {
208700,
},
["Boot verlassen"] = {
208702,
208703,
258828,
259019,
},
["Moonbeam State World (3x)"] = {
208704,
},
["Dienst von Blutschatten"] = {
208706,
},
["Wille der Natur"] = {
208707,
},
["Mylune als Gruppenmitglied"] = {
208708,
},
["Razuvius' Lektion"] = {
208713,
},
["Doomhammer Off-hand Appearance Aura"] = {
208715,
},
["Wächter als Gruppenmitglied"] = {
208716,
},
["Welle beschwören (Mitte)"] = {
209133,
},
["Schicksalshammer in Schildhand aktiv"] = {
208717,
},
["Formelsammlung: Ringverzauberungen"] = {
208718,
},
["Echos der Großen Zerschlagung"] = {
208722,
208723,
336215,
336217,
384087,
384088,
},
["Zerschmetternder Hieb"] = {
208724,
244854,
244857,
244858,
},
["Ranken des Schmerzes"] = {
208727,
},
["Schicksalshammer in Schildhand auflösen"] = {
208729,
},
["In die Dunkelheit"] = {
208737,
360319,
363275,
363276,
},
["Emalons geladener Kern"] = {
208741,
208742,
},
["Verderbnis: Zerquetschende Schatten"] = {
208748,
208860,
},
["Ping Player Health"] = {
208752,
208753,
},
["Nobundos Erlösung"] = {
208763,
208764,
},
["Phasenverschiebung aktualisieren und Beschworene verschwinden lassen (Dämonenerschaffer)"] = {
208768,
},
["Blume"] = {
208773,
211112,
226738,
226744,
226751,
226753,
228292,
},
["Elementare Ausgleicher"] = {
208776,
208777,
},
["Wächteraura des Elchs"] = {
208781,
},
["Koltiras neugefundener Wille"] = {
208782,
208783,
},
["PH - Essence Font Channeled While Moving"] = {
208785,
},
["Uvanimor, die Unschönheit"] = {
208786,
208800,
},
["Verzauberte Festmaske"] = {
208791,
208824,
1219468,
},
["Artefakt zerstören: Ursocs Klauen"] = {
208792,
},
["Wenn Träume zu Alpträumen werden - Abbrechen"] = {
208797,
208798,
208799,
},
["Verzerrungsaura"] = {
208801,
208835,
},
["Seelenkorrosion"] = {
208802,
212140,
228265,
470218,
},
["PH - Soothing Mist Channeling Causes Instant Cast Enveloping Mist"] = {
208804,
208805,
},
["Runenstein"] = {
208811,
268500,
277867,
},
["Runenstein aktivieren"] = {
208815,
208816,
216204,
},
["Behelfsmäßiger Harnisch"] = {
208817,
208820,
},
["Quest Credit for Speaking to Tyrande at Shala'nir"] = {
208818,
},
["Stretens Wahnsinn"] = {
208821,
208822,
},
["Bionische Stabilisatoren der Mo'arg"] = {
208826,
},
["Zorn der Halbriesen"] = {
208827,
},
["Riesenhafter Zorn"] = {
208828,
},
["Wärter"] = {
208831,
209593,
212275,
},
["Kill Credit: Crossroads Portal #2"] = {
208832,
},
["Find the Book Credit"] = {
208833,
},
["Speak to Khadgar Credit"] = {
208834,
},
["Formelsammlung: Kürschnerei der Verheerten Inseln"] = {
208836,
},
["Gai Plins kaiserliches Gebräu"] = {
208837,
208840,
383700,
383701,
},
["Kaskadenschmettern"] = {
208838,
219026,
219027,
219028,
219046,
333939,
},
["Cenedril, Spiegel des Hasses"] = {
208842,
},
["In die Zeit geprägt"] = {
208861,
210745,
},
["Den Nachtbrunnen verlassen"] = {
208863,
208865,
208866,
208867,
225485,
},
["Phase anwenden"] = {
208864,
336454,
342365,
},
["Tücke der Sin'dorei"] = {
208868,
208871,
242690,
},
["Verzauberte Sinne"] = {
208874,
},
["Runenbindung"] = {
208876,
350212,
350213,
},
["Der Blick für das Wesentliche"] = {
208878,
387035,
},
["Gebietsauslöser anwenden"] = {
208879,
},
["Veri'thas Geschenk"] = {
208881,
},
["Versteinerung läutern"] = {
208883,
},
["Voodoomaske des Schattenjägers"] = {
208884,
},
["Zeitelementar beschwören - Langsam"] = {
208885,
211614,
},
["Zeitelementar beschwören - Schnell"] = {
208886,
211616,
},
["Zeitelementare beschwören"] = {
208887,
},
["Regeneration des Schattenjägers"] = {
208888,
},
["Staub des Verrats erschaffen"] = {
208889,
},
["Leugnung der Halbriesen"] = {
208892,
},
["Kill Credit: Crossroads Portal #3"] = {
208894,
},
["Fußpolster des Dämmergängers"] = {
208895,
},
["Morgenwinds Verzauberungen"] = {
208896,
},
["Alyngluts Verzauberungen"] = {
208897,
},
["Drianas Verzauberungen"] = {
208898,
},
["Harfe"] = {
208900,
},
["Zeitelementar stirbt - Langsam"] = {
208906,
},
["Mannoroths Aderlassfesseln"] = {
208908,
},
["Belebende Wut"] = {
208909,
},
["Überspringende Bande"] = {
208910,
208915,
208918,
208924,
208930,
209023,
},
["Zeitelementar stirbt - Schnell"] = {
208911,
},
["Visier der Wache"] = {
208912,
208913,
},
["Modus ändern - Zeitelementar - Langsam"] = {
208914,
},
["Modus ändern - Zeitelementar - Schnell"] = {
208916,
},
["Joel Proxmap Debug"] = {
208919,
},
["Kill Credit: \"Delivering the Goods\" Objective 2"] = {
208921,
},
["Kill Credit: \"Delivering the Goods\" Objective 3"] = {
208922,
},
["Sichere Verdammnis"] = {
208927,
213394,
},
["Totem der Gezeiten"] = {
208932,
209069,
233487,
},
["Riten des Herausforderers"] = {
208934,
},
["Nachtbrunnen"] = {
208936,
},
["Flammengeburt"] = {
208938,
},
["Astromanten-Skybox 1"] = {
208952,
},
["Astromanten-Skybox 2"] = {
208955,
},
["Boost 2.0 [All] - Begin Scenario"] = {
208956,
},
["Astromanten-Skybox 3"] = {
208957,
},
["Enthüllende Flammen"] = {
208958,
208959,
208960,
208961,
208962,
},
["Enthüllender Blizzard"] = {
208965,
208966,
208967,
208968,
208969,
},
["Funken ermächtigen"] = {
208978,
208979,
211111,
},
["Wurzeln von Shaladrassil"] = {
208980,
233665,
},
["Shaladrassils Pflege"] = {
208981,
},
["Das Opfer von Loramus Thalipedes"] = {
209002,
},
["Valeera beschwören"] = {
209003,
},
["Conversation 1: Mayruna"] = {
209004,
},
["Summon Time Elemental - Slow"] = {
209005,
},
["Summon Time Elemental - Fast"] = {
209007,
},
["Formelsammlung: Fortgeschrittene Umhangverzauberungen"] = {
209009,
},
["Kill Credit: Crossroads Portal #4"] = {
209010,
},
["Formelsammlung: Verzauberte Begleiter"] = {
209012,
},
["Formelsammlung: Fortgeschrittene Ringverzauberungen"] = {
209015,
},
["Instabile Teufelsexplosion"] = {
209019,
209024,
237173,
237174,
237654,
},
["Unterdrückender Stoß"] = {
209027,
355637,
355638,
},
["Zeitebenenwechsel"] = {
209030,
},
["Schreckensbindungen"] = {
209032,
209034,
210449,
210451,
326827,
326831,
346537,
346538,
},
["Blutige Raserei"] = {
209037,
378739,
407412,
1265063,
},
["Insigne von Rabenholdt"] = {
209041,
209043,
},
["Conversation 4: Solendra"] = {
209042,
},
["Conversation 3: Mythandros"] = {
209044,
},
["Conversation 2: Mardranel"] = {
209045,
},
["Thal'kiels Verzehr"] = {
209046,
211714,
211715,
211717,
},
["Owlkitten Perimeter (Spawn)"] = {
209048,
},
["Kill Credit: Crossroads Portal #5"] = {
209049,
},
["[DND] Start"] = {
209050,
},
["Verzerrtes Portal"] = {
209056,
209065,
},
["Avianas Arie"] = {
209057,
},
["Unheilvolle Präsenz"] = {
209058,
281718,
},
["Böses Erwachen"] = {
209059,
281719,
},
["Val'zuun beschwören"] = {
209060,
209830,
},
["PH - Marked Shot Always Hits Current Target"] = {
209061,
},
["Winde des Hyjal"] = {
209062,
209430,
},
["Stichelei von Aviana"] = {
209064,
227139,
},
["Portal zur Schattenblutzitadelle"] = {
209066,
},
["Alptraumschleier - Unterbrechung gestatten"] = {
209079,
},
["Kill Credit: Crossroads Portal #6"] = {
209081,
},
["Unberechenbare Detonation"] = {
209083,
209084,
209120,
},
["Ping Echeyakee"] = {
209096,
},
["Kill Credit: Rescue Echeyakee"] = {
209100,
},
["Alptraumsplitter"] = {
209115,
},
["Kill Credit: Rescue Regthar Deathgate"] = {
209119,
},
["Eine Zeitebene hinauf gehen"] = {
209123,
},
["Schreckenslord"] = {
209127,
209142,
209148,
},
["Entmutigt"] = {
209128,
426641,
441224,
456865,
457018,
460927,
},
["Höllentor"] = {
209129,
211325,
211326,
},
["Comet Test"] = {
209131,
},
["Wave FX"] = {
209132,
},
["Cosmetic - Layline A"] = {
209137,
},
["Platsch"] = {
209138,
395878,
},
["Kometen"] = {
209141,
},
["Blackout-Schlag"] = {
209149,
},
["Illidari Stand: Jace Beam to Demon Ward"] = {
209151,
},
["Summon Wave (Left)"] = {
209155,
},
["Summon Wave (Right)"] = {
209156,
},
["Schwärzende Seele"] = {
209158,
},
["Szene: Glimmerons Thron aufsuchen"] = {
209159,
},
["Schlangenatem"] = {
209162,
211879,
211886,
272868,
272869,
285176,
285178,
},
["Langsame Zeit"] = {
209165,
240479,
306431,
361426,
361427,
},
["Schnelle Zeit"] = {
209166,
306427,
361428,
361429,
},
["Von Welle erfasst"] = {
209167,
},
["Übergreifende Singularität"] = {
209168,
209169,
209170,
209171,
209172,
209174,
209186,
209187,
209433,
209500,
227794,
232974,
233009,
233010,
233011,
233012,
233013,
233064,
233065,
233066,
233067,
233068,
},
["Vergeltung des Behüters"] = {
209173,
211984,
},
["Partykostüm \"Vertex\""] = {
209175,
},
["Kill Credit: Crossroads Portal #7"] = {
209176,
},
["Verbotene Rune"] = {
209182,
209183,
209189,
},
["Säulenfontäne"] = {
209184,
},
["Kill Credit: Rescue Tinkerer Sniggles"] = {
209185,
},
["Teufelsverfluchte Wunden"] = {
209190,
},
["Flag Daily Cooldown Tracking Quest"] = {
209197,
},
["Auge von Tyr"] = {
209202,
214856,
387174,
},
["Partykostüm \"Motte\""] = {
209213,
},
["Partykostüm \"Zhevra\""] = {
209214,
},
["Fieber behandeln"] = {
209215,
211353,
221988,
},
["Bastion der Wahrheit"] = {
209216,
},
["Strenges Urteil"] = {
209217,
},
["Flammenweihe"] = {
209218,
379022,
},
["Teufelsvortex"] = {
209219,
},
["Unbeugsame Verteidigung"] = {
209220,
270531,
270532,
},
["PH Dodging An Attack Generates Energy"] = {
209221,
209222,
},
["Schatten vertreiben"] = {
209223,
468827,
},
["Entschlossenheit der Wahrheit"] = {
209224,
278076,
},
["Glaubensrüstung"] = {
209225,
211903,
211905,
211912,
211913,
211914,
211915,
211916,
239295,
239296,
379017,
406101,
},
["Rechtschaffener Kreuzfahrer"] = {
209226,
213570,
213571,
213572,
213573,
213574,
239293,
239294,
},
["End Cosmetic Combat Trigger"] = {
209227,
},
["Bryndaors Fesseln"] = {
209228,
209232,
},
["Verbannung nach Helheim"] = {
209241,
},
["Delphurischer Strahl"] = {
209242,
209244,
209246,
209248,
213716,
214278,
214295,
225654,
423628,
423634,
423635,
423636,
423746,
423771,
},
["Kill Credit: Defend Gold Road Tower"] = {
209243,
},
["Kill Credit: Rescue Erk"] = {
209253,
},
["Trinkhorndeckel"] = {
209256,
391370,
},
["Wirken erzwingen"] = {
209257,
212215,
216169,
216175,
262030,
},
["Ungebändigte Teufelsenergien"] = {
209261,
},
["Caster Revamp - Precast Animation Test - Mage"] = {
209272,
},
["Caster Revamp - Precast Animation Test - Druid"] = {
209273,
},
["Caster Revamp - Precast Animation Test - Priest"] = {
209274,
},
["Caster Revamp - Precast Animation Test - Warlock"] = {
209275,
},
["Mystischer Kilt des Runenmeisters"] = {
209280,
209302,
},
["Beschleunigte Zeichen"] = {
209281,
},
["Summon NPC"] = {
209283,
217285,
291279,
294053,
299503,
299897,
300115,
334461,
},
["Opfer des Gerechten"] = {
209285,
384820,
},
["Dungeon Workers Intro Rope"] = {
209286,
},
["Finstere Zerstörung"] = {
209288,
209294,
225898,
},
["Scharfseher Nobundo"] = {
209289,
},
["Duplizieren"] = {
209291,
209296,
209297,
},
["Zeitecho"] = {
209292,
281328,
},
["Lichtstreuung"] = {
209293,
},
["Partykostüm \"Phönix\""] = {
209303,
},
["Eisschicht"] = {
209304,
},
["Netherklinge"] = {
209308,
},
["End Conversation"] = {
209310,
279115,
279117,
},
["Kordel der Unendlichkeit"] = {
209311,
209316,
281263,
},
["Wave Event Intro Conversation"] = {
209312,
},
["Dungeon Workers Break Rope"] = {
209313,
209314,
},
["Leerenverzehr"] = {
209315,
209874,
243212,
250790,
1227351,
1255168,
},
["Teufelsglut"] = {
209317,
209318,
216768,
216781,
216794,
226495,
226506,
226683,
227446,
449756,
},
["Purchase the Book Credit"] = {
209321,
},
["Aasstrahl"] = {
209325,
209326,
},
["Schmerzhafte Wahrheiten"] = {
209331,
209332,
209341,
},
["Verfluchter Nebel"] = {
209333,
209339,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat B - Watcher"] = {
209335,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat A - Watcher"] = {
209337,
},
["Seelenabsorbierung"] = {
209342,
209343,
255517,
},
["Fel Orb Cosmetic"] = {
209344,
},
["Teufelskugelkanalisierung"] = {
209346,
},
["Worker Intro Convo"] = {
209347,
},
["Kill Credit: Defend Ratchet"] = {
209348,
},
["Boost 2.0 [Paladin+Priest] - Watch for Shield"] = {
209352,
},
["Boost 2.0 [Paladin+Priest] - On Shield"] = {
209353,
},
["Größenwahn"] = {
209354,
},
["Large Blue Aura with Windfury Base"] = {
209355,
226903,
},
["Reinste Magie"] = {
209359,
},
["Intro Sequence Trigger"] = {
209363,
},
["Die Val'kyr rufen"] = {
209364,
209375,
},
["Spawn Cosmetics"] = {
209367,
214746,
240130,
241351,
241353,
245088,
249105,
263443,
295107,
297562,
301016,
302083,
345265,
346791,
},
["Schlurfender Schlag"] = {
209370,
356234,
},
["Kill Credit: Rescue Wenikee Boltbucket"] = {
209373,
},
["Boss 01 Intro Convo"] = {
209374,
},
["Duldsamer Getreuer"] = {
209376,
},
["Totem des Windzorns - Passiv"] = {
209386,
},
["Sickernde Verderbnis"] = {
209387,
212855,
226471,
430179,
430183,
430186,
433067,
458017,
},
["Bollwerk des Ordens"] = {
209388,
209389,
},
["Boss 01 Intro Ularogg Cast"] = {
209390,
},
["Kill Credit: Crossroads Portal #8"] = {
209391,
},
["Zeichen der Bindung"] = {
209393,
319743,
327409,
},
["Boss 01 Intro Emerge"] = {
209394,
},
["Seele"] = {
209399,
283999,
291794,
323674,
413043,
},
["Jaulon pingen - Territorium ausweiten"] = {
209401,
},
["Kill Credit: Defend Oil Rig"] = {
209403,
},
["Magie versiegeln"] = {
209404,
},
["Oneths Intuition"] = {
209405,
209406,
},
["Oneths Vermessenheit"] = {
209407,
},
["Event Trigger w/Validator"] = {
209408,
},
["Kugel des Einbruchs der Nacht"] = {
209410,
},
["Kill Credit - Arch-Desecrator Malithar"] = {
209411,
},
["Unterdrücken"] = {
209413,
212773,
257403,
334542,
334544,
334554,
334556,
334562,
338406,
351338,
418711,
431157,
},
["PH - Ferocious Bite Refreshes Rake/Thrash Duration Below 25%"] = {
209414,
},
["Startalon Summon w/Validator"] = {
209415,
},
["Mayruna Ping w/Validator"] = {
209416,
},
["Flussmähnenarznei"] = {
209418,
},
["Shivankanalisierung"] = {
209419,
},
["Grünhauts durchnässte Handfesseln"] = {
209420,
209423,
},
["Shivankanalisierungsgeschoss"] = {
209421,
},
["Silberhauer beschwören"] = {
209422,
},
["Dummy Ping Solendra and Mythandros"] = {
209424,
},
["Mörser und Stößel erschaffen"] = {
209425,
},
["Geisterschiff vom Stapel laufen lassen"] = {
209428,
},
["Caster Revamp - Precast Animation Test - Right"] = {
209431,
},
["Caster Revamp - Precast Animation Test - Left"] = {
209432,
},
["Flammenhände"] = {
209435,
},
["Blutiger Zyklon"] = {
209436,
},
["Firework Launcher Anim Switcher"] = {
209437,
},
["Arkane Hände"] = {
209438,
},
["Blutstropfen"] = {
209439,
209440,
209446,
277982,
278059,
},
["Textabklingzeit"] = {
209442,
},
["Alptrauminfusion"] = {
209443,
209444,
},
["Teufelsfeuerkanalisierung"] = {
209448,
212361,
},
["Kopfdieb"] = {
209449,
260065,
},
["Unvergleichliche Bindungen des Sonnenkönigs"] = {
209450,
},
["Kael'thas' ultimative Fähigkeit"] = {
209455,
},
["Seelenkugelheilung"] = {
209456,
},
["Von Grash aufgehoben werden"] = {
209457,
},
["dummy string ID"] = {
209458,
},
["Unendliche Wut"] = {
209459,
347416,
347417,
347519,
},
["Arbeiter bedauert Fallenlassen des Seils"] = {
209461,
},
["Einer gegen Viele"] = {
209462,
429637,
450988,
},
["Gestörtes Blut"] = {
209466,
209467,
},
["Berührung der Verderbnis"] = {
209469,
},
["Instabiler Oculus"] = {
209470,
209475,
209486,
209491,
209503,
209505,
209506,
},
["Schmetterschläge"] = {
209472,
467274,
},
["Vollstrecker von Tyr"] = {
209474,
209478,
378285,
378286,
420426,
},
["Wilde Detonation"] = {
209477,
},
["Aquatische Lounge"] = {
209479,
},
["Thoradins Macht"] = {
209480,
},
["Harpune der Valarjar"] = {
209482,
209488,
},
["Taktischer Vorstoß"] = {
209483,
209484,
327832,
328334,
330961,
346528,
},
["Zertrampelt werden"] = {
209487,
},
["Mächtiges Auge von Gul'dan"] = {
209489,
211107,
211132,
211152,
221728,
221731,
},
["Die Schwäche ausnutzen"] = {
209494,
383162,
},
["Schreckensdorn"] = {
209496,
},
["Schimmernder Eisendorn"] = {
209497,
},
["Geweihter Dorn"] = {
209498,
},
["Flammendorn"] = {
209499,
},
["\"Das Höllikt\""] = {
209501,
},
["Schockinator"] = {
209502,
},
["Feuerbrand kosmetisch"] = {
209504,
},
["Seelenfaser"] = {
209507,
},
["Makellose Faser"] = {
209509,
},
["Wasserzeichen"] = {
209510,
},
["Straszanzeichen"] = {
209511,
},
["Unterbrechende Energie"] = {
209512,
224572,
},
["Leichenfressender Wurm"] = {
209513,
},
["Navarrogg blockiert den Durchgang"] = {
209517,
},
["Laterne"] = {
209519,
218349,
218358,
265934,
322726,
},
["Uralte Künste der Nebelwirker"] = {
209520,
233502,
},
["[DNT] Cup Throw Missile"] = {
209521,
},
["[DNT] Cup Throw Summon"] = {
209522,
},
["Signalisieren..."] = {
209523,
209524,
258830,
258831,
},
["Lebenslänglich"] = {
209526,
209530,
209547,
},
["Anarchie"] = {
209527,
},
["Licht der Titanen"] = {
209528,
209539,
209540,
378405,
378412,
},
["Teufelsverderbtes Blut beschwören"] = {
209529,
},
["Ausguckausrufkonversation"] = {
209531,
},
["Market Intro Convo"] = {
209536,
},
["Boot signalisieren"] = {
209537,
},
["Geduld"] = {
209538,
},
["Berührung von Zakajz"] = {
209541,
209933,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat A - Watcher"] = {
209542,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat B - Watcher"] = {
209543,
},
["Machterfüllter Feuerbrand"] = {
209546,
},
["Wille des ersten Königs"] = {
209548,
209553,
},
["Schwelender Brand"] = {
209549,
},
["Boss Death Conversation"] = {
209552,
},
["Fokus im Kampf"] = {
209554,
},
["Boros auslösen"] = {
209555,
},
["Periodic Skeleton Summon 1"] = {
209556,
},
["Periodic Skeleton Summon 2"] = {
209557,
},
["Conversation: Gryan Stoutmantle"] = {
209558,
209875,
209970,
210021,
210201,
214092,
214102,
217624,
217625,
217630,
217631,
217633,
217635,
217638,
217639,
217653,
217654,
217657,
217658,
217660,
217661,
217662,
217663,
},
["Defensivmaßnahmen"] = {
209559,
},
["Segen verstärken"] = {
209562,
209883,
},
["Dämonenstahlsteigbügel"] = {
209563,
209564,
233043,
},
["Verderbtes Blut von Zakajz"] = {
209566,
209567,
209569,
},
["Exotherme Freisetzung"] = {
209568,
209571,
},
["Tahustein erschaffen"] = {
209570,
},
["Leerenspalten"] = {
209573,
209700,
1262335,
1280928,
},
["Emote zum Fehlschlag des Spielercharakters"] = {
209575,
227053,
},
["Benutzen - Richtiges Grab"] = {
209576,
},
["Kriegsbrecher"] = {
209577,
214870,
262161,
404529,
405698,
1223103,
1223108,
1223110,
},
["Strom'kars Reichweite"] = {
209579,
209732,
209733,
},
["Zauber"] = {
209580,
311916,
},
["Debug Speed Boost"] = {
209581,
},
["Wurmannäherungskonversation"] = {
209582,
},
["Zenfokustee"] = {
209584,
468430,
},
["Kill Credit: \"Estate Jewelry: Fascinating Fascinators\""] = {
209585,
},
["Helhund beschwören"] = {
209586,
},
["Komprimierte Zeit"] = {
209590,
209591,
209594,
},
["Temporalyse"] = {
209595,
209596,
209623,
},
["Konflexive Explosion"] = {
209597,
209598,
209599,
},
["Teufelslord"] = {
209600,
209601,
212292,
},
["Klingenwoge"] = {
209602,
209613,
209667,
211335,
211337,
},
["Königinnenopalschleife"] = {
209603,
209606,
209609,
},
["Königinnenopalanhänger"] = {
209604,
209607,
209610,
},
["Schattenrubinband"] = {
209605,
209608,
209611,
},
["Windabbild"] = {
209614,
},
["Ablation"] = {
209615,
},
["Rekursion"] = {
209620,
209621,
},
["Alptraumpsychose"] = {
209622,
},
["Boss 03 Intro Mystic Cast"] = {
209625,
},
["Aufdeckung von Akaari"] = {
209626,
},
["Summon Creep Area Trigger"] = {
209627,
209631,
209734,
209735,
209880,
209889,
209916,
209917,
210178,
210179,
210404,
210405,
211806,
216126,
216127,
219165,
232868,
234690,
234691,
250816,
255603,
255604,
264691,
272750,
272751,
281849,
300118,
300119,
312475,
312476,
326000,
326001,
351051,
351052,
},
["Durchbohrender Windstoß"] = {
209628,
209630,
209671,
209675,
210534,
},
["Boss 03 Intro Convo"] = {
209629,
},
["Nach Dalaran reisen"] = {
209633,
209634,
},
["Inquisitor"] = {
209637,
212293,
},
["Conversation - Tomb Corruption - Precast"] = {
209638,
},
["Conversation - Pummeling Tendrils"] = {
209639,
},
["Conversation - Pummeling Tendrils - Precast"] = {
209640,
},
["Boss 03 Intro Emerge"] = {
209641,
},
["Boss 03 Intro Eats Mystic"] = {
209642,
},
["Leysteinboje"] = {
209645,
},
["Summon Orik 1"] = {
209652,
},
["Summon Orik 2"] = {
209653,
},
["Summon Orik 3"] = {
209654,
},
["Summon Tahu 1"] = {
209655,
},
["Summon Tahu 2"] = {
209656,
},
["Summon Tahu 3"] = {
209657,
},
["Massenmahlung - Aethril"] = {
209658,
},
["Massenmahlung - Traumlaub"] = {
209659,
},
["Massenmahlung - Fuchsblume"] = {
209660,
},
["Massenmahlung - Fjarnskaggl"] = {
209661,
},
["Massenmahlung - Sternlichtrose"] = {
209662,
},
["Summon Gorvold 1"] = {
209663,
},
["Massenmahlung - Teufelswurz"] = {
209664,
},
["Summon Gorvold 2"] = {
209665,
},
["Summon Gorvold 3"] = {
209666,
},
["Ich bin Sharas'dal, Szepter der Gezeiten"] = {
209668,
},
["Filterinstandsetzung - Destillate und Stoff nehmen"] = {
209669,
},
["Kill Credit: \"Estate Jewelery: A Braggart's Brooch\""] = {
209673,
},
["Schneidender Mahlstrom"] = {
209676,
209678,
209741,
209742,
214980,
214985,
},
["Krabbeln"] = {
209679,
209681,
},
["Conversation - Ghost Vrykul Ritual"] = {
209680,
},
["Navarrogg springt ins Loch"] = {
209682,
},
["Sharas'dal, Szepter der Gezeiten"] = {
209684,
209685,
},
["Kill Credit: Galius Miremoore"] = {
209686,
},
["DH_Template_Basic"] = {
209688,
},
["Druide der Klaue"] = {
209690,
215200,
215202,
215203,
439460,
},
["Chromatisches Exoskelett"] = {
209691,
},
["Toben!"] = {
209694,
209697,
210972,
263571,
1251429,
},
["Erzwungene Beichte"] = {
209695,
328330,
328331,
},
["Boss 04 Intro Convo"] = {
209698,
},
["Boss 04 Defeated Convo"] = {
209702,
},
["Vrykul Ghost Scene"] = {
209705,
},
["Frostherz"] = {
209707,
209721,
287460,
287461,
289220,
289221,
},
["Bund der Gerissenheit"] = {
209712,
209713,
},
["Bund der Grausamkeit"] = {
209717,
209719,
},
["Bund der Flamme"] = {
209722,
209723,
},
["Alptraumeichhörnchen beschwören"] = {
209724,
},
["Complete Scene - Vrykul Ghost Scene"] = {
209726,
},
["Beschützer des Hains"] = {
209730,
209731,
},
["Boros beschwören"] = {
209737,
209845,
217789,
},
["Akaari Empowerment FX"] = {
209739,
},
["Aura des Mondkin"] = {
209740,
209746,
},
["Gespräch am Portal nach Hause"] = {
209743,
},
["Erfrischende Flammen"] = {
209744,
209745,
},
["Teufelsfoliant"] = {
209756,
211082,
},
["Läutern..."] = {
209765,
209767,
234079,
234080,
},
["Blutschlunds Biss"] = {
209782,
209783,
209784,
209786,
220901,
426591,
426592,
426593,
1269217,
1269674,
1309274,
1309309,
},
["Eiskalter Pfeil"] = {
209789,
209790,
},
["T.N.T."] = {
209793,
},
["Ping NPCs for Defeat"] = {
209796,
},
["Reißzähne des Verschlingers"] = {
209809,
209810,
209816,
209817,
209818,
209819,
},
["Arcane Shield State (Pink)"] = {
209811,
},
["Ping Azuregos"] = {
209821,
},
["Spinnling zerquetschen"] = {
209828,
},
["Arcane Web Beam (Boss)"] = {
209833,
},
["Arcane Web Beam (Trash)"] = {
209834,
},
["Akaaris Seele"] = {
209835,
209836,
209837,
212204,
},
["Brennende Diffusion"] = {
209839,
},
["Boros kommt an"] = {
209844,
},
["Eiszapfenbeschuss"] = {
209846,
209847,
209848,
210996,
211001,
211003,
},
["Cancel Boros"] = {
209850,
},
["Nekrotische Wunde"] = {
209858,
223929,
233409,
356528,
357610,
458212,
},
["Vulkaneruption"] = {
209860,
209861,
209862,
},
["Schwerkraft"] = {
209863,
209864,
209865,
209866,
},
["Scherwind"] = {
209867,
209868,
216748,
216749,
},
["Minenlorenkristalle"] = {
209876,
},
["Doug Test - Teleport"] = {
209877,
},
["Custom AI - Player Aura"] = {
209878,
},
["Time Elemental Dies - Slow"] = {
209881,
},
["Time Elemental Dies - Fast"] = {
209882,
},
["Khadgars Haar erschaffen"] = {
209886,
},
["Servierer"] = {
209887,
216452,
251140,
280936,
299038,
301745,
466054,
},
["Flucht vom Eingang"] = {
209888,
},
["Abandon Quest - Prot Paladin"] = {
209890,
209891,
},
["Aktives Gefäß beschwören"] = {
209894,
},
["Force Cast Summon Vessel"] = {
209896,
},
["Dienermaske"] = {
209898,
},
["Serviererin"] = {
209901,
216450,
},
["Opferung des Fanatikers"] = {
209902,
209906,
},
["Grash fixieren"] = {
209903,
},
["Römms"] = {
209904,
224666,
},
["Alpträume verschwinden lassen"] = {
209909,
},
["Alptraumgespinst"] = {
209915,
},
["Magmabrecher"] = {
209920,
209921,
209926,
209930,
216368,
},
["Alptraumkanalisierung"] = {
209925,
225565,
},
["Kugel kosmetisch"] = {
209927,
},
["Kriechender Alptraum"] = {
209928,
210279,
210280,
},
["Wassersphären"] = {
209929,
209931,
209935,
209937,
209938,
209939,
209998,
},
["Wässrige Kugeln herbeizaubern"] = {
209934,
},
["Umklammerung des Alptraums"] = {
209941,
212240,
},
["Verbündete aus den Wassersphären bewegen"] = {
209942,
},
["Scenario - Summon Orik 1"] = {
209943,
},
["Lespin beschwören"] = {
209944,
},
["Scenario - Summon Orik 2"] = {
209945,
},
["Scenario - Summon Orik 3"] = {
209946,
},
["Ranas Widerstand"] = {
209949,
},
["Scenario - Summon Cato 1"] = {
209952,
},
["Scenario - Summon Cato 2"] = {
209953,
},
["Scenario - Summon Cato 3"] = {
209954,
},
["Summon Lespin Flunky 1"] = {
209955,
},
["Summon Lespin Flunky 2"] = {
209956,
},
["Reisegestalt: Hirsch"] = {
209959,
},
["Gespräch: Gryan Starkmantel"] = {
209961,
},
["Sylendra befreien"] = {
209962,
},
["Kristallwandkollision"] = {
209963,
209964,
},
["Ablativer Impuls"] = {
209971,
},
["LOS Blocker"] = {
209972,
209974,
},
["Abladierende Explosion"] = {
209973,
211799,
},
["Hält ein Weinglas"] = {
209976,
},
["Altar von Malorne untersuchen"] = {
209977,
},
["Broll Bärenfell beschwören"] = {
209978,
210183,
212687,
},
["Gedanken kontrollieren"] = {
209983,
},
["Vorbereiteter Manastaub"] = {
209988,
},
["Machtwort: Abbitte"] = {
209990,
},
["Exit Elevator (Cancel Scene)"] = {
209992,
},
["Cancel Execute Bar"] = {
209996,
},
["Setzen"] = {
210001,
210518,
271243,
279054,
},
["Klingenstacheln"] = {
210003,
},
["General Trigger 46 to Hunter NPCs"] = {
210006,
},
["Verstärktes Leyelixier"] = {
210007,
},
["General Trigger 98 to Boss"] = {
210009,
},
["Boros aufrechterhalten"] = {
210010,
},
["Boros aktivieren"] = {
210011,
},
["Rettung von ganz oben"] = {
210016,
},
["Epocherische Kugel"] = {
210022,
210023,
210024,
210275,
210577,
210578,
210581,
210582,
210588,
210589,
210591,
210592,
211618,
213739,
213955,
213956,
225655,
228944,
228949,
1261444,
},
["Scenario - Summon Orik 1a"] = {
210036,
},
["Scenario - Summon Cato 1a"] = {
210043,
},
["Azshara's Power - Abandon Teleport"] = {
210044,
},
["Azshara's Power - Abandon"] = {
210045,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat A - Watcher"] = {
210051,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat B - Watcher"] = {
210052,
},
["Großer Segen des Schutzes"] = {
210054,
210059,
},
["Set Self to Slumbering Nightmare Phase"] = {
210058,
},
["NPCs Jumps Down Hole of Dungeon Intro"] = {
210061,
},
["Insigne ersetzen"] = {
210062,
},
["Spielercharakter freigegeben"] = {
210063,
212420,
},
["Die Halle der Schatten betreten"] = {
210064,
212422,
},
["Teleport: Hinterland"] = {
210066,
},
["Manawraith Cosmetic Channel"] = {
210069,
},
["Boost 2.0 [Warlock] - Pause Regen & Burn Mana"] = {
210070,
},
["_JKL - Live update crash test"] = {
210071,
},
["_JKL - live update crash test 2"] = {
210072,
},
["Teleport: Feralas"] = {
210073,
},
["Uralte Energie"] = {
210075,
},
["Anflug auf Teleport überspringen"] = {
210076,
},
["Ysondres Siegel entfernen"] = {
210078,
},
["Jorach beschworen"] = {
210082,
},
["Omas Leuchtfeuer"] = {
210084,
},
["Before We're Overrun: Doom Commander Beliash Dies 01"] = {
210087,
},
["Before We're Overrun: Taking Power 02"] = {
210091,
},
["Ping Illidari"] = {
210096,
},
["Zellentürschlüssel"] = {
210097,
},
["Jace Darkwaver Credit"] = {
210098,
},
["General Trigger 10 to Allies"] = {
210100,
},
["Hidden No More: Fel Lord Caza Dies 01"] = {
210101,
},
["Waren"] = {
210106,
211129,
},
["Hidden No More: Taking Power 02"] = {
210107,
},
["General Trigger 16 to Allies"] = {
210111,
},
["Emperor's Gift - Abandon"] = {
210114,
},
["Emperor's Gift - Abandon Teleport"] = {
210115,
},
["Massenmahlung - Yserallinensamen"] = {
210116,
},
["Shadowy Ghost Visual V2"] = {
210118,
},
["Kältekegelattrappe"] = {
210120,
},
["Hinweis 2 untersuchen"] = {
210123,
},
["Frostblitzattrappe"] = {
210127,
},
["Leuchtende Laterne"] = {
210129,
211095,
},
["Trampelnder Sturmangriff"] = {
210131,
272272,
277530,
288518,
1255712,
1256086,
1257330,
1299674,
1299675,
1299676,
1299677,
1299679,
},
["Der Wahrheitshüter"] = {
210132,
210133,
},
["Windhände"] = {
210140,
},
["Xavius hält die Tränen"] = {
210142,
},
["Fußabdrücke: Unsichtbar"] = {
210149,
},
["Toxinauswurf"] = {
210150,
210159,
210164,
210166,
217828,
217851,
224719,
},
["Todesfeger"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["Footprints: See Aura"] = {
210163,
},
["Getränk der Lunastres herstellen"] = {
210169,
},
["Kill Credit: Choose a Sixth"] = {
210174,
210175,
},
["Die Halle der Schatten verlassen"] = {
210176,
212425,
},
["Stachelbewehrter Schild"] = {
210177,
213512,
277505,
},
["Neugründung des Rates"] = {
210181,
},
["Blaue Flamme Spezial"] = {
210182,
},
["Rana Großhuf beschwören"] = {
210185,
210186,
},
["Auswahl abbrechen"] = {
210188,
},
["Schwingen der Legion"] = {
210189,
},
["Leerengestalt 4"] = {
210196,
},
["Leerengestalt 3"] = {
210197,
},
["Leerengestalt 2"] = {
210198,
},
["Leerengestalt 1"] = {
210199,
},
["Übler Gestank"] = {
210202,
411473,
},
["Wahnsinnsstufe 1"] = {
210203,
},
["Wahnsinnsstufe 2"] = {
210204,
},
["Infested Mind - Immunity Aura"] = {
210207,
},
["Nachtwächter beschwören"] = {
210208,
210209,
210210,
210211,
},
["Glyphe löschen"] = {
210212,
},
["Kosmetisch - Tahu-Geistkanalisierung"] = {
210218,
},
["Conversation: Ritssyn's Speech"] = {
210221,
},
["Jubeln"] = {
210224,
216474,
241842,
387703,
418836,
419063,
436796,
453793,
453801,
453807,
466499,
1266756,
},
["General Trigger 15 to Allies"] = {
210225,
},
["Alptraumentladung"] = {
210227,
210234,
210236,
},
["Triefende Fangzähne"] = {
210228,
210229,
269788,
1280934,
1280935,
},
["Teleport nach Ulduar"] = {
210240,
292589,
},
["Schmerzensnetz"] = {
210242,
210245,
210254,
215288,
215300,
215303,
215307,
218656,
233485,
},
["Conversation: Golarb's Speech"] = {
210244,
},
["Kaya halten"] = {
210246,
},
["Alle Anhänger verschwinden lassen"] = {
210247,
},
["Leuchtfeuer deaktivieren"] = {
210253,
},
["Segen des Refugiums"] = {
210256,
},
["Deaktiviert"] = {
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
["Leerenparalyse"] = {
210258,
},
["General Trigger 20 to Allies"] = {
210259,
},
["Arkanes Wachstum"] = {
210260,
},
["Alptraumtod"] = {
210262,
},
["Verderbnis manifestieren"] = {
210264,
},
["Pigment mischen"] = {
210267,
},
["Boss Reveal Scene: Prot Paladin"] = {
210269,
},
["Durchnässte Schriftrolle"] = {
210270,
211087,
},
["Cancel/Complete Scene - Prot Paladin Boss Reveal"] = {
210271,
},
["Uralte Schutzmaßnahmen"] = {
210272,
226021,
227115,
227116,
302664,
},
["Paralysepulver"] = {
210274,
210276,
210381,
},
["Alptraumhimmel"] = {
210278,
},
["Gehärtete Schale"] = {
210282,
240315,
},
["Spinnenstart"] = {
210284,
},
["Alptraumschrecken beschwören"] = {
210289,
},
["Alptraumgestrüpp"] = {
210290,
210311,
210312,
210315,
210316,
210331,
210337,
214308,
225808,
},
["Spinnenverwandlung"] = {
210292,
226055,
228523,
},
["Vogelverwandlung"] = {
210293,
226039,
228513,
},
["Göttliche Gunst"] = {
210294,
210303,
460422,
1270916,
},
["Wahnsinnskreislauf"] = {
210297,
},
["Boost 2.0 [Hunter|Beast] - Set CD for BW for practice"] = {
210298,
},
["Leerengestaltbasis"] = {
210299,
},
["Ein ungebrochener Ring - Teleport abbrechen"] = {
210300,
},
["Ein ungebrochener Ring - Abbrechen"] = {
210301,
},
["Stachelschwarm"] = {
210302,
},
["Die Verwundeten tragen"] = {
210304,
},
["Megafrostkanalisierung"] = {
210306,
},
["Nachtflügelgestalt"] = {
210308,
},
["Verwandlungsauflösung"] = {
210309,
},
["Golden Ghost Visual V2"] = {
210310,
},
["Zwielichttrance"] = {
210313,
},
["Erste Rache"] = {
210318,
},
["Aura der Rache"] = {
210323,
210324,
},
["Gezeitenungetüm getötet"] = {
210325,
},
["Arachnidengestalt"] = {
210326,
226020,
},
["Netzkrabbler"] = {
210327,
210644,
224833,
},
["Verunstalten"] = {
210329,
210330,
},
["Glyphe 'Wildes Chamäleon'"] = {
210333,
225532,
},
["Wildes Chamäleon"] = {
210334,
},
["Schreckensdornen"] = {
210340,
210342,
210601,
},
["Herbstliches Wachstum"] = {
210343,
},
["Rezept: Glyphe 'Knisternde Flamme'"] = {
210344,
},
["Aura der Schreckensdornen"] = {
210346,
},
["Manakätzchen beschwören"] = {
210348,
},
["Anhängerin: Zen'tabra"] = {
210349,
},
["Anhänger: Naralex"] = {
210350,
},
["Anhänger: Broll Bärenfell"] = {
210351,
},
["Anhängerin: Sylendra Hainsang"] = {
210352,
},
["Der Gruppe beitreten - Jace"] = {
210353,
212211,
},
["Anhänger: Funkelchen"] = {
210354,
},
["Anhängerin: Mylune"] = {
210355,
},
["Anhänger: Hamuul Runentotem"] = {
210356,
},
["Anhänger: Remulos"] = {
210357,
},
["Rückkehr nach Dalaran"] = {
210358,
210359,
210360,
211980,
213022,
},
["Allgemeiner Auslöser 99 für Verbündete"] = {
210364,
},
["Unsichtbarkeit?"] = {
210365,
},
["Erstes Wirken der Vogelverwandlung"] = {
210366,
},
["Spinnling ergreifen"] = {
210367,
},
["Dunkelste Stunde"] = {
210378,
210391,
331492,
331493,
331497,
337539,
},
["Ansturm des Lichts"] = {
210379,
212629,
},
["Permeliative Folter"] = {
210382,
210384,
210386,
210387,
210406,
210409,
210445,
210456,
210458,
211258,
211259,
211260,
211261,
225653,
},
["Folge mir, süße kleine Kreatur"] = {
210389,
210390,
},
["Verdorrten Gefangenen beschwören"] = {
210392,
},
["Feendrachen beschwören"] = {
210393,
219201,
},
["Vergiftetes Fläschchen"] = {
210397,
},
["Pfeil entfernen..."] = {
210402,
},
["Zeryxia verwandeln"] = {
210403,
},
["Return of the Light - Abandon Teleport"] = {
210419,
},
["Summon Anarys Actor Female"] = {
210420,
},
["Unvorbereitet"] = {
210421,
},
["Artefakt zerstören: Heiligpriester"] = {
210423,
},
["Return of the Light - Abandon"] = {
210424,
},
["Yseras Traumtrank"] = {
210427,
},
["Kamerawackeln - Gering"] = {
210428,
460795,
},
["Teleport: Der Thron des Zwielichts"] = {
210431,
},
["Anarys-Schauspieler beschwören - männlich"] = {
210432,
},
["Teleport: Zwielichttiefen"] = {
210434,
},
["Aufmerksame Nachtwächter rufen"] = {
210435,
},
["Unvorbereitete Nachtwächter rufen"] = {
210436,
},
["Zum Spielercharakter teleportieren"] = {
210438,
466149,
466150,
},
["Haltet Gul'dan auf!: Zermalmer stirbt 01"] = {
210439,
},
["Muln Erdenwut"] = {
210443,
},
["End of Phase 2"] = {
210457,
},
["Haltet Gul'dan auf!: Macht entreißen 02"] = {
210461,
},
["Jace helfen"] = {
210468,
},
["Kristall aktivieren"] = {
210469,
},
["heal10"] = {
210470,
},
["Objective 2 Complete"] = {
210474,
},
["Start Phase 3"] = {
210475,
},
["Meister der Flucht"] = {
210476,
},
["Join the Party - Boja"] = {
210481,
212214,
},
["Forged in Fire: Immolanth Dies 01"] = {
210483,
},
["Forged in Fire: Taking Power 02"] = {
210486,
},
["Between Us and Freedom: Bastillax Dies 01"] = {
210493,
},
["Between Us and Freedom: Bastillax Dies 02"] = {
210496,
},
["Between Us and Freedom: Taking Power 02"] = {
210500,
},
["Dämonische Macht"] = {
210508,
265273,
281870,
1276788,
},
["Marksman Temp Quiver Passive"] = {
210509,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Objective 3 Boss Slain Convo"] = {
210511,
},
["Phase 3 - Boss Defeated"] = {
210512,
},
["Gefangenen der Mondwache beschwören"] = {
210513,
},
["Teufelsobjekt aktivieren"] = {
210514,
},
["Manafang"] = {
210516,
},
["Questboss Anarys beschwören - männlich"] = {
210521,
},
["Questboss Anarys beschwören - weiblich"] = {
210522,
},
["Wächter aufladen"] = {
210523,
},
["Vergiftet!"] = {
210524,
},
["Bildschirmeffekt"] = {
210528,
213294,
325311,
346007,
367709,
369625,
},
["Kann das Glas erheben"] = {
210531,
},
["Ruf der Nachtwächter"] = {
210543,
210554,
},
["Ping for Anarys Male"] = {
210545,
},
["Nachlassen der epocherischen Kugel"] = {
210546,
},
["Klingenschwinge"] = {
210547,
210553,
212842,
212853,
222140,
222142,
222143,
228743,
232747,
317908,
319275,
345102,
345182,
345183,
},
["Condition Aura"] = {
210548,
212732,
328044,
329045,
333934,
338281,
342029,
342030,
},
["Ritual der Wildnis"] = {
210552,
},
["Ausgeprägte Instinkte"] = {
210557,
},
["Create Shipment - Troop - Warlock - Acolyte - Black Harvest Initiate"] = {
210560,
},
["Trupp aufstellen - Hexenmeister - A - Akolythen der Schwarzen Ernte"] = {
210562,
},
["Create Shipment - Troop - Warlock - Imp - Imp"] = {
210565,
},
["Build Troop - Imp - Imp"] = {
210566,
},
["Trupp aufstellen - Hexenmeister - Dämonen der Teufelswache"] = {
210567,
},
["Lieferung erstellen - Trupp - Hexenmeister - Dämonen der Teufelswache"] = {
210568,
},
["Messerscharfe Reißzähne"] = {
210570,
},
["Wilde Kraft"] = {
210571,
},
["Ashamanes Energie"] = {
210579,
210583,
},
["Ping for Anarys Female"] = {
210587,
},
["Fleischreißen"] = {
210593,
221767,
},
["Wächteraura von Anarys"] = {
210596,
},
["Frühjahrsputz"] = {
210598,
},
["Click Me Cosmetic"] = {
210599,
},
["Abgesichert"] = {
210600,
},
["Gezeitenrufer des Prätorianers"] = {
210604,
},
["Den Hof fegen"] = {
210605,
},
["Fokussierer von Jonat dem Ältesten"] = {
210606,
},
["Jonats Fokus"] = {
210607,
},
["Schlachtlieder"] = {
210608,
210653,
},
["Manaentzug"] = {
210615,
},
["Zerstörerische Alpträume"] = {
210617,
210619,
216757,
},
["Smaragdgrünes Tor"] = {
210625,
},
["Friedenshymnen"] = {
210626,
210654,
},
["Lieder der Legion"] = {
210628,
210656,
},
["Muzes standhafter Wille"] = {
210632,
},
["Aessinas Segen"] = {
210633,
},
["Pinnhammerschlag"] = {
210635,
},
["Zähe Wurzeln"] = {
210638,
},
["Arkanes Verderben"] = {
210645,
},
["Malornes Ansprache"] = {
210647,
},
["Sturm weben"] = {
210648,
},
["Ashamanes Schutz"] = {
210650,
210655,
213557,
214274,
},
["Totem der Glut"] = {
210657,
210658,
262398,
262399,
},
["Totem des Rückenwinds"] = {
210659,
210660,
262400,
262401,
},
["Instabiler Flux"] = {
210662,
232072,
},
["Nordfalkeneule"] = {
210665,
},
["Ekogespenst, Erschaffer von Welten"] = {
210667,
},
["Wächtereulenküken"] = {
210669,
},
["Erloschenes Auge"] = {
210671,
},
["Hasserfülltes Auge"] = {
210672,
},
["Untersuchendes Auge"] = {
210673,
},
["Traumwelpling"] = {
210674,
},
["Alptraumwelpling"] = {
210675,
},
["Schattenhafter Hieb"] = {
210676,
210686,
210687,
1264485,
},
["Kanalrohrglibber"] = {
210677,
},
["Bergrückenferkel"] = {
210678,
},
["Braunes Ferkel"] = {
210679,
},
["Schwarzes Ferkel"] = {
210680,
},
["Thaumaturgisches Ferkel"] = {
210681,
},
["Alarm-o-Bot"] = {
210682,
},
["Billiges Blingtron-Imitat"] = {
210683,
},
["Auf zufälliges Ziel fixieren"] = {
210685,
210744,
210746,
},
["Roter Brutling"] = {
210690,
},
["Leylinienbrutling"] = {
210691,
},
["Violetter Brutling"] = {
210692,
},
["Gelber Brutling"] = {
210693,
},
["Urhornkalb"] = {
210694,
},
["Sonnengeborene Val'kyr"] = {
210695,
},
["Wyrmi Schleck"] = {
210697,
},
["Himmelskalb"] = {
210698,
},
["Teufelsfledermausjunges"] = {
210699,
},
["Corgiwelpe"] = {
210701,
},
["Ashamanes Biss"] = {
210702,
},
["Schattenschlinge"] = {
210703,
},
["Ashamanes Zerfetzen"] = {
210705,
224435,
},
["Ping Shae"] = {
210708,
},
["Eisfuror"] = {
210714,
462816,
462818,
},
["Heiliges Urteil"] = {
210715,
210718,
},
["Ashamanes Raserei"] = {
210722,
210723,
214843,
217363,
217364,
},
["Ritual der Entfesslung"] = {
210724,
210763,
210768,
},
["Berührung der Magi"] = {
210725,
210824,
210833,
321507,
343215,
},
["Mal von Aluneth"] = {
210726,
211056,
211076,
211088,
214849,
224968,
},
["Ganz Laaaangsam"] = {
210730,
210732,
},
["T'uure"] = {
210733,
210734,
},
["Phase 2 - Crystal Destroyed"] = {
210735,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat A - Watcher"] = {
210736,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat B - Watcher"] = {
210737,
},
["Vorstellung"] = {
210739,
403714,
},
["Statischer Sturm"] = {
210747,
210748,
210749,
},
["Aspekt des Fuchses"] = {
210751,
1219162,
1223907,
},
["Aspekt des Drachenfalken"] = {
210752,
},
["Aspekt des Affen"] = {
210753,
435533,
},
["Aspekt der Viper"] = {
210754,
},
["Aspekt des eisernen Falken"] = {
210759,
},
["Runenstoß"] = {
210764,
274773,
316239,
},
["Alptraumsamenkapsel"] = {
210766,
},
["Warm Up For Holy Paladin Acquisition Scenario"] = {
210769,
},
["Ritual der Gezeiten"] = {
210773,
210876,
},
["Abandon Quest - Holy Paladin"] = {
210779,
210784,
},
["Finsterster Alptraum"] = {
210780,
210786,
},
["Dunkle Rekonstitution"] = {
210781,
249113,
265089,
307569,
},
["Windende Schatten"] = {
210792,
210850,
210863,
210864,
210877,
214434,
221869,
316632,
316642,
316644,
316645,
316647,
316648,
316652,
341629,
342015,
},
["Anschwellender Donner"] = {
210804,
},
["T'uures Licht"] = {
210807,
},
["Zeitanomalie!"] = {
210808,
371736,
},
["Wasseraura"] = {
210809,
},
["Rezept: Massenmahlung - Yserallinensamen"] = {
210810,
},
["Rezept: Massenmahlung - Aethril"] = {
210811,
},
["Rezept: Massenmahlung - Traumlaub"] = {
210812,
},
["Rezept: Massenmahlung - Fuchsblume"] = {
210813,
},
["Rezept: Massenmahlung - Fjarnskaggl"] = {
210814,
},
["Rezept: Massenmahlung - Sternlichtrose"] = {
210815,
},
["Rezept: Massenmahlung - Teufelswurz"] = {
210816,
},
["Leiter beschwören"] = {
210821,
},
["'Ritual der Gezeiten'-Erdbeben"] = {
210823,
},
["Final Boss Defeated Convo"] = {
210828,
},
["Angeln der Verheerten Inseln"] = {
210829,
271672,
271673,
},
["Final Boss Convo Complete"] = {
210834,
},
["Reaktivieren"] = {
210836,
210841,
237220,
241313,
311031,
311032,
384045,
1235818,
1240165,
},
["Ihr steht drauf"] = {
210837,
},
["Generic Solo Experience Confirmation Dialogue"] = {
210839,
},
["Razelikhs Entweihung"] = {
210840,
337544,
},
["Ping Ly'leth 03"] = {
210843,
},
["Knochen richten"] = {
210849,
211926,
221991,
},
["Lieferung erstellen - Truppe - Magier - Lehrlinge"] = {
210851,
},
["Tuch von Acherus"] = {
210852,
210862,
},
["Elementarattacke"] = {
210853,
},
["Schlangenzauberschutzfokus"] = {
210855,
247571,
},
["Vol'jins Schlangenzauberschutz"] = {
210858,
},
["Teufelswunde"] = {
210860,
},
["Keimung"] = {
210861,
},
["Schulterstücke des Runenmeisters"] = {
210867,
},
["Herbeirufungstext"] = {
210871,
210872,
},
["Geladener Impuls"] = {
210875,
355584,
},
["Truppe aufstellen - Magier - Wasserelementare"] = {
210878,
},
["Truppe aufstellen - Magier - Lehrlinge"] = {
210881,
},
["Build Troop - Mage C"] = {
210882,
},
["Truppe aufstellen - Todesritter - Ghule"] = {
210883,
},
["Truppe aufstellen - Todesritter - Ritter der Schwarzen Klinge"] = {
210884,
},
["Build Troop - Death Knight C"] = {
210885,
},
["Truppe aufstellen - Dämonenjäger - Krieger der Aschenzungen"] = {
210886,
},
["Truppe aufstellen - Dämonenjäger - Adepten der Illidari"] = {
210887,
},
["Build Troop - Demon Hunter C"] = {
210888,
},
["Truppe aufstellen - Druide - Dryaden"] = {
210889,
},
["Truppe aufstellen - Druide - Druiden der Klaue"] = {
210890,
},
["Horn von Jale"] = {
210891,
210983,
},
["Truppe aufstellen - Druide - Hüter des Hains"] = {
210892,
},
["Trupp aufstellen - Jäger - Bogenschützen"] = {
210893,
},
["Trupp aufstellen - Jäger - Fährtenleser"] = {
210894,
},
["Build Troop - Hunter C"] = {
210895,
},
["Truppe aufstellen - Paladin - Knappen der Silbernen Hand"] = {
210898,
},
["Truppe aufstellen - Paladin - Ritter der Silbernen Hand"] = {
210899,
},
["Build Troop - Paladin C"] = {
210900,
},
["Truppe aufstellen - Priester - Akolythen"] = {
210901,
},
["Truppe aufstellen - Priester - Zeloten"] = {
210902,
},
["Build Troop - Priest C"] = {
210903,
},
["Truppe aufstellen - Schurke - Banditen"] = {
210904,
},
["Truppe aufstellen - Schurke - Piraten"] = {
210905,
},
["Build Troop - Rogue C"] = {
210906,
},
["Build Troop - Shaman A - Earthcallers"] = {
210907,
},
["Create Garrison and Confirm Solo Experience Package"] = {
210908,
},
["Truppe aufstellen - Schamane - Geringe Elementare"] = {
210909,
},
["Truppe aufstellen - Schamane - C - Aszendenten"] = {
210910,
},
["Truppe aufstellen - Krieger - Streiter der Valarjar"] = {
210911,
},
["Truppe aufstellen - Krieger - Schildmaiden"] = {
210912,
},
["Build Troop - Warrior C"] = {
210914,
},
["Lieferung erstellen - Truppe - Magier - Wasserelementare"] = {
210915,
},
["Verbundene Wurzeln"] = {
210921,
210946,
},
["Weg der Shado-Pan"] = {
210924,
},
["Versorgen"] = {
210925,
210926,
381536,
},
["Statische Anziehung"] = {
210927,
211062,
211400,
351960,
390286,
390335,
390338,
390437,
390438,
390450,
396004,
412610,
412611,
412612,
},
["Falle auslösen"] = {
210928,
},
["Verstohlener Angriff"] = {
210929,
212428,
},
["Braumeisterglück"] = {
210930,
},
["Schattenherz"] = {
210932,
212352,
212458,
455131,
},
["Create Shipment - Troop - Mage - C"] = {
210936,
},
["Lieferung erstellen - Truppe - Todesritter - Ghule"] = {
210938,
},
["Lieferung erstellen - Truppe - Todesritter - Ritter der Schwarzen Klinge"] = {
210939,
},
["Create Shipment - Troop - Death Knight - C"] = {
210940,
},
["Lieferung erstellen - Truppe - Dämonenjäger - Krieger der Aschenzungen"] = {
210941,
},
["Lieferung erstellen - Truppe - Dämonenjäger - Adepten der Illidari"] = {
210943,
},
["Create Shipment - Troop - Demon Hunter - C"] = {
210944,
},
["Lieferung erstellen - Truppe - Druide - Dryaden"] = {
210945,
},
["Setzling, visuell"] = {
210947,
},
["Lieferung erstellen - Truppe - Druide - Druiden der Klaue"] = {
210949,
},
["Lieferung erstellen - Truppe - Druide - Hüter des Hains"] = {
210950,
},
["Lieferung erstellen - Trupp - Jäger - Bogenschützen"] = {
210951,
},
["Lieferung erstellen - Trupp - Jäger - Fährtenleser"] = {
210952,
},
["Create Shipment - Troop - Hunter - C"] = {
210953,
},
["Lieferung erstellen - Truppe - Paladin - Knappen der Silbernen Hand"] = {
210954,
},
["Lieferung erstellen - Truppe - Paladin - Ritter der Silbernen Hand"] = {
210955,
},
["Create Shipment - Troop - Paladin - C"] = {
210956,
},
["Lieferung erstellen - Truppe - Priester - Akolythen"] = {
210957,
},
["Lieferung erstellen - Truppe - Priester - Zeloten"] = {
210958,
},
["Create Shipment - Troop - Priest - C"] = {
210959,
},
["Lieferung erstellen - Truppe - Schurke - Banditen"] = {
210960,
},
["Lieferung erstellen - Truppe - Schurke - Piraten"] = {
210961,
},
["Create Shipment - Troop - Rogue - C"] = {
210962,
},
["Create Shipment - Troop - Shaman - A - Earthcallers"] = {
210963,
},
["Lieferung erstellen - Truppe - Schamane - Geringe Elementare"] = {
210964,
},
["Lieferung erstellen - Truppe - Schamane - Aszendenten"] = {
210965,
},
["Lieferung erstellen - Truppe - Krieger - Streiter der Valarjar"] = {
210966,
},
["Lieferung erstellen - Truppe - Krieger - Schildmaiden"] = {
210967,
},
["Create Shipment - Troop - Warrior - C"] = {
210968,
},
["Kirel narak"] = {
210970,
},
["Dark Whispers - Abandon - Teleport"] = {
210981,
},
["Dark Whispers - Abandon"] = {
210982,
},
["Auge des Schicksals"] = {
210984,
},
["Läuterungsauflösung rein"] = {
210988,
},
["Zorn des Schlunds"] = {
210990,
228027,
228032,
228055,
228291,
228300,
228313,
230356,
},
["Fertigmachen"] = {
210991,
},
["Obsidiansteinschiftung"] = {
210992,
210999,
},
["Barriere des Donnerfunkens"] = {
210993,
},
["Ping Elder 2"] = {
210997,
},
["Ping Elder 3"] = {
210998,
},
["Netherwunde"] = {
211000,
},
["Potenzierung"] = {
211005,
},
["Maske des Spiegelbilds"] = {
211006,
},
["Auge des Vortex"] = {
211007,
},
["Machtblitz"] = {
211012,
233696,
306317,
308959,
308961,
309415,
319682,
327940,
331526,
345389,
345626,
345896,
},
["Fraktionsüberbrückung"] = {
211021,
223228,
337140,
387019,
},
["Bei Herzschlag Interaktionen aktualisieren"] = {
211024,
},
["Schattenseele"] = {
211026,
241701,
241718,
},
["Ping Elder Reverse Cast 2"] = {
211030,
},
["Ping Elder Reverse Cast 3"] = {
211031,
},
["Ping Dreadlord"] = {
211035,
232762,
},
["Schnelligkeitszone"] = {
211037,
211064,
215131,
215132,
},
["Item - Death Knight T19 Blood 2P Bonus"] = {
211039,
},
["Todesrune"] = {
211040,
},
["Item - Death Knight T19 Blood 4P Bonus"] = {
211041,
},
["Item - Death Knight T19 Frost 2P Bonus"] = {
211042,
},
["'Fortbewegungsmittel nutzen' abbrechen"] = {
211044,
211072,
},
["Item - Death Knight T19 Frost 4P Bonus"] = {
211045,
},
["Item - Death Knight T19 Unholy 2P Bonus"] = {
211047,
},
["Item - Death Knight T19 Unholy 4P Bonus"] = {
211050,
},
["Item - Demon Hunter T19 Havoc 2P Bonus"] = {
211054,
},
["Status visueller Fehler"] = {
211055,
},
["Adams Mal des Jägers auf Alles"] = {
211059,
},
["Start"] = {
211066,
231930,
271648,
271941,
272068,
292066,
368837,
368839,
410534,
421539,
423655,
423733,
423812,
424179,
424511,
425367,
425797,
425877,
426103,
431564,
432906,
432960,
449599,
449600,
449601,
449602,
449603,
449649,
452135,
452140,
452141,
452159,
466827,
1230122,
1246458,
1248314,
1248315,
1248316,
1279986,
1317905,
1327605,
1327635,
1327636,
1327637,
},
["Malorne trifft ein"] = {
211069,
},
["Kanalisierung beginnen"] = {
211070,
237909,
},
["Sternlichtrosenbräu"] = {
211071,
},
["Austrocknendes Stampfen"] = {
211073,
226816,
226821,
},
["Item - Demon Hunter T19 Havoc 4P Bonus"] = {
211074,
},
["Item - Demon Hunter T19 Vengeance 2P Bonus"] = {
211075,
},
["Item - Demon Hunter T19 Vengeance 4P Bonus"] = {
211077,
},
["Tröstendes Licht"] = {
211080,
},
["Fließende Wasser"] = {
211084,
},
["Lunarermächtigung"] = {
211091,
292664,
},
["Item - Druid T19 Balance 2P Bonus"] = {
211092,
},
["Dunkle Abschirmung"] = {
211096,
},
["Schlund der Schatten"] = {
211099,
},
["Saftige Mahlzeit"] = {
211102,
},
["Item - Druid T19 Balance 4P Bonus"] = {
211104,
},
["Schmutzige Hände"] = {
211105,
},
["Azeroths Verdammnis"] = {
211106,
},
["Heldenmut des Beschwörers"] = {
211108,
},
["Umbralsporen"] = {
211110,
},
["Create Shipment - Troop - Monk - Celestials"] = {
211114,
},
["Phasenbresche"] = {
211115,
},
["Build Troop - Celesital"] = {
211116,
},
["Zerrissenes Band"] = {
211117,
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["Höllischer Schmelzofen"] = {
211119,
},
["Geschärfte Schreckenszähne"] = {
211123,
215111,
},
["Paralleldimension"] = {
211125,
},
["Rabenwehrrandale"] = {
211128,
211197,
211570,
220098,
},
["Feste Entschlossenheit"] = {
211131,
298614,
},
["Feenstaub"] = {
211134,
211364,
284260,
319214,
319970,
320067,
323695,
332913,
342397,
342398,
373573,
},
["Besudelte Winde"] = {
211137,
240229,
240238,
264572,
264576,
264604,
355127,
355128,
},
["Item - Druid T19 Feral 2P Bonus"] = {
211140,
},
["Item - Druid T19 Feral 4P Bonus"] = {
211142,
},
["Betrunkenen Magier beschwören"] = {
211143,
},
["Offene Verbindung"] = {
211144,
},
["Item - Druid T19 Guardian 2P Bonus"] = {
211149,
},
["Item - Druid T19 Guardian 4P Bonus"] = {
211150,
},
["Durchbohrt!"] = {
211153,
},
["Schuppenwächter rufen"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["Wichteltuer"] = {
211158,
416230,
},
["Natürliche Verteidigung"] = {
211160,
1233585,
},
["50 uraltes Mana"] = {
211161,
222929,
},
["Item - Druid T19 Restoration 2P Bonus"] = {
211165,
},
["Halb volle Flasche Arkwein erschaffen"] = {
211168,
},
["Item - Druid T19 Restoration 4P Bonus"] = {
211170,
232469,
},
["Glas Arkwein"] = {
211171,
},
["Item - Hunter T19 Beast Mastery 2P Bonus"] = {
211172,
},
["Alptraumwelle"] = {
211178,
211180,
211182,
},
["Item - Hunter T19 Beast Mastery 4P Bonus"] = {
211181,
},
["Dämonensucher"] = {
211184,
},
["Gefroren in der Zeit"] = {
211187,
229899,
417587,
424924,
},
["Fauler Atem"] = {
211188,
211189,
211192,
211196,
241879,
241881,
273475,
273599,
},
["Zerstörerische Strömung"] = {
211191,
211198,
},
["Arkaner Riss"] = {
211200,
217739,
217823,
290014,
388901,
388902,
1279418,
},
["Arcane Energy Big Fill"] = {
211201,
},
["Astralfunken beschwören"] = {
211202,
},
["Arcane Energy Small Fill"] = {
211206,
},
["5P-2x3D in Kampf verwickelt"] = {
211207,
},
["Force Specialization"] = {
211211,
211214,
211215,
211222,
211223,
211225,
211226,
211227,
211228,
211229,
211230,
211231,
211232,
211233,
211234,
211235,
211236,
211237,
211238,
211239,
211240,
211241,
211242,
211243,
211244,
211245,
211246,
211247,
211248,
211249,
211250,
211251,
211252,
211253,
211254,
211255,
},
["König Sturmheim"] = {
211212,
211213,
},
["Wichtelbrennstoff"] = {
211218,
211219,
228906,
387600,
387601,
},
["Herunterladen"] = {
211257,
},
["Furbolgfahrzeug: Aufrechterhalten"] = {
211270,
},
["Zufälliges Fahrzeug, Vorzauber (Zonenaura)"] = {
211272,
},
["Champions: Summon Vehicle (Furbolg)"] = {
211276,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat A - Watcher"] = {
211277,
},
["Teleportation aus dem Krieg der Ahnen (Val'sharah)"] = {
211278,
234248,
234249,
234250,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat B - Watcher"] = {
211279,
},
["Blutprobe beschaffen"] = {
211284,
211467,
},
["Kill Credit: Speak to Empyrean Society"] = {
211287,
},
["Nalthanis - Kosmetisches Verzaubern"] = {
211288,
},
["Bärenklaue"] = {
211290,
211292,
},
["Ausgesaugtes Blut"] = {
211291,
},
["Sengendes Starren"] = {
211293,
211296,
211297,
211298,
211299,
211300,
211303,
211304,
211305,
343912,
343913,
410126,
410201,
},
["Arkethrax' Pose"] = {
211294,
},
["Nachtelfenfahrzeug: Aufrechterhalten"] = {
211301,
},
["Champions: Summon Vehicle (Night Elf)"] = {
211302,
},
["Kraftstrahl"] = {
211307,
},
["Künstliche Ausdauer"] = {
211309,
},
["Q:42128 Abandon"] = {
211312,
},
["Erzbischof Benedictus' Entschädigung"] = {
211317,
211336,
},
["Sarah Test"] = {
211318,
237549,
},
["Wiedergutmachung"] = {
211319,
384914,
384965,
385093,
391124,
395081,
397191,
},
["Debug - Clear Hati Debuff"] = {
211320,
},
["Item - Hunter T19 Marksmanship 4P Bonus"] = {
211322,
},
["Item - Hunter T19 Marksmanship 2P Bonus"] = {
211331,
},
["Sarah Test 2"] = {
211334,
},
["Wahnsinniger Sturmangriff"] = {
211338,
211339,
},
["Item - Hunter T19 Survival 2P Bonus"] = {
211340,
},
["Troubled Air Visual"] = {
211341,
},
["Fusionspresse"] = {
211342,
211343,
211901,
212203,
},
["Empyrean Arcane Beam (Cosmetic)"] = {
211350,
},
["Selbst lesen"] = {
211366,
},
["Geisterhafter Hammer visuell"] = {
211367,
},
["Entstellte Berührung des Lebens"] = {
211368,
211462,
},
["Evil Butler Ability Callout 01"] = {
211371,
},
["Evil Butler Ability Callout 02"] = {
211372,
},
["Good Butler Ability Callout 01"] = {
211376,
},
["Whirlwind Area Trigger Aura"] = {
211377,
},
["Good Butler Ability Callout 05"] = {
211378,
},
["Item - Mage T19 Arcane 2P Bonus"] = {
211379,
},
["Abbild von Calindris"] = {
211380,
},
["Manische Fähigkeit, Ausruf 01"] = {
211381,
},
["Teufelslohensprung"] = {
211384,
},
["Item - Mage T19 Arcane 4P Bonus"] = {
211386,
},
["Teufelslohenpfütze"] = {
211387,
211391,
},
["Aufgewühlte Winde"] = {
211388,
},
["Kampfgefährte"] = {
211390,
},
["Schwerer Stein"] = {
211392,
211413,
211465,
},
["Item - Mage T19 Fire 2P Bonus"] = {
211394,
},
["Item - Mage T19 Fire 4P Bonus"] = {
211395,
},
["Exilanten von Suramar beschwören"] = {
211396,
},
["Champions: Summon Vehicle (Dryad)"] = {
211397,
},
["Dryadenfahrzeug: Aufrechterhalten"] = {
211398,
},
["Stiebende Funken"] = {
211401,
211408,
211412,
224375,
224376,
224377,
},
["Item - Mage T19 Frost 4P Bonus"] = {
211404,
},
["Giftiger Gesang"] = {
211405,
},
["Item - Mage T19 Frost 2P Bonus"] = {
211411,
},
["Täuschender Rückzug"] = {
211414,
211416,
},
["Item - Monk T19 Brewmaster 2P Bonus"] = {
211415,
},
["Item - Monk T19 Brewmaster 4P Bonus"] = {
211417,
},
["Item - Monk T19 Mistweaver 2P Bonus"] = {
211418,
},
["Winde auffächern"] = {
211419,
},
["Item - Monk T19 Mistweaver 4P Bonus"] = {
211423,
},
["Item - Monk T19 Windwalker 2P Bonus"] = {
211427,
},
["Item - Monk T19 Windwalker 4P Bonus"] = {
211430,
},
["Schneefeder rufen"] = {
211431,
},
["Combomeister"] = {
211432,
401299,
401301,
},
["Arcane Barrage (cosmetic)"] = {
211434,
},
["Al'maiesh, der Faden der Hoffnung"] = {
211435,
211440,
211442,
211443,
},
["Item - Paladin T19 Holy 2P Bonus"] = {
211436,
},
["Item - Paladin T19 Holy 4P Bonus"] = {
211438,
},
["Wille des inneren Dämons"] = {
211439,
227069,
228240,
},
["Stein fallenlassen"] = {
211441,
},
["Item - Paladin T19 Retribution 2P Bonus"] = {
211444,
},
["Malorne beschwören"] = {
211445,
},
["Eins mit der Lichtung"] = {
211446,
211447,
211580,
},
["Item - Paladin T19 Retribution 4P Bonus"] = {
211448,
},
["Stein fallengelassen"] = {
211458,
211460,
},
["Kreatur frisst"] = {
211459,
},
["Ping Whirlwind to Move"] = {
211468,
},
["Hier fallenlassen"] = {
211469,
1276274,
},
["Verächtliche Berührung"] = {
211471,
211472,
211487,
},
["Val'sharah, \"Krieg der Ahnen\"-Aura"] = {
211474,
},
["Baumfahrzeug: Aufrechterhalten"] = {
211479,
},
["Hochberg, \"Krieg der Ahnen\"-Aura"] = {
211481,
},
["Übergang zur Begegnung mit Thwen, selbst"] = {
211482,
},
["Champions: Summon Vehicle (Tree)"] = {
211483,
},
["Donnerschuss"] = {
211484,
211486,
211488,
},
["Kritische Fehlfunktion"] = {
211485,
},
["Zeichenmeisterschaft"] = {
211489,
},
["Victory Condition Area Aura"] = {
211490,
},
["Dorniger Rankenwuchs"] = {
211493,
241750,
},
["Stürmisches Abscheren"] = {
211494,
},
["Alptraumwurfspeer"] = {
211498,
211507,
},
["Verwandlung: Weiße Flauschwolke"] = {
211500,
},
["Glühen der heiligen Kugel"] = {
211502,
},
["Dorothee"] = {
211506,
},
["Einsamer Rächer"] = {
211508,
211509,
211510,
},
["Rabenwehrrandale - Teleportieren"] = {
211514,
211576,
218880,
},
["Elektrohappen"] = {
211515,
211516,
},
["Troubled Air Victory Reward (Shrine 01)"] = {
211517,
},
["Blechkopf"] = {
211519,
},
["Testmeisterschaft"] = {
211521,
},
["Die böse Hexe"] = {
211523,
},
["Romulo"] = {
211524,
},
["Julianne"] = {
211525,
},
["Opernhauskostüm"] = {
211527,
},
["Formel: Wort der Vielseitigkeit"] = {
211528,
},
["Elunes Tagtraum"] = {
211531,
},
["Ornat des Arkanisten"] = {
211534,
},
["Teufelsherzroben"] = {
211536,
},
["Rüstung des Riesenjägers"] = {
211537,
},
["Rüstung der Gerechtigkeit"] = {
211538,
},
["Gewänder des Cenarius"] = {
211539,
},
["Der Nachtmeuchler"] = {
211540,
},
["Die Wut der Erde"] = {
211541,
},
["Gewänder der Prophezeiung"] = {
211542,
},
["T1-Kostüm"] = {
211544,
},
["Einwohner von Dalaran"] = {
211548,
},
["Rückeroberung von Morheim"] = {
211549,
211550,
},
["Schockabsorbierer"] = {
211551,
211552,
},
["Item - Paladin T19 Protection 2P Bonus"] = {
211553,
},
["Item - Paladin T19 Protection 4P Bonus"] = {
211554,
},
["Stabilisierungsstrahl"] = {
211555,
292595,
452989,
},
["Item - Priest T19 Discipline 2P Bonus"] = {
211556,
},
["Blick der Gerechtigkeit"] = {
211557,
243573,
},
["Fel Frozen (cosmetic)"] = {
211559,
},
["Item - Priest T19 Discipline 4P Bonus"] = {
211563,
},
["Immer wieder rein damit"] = {
211568,
211569,
},
["Esara Verrix beschwören"] = {
211572,
},
["Esara Verrinde ist in der Nähe"] = {
211573,
},
["Kristallknabbern"] = {
211574,
},
["Waffe mit Macht erfüllen visuell"] = {
211577,
},
["In den Kampf!"] = {
211585,
211586,
298583,
1233817,
},
["Artefakt leihen"] = {
211587,
},
["Generic - Criteria - Complete"] = {
211590,
},
["Borrow Artifact Effect"] = {
211594,
},
["Borrow Artifact Cancel"] = {
211600,
},
["Completion: Survey Says..."] = {
211602,
},
["Aufgabe abgeschlossen: Immer dem Leitstrahl nach..."] = {
211603,
},
["Aufgezehrtes heiliges Leuchten"] = {
211605,
},
["Leywurmtunnel"] = {
211611,
},
["Erfrischende Wurzeln"] = {
211612,
211619,
},
["Verzauberte Knallfrösche"] = {
211613,
211814,
211817,
},
["Sequence Conversation"] = {
211621,
},
["Flug zum Tempel der Stürme"] = {
211623,
211624,
211653,
211655,
},
["KI-Ziele entfernen"] = {
211625,
},
["Nightmare Ignore Movement Force"] = {
211627,
},
["Conversation Force Cast"] = {
211630,
},
["Rituelles Chaosbad"] = {
211631,
},
["Brandmal der Legion"] = {
211632,
250551,
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["Das unendliche Dunkel"] = {
211634,
},
["Item - Priest T19 Holy 2P Bonus"] = {
211638,
},
["Hilfreichen Zauber wirken"] = {
211639,
},
["Item - Priest T19 Holy 4P Bonus"] = {
211640,
},
["Zeitvernarbten Unhold beschwören"] = {
211641,
},
["Quantenverschlinger beschwören"] = {
211642,
},
["Ereignis abschließen"] = {
211644,
211679,
211892,
215436,
215437,
215438,
215439,
223916,
223927,
},
["Item - Priest T19 Shadow 2P Bonus"] = {
211646,
},
["Eulenkätzchenumkreis (erschaffen), Tutorial"] = {
211648,
},
["Berührung des Läuterers"] = {
211649,
},
["Launch Order Hall Tech Tree"] = {
211650,
},
["Item - Priest T19 Shadow 4P Bonus"] = {
211654,
},
["Aasexplosion"] = {
211656,
242470,
242480,
242489,
242540,
320631,
1307700,
},
["Leere"] = {
211657,
244624,
286449,
286451,
450007,
453620,
1223198,
1232175,
1241892,
1244253,
1244254,
1244291,
1244296,
1244319,
1245052,
1253220,
},
["Conversation: Eredar Twins"] = {
211660,
},
["Item - Rogue T19 Subtlety 2P Bonus"] = {
211661,
},
["Ins Blut gebrannt"] = {
211662,
},
["Item - Rogue T19 Subtlety 4P Bonus"] = {
211663,
},
["Item - Rogue T19 Outlaw 2P Bonus"] = {
211667,
},
["Item - Rogue T19 Outlaw 4P Bonus"] = {
211668,
},
["Schwertkunst"] = {
211669,
},
["Wyrdbindung"] = {
211670,
211683,
},
["Item - Rogue T19 Assassination 2P Bonus"] = {
211671,
},
["Verstümmeltes Fleisch"] = {
211672,
340431,
381672,
394021,
},
["Item - Rogue T19 Assassination 4P Bonus"] = {
211673,
},
["Leerenstachel aus den Tiefen"] = {
211674,
211675,
211676,
211677,
},
["Riss in der Realität"] = {
211678,
217458,
217719,
217723,
244016,
245628,
261417,
261421,
261431,
274849,
274904,
274916,
274918,
},
["Ketten der Legion"] = {
211684,
211686,
211689,
236727,
},
["Konzentrierte Trance"] = {
211685,
},
["Waffen aufheben..."] = {
211687,
},
["Instabile Arkanenergie"] = {
211691,
211748,
211755,
},
["General Trigger 99 to Allies"] = {
211697,
},
["In Leere gebunden"] = {
211698,
},
["Boss 1 Trigger"] = {
211700,
},
["Oberdämon beschwören"] = {
211701,
434587,
457578,
},
["Passagiere verschwinden lassen"] = {
211704,
},
["Dämonische Teleportation"] = {
211705,
211706,
221758,
},
["Anhänger: Fürst Hydraxis"] = {
211707,
},
["Follower: Duke Hydraxis - Added"] = {
211708,
},
["Liebevolles Anspringen"] = {
211709,
},
["Follower: Stormcaller Mylra - Added"] = {
211711,
},
["Hexenmeisterzauberleiste zuweisen"] = {
211718,
},
["Thal'kiels Zwist"] = {
211720,
211727,
211729,
},
["Arkaner Funke"] = {
211737,
304808,
304809,
304810,
304811,
1270170,
},
["Titanischer Aufstieg"] = {
211739,
},
["Large Camera Shake"] = {
211741,
},
["Skull of the Eredar - Summon"] = {
211743,
},
["Cosmetic Arcane Energy 1"] = {
211746,
236252,
},
["Cosmetic Arcane Energy 2"] = {
211747,
},
["Blick in die Finsternis"] = {
211749,
},
["Teufelsschritt"] = {
211752,
211754,
},
["Portal: Argus"] = {
211757,
211758,
},
["Aluneth - Standard"] = {
211760,
},
["Teufelsauflösung rein"] = {
211762,
},
["Schädel der Man'ari aufnehmen"] = {
211766,
},
["Echo von Aluneth erschaffen"] = {
211768,
},
["Aluneth Controlled"] = {
211770,
211772,
},
["Prophezeiungen der Verdammnis"] = {
211771,
},
["Auge der Bestie"] = {
211774,
211775,
},
["Wasserritual"] = {
211779,
274341,
274343,
287795,
287813,
430686,
},
["Exotischer Foliant"] = {
211791,
},
["Chaosklingen"] = {
211796,
211797,
214796,
247938,
},
["Wundersames Wachstum"] = {
211798,
302222,
328015,
328016,
},
["Instabile Fragmente"] = {
211801,
214660,
214661,
214662,
214663,
226279,
423557,
443405,
},
["Nagatruhe"] = {
211803,
},
["Eruption und Manifestation"] = {
211804,
},
["Summon Creep Area Trigger Periodic, Spawn"] = {
211807,
},
["Tinte mischen"] = {
211808,
},
["Nagatruhe werfen"] = {
211809,
},
["Durchgebraten"] = {
211812,
227108,
},
["Conversation: Sisters Controlled"] = {
211815,
},
["Brotkrumenquest zur Einweisung starten"] = {
211818,
211819,
212806,
213938,
214327,
214356,
214361,
215140,
216957,
218673,
218675,
218697,
218698,
},
["Cosmetic - Cataclysm Cast State"] = {
211821,
},
["Exotisches Buch untersuchen"] = {
211822,
},
["General Trigger 10 to Target"] = {
211825,
},
["Glyphe 'Feuriger Retter'"] = {
211829,
225560,
},
["Feuriger Retter"] = {
211830,
},
["Silberne Hand"] = {
211838,
211842,
},
["Höllenfeuerbombe"] = {
211840,
211841,
211843,
211844,
211847,
211849,
211891,
211894,
211895,
211896,
},
["Blutvergießender Sprung"] = {
211845,
211846,
},
["Azsharas Zorn: Golganneths Gezeitenstein Skalierung & Status visuell"] = {
211850,
},
["Grimmwache"] = {
211861,
211864,
},
["Tyrs Grabmal zerstört"] = {
211862,
211867,
},
["Cosmetic - Falling Rocks"] = {
211871,
},
["Läuternde Detonation"] = {
211878,
213403,
},
["Sphärenriss, visuell"] = {
211880,
},
["Sphärenriss schließen"] = {
211883,
},
["Der große Haken"] = {
211885,
},
["Abladiert"] = {
211887,
},
["Demonology Skull Visual"] = {
211888,
},
["Schrubben"] = {
211897,
211907,
211948,
271691,
272097,
288850,
},
["Glyphe 'Auge des Inquisitors'"] = {
211899,
225554,
},
["Auge des Inquisitors"] = {
211900,
386389,
},
["Conversation: Use the Bloodstone"] = {
211902,
},
["Thurox beschwören"] = {
211908,
},
["Glyphe 'Dämonenauge'"] = {
211910,
},
["Dämonenauge"] = {
211911,
},
["Zauberrunenfalle beschwören"] = {
211922,
263087,
},
["Sphärenfunken beschwören"] = {
211923,
},
["Umkehrzauber von 'Sphärenfunken beschwören'"] = {
211924,
},
["Bonus Kill Credit Credit: Survey Says..."] = {
211925,
},
["Zauberrunenfalle"] = {
211928,
263089,
},
["Quantenverschlinger, visuell"] = {
211929,
},
["Quantenverschlinger"] = {
211930,
},
["Großer Stiefel"] = {
211931,
},
["Uralter Traum"] = {
211935,
211939,
216512,
216516,
},
["Zeug werfen"] = {
211950,
},
["Item - Shaman T19 Elemental 2P Bonus"] = {
211951,
},
["Aluneth"] = {
211954,
},
["Buch werfen"] = {
211958,
233489,
316716,
473512,
1239289,
},
["Item - Shaman T19 Elemental 4P Bonus"] = {
211963,
},
["Conversation - Sisters"] = {
211966,
},
["Beute tragen"] = {
211968,
237290,
271613,
},
["PH - Rampage Fury Generation On Hit"] = {
211969,
211971,
},
["Braumeisterausrüstung"] = {
211972,
211973,
},
["Ungebundene Berührung"] = {
211976,
211989,
},
["Samen überreichen"] = {
211977,
},
["Azuregos Elf Form Prevention Aura"] = {
211978,
},
["Cancel Azuregos Elf Form Prevention Aura"] = {
211979,
},
["Bindung"] = {
211982,
211983,
1262442,
},
["Donnernde Bande"] = {
211985,
},
["Item - Shaman T19 Enhancement 2P Bonus"] = {
211987,
},
["Item - Shaman T19 Enhancement 4P Bonus"] = {
211988,
},
["Ungebundene Essenz"] = {
211990,
},
["Item - Shaman T19 Restoration 2P Bonus"] = {
211992,
},
["Item - Shaman T19 Restoration 4P Bonus"] = {
211993,
},
["Decke werfen"] = {
211995,
},
["Conversation - TH - Stage 4"] = {
211998,
},
["Kuchen werfen"] = {
211999,
370616,
370937,
},
["Donnerzorn, Gesegnete Klinge des Windsuchers werfen"] = {
212001,
},
["Item - Warlock T19 Affliction 2P Bonus"] = {
212002,
},
["Item - Warlock T19 Affliction 4P Bonus"] = {
212003,
},
["Item - Warlock T19 Demonology 2P Bonus"] = {
212005,
},
["Kriegsgleve von Azzinoth werfen"] = {
212006,
},
["Item - Warlock T19 Demonology 4P Bonus"] = {
212007,
},
["Stiefel werfen"] = {
212008,
261017,
},
["Titanenblitz"] = {
212009,
212010,
212011,
212012,
212013,
378733,
378735,
},
["Item - Warlock T19 Destruction 4P Bonus"] = {
212017,
},
["Item - Warlock T19 Destruction 2P Bonus"] = {
212018,
},
["Chaosumarmung"] = {
212019,
},
["Geladener Schlag"] = {
212031,
261840,
310951,
310952,
310954,
311071,
311072,
342204,
359203,
365572,
368465,
368466,
368712,
368714,
370454,
370455,
382768,
382780,
382783,
413280,
413281,
413282,
413283,
413284,
413288,
413293,
413300,
},
["Wagemutiger Stoß"] = {
212033,
212661,
212671,
212672,
},
["Billige Tricks"] = {
212035,
212150,
213995,
},
["Decal Test"] = {
212038,
247241,
247244,
},
["Teammitglied der Allianz heilen"] = {
212041,
},
["Fassverwandlung"] = {
212042,
218902,
},
["Teammitglied der Horde heilen"] = {
212043,
},
["Aluneth trinkt"] = {
212044,
212220,
228421,
},
["Heilende Dämpfe"] = {
212047,
212049,
212053,
},
["Vision der Ahnen"] = {
212048,
1309117,
},
["Empyrean Door Conversation"] = {
212052,
},
["Teufelsbindungen"] = {
212054,
214410,
214414,
226459,
236724,
},
["Empyrean Rotunda Conversation"] = {
212055,
},
["The New Blood - Abandon"] = {
212062,
},
["Ritualeffekt"] = {
212066,
},
["Brandwunden behandeln"] = {
212067,
212068,
221989,
},
["Temporale Ermächtigung"] = {
212074,
392659,
},
["Kanonenschützenbombe"] = {
212075,
212122,
},
["Entführter Geist"] = {
212078,
212120,
},
["Sturmkanalisierung mit Blitzschlag - Kosmetisch"] = {
212079,
},
["Enter Building Conversation"] = {
212080,
},
["Diebeshandel"] = {
212081,
213985,
354825,
354827,
},
["Inspirierender Schrei"] = {
212089,
},
["Gefangene Gezeiten"] = {
212091,
212095,
212096,
212097,
212098,
212101,
212201,
},
["Farondis Credit"] = {
212092,
},
["Irisse Credit"] = {
212093,
},
["Garuhod Credit"] = {
212094,
},
["Temporale Aufladung"] = {
212099,
226845,
},
["Arcane Font Area Aura"] = {
212102,
212221,
212248,
228419,
},
["Temporales Schmettern"] = {
212109,
212115,
222283,
},
["Attrappe für Flächeneffekte"] = {
212111,
},
["Formel: Segen des Plünderers"] = {
212114,
},
["Außerhalb des Kampfes verschwinden lassen"] = {
212121,
},
["Einklang"] = {
212123,
213804,
213872,
213884,
388477,
388478,
388479,
388480,
},
["Weltquest - Erfolgszauber"] = {
212128,
},
["Marsch der Legion"] = {
212132,
228445,
228446,
},
["Formel: Segen des Begünstigten"] = {
212139,
},
["Item - Warrior T19 Arms 2P Bonus"] = {
212149,
},
["Item - Warrior T19 Arms 4P Bonus"] = {
212156,
},
["Item - Warrior T19 Fury 2P Bonus"] = {
212157,
},
["Item - Warrior T19 Fury 4P Bonus"] = {
212158,
},
["Sarah's Test Ashbringer Impact"] = {
212164,
},
["Gezeitenzorn"] = {
212165,
212177,
212184,
212185,
212186,
260599,
260691,
265235,
272960,
388532,
458193,
458206,
},
["Geläuterter Boden"] = {
212170,
212639,
212681,
},
["Odr, Schal der Ymirjar"] = {
212172,
212173,
337163,
337164,
},
["Interaktionen, Phasenverschiebung und Zonenauren aktualisieren"] = {
212176,
},
["Neuxsgewölbe, finaler Abschluss"] = {
212180,
},
["Mage Order Return Launch"] = {
212181,
},
["Irrwische beschwören"] = {
212187,
212188,
212191,
212192,
212194,
},
["Nighteyes Credit Trigger"] = {
212189,
},
["Egyls Speer"] = {
212196,
212969,
},
["Empyrean Door Conversation - Guard"] = {
212202,
},
["Erschaffen: Blutrote Phiole"] = {
212205,
},
["Cosmetic - Greater Holy Channeling"] = {
212206,
},
["Hakenklauen"] = {
212207,
},
["Aktivierung der heiligen Kugel"] = {
212208,
},
["Arcane Font FX - Small"] = {
212209,
},
["Join the Party - Boros"] = {
212212,
},
["Cosmetic - Big Holy Explosion"] = {
212213,
258781,
},
["Siegel der Nekrofantasie"] = {
212216,
},
["Kontrolle ist alles"] = {
212217,
354406,
354420,
},
["Arcane Font FX - Large"] = {
212222,
},
["Formel: Segen des Sammlers"] = {
212226,
},
["Teufelsfeuerstrahl"] = {
212228,
},
["Item - Warrior T19 Protection 2P Bonus"] = {
212237,
},
["Dryade beschwören"] = {
212242,
212243,
},
["Item - Warrior T19 Protection 4P Bonus"] = {
212244,
},
["Kritisches Blocken"] = {
212245,
},
["Spröde Statue"] = {
212246,
},
["Goldener Blick"] = {
212247,
},
["Evil Butler Transform Callout 03"] = {
212259,
},
["Evil Butler Transform Callout 04"] = {
212260,
},
["Evil Butler Transform Callout 05"] = {
212261,
},
["Manische Verwandlung, Ausruf 02"] = {
212263,
},
["Manische Verwandlung, Ausruf 03"] = {
212264,
},
["Manische Verwandlung, Ausruf 04"] = {
212265,
},
["Manische Verwandlung, Ausruf 05"] = {
212266,
},
["Wucht des Kämpfers"] = {
212270,
},
["Mordoths Leerenform"] = {
212271,
},
["Schimmernde Bewaffnung"] = {
212272,
},
["Ausdauernde Wache"] = {
212273,
},
["Qa'pla, Kriegsbefehl der Eredar"] = {
212278,
336830,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Adept"] = {
212279,
},
["Cosmetic - Void Lightning 2"] = {
212280,
},
["Build Troop - Student of Niuzao - Ox Adept"] = {
212281,
},
["Symbole des Todes"] = {
212283,
227151,
247895,
319063,
328077,
},
["Feuerstein"] = {
212284,
},
["Therazanes Reaktion erzwingen"] = {
212285,
262703,
},
["Anklickbare Kiste"] = {
212286,
279597,
},
["Selbstsüchtig"] = {
212287,
},
["Brennende Legion"] = {
212291,
},
["Netherzauberschutz"] = {
212295,
},
["Temporale Instabilität"] = {
212297,
212302,
212320,
252249,
252263,
},
["Fleischgolem"] = {
212298,
},
["Cosmetic - Void Lightning 1"] = {
212300,
},
["POI Intro Conversation"] = {
212301,
},
["Good Butler Transform Callout 02"] = {
212308,
},
["Good Butler Transform Callout 03"] = {
212309,
},
["Good Butler Transform Callout 04"] = {
212310,
},
["Schlummerndes Buch verzaubern"] = {
212315,
212360,
},
["Nukitsuke"] = {
212326,
},
["Arkanes Tor"] = {
212328,
},
["Die Klaue des Eliteraubtiers"] = {
212329,
},
["Rotunda Mini Boss Completion Phase"] = {
212330,
},
["Spaltbeil"] = {
212333,
212335,
},
["Glyphe 'Dreizack'"] = {
212339,
225543,
},
["Aura des verzauberten Objekts"] = {
212340,
},
["Dreizack"] = {
212343,
},
["Glyphe 'Haken'"] = {
212354,
225541,
},
["Glyphe 'Kopfjäger'"] = {
212358,
},
["Check for Creep"] = {
212362,
},
["Schlummernde Kiste verzaubern"] = {
212363,
212372,
212374,
},
["Cancel Creep Stack"] = {
212369,
},
["Verhört"] = {
212370,
},
["Fäulnis und Verfall"] = {
212371,
},
["Artifact Respec Visual Effect"] = {
212377,
},
["Schützende Galle"] = {
212384,
212385,
},
["Entzug der Man'ari"] = {
212391,
},
["Schlummernden Stift verzaubern"] = {
212392,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Adept"] = {
212394,
},
["Build Troop - Student of Xuen - Tiger Adept"] = {
212395,
},
["Formel: Verzauberter Stift"] = {
212398,
},
["Hiro der Heiler"] = {
212399,
213473,
},
["Hirogebräu"] = {
212400,
212401,
},
["Dryade beschwören, visuelles Geschoss"] = {
212402,
212409,
212432,
212433,
213025,
},
["Höllenbestienverwandlung"] = {
212405,
},
["Glyphe 'Arachnophobie'"] = {
212407,
225535,
},
["Arachnophobie"] = {
212408,
1301593,
1301594,
1329771,
},
["Glyphe 'Nesingwarys Nemesis'"] = {
212410,
225536,
},
["Nesingwarys Nemesis"] = {
212411,
},
["Adams Löschung von Allem"] = {
212413,
},
["Champion der Runenaxt"] = {
212415,
},
["Nether Rift <NYI>"] = {
212418,
},
["Sturmkuppenklippengängerreittier"] = {
212421,
},
["Schleicherschuss"] = {
212423,
248856,
},
["Runenäxte"] = {
212427,
},
["Shado-Schlag"] = {
212435,
},
["Monsterelementare beschwören"] = {
212450,
},
["Glyphe 'Goblinisches Antigravitationsleuchtfeuer'"] = {
212451,
225539,
},
["Goblinisches Antigravitationsleuchtfeuer"] = {
212452,
},
["Teufelslord rufen"] = {
212459,
212460,
1217445,
},
["Alptraumauflösung rein"] = {
212461,
},
["Irrwisch beschwören, visuell"] = {
212466,
212467,
},
["Fleischhaken"] = {
212470,
212528,
212540,
},
["Blutmaden rufen"] = {
212473,
212475,
212476,
},
["Umgebung des Wachpostens"] = {
212479,
212480,
},
["Ravandwyr - Esara - Intro Conversation"] = {
212484,
},
["Formel: Kräuterkunde der Verheerten Inseln"] = {
212485,
},
["PH Barrier Applies Atonement"] = {
212486,
},
["Formel: Vermessung der Verheerten Inseln"] = {
212487,
},
["Formel: Bergbau der Verheerten Inseln"] = {
212488,
},
["Berittenes Wirken"] = {
212493,
},
["Teufelsrune der Empyreumgesellschaft erschaffen"] = {
212510,
},
["Schiffbrüchige Seemänner: Allianzversion der Quest starten"] = {
212516,
},
["Schiffbrüchige Seemänner: Hordeversion der Quest starten"] = {
212517,
},
["Glyphe 'Gesprungenes Eis'"] = {
212524,
225522,
},
["Gesprungenes Eis"] = {
212525,
},
["Glyphe 'Trockeneis'"] = {
212526,
},
["Trockeneis"] = {
212527,
},
["Laserstrahl"] = {
212529,
},
["Replizieren: Mal des Frosts"] = {
212530,
},
["Astorils Teleporter"] = {
212534,
},
["Phantomkralles Verderbnis"] = {
212536,
},
["Create Smuggler Area Trigger"] = {
212538,
},
["Thraxis trickreiche Treter"] = {
212539,
},
["Sphäre der Auslöschung"] = {
212542,
},
["Boost 2.0 - Unkillable Target Dummy"] = {
212543,
},
["Ritual des Berserkers"] = {
212544,
277480,
},
["BUG - Hide Damage Absorb UI"] = {
212545,
},
["Weckruf"] = {
212546,
213689,
233141,
},
["Teufelsemission"] = {
212547,
251972,
},
["Heiliges Geschoss"] = {
212548,
},
["Conversation - TH - Stage 5"] = {
212550,
},
["Gespensterwanderung"] = {
212552,
212654,
218999,
219006,
219014,
223804,
},
["Mal des Berserkers"] = {
212553,
277499,
},
["Rammansturm"] = {
212554,
212555,
212556,
212557,
},
["Teufelswut beschwören"] = {
212558,
},
["Boost 2.0 - Unkillable Target Dummy - Death Effect"] = {
212560,
},
["Läuterungsauflösung raus"] = {
212562,
},
["Alptraumauflösung raus"] = {
212563,
},
["Befragendes Starren"] = {
212564,
212565,
214957,
},
["Quälende Kugel beschwören"] = {
212567,
212569,
214970,
216934,
216935,
216936,
},
["Umarmung des Steinbluts"] = {
212572,
},
["Nesingwarys Fallentreter"] = {
212574,
212575,
},
["Schweres Fass"] = {
212578,
},
["Teleport: Malornes Alptraum"] = {
212581,
},
["Fass fallen lassen"] = {
212582,
289034,
},
["Ritualeinschnitt"] = {
212583,
},
["Esara Summon Conversation"] = {
212584,
},
["Arena Bounds Level A"] = {
212585,
},
["Sturmschwingenstoß"] = {
212586,
212906,
},
["Arena Bounds Level B"] = {
212588,
},
["Arena Bounds Level C"] = {
212589,
},
["Arena Bounds Level D"] = {
212590,
},
["Arena Bounds Level E"] = {
212591,
},
["Mythische Wahnsinnsstufe A"] = {
212592,
},
["Mythische Wahnsinnsstufe B"] = {
212593,
},
["Mythische Wahnsinnsstufe C"] = {
212594,
},
["Mythische Wahnsinnsstufe D"] = {
212595,
},
["Fass fallen lassen (Winzer)"] = {
212596,
},
["Mythische Wahnsinnsstufe E"] = {
212597,
},
["Manawein tragen"] = {
212598,
},
["Flashwyrm Scene"] = {
212602,
},
["Verwüstungsdämonenjäger"] = {
212612,
462066,
1256955,
},
["Rachsuchtdämonenjäger"] = {
212613,
462067,
1256959,
},
["Wind-Skybox aktivieren"] = {
212614,
},
["Hurrikan-Skybox aktivieren"] = {
212615,
},
["Empyrean Fel Frost Beam (Cosmetic)"] = {
212616,
},
["Hebt an!"] = {
212617,
},
["Vergnügen durch Schmerz"] = {
212618,
},
["Teufelsjäger rufen"] = {
212619,
},
["Dude Tracker"] = {
212622,
212624,
226953,
226954,
},
["Meisterbeschwörer"] = {
212628,
1240189,
},
["Boden läutern"] = {
212630,
212724,
214249,
295959,
},
["Spektralraptor"] = {
212633,
},
["Kiesel"] = {
212634,
228353,
},
["Glyphe 'Kiesel'"] = {
212635,
225552,
},
["Glyphe 'Flackern'"] = {
212636,
225551,
},
["Flackern"] = {
212637,
228355,
237183,
237294,
324701,
345339,
441762,
1255530,
1255531,
1255533,
1255550,
1255556,
1269039,
1269222,
1271951,
1291873,
},
["Netz des Fährtenlesers"] = {
212638,
361127,
},
["Heilender Verband"] = {
212640,
},
["Königin"] = {
212643,
},
["Mal des Frosts: Explosion"] = {
212648,
},
["Snail Race Participant Achievement Credit"] = {
212657,
},
["Jagdtrupp"] = {
212658,
},
["Cosmetic - Wyrmtongue Carrying Whelps"] = {
212659,
},
["Dalaranbrillanz"] = {
212660,
292848,
292849,
},
["Empyrean Fel Aura (Cosmetic)"] = {
212662,
},
["Baron Scaldius"] = {
212665,
},
["Aura: Wächterentfernung"] = {
212666,
213965,
},
["Theryn nähren"] = {
212674,
},
["Inaktives Gefäß beschwören"] = {
212675,
},
["Wusch!"] = {
212677,
251148,
251149,
275326,
275327,
275328,
275329,
275330,
334251,
334253,
385732,
1257917,
},
["Explosivschuss: Detonation!"] = {
212679,
},
["Cosmetic - SitChairMed and Read Scroll Breakable"] = {
212682,
},
["Uralte Verbündete: Abbrechen"] = {
212684,
},
["Sylendra Hainsang beschwören"] = {
212689,
},
["Mylune beschwören"] = {
212693,
219164,
},
["Bummbruls Aufmachung"] = {
212695,
},
["Arkwein erschaffen"] = {
212703,
},
["Fass Arkwein erschaffen"] = {
212705,
},
["Fass entfernen"] = {
212706,
},
["Wolken sammeln"] = {
212707,
212708,
212709,
212710,
212711,
212712,
215294,
},
["Yvelyns Zorn"] = {
212713,
212714,
215416,
215418,
215419,
215420,
},
["Banner der Macht"] = {
212719,
},
["Seelenfeuergeschosse"] = {
212725,
},
["Mächte des Alptraums"] = {
212726,
212976,
212978,
},
["Detonieren: Mal des Frosts"] = {
212734,
212735,
},
["Frostpfütze"] = {
212736,
222138,
},
["Infernofalke"] = {
212737,
},
["Gewölbetürrückstoß W"] = {
212745,
},
["Zoom"] = {
212749,
320543,
},
["Kurier töten"] = {
212750,
},
["Heilsamer Seegang"] = {
212751,
277036,
},
["Schmachvolle Opferung"] = {
212756,
},
["Weltquest - Erfolgszauber - Umhüllung von 'Wirken erzwingen'"] = {
212759,
212761,
},
["Conversation: Torok Taunt"] = {
212760,
212762,
},
["Weißer Wanderer"] = {
212764,
212765,
},
["Buchtod"] = {
212766,
},
["Sturmdrache frisst"] = {
212768,
},
["Zum Kommandoturm teleportieren"] = {
212769,
},
["Dämonenkanalisierung"] = {
212774,
236660,
249060,
},
["Befehl des Jarls"] = {
212775,
},
["Arkweintrinkschlauch füllen"] = {
212779,
},
["Wein anbieten"] = {
212781,
},
["Zauberstabübung"] = {
212782,
},
["Vollen Arkweintrinkschlauch erschaffen"] = {
212783,
},
["Augensturm"] = {
212784,
212790,
212791,
},
["Boost 2.0 [Warrior|Arms] - Set CD for CS for practice"] = {
212789,
},
["Brandmal von Argus"] = {
212794,
212795,
213740,
215413,
220109,
},
["Hassbrutdetonation"] = {
212797,
},
["Meeresfessel"] = {
212798,
212844,
212851,
},
["Teleportationsleuchtfeuer"] = {
212799,
},
["Zwischen den Seiten"] = {
212804,
212949,
212956,
212957,
229726,
229731,
229735,
371003,
},
["Boost 2.0 - On Step Start Delay"] = {
212805,
},
["Übergeordnet: Brotkrumenquest zur Einweisung starten"] = {
212807,
},
["GEZWICKT!"] = {
212808,
},
["Driftwood Kill Credit"] = {
212809,
},
["Perlenbelohnung"] = {
212810,
},
["Seetanggestank"] = {
212811,
},
["???"] = {
212812,
459549,
},
["Frostnovastatus"] = {
212815,
},
["Dem Schmerz hingeben"] = {
212816,
},
["Flammender Untergang"] = {
212817,
212818,
389220,
414585,
465094,
465095,
465096,
465268,
465276,
471541,
1307369,
1307371,
1307372,
},
["Verbissenheit der Illidari"] = {
212819,
389695,
},
["Seelen verschlingen"] = {
212821,
213723,
213732,
253504,
284447,
},
["Wieder in Reichweite"] = {
212823,
1290064,
},
["Range Checker - Far"] = {
212824,
228414,
},
["Too Close"] = {
212825,
},
["Alarmbereit"] = {
212826,
},
["Seelen zerbrechen"] = {
212827,
},
["Valtrois, Übergang, Wächteraura"] = {
212828,
},
["Schutzstacheln"] = {
212829,
212871,
},
["Tachyonimpuls"] = {
212831,
},
["Kriecher verschwinden lassen"] = {
212833,
},
["Knisternder Elektroschock"] = {
212837,
212838,
212841,
},
["Portal sabotieren"] = {
212839,
},
["Entdeckungsreichweite verringern"] = {
212843,
},
["Das Wissen des Rates"] = {
212846,
},
["Frostmagie wirken"] = {
212848,
},
["Klongranate"] = {
212849,
},
["Teufelslohenportalphase"] = {
212865,
},
["Schallende Trompete"] = {
212868,
},
["Wissen aufprägen"] = {
212869,
212923,
},
["Leerenphantom beschwören"] = {
212870,
},
["Feuerrote Zerfledderer"] = {
212875,
236757,
},
["7.0 Pet Battles - Pet Supplies"] = {
212883,
},
["Mystic Conversation"] = {
212890,
212891,
212892,
},
["Sicht von Zoth"] = {
212893,
},
["Dämonenflammen"] = {
212894,
},
["Schimmerfeldeffekt"] = {
212896,
},
["Helya Conversation"] = {
212898,
212900,
212902,
212903,
212904,
212907,
212916,
212917,
212918,
212919,
},
["Teufelsschlagdetonation"] = {
212901,
},
["Schimmerfeld"] = {
212908,
},
["Book Credit 01"] = {
212912,
},
["Buch-Credit 02"] = {
212913,
},
["Buch-Credit 03"] = {
212914,
},
["Statische Kugel erschaffen kosmetisch"] = {
212915,
},
["Abscheulicher Ausfluss"] = {
212920,
212928,
212930,
212933,
},
["Schimmerfeldverstohlenheit"] = {
212922,
},
["Zeichen der Qual"] = {
212926,
212927,
212931,
212932,
212934,
212937,
},
["Gabe des Schutzes"] = {
212929,
},
["Sal'salabims Stärke"] = {
212935,
383697,
},
["Banner des Schutzes"] = {
212936,
},
["Lorin beschwören"] = {
212938,
},
["Sylessa beschwören"] = {
212939,
},
["Cyrille beschwören"] = {
212941,
},
["Reabsorption"] = {
212942,
382820,
382998,
},
["Kohlenpfanne der aquatischen Harmonie"] = {
212945,
212946,
},
["Beam - Test - Crash"] = {
212947,
},
["Zur Ermordung markiert"] = {
212952,
},
["Gabe der Verjüngung"] = {
212953,
212954,
},
["Assassinentrio beschwören"] = {
212955,
},
["Interaktive Verzögerung"] = {
212958,
},
["Heilertrio beschwören"] = {
212959,
},
["Schadenstrio beschwören"] = {
212960,
},
["Meryl Very Sick Conversation"] = {
212961,
},
["Aquatische Verderbnis"] = {
212963,
},
["Banner der Verjüngung"] = {
212964,
},
["Zauber umkehren: Sitz 1 nutzen (AKTUELLES ZIEL)"] = {
212965,
},
["Elende Fäulnis"] = {
212967,
212973,
456057,
},
["Sklaventreibernetz"] = {
212968,
},
["Lockvogelfalle"] = {
212970,
213002,
213004,
},
["Lana'thels Wehklagen"] = {
212974,
212975,
},
["Widderwurzel"] = {
212977,
},
["Blinzelblinzel"] = {
212979,
212982,
212983,
},
["Widderstoß"] = {
212980,
327099,
},
["Im Korb verstecken"] = {
212984,
213204,
},
["Unsichtbarkeit beenden"] = {
212985,
213206,
1282524,
},
["Schimmernde Feder"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["Korb beschwören"] = {
212990,
},
["Fänge von Ashamane aufnehmen"] = {
212994,
214714,
},
["Ping Basket"] = {
212995,
},
["Conversation - Lanigosa Arrives at Chasm"] = {
212996,
},
["Fallendetonation"] = {
213005,
},
["Alle Passagiere abwerfen und verschwinden"] = {
213007,
},
["Eldragosas zurückgehaltenes Wissen"] = {
213008,
},
["Conversation - Jotun Defeated"] = {
213009,
},
["Versengte Kriegsklingen"] = {
213010,
213011,
},
["Dunkler Ruf"] = {
213012,
},
["Varo'thens Zwang"] = {
213014,
213019,
},
["Saatschild, visuell"] = {
213016,
},
["Von Schmerz getrieben"] = {
213017,
},
["Conversation - Lanigosa Begins Fight"] = {
213018,
},
["Kill Credit: Jotun Defeated"] = {
213020,
},
["Conversation - Lanigosa After Fight"] = {
213021,
},
["Netz, visuell"] = {
213023,
},
["Stop the Bombardment: Demon Ward Defense Missile 02"] = {
213024,
},
["Spinnenanimationsersatz"] = {
213027,
},
["Geheime passive Fähigkeit"] = {
213028,
},
["Geheimnis"] = {
213030,
},
["Kleidertruhe: Einwohner von Dalaran"] = {
213031,
213035,
},
["Kleidertruhe: Geschmolzener Kern"] = {
213032,
213037,
},
["Kleidertruhe: Oper von Karazhan"] = {
213033,
213036,
},
["Der große böse Wolf"] = {
213034,
},
["Knockback / Knock Up"] = {
213042,
},
["Schubdüsen aktivieren"] = {
213043,
283840,
},
["Dampfreinigung"] = {
213045,
248782,
},
["Potenzierender Tritt"] = {
213047,
},
["Bungeeseil"] = {
213048,
},
["Obsidianfäuste"] = {
213051,
},
["Bedrohliche Schatten"] = {
213052,
213056,
246940,
246941,
248523,
},
["Fioras Runenaufladung"] = {
213053,
},
["Lockvogelfallendetonation"] = {
213054,
},
["Staffellauf"] = {
213055,
},
["Fallenfehlzündung"] = {
213060,
},
["Bungee Cord Cancel"] = {
213065,
},
["Portal: Erzmagier Vargoths Rückzugsort"] = {
213075,
},
["Portal: Archmage Vargoth's Retreat (Teleport)"] = {
213076,
},
["Portal Effect: Archmage Vargoth's Retreat"] = {
213077,
},
["Steinwurffahrzeug"] = {
213078,
252129,
372063,
387305,
387736,
440398,
1237850,
},
["Costume 01"] = {
213080,
},
["Kostümzuweiser"] = {
213081,
213091,
225472,
},
["Test Flamestrike (Sarah)"] = {
213084,
},
["Costume 09"] = {
213089,
},
["Fleisch!"] = {
213090,
},
["Überschreiben von Auferstehung"] = {
213094,
317433,
},
["Costume 02"] = {
213095,
},
["Costume 03"] = {
213096,
},
["Costume 04"] = {
213097,
},
["Costume 05"] = {
213098,
},
["Costume 06"] = {
213099,
},
["Costume 07"] = {
213100,
},
["Costume 08"] = {
213101,
},
["Costume 10"] = {
213102,
},
["Costume 11"] = {
213103,
},
["Costume 12"] = {
213104,
},
["Costume 13"] = {
213105,
},
["Costume 14"] = {
213106,
},
["Costume 15"] = {
213107,
},
["Costume 16"] = {
213108,
},
["Verbotene Berührung des verborgenen Meisters"] = {
213112,
213114,
},
["Blutfangwitwe"] = {
213115,
},
["Zeit klauen"] = {
213116,
227679,
337569,
},
["Hassnatterkanonenaura"] = {
213117,
},
["In Erzmagier Vargoths Rückzugsort teleportieren"] = {
213119,
},
["Aus Erzmagier Vargoths Rückzugsort teleportieren"] = {
213120,
},
["Auge beschwören"] = {
213122,
},
["Giftige Lache"] = {
213123,
213124,
213781,
213789,
213790,
215489,
215492,
222925,
223065,
224860,
225046,
225519,
1295702,
},
["Frostiges Starren"] = {
213126,
},
["Schwarze Kugeln"] = {
213127,
419843,
419845,
},
["Fillmaffs Stab"] = {
213128,
},
["Bungee Conversation"] = {
213129,
},
["Gesunder Appetit"] = {
213133,
},
["Teufelsfeuerhöllenbestie"] = {
213134,
},
["Übelriechender Fleischbrocken"] = {
213135,
},
["Begabter Student"] = {
213136,
227678,
},
["Mit Fleisch bedeckt"] = {
213138,
},
["Taming Dummy Aura 1"] = {
213139,
},
["Taming Dummy Aura 2"] = {
213140,
},
["Taming Dummy Aura 3"] = {
213141,
},
["Taming Dummy Aura 4"] = {
213142,
},
["Zerquetscht sie"] = {
213144,
},
["Sturmkuppenworgreittier"] = {
213147,
},
["Ansprungangriff"] = {
213151,
},
["Helgischt, Strick des Nebelmarodeurs"] = {
213154,
},
["Mal von Helgischt"] = {
213156,
},
["Räuberischer Blutstarrer"] = {
213158,
},
["Feinmotorik"] = {
213160,
},
["Schnell wie der fließende Strom"] = {
213161,
213177,
1263345,
1263346,
},
["Schneefederreißer"] = {
213163,
},
["Prächtiger Düsterschnabel"] = {
213164,
},
["Viridianscharfkralle"] = {
213165,
},
["Cora befreien"] = {
213169,
},
["Befehlsleiste"] = {
213170,
260534,
344857,
},
["Gespräch: Quest \"Arkane Gemeinschaft\" angenommen"] = {
213171,
},
["Empathische Verbindung"] = {
213172,
},
["Fortbewegungsmittel nutzen (Eigentümer zum Aufsitzen zwingen, keine Einschränkungen)"] = {
213174,
},
["Teleport: Schrein von Malorne"] = {
213176,
},
["Drachenfeuergebräu"] = {
213183,
227681,
383994,
387621,
},
["Alptraumsaft"] = {
213187,
},
["Fluch der Heimgesuchten"] = {
213188,
},
["Taming Dummy Aura 5"] = {
213199,
},
["Freiheit der Herde"] = {
213200,
},
["Persönlichen Spionagekorb beschwören"] = {
213203,
},
["Alptraumprankenhieb"] = {
213207,
},
["Immer feste drauf"] = {
213208,
},
["Stahlgebundener Verschlinger"] = {
213209,
},
["Nüsschen beschwören"] = {
213211,
},
["Iadreth beschwören"] = {
213215,
},
["Blick des Richturteils"] = {
213221,
213222,
213223,
314647,
314650,
314656,
317595,
},
["Alptraumnova"] = {
213224,
},
["Mal der Dämmerungslilie"] = {
213225,
},
["Rekrut der Empyreumgesellschaft"] = {
213226,
},
["Nachtgeborenenverkleidung"] = {
213228,
},
["Horux beschwören"] = {
213230,
},
["Zorux beschwören"] = {
213231,
},
["Faule Eier"] = {
213232,
},
["Ungeladener Gast"] = {
213233,
213235,
},
["Reliktschild"] = {
213234,
},
["Zone der Wahrheit"] = {
213236,
213237,
},
["Das Relikt sehen"] = {
213246,
},
["Gespräch zwischen Ishpip und Meister"] = {
213247,
},
["Transmutieren: Erz zu Stoff"] = {
213248,
213259,
251310,
},
["Transmutieren: Stoff zu Häuten"] = {
213249,
213260,
251314,
},
["Transmutieren: Häute zu Erz"] = {
213250,
213261,
},
["Transmutieren: Erz zu Kräutern"] = {
213251,
213262,
251309,
},
["Transmutieren: Stoff zu Kräutern"] = {
213252,
213263,
},
["Transmutieren: Häute zu Kräutern"] = {
213253,
213264,
},
["Transmutieren: Fisch zu Edelsteinen"] = {
213254,
213266,
251822,
},
["Transmutieren: Fleisch zu Hosen"] = {
213255,
213267,
},
["Transmutieren: Fleisch zu Begleiter"] = {
213256,
213268,
251808,
},
["Transmutieren: Blut von Sargeras"] = {
213257,
213271,
},
["Instabiler Rissstein"] = {
213258,
},
["Iadreth Ping - Intro"] = {
213265,
},
["Iadreth Ping - Wave 1 Complete"] = {
213269,
},
["Iadreth Ping - Wave 2 Complete"] = {
213270,
},
["Iadreth Ping - Banter Self"] = {
213272,
},
["Blutrechte"] = {
213273,
},
["Detonieren: Sengendes Brandmal"] = {
213275,
213276,
},
["Hinweisgeber"] = {
213280,
213285,
225474,
324005,
},
["Dämonische Strahlung"] = {
213282,
213284,
213287,
213292,
},
["Kämpft um Ruhm und Ehre!"] = {
213289,
},
["Funken erschaffen"] = {
213293,
219297,
},
["Commander Area Trigger"] = {
213295,
},
["Cancel Commander Ping Aura"] = {
213296,
},
["Fleisch kochen"] = {
213297,
262246,
},
["Aufgestelltes Nackenhaar"] = {
213299,
},
["Fällen"] = {
213301,
219181,
258657,
289597,
289638,
323015,
323019,
325589,
},
["Rechtschaffene Empörung"] = {
213304,
},
["Verschlagene Blicke"] = {
213305,
},
["Herzhaftes Steak"] = {
213308,
},
["Teleport: Traumpfad"] = {
213309,
},
["Flug nach Ashamanes Sturz"] = {
213310,
213317,
213321,
213322,
},
["Iadreth Ping - Escort Complete"] = {
213311,
},
["Gebrüll der Höhlenmutter"] = {
213312,
},
["Ping Rabenbär"] = {
213315,
},
["Hippogryph des Hains der Träume"] = {
213318,
213319,
213330,
213332,
},
["Überleben fehlgeschlagen"] = {
213323,
},
["Detonieren: Arkane Kugel"] = {
213328,
213390,
},
["Winken"] = {
213333,
241841,
454364,
454368,
454369,
1228429,
},
["Flug zum Hain der Träume"] = {
213335,
213336,
225016,
},
["Haustierbett"] = {
213337,
299578,
},
["Großes Nordurhorn"] = {
213339,
},
["Abriegeln"] = {
213343,
259711,
296019,
296023,
302004,
355153,
356942,
356943,
},
["Geburt eines Verderbnisscheusals"] = {
213345,
},
["Suramar Demon Reaction Ping - Citizen"] = {
213348,
},
["Feuerkernhöllenbestie"] = {
213349,
},
["Frostsplitterhöllenbestie"] = {
213350,
},
["Rabenbärritual"] = {
213351,
},
["Memory Actor Visual"] = {
213352,
},
["Bodenerschütterndes Schmettern"] = {
213354,
213355,
213356,
},
["Akainus absolute Gerechtigkeit"] = {
213359,
},
["Drehend"] = {
213361,
},
["Der Traum, mythisch, Timer"] = {
213364,
},
["Tanz ändern"] = {
213365,
},
["Rowdy visuell"] = {
213366,
},
["Tanz beenden"] = {
213367,
},
["Gespräch mit Wildheitsdruiden"] = {
213368,
},
["Kranichheilung"] = {
213370,
213373,
},
["Tanz abbrechen"] = {
213371,
},
["Erinnerung unterdrücken"] = {
213372,
},
["Erinnerungsinteraktionsaura, Welle 1"] = {
213374,
},
["Hierher"] = {
213375,
},
["Donnernder Schuss"] = {
213379,
},
["Fehlgeschlagenes Ritual"] = {
213383,
},
["Trübes Gebräu herbeibeschwören"] = {
213387,
213388,
},
["Splitterfallen"] = {
213396,
213401,
213402,
213406,
213412,
},
["Schriftrolle tragen"] = {
213399,
341380,
},
["Wandernde Seele"] = {
213404,
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["Trübes Gebräu"] = {
213408,
},
["Verfolgungsaura"] = {
213409,
299179,
300096,
311285,
414784,
},
["Dämonisch"] = {
213410,
321453,
431470,
432611,
1320231,
},
["Arme Seele in Not"] = {
213413,
},
["Lebensmittelvergiftung"] = {
213416,
217846,
},
["Naralex' Resultate"] = {
213419,
},
["Seelenessenz"] = {
213422,
},
["Reaktion von Nesingwarys Lager"] = {
213425,
},
["Fegender Schlag"] = {
213426,
313332,
317943,
345232,
352674,
360076,
360161,
360165,
360172,
360206,
360209,
367747,
},
["Künstlicher Schaden"] = {
213428,
219655,
226829,
},
["Gegenstände entfernen"] = {
213429,
},
["Nagender Adler"] = {
213431,
},
["Battle Worm 2 (Skyhorn)"] = {
213433,
},
["Wanderers Spezial"] = {
213435,
213436,
213437,
213438,
},
["Battle Worm 1 (Rivermane)"] = {
213439,
},
["Battle Worm 3 (Stonedark)"] = {
213440,
},
["Verdammte Seele"] = {
213441,
352231,
352233,
363250,
363251,
},
["Totem der Flussmähnen"] = {
213442,
213444,
},
["Zotstik springt hinab"] = {
213446,
},
["Timer für Wichtel verschwinden lassen"] = {
213452,
},
["Verstärkung der Teufelsschmiede"] = {
213453,
},
["Erinnerungsaura"] = {
213454,
1225806,
1225807,
},
["Ping Thalyssra (Scenes from a Memory)"] = {
213455,
},
["Erinnerungsinteraktionsaura, Welle 2"] = {
213459,
},
["Erinnerungsinteraktionsaura, Welle 3"] = {
213461,
},
["Maskerade entfernen"] = {
213462,
226740,
232769,
},
["Dämon beherrschen"] = {
213463,
225561,
},
["Geschwader der Himmelshörner"] = {
213467,
213474,
241897,
},
["Erinnerungsinteraktionsaura, Welle 4"] = {
213468,
},
["Chens Verteidigung"] = {
213471,
},
["Netzdrüse werfen"] = {
213481,
},
["Diamant erschaffen"] = {
213482,
},
["Netzfeld"] = {
213483,
213484,
},
["Dietriche erschaffen"] = {
213485,
},
["Dämonensicht"] = {
213486,
},
["Conversation"] = {
213487,
213493,
213514,
214296,
214300,
214703,
214710,
227746,
229494,
229671,
230012,
231195,
231253,
231496,
232264,
237860,
244889,
245043,
245116,
245117,
246987,
246988,
246990,
247822,
247823,
247824,
248282,
248283,
248284,
248285,
248286,
248287,
248431,
248432,
248433,
248434,
250129,
250518,
250561,
250562,
250563,
250564,
250565,
250566,
250667,
250668,
250920,
251066,
251099,
251194,
251214,
251250,
251252,
251255,
251256,
251343,
251950,
251951,
252058,
252059,
252069,
252079,
252081,
252160,
252161,
252218,
252223,
252224,
252225,
252226,
252227,
252228,
252229,
252332,
252333,
252466,
252467,
252805,
252806,
252807,
252808,
252809,
252810,
252811,
252812,
252813,
252814,
252815,
252816,
252817,
252818,
252819,
252820,
252821,
252822,
252823,
252824,
252825,
252826,
252898,
252899,
252900,
252901,
252999,
253225,
253315,
253316,
253388,
253389,
253392,
253393,
255962,
263836,
263837,
264601,
264602,
264695,
264696,
264707,
264716,
264717,
264718,
264719,
264721,
264722,
264723,
264724,
264726,
264727,
264728,
264729,
264781,
264782,
264808,
264809,
264822,
264824,
264850,
264851,
264932,
264933,
264934,
265058,
265059,
265406,
265603,
265619,
265696,
265697,
265795,
265796,
267123,
267124,
267125,
267126,
267151,
267352,
267353,
267363,
267365,
267829,
267946,
268090,
268092,
268093,
268097,
268098,
268100,
268102,
268104,
268105,
268106,
268107,
268108,
268109,
268110,
268111,
268112,
268113,
268114,
268115,
268116,
268117,
268118,
268119,
268120,
268121,
268123,
268124,
268132,
268133,
268134,
268135,
268136,
268137,
268138,
268139,
268141,
268142,
268143,
268145,
268146,
268147,
268149,
268150,
268151,
268152,
268154,
268155,
268156,
268157,
268159,
268160,
268161,
268162,
268163,
268164,
268181,
268182,
268189,
268190,
268318,
268319,
268320,
268321,
268323,
268324,
268325,
268326,
268327,
268328,
268367,
268368,
268379,
268380,
268404,
268406,
268445,
268449,
268453,
268454,
268455,
268456,
268487,
268488,
268588,
268601,
268606,
268614,
268628,
268630,
268633,
268635,
268687,
268688,
268821,
268822,
269012,
269014,
269158,
269159,
269488,
269489,
270712,
270715,
270716,
270725,
270726,
270728,
270729,
270730,
270731,
270732,
270733,
270735,
270736,
270737,
270738,
270739,
270740,
270741,
270743,
270744,
270745,
270746,
270747,
270748,
270749,
270750,
270751,
270752,
270753,
270754,
270755,
270761,
270762,
270763,
270764,
270765,
270766,
270768,
270769,
270770,
270771,
270772,
270773,
270774,
270775,
270776,
270777,
270778,
270779,
270780,
270781,
270782,
270783,
270784,
270786,
270787,
270788,
270789,
270790,
270791,
270792,
270793,
270794,
270795,
270796,
270797,
270798,
270799,
270800,
270801,
270802,
270803,
270805,
270806,
270807,
270821,
270822,
270840,
270847,
270848,
270849,
270850,
270851,
270852,
270853,
270854,
270855,
270856,
270857,
270858,
270859,
270860,
270861,
270862,
270863,
270864,
270880,
270883,
270884,
270906,
270907,
270909,
270911,
270912,
270913,
270914,
270915,
270916,
270917,
270918,
270919,
271081,
271082,
271085,
271086,
271088,
271089,
271090,
271091,
271235,
271236,
271469,
271470,
271471,
271472,
271473,
271474,
271475,
271476,
271477,
271478,
271506,
271507,
271512,
271513,
271514,
271515,
271516,
271517,
271521,
271522,
271523,
271524,
271525,
272198,
272199,
273442,
273582,
273584,
273585,
273586,
273588,
273589,
273590,
273591,
273592,
273593,
273594,
273595,
273596,
273648,
273649,
273722,
273723,
273879,
273880,
273881,
273882,
273894,
273925,
273926,
273928,
273929,
274622,
274640,
274641,
274666,
274667,
274668,
274669,
274670,
274672,
274673,
274674,
274675,
274677,
274678,
274679,
274681,
274863,
274864,
274865,
274866,
274867,
274868,
274869,
274870,
274871,
274872,
274873,
274874,
274875,
274876,
274877,
274878,
274879,
274880,
274881,
274882,
274883,
274884,
275075,
275938,
275939,
275941,
275942,
275943,
275944,
275945,
275946,
275947,
275948,
275949,
275950,
275951,
275952,
278238,
278451,
278453,
278586,
278590,
279188,
279192,
279279,
279280,
279625,
279627,
281500,
281645,
281646,
281647,
281649,
281693,
281697,
281967,
281972,
282639,
282640,
282641,
282643,
282644,
282645,
282646,
282647,
282648,
282649,
282650,
282651,
282652,
282653,
282654,
282655,
282656,
282657,
282658,
282659,
282660,
282661,
283115,
283116,
283119,
283120,
283154,
283155,
283355,
283356,
283568,
283569,
283702,
283703,
283820,
283821,
283822,
283872,
283873,
283874,
283875,
284303,
284304,
284531,
284533,
284535,
284536,
284537,
284538,
284539,
284541,
284574,
284575,
285102,
285103,
285104,
285105,
285106,
285107,
285108,
285109,
285110,
285111,
285112,
285113,
285114,
285115,
285116,
285117,
285119,
285121,
285122,
285123,
285129,
285130,
285131,
285132,
285133,
286013,
286014,
286303,
286507,
286513,
286678,
286679,
287008,
287010,
287012,
287013,
287014,
287018,
287019,
287022,
287023,
287029,
287031,
287032,
287077,
287078,
287148,
287248,
287422,
287426,
287489,
287555,
287577,
287584,
287618,
287628,
287842,
287856,
287857,
287858,
287985,
288003,
288367,
288762,
288805,
288886,
289008,
289010,
289020,
289029,
289046,
289049,
289056,
289227,
289231,
289309,
292546,
292548,
292549,
292554,
295103,
295104,
295105,
295106,
297884,
297885,
297886,
297887,
298506,
298773,
298775,
298778,
298780,
299633,
299634,
299635,
299636,
299637,
299638,
299639,
299640,
299641,
299642,
299643,
299644,
300089,
300094,
300592,
300725,
303066,
316681,
316682,
323082,
323083,
323084,
323085,
323086,
327033,
327034,
327035,
327036,
327333,
331184,
331720,
331724,
333025,
333026,
333169,
338440,
344514,
1229004,
},
["Dämon vernichten"] = {
213488,
},
["Rabenbärtod"] = {
213489,
},
["Bierbart"] = {
213494,
213495,
214372,
214373,
},
["Hastig zusammengeschusterte Bombe"] = {
213500,
},
["Arkaner Nebel"] = {
213504,
},
["Im Boot fahren"] = {
213507,
258957,
262440,
287703,
287749,
287750,
},
["Besudelter Quell"] = {
213515,
},
["Resurgence (debug)"] = {
213517,
},
["Lavanova"] = {
213518,
},
["Verfluchte Crew"] = {
213522,
213523,
213530,
249930,
249931,
249951,
},
["Kriegerheld geheilt"] = {
213524,
},
["Besatzungsmitglieder zerschmettern"] = {
213532,
213533,
},
["Todesaura des Drachen"] = {
213536,
},
["Blutiges Festnageln"] = {
213537,
},
["Schnellschüsse"] = {
213538,
257075,
257077,
},
["Mornaths Schlüssel besorgen"] = {
213558,
},
["Toxischer Wirbel"] = {
213559,
1316351,
1316352,
1316353,
1316354,
1316811,
1318637,
},
["Drake Dead Aura Effect (2)"] = {
213561,
},
["Kill Credit: \"Estate Jewelery: Haute Claw-ture\""] = {
213562,
},
["Kill Credit: Murloc Finale"] = {
213563,
},
["Beleben: Arkane Kugel"] = {
213564,
},
["Beleben: Sengendes Brandmal"] = {
213567,
},
["Sausender Seebär"] = {
213580,
213581,
213584,
213588,
213590,
},
["Explosives Kreischen"] = {
213582,
238590,
336584,
1252067,
1277773,
1277774,
},
["Verderbnisbeschuss"] = {
213585,
213586,
213587,
213591,
213592,
},
["Säule der Schöpfung beschwören"] = {
213589,
},
["Maske"] = {
213601,
1231362,
},
["Kill Credit: Arrexis Note Found"] = {
213603,
},
["Complete Event"] = {
213604,
213671,
213684,
213827,
214149,
214150,
214151,
214152,
214153,
214154,
214155,
214156,
214157,
214159,
214160,
214161,
},
["Heiliger Zauberschutz"] = {
213610,
233473,
234682,
240521,
},
["Schattenherbeirufung"] = {
213612,
213637,
213639,
213641,
213643,
213647,
213649,
},
["Reiter erwecken"] = {
213614,
213633,
213679,
213930,
215173,
215174,
215175,
215181,
217690,
217691,
217692,
220560,
220561,
220562,
224211,
224227,
},
["Setzling detonieren"] = {
213615,
213619,
},
["Schrein in Gefahr"] = {
213616,
213675,
228497,
},
["Tür verschwinden lassen"] = {
213618,
214818,
},
["Grausames Schlitzen"] = {
213620,
},
["Zwielichtfuror"] = {
213627,
301973,
301977,
302006,
302009,
1270250,
},
["Krankheit läutern"] = {
213634,
440006,
},
["Ochsenrekrut"] = {
213636,
213727,
213729,
218101,
218102,
218103,
218113,
218114,
218115,
},
["Toxine läutern"] = {
213644,
426184,
440013,
},
["Spirituelle Läuterung"] = {
213654,
},
["Arkane Energiebarriere"] = {
213655,
},
["Auge des Schreckens"] = {
213656,
220242,
446261,
},
["Brüllen des Schreckens"] = {
213657,
},
["Herstellen: Schlüpfriges Gebräu"] = {
213658,
289922,
},
["Last Bunny Ping"] = {
213659,
},
["Third Bunny Ping"] = {
213660,
},
["Second Bunny Ping"] = {
213661,
},
["First Bunny Ping"] = {
213662,
},
["Erstickende Netze"] = {
213663,
373027,
373048,
373085,
395306,
},
["Schlüpfriges Gebräu"] = {
213664,
224551,
354540,
},
["Räuberischer Nebel"] = {
213665,
},
["Sich zeigen"] = {
213668,
213683,
214677,
},
["Netzkugel"] = {
213669,
227228,
451567,
},
["Teleport: Alodis Gewölbe"] = {
213681,
},
["Brut locken"] = {
213687,
241494,
},
["Millhouse Intro Conversation"] = {
213695,
},
["Cosmetic Arcane Lightning"] = {
213696,
},
["Beifall der Meute"] = {
213697,
213698,
214996,
214998,
336651,
},
["Timeout-Aura, Welle 4"] = {
213700,
},
["Herbeigezauberte Erfrischung geben"] = {
213704,
225715,
225722,
},
["Arkane Zwiesprache beenden"] = {
213705,
},
["Kill Credit:Ly'leth Lunastre"] = {
213706,
},
["Despawn All Memories"] = {
213707,
},
["Vorsichtiger Schwung"] = {
213712,
},
["Lebensspendendes Wasser"] = {
213713,
213714,
213722,
},
["Grünes Schaumstoffschwert anlegen"] = {
213715,
},
["Fourth Bunny Ping"] = {
213717,
},
["Fifth Bunny Ping"] = {
213718,
},
["Sixth Bunny Ping"] = {
213719,
},
["Seventh Bunny Ping"] = {
213720,
},
["Bluttrinkaura von Schicksal und Fügung"] = {
213721,
},
["Lied aus der Tiefe"] = {
213728,
264241,
},
["Gelöste Schlacke"] = {
213730,
213731,
213733,
213734,
},
["Spinnlingtoxin"] = {
213741,
213758,
},
["Eisenschuppe"] = {
213742,
},
["Mana Wine Kill Credit"] = {
213751,
},
["Tigerrekrut"] = {
213752,
213755,
213756,
218093,
218094,
218095,
218149,
218150,
218151,
},
["Update Player Phase/Auras After 1 Sec"] = {
213759,
},
["Wegbrennen"] = {
213763,
213765,
213768,
450142,
450145,
450148,
},
["Kriechende Verschmelzung"] = {
213766,
},
["Kranichrekrut"] = {
213767,
213774,
213775,
},
["Kriechenden Schrecken erschaffen"] = {
213773,
213776,
},
["Elementar herbeizaubern"] = {
213783,
},
["Herzhafte Mahlzeit"] = {
213787,
273803,
},
["Blauen Koloss erschaffen"] = {
213792,
},
["Blubberndes Wasser"] = {
213794,
},
["Kalecgos' Frosteruption"] = {
213798,
},
["Türkisfarbenen Koloss erschaffen"] = {
213799,
},
["Grünen Koloss erschaffen"] = {
213800,
},
["Grauen Koloss erschaffen"] = {
213802,
},
["Instabile Elemente"] = {
213806,
},
["Magieexplosion"] = {
213808,
213809,
},
["Blauen Koloss beschwören"] = {
213810,
},
["Grünen Koloss beschwören"] = {
213812,
},
["Türkisfarbenen Koloss beschwören"] = {
213813,
},
["Grauen Koloss beschwören"] = {
213814,
},
["Kalecgos' Frosteruption regelmäßig"] = {
213817,
},
["Losloslos"] = {
213818,
},
["Zweitwaffe"] = {
213819,
384391,
384404,
},
["Seltsam geladener Ring"] = {
213821,
},
["Massives Kreischen"] = {
213822,
241876,
},
["Verschlingende Mandibeln"] = {
213823,
},
["Zerfetzendes Anspringen"] = {
213824,
},
["Flammengeist herbeizaubern"] = {
213825,
213832,
213841,
},
["Spritzendes Wasser"] = {
213828,
241680,
},
["Tasche tragen"] = {
213834,
},
["Fluch der Seide"] = {
213836,
},
["Blasser Ritualkreis"] = {
213837,
237784,
},
["Anmut des Irrwischs"] = {
213838,
226314,
},
["Strahlende Flammen"] = {
213839,
213840,
},
["Zweitwaffe halten"] = {
213845,
},
["Zweitwaffe abfeuern"] = {
213848,
},
["Irrwischbeschützer"] = {
213849,
},
["Replizieren: Arkane Kugel"] = {
213852,
},
["Beleben: Mal des Frosts"] = {
213853,
},
["Energieexplosion"] = {
213855,
213863,
226937,
229496,
293062,
360644,
376772,
385959,
448219,
1224809,
1232843,
1242273,
},
["Eisige Verzauberung"] = {
213864,
216389,
},
["Teufelslava"] = {
213865,
235263,
243091,
251701,
251702,
},
["Feurige Verzauberung"] = {
213867,
225726,
253582,
253583,
253654,
253664,
},
["Kristallsalve"] = {
213868,
426345,
449069,
449070,
},
["Magische Verzauberung"] = {
213869,
},
["Teufelsverzauberung"] = {
213870,
},
["Kill Credit: Focus Taken"] = {
213880,
},
["Kyrtos Finale Cosmetic Phase"] = {
213881,
},
["Arkane Monstrosität beschwören"] = {
213885,
},
["Leistung erhöhen"] = {
213889,
},
["Testfeuerball"] = {
213892,
},
["Machtausstoß"] = {
213900,
},
["Willkommen an Ashamanes Sturz"] = {
213906,
},
["Sture Entschlossenheit"] = {
213907,
213908,
214374,
214376,
216424,
},
["Essenz der Gefallenen"] = {
213911,
},
["Gespenst/Banshee beschwören"] = {
213912,
},
["Rückwirkung"] = {
213915,
},
["Teufelskernhundharnisch"] = {
213916,
},
["Memories Apply Interact Shader"] = {
213917,
},
["Blutopfer"] = {
213918,
265042,
265283,
268973,
268978,
269003,
269010,
1306517,
1306549,
1306550,
1306641,
1306657,
},
["Reiter erwecken - Frostaura"] = {
213919,
213920,
},
["The Shrine in Peril - Abandon"] = {
213922,
},
["Immortal Soul: Illidan Client-Side Scene - Altruis"] = {
213923,
},
["Fangs of the Devourer Demon React Aura"] = {
213925,
},
["Reiter erwecken - Aura"] = {
213932,
215201,
217693,
220847,
},
["Harpunenhieb"] = {
213933,
},
["Rose Wasserweise beschwören"] = {
213937,
214307,
},
["Reise mit Schwarzzahn"] = {
213939,
213940,
213968,
214609,
},
["Intro: Sprechender Kopf (Was liegt in Mondfall)"] = {
213941,
},
["Stopperaura für 'Rose Wasserweise beschwören'"] = {
213943,
226404,
},
["Nach Falanaar reisen"] = {
213944,
213945,
},
["Flammennetz"] = {
213946,
},
["Korine beschwören"] = {
213948,
},
["General Trigger 20"] = {
213949,
},
["Verfolgung von Korine"] = {
213950,
},
["General Trigger 21"] = {
213952,
},
["Remove Corine Tracker"] = {
213953,
},
["Tablett halten"] = {
213954,
},
["Q:42430 Start"] = {
213957,
},
["Reittier rufen"] = {
213960,
270237,
270239,
1220959,
},
["Worg frisst"] = {
213961,
},
["Verdorrende Verseuchung"] = {
213963,
341949,
},
["Millhouse Summon Conversation"] = {
213964,
},
["Millhaus Manasturm beschwören"] = {
213966,
},
["Millhaus Manasturm ist in der Nähe"] = {
213967,
},
["Gabe des Märtyrers"] = {
213969,
},
["Betörende Explosion"] = {
213975,
},
["Energiestoß"] = {
213979,
1242325,
1243506,
1243544,
1243570,
1243578,
1243611,
1243620,
1243624,
1243649,
1243663,
1243669,
1247397,
},
["Phantomassassine"] = {
213986,
216883,
},
["Essenz erfüllen"] = {
213987,
213991,
213992,
213993,
213994,
},
["Schnelles Schlurfen"] = {
213988,
},
["Alter Schalter"] = {
213989,
213996,
},
["Splitterbohren"] = {
213990,
},
["Gegen Tür schlagen"] = {
213997,
},
["Sturzflug des Raben"] = {
214001,
214002,
},
["Portal freischalten"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Gruselige Nacht"] = {
214023,
214024,
},
["Geruchsspur"] = {
214025,
214026,
},
["Schwache Magie"] = {
214030,
},
["Let it Go v2"] = {
214031,
},
["Arkan aufgeladen"] = {
214034,
214035,
1270169,
},
["Translokation"] = {
214036,
214129,
235630,
235725,
240955,
242950,
242987,
242989,
263358,
263361,
280531,
284393,
284394,
284934,
284937,
284938,
285481,
285484,
295675,
343289,
365411,
365412,
371201,
371231,
384106,
384120,
384347,
384348,
384349,
384350,
385983,
385990,
396910,
424685,
424720,
424824,
424904,
424939,
438203,
438204,
1219433,
1227236,
1227238,
1227239,
1227240,
1227241,
1235253,
1235254,
1252811,
1252821,
1253250,
1278019,
1278020,
1278141,
1278142,
1280017,
1280099,
1280102,
1280167,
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
1295815,
1296557,
1296559,
1296560,
1297037,
1300515,
1300523,
},
["Dämonischer Befehl"] = {
214038,
},
["Flüchtiges Mana"] = {
214039,
214040,
214041,
214042,
214044,
474512,
1215904,
1223001,
1223002,
},
["Zwicken"] = {
214053,
217394,
222180,
243563,
256065,
259462,
271798,
297584,
389255,
468672,
468677,
472323,
},
["Knisternder Nether"] = {
214058,
214061,
214072,
214173,
},
["Kill Credit: Daio Challenge Won"] = {
214059,
},
["Alptraumgeburt"] = {
214065,
},
["\"Ab die Pest\"-Bombe"] = {
214066,
214067,
214073,
214078,
},
["Zauberschwert beschwören"] = {
214068,
214069,
214070,
214071,
214087,
},
["Halbstundentimer für Geflüster der Alunethaufladung"] = {
214074,
},
["Arkane Energiebarrierenaura"] = {
214075,
},
["Geflüster der Alunethaufladung"] = {
214077,
},
["Verschlüsselte Nachricht"] = {
214079,
218892,
},
["Kill Credit: Seal A"] = {
214084,
},
["Kill Credit: Seal B"] = {
214085,
},
["Kill Credit: Seal C"] = {
214086,
},
["Rect Blizzardfüllung"] = {
214088,
},
["Szene: Mondfall-Intro"] = {
214097,
},
["Aluneth Aufladungsbunny beschwören"] = {
214098,
},
["Flug nach Faronaar"] = {
214099,
},
["Grapple Gun Visual"] = {
214101,
},
["Mal des Nachtbrunnens"] = {
214104,
},
["Vorbereitung auf Beschaffungsszenario für Frostmagier"] = {
214106,
},
["Abandon Quest - Frost Mage"] = {
214107,
214108,
},
["Fähigkeitsdeckung"] = {
214111,
},
["Millhouse Artifact Vault Conversation"] = {
214113,
},
["Grogbrand"] = {
214116,
},
["Grog werfen"] = {
214117,
278699,
278702,
278706,
283125,
283138,
294902,
294903,
},
["Grogdurchnässt"] = {
214118,
},
["Jungen Drachen beschwören"] = {
214119,
},
["Translokationsfeld"] = {
214122,
214123,
},
["Der Blutpakt des Betrügers"] = {
214131,
214134,
},
["Millhouse Artifact Vault Conversation 2"] = {
214132,
},
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Nethergegengift"] = {
214140,
214142,
},
["Feuerfontäne"] = {
214141,
375898,
375899,
375934,
376248,
378130,
378131,
378132,
},
["Vortexbombe"] = {
214145,
214178,
224158,
224161,
224162,
},
["Moschushirsch bepacken"] = {
214146,
},
["Spirituelle Reise"] = {
214147,
214170,
378106,
378107,
},
["Boost 2.0 [Warrior] - Full Rage"] = {
214148,
},
["Quest vorantreiben: Mondfallverteidigung"] = {
214172,
214174,
},
["Spektrale Sicht"] = {
214175,
},
["Moschushirsch führen"] = {
214176,
},
["Dämonische Schläge"] = {
214177,
214179,
214180,
},
["Pampenausbruch"] = {
214181,
223865,
},
["Szene: Outro von Mondfall ALT"] = {
214188,
},
["Outro von Mondfallverteidigung abgeschlossen"] = {
214189,
},
["Fackelschein"] = {
214190,
},
["Dummy Test Spell"] = {
214192,
},
["Talwandler, Übergang, Wächteraura"] = {
214193,
},
["Schattenkranz"] = {
214197,
214199,
214201,
314536,
314569,
314579,
456295,
456297,
456309,
},
["Herrschaft des Gesetzes"] = {
214202,
1249271,
1327766,
1327776,
1327779,
},
["Flüchtige Verderbnis"] = {
214204,
214216,
214220,
214227,
214230,
214231,
},
["Dreifaltigkeit"] = {
214205,
290793,
},
["Ethel Wasserweise untätig"] = {
214207,
},
["Initialisieren - Mythisch"] = {
214209,
},
["Initialize - LFR"] = {
214210,
},
["Ethel Wasserweise in Bewegung"] = {
214211,
225676,
},
["Quäler beschwören 01 (Wichteldiener)"] = {
214214,
},
["Quäler beschwören 02 (Wichteldiener)"] = {
214215,
},
["Quäler beschwören 03 (Wichteldiener)"] = {
214217,
},
["Quäler beschwören 04 (Wichteldiener)"] = {
214218,
},
["Quäler beschwören (Satyrboss)"] = {
214219,
},
["Schutz des Nachtbrunnens"] = {
214221,
},
["Kazzaks letzter Fluch"] = {
214225,
214292,
387483,
},
["Arkanklinge"] = {
214226,
224511,
262907,
262926,
},
["VO-Auslöser"] = {
214234,
},
["Eimerillusion"] = {
214242,
},
["Immortal Soul: Illidan Client-Side Scene - Kayn"] = {
214243,
},
["Riesenritualzauberschutz"] = {
214246,
},
["Teufelsdämpfungszauberschutz aktiviert"] = {
214247,
},
["Alha'ara Summoning Conversation"] = {
214250,
},
["Cosmetic Holy Cast"] = {
214252,
},
["Alha'ara löst Geister aus"] = {
214258,
},
["Dämon rufen"] = {
214259,
214267,
242645,
242646,
},
["Sturmböen"] = {
214260,
214265,
214273,
214452,
360917,
},
["Seele aufwenden"] = {
214261,
},
["Stürmischer Elektroschock"] = {
214262,
},
["Dämonische Hinrichtung"] = {
214270,
},
["Dämonische Verführung"] = {
214271,
},
["Moozy Tanz"] = {
214272,
},
["Herbeibeschwören"] = {
214277,
214283,
355066,
355080,
355082,
},
["Kleine Öllache"] = {
214280,
214281,
},
["Anführer der Illidari: Illidari salutieren"] = {
214282,
},
["Ethel Wasserweise steht"] = {
214285,
},
["Netherunterdrückung"] = {
214286,
218287,
225243,
},
["Conversation: Signal Flare"] = {
214287,
},
["Geborgene Waffe anlegen"] = {
214290,
},
["Alha'ara lässt Salzbart auferstehen"] = {
214291,
},
["Oma ist da"] = {
214293,
},
["Dämonische Bindungen"] = {
214298,
},
["Knisterndes Schlitzen"] = {
214301,
224510,
},
["Ausbrechender Schatten"] = {
214302,
214312,
214313,
214315,
214477,
},
["Millhouse Random Conversation Trigger"] = {
214306,
},
["Cancel Ethel Summon"] = {
214309,
},
["Conversation - TH - Entrance"] = {
214314,
},
["Kill Credit: Emmarel Shadewarden"] = {
214317,
},
["Conversation - TH - Withered Stage 2"] = {
214318,
},
["Unruhige See - Siegesbelohnung (Schrein 02)"] = {
214319,
},
["Conversation - TH - One Switch Stage 2"] = {
214321,
},
["Elch reiten"] = {
214322,
},
["Die Zeit zurückdrehen"] = {
214324,
},
["Explodierendes Fässchen"] = {
214326,
325153,
388867,
},
["Gemeiner Hinterhalt"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
},
["Ping Snaggle"] = {
214329,
},
["AFK-Aura des Szepters der Gezeiten"] = {
214330,
},
["Hunter - Mech Pet Chat"] = {
214331,
},
["Dämonisches Portal wirken"] = {
214332,
},
["Zusammentrieb der Elche, Bereichsauslöser betreten"] = {
214333,
214347,
},
["Gezeitenbewusstsein"] = {
214334,
},
["Angespornt"] = {
214338,
},
["Hunter - Treble Arrives"] = {
214343,
},
["Ping Guardians"] = {
214344,
307843,
312028,
312075,
314887,
},
["Wilfreds Siegel der überlegenen Beschwörung"] = {
214345,
337020,
},
["Alptraumessenz"] = {
214349,
214350,
},
["Anhänger: Ragnvald Drachenson"] = {
214353,
},
["Anhängerin: Finna Bjornsdottir"] = {
214354,
},
["Dämonische Explosion"] = {
214355,
226717,
},
["Bola abschießen"] = {
214357,
214473,
214542,
214544,
220419,
220420,
251902,
251909,
},
["Dämonischer Aufwärtshaken"] = {
214358,
},
["Ring des Teufelsfrosts"] = {
214359,
214364,
},
["Bolas Launcher Test"] = {
214360,
},
["Orathis Holding Seed Visual"] = {
214362,
},
["Vorbereitung auf Beschaffungsszenario für Meuchelschurken"] = {
214363,
228927,
},
["Kristalliner Körper"] = {
214366,
},
["Klingen des Assassinen"] = {
214368,
},
["Grimoire der arkanen Herangehensweisen"] = {
214370,
},
["Einzigartige Bewegung: Teufelsportal"] = {
214378,
},
["Kiste inspizieren"] = {
214379,
221263,
},
["Anhänger: Svergan Sturmmantel"] = {
214381,
},
["Anhänger: Hymdall"] = {
214382,
},
["Anhänger: Eisenzwerg"] = {
214383,
},
["Anhänger: König Ymiron"] = {
214384,
},
["Anhänger: Thorim"] = {
214385,
},
["Anhänger: Hodir"] = {
214386,
},
["Eredar hinausteleportieren"] = {
214390,
},
["Ganz unauffällig"] = {
214391,
345716,
},
["Lethargisches Starren"] = {
214392,
214401,
},
["Wächteraura des Talwandlers"] = {
214393,
},
["Manaentladung"] = {
214394,
},
["Salzbart auferstanden"] = {
214395,
},
["Conversation - TH - Ruin Entrance"] = {
214398,
},
["Vargoth teleportiert sich fort"] = {
214400,
},
["Wächter- und Szenenaura von Stellagosa"] = {
214402,
},
["Magtheridons Macht"] = {
214403,
214404,
},
["Conversation - TH - Jump End"] = {
214405,
},
["Talwandlerwächter beschwören"] = {
214406,
},
["Beschwörung aufrechterhalten: Talwandlerwächter"] = {
214407,
},
["Donnernder Sprung"] = {
214408,
214409,
},
["Volles Fass"] = {
214428,
},
["Verheerender Schlitzer"] = {
214430,
},
["Conversation - Arrived at Meryl"] = {
214432,
},
["Fist of Ra-Den AFK Aura"] = {
214438,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
