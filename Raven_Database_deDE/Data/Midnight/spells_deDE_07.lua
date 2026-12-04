local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Zuckende Blitze"] = {
140236,
140239,
140240,
140241,
140244,
140261,
},
["Zul'chaka Cosmetic"] = {
140237,
},
["Ra-den - LFR Rep Gain"] = {
140242,
},
["Ewiger Geist"] = {
140247,
},
["Goldenes Urterrorhorn"] = {
140249,
},
["Purpurrotes Urterrorhorn"] = {
140250,
},
["Welle der Macht"] = {
140254,
140256,
140257,
140259,
},
["Purple Fire Cosmetic"] = {
140255,
},
["Werkstattauftrag stehlen"] = {
140260,
},
["AICast Stealing Workshop Orders"] = {
140262,
},
["Force Cast - Summon Elemental"] = {
140264,
},
["Summon Thunder King Finale"] = {
140265,
},
["Durchschuss"] = {
140267,
},
["Straight Shot Precast"] = {
140273,
},
["Blut entziehen"] = {
140278,
},
["Blutdiffusion"] = {
140279,
},
["Player Targeted Fire Balls"] = {
140280,
},
["Schädelfontäne"] = {
140281,
140282,
140283,
140284,
},
["Player Targeted Frost Balls"] = {
140285,
},
["Player Targeted Poison Balls"] = {
140286,
},
["Player Targeted Arcane Balls"] = {
140287,
},
["Knochen heilen"] = {
140290,
},
["Knochen stärken"] = {
140291,
},
["Signalgeber der Kirin Tor"] = {
140292,
140294,
140295,
},
["Knochenklappern"] = {
140293,
},
["Leitfähiger Schild"] = {
140296,
},
["Signalgeber der Sonnenhäscher"] = {
140297,
140298,
140300,
},
["Add to Participating Percentage"] = {
140302,
140303,
},
["Quest Turn-In Check"] = {
140304,
140305,
},
["Sonnenhieb"] = {
140311,
},
["Taktischer Rückzug"] = {
140312,
156220,
156883,
339651,
339654,
366866,
366869,
389688,
389890,
},
["Mächtiger Wirbel"] = {
140313,
140314,
},
["Hymne der Stille"] = {
140315,
},
["Geisterblick"] = {
140322,
140669,
140675,
197182,
197183,
},
["Funken des Arkanitals"] = {
140324,
},
["Gasexplosion"] = {
140325,
140326,
140336,
151735,
},
["Wellen des Lichts"] = {
140327,
140330,
},
["Water Splash (Self) - Aura"] = {
140332,
},
["Donnerschmiede lädt auf"] = {
140334,
140487,
},
["Gebräufass"] = {
140335,
422465,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Holding the Heart"] = {
140338,
},
["Griff des Schreckens"] = {
140340,
140341,
140342,
140344,
255189,
},
["Nächsten Amboss aktivieren"] = {
140343,
},
["Summon Taoshi's Bomb"] = {
140345,
},
["Mondhieb"] = {
140346,
},
["Kraftprojektion"] = {
140347,
},
["Tapferer Wirbel"] = {
140349,
},
["Alle Ambosse deaktivieren"] = {
140350,
140545,
},
["Berserker aufheben"] = {
140352,
},
["Feuerfontänen"] = {
140354,
140357,
140358,
140373,
},
["Panzerwind"] = {
140356,
140372,
},
["Dead Leviathan Cosmetic"] = {
140359,
},
["Arkaner Zug"] = {
140360,
385351,
385353,
},
["Zum Ziel springen"] = {
140361,
},
["Banner der Offensive der Kirin Tor"] = {
140365,
},
["Banner des Sonnenhäscheransturms"] = {
140370,
},
["Gletscherstachel"] = {
140377,
199509,
199786,
214325,
228600,
284840,
284844,
338488,
338493,
338560,
338561,
338622,
346529,
346531,
346534,
346544,
346578,
388033,
1236209,
1236211,
1262860,
1262862,
1292270,
1294151,
1294152,
1294155,
1294156,
},
["Lodernder Stoß"] = {
140378,
},
["Quest Bang for PvE vs. PvP Choice"] = {
140379,
},
["Hydrasputumschild"] = {
140380,
},
["Donnerschmiedenladung"] = {
140382,
140489,
},
["Destroy Staff of Antonidas"] = {
140386,
},
["Trigger Iris Cinematic"] = {
140388,
},
["Pterrorschwinge herbeirufen"] = {
140389,
},
["Mächtiger Schwung"] = {
140390,
},
["Zur Saurokschöpfungsgrube teleportieren"] = {
140395,
},
["Stinkendes Beben"] = {
140397,
140405,
140406,
140407,
},
["Straight Shot Missile"] = {
140399,
},
["Mal des Propheten"] = {
140400,
},
["Durchdringender Schrei"] = {
140408,
144039,
241293,
241790,
},
["Teufelssaurierstampfen"] = {
140409,
},
["Teufelssauriergebrüll"] = {
140411,
},
["Gravitationsschlag"] = {
140412,
140413,
140420,
},
["Stärke der Loa"] = {
140415,
140422,
},
["Loa des Ravasaurus"] = {
140417,
},
["Säureauswurf"] = {
140424,
140427,
174898,
1262616,
1262645,
1262649,
1262653,
1262655,
},
["Betrunkene wecken"] = {
140426,
},
["Ohnmächtig"] = {
140430,
174794,
332501,
},
["Kater"] = {
140432,
},
["Heftige Kopfschmerzen"] = {
140434,
},
["Gesundung"] = {
140435,
177928,
314597,
1231411,
1231418,
1248165,
},
["Angriff aus den Schatten"] = {
140437,
140438,
1251101,
1251102,
1251121,
},
["Wipe Threat on Non Tanks"] = {
140440,
},
["Abschütteln"] = {
140448,
219109,
219111,
297284,
337832,
},
["Übler Auswurf"] = {
140454,
140456,
140460,
140476,
178495,
178496,
242669,
242674,
250947,
260143,
319898,
328534,
328537,
423471,
1302936,
},
["Rauchbomben"] = {
140467,
140625,
},
["Summon Channel Target"] = {
140473,
},
["Target Channel Target"] = {
140477,
},
["Ziele heranziehen"] = {
140479,
},
["Cosmetic - Submerge Emerge"] = {
140483,
179813,
281455,
390806,
},
["Create Frozen Rune Trap Area Trigger"] = {
140484,
},
["Eisrunenfalle"] = {
140485,
},
["Steinspalter"] = {
140486,
},
["Portal zur Insel des Donners öffnen"] = {
140491,
140492,
},
["Fluch der stammelnden Zungen"] = {
140496,
},
["Vermächtnis des Blutes"] = {
140497,
140498,
},
["Kraftfeld deaktivieren"] = {
140500,
},
["Flüchtige Pfütze"] = {
140506,
},
["Flüchtige Mutation"] = {
140508,
141094,
},
["Primordius - Flüchtige Mutation"] = {
140509,
},
["Stehenbleiben!"] = {
140511,
140513,
140514,
140515,
140517,
140519,
},
["Stehenbleiben! - Teleport"] = {
140512,
},
["Geistermaskentod"] = {
140518,
},
["Ströme von Blut"] = {
140526,
140550,
140556,
},
["Halt!"] = {
140531,
457875,
},
["Robust"] = {
140532,
},
["Verzaubertes Gift"] = {
140541,
223101,
1316541,
},
["Axt verzaubern"] = {
140543,
},
["Mutierte Monstrosität"] = {
140544,
},
["Vollständig mutiert"] = {
140546,
140706,
},
["Haustier speichern/wegschicken"] = {
140557,
290841,
},
["Haustier wiederherstellen"] = {
140558,
161132,
},
["Zielerfassung aufheben"] = {
140562,
},
["Berührung von Ksu'la"] = {
140568,
},
["Lektion des Ikarus"] = {
140571,
},
["Ewiger Wächter - Spawn"] = {
140577,
},
["Glockenkanalisierung"] = {
140579,
},
["Sound Effect Aura 1"] = {
140585,
},
["Sound Effect Aura 2"] = {
140587,
},
["Sound Effect Aura 3"] = {
140588,
},
["Sound Effect Aura 4"] = {
140589,
},
["Sound Effect Aura 5"] = {
140590,
},
["Sound Effect Aura 6"] = {
140591,
},
["Dropped [DNT]"] = {
140593,
},
["Fungusexplosion"] = {
140596,
140598,
415345,
415356,
},
["Schallruf"] = {
140600,
},
["Moiras Erhabenheit"] = {
140602,
435177,
},
["Internal Maze Test CCW [DNT]"] = {
140603,
},
["Internal Maze Test CW [DNT]"] = {
140604,
},
["Reliquary Pick (Creature Visual)"] = {
140607,
},
["Generic Area Trigger (On Interact)"] = {
140610,
},
["Reliquary Pick (Create Area Trigger)"] = {
140611,
},
["Moiras Besserung"] = {
140614,
448092,
448093,
448531,
},
["Schiefersplitter"] = {
140616,
},
["Kristallstacheln"] = {
140619,
150927,
150963,
200338,
200551,
200571,
224900,
},
["Glocke läuten"] = {
140627,
229516,
335055,
335200,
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
351674,
},
["Ewiges Gefängnis"] = {
140629,
},
["Braune Mantisflügel"] = {
140633,
},
["Elementare beschwören"] = {
140634,
140635,
140636,
},
["Barriere des Arkanitals"] = {
140661,
140662,
},
["Zero Critical Strike Chance"] = {
140664,
},
["Cancel Scene Aura"] = {
140670,
},
["Verängstigendes Brüllen"] = {
140673,
232331,
425035,
},
["Seismisches Stampfen"] = {
140676,
254168,
333827,
391790,
391794,
391795,
391801,
391820,
391826,
391827,
391829,
391830,
393340,
403788,
1257514,
1257517,
1257518,
1257563,
1260174,
1260175,
},
["Stalaktit werfen"] = {
140677,
},
["Erstickende Nebel"] = {
140682,
186338,
186339,
186347,
241182,
241183,
241184,
},
["Flagquest The Mission"] = {
140698,
},
["Kristallpanzer: volle Kapazität!"] = {
140701,
},
["Defending the Rift Kill Credit - backup"] = {
140705,
},
["Channeling Storms"] = {
140708,
},
["Goblintrupprekrut"] = {
140713,
140714,
142021,
142022,
142783,
142784,
},
["See Chat Bubble on Toya"] = {
140723,
},
["[DNT] Tell Feather to Loop Hold"] = {
140732,
},
["Richtiges Getränk"] = {
140738,
},
["Falsches Getränk"] = {
140739,
},
["Mingus Actor Slain"] = {
140745,
},
["Titanenfeuer"] = {
140746,
140747,
},
["Titanenstarren"] = {
140748,
140750,
},
["Titanenzorn"] = {
140751,
140752,
223132,
223911,
390524,
},
["Titanenblick"] = {
140754,
140755,
1226777,
},
["Ball Target"] = {
140770,
140771,
},
["Ping Quilen Statue Mount Bunny"] = {
140773,
},
["Schutz vor Helm des Befehls"] = {
140782,
},
["Szepter zerstören"] = {
140783,
},
["Cancel Taoshi Aura on Demon Creator"] = {
140785,
},
["Feed Appearance Spell (Alternate Color) [DNT]"] = {
140788,
},
["Cancel Thunderous Innervation on Players"] = {
140791,
},
["Start Seek the Singal"] = {
140793,
},
["Dippy/Doopy Actor Slain"] = {
140796,
},
["Blessed Transformation Light"] = {
140799,
},
["Start Infiltrate the Temple"] = {
140802,
},
["Hexagon Area 01"] = {
140822,
},
["Hexagon Area 02"] = {
140823,
},
["Hexagon Area 03"] = {
140824,
},
["Hexagon Area 04"] = {
140825,
},
["Hexagon Area 05"] = {
140826,
},
["Hexagon Area 06"] = {
140827,
},
["Hexagonmeister"] = {
140828,
},
["Auto Poison"] = {
140829,
},
["Gift beschwören"] = {
140830,
},
["Schreckliches Gift"] = {
140831,
140999,
141000,
141001,
141002,
141007,
141012,
},
["Schreckliches Gift - Explosion"] = {
140832,
},
["Internal Brawl Test"] = {
140840,
},
["Hergestellter Schuppenharnisch des schrecklichen Gladiators"] = {
140841,
},
["Hergestellte Schreckensplattenschultern des schrecklichen Gladiators"] = {
140842,
},
["Hergestellte Schreckensplattenbeinschützer des schrecklichen Gladiators"] = {
140843,
},
["Hergestellter Schreckensplattenhelm des schrecklichen Gladiators"] = {
140844,
},
["Hergestellte Schreckensplattenstulpen des schrecklichen Gladiators"] = {
140845,
},
["Hergestellter Schreckensplattenbrustharnisch des schrecklichen Gladiators"] = {
140846,
},
["Okularstasis"] = {
140849,
143006,
},
["Hexos Ride"] = {
140850,
},
["[DNT] Durumu Entrance Stalker"] = {
140853,
},
["Teleport to Durumu [DNT]"] = {
140854,
},
["Faustkampf"] = {
140858,
},
["Ausweichen (vorwärts)"] = {
140859,
},
["Ausweichen (rechts)"] = {
140860,
},
["Ausweichen (rückwärts)"] = {
140861,
},
["Rechter Haken"] = {
140862,
141100,
330264,
},
["Ich bin Knabbleh"] = {
140864,
},
["Knabblehstärkung"] = {
140865,
},
["Life Drain Warning[DNT]"] = {
140866,
},
["Extreme Hozen-Fu Effect"] = {
140872,
},
["Ausweichen (Rückkehr)"] = {
140873,
},
["Summon Ty'thar Vehicle"] = {
140875,
},
["Minenwagen der Allianz"] = {
140876,
},
["Admiral Rogers Script Effect"] = {
140885,
},
["Ty'thar Death Prevention Aura"] = {
140887,
},
["Rumms!"] = {
140889,
},
["MAZE STARTS HERE  - 1 [DNT]"] = {
140898,
},
["MAZE STARTS HERE  - 2 [DNT]"] = {
140899,
},
["MAZE STARTS HERE  - 3 [DNT]"] = {
140900,
},
["MAZE STARTS HERE  - 4 [DNT]"] = {
140901,
},
["MAZE STARTS HERE  - 5 [DNT]"] = {
140902,
},
["MAZE STARTS HERE  - 6 [DNT]"] = {
140903,
},
["MAZE STARTS HERE  - 7 [DNT]"] = {
140904,
},
["MAZE STARTS HERE  - 8 [DNT]"] = {
140905,
},
["MAZE STARTS HERE  - 9 [DNT]"] = {
140906,
},
["MAZE STARTS HERE  - 10 [DNT]"] = {
140907,
},
["MAZE STARTS HERE  - 11 [DNT]"] = {
140908,
},
["MAZE STARTS HERE  - 12 [DNT]"] = {
140909,
},
["MAZE STARTS HERE  - 13 [DNT]"] = {
140910,
},
["MAZE STARTS HERE  - Collected [DNT]"] = {
140911,
},
["Donnerkiste aufstellen"] = {
140912,
},
["Auf die Bretter!"] = {
140913,
},
["Aufstehen!"] = {
140915,
192118,
},
["Lunten anzünden"] = {
140918,
},
["Versiegeltes Tor"] = {
140923,
},
["Verbesserte abgepackte Donnerstöcke"] = {
140924,
},
["Relog Catcher"] = {
140925,
},
["Test Cone Spell"] = {
140927,
},
["Seal Door Channel"] = {
140929,
},
["Donnerkiste"] = {
140930,
},
["Zu Boden gehen"] = {
140936,
},
["Terrorhorngeist beschwören"] = {
140945,
140947,
},
["Terrorfixierung"] = {
140946,
},
["Schwache Bindung"] = {
140948,
140949,
},
["Grummelpackexplosion"] = {
140950,
298063,
},
["Katastrophalisman"] = {
140954,
},
["Vielglücksbringer"] = {
140955,
},
["Fäuste hoch"] = {
140957,
1225643,
1225653,
},
["Grummelflöte"] = {
140960,
},
["Glücksbringer werfen"] = {
140962,
154833,
},
["Glücksbringer herbeirufen"] = {
140964,
},
["Glücksstehler werfen"] = {
140967,
},
["Glücksstehler herbeirufen"] = {
140968,
},
["Glücksbringer/-stehler werfen"] = {
140969,
},
["Glücksstehler"] = {
140975,
},
["Corrupt Goblin"] = {
140980,
143386,
},
["Flütengesang"] = {
140982,
},
["Flütenkantate"] = {
140983,
},
["Pechbringerarie"] = {
140986,
},
["Glücksflüte werfen"] = {
140988,
},
["Npc Join Player Party Test Spell (Internal Only)"] = {
140989,
},
["Kleinte Bombe getötet"] = {
140992,
},
["Durumu Eye Trail - Orange [DNT]"] = {
141006,
},
["Durumu Eye Trail - Red [DNT]"] = {
141008,
},
["Durumu Eye Trail - Blue [DNT]"] = {
141009,
},
["Durumu Eye Trail - Yellow [DNT]"] = {
141010,
},
["Sputumpütze"] = {
141013,
},
["Exit Chamber [DNT]"] = {
141014,
},
["Cosmetic - Parachute (Chest)"] = {
141016,
},
["Sing"] = {
141017,
141018,
},
["Pechbringer herbeirufen"] = {
141019,
141020,
},
["Pechbringer"] = {
141027,
},
["Hab' mein Grummelpack"] = {
141029,
},
["Federige Detonation"] = {
141038,
141039,
},
["Jump Nearby on Spawn"] = {
141040,
},
["Fausttanz"] = {
141046,
},
["Gnomish Tesla Coil Visual"] = {
141047,
},
["Stealth and Invisibility Detection [DNT]"] = {
141048,
141753,
141956,
413451,
},
["Effects Test"] = {
141049,
},
["Effects Test - Clean-Up"] = {
141050,
},
["Unheimlicher Sprung"] = {
141053,
},
["Leave Player Party"] = {
141057,
144417,
},
["Überladen!"] = {
141059,
201434,
201436,
210538,
213896,
215428,
293935,
387977,
},
["Stein, Schere, Papier!"] = {
141060,
141206,
},
["Cast Filter[DNT]"] = {
141062,
289554,
},
["Jungfrauenhut"] = {
141063,
},
["Teslaspule überladen"] = {
141065,
},
["Fuse Visual"] = {
141068,
141075,
},
["Papier"] = {
141071,
141072,
},
["Schere"] = {
141073,
141074,
275079,
},
["Kälteatem"] = {
141076,
141078,
348271,
},
["Activate After Fight Feathers[DNT]"] = {
141079,
},
["Experimentell: Leuchtende Wolfsaugen"] = {
141080,
},
["Gepanzert"] = {
141084,
},
["Activate Random Barrel"] = {
141099,
141847,
},
["Zünder hervorholen"] = {
141101,
},
["Körperschlag"] = {
141102,
},
["Jeremy's Time Spell"] = {
141118,
},
["Elektrisches P.I.C.K.E.N."] = {
141129,
},
["Totem der Fernsicht"] = {
141130,
155101,
},
["Schlag"] = {
141139,
172567,
178920,
178947,
181120,
187082,
191540,
218097,
247280,
261888,
269321,
271005,
271137,
271220,
321843,
331923,
337200,
339912,
434512,
1258511,
1258512,
1259109,
1260755,
1265509,
},
["Kritischer Sprung!"] = {
141142,
},
["Arretstoß"] = {
141152,
},
["Fehlgeschlagenes Experiment"] = {
141155,
},
["Letzte Konsequenz"] = {
141156,
},
["Vase Artifact (Creature Visual)"] = {
141160,
},
["Vase Artifact (Create Area Trigger)"] = {
141161,
},
["Vasenartefakt"] = {
141163,
},
["Book Artifact (Creature Visual)"] = {
141164,
},
["Book Artifact (Create Area Trigger)"] = {
141165,
},
["Buchartefakt"] = {
141166,
},
["Schriftrollenartefakt"] = {
141169,
},
["Scroll Artifact (Create Area Trigger)"] = {
141171,
},
["Scroll Artifact (Creature Visual)"] = {
141172,
},
["Experiment Channel"] = {
141185,
},
["Funkenkern"] = {
141186,
},
["Aufwärtsschlitzer"] = {
141187,
142894,
},
["Blinder Stoß"] = {
141189,
141290,
246120,
246377,
442913,
},
["Umherirren"] = {
141191,
141292,
246122,
412464,
433030,
442915,
1315471,
},
["Blindes Spalten"] = {
141192,
442919,
},
["Artefaktkiste"] = {
141194,
},
["Crate of Artifacts (Create Area Trigger)"] = {
141195,
},
["Crate of Artifacts (Creature Visual)"] = {
141196,
},
["Cleave Trigger"] = {
141197,
442916,
},
["Gesteinigt"] = {
141200,
141201,
397705,
},
["Urtharges' Schild"] = {
141203,
141387,
},
["Horde Flag Carrier Faction Reaction"] = {
141204,
},
["Alliance Flag Carrier Faction Reaction"] = {
141205,
},
["Shoot! Reverse Cast"] = {
141207,
},
["RPS Winner Check"] = {
141209,
},
["Minenwagen der Horde"] = {
141210,
},
["Feuerbefehl geben"] = {
141222,
141223,
},
["Wählt Stein!"] = {
141224,
141226,
1266205,
},
["Starke Winde"] = {
141225,
200931,
200947,
471545,
473837,
473922,
473934,
473935,
1217180,
},
["Artifact Pickup - Normal (Visual Only)"] = {
141227,
},
["Klein Blingie beschwören"] = {
141228,
},
["Entladung steht bevor…"] = {
141230,
},
["Starke Winde beschwören"] = {
141236,
},
["Papier werfen"] = {
141237,
321095,
},
["Schlagvorbereitung"] = {
141238,
},
["Poröse Steine beschwören"] = {
141239,
141240,
},
["Artefaktsammlung"] = {
141241,
},
["Poröse Steine"] = {
141242,
141247,
},
["Spellcast Omni Freeze"] = {
141245,
},
["Steine beschwören"] = {
141246,
141248,
},
["Von Papier umhüllt"] = {
141249,
},
["Unentschieden (Stein)"] = {
141250,
},
["Ausdauertraining"] = {
141252,
264662,
382940,
},
["Venusfliegenfalle - Basis"] = {
141253,
},
["Goren Visual"] = {
141254,
154451,
},
["Sanddiener beschwören"] = {
141257,
},
["Player Teleport"] = {
141259,
},
["Thatts Teleportation"] = {
141260,
},
["Venusfliegenfalle herbeirufen"] = {
141261,
},
["Bombs Away Targetting"] = {
141263,
141443,
142859,
},
["Sandschuss"] = {
141264,
258139,
261920,
418605,
418607,
},
["Venusfliegenfalle"] = {
141265,
},
["Wählt Papier!"] = {
141267,
141338,
},
["Schere werfen"] = {
141268,
},
["Zerbrochene Schere beschwören"] = {
141269,
141270,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Prinzessinnenhut"] = {
141273,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Ga'nar beschwören"] = {
141279,
143664,
149567,
149760,
149774,
150151,
151700,
},
["Explosives Stash Cosmetic"] = {
141280,
143418,
},
["Run To Cache Dummy"] = {
141281,
},
["Dropping Gunpowder Cosmetic"] = {
141282,
},
["Schwertgesicht"] = {
141283,
},
["Gunpowder Drop Channel Cosmetic"] = {
141284,
},
["Gunpowder Trail Channel Cosmetic"] = {
141285,
},
["Summon Vehicle to Ride to Exiles"] = {
141287,
},
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
},
["Summon Vehicle to Ride to Canyon"] = {
141291,
},
["Tobsucht"] = {
141293,
155290,
238246,
},
["KneelLoop Anim Kit Flavor"] = {
141296,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Give Wolf Credit 3 + Apply Aura"] = {
141298,
},
["Kill Credit: Frostwolf Exile"] = {
141312,
},
["Szene starten"] = {
141313,
1308558,
151119,
172784,
176779,
216309,
226372,
291067,
291237,
308543,
311007,
316684,
318810,
325363,
326252,
330502,
333035,
333196,
333309,
334087,
334571,
343493,
347672,
353709,
421099,
421138,
422707,
422708,
422709,
422710,
422711,
422715,
422718,
422719,
428527,
428528,
441666,
447386,
450046,
454467,
455916,
455918,
455920,
455921,
455922,
464916,
467652,
467654,
467659,
467661,
467702,
467703,
467706,
467711,
467712,
467713,
469988,
473018,
1242762,
1250547,
1282849,
1282851,
1287311,
1287338,
},
["Laserkanone"] = {
141314,
},
["Zandalariwut"] = {
141315,
},
["Späher Steinbart befreien"] = {
141316,
},
["Verfolgung einer Blutspur"] = {
141320,
141322,
143307,
},
["Tracking a Blood Trail - Clean Up"] = {
141321,
},
["Vampirisch"] = {
141324,
142151,
},
["Unvermeidliche Explosion"] = {
141326,
},
["Hochentzündliche Mischung"] = {
141327,
},
["Elemental Death (General Trigger 1 on Boss)"] = {
141328,
},
["Wutbanner der Zandalari"] = {
141329,
},
["Chain Lightning Visual"] = {
141335,
415274,
},
["Hose Cosmetic Spell"] = {
141336,
},
["Der König und der Rat"] = {
141337,
},
["Der Kriegshäuptling und die Dunkelheit"] = {
141339,
},
["Zerfledderte Bücher beschwören"] = {
141343,
141344,
},
["The Warchief and the Darkness - Complete"] = {
141347,
},
["Wählt Schere!"] = {
141348,
141349,
},
["Unentschieden (Papier)"] = {
141350,
},
["Unentschieden (Schere)"] = {
141351,
},
["Schere beschwören"] = {
141352,
141353,
},
["Scissors Visual"] = {
141358,
},
["Größtenteils zuverlässige Rakete"] = {
141359,
141361,
},
["Geistereisenerz herstellen"] = {
141363,
},
["Szenario: Ein Dolch im Dunkel"] = {
141364,
},
["Szenario: Ein wenig Geduld"] = {
141366,
},
["Szenario: Schlacht auf hoher See"] = {
141367,
},
["Szenario: Blutroter Schnee"] = {
141368,
},
["Szenario: Geheimnisse des Flammenschlunds"] = {
141372,
},
["Szenario: Das dunkle Herz Pandarias"] = {
141375,
},
["Vorräte abgeben"] = {
141378,
},
["Schrotflinte"] = {
141381,
149308,
149309,
149317,
370291,
370292,
},
["Path of the Last Emperor: Summon Seer Hao Pham Roo"] = {
141384,
},
["Frosttotem"] = {
141386,
},
["Schrotflintenmunition"] = {
141389,
149310,
},
["Keine Munition"] = {
141390,
149311,
158340,
},
["Loyalisten erschießen"] = {
141392,
},
["Angriffsmodus"] = {
141395,
264232,
},
["Angriffssteigerung"] = {
141396,
},
["Frostiger Wind"] = {
141397,
},
["Artilleriemodus"] = {
141400,
246301,
},
["Präzisionsartillerie"] = {
141401,
},
["H2-0 herbeirufen"] = {
141402,
},
["Kyparit herstellen"] = {
141406,
},
["Feuerfeld herbeirufen"] = {
141408,
},
["Freeze Solid Summon"] = {
141409,
},
["Artillerieschlag"] = {
141411,
141417,
141422,
141472,
141473,
141474,
141475,
141476,
141477,
141478,
141479,
160298,
160299,
162075,
162077,
164399,
188736,
217107,
217145,
246305,
246310,
252511,
252512,
252513,
252524,
252536,
253531,
253534,
253536,
254456,
262888,
278038,
278039,
278040,
},
["Zerrissene Bücher"] = {
141412,
},
["Rückendeckung"] = {
141414,
},
["Zaubererschütterung"] = {
141421,
},
["Hekimas Weisheit"] = {
141423,
},
["Tödliches Schneegestöber"] = {
141428,
},
["Winzige Papierschnitte"] = {
141429,
},
["Papierknäuel"] = {
141431,
},
["Szenenende"] = {
141432,
},
["Kleiner böser Wolf"] = {
141433,
},
["Menageriewächter"] = {
141434,
},
["Netherraumabyssal"] = {
141435,
},
["Wellenspringer"] = {
141436,
},
["Besudelter Wogling"] = {
141437,
},
["Verhext sie anständig"] = {
141444,
},
["Echsenkesselschreiter"] = {
141446,
},
["Westentaschenhäscher"] = {
141447,
},
["Niederer Leerrufer"] = {
141448,
},
["Phönixfalkenjunges"] = {
141449,
},
["Tito"] = {
141450,
},
["Dämonischer Wichtel"] = {
141451,
},
["50% Threat Reduction"] = {
141453,
},
["Path of the Last Emperor: Summon Climbing Rope Bunny"] = {
141460,
},
["Fallende Steine"] = {
141461,
141463,
199458,
199460,
295465,
295469,
295534,
302971,
1279809,
},
["Weisheit des Kaisers"] = {
141464,
},
["Blut des Todbringers"] = {
141466,
141469,
141500,
},
["Papierschnitt"] = {
141467,
262875,
312816,
},
["Sabotageexplosion"] = {
141468,
},
["Schneidende Schere"] = {
141470,
141471,
},
["Neltharions Tränen"] = {
141483,
141505,
143303,
143304,
143305,
143306,
},
["Mörserrakete"] = {
141486,
141487,
},
["Flammenden Zorn herbeirufen"] = {
141488,
},
["Hochqualitatives Blendungspulver"] = {
141495,
141498,
141515,
},
["Wasser im Tank"] = {
141496,
},
["Test Event Trigger"] = {
141497,
},
["Wassertropfen"] = {
141499,
},
["Yu'lons Herausforderung"] = {
141501,
141518,
141519,
141520,
141521,
141522,
141523,
141524,
141525,
141526,
141527,
},
["Gold tragen"] = {
141503,
167588,
},
["Phase Placement Script YU'LON"] = {
141506,
},
["Verdampfen"] = {
141507,
147971,
437450,
450853,
461542,
464311,
464315,
464320,
1266473,
},
["Hochqualitatives Blitzstrahlpulver"] = {
141508,
141509,
141516,
},
["Herrschaft des Feuers"] = {
141510,
141511,
141512,
141513,
142017,
142348,
143603,
143604,
},
["Orangenfass"] = {
141514,
},
["Phase Prevention Aura - Jade Temple"] = {
141529,
},
["Path of the Last Emperor: Rope Anchor Visual"] = {
141530,
},
["Phase 01 Detector"] = {
141535,
141676,
141761,
141822,
},
["Der Weg des letzten Kaisers"] = {
141543,
},
["Phase 02 Detector"] = {
141549,
141678,
141765,
141824,
},
["Alliance Visual"] = {
141551,
162651,
178737,
178738,
},
["Horde Visual"] = {
141555,
162660,
178736,
178739,
},
["Mecha-Rüstung: Alpha"] = {
141558,
},
["Grinsezahn - Blickrichtung"] = {
141560,
},
["Force Player to Summon H2-0"] = {
141568,
},
["Phase 03 Detector"] = {
141569,
141684,
141768,
141826,
},
["Summon Sunwalker Dezco"] = {
141570,
},
["Phase 04 Detector"] = {
141572,
141687,
141773,
141828,
},
["Phase 05 Detector"] = {
141573,
141692,
141779,
141830,
},
["Phase 06 Detector"] = {
141574,
141697,
141781,
141833,
},
["Phase 07 Detector"] = {
141575,
141699,
141783,
141835,
},
["Phase 08 Detector"] = {
141576,
141701,
141786,
141837,
},
["Abbild von Furorion beschwören"] = {
141591,
141593,
141595,
141596,
141603,
141605,
141670,
},
["Phase 09 Detector"] = {
141592,
141704,
141788,
141839,
},
["Phase 10 Detector"] = {
141594,
141707,
141792,
141841,
},
["Sieg über Lei Shi"] = {
141597,
},
["Alpha Fade Out"] = {
141608,
168015,
},
["Glühender Hass"] = {
141612,
141614,
143400,
},
["Ionisiertes Wasser"] = {
141613,
},
["Waffe"] = {
141617,
141638,
419889,
419890,
419891,
419892,
420072,
420073,
420074,
420075,
423956,
423957,
423958,
423959,
423960,
},
["Frostblitzschlag"] = {
141621,
},
["Feurige Antwort"] = {
141624,
},
["Abklingen"] = {
141639,
141649,
246735,
},
["Sprengstoff einsammeln"] = {
141640,
179701,
},
["Auskundschaften der Blockade von Dranosh'ar"] = {
141642,
},
["Explosives Fass hervorholen"] = {
141644,
159741,
},
["Das war knapp!"] = {
141647,
},
["Wird verfolgt"] = {
141648,
},
["\"A Little Field Work\" - Completion Credit"] = {
141652,
},
["Remove Scouting Dranosh'ar and Clean-Up"] = {
141654,
},
["Furorions Sprung"] = {
141655,
},
["Teepflanze herstellen"] = {
141656,
},
["Regenmohn herstellen"] = {
141657,
},
["Seidenkraut herstellen"] = {
141658,
},
["Schneelilie herstellen"] = {
141659,
},
["Narrenkappe herstellen"] = {
141660,
},
["Entweihtes Kraut herstellen"] = {
141661,
},
["Urtümliche Wut"] = {
141663,
243818,
244812,
264667,
272678,
275200,
357650,
1242159,
},
["Dunkles Blut"] = {
141665,
142150,
},
["Xuens Herausforderung"] = {
141666,
141671,
141677,
141680,
141685,
141690,
141695,
141698,
141700,
141703,
141706,
},
["Cosmetic - Kneel+Work Breakable"] = {
141667,
},
["Cosmetic - Kneel + Skinning Breakable"] = {
141668,
},
["Phase Placement Script XUEN"] = {
141669,
},
["Abbild"] = {
141672,
231619,
},
["Mit verbundenen Augen"] = {
141673,
},
["Phase Prevention Aura - Tiger Temple"] = {
141675,
},
["Orb of Power (Create Area Trigger)"] = {
141682,
},
["Orb of Power (Creature Visual)"] = {
141683,
},
["Kugel der Heilung"] = {
141688,
},
["Orb of Healing (Creature Visual)"] = {
141689,
},
["Orb of Healing (Create Area Trigger)"] = {
141691,
},
["Präsenz des Drachensohns"] = {
141696,
141705,
142487,
},
["Summon Healing Orb A (DNT)"] = {
141702,
},
["Echt klebriger Leim"] = {
141708,
},
["Geschmolzener Schwefel"] = {
141709,
141710,
141716,
141717,
184404,
},
["Karawanenräuber beschwören"] = {
141714,
},
["Summon Healing Orb B (DNT)"] = {
141718,
},
["Summon Healing Orb C (DNT)"] = {
141719,
},
["Summon Healing Orb D (DNT)"] = {
141720,
},
["Summon Destruction Orb A (DNT)"] = {
141721,
},
["Summon Destruction Orb B (DNT)"] = {
141723,
},
["Summon Destruction Orb C (DNT)"] = {
141724,
},
["Summon Destruction Orb D (DNT)"] = {
141725,
},
["Stein von Zulu"] = {
141728,
141734,
},
["Launch Task: Scorpar Husks"] = {
141729,
},
["Launch Task: Wooly Clefthoof Pelts"] = {
141730,
},
["Launch Task: Thunderlord Insignias"] = {
141731,
},
["Launch Task: Warm Frostpear Bulbs"] = {
141732,
},
["Launch Task: Kill Gron"] = {
141733,
},
["Add Summon Visual"] = {
141735,
},
["Lorewalker Cho Summons"] = {
141738,
},
["Herausforderung angenommen"] = {
141743,
},
["Spaltzungenbalsam"] = {
141746,
},
["Add Summon Visual Wrapper"] = {
141747,
},
["Zulu"] = {
141752,
},
["Vol'jin beschwören"] = {
141755,
284180,
284480,
285299,
},
["Niuzaos Herausforderung"] = {
141756,
141758,
141764,
141766,
141772,
141777,
141780,
141782,
141784,
141787,
141791,
},
["Phase Placement Script NIUZAO"] = {
141757,
},
["Phase Prevention Aura - Ox Temple"] = {
141759,
},
["Seil befestigen"] = {
141760,
141790,
141814,
141907,
141908,
},
["Path of the Last Emperor: Cancel Lead Climber"] = {
141762,
},
["Rucksack"] = {
141763,
472705,
},
["Spaltzungenfackel"] = {
141767,
141769,
},
["Scene: Battle of Razor Hill Prelude"] = {
141774,
},
["Scene: Battle of Razor Hill Prelude - Clean Up"] = {
141776,
},
["Feuriger Pfeil"] = {
141785,
},
["Gahz'rooki"] = {
141789,
},
["Spaltzungenkracher"] = {
141794,
},
["Getreuen beschwören: Skeer"] = {
141795,
},
["Getreuen beschwören: Hisek"] = {
141796,
},
["Getreuen beschwören: Ka'roz"] = {
141797,
},
["Getreuen beschwören: Korven"] = {
141798,
},
["Getreuen beschwören: Kaz'tik"] = {
141799,
},
["Getreuen beschwören: Xaril"] = {
141800,
},
["Getreuen beschwören: Rik'kal"] = {
141801,
},
["Getreuen beschwören: Iyyokuk"] = {
141802,
},
["Getreuen beschwören: Kil'ruk"] = {
141803,
},
["Summon Paragons"] = {
141804,
},
["Augenbinde tragen"] = {
141805,
},
["Bombe halten"] = {
141806,
466496,
},
["Phase Prevention Aura - Crane Temple"] = {
141808,
},
["Chi-Jis Herausforderung"] = {
141813,
141821,
141823,
141825,
141827,
141829,
141831,
141834,
141836,
141838,
141840,
},
["Phase Placement Script CHI-JI"] = {
141815,
},
["Caravan Credit Cover"] = {
141816,
},
["Geworfener Speer"] = {
141818,
261710,
},
["Dunkelspeerwurf"] = {
141819,
},
["Trägt etwas"] = {
141842,
},
["Rüstung verzaubern - Gürtel"] = {
141843,
},
["Karawane halt!"] = {
141848,
},
["Degen ziehen"] = {
141849,
},
["Blutrünstig"] = {
141851,
148655,
173414,
256313,
256315,
311343,
445406,
445407,
445419,
445452,
1254689,
1254690,
1254691,
1285600,
1320602,
},
["Facettenauge"] = {
141852,
148651,
},
["Starke Beine"] = {
141853,
143963,
143964,
148608,
148650,
},
["Bernmeister"] = {
141854,
142616,
148649,
},
["Dominanter Geist"] = {
141855,
148648,
205367,
},
["Medizinische Koryphäe"] = {
141856,
148656,
},
["Verrückter Wissenschaftler"] = {
141857,
143277,
144829,
148654,
433079,
},
["Rüstung verzaubern - Brustplatte"] = {
141861,
},
["Rüstung verzaubern - Stiefel"] = {
141863,
},
["Rüstung verzaubern - Handschuhe"] = {
141864,
},
["Rüstung verzaubern - Helm"] = {
141865,
},
["Rüstung verzaubern - Hose"] = {
141866,
},
["Rüstung verzaubern - Schultern"] = {
141867,
},
["Clean Up Phase"] = {
141869,
142020,
},
["Test OG Visual Effect"] = {
141871,
},
["Elementar rufen"] = {
141872,
},
["Target in Combat (DNT)"] = {
141875,
},
["Attach Cannon Ball 1"] = {
141879,
},
["Attach Cannon Ball 2"] = {
141880,
},
["Attach Cannon Ball 3"] = {
141881,
},
["Spaltzungenansturm"] = {
141882,
141883,
141884,
},
["Attach Battery 1"] = {
141887,
},
["Attach Battery 2"] = {
141888,
},
["Poolpony hinzufügen"] = {
141889,
},
["Meister rauswerfen"] = {
141890,
},
["Eigelb hinzufügen"] = {
141891,
},
["Poolpony"] = {
141898,
271676,
},
["Batterie"] = {
141904,
153016,
153026,
208248,
1217260,
1234440,
},
["Eigelb ausspucken"] = {
141912,
},
["Eigelb"] = {
141914,
},
["Path of the Last Emperor: Climbing Rope"] = {
141915,
},
["Ganzkörperschrumpfa"] = {
141917,
},
["Cosmetic - Beam (Purple)"] = {
141922,
},
["Trigger to Nazgrim"] = {
141924,
},
["Trigger to Riko"] = {
141925,
},
["Trigger to Dark Shaman"] = {
141926,
},
["Basic Damage: Bronze"] = {
141927,
},
["Wachstumsschmerzen"] = {
141928,
},
["Machtwort: Arrrr"] = {
141929,
141959,
},
["Farben sehen"] = {
141930,
142458,
142459,
142460,
142461,
142462,
142463,
},
["Echten Furorion erstellen"] = {
141935,
},
["Tunnelbohrer beschwören"] = {
141936,
},
["Kanonenkugel werfen"] = {
141937,
},
["Adds: Skeer"] = {
141938,
},
["Adds: Hisek"] = {
141939,
},
["Adds: Ka'roz"] = {
141940,
},
["Adds: Korven"] = {
141941,
},
["Adds: Kaz'tik"] = {
141942,
},
["Adds: Xaril"] = {
141943,
},
["Adds: Rik'kal"] = {
141944,
},
["Adds: Iyyokuk"] = {
141945,
},
["Adds: Kil'ruk"] = {
141946,
},
["Spionausrüstung: Schattenschritt"] = {
141948,
141953,
},
["Batterie werfen"] = {
141949,
1277802,
1278135,
1295003,
},
["Poolpony werfen"] = {
141951,
385282,
465173,
},
["HUGE EXPLOSION"] = {
141954,
},
["Save/Dismiss Target Pet"] = {
141955,
},
["Path of the Last Emperor: Cancel Helping Seer Hao"] = {
141957,
},
["Trigger Player Defeat"] = {
141958,
143035,
},
["Verfluchte Piratenwürfel"] = {
141961,
142060,
},
["Clean up Adds"] = {
141963,
},
["Sich selbst anzünden"] = {
141964,
},
["Piratengeschenk"] = {
141968,
},
["Geistertrommeln von Sen'jin"] = {
141970,
},
["Bewusstlos"] = {
141985,
197827,
217749,
217750,
218231,
218298,
234263,
244177,
244180,
244195,
259263,
261652,
268615,
281146,
292268,
322694,
385634,
393433,
395118,
413959,
449661,
1227179,
1269489,
1270354,
},
["Caravan Credit 01"] = {
142001,
},
["Karawaneneskorte"] = {
142003,
},
["Caravan Credit 02"] = {
142006,
},
["Caravan Credit 03"] = {
142007,
},
["Caravan Credit 04"] = {
142008,
},
["Caravan Credit 05"] = {
142009,
},
["Caravan Credit 06"] = {
142010,
},
["Caravan Credit 07"] = {
142011,
},
["Caravan Credit 08"] = {
142012,
},
["Caravan Credit 09"] = {
142013,
},
["Caravan Credit 10"] = {
142014,
},
["Trigger Player Victory"] = {
142019,
},
["Lebendige Flüssigkeit"] = {
142028,
},
["Zähflüssiger Horror"] = {
142029,
},
["Schmutzling"] = {
142030,
},
["Molotowangriff"] = {
142041,
142042,
142044,
},
["Summon Vol'jin and Baine"] = {
142045,
142051,
},
["Pioniertrupp wird gerufen"] = {
142056,
142076,
},
["Fluch der hohen See"] = {
142059,
},
["Verfluchte Würfel werfen"] = {
142061,
},
["Mod Scale -10%"] = {
142062,
},
["Basic Damage: Silver"] = {
142063,
},
["Basic Damage: Gold"] = {
142064,
},
["Basic Damage: Endless"] = {
142065,
},
["Trigger Advice 01"] = {
142066,
},
["Trigger Advice 02"] = {
142067,
},
["Trigger Advice 03"] = {
142068,
},
["Trigger Advice 04"] = {
142069,
},
["Trigger Advice 05"] = {
142070,
},
["Trigger Advice 06"] = {
142071,
},
["Lunte zünden"] = {
142072,
},
["Pegasus"] = {
142073,
},
["Trigger Start VO"] = {
142075,
},
["Trigger Wrathion Speech"] = {
142079,
142080,
142082,
142334,
143496,
143520,
143521,
143522,
},
["Zerberstende Funken"] = {
142091,
142092,
142093,
142094,
},
["Old God/Sha Empowered"] = {
142098,
},
["Mugg rufen"] = {
142099,
},
["Grinsezahn - Sprung"] = {
142100,
},
["Dream Brew Highlight"] = {
142101,
},
["Titanischer Donnerknall"] = {
142108,
},
["Verfluchter Wächter"] = {
142109,
},
["Unterbrechendes Gebrüll"] = {
142111,
},
["Prüfung nicht bestanden"] = {
142112,
147497,
147499,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Selbststärkung"] = {
142115,
142408,
142409,
143679,
143680,
},
["5.3 Heroic Scenario Loot"] = {
142116,
},
["Wirbelnde Axt"] = {
142123,
142125,
142127,
162155,
162156,
162157,
180882,
180883,
219166,
219193,
266191,
266192,
1251801,
1251805,
},
["Award - Kor'kron Command Posts"] = {
142126,
},
["Path of the Last Emperor: Create Seer Hao Checkpoint"] = {
142128,
},
["Award - Operation: Darkspear Destruction"] = {
142131,
},
["Award - Kor'kron Supply Lines"] = {
142133,
},
["Botschafter der Allianz"] = {
142134,
},
["Klingenhagel"] = {
142135,
142136,
142137,
},
["Steinregen"] = {
142139,
167295,
167300,
},
["Piratenleben"] = {
142140,
142143,
},
["Elaglos Ankunft"] = {
142141,
},
["Raketenschwarm"] = {
142142,
142144,
142146,
142147,
182439,
182440,
182454,
182455,
182456,
182457,
},
["Path of the Last Emperor: GT 2 to Rope Bunny"] = {
142145,
},
["Herz von Y'Shaarj"] = {
142154,
},
["Heart Corruption Visual"] = {
142155,
},
["Teleporter Spawn"] = {
142156,
},
["Entkommen"] = {
142162,
142164,
329126,
},
["Kill Credit - Anchor A"] = {
142165,
},
["Kill Credit - Anchor B"] = {
142166,
},
["Kill Credit - Anchor C"] = {
142167,
},
["Kill Credit - Anchor D"] = {
142168,
},
["Kill Credit - Anchor E"] = {
142169,
},
["Blutiger Schattenschritt"] = {
142171,
},
["Shotgun Targetting"] = {
142176,
},
["Turtle Jetski Rope Beam"] = {
142179,
142183,
},
["Battle of Sen'jin - Prep"] = {
142182,
},
["Spawn Orbs (Force Cast)"] = {
142184,
},
["Turtle Jetski Water Jet Visual"] = {
142185,
},
["Maintain Wrathion"] = {
142186,
142188,
142277,
142289,
},
["Seeschildkröte reiten"] = {
142187,
},
["Bernklumpen"] = {
142189,
142190,
},
["Bernklumpenexplosion"] = {
142191,
},
["Wächterkette"] = {
142192,
142883,
},
["Path of the Last Emperor: Phase Aura"] = {
142197,
},
["Bergführer"] = {
142198,
},
["Giftbomben"] = {
142199,
142200,
142209,
},
["Bösartige Macht"] = {
142202,
142203,
142840,
},
["Kleines Leckerli"] = {
142204,
},
["Summon Uncle Bob Intro Controller"] = {
142206,
},
["Despawn Wrathion"] = {
142207,
},
["Fliegendes Gift"] = {
142208,
},
["Challenge Kill Credit"] = {
142213,
},
["Wrathion Become Questgiver"] = {
142215,
},
["\"Gathering Intelligence\" - Riko Tracking Flagged"] = {
142223,
},
["\"Gathering Intelligence\" - Zaela Tracking Flagged"] = {
142224,
},
["Haijagd"] = {
142225,
},
["\"Gathering Intelligence\" - Nazgrim Tracking Flagged"] = {
142226,
},
["Path of the Last Emperor: Maintain Summon and Vehicle Aura"] = {
142231,
},
["Tarnkappenhuhn"] = {
142233,
},
["Berufsschläger"] = {
142234,
142239,
142240,
142241,
142242,
142243,
142244,
142245,
142246,
142247,
142248,
142249,
143625,
},
["Verhinderung des Spezialisierungswechsels"] = {
142236,
},
["Walhai herbeirufen"] = {
142237,
},
["Illusion heilen"] = {
142238,
142336,
},
["Test Reputation Set"] = {
142250,
},
["Wiederbelebung der ungeborenen Val'kyr"] = {
142255,
},
["Ungeborene Val'kyr"] = {
142256,
1294046,
},
["Unborn Val'kyr Focus"] = {
142258,
},
["Meister Gadrin herbeirufen"] = {
142259,
},
["Gepanzerter roter Drachenfalke"] = {
142266,
},
["Zähigkeit des Brachlandes"] = {
142271,
},
["Geldbräurülpser"] = {
142274,
142275,
},
["Geldbräubauch"] = {
142278,
},
["Geldbräu"] = {
142279,
},
["Schnelligkeit des Brachlandes"] = {
142280,
},
["Tödlichkeit des Skorpions"] = {
142286,
},
["Selbstschwächung"] = {
142291,
},
["Besiegt"] = {
142292,
179844,
217410,
397752,
397754,
403669,
407893,
414651,
1268879,
1268880,
1289817,
},
["Vergiftete Shuriken"] = {
142295,
},
["Hau' dich um"] = {
142297,
},
["Türen schließen"] = {
142300,
},
["Fieberndes Blut"] = {
142302,
},
["Verseuchter Schlitzer"] = {
142303,
},
["Cancel Fevered Blood"] = {
142304,
},
["Player Summon Wrathion (Xuen Completion)"] = {
142305,
},
["Zerstörte Erde"] = {
142306,
142307,
142308,
142309,
142310,
142311,
142316,
},
["Summon Wrathion (Xuen Completion)"] = {
142312,
},
["Schleier des Tarnkappenhuhns"] = {
142313,
},
["Ätzendes Blut"] = {
142315,
235679,
235681,
307560,
307561,
313671,
313676,
374327,
1283687,
1283690,
},
["Dämonen der Vergangenheit"] = {
142319,
142390,
},
["Querschlägeraxt"] = {
142324,
},
["Geysirgewehr der Shado-Pan"] = {
142325,
},
["Knisternder Zorn"] = {
142327,
1269215,
},
["Elektrifizierter Boden"] = {
142329,
145547,
303324,
1297034,
},
["Summon Deathwing Image"] = {
142330,
142332,
142441,
142443,
},
["Maintain Deathwing Image"] = {
142331,
142442,
},
["Trigger Deathwing Speech"] = {
142333,
},
["Ping Wrathion"] = {
142335,
376354,
},
["Türen öffnen"] = {
142337,
},
["Giftblitztotem"] = {
142339,
142341,
145549,
},
["Instabiles Magmatotem"] = {
142340,
142342,
142344,
142346,
},
["Chaosbarriere"] = {
142343,
},
["Wippen"] = {
142347,
},
["Augen des Zerstörers"] = {
142349,
},
["Tortos Geyser Win Spell"] = {
142350,
},
["Geschmolzenen Elementar beschwören"] = {
142352,
142353,
142354,
142355,
142495,
142496,
142497,
142498,
},
["Goblinillusion"] = {
142364,
},
["Nach Ratschet teleportieren"] = {
142365,
},
["Gruppenmitglied Furorion"] = {
142369,
},
["Jerry steuern"] = {
142372,
},
["Eins"] = {
142373,
},
["Zwei"] = {
142374,
},
["Drei"] = {
142375,
},
["Vier"] = {
142376,
},
["Fünf"] = {
142377,
},
["Sechs"] = {
142378,
},
["Sieben"] = {
142379,
},
["Acht"] = {
142380,
},
["Unheilsschlag"] = {
142382,
},
["Dunkler Wirbelsturm"] = {
142383,
142384,
142385,
220246,
220247,
220256,
220259,
220263,
220268,
},
["Berechnung"] = {
142386,
142514,
142517,
},
["Winzige Trefferzone"] = {
142394,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Tornado Stalker Area Trigger"] = {
142399,
},
["Sengende Hitze"] = {
142400,
315497,
318359,
390416,
390417,
391251,
391257,
408639,
408640,
408839,
408851,
410676,
411400,
},
["Verschandeln"] = {
142401,
142403,
142447,
142448,
279947,
279948,
},
["Player Summon Wrathion (Yu'lon Completion)"] = {
142402,
},
["Summon Wrathion (Yu'lon Completion)"] = {
142404,
},
["Funkenschläge"] = {
142406,
142407,
},
["Netz der Dunkelspeere"] = {
142410,
},
["Kor'kron Thrall Fodder"] = {
142411,
},
["Funkenmeer"] = {
142413,
},
["Wahnsinnige Berechnung: Brennendes Band"] = {
142416,
},
["Wahnsinnige Berechnung:"] = {
142417,
},
["Custom - Cosmetic Net Self"] = {
142418,
},
["Zen'tabra Defense"] = {
142419,
},
["Zen'tabra Comment"] = {
142420,
},
["Hohes Bein"] = {
142422,
},
["Trigger Wrathion's Attack"] = {
142425,
},
["Schutzschild"] = {
142427,
147689,
201319,
225389,
225391,
225399,
304119,
1226097,
},
["Zen'tabra Intro Aura"] = {
142428,
},
["New Test Spell"] = {
142454,
},
["Fire Channelling w/ Portal"] = {
142455,
},
["Transform - Druid Cat Form - Troll"] = {
142456,
},
["Remove Scouting Dranosh'ar - Final"] = {
142457,
},
["Schleimig"] = {
142465,
1302083,
1302100,
1302280,
},
["Clear Dice Debuff"] = {
142467,
},
["Formel: Waffe - Blutiger tanzender Stahl"] = {
142468,
},
["Formel: Waffe - Geist der Eroberung"] = {
142469,
},
["Totem der Wirbelströmung"] = {
142472,
142473,
},
["Door Explosion (Sound Only)"] = {
142474,
},
["Fixate Beam Cosmetic"] = {
142477,
180876,
180877,
180878,
},
["Gepanzerter blauer Drachenfalke"] = {
142478,
},
["Blutiger Ansturm"] = {
142484,
162594,
},
["Player Summon Wrathion (Niuzao Completion)"] = {
142485,
},
["Summon Wrathion (Niuzao Completion)"] = {
142486,
},
["Ungeschützt!"] = {
142489,
},
["Pheromonkapsel"] = {
142492,
142524,
142559,
145285,
145747,
145748,
},
["Kettenriss"] = {
142499,
142505,
142506,
164579,
},
["Nahkampfteleport"] = {
142502,
142503,
},
["Wahnsinnige Berechnung: Kakophonische Katastrophe"] = {
142504,
},
["Moguschattenritualist"] = {
142508,
142510,
144893,
145245,
149285,
149290,
149303,
},
["Kopfrechnen"] = {
142513,
},
["Herumstreifende Karawane des Herdhüters"] = {
142515,
},
["Ergebnis"] = {
142518,
148807,
},
["Herausforderungskarte: Opa Brummelflüte"] = {
142519,
142520,
234134,
},
["Primzahlverstärkung"] = {
142523,
},
["Steinstatue"] = {
142526,
250488,
250489,
250494,
},
["Toxische Injektion"] = {
142528,
},
["Diagnostische Sequenz"] = {
142529,
},
["Blutiger tanzender Stahl"] = {
142530,
},
["Bloody Dancing Steel (DND)"] = {
142531,
},
["Toxin: Blau"] = {
142532,
},
["Toxin: Rot"] = {
142533,
},
["Toxin: Gelb"] = {
142534,
},
["Geist der Eroberung"] = {
142535,
},
["Spirit of Conquest (Passive)"] = {
142536,
},
["Aufklärerrauch"] = {
142537,
},
["Whelp Spawn"] = {
142538,
},
["Mantisschwarm"] = {
142539,
145806,
},
["Force Cast - Scouting Dranosh'ar"] = {
142543,
},
["Thralls Tornado"] = {
142545,
},
["Apotheker: Wissen"] = {
142546,
},
["Toxin: Orange"] = {
142547,
},
["Toxin: Violett"] = {
142548,
},
["Toxin: Grün"] = {
142549,
},
["Apotheker: Läuterung - Blau"] = {
142553,
},
["Apotheker: Läuterung - Rot"] = {
142554,
},
["Apotheker: Läuterung - Gelb"] = {
142555,
},
["Gift: Blau"] = {
142556,
},
["Gift: Rot"] = {
142557,
},
["Gift: Gelb"] = {
142558,
},
["In Bern einschließen"] = {
142564,
142566,
142618,
142619,
},
["Bernregeneration"] = {
142576,
144119,
297558,
297569,
307338,
307339,
},
["Göttlicher Zirkel"] = {
142581,
142583,
142585,
142586,
142593,
142602,
142603,
142605,
142606,
142607,
142609,
142610,
142611,
142612,
142614,
},
["Forgemaster Spawn Cosmetic"] = {
142594,
},
["Apotheker: Instabiler Umschlag"] = {
142598,
},
["Explosiver Schuss"] = {
142599,
},
["Despawn Clone"] = {
142601,
245827,
279915,
342877,
},
["Spider Spawn"] = {
142604,
},
["Player Summon Wrathion (Chi-ji Completion)"] = {
142615,
},
["Summon Wrathion (Chi-ji Completion)"] = {
142620,
},
["Kreuzfahrerschmettern"] = {
142624,
},
["Verfluchtes Blubberbräu"] = {
142626,
},
["Bananensturm"] = {
142627,
142628,
142629,
142639,
},
["Schlächterhieb"] = {
142634,
},
["Von Y'Shaarj ermächtigt"] = {
142635,
},
["Kräftiges Mushan des Grubenkämpfers"] = {
142641,
},
["Phönixfalkenjunges - Passiv"] = {
142642,
},
["Phönixfalkenatem"] = {
142643,
},
["Blut entzünden"] = {
142646,
},
["Wirbelnde Erde"] = {
142647,
142648,
453406,
},
["Häutung"] = {
142651,
146889,
268301,
},
["Teleport Target to Self"] = {
142653,
},
["Zangenhieb"] = {
142655,
143378,
144275,
},
["Besudelter Wogling - Passiv"] = {
142656,
},
["Netherraumabyssal - Passiv"] = {
142658,
},
["Schmutzling - Passiv"] = {
142660,
},
["Banner von Zandalar"] = {
142669,
},
["Blutrünstige Blüte beschwören"] = {
142670,
},
["Verlorenen Geist beschwören"] = {
142674,
},
["Niederer Leerrufer - Passiv"] = {
142675,
},
["Zahnradsymbol (Spielername)"] = {
142677,
},
["Coilfang Stalker Passive"] = {
142680,
},
["Player Summon Tiger"] = {
142682,
},
["Tiger beschwören"] = {
142683,
},
["Player Summon Jade Serpent"] = {
142684,
},
["Launch Quest: War is Coming"] = {
142688,
},
["Fass anzapfen"] = {
142690,
},
["Verwandlung: Kil'rek"] = {
142697,
},
["Kunchong kontrollieren"] = {
142702,
144305,
},
["Menageriewächter - Passiv"] = {
142703,
142704,
},
["Grüne Tarnung"] = {
142709,
},
["Tito Cosmetic Aura"] = {
142710,
},
["Player Summon Black Ox"] = {
142711,
},
["Schwarzen Ochsen beschwören"] = {
142712,
},
["Player Summon Red Crane"] = {
142713,
},
["Schimmerkraut"] = {
142714,
},
["Shimmerweed (Create Area Trigger)"] = {
142715,
},
["Tornado beschwören"] = {
142717,
364497,
},
["Shimmerweed (Creature Visual)"] = {
142718,
},
["Hebehaken"] = {
142721,
146489,
146491,
146500,
},
["Instabiles Defensivsystem"] = {
142722,
144256,
144273,
144281,
144921,
145685,
145687,
145688,
145838,
146529,
147672,
147673,
148505,
149117,
},
["Blaue Tarnung"] = {
142724,
},
["Katalysator: Blau"] = {
142725,
},
["Katalysator: Rot"] = {
142726,
},
["Katalysator: Gelb"] = {
142727,
},
["Katalysator: Orange"] = {
142728,
},
["Katalysator: Violett"] = {
142729,
},
["Katalysator: Grün"] = {
142730,
},
["Katalysator: Weiß"] = {
142731,
},
["Gelbe Tarnung"] = {
142732,
},
["Rote Tarnung"] = {
142733,
},
["Reaktion: Blau"] = {
142735,
},
["Reaktion: Rot"] = {
142736,
},
["Reaktion: Gelb"] = {
142737,
},
["Reaktion: Orange"] = {
142738,
},
["Reaktion: Violett"] = {
142739,
},
["Reaktion: Grün"] = {
142740,
},
["Reaktion: Weiß"] = {
142741,
},
["Tornado - Bild"] = {
142742,
},
["Wrathion Cloak Creation State"] = {
142743,
},
["Tito losschicken"] = {
142744,
},
["Ping Xuen"] = {
142746,
},
["Ping Yu'lon"] = {
142747,
},
["Ping Niuzao"] = {
142748,
},
["Pandaren Anvil Hammer"] = {
142749,
},
["Ping Chi-ji"] = {
142750,
},
["Test Spell - For Russell"] = {
142751,
},
["Himmlischer Einschlag"] = {
142755,
},
["Mecha-Rüstung: Beta"] = {
142756,
},
["Graduelle Schrumpfung"] = {
142758,
},
["Impuls"] = {
142759,
142765,
182920,
194849,
194853,
194880,
196462,
202202,
213286,
214893,
215263,
215264,
268024,
357243,
357253,
357254,
1325811,
},
["Schreckenswut"] = {
142760,
},
["Titos lästiges Gebell - Passiv"] = {
142762,
},
["Himmlische Kugeln"] = {
142763,
},
["Rüstung demolieren"] = {
142764,
367413,
368171,
368174,
368219,
},
["Zerschmetterte Erde"] = {
142766,
142768,
161893,
164934,
164936,
164937,
164938,
188912,
204666,
218407,
218409,
218410,
218412,
},
["Umhang fertig"] = {
142767,
},
["Stasisstrahl"] = {
142769,
142776,
356031,
},
["Zerschmetternder Ansturm"] = {
142773,
142774,
159518,
159519,
159520,
159551,
285277,
285301,
},
["Nova"] = {
142775,
149277,
206794,
242396,
1232136,
1232145,
1272755,
},
["Mecha-Rüstung: Gamma"] = {
142777,
},
["Mecha-Rüstung: Delta"] = {
142778,
},
["Mecha-Rüstung: Epsilon"] = {
142779,
},
["Mecha-Rüstung: Omega"] = {
142780,
},
["Omnomnomnomnomnomnom"] = {
142788,
},
["Besser, stärker, schneller"] = {
142795,
},
["Path of the Last Emperor: Ask Seer Hao for Rope"] = {
142796,
},
["Explosiver Ring"] = {
142798,
142799,
142800,
142801,
142802,
142803,
144191,
144192,
144193,
144194,
144195,
},
["Großes Picken"] = {
142804,
},
["Path of the Last Emperor: Rope Anchor Boss Emote"] = {
142805,
},
["Caravan Aura"] = {
142806,
},
["Titanenschutz"] = {
142807,
},
["Brennendes Band"] = {
142808,
142809,
142811,
},
["Schauriger Nebel"] = {
142812,
142813,
142945,
148095,
148110,
272539,
277105,
},
["Hauch von Y'Shaarj"] = {
142816,
142842,
},
["kramer state kit beam test"] = {
142817,
},
["Eiskalte Böe"] = {
142819,
},
["Frostscherben"] = {
142825,
},
["Ghost Cow State"] = {
142827,
},
["Illusionärer Schlächter"] = {
142828,
},
["Illusionärer Mystiker"] = {
142833,
},
["Illusionärer Shed-Ling"] = {
142834,
},
["Illusionärer Bernweber"] = {
142835,
},
["Illusionärer Wächter"] = {
142836,
},
["Illusionäres Sha"] = {
142837,
},
["Illusionäre Banshee"] = {
142838,
},
["Illusionärer Bananenwerfer"] = {
142839,
},
["Objective Fail Dummy"] = {
142841,
},
["Scenario: Dark Heart of Pandaria (Heroic)"] = {
142843,
},
["Y'Shaarjs Verderbnis"] = {
142848,
},
["Path of the Last Emperor: Zephyr Boss Emote"] = {
142860,
},
["Uraltes Miasma"] = {
142861,
142906,
143018,
143042,
143047,
143983,
149440,
149443,
},
["Uralte Barriere"] = {
142862,
142864,
455293,
},
["Schwache uralte Barriere"] = {
142863,
},
["Starke uralte Barriere"] = {
142865,
},
["Cosmetic - EmoteWork"] = {
142868,
},
["Umkämpftes Territorium"] = {
142869,
},
["Malkorok Energie geben"] = {
142871,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Brawler's Guild Unit Frame"] = {
142875,
},
["Cosmetic - Flies (All Over the Place)"] = {
142876,
},
["Instabiler Umschlag"] = {
142877,
142897,
},
["Verzauberter Feendrache"] = {
142878,
},
["Blühendes Urtum"] = {
142880,
},
["Fire Trap (Create Area Trigger)"] = {
142881,
},
["Rüstung zerstören"] = {
142882,
},
["Blossoming Ancient Visual Chooser"] = {
142899,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Blossoming Ancient Passive"] = {
142903,
},
["Blossoming Ancient Passive Effect"] = {
142904,
},
["Eiserner Anbindepfosten"] = {
142905,
},
["Eisernen Anbindepfosten benutzen"] = {
142908,
},
["Eisernes Schlachtross beschwören"] = {
142909,
},
["Eisenbeschlagener Geisterstürmer"] = {
142910,
},
["Throw Gold (Visual)"] = {
142911,
},
["Verdrängte Energie"] = {
142913,
142928,
},
["Cosmetic - Sleep Zzz Breakable 3x"] = {
142914,
},
["Schlachtstandarte der Dunkelspeere"] = {
142915,
142916,
},
["Xan'tishs Flöte"] = {
142917,
},
["Messerscharfe Klingen"] = {
142918,
142922,
142930,
},
["Regenstab"] = {
142920,
},
["Ty'thars Fixierung"] = {
142921,
},
["Kil'ruk der Windschnitter"] = {
142926,
},
["Zermürbende Angriffe"] = {
142927,
142929,
},
["Offene Wunden"] = {
142931,
159178,
174125,
186730,
188400,
197381,
210666,
210670,
},
["Xaril der Vergiftete Geist"] = {
142932,
},
["Versorgungskiste aufstellen"] = {
142933,
},
["Verzögerter Katalysator: Blau"] = {
142935,
},
["Verzögerter Katalysator: Rot"] = {
142936,
},
["Verzögerter Katalysator: Gelb"] = {
142937,
},
["Verzögerter Katalysator: Orange"] = {
142938,
},
["Verzögerter Katalysator: Violett"] = {
142939,
},
["Verzögerter Katalysator: Grün"] = {
142940,
},
["Steinabbild"] = {
142944,
144872,
144873,
145483,
145489,
145499,
145514,
145537,
148508,
148509,
148511,
333145,
},
["Blutrote Rekonstitution"] = {
142947,
145270,
145271,
},
["Zielen"] = {
142948,
144759,
260096,
274165,
278390,
288422,
293859,
413593,
465567,
1273128,
1273129,
1273132,
},
["Gamaschen der weißen Wolken"] = {
142951,
},
["Minzblattgamaschen"] = {
142952,
},
["Krasaristreunerkniehosen"] = {
142953,
},
["Gesegnete Trilliumschienbeinschützer"] = {
142954,
},
["Gamaschen des Nachthimmels"] = {
142955,
},
["Schneelilienkniehosen"] = {
142956,
},
["Schluchtpirscherbeinplatten"] = {
142957,
},
["Trilliumbeinschützer des Beschützers"] = {
142958,
},
["Trilliumbeinplatten des Rächers"] = {
142959,
},
["Gürtel der weißen Wolken"] = {
142960,
},
["Minzblattgürtel"] = {
142961,
},
["Krasaristreunergürtel"] = {
142962,
},
["Gesegneter Trilliumgürtel"] = {
142963,
},
["Gürtel des Nachthimmels"] = {
142964,
},
["Schneeliliengürtel"] = {
142965,
},
["Schluchtpirschergürtel"] = {
142966,
},
["Trilliumtaillenschutz des Beschützers"] = {
142967,
},
["Trilliumgürtelplatte des Rächers"] = {
142968,
},
["Gehärteter prächtiger Balg"] = {
142976,
},
["Implodierende Energie"] = {
142980,
142986,
142987,
142988,
144069,
},
["Spezialisierungsfehler"] = {
142981,
},
["Wolf Pack Guardian Clean-Up"] = {
142982,
},
["Scharfgemacht"] = {
142997,
145987,
145993,
145996,
146365,
147404,
148054,
148055,
148056,
},
["Overcharged Crawler Mine Spawn Jump"] = {
143001,
},
["Detonation!"] = {
143002,
144026,
149146,
281510,
},
["Challenge Accepted Skip"] = {
143003,
},
["Verderbnistritt"] = {
143007,
143009,
143010,
},
["Trigger Wrathion Speech Skip"] = {
143008,
143012,
},
["Himmlischer Stoff"] = {
143011,
},
["Verderbtes Gebräu"] = {
143019,
143021,
143023,
145605,
145608,
145609,
145610,
145611,
145612,
145615,
145617,
},
["Kindliche Freude"] = {
143034,
144355,
},
["Herausforderung im Gange (Xuen)"] = {
143036,
},
["Herausforderung im Gange (Yu'long)"] = {
143037,
},
["Herausforderung im Gange (Chi-Ji)"] = {
143038,
},
["Herausforderung im Gange (Niuzao)"] = {
143039,
},
["Überspringbar (Xuen)"] = {
143043,
},
["Überspringbar (Yu'lon)"] = {
143044,
},
["Überspringbar (Chi-Ji)"] = {
143045,
},
["Überspringbar (Niuzao)"] = {
143046,
},
["Strip Auras"] = {
143049,
},
["Jeremy's Test Visual"] = {
143052,
},
["Hergestelltes Grausamkeitscape des bösartigen Gladiators"] = {
143053,
},
["Hergestelltes Schlagkraftcape des bösartigen Gladiators"] = {
143054,
},
["Hergestellte Grausamkeitskordel des bösartigen Gladiators"] = {
143055,
},
["Hergestellte Präzisionskordel des bösartigen Gladiators"] = {
143056,
},
["Hergestellte Meditationskordel des bösartigen Gladiators"] = {
143057,
},
["Hergestellte Grausamkeitstreter des bösartigen Gladiators"] = {
143058,
},
["Hergestellte Eifertreter des bösartigen Gladiators"] = {
143059,
},
["Hergestellte Meditationstreter des bösartigen Gladiators"] = {
143060,
},
["Hergestellte Präzisionsmanschetten des bösartigen Gladiators"] = {
143061,
},
["Hergestellte Schlagkraftmanschetten des bösartigen Gladiators"] = {
143062,
},
["Hergestellte Meditationsmanschetten des bösartigen Gladiators"] = {
143063,
},
["Hergestelltes Grausamkeitstuch des bösartigen Gladiators"] = {
143064,
},
["Hergestelltes Schlagkrafttuch des bösartigen Gladiators"] = {
143065,
},
["Hergestelltes Meditationstuch des bösartigen Gladiators"] = {
143066,
},
["Hergestellte seidene Handschützer des bösartigen Gladiators"] = {
143067,
},
["Hergestellte seidene Gugel des bösartigen Gladiators"] = {
143068,
},
["Hergestellte seidene Beinkleider des bösartigen Gladiators"] = {
143069,
},
["Hergestellte seidene Robe des bösartigen Gladiators"] = {
143070,
},
["Hergestellte seidene Amicia des bösartigen Gladiators"] = {
143071,
},
["Hergestellte Mondstoffhandschuhe des bösartigen Gladiators"] = {
143072,
},
["Hergestellter Mondstoffhelm des bösartigen Gladiators"] = {
143073,
},
["Hergestellte Mondstoffgamaschen des bösartigen Gladiators"] = {
143074,
},
["Hergestellte Mondstoffrobe des bösartigen Gladiators"] = {
143075,
},
["Hergestellte Mondstoffmantelung des bösartigen Gladiators"] = {
143076,
},
["Hergestellte Satinhandschuhe des bösartigen Gladiators"] = {
143077,
},
["Hergestellte Satinkapuze des bösartigen Gladiators"] = {
143078,
},
["Hergestellte Satingamaschen des bösartigen Gladiators"] = {
143079,
},
["Hergestellte Satinrobe des bösartigen Gladiators"] = {
143080,
},
["Hergestellte Satinmantelung des bösartigen Gladiators"] = {
143081,
},
["Hergestellter Eiferumhang des bösartigen Gladiators"] = {
143082,
},
["Hergestellter Schlagkraftumhang des bösartigen Gladiators"] = {
143083,
},
["Hergestellte teufelsgewebte Handschützer des bösartigen Gladiators"] = {
143084,
},
["Hergestellte teufelsgewebte Gugel des bösartigen Gladiators"] = {
143085,
},
["Hergestellte teufelsgewebte Beinkleider des bösartigen Gladiators"] = {
143086,
},
["Hergestellte teufelsgewebte Gewandung des bösartigen Gladiators"] = {
143087,
},
["Hergestellte teufelsgewebte Amicia des bösartigen Gladiators"] = {
143088,
},
["Hergestellte Drachenlederhandschuhe des bösartigen Gladiators"] = {
143089,
},
["Hergestellter Drachenlederhelm des bösartigen Gladiators"] = {
143090,
},
["Hergestellte Drachenlederbeinschützer des bösartigen Gladiators"] = {
143091,
},
["Hergestellte Drachenlederroben des bösartigen Gladiators"] = {
143092,
},
["Hergestellte Drachenlederschiftung des bösartigen Gladiators"] = {
143093,
},
["Hergestellter Meditationsgürtel des bösartigen Gladiators"] = {
143094,
},
["Hergestellte Meditationsfußschützer des bösartigen Gladiators"] = {
143095,
143144,
},
["Hergestellte Meditationsbindungen des bösartigen Gladiators"] = {
143096,
},
["Hergestellte Kodobalghandschuhe des bösartigen Gladiators"] = {
143097,
},
["Hergestellter Kodobalghelm des bösartigen Gladiators"] = {
143098,
},
["Hergestellte Kodobalgbeinschützer des bösartigen Gladiators"] = {
143099,
},
["Hergestellte Kodobalgroben des bösartigen Gladiators"] = {
143100,
},
["Hergestellte Kodobalgschiftung des bösartigen Gladiators"] = {
143101,
},
["Hergestellter Grausamkeitsgürtel des bösartigen Gladiators"] = {
143102,
},
["Hergestellte Eiferfußschützer des bösartigen Gladiators"] = {
143103,
143143,
},
["Hergestellte Schlagkraftbindungen des bösartigen Gladiators"] = {
143104,
},
["Hergestellte Wyrmbalghandschuhe des bösartigen Gladiators"] = {
143105,
},
["Hergestellter Wyrmbalghelm des bösartigen Gladiators"] = {
143106,
},
["Hergestellte Wyrmbalgbeinschützer des bösartigen Gladiators"] = {
143107,
},
["Hergestellte Wyrmbalgroben des bösartigen Gladiators"] = {
143108,
},
["Hergestellte Wyrmbalgschiftung des bösartigen Gladiators"] = {
143109,
},
["Hergestellter Grausamkeitsgürtelbund des bösartigen Gladiators"] = {
143110,
},
["Hergestellte Eiferstiefel des bösartigen Gladiators"] = {
143111,
},
["Hergestellte Präzisionsarmwickel des bösartigen Gladiators"] = {
143112,
},
["Hergestellte Eisenhauthandschuhe des bösartigen Gladiators"] = {
143113,
},
["Hergestellter Eisenhauthelm des bösartigen Gladiators"] = {
143114,
},
["Hergestellte Eisenhautbeinschützer des bösartigen Gladiators"] = {
143115,
},
["Hergestellte Eisenhautschiftung des bösartigen Gladiators"] = {
143116,
},
["Hergestellte Eisenhauttunika des bösartigen Gladiators"] = {
143117,
},
["Hergestellte Kupferhauthandschuhe des bösartigen Gladiators"] = {
143118,
},
["Hergestellter Kupferhauthelm des bösartigen Gladiators"] = {
143119,
},
["Hergestellte Kupferhautbeinschützer des bösartigen Gladiators"] = {
143120,
},
["Hergestellte Kupferhautschiftung des bösartigen Gladiators"] = {
143121,
},
["Hergestellte Kupferhauttunika des bösartigen Gladiators"] = {
143122,
},
["Hergestellter Präzisionsgürtelbund des bösartigen Gladiators"] = {
143123,
},
["Hergestellte Grausamkeitsstiefel des bösartigen Gladiators"] = {
143124,
},
["Hergestellte Eiferarmwickel des bösartigen Gladiators"] = {
143125,
},
["Hergestellte Ledertunika des bösartigen Gladiators"] = {
143126,
},
["Hergestellte Lederhandschuhe des bösartigen Gladiators"] = {
143127,
},
["Hergestellter Lederhelm des bösartigen Gladiators"] = {
143128,
},
["Hergestellte Lederbeinschützer des bösartigen Gladiators"] = {
143129,
},
["Hergestellte Lederschiftung des bösartigen Gladiators"] = {
143130,
},
["Hergestellter Grausamkeitskettengürtel des bösartigen Gladiators"] = {
143131,
},
["Hergestellter Präzisionskettengürtel des bösartigen Gladiators"] = {
143132,
},
["Hergestellte Grausamkeitssabatons des bösartigen Gladiators"] = {
143133,
},
["Hergestellte Eifersabatons des bösartigen Gladiators"] = {
143134,
},
["Hergestellte Eiferhandgelenksschützer des bösartigen Gladiators"] = {
143135,
},
["Hergestellte Präzisionshandgelenksschützer des bösartigen Gladiators"] = {
143136,
},
["Hergestellte Kettenrüstung des bösartigen Gladiators"] = {
143137,
},
["Hergestellte Kettenstulpen des bösartigen Gladiators"] = {
143138,
},
["Hergestellter Kettenhelm des bösartigen Gladiators"] = {
143139,
},
["Hergestellte Kettengamaschen des bösartigen Gladiators"] = {
143140,
},
["Hergestellte Kettenschiftung des bösartigen Gladiators"] = {
143141,
},
["Hergestellter Meditationstaillenschutz des bösartigen Gladiators"] = {
143142,
},
["Hergestellte Schlagkraftarmbinden des bösartigen Gladiators"] = {
143145,
},
["Hergestellte Meditationsarmbinden des bösartigen Gladiators"] = {
143146,
},
["Hergestellte Ringpanzerrüstung des bösartigen Gladiators"] = {
143147,
},
["Hergestellte Ringpanzerstulpen des bösartigen Gladiators"] = {
143148,
},
["Hergestellter Ringpanzerhelm des bösartigen Gladiators"] = {
143149,
},
["Hergestellte Ringpanzergamaschen des bösartigen Gladiators"] = {
143150,
},
["Hergestellte Ringpanzerschiftung des bösartigen Gladiators"] = {
143151,
},
["Hergestellte gekettelte Rüstung des bösartigen Gladiators"] = {
143152,
},
["Hergestellte gekettelte Stulpen des bösartigen Gladiators"] = {
143153,
},
["Hergestellter gekettelter Helm des bösartigen Gladiators"] = {
143154,
},
["Hergestellte gekettelte Gamaschen des bösartigen Gladiators"] = {
143155,
},
["Hergestellte gekettelte Schiftung des bösartigen Gladiators"] = {
143156,
},
["Hergestellter Grausamkeitstaillenschutz des bösartigen Gladiators"] = {
143157,
},
["Hergestellte Panzerrüstung des bösartigen Gladiators"] = {
143158,
},
["Hergestellte Panzerstulpen des bösartigen Gladiators"] = {
143159,
},
["Hergestellter Panzerhelm des bösartigen Gladiators"] = {
143160,
},
["Hergestellte Panzergamaschen des bösartigen Gladiators"] = {
143161,
},
["Hergestellte Panzerschiftung des bösartigen Gladiators"] = {
143162,
},
["Hergestellter Schreckensplattenbrustharnisch des bösartigen Gladiators"] = {
143163,
},
["Hergestellte Schreckensplattenstulpen des bösartigen Gladiators"] = {
143164,
},
["Hergestellter Schreckensplattenhelm des bösartigen Gladiators"] = {
143165,
},
["Hergestellte Schreckensplattenbeinschützer des bösartigen Gladiators"] = {
143166,
},
["Hergestellte Schreckensplattenschultern des bösartigen Gladiators"] = {
143167,
},
["Hergestellter Schuppenharnisch des bösartigen Gladiators"] = {
143168,
},
["Hergestellte Schuppenstulpen des bösartigen Gladiators"] = {
143169,
},
["Hergestellter Schuppenhelm des bösartigen Gladiators"] = {
143170,
},
["Hergestellte Schuppenbeinschützer des bösartigen Gladiators"] = {
143171,
},
["Hergestellte Schuppenschultern des bösartigen Gladiators"] = {
143172,
},
["Hergestellter Grausamkeitsschnallengürtel des bösartigen Gladiators"] = {
143173,
},
["Hergestellter Meditationsschnallengürtel des bösartigen Gladiators"] = {
143174,
},
["Hergestellte Eiferschienbeinschützer des bösartigen Gladiators"] = {
143175,
},
["Hergestellte Meditationsschienbeinschützer des bösartigen Gladiators"] = {
143176,
},
["Hergestellte Schlagkraftarmschienen des bösartigen Gladiators"] = {
143177,
},
["Hergestellte Meditationsarmschienen des bösartigen Gladiators"] = {
143178,
},
["Hergestellter Zierratbrustschutz des bösartigen Gladiators"] = {
143179,
},
["Hergestellte Zierrathandschuhe des bösartigen Gladiators"] = {
143180,
},
["Hergestellte Zierratkopfbedeckung des bösartigen Gladiators"] = {
143181,
},
["Hergestellte Zierratbeinplatten des bösartigen Gladiators"] = {
143182,
},
["Hergestellte Zierratschiftung des bösartigen Gladiators"] = {
143183,
},
["Hergestellter Präzisionsgurt des bösartigen Gladiators"] = {
143184,
},
["Hergestellter Schlagkraftgurt des bösartigen Gladiators"] = {
143185,
},
["Hergestellte Grausamkeitskriegsstiefel des bösartigen Gladiators"] = {
143186,
},
["Hergestellte Eiferkriegsstiefel des bösartigen Gladiators"] = {
143187,
},
["Hergestellte Kompetenzarmplatten des bösartigen Gladiators"] = {
143188,
},
["Hergestellte Eiferarmplatten des bösartigen Gladiators"] = {
143189,
},
["Hergestellter Plattenbrustharnisch des bösartigen Gladiators"] = {
143190,
},
["Hergestellte Plattenstulpen des bösartigen Gladiators"] = {
143191,
},
["Hergestellter Plattenhelm des bösartigen Gladiators"] = {
143192,
},
["Hergestellte Plattenbeinschützer des bösartigen Gladiators"] = {
143193,
},
["Hergestellte Plattenschultern des bösartigen Gladiators"] = {
143194,
},
["Hergestellte Barriere des bösartigen Gladiators"] = {
143195,
},
["Hergestellte Wehr des bösartigen Gladiators"] = {
143196,
},
["Hergestellter Schildwall des bösartigen Gladiators"] = {
143197,
},
["Miasma ausstoßen"] = {
143199,
},
["Wiederbelebungsteleport"] = {
143211,
143212,
},
["Kimme und Korn"] = {
143216,
143217,
166420,
257440,
257450,
464655,
1217719,
},
["Obhut der Erhabenen"] = {
143221,
},
["Melodie beschwören"] = {
143223,
},
["Zersetzendes Gift"] = {
143225,
143235,
143239,
143245,
143276,
144367,
265687,
1282869,
1282873,
},
["Terrie's Awesome 8 Yard Debug Spell"] = {
143244,
},
["Violette Mantisflügel"] = {
143246,
},
["Gelbe Mantisflügel"] = {
143247,
},
["Alphawolfwächter beschwören"] = {
143248,
143249,
143250,
},
["Ausgeglichener Trilliumbarren"] = {
143255,
},
["Eiserne Zügel"] = {
143256,
},
["Reittiertransformation des eisenern Schlachtrosses"] = {
143257,
},
["Battle Ring Trainee Defeated Credit"] = {
143259,
},
["Großblütenmine"] = {
143260,
},
["Unerbittlicher Angriff"] = {
143261,
195336,
195338,
},
["Summon Deactivated Laser Turret"] = {
143263,
},
["Sägeblatt nachladen"] = {
143264,
171968,
},
["Sägeblattschuss"] = {
143265,
143266,
143291,
143329,
144028,
164071,
164583,
171970,
},
["Cracked Earth Visual"] = {
143271,
},
["Boss Visual - Size"] = {
143272,
},
["Feindschläger"] = {
143273,
},
["Geschlagen"] = {
143275,
},
["Genetische Veränderung"] = {
143278,
143279,
320248,
},
["Sickerndes Sha"] = {
143281,
143286,
},
["Sha-Spritzer"] = {
143297,
143298,
},
["Ping Wrathion CLOAK ACCEPT"] = {
143299,
},
["Ping Wrathions SCRIPT EFFECT"] = {
143302,
},
["Invisible Stalker Transform"] = {
143315,
},
["Achievement - Fight Anger with Anger"] = {
143316,
},
["Geisterkommunion"] = {
143324,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Wasserwandlung des Wasserschreiters"] = {
143333,
213710,
},
["Direhorn Passive"] = {
143334,
},
["Direhorn Passive Effect"] = {
143335,
},
["Injektion"] = {
143339,
143340,
143383,
},
["Machtregeneration"] = {
143345,
143409,
},
["Genetische Modifikation"] = {
143355,
},
["Magnetischer Impuls"] = {
143357,
143359,
143360,
143945,
143947,
147379,
147380,
147458,
147459,
285871,
285873,
285882,
},
["Ping Kadrak"] = {
143361,
},
["Zehren"] = {
143362,
198207,
},
["Player Summon Manticore"] = {
143363,
},
["Mantikore beschwören"] = {
143364,
},
["Goldener Lotus"] = {
143366,
143705,
},
["Genspleißung"] = {
143372,
143373,
},
["Enger Griff"] = {
143375,
206970,
374776,
},
["Glassplitter"] = {
143380,
323001,
},
["Ominöses Leuchten"] = {
143382,
},
["Reaktive Panzerung"] = {
143387,
},
["Y'Shaarj Heart Damage Area Trigger"] = {
143388,
},
["Defensive Matrix (Cosmetic Visual)"] = {
143389,
},
["Event Cleanup on Quest Abandon"] = {
143393,
},
["Sammeln"] = {
143394,
1275624,
178649,
182302,
205190,
205192,
205676,
205677,
205679,
205680,
205681,
205682,
205683,
205684,
261857,
263723,
272615,
277093,
277303,
277304,
313052,
324812,
332129,
352145,
353215,
353260,
369822,
369896,
370440,
370443,
374579,
375491,
385211,
394442,
399000,
399001,
408789,
409086,
410726,
410809,
411452,
416681,
421886,
422475,
424381,
428336,
431489,
433042,
433978,
434065,
434534,
434643,
434644,
448404,
449771,
451190,
452228,
452312,
452315,
452698,
453234,
453260,
454453,
456758,
456927,
457319,
458911,
458983,
458989,
459247,
461181,
461361,
461493,
462691,
464304,
464709,
465893,
469037,
470131,
474250,
474270,
474508,
474518,
474558,
1213605,
1213606,
1213999,
1216847,
1216849,
1216850,
1217112,
1217781,
1219563,
1221103,
1223540,
1223541,
1226259,
1230794,
1231449,
1231508,
1233199,
1239073,
1239352,
1239394,
1241888,
1241889,
1242423,
1243468,
1243490,
1246454,
1246632,
1246641,
1246661,
1246710,
1246719,
1250180,
1251312,
1256061,
1258229,
1265623,
1275597,
1275599,
1275627,
1275661,
1275755,
1276333,
1277248,
1279395,
1283568,
1283683,
1283698,
1286607,
1286668,
1286671,
1289501,
1290282,
1294043,
1294428,
1294625,
1295889,
1299132,
1299548,
1300039,
1303020,
1306080,
1306085,
1306088,
1306089,
1306374,
1306701,
1307416,
1307770,
1308133,
1309429,
1310407,
1310788,
1310823,
1311631,
1313453,
1314198,
1315312,
1315317,
1315318,
1315319,
1317829,
1318729,
},
["Item - Warlock PvP Set 4P Bonus"] = {
143395,
},
["Wrathion Ping for Ra-Den"] = {
143397,
},
["Abandon Plunder Quest"] = {
143398,
},
["Plunder Quest Tracker"] = {
143399,
},
["Todesschock"] = {
143401,
},
["Accelerated Archaeology Credit"] = {
143408,
},
["Frostwolfbanner aufstellen"] = {
143414,
151088,
152318,
},
["Dummy Spacer Aura - 0.5 Second, Always Allow"] = {
143416,
},
["Geisterhaftes Frostwolfbanner"] = {
143419,
},
["Eisensturm"] = {
143420,
143421,
145565,
145566,
182712,
182722,
},
["Röstspieß"] = {
143429,
},
["Instabiles Blinzeln"] = {
143433,
143471,
243245,
385081,
385082,
395730,
},
["Schattenwort: Unheil"] = {
143434,
143438,
143443,
143446,
143879,
},
["Ätzender Schlag"] = {
143436,
143437,
143447,
},
["Laser"] = {
143444,
},
["Ausrittvorbereitung"] = {
143449,
},
["Klaffende Wunden"] = {
143451,
143452,
156152,
156153,
158341,
194051,
194052,
},
["Blind Strike Precast"] = {
143455,
},
["Energize (-1)"] = {
143457,
},
["Sha-Schleim"] = {
143458,
},
["Sha-Pfütze"] = {
143460,
143461,
143462,
},
["Rekonstitution"] = {
143469,
172116,
172126,
246589,
361282,
361442,
448718,
462126,
},
["Mächtige Kettenheilung"] = {
143473,
145555,
},
["Entschlossenheit der Getreuen"] = {
143482,
143483,
},
["Verschnaufen"] = {
143484,
387379,
},
["Open Pipe Handler"] = {
143485,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Magnetische Presse"] = {
143487,
144466,
147369,
147370,
},
["Activated Spawn Handler"] = {
143488,
},
["Activated Fire Handler"] = {
143489,
},
["Activated Leave Handler"] = {
143490,
},
["Zerreißender Schlag"] = {
143494,
259406,
261646,
274633,
390256,
1250394,
1253065,
1253074,
1253161,
1253166,
1256931,
1270274,
1270351,
1315446,
},
["Pandarengeist"] = {
143495,
145574,
146041,
146045,
146052,
146056,
146076,
146077,
146089,
146094,
146095,
146096,
146097,
146100,
146101,
146102,
146103,
146105,
146138,
146139,
146140,
146143,
146144,
146145,
146146,
146147,
146148,
},
["Band des Goldenen Lotus"] = {
143497,
},
["Aufbrausendes Sha"] = {
143498,
},
["Heldenhafte Schockwelle"] = {
143500,
143713,
143715,
143716,
},
["Banner der Kor'kron"] = {
143501,
143535,
143536,
143591,
},
["Kriegshymne"] = {
143503,
},
["Point Blank Shot"] = {
143505,
},
["Ga'nar Intro"] = {
143518,
},
["Ga'nar Intro - Teleport"] = {
143519,
},
["Geläuterte Überreste"] = {
143524,
},
["Summon Deactivated Rocket Turret"] = {
143526,
},
["Summon Deactivated Turret Vehicle"] = {
143528,
},
["Set Health (10%)"] = {
143530,
},
["Siege Engineer Controller Periodic"] = {
143531,
},
["Hammer des flammenden Zorns"] = {
143534,
},
["Erstarrung"] = {
143538,
143540,
},
["Uralte Grollhufknochen - Untersuchen"] = {
143541,
},
["Zur Mitte springen"] = {
143545,
143969,
186597,
203437,
252559,
264710,
},
["Dunkle Meditation"] = {
143546,
143559,
143649,
143728,
143730,
143745,
143843,
174951,
},
["Cosmetic for Fight Starter"] = {
143548,
},
["Cyclone Stalker Area Trigger"] = {
143549,
151166,
},
["Summon Fight Starter"] = {
143552,
},
["Deactivated Turret Death Report"] = {
143558,
},
["Summon Activated Turret Vehicle"] = {
143560,
},
["Summon Activated Rocket Turret"] = {
143561,
146380,
},
["Austrocknender Sand"] = {
143562,
143567,
143736,
},
["Transformation: Unsichtbarer Pirscher"] = {
143563,
228474,
334636,
334651,
336633,
414161,
},
["Meditationsfeld"] = {
143564,
},
["Summon Activated Turret Placeholder"] = {
143565,
},
["Austrocknung"] = {
143566,
211156,
267626,
},
["Sandstrahl"] = {
143569,
},
["Anschwellende Verderbnis"] = {
143574,
143578,
143581,
314608,
},
["Launch Vignette: Scorpar Ritual"] = {
143577,
},
["Essenzsog"] = {
143582,
174964,
},
["Frostwolfbanner nehmen"] = {
143584,
},
["Test Banner"] = {
143585,
205651,
},
["Tod umkehren"] = {
143588,
236532,
},
["Nazgrim aufladen"] = {
143590,
143876,
143877,
},
["Wut erzeugen"] = {
143597,
144278,
},
["Gifthieb"] = {
143598,
1299966,
},
["Meditationsstachel"] = {
143599,
143600,
143602,
},
["Rotes Schwert"] = {
143605,
},
["Violettes Schwert"] = {
143606,
},
["Blaues Schwert"] = {
143607,
},
["Grünes Schwert"] = {
143608,
},
["Gelbes Schwert"] = {
143609,
},
["Rote Trommel"] = {
143610,
},
["Violette Trommel"] = {
143611,
},
["Blaue Trommel"] = {
143612,
},
["Grüne Trommel"] = {
143613,
},
["Gelbe Trommel"] = {
143614,
},
["Rote Bombe"] = {
143615,
},
["Violette Bombe"] = {
143616,
},
["Blaue Bombe"] = {
143617,
},
["Grüne Bombe"] = {
143618,
},
["Gelbe Bombe"] = {
143619,
},
["Rote Mantis"] = {
143620,
},
["Violette Mantis"] = {
143621,
},
["Blaue Mantis"] = {
143622,
},
["Grüne Mantis"] = {
143623,
},
["Gelbe Mantis"] = {
143624,
},
["Himmlischer Stoff und seine Verwendung"] = {
143626,
},
["Roter Stab"] = {
143627,
},
["Violetter Stab"] = {
143628,
},
["Blauer Stab"] = {
143629,
},
["Grüner Stab"] = {
143630,
},
["Gelber Stab"] = {
143631,
},
["Zeradar beschwören"] = {
143637,
},
["Knochenknacker"] = {
143638,
145568,
217515,
217516,
217542,
},
["Erschütterungsrakete"] = {
143639,
143640,
143641,
143642,
144658,
144660,
144661,
144662,
144663,
144664,
146149,
146152,
146153,
146154,
},
["Feed Frostwolf Mount Visual"] = {
143643,
},
["Gehärtete prächtige Bälge und ihre Verwendung"] = {
143644,
},
["Ausgeglichener Trilliumbarren und seine Verwendung"] = {
143646,
},
["Kill Credit: Vragor"] = {
143648,
},
["Blockiert!"] = {
143650,
},
["Activated Turret Vehicle Fire Notification"] = {
143651,
},
["Wildfeuerfackel werfen"] = {
143654,
},
["Deathtoll Quest Credit"] = {
143656,
},
["Durotan beschwören"] = {
143663,
149297,
149298,
149320,
149764,
149773,
150150,
151687,
154239,
154240,
154346,
154347,
154500,
154502,
154518,
172923,
},
["Summon Event Bunny"] = {
143665,
155957,
},
["Vragor Exposition"] = {
143669,
},
["Skel'tik the Baleful Quest Credit"] = {
143670,
},
["Kul Bloodseeker Quest Credit"] = {
143676,
},
["Ga'nars Speer nehmen"] = {
143677,
},
["Blut des Wurms"] = {
143678,
},
["Apotheker: Läuterung"] = {
143686,
},
["Terrie's Awesome 5 Yard Debug Spell"] = {
143690,
},
["Terrie's Awesome 40 Yard/60 Degree Cone Debug Spell"] = {
143692,
},
["Bernbombe erschaffen"] = {
143696,
144245,
},
["Summon Dash Target"] = {
143697,
},
["Spurten"] = {
143698,
143699,
},
["Bengel-Bot"] = {
143703,
143714,
},
["Kinetische Energie speichern"] = {
143709,
154546,
154550,
},
["Pick Charge Target"] = {
143710,
},
["Summon Activated Laser Turret"] = {
143711,
},
["Nachbeben"] = {
143712,
164933,
176237,
176240,
178441,
193167,
193171,
210712,
273221,
375494,
1260188,
1260190,
1273067,
1273077,
1273107,
1273108,
1273110,
1275549,
1275550,
1275551,
1276581,
1276583,
1276584,
1276588,
1276811,
1276812,
1276813,
1276817,
1276824,
1276828,
1276829,
1276830,
1276832,
1276833,
1276834,
1276835,
1283255,
1283920,
1299210,
1310500,
1310501,
1313690,
},
["Zielfindung"] = {
143717,
143720,
149469,
149470,
},
["Baubestätigung"] = {
143718,
},
["Summon Rifleman"] = {
143721,
},
["Pfiffikus"] = {
143732,
},
["Bern schleudern"] = {
143733,
143759,
143761,
143966,
},
["Ätzender Bern"] = {
143735,
143740,
312211,
312213,
312222,
},
["Röhrentransfer"] = {
143738,
143758,
143797,
143798,
143799,
144476,
145223,
145224,
145237,
145238,
148926,
},
["Manifestierte Verzweiflung"] = {
143746,
},
["Malkorok Deal 1 Damage"] = {
143747,
},
["Summon Kor'scrage"] = {
143748,
},
["Aggression"] = {
143754,
143771,
197954,
361017,
},
["Summon Kor'scrage Stalker"] = {
143756,
},
["Aggressive Schläge"] = {
143762,
},
["Schallprojektion"] = {
143765,
143768,
143778,
},
["Wirbelsturmritual"] = {
143769,
},
["Summon Boulders"] = {
143772,
},
["Aggressionsanpassung"] = {
143774,
},
["Clear Frozen Solid"] = {
143779,
},
["Freunde durchsuchen"] = {
143787,
},
["Kanone schleppen"] = {
143790,
},
["Korrosives Blut"] = {
143791,
143795,
144072,
145855,
454813,
454816,
464446,
},
["Mal der Pein"] = {
143808,
143812,
143822,
143840,
143842,
144365,
},
["Erfolg: Stärkung"] = {
143809,
},
["Cho'gall Spawn Visual"] = {
143810,
},
["Darkness Cosmetic"] = {
143811,
},
["Scheiterhaufen"] = {
143818,
357211,
357212,
373467,
373471,
373630,
393568,
431148,
431151,
431152,
447565,
447566,
447567,
447571,
1236970,
},
["Bösartige Verderbnis"] = {
143826,
},
["Anvisiert"] = {
143828,
257277,
303152,
303780,
308493,
309312,
},
["Laser Ground Effect Periodic"] = {
143829,
145734,
145741,
},
["Laser Ground Effect"] = {
143830,
145736,
145742,
},
["Frostwolfspäher beschwören"] = {
143832,
},
["Laser Turret Targetting"] = {
143833,
143838,
145639,
145906,
},
["Rifleman Gossip"] = {
143839,
},
["Laser Turret Bunny Scriptcast Fixate"] = {
143844,
},
["Seelenernte"] = {
143845,
153977,
180353,
181880,
196098,
213724,
217167,
217227,
217230,
217237,
217240,
217254,
217283,
223079,
227169,
229905,
229906,
234225,
243883,
260512,
261580,
327056,
344870,
344876,
344878,
1307189,
1307190,
1307193,
1307195,
},
["Essenz von Y'Shaarj"] = {
143846,
143848,
143850,
143857,
143902,
143908,
143913,
},
["Turmgröße"] = {
143849,
},
["Vragor beschwören"] = {
143859,
143890,
},
["Launch Task: Kill Thunderlords"] = {
143861,
},
["Launch Task: Stomp Scorpions"] = {
143862,
},
["Launch Task: Warm Frostpear Bulbs (Delay Cover)"] = {
143863,
},
["Laser Visual Forcecast"] = {
143866,
},
["Desintegrationslaser"] = {
143867,
146680,
},
["Wave Buff"] = {
143868,
},
["Verheerer"] = {
143872,
143873,
143874,
153709,
156287,
177466,
227876,
228920,
334769,
334934,
},
["Confirmation Prompt Trigger"] = {
143878,
},
["Scharfauge beschwören"] = {
143883,
},
["Summon Unit Trigger"] = {
143885,
},
["Launch Task: Two Task Test"] = {
143886,
},
["Frostbirnensaft"] = {
143889,
},
["Summon Ga'nar"] = {
143891,
149075,
},
["New Experimental Stats Driver"] = {
143893,
},
["Magic Gossip"] = {
143894,
},
["Splash Gossip"] = {
143895,
},
["Snare Gossip"] = {
143896,
},
["Summon Catapult"] = {
143897,
},
["Summon Magic"] = {
143898,
},
["Summon Snare"] = {
143899,
},
["Breach"] = {
143901,
},
["Drop Bundle"] = {
143903,
},
["Wurmsekret"] = {
143905,
143907,
143918,
143920,
143921,
},
["Multistrike"] = {
143911,
143912,
},
["Readiness"] = {
143914,
},
["Scorpar Young Aura"] = {
143915,
},
["Eradikation"] = {
143916,
},
["Aufschließen"] = {
143917,
145690,
155038,
168128,
170675,
176342,
177803,
178964,
182420,
184012,
188889,
192505,
192508,
192579,
192580,
192582,
192583,
192584,
192585,
192586,
192587,
192588,
193119,
204387,
204835,
205169,
205170,
206573,
210002,
227316,
231495,
243028,
244721,
244728,
244872,
244875,
245414,
246394,
247060,
252694,
263315,
265685,
268310,
268502,
274612,
276259,
279904,
280126,
287476,
288658,
291577,
292445,
293074,
293535,
300415,
300464,
302865,
302870,
306424,
306940,
307168,
307402,
311333,
311806,
316387,
316390,
316391,
316392,
316393,
320139,
320424,
322097,
326508,
327209,
329044,
331656,
331657,
332171,
336558,
337509,
339475,
343964,
345400,
346000,
346270,
350642,
352728,
353227,
354767,
354851,
355368,
355371,
355446,
356265,
357366,
359910,
359911,
362293,
363000,
366593,
366600,
366601,
366602,
366603,
366604,
366605,
366949,
367879,
367970,
369667,
382244,
387538,
394043,
395787,
396537,
396551,
396558,
396680,
397117,
397570,
397579,
397580,
397581,
397582,
397583,
397592,
397593,
397598,
397599,
397600,
397601,
397602,
397603,
397604,
397605,
397608,
397609,
397610,
397611,
397612,
400227,
400228,
400232,
400233,
400240,
400241,
400243,
400244,
400248,
400249,
400250,
400251,
400252,
400253,
400255,
400256,
400260,
400261,
400262,
400263,
400264,
400265,
400266,
400267,
400268,
400269,
400271,
400272,
400273,
400274,
400276,
400277,
400726,
400727,
400728,
400729,
400768,
400769,
401079,
401080,
401145,
401840,
403016,
403017,
404320,
405269,
407192,
408054,
411436,
413243,
430229,
430232,
430878,
430879,
432024,
432338,
436324,
440353,
440359,
441193,
448807,
461223,
1214618,
1237347,
1239225,
1252532,
1267134,
1270727,
1276438,
1281972,
1281973,
1289057,
1289534,
1289729,
1291564,
1294017,
1302385,
},
["Speed"] = {
143922,
},
["Lifesteal"] = {
143923,
},
["Lebensraub"] = {
143924,
},
["Force Cast - Toss Torch"] = {
143925,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Avoidance"] = {
143927,
},
["Sturdiness"] = {
143928,
},
["Wirbelsturm rufen"] = {
143930,
},
["Cleave"] = {
143931,
},
["Tracking a Blood Trail - Error Test"] = {
143932,
},
["Across the Dunes: Intro - Summon Vragor"] = {
143933,
},
["Across the Dunes: Intro - Summon Ga'nar"] = {
143934,
},
["General Trigger 1 (Target Self and Summons)"] = {
143935,
177405,
},
["Summon Deactivated Magnet Turret"] = {
143936,
},
["Summon Activated Magnet Turret"] = {
143938,
},
["Ambush Tracking"] = {
143943,
},
["Elend, Kummer und Trübsinn"] = {
143946,
143948,
143949,
143955,
},
["Glider Test"] = {
143951,
160277,
},
["Verderbnisschock"] = {
143958,
144018,
144020,
},
["Frostpusteln"] = {
143968,
},
["Feuerpusteln"] = {
143970,
},
["Säurepusteln"] = {
143971,
},
["Ascheregen"] = {
143973,
143987,
163292,
163293,
163295,
175308,
175309,
385928,
},
["Kill Credit: Funeral Pyre"] = {
143976,
},
["Heftiger Angriff"] = {
143977,
143979,
143980,
143981,
143982,
143984,
143985,
200348,
},
["Wilder Saurok"] = {
143978,
},
["Falling Ash Cosmetic"] = {
143986,
},
["Loser Gegenstand"] = {
143988,
143989,
},
["Besudelter Geysir"] = {
143990,
143992,
143993,
},
["Flamethrower TEST"] = {
143994,
144021,
144023,
144025,
},
["Crawler Mine Controller Periodic"] = {
143995,
},
["Suicide Self"] = {
143996,
143997,
143998,
},
["Haustierkampfherausforderung"] = {
143999,
},
["Across the Dunes: Summon Exile Outrider A"] = {
144000,
},
["Across the Dunes: Summon Exile Outrider B"] = {
144001,
},
["Across the Dunes: Summon Exile Outrider C"] = {
144002,
},
["Across the Dunes: Summon Exile Outrider D"] = {
144003,
},
["Across the Dunes: Summon Exile Outrider E"] = {
144004,
},
["Toxischer Sturm"] = {
144005,
144006,
144017,
144019,
},
["Brandverletzungen"] = {
144007,
},
["Kriecherminensprung"] = {
144008,
149161,
149837,
},
["Crawler Mine Fixate Targetting"] = {
144009,
149148,
},
["Crawler Mine Fixate"] = {
144010,
149147,
},
["Summon Activated Crawler Mine Controller"] = {
144011,
},
["Summon Disassembled Crawler Mine Vehicle"] = {
144012,
},
["Wasser der Reinheit"] = {
144013,
},
["Feuer der Geister"] = {
144014,
},
["Scenario: _Crafty"] = {
144015,
},
["Akoliks Anrufung"] = {
144016,
},
["Across the Dunes: Taxi - Begin Ride"] = {
144022,
},
["Toxischer Tornado"] = {
144029,
144030,
},
["Bohrloch"] = {
144031,
144033,
},
["Across the Dunes: Taxi - Summon Ga'nar"] = {
144034,
},
["Across the Dunes: Taxi - Summon Vragor"] = {
144035,
},
["Ping Boss"] = {
144037,
149874,
156500,
168873,
214352,
231732,
281704,
},
["Kristallbrecher"] = {
144052,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Geisterstrangulation"] = {
144057,
144059,
},
["Besudelung"] = {
144064,
144066,
222719,
222725,
222760,
267759,
273677,
365300,
},
["Aschewall"] = {
144070,
144071,
},
["Knisternder Jadesturm"] = {
144076,
144077,
},
["Sensibilisierung"] = {
144079,
144081,
144176,
},
["Lines in the Sand: Ga'nar's Wolf Anim Kit"] = {
144083,
},
["Illusionärer Reißer"] = {
144084,
145408,
},
["Illusionärer Wildbeuter"] = {
144085,
},
["Illusionärer Wegelagerer"] = {
144086,
},
["Illusionäre Windwache"] = {
144087,
},
["Illusionärer Eroberer"] = {
144088,
145409,
},
["Besudelter Fluss"] = {
144090,
},
["Illusionärer Flammenrufer"] = {
144091,
145401,
},
["Banner der Donnerfürsten"] = {
144092,
},
["Schallresonanz"] = {
144094,
159114,
},
["Berechnet"] = {
144095,
},
["Feuerkessel"] = {
144100,
},
["Kessel benutzen"] = {
144101,
},
["Reinspringen"] = {
144102,
153920,
},
["Fokussierter Chistoß"] = {
144103,
199284,
},
["Eiskessel"] = {
144104,
},
["Giftkessel"] = {
144105,
},
["Giftigkeit"] = {
144107,
169219,
},
["Donnerfürstensprung"] = {
144109,
153921,
},
["Berechnete Heilung"] = {
144111,
149553,
},
["Die Herde ausdünnen"] = {
144114,
},
["Flammenüberzug"] = {
144115,
144116,
},
["Heilende Wasser"] = {
144117,
144118,
150020,
150022,
164887,
178661,
260874,
303437,
389312,
405101,
},
["Bernbarriere"] = {
144120,
},
["Clear Tenderizing Strikes"] = {
144122,
},
["Clear Genetic Alteration"] = {
144123,
},
["Clear Hewn"] = {
144124,
},
["Eiskesselcheck"] = {
144125,
},
["Eisboss beschwören"] = {
144128,
},
["Feuerkesselcheck"] = {
144135,
},
["Feuerboss beschwören"] = {
144136,
237277,
},
["Giftboss beschwören"] = {
144137,
},
["Giftkesselcheck"] = {
144139,
},
["Vertex Color Lime Green"] = {
144140,
},
["Schiefereruption"] = {
144146,
144147,
144148,
395188,
395195,
395202,
},
["Fade To Black"] = {
144149,
},
["Verwüsterkanone"] = {
144153,
144198,
144199,
146843,
146854,
146857,
271244,
271245,
271246,
277632,
286364,
},
["Verwüsterkanonen"] = {
144154,
148839,
148840,
148841,
148858,
148860,
148861,
},
["Landehaltung"] = {
144157,
},
["Feed Wolves Aura"] = {
144169,
},
["Feed Wolves - Clean Up"] = {
144170,
},
["Ermächtigter Geist"] = {
144172,
144175,
288117,
},
["Grotans Totstellen"] = {
144173,
},
["Gebündelte Pein"] = {
144174,
},
["Dust Puff When Moving"] = {
144177,
},
["Dust Puff While Moving Effect"] = {
144179,
},
["Flammender Schwanz"] = {
144181,
144182,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
144184,
374552,
},
["Eismuttermilch"] = {
144185,
},
["Oasis Waterking Quest Credit"] = {
144186,
},
["Kurak'akan ist tot"] = {
144189,
},
["Summon Vragor (Companion Aura)"] = {
144196,
},
["Blase nach oben"] = {
144197,
},
["Erdbohrer"] = {
144209,
144218,
144220,
144221,
144296,
148823,
},
["Gorgrond Bugs"] = {
144211,
},
["Automatischer Reparaturstrahl"] = {
144212,
144213,
145701,
},
["Froststurmblitz"] = {
144214,
},
["Froststurmschlag"] = {
144215,
},
["Stalker Clean-up Aura"] = {
144217,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Ash Elemental Spawn"] = {
144222,
},
["Blase nach unten"] = {
144223,
},
["Überladener Laser"] = {
144228,
},
["Bierlementar beschwören"] = {
144235,
},
["Mustererkennung"] = {
144236,
},
["Close Pipe Handler"] = {
144242,
},
["Scenario Progression"] = {
144253,
},
["Fließbandtodesstrahl"] = {
144282,
144284,
149016,
},
["Auf dem Band"] = {
144287,
},
["Giftnebeltotem"] = {
144288,
},
["Totem des besudelten Flusses"] = {
144289,
},
["Ascheflammentotem"] = {
144290,
},
["Rostiges Eisentotem"] = {
144291,
},
["Turret Death Ping"] = {
144292,
},
["Firefly Light Test"] = {
144295,
},
["Urtok beschwören"] = {
144298,
},
["Beschädigter Taucherhelm"] = {
144299,
144301,
216417,
245498,
293934,
293936,
293937,
},
["Generic Dummy Aura 3"] = {
144313,
},
["Wasserfürstfliegen"] = {
144314,
},
["Lange Reichweite"] = {
144325,
144326,
144332,
},
["Abprallen"] = {
144327,
144356,
144375,
258906,
272542,
391649,
1257924,
1258409,
1297849,
1299854,
1299855,
},
["Eisengrab"] = {
144328,
144329,
144334,
},
["Eisengefängnis"] = {
144330,
144331,
},
["Materieveredelungsstrahl"] = {
144335,
},
["Stolz"] = {
144343,
166361,
173488,
305539,
340186,
340384,
340880,
342333,
},
["Summon Sunreaver Onslaught Rep"] = {
144345,
},
["Clear Quest (Sunreaver Onslaught I)"] = {
144346,
},
["Summon Kirin Tor Rep"] = {
144347,
},
["Clear Quest (Kirin tor Offensive I)"] = {
144348,
},
["Taucherhelm beschwören"] = {
144349,
147196,
},
["Across the Dunes: Summon Intro"] = {
144350,
},
["Mal der Arroganz"] = {
144351,
429241,
429252,
436461,
1234382,
1234383,
1234384,
1234385,
1234386,
},
["Verletzter Stolz"] = {
144358,
},
["Gabe der Titanen"] = {
144359,
144363,
146594,
146595,
307528,
313698,
472270,
},
["Tod des Bierlementars (Bier)"] = {
144361,
144368,
147371,
},
["Macht der Titanen"] = {
144364,
202612,
406120,
},
["Letztes Wort"] = {
144370,
199683,
199816,
215776,
263716,
319286,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
404406,
},
["Lava beschwören"] = {
144374,
144376,
144377,
145402,
145404,
145405,
},
["Spöttische Explosion"] = {
144379,
},
["Selbstbestätigung"] = {
144380,
},
["Lavaverbrennungen"] = {
144383,
145403,
},
["Kranichschwingen"] = {
144385,
},
["Crane Wings Starting Knockback"] = {
144387,
},
["Felsen zerstören"] = {
144388,
},
["Publikumsliebling!"] = {
144389,
},
["Felsbrecherhammer"] = {
144393,
177407,
304934,
},
["Create Crane Feather Area Trigger"] = {
144395,
},
["Rachsüchtige Schläge"] = {
144396,
144397,
144437,
145584,
},
["Bananenfächer"] = {
144398,
},
["Wachsender Stolz"] = {
144400,
145818,
323548,
323549,
324659,
333423,
},
["Mächtiges Schmettern"] = {
144401,
183457,
184424,
188147,
195172,
202328,
202339,
202340,
202343,
229611,
257336,
277648,
296748,
360244,
424086,
452545,
1215741,
1307116,
},
["Test Damage"] = {
144402,
},
["Basic Tank: Silver"] = {
144412,
},
["Basic Tank: Gold"] = {
144413,
},
["Basic Tank: Endless"] = {
144414,
},
["Basic Tank: Bronze"] = {
144415,
},
["Klebriger Saft"] = {
144424,
211496,
},
["Terokks Erbe"] = {
144425,
},
["Szenario: Turnier der Erhabenen"] = {
144432,
},
["Dislokationsriss"] = {
144434,
144469,
144589,
144594,
144666,
144667,
},
["Item - Warrior T16 DPS 2P Bonus"] = {
144436,
},
["Kolossale Wut"] = {
144438,
},
["Item - Warrior T16 DPS 4P Bonus"] = {
144441,
},
["Blasenmohn"] = {
144443,
147444,
273309,
273335,
391444,
411163,
},
["Combo Strike Override 1"] = {
144446,
},
["Combo Strike Override 2"] = {
144447,
},
["Talon Storm"] = {
144453,
144454,
},
["Geisterwinde"] = {
144455,
190842,
190843,
190845,
190850,
191822,
191844,
210880,
251070,
251071,
251113,
251114,
255533,
279705,
279706,
},
["Flight of Arak"] = {
144457,
},
["Streulaser"] = {
144458,
144460,
},
["Laserbrand"] = {
144459,
291365,
},
["[DND] Shadowy Ghost Visual"] = {
144465,
180343,
203036,
},
["Rüstung entzünden"] = {
144467,
},
["Inspirierender Gesang"] = {
144468,
426651,
},
["Flammende Hymne"] = {
144471,
144472,
426653,
},
["Flamme der Hoffnung"] = {
144473,
144474,
144475,
296794,
362702,
365823,
365872,
426958,
429604,
429633,
436975,
},
["Siegeskugel erschaffen"] = {
144478,
144490,
144491,
145241,
145242,
145243,
146716,
},
["Realitätsriss"] = {
144482,
207042,
207114,
207116,
207129,
207133,
207134,
207135,
308995,
311830,
315765,
315766,
426131,
426133,
426136,
1291303,
1291423,
},
["Seismische Aktivität"] = {
144483,
144484,
144557,
},
["Schockimpuls"] = {
144485,
149296,
292270,
292279,
453848,
453852,
},
["Typ aufdecken"] = {
144486,
},
["Explosiver Teer"] = {
144492,
144496,
144497,
144498,
144525,
146191,
},
["Flammende Nova"] = {
144493,
144494,
192003,
436897,
436899,
436964,
},
["Waghalsige Verteidigung"] = {
144499,
144500,
335582,
},
["[DND] Wolf Boss Visual"] = {
144501,
},
["Item - Warrior T16 Protection 4P Bonus"] = {
144502,
},
["Item - Warrior T16 Protection 2P Bonus"] = {
144503,
},
["Manifestierte Hoffnungslosigkeit"] = {
144504,
},
["Schreckliches Heulen"] = {
144506,
144564,
412402,
},
["Verderbnisschlag"] = {
144507,
144654,
203646,
394803,
},
["Instakill Vehicle"] = {
144508,
},
["Turmexplosion"] = {
144510,
1223179,
},
["Monkey Guru - Costume"] = {
144511,
},
["Rückwärtsstoß"] = {
144512,
},
["Anhaltende Verderbnis"] = {
144514,
311261,
},
["Teleport To East  Door"] = {
144518,
},
["Lähmender Biss"] = {
144519,
186410,
186647,
257478,
259880,
384575,
384577,
384579,
},
["Schadensklasse"] = {
144521,
},
["Jadefeueratem"] = {
144530,
218035,
296782,
396907,
},
["Jadefeuerblitz"] = {
144532,
144541,
144545,
147454,
},
["Jadefeuerwand"] = {
144533,
144539,
},
["Jadefeuersbrunst"] = {
144537,
144538,
},
["Schattenbucht"] = {
144549,
},
["Verderbtes Gefängnis"] = {
144550,
144552,
144559,
144574,
144615,
144636,
144683,
144684,
},
["Schildwache"] = {
144551,
385438,
389539,
450369,
450387,
1253599,
1277684,
},
["Appearance - Horde Tank"] = {
144560,
},
["Appearance - Horde Melee"] = {
144561,
},
["Appearance - Horde Caster"] = {
144562,
},
["Einkerkern"] = {
144563,
202614,
202619,
217832,
221527,
255945,
255949,
255951,
255955,
255957,
255958,
332544,
361879,
386745,
386754,
386761,
386787,
405218,
408944,
1217930,
1233620,
1233622,
1233633,
1234091,
1234119,
1234319,
1234547,
},
["Wildfeuermagus"] = {
144565,
},
["Item - Paladin T16 Protection 4P Bonus"] = {
144566,
},
["Flammenbolzen"] = {
144571,
144572,
},
["Laserskalpell"] = {
144573,
144575,
144576,
144918,
145190,
148824,
148825,
},
["Teleport To North Door"] = {
144577,
},
["Teleport To West Door"] = {
144578,
},
["Mondfangs Tränen"] = {
144579,
144702,
},
["Item - Paladin T16 Protection 2P Bonus"] = {
144580,
},
["Segen der Wächter"] = {
144581,
},
["Kettenheilung der Ahnen"] = {
144583,
},
["Zorn der Ahnen"] = {
144585,
269976,
1250190,
},
["Item - Paladin T16 Retribution 2P Bonus"] = {
144586,
},
["Krieger des Lichts"] = {
144587,
210341,
1273089,
},
["Mondfangs Fluch"] = {
144590,
},
["Den Wind reiten"] = {
144591,
},
["Fliegender Superirwisch"] = {
144592,
},
["Item - Paladin T16 Retribution 4P Bonus"] = {
144593,
},
["Riesenstampfer"] = {
144596,
388844,
388857,
469303,
1214690,
},
["Riesenfuß"] = {
144597,
},
["Obsidiankäfig"] = {
144598,
144603,
144620,
144621,
},
["Wehenlauf"] = {
144599,
},
["test spell"] = {
144600,
},
["test spell 2"] = {
144601,
},
["Rudelruf"] = {
144602,
144604,
154975,
155668,
162942,
198615,
256488,
272189,
356386,
356387,
356388,
395265,
395288,
},
["Drift Aura"] = {
144605,
},
["Ausdauer des Ochsen"] = {
144606,
144607,
1242197,
},
["Heftiges Beben"] = {
144611,
144612,
168940,
195801,
195827,
195828,
195832,
268702,
268704,
279736,
407107,
407108,
407110,
},
["Item - Paladin T16 Holy 4P Bonus"] = {
144613,
},
["Eisernen Stern aufladen"] = {
144616,
},
["HMC Dummy Effect Periodic Aura B"] = {
144617,
},
["HMC Dummy Effect Periodic Aura C"] = {
144618,
},
["Gunst der Könige"] = {
144622,
},
["Versunkener Schatz der Ho-zen"] = {
144623,
},
["Unerschütterlicher Glaube"] = {
144624,
},
["Item - Paladin T16 Holy 2P Bonus"] = {
144625,
},
["Titanischer Hieb"] = {
144628,
223130,
394876,
400461,
},
["Jadeflammenpuffer"] = {
144630,
},
["Knisternder Blitz"] = {
144633,
144634,
144635,
191213,
284106,
284112,
284117,
288205,
},
["Item - Hunter T16 2P Bonus"] = {
144637,
},
["Geisterhafter Prankenhieb"] = {
144638,
144652,
189150,
444333,
},
["Item - Hunter T16 4P Bonus"] = {
144641,
},
["Chibeschuss"] = {
144642,
144643,
144644,
},
["Kollision mit dem eisernen Stern"] = {
144645,
144650,
144653,
148299,
149468,
},
["Shockwave Missile Visual"] = {
144647,
146155,
},
["Sprengstoffexperte"] = {
144648,
378937,
},
["Verderbnis schleudern"] = {
144649,
},
["Eisernen Stern durchbohren"] = {
144655,
},
["Battle Pet - Chaos"] = {
144665,
144902,
},
["Panzerschock"] = {
144669,
274355,
274356,
274357,
1252931,
},
["Brutale Verbundenheit"] = {
144670,
145737,
},
["Item - Hunter T16 BM 4P Player Driver"] = {
144671,
},
["Kriechermine"] = {
144673,
144705,
470542,
470543,
},
["Obsidianmauer"] = {
144675,
},
["Ordos Cosmetic State"] = {
144682,
},
["Uralte Flamme"] = {
144691,
144695,
144699,
295365,
295367,
295369,
295372,
295381,
299348,
299350,
303380,
369990,
375583,
},
["Feuerpfütze"] = {
144692,
144693,
144694,
155325,
},
["Ewige Pein"] = {
144696,
144697,
208598,
390268,
},
["Fangzähne des Mondes"] = {
144700,
},
["Blick nach innen"] = {
144717,
144724,
144725,
144726,
144727,
146826,
146827,
146828,
146829,
146830,
146831,
146832,
146833,
146834,
146835,
146836,
146837,
},
["Detonationssequenz"] = {
144718,
144732,
144753,
144754,
144755,
157867,
157884,
},
["Essenz der Verderbnis"] = {
144733,
148452,
205294,
205297,
205298,
},
["Chronofunke"] = {
144734,
144779,
144840,
},
["Punktestand im Endlosmodus"] = {
144735,
},
["Manifestation der Verderbnis"] = {
144739,
},
["Verderbter Riss"] = {
144741,
144742,
144982,
144984,
287417,
},
["Mächtige Entweihung"] = {
144749,
144816,
145829,
},
["Item - Druid T16 Balance 4P Bonus"] = {
144756,
},
["Alle Widerstandsarten erhöht 05"] = {
144757,
},
["Entweihte Waffe"] = {
144760,
145880,
},
["Mondflausch"] = {
144761,
},
["Entweiht"] = {
144762,
144817,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Kriecherminenexplosion"] = {
144766,
},
["Item - Druid T16 Balance 2P Bonus"] = {
144767,
},
["[DND] Moon Moon Jump"] = {
144769,
144830,
},
["Dummy to Fin Longpaw"] = {
144775,
},
["Manifestation Spawn"] = {
144778,
},
["Temporale Dysplasie"] = {
144780,
},
["Geisterhafte Rune"] = {
144783,
144806,
},
["Selbstreflexion"] = {
144784,
144788,
144800,
243159,
},
["Mondfangpelz"] = {
144787,
},
["Gedämpfte Explosion"] = {
144791,
},
["Explodierender eiserner Stern"] = {
144798,
177438,
280095,
},
["Donnerspeer"] = {
144805,
144807,
144811,
144812,
144987,
144988,
169232,
},
["Fiesblüte beschwören"] = {
144810,
},
["Mächtige entweihte Waffe"] = {
144818,
},
["Macht des Alten Gottes"] = {
144819,
144820,
},
["Been Clicked"] = {
144834,
},
["Item - Druid T16 Feral 4P Bonus"] = {
144841,
},
["Phase Two Transform"] = {
144842,
},
["Titanische Verderbnis"] = {
144848,
},
["Prüfung der Gelassenheit"] = {
144849,
},
["Prüfung des Vertrauens"] = {
144850,
146712,
},
["Prüfung der Zuversicht"] = {
144851,
},
["Transition Visual"] = {
144852,
145222,
146756,
146845,
},
["Letztes Geschenk"] = {
144854,
357122,
},
["Item - Druid T16 Feral 2P Bonus"] = {
144864,
},
["Reich von Y'Shaarj betreten"] = {
144866,
144867,
144868,
144870,
144878,
147266,
},
["Item - Druid T16 Restoration 2P Bonus"] = {
144869,
},
["Weiser Heiler"] = {
144871,
},
["Item - Druid T16 Restoration 4P Bonus"] = {
144875,
},
["Item - Druid T16 Guardian 2P Bonus"] = {
144879,
},
["Ranzige Bierflut"] = {
144882,
146590,
},
["Item - Druid T16 Guardian 4P Bonus"] = {
144887,
},
["Ursocs Zähigkeit"] = {
144888,
},
["Qilenwächter"] = {
144889,
435115,
},
["Bug 365757 Fired!"] = {
144890,
},
["Bug 365757 Jump"] = {
144891,
},
["Teleport To South Door"] = {
144895,
},
["Item - Death Knight T16 DPS 2P Bonus"] = {
144899,
},
["Fury Prison"] = {
144900,
},
["Item - Death Knight T16 DPS 4P Bonus"] = {
144907,
},
["Item - Death Knight T16 DPS 4P Bonus (Hidden)"] = {
144909,
},
["Platzender Stolz"] = {
144910,
144911,
329652,
329655,
329662,
},
["Teerexplosion"] = {
144919,
271624,
},
["Y'Shaarjs Schutz"] = {
144920,
144945,
},
["Fleisch härten"] = {
144922,
145218,
},
["Irdener Splitter"] = {
144923,
},
["Bolas"] = {
144932,
144935,
158722,
167097,
167098,
215286,
215287,
253493,
253494,
},
["Item - Death Knight T16 Blood 2P Bonus"] = {
144934,
},
["Energie absorbieren"] = {
144946,
207448,
207459,
211692,
},
["Wachsende Macht"] = {
144947,
146999,
},
["Knochenwall"] = {
144948,
145719,
},
["Item - Death Knight T16 Blood 4P Bonus"] = {
144950,
},
["Todesbringer"] = {
144953,
1302277,
},
["Reich von Y'Shaarj"] = {
144954,
144958,
145647,
},
["Ambient FX"] = {
144955,
},
["Herunterspringen"] = {
144956,
145231,
161346,
},
["Nudelsuppe"] = {
144957,
146440,
149020,
149026,
},
["Nudelsuppe Deluxe"] = {
144959,
},
["Nudelsuppe \"Pandarenschatz\""] = {
144960,
146442,
},
["Item - Shaman T16 Enhancement 2P Bonus"] = {
144962,
},
["Brennender Hitzeatem"] = {
144963,
},
["Fluss der Elemente"] = {
144964,
},
["Burning Heat Breath Effect"] = {
144965,
},
["Item - Shaman T16 Enhancement 4P Bonus"] = {
144966,
},
["Lava Lash Highlight (DND)"] = {
144967,
},
["Biting Frost Breath Effect"] = {
144968,
},
["Nahkämpferin"] = {
144975,
},
["Zauberwirker"] = {
144977,
225958,
},
["Tiefgreifende Verderbnis"] = {
144979,
},
["Große Verderbnis"] = {
144980,
},
["Wirbelnde Verderbnis"] = {
144985,
144989,
145036,
},
["Glyph Boss Credit"] = {
144990,
144991,
144992,
},
["Whirling Corruption Additional Missile"] = {
144994,
},
["Beißender Frostatem"] = {
144995,
},
["Item - Shaman T16 Elemental 2P Bonus"] = {
144998,
},
["Elementare Entladung"] = {
144999,
},
["Item - Shaman T16 Elemental 4P Bonus"] = {
145003,
},
["Item - Monk T16 Windwalker 2P Bonus"] = {
145004,
},
["Verderbnis entfesseln"] = {
145005,
145006,
145007,
145768,
145769,
306656,
306661,
306678,
306679,
429487,
429521,
},
["Combobrecherenergie"] = {
145008,
},
["Schicksalsrevision"] = {
145009,
145010,
145014,
145015,
},
["Ogertrophäe"] = {
145011,
145013,
},
["Ogerinspiration"] = {
145012,
145018,
145021,
},
["Item - Monk T16 Windwalker 4P Bonus"] = {
145022,
},
["Mächtige wirbelnde Verderbnis"] = {
145023,
145033,
145037,
145833,
},
["Xuens Fokus"] = {
145024,
252768,
},
["Greifhaken"] = {
145027,
145329,
158615,
158616,
158618,
158666,
164957,
167769,
172908,
173953,
176010,
176011,
182468,
183304,
183327,
195457,
201669,
218234,
218235,
218236,
218240,
218241,
219378,
219379,
219381,
219383,
219384,
219385,
219386,
219387,
219389,
219390,
227180,
230148,
230149,
251627,
268431,
278401,
286595,
286596,
286605,
286613,
286615,
286621,
286622,
286623,
286624,
286625,
291506,
292714,
292717,
292718,
292720,
292721,
292722,
295024,
308846,
308847,
308848,
308849,
311764,
311765,
313061,
313062,
313063,
319600,
319672,
321037,
324239,
324240,
324247,
324295,
324301,
324314,
324315,
324335,
324351,
333850,
335208,
335210,
347315,
347316,
347317,
347318,
347320,
347323,
347324,
347325,
347326,
347333,
347338,
347340,
347341,
347343,
347344,
347345,
347385,
347386,
347387,
347388,
347389,
347390,
347391,
347393,
347394,
347395,
352421,
352423,
352424,
404206,
404213,
404217,
404241,
406258,
406840,
406863,
407116,
408009,
408744,
412025,
413679,
413684,
413688,
413689,
413944,
414430,
414431,
414449,
431348,
439630,
441186,
441189,
441191,
441192,
441748,
458196,
458201,
458246,
459343,
464410,
470109,
474539,
1227011,
1241672,
1247581,
1259932,
},
["Kniender Heckenschütze"] = {
145028,
},
["Rewind Fate Visual"] = {
145031,
},
["Feign Death, Sha Victim, Untrackable"] = {
145034,
146331,
146348,
},
["Nudelwagenbausatz"] = {
145038,
149108,
},
["Aufstiegskette"] = {
145040,
151038,
},
["Schimärenritt"] = {
145041,
145042,
},
["Stählende Verderbnis"] = {
145043,
147564,
149536,
},
["Item - Monk T16 Brewmaster 2P Bonus"] = {
145049,
},
["Schutz des Niuzao"] = {
145051,
},
["Verzehrender Stolz"] = {
145053,
},
["Item - Monk T16 Brewmaster 4P Bonus"] = {
145055,
},
["Reinigende Heilung"] = {
145056,
},
["Nudelwagenbausatz Deluxe"] = {
145061,
149110,
},
["Nudelwagenbausatz \"Pandarenschatz\""] = {
145062,
149113,
},
["Nudelwagen"] = {
145063,
145166,
146931,
146933,
146936,
},
["Y'Shaarjs Berührung"] = {
145065,
145071,
145096,
145163,
145599,
149524,
},
["Portalhüterin Hasabel"] = {
145069,
},
["Item - Warlock T16 2P Bonus"] = {
145072,
},
["Verbleibende Verderbnis"] = {
145073,
145074,
},
["Mächtiger Griff"] = {
145082,
},
["Nudelwagen Deluxe"] = {
145083,
145169,
146934,
146937,
},
["Nudelwagen \"Pandarenschatz\""] = {
145084,
145196,
146935,
146938,
},
["Feuriger Zorn"] = {
145085,
146043,
183854,
},
["Basic Healer: Silver"] = {
145087,
},
["Basic Healer: Gold"] = {
145088,
},
["Basic Healer: Endless"] = {
145089,
},
["Basic Healer: Bronze"] = {
145090,
},
["Item - Warlock T16 4P Bonus"] = {
145091,
},
["Reaktives Gift"] = {
145092,
145093,
145094,
145095,
},
["Blitztanz"] = {
145101,
145102,
145104,
145105,
},
["Yseras Gabe"] = {
145108,
145109,
145110,
452978,
},
["Amalgam"] = {
145118,
331767,
331863,
},
["Verstärkung rufen!"] = {
145119,
},
["Infusion"] = {
145120,
147882,
147883,
147884,
193619,
204879,
235271,
241007,
272104,
319481,
320467,
323924,
344528,
355992,
358242,
367963,
368182,
369043,
387618,
387619,
454691,
1264047,
1298243,
},
["Ungezügelte Verderbnis"] = {
145126,
145128,
145194,
145679,
},
["Kill Credit: Goren Wave"] = {
145130,
},
["Chronometeor"] = {
145131,
},
["Mondfang"] = {
145133,
213630,
213645,
},
["Messerblatt"] = {
145137,
275782,
1304559,
1304560,
1304561,
1304840,
1323029,
1323030,
1323031,
1323032,
},
["Verderbnis entziehen"] = {
145139,
145140,
145143,
145144,
145145,
145149,
155226,
244056,
244578,
},
["Späher"] = {
145148,
168430,
400562,
},
["Draka Exposition 1"] = {
145150,
},
["Blutkrallen"] = {
145152,
319439,
},
["Traum des Cenarius"] = {
145153,
145162,
158497,
158501,
158504,
372119,
372152,
372523,
},
["Elektromagnetische Barriere"] = {
145154,
146663,
},
["Dunkle Erstattung"] = {
145159,
},
["Hunter's Mark Chest Test"] = {
145160,
},
["Funkenmeister"] = {
145164,
},
["Ember Master Hidden Cooldown"] = {
145165,
},
["Großer Nudelwagenbausatz"] = {
145167,
},
["Lavalisk State"] = {
145168,
},
["Großer Nudelwagenbausatz Deluxe"] = {
145170,
},
["Y'Shaarjs mächtige Berührung"] = {
145171,
145175,
145710,
145832,
},
["Ogerhieb"] = {
145173,
145181,
},
["Item - Priest T16 Shadow 2P Bonus"] = {
145174,
},
["Item - Priest T16 Shadow 4P Bonus"] = {
145179,
},
["Mächtige Schatten"] = {
145180,
},
["Riesentöterspeer"] = {
145182,
145184,
145186,
145187,
145189,
},
["Fesselnde Verzweiflung"] = {
145183,
145207,
},
["Item - Rogue T16 2P Bonus"] = {
145185,
},
["Stille Klingen"] = {
145193,
},
["Mächtige fesselnde Verzweiflung"] = {
145195,
145831,
149252,
},
["Großer Nudelwagenbausatz \"Pandarenschatz\""] = {
145197,
},
["Illusionärer Schwarmsänger"] = {
145198,
},
["Explosive Verzweiflung"] = {
145199,
145213,
},
["Illusionärer Aqualyth"] = {
145204,
},
["Item - Rogue T16 4P Bonus"] = {
145210,
},
["Forger Aura"] = {
145220,
},
["Verbotene Magie"] = {
145230,
145240,
},
["Flaggenträger des Drachenmals"] = {
145232,
},
["Throw Axe At Heart"] = {
145235,
},
["Flaggenträger der Kor'kron"] = {
145239,
},
["Phase Three Transform"] = {
145246,
145598,
},
["Toxikologie"] = {
145249,
},
["Item - Mage T16 2P Bonus"] = {
145251,
},
["Tiefe Magie"] = {
145252,
},
["Aspekt von Mondfang"] = {
145255,
},
["Item - Mage T16 4P Bonus"] = {
145257,
},
["Illusionärer Tunnelgräber"] = {
145258,
},
["Untergraben"] = {
145260,
1305390,
1305393,
1313472,
},
["Flammender Adept"] = {
145261,
},
["Ceature XForm"] = {
145265,
},
["Scene - Giantland Corpses"] = {
145268,
},
["Aufwärmzeit"] = {
145269,
},
["Create Conveyor Trigger"] = {
145272,
},
["Ausgeburt des Zweifels"] = {
145275,
149347,
},
["Ausgeburt der Verzweiflung"] = {
145276,
},
["Geschmolzener Hammer"] = {
145277,
145287,
},
["Windhose"] = {
145286,
145817,
165820,
167561,
252934,
285151,
304361,
304363,
304365,
304367,
304368,
381911,
433252,
433253,
433256,
433263,
433264,
433265,
435257,
435258,
435259,
435260,
435261,
435262,
},
["Materiewirbel"] = {
145288,
145369,
145393,
},
["Zeitfeld: Tempo"] = {
145293,
},
["Kugel des Lichts"] = {
145299,
145345,
145705,
149008,
321296,
},
["Gewürzte Pomfruchtscheiben"] = {
145305,
},
["Item - Priest T16 Healer 2P Bonus"] = {
145306,
},
["Gewürzte Blütensuppe"] = {
145307,
},
["Mangoeis"] = {
145308,
},
["Bauernschmaus"] = {
145309,
},
["Gefüllte Mjampignons"] = {
145310,
},
["Flauschiges Seidenfederomlett"] = {
145311,
},
["Frostfeuergefängnis zerschmettern"] = {
145313,
},
["Wall of Ice"] = {
145314,
},
["Chronalis beschwören"] = {
145316,
},
["Bronzewelpe"] = {
145319,
},
["Razor Hill - 5.4 - Shaman Heal Trigger"] = {
145321,
145326,
},
["Drakas Totem"] = {
145322,
},
["Devotion"] = {
145327,
},
["Frommer Heiler"] = {
145330,
},
["Schwacher Wille"] = {
145331,
148440,
},
["Bräu sammeln"] = {
145333,
},
["Item - Priest T16 Healer 4P Bonus"] = {
145334,
},
["Absolution"] = {
145336,
170866,
210569,
212056,
235437,
235440,
235443,
235449,
345103,
345202,
},
["Shoot Magic Ritual Stuff"] = {
145338,
145339,
},
["Gabe von Exurotus"] = {
145342,
146091,
},
["Mit Rota Gerbefell sprechen"] = {
145343,
},
["Headcount: Summon Frostwolf Grunt Conversation Bunny"] = {
145348,
},
["Magnetisches Lasso"] = {
145351,
145358,
},
["Trägt Schneeball"] = {
145359,
},
["Permanent Feign Death (Stun, Untrackable, Uninteractible, Immune)"] = {
145362,
},
["Permanent Feign Death (Stun, Untrackable, Immune)"] = {
145363,
165097,
169093,
},
["Razor Hill - 5.4 - Attack Training Dummy"] = {
145364,
},
["Draka Exposition 2"] = {
145368,
},
["Razor Hill - 5.4 - Attack Archery Dummy"] = {
145372,
},
["Entschlossener Wille"] = {
145374,
},
["Zorngefängnis"] = {
145376,
161613,
161624,
161627,
161647,
},
["Aufbrausendes Wasser"] = {
145377,
},
["Item - Shaman T16 Restoration 2P Bonus"] = {
145378,
},
["Natürliche Barriere"] = {
145379,
},
["Item - Shaman T16 Restoration 4P Bonus"] = {
145380,
},
["Item - Shaman T16 Restoration 4P Cosmetic"] = {
145384,
},
["Geistwandlerchampion"] = {
145385,
},
["Pale Capture Quest Credit"] = {
145387,
},
["Zeitanomalie"] = {
145389,
150690,
150691,
161039,
161044,
161053,
161056,
198156,
210805,
373861,
373862,
377826,
383243,
395552,
395555,
407552,
407569,
407570,
407572,
407602,
407617,
410608,
},
["Item - Shaman T16 Restoration 4P Summon Dummy Cast"] = {
145390,
},
["Item - Shaman T16 Restoration 4P Heal Trigger"] = {
145394,
},
["Iron March Light Visual"] = {
145395,
},
["Item - Shaman T16 Restoration 4P Heal Target Dummy"] = {
145399,
},
["Flinky rufen"] = {
145412,
},
["Ruf der Nebel"] = {
145430,
},
["Item - Monk T16 Mistweaver 2P Bonus"] = {
145439,
},
["Yu'lons Barriere"] = {
145441,
},
["Magische Rüstung"] = {
145442,
164309,
183079,
},
["Item - Monk T16 Mistweaver 4P Bonus"] = {
145449,
},
["Nebelwoge"] = {
145450,
149112,
216074,
},
["Automated Shredder Death Notify"] = {
145453,
},
["Ahura beschwören"] = {
145454,
145463,
145473,
},
["Maluuf beschwören"] = {
145455,
145464,
},
["Hogo beschwören"] = {
145456,
145465,
145474,
145476,
145478,
},
["Mogurune der Kraft"] = {
145458,
145460,
145461,
255475,
255476,
},
["Akama beschwören"] = {
145466,
145475,
145477,
148873,
164798,
165089,
222822,
},
["Auf Plattform"] = {
145480,
},
["Elementargefängnis"] = {
145482,
},
["Draka und Drek'Thar sind in der Nähe"] = {
145491,
},
["The Ascent - Clean up"] = {
145492,
},
["Kill Credit: Draka"] = {
145498,
},
["Into the Boneslag: Summon Lokra"] = {
145501,
},
["Kill Credit: Exurotus"] = {
145502,
},
["Into the Boneslag: Summon Asha"] = {
145503,
},
["Drek'Thars Ritual"] = {
145504,
},
["Fury of Frostfire - Clean up"] = {
145505,
172696,
},
["Carrying Drek'thar's Totem"] = {
145506,
},
["Fury of Frostfire - Anvillix Clean-Up"] = {
145507,
},
["Würgen der Kor'kron"] = {
145509,
145510,
145511,
},
["Schwindende Verderbnis"] = {
145516,
145517,
},
["Uralter Felsen"] = {
145521,
},
["Animierter Stoß"] = {
145523,
250490,
1238293,
},
["Geringes Portal"] = {
145524,
145531,
149564,
},
["Bestechung"] = {
145553,
294389,
294393,
},
["Cosmetic - Burning Hanging Warlock"] = {
145567,
},
["Cindermaw Quest Credit"] = {
145577,
},
["Warmgelaufen!"] = {
145580,
},
["Feuerpartikelinfusion"] = {
145582,
},
["Brennende Knöchel"] = {
145583,
},
["Feuertod - Goren"] = {
145586,
145587,
},
["Sha-Wolke"] = {
145590,
145591,
227623,
},
["Flaming Goren Death - Kill Credit"] = {
145596,
},
["Goblin Cosmetic"] = {
145597,
},
["Goblin Cosmetic (Dead)"] = {
145600,
},
["5.4 - Cosmetic - Healing Tide Totem Aura"] = {
145601,
},
["Prophezeiung der Scherbenwelt"] = {
145607,
},
["Lavaspritzer"] = {
145618,
152809,
163111,
163112,
353713,
375397,
392217,
392225,
},
["Goblin befreien"] = {
145623,
},
["Verderbniskette"] = {
145631,
145653,
},
["Quarantäne betreten"] = {
145633,
},
["Brennende Lava"] = {
145636,
145673,
353247,
384449,
},
["Magmaschwung"] = {
145642,
155961,
464379,
470165,
},
["Mächtigen Dämonen kontrollieren"] = {
145646,
},
["Kobraschuss"] = {
145654,
193455,
213829,
262838,
284223,
291363,
300646,
300647,
425649,
427406,
},
["Geteilte Qual"] = {
145655,
},
["Gamon Cosmetic State"] = {
145662,
},
["Gamon Chain 1"] = {
145669,
},
["Gamon Chain 2"] = {
145670,
},
["Ketten aufschließen"] = {
145671,
179852,
},
["Draka's Earth Elemental Totem"] = {
145678,
},
["10 Prozent Gesundheit"] = {
145683,
285069,
1298115,
},
["Prophetic Nova"] = {
145686,
},
["Magmaausstoß"] = {
145693,
145695,
398461,
398462,
398463,
},
["Xu-Fu, Nachwuchs von Xuen"] = {
145696,
},
["Chi-Chi, Küken von Chi-Ji"] = {
145697,
},
["Yu'la, Junges von Yu'lon"] = {
145698,
},
["Zao, Kalb von Niuzao"] = {
145699,
},
["Draka Exposition 3"] = {
145703,
},
["Wehende Bombe"] = {
145712,
145714,
145715,
145716,
145717,
145718,
},
["Überladenes Laserfeuer"] = {
145721,
},
["Glyphe 'Engel'"] = {
145722,
145724,
148275,
},
["Meet Us at Starfall Outpost: Quest Accept Client-Side Scene"] = {
145723,
},
["Rolle der Auferstehung"] = {
145728,
442201,
},
["Totem des Widerstands"] = {
145729,
145730,
145732,
},
["Eisige Angst"] = {
145733,
145735,
},
["Item - Hunter T16 BM 4P Pet Driver"] = {
145738,
},
["Stachelmine"] = {
145740,
146682,
154267,
},
["Sklavenketten"] = {
145744,
148616,
},
["Launch Task: Thunderlord Armbands"] = {
145745,
},
["Into the Boneslag: Summon Gana"] = {
145749,
},
["Into the Boneslag: Summon Makar"] = {
145750,
},
["Permanent Feign Death (No Anim)"] = {
145751,
},
["Stachelminendetonation"] = {
145752,
145770,
145772,
148506,
148664,
154269,
},
["Abgerichteten Knochenhäuter beschwören"] = {
145753,
},
["Diebe der Flamme"] = {
145755,
},
["Land of Giants - Clean up"] = {
145756,
},
["Vorhutkette"] = {
145761,
146306,
},
["Vorhutstoß"] = {
145764,
},
["Vorhutsturm"] = {
145767,
145771,
},
["Sicherheitsvorkehrungen der Quarantäne"] = {
145773,
145776,
145779,
},
["Irdene Barriere"] = {
145778,
158708,
171647,
365214,
},
["Stolperkette"] = {
145788,
145837,
},
["Draka ist in der Nähe"] = {
145792,
325522,
326106,
},
["Soul Shards of Summoning: Event to Cordana Aura Spacer"] = {
145795,
},
["Companion Clean Up"] = {
145797,
},
["Orgrock beschwören"] = {
145798,
},
["Garroshs Energie"] = {
145801,
},
["Iron March Client Scene"] = {
145811,
},
["Cancel Client Scene"] = {
145819,
204665,
},
["Bernhülle"] = {
145828,
312243,
},
["Schmiederhieb"] = {
145854,
149873,
},
["Leerenrissstatus"] = {
145856,
},
["Cordana Teufelsang"] = {
145859,
},
["Defensivsystem GB-11010 - Armageddon-Klasse"] = {
145864,
},
["Stake Visual"] = {
145878,
},
["Gesammeltes Bräu"] = {
145881,
},
["Benudelt"] = {
145883,
},
["Nudeln"] = {
145884,
147143,
147144,
},
["Schüsseln"] = {
145885,
145886,
},
["Kochende Brühe"] = {
145887,
145888,
},
["Übermut"] = {
145891,
145893,
145894,
145895,
145897,
361992,
},
["Leerenkreatur beschwören"] = {
145901,
},
["Gezackte Raserei"] = {
145907,
145908,
},
["Immerseus Bonus"] = {
145909,
},
["Fallen Protectors Bonus"] = {
145910,
},
["Norushen Bonus"] = {
145911,
},
["Sha of Pride Bonus"] = {
145912,
},
["Galakras Bonus"] = {
145913,
},
["Iron Juggernaut Bonus"] = {
145914,
},
["Dark Shaman Bonus"] = {
145915,
},
["General Nazgrim Bonus"] = {
145916,
},
["Malkorok Bonus"] = {
145917,
},
["Siegecrafter Blackfuse Bonus"] = {
145918,
},
["Spoils of Pandaria Bonus"] = {
145919,
},
["Thok the Bloodthirsty Bonus"] = {
145920,
},
["Klaxxi Paragons Bonus"] = {
145921,
},
["Garrosh Hellscream Bonus"] = {
145922,
},
["Immerseus Bonus Loot"] = {
145923,
163435,
},
["Fallen Protectors Bonus Loot"] = {
145924,
163533,
},
["Norushen Bonus Loot"] = {
145925,
165021,
},
["Sha of Pride Bonus Loot"] = {
145926,
165037,
},
["Galakras Bonus Loot"] = {
145927,
165038,
},
["Iron Juggernaut Bonus Loot"] = {
145928,
165041,
},
["Dark Shaman Bonus Loot"] = {
145929,
165043,
},
["General Nazgrim Bonus Loot"] = {
145930,
165044,
},
["Malkorok Bonus Loot"] = {
145931,
165045,
},
["Siegecrafter Blackfuse Bonus Loot"] = {
145932,
165048,
},
["Spoils of Pandaria Bonus Loot"] = {
145933,
165046,
},
["Thok the Bloodthirsty Bonus Loot"] = {
145934,
165047,
},
["Klaxxi Paragons Bonus Loot"] = {
145935,
165049,
},
["Garrosh Hellscream Bonus Loot"] = {
145936,
165050,
},
["Wut des Schädelspalters"] = {
145937,
},
["Primitiver Axthieb"] = {
145938,
},
["Wachsender Übermut"] = {
145940,
},
["Arroganz"] = {
145941,
234113,
234115,
234317,
},
["Eitelkeit"] = {
145942,
},
["Schlachtbund"] = {
145943,
},
["Sha-Hieb"] = {
145944,
},
["Shadowy Ghost Cosmetic Spawn Spell"] = {
145945,
176005,
176006,
},
["Giantstalker - Clean up"] = {
145947,
},
["Frostwolfleichname verbrennen"] = {
145949,
146516,
},
["Garrosh Hellscream Push Loot 2"] = {
145952,
},
["Garrosh Hellscream Push Loot 2.1"] = {
145954,
},
["Bereitschaft"] = {
145955,
146019,
146025,
389865,
422985,
422987,
},
["Garrosh Hellscream Push Loot 2.2"] = {
145956,
},
["Jump Charge 5 Yards in Front of Target"] = {
145970,
},
["Jump Charge 5 Yards in Front of/Away from Target"] = {
145972,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 1 - 10p Spawn"] = {
145973,
},
["Door Channel"] = {
145979,
},
["Jump Charge 5 Yards Away from Target"] = {
145980,
},
["Dunkler Furor"] = {
145995,
243111,
243113,
243114,
314309,
},
["Kraft des Steines"] = {
145998,
},
["Zersetzen"] = {
145999,
241549,
243387,
307472,
307478,
313032,
313038,
368161,
1226272,
},
["Fernglas"] = {
146005,
172660,
},
["BRENNT"] = {
146006,
},
["Spawn Dead"] = {
146007,
},
["Bevorstehender Übermut"] = {
146009,
},
["Cosmetic - Chains (Above Base -> Left Hand, Thinner, Straight)"] = {
146013,
},
["Cosmetic - Chains (Above Base -> Right Hand, Thinner, Straight)"] = {
146014,
},
["Verhängnisfeuerball"] = {
146018,
},
["Ketten zerreißen"] = {
146026,
149340,
183352,
192495,
201375,
222017,
360047,
363186,
},
["Geschmolzene Kugel"] = {
146028,
147073,
147160,
257641,
284184,
463811,
},
["Kunst der Schmieder"] = {
146030,
},
["Die Bombe"] = {
146033,
},
["Letzter Ruhmesglanz"] = {
146038,
146039,
},
["Erweiterter Verstand"] = {
146046,
1243557,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Catching His Eye: Summon Cordana Felsong at Starfall Outpost"] = {
146048,
},
["Blutschrei"] = {
146058,
},
["Mehrfachschlag"] = {
146059,
146176,
146177,
146178,
},
["Hybrisamalgam beschwören"] = {
146062,
146084,
146086,
146087,
146088,
},
["Klinge der hundert Schritte"] = {
146068,
146081,
},
["Hierher!"] = {
146078,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 2 - 10p Spawn"] = {
146079,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
146080,
},
["Hemets Schlaraffenland: Hemets Stuhl & Einfaches Animationskit"] = {
146082,
},
["Kill Credit - Shadowmoon Valley - Kill Wolfkill - JP3"] = {
146085,
},
["Launch Quest Prune the Podlings"] = {
146090,
},
["Overcharged Visual"] = {
146092,
},
["Fragment - Cosmetic Toss Spell"] = {
146093,
},
["Stab des resonierenden Wassers"] = {
146098,
146099,
146582,
146679,
},
["Magnetischer Stampfer"] = {
146107,
},
["Die erste Axt"] = {
146108,
},
["Catching His Eye: Cordana Felsong at Crossroads Area Trigger Client-Side Scene"] = {
146109,
},
["Essenz von Exurotus beschwören"] = {
146112,
},
["After Them!: Summon Lokra"] = {
146114,
},
["Summon Essence of Exurotus - Missile"] = {
146115,
},
["Magnetic Crush Visual"] = {
146123,
},
["Selbstzweifel"] = {
146124,
},
["Catching His Eye: Cordana Felsong at Cave Entrance Area Trigger Client-Side Scene"] = {
146129,
},
["Cosmetic - Fel Fire Channeling Omni"] = {
146130,
},
["Kralle der kochenden Wut"] = {
146141,
146142,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Grenade Launcher"] = {
146151,
},
["Blattlingkristall"] = {
146156,
146212,
},
["Teufelsverflucht"] = {
146161,
146164,
147629,
},
["Umbralsturm"] = {
146163,
146167,
146170,
},
["Catching His Eye: Event to Khadgar Aura Spacer"] = {
146165,
},
["Den Zorn entfesseln"] = {
146168,
},
["Zerfetzt"] = {
146179,
},
["Stürmischer Kranichtritt"] = {
146180,
146182,
146185,
},
["Launch Task: Lighting the Way"] = {
146181,
},
["Zorn der Dunkelspeere"] = {
146184,
},
["Bestienstolz"] = {
146187,
},
["Eminenz"] = {
146189,
146190,
216255,
228729,
353584,
},
["Ominous Portents: Vial of Moonwater Blocking Aura"] = {
146192,
},
["Ausdauer Niuzaos"] = {
146193,
148010,
148958,
},
["Rausch von Xuen"] = {
146194,
146195,
147891,
148957,
149276,
452117,
452130,
452137,
},
["Shrouding Stones: Shrouding Stone Knockback on Open"] = {
146196,
},
["Essenz von Yu'lon"] = {
146197,
146198,
148008,
148954,
440835,
440836,
},
["Geist von Chi-Ji"] = {
146199,
146200,
148009,
148956,
},
["Poisonous Bunny"] = {
146201,
},
["War Beast Killed"] = {
146203,
},
["Yu'lons Biss"] = {
146218,
},
["Item - Spells Proc Crit"] = {
146219,
},
["Launch Quest Collect Karabor Axes"] = {
146224,
},
["Launch Quest Collect Karabor Weapons - JP3"] = {
146229,
},
["Launch Quest Deadly Bunnies"] = {
146231,
},
["Catching His Eye: Captured All-Seeing Eye's Chains"] = {
146234,
},
["Gürtel erschaffen"] = {
146236,
146259,
146268,
146276,
168682,
168705,
168718,
168731,
168744,
168757,
181719,
185216,
187906,
187918,
187926,
187934,
240417,
242854,
252887,
254631,
254632,
254633,
254778,
294412,
400676,
421766,
1270702,
},
["Stiefel erschaffen"] = {
146237,
146260,
146269,
146277,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
252884,
254624,
254625,
254626,
254780,
294416,
400678,
421756,
454310,
1270713,
},
["Brustrüstung erschaffen"] = {
146238,
146261,
146270,
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
289093,
289094,
289095,
289145,
289146,
289147,
400668,
421761,
424326,
454408,
},
["Handschuhe erschaffen"] = {
146239,
146263,
146271,
146279,
168115,
168686,
168709,
168722,
168735,
168748,
168761,
181724,
185212,
187902,
187914,
187922,
187930,
240422,
242858,
252889,
254634,
254635,
254636,
254777,
294406,
400682,
421758,
1270712,
},
["Helm erschaffen"] = {
146240,
146264,
146272,
146280,
168685,
168708,
168721,
168734,
168747,
168760,
181725,
185213,
187903,
187915,
187923,
187931,
240414,
242859,
252895,
254646,
254648,
254649,
254783,
289097,
289098,
289099,
289148,
289150,
289151,
400665,
421763,
1270711,
},
["Gamaschen erschaffen"] = {
146241,
146265,
146273,
146281,
400671,
421764,
1270708,
},
["Schultern erschaffen"] = {
146242,
146266,
146274,
146282,
168683,
168706,
168719,
168732,
168745,
168758,
181731,
185215,
187905,
187917,
187925,
187933,
189834,
240416,
242863,
252893,
254637,
254638,
254639,
254773,
289027,
289090,
289092,
289142,
289143,
289144,
454412,
},
["Armschienen erschaffen"] = {
146243,
146267,
146275,
146283,
168084,
168712,
168725,
168738,
168751,
168764,
181721,
185205,
187899,
187911,
187919,
187927,
240411,
240433,
242842,
252890,
254617,
254622,
254623,
254776,
294418,
400674,
421760,
1270716,
},
["Ring erschaffen"] = {
146244,
168103,
168681,
168704,
168717,
168730,
168743,
168756,
181730,
185217,
187907,
240418,
242862,
243301,
252883,
254781,
400686,
421773,
1270706,
},
["Empörung"] = {
146245,
253385,
261777,
},
["Umhang erschaffen"] = {
146246,
168679,
168702,
168715,
168728,
168741,
168754,
181723,
185219,
187909,
240420,
242857,
252892,
254774,
294408,
400684,
421753,
1270714,
},
["Überladenener Raketentod"] = {
146248,
},
["Blütenpfad"] = {
146253,
146255,
146256,
146257,
},
["Moving Target: Summon Lokra"] = {
146258,
},
["Roben erschaffen"] = {
146278,
230490,
},
["Giftpollen"] = {
146284,
170901,
},
["Grausamkeit"] = {
146285,
335070,
392931,
},
["Item - Proc Critical Strike"] = {
146286,
177071,
},
["Moving Target: Summon Makar"] = {
146287,
},
["Moving Target: Summon Asha"] = {
146288,
},
["Massenparalyse"] = {
146289,
},
["Ätzende Pollen"] = {
146290,
146291,
426390,
},
["Grausam"] = {
146293,
},
["Himmlische Schnelligkeit"] = {
146296,
1264337,
},
["Shrouding Stones: Shrouding Stone Destroyed - Northern"] = {
146297,
},
["Shrouding Stones: Shrouding Stone Destroyed - Central"] = {
146301,
},
["Cosmetic - Moonbeam Blue State"] = {
146302,
},
["Fel Captive: Cancel Evl'ii Maintain Summon Aura"] = {
146303,
},
["Ominous Portents: Summon Vehicle"] = {
146304,
},
["Cosmetic - Moonbeam Blue State (scale x0.5)"] = {
146305,
},
["Gewandt"] = {
146308,
},
["Ruhelose Beweglichkeit"] = {
146310,
},
["Himmlischer Meister"] = {
146312,
},
["Titanische Wiederherstellung"] = {
146314,
},
["Gerechter Krieg"] = {
146319,
},
["Innere Einkehr"] = {
146323,
},
["Laserskalpellziel"] = {
146325,
},
["Einschläfernde Pollen"] = {
146328,
},
["Void Creature Summon Periodic Visual Effect"] = {
146334,
146336,
146337,
},
["Lähmende Pollen"] = {
146335,
},
["Hypnotisierende Pollen"] = {
146340,
},
["Supererhitzte Kriechermine"] = {
146342,
},
["Verteidigungsmanöver"] = {
146344,
},
["Getreide fangen"] = {
146349,
},
["Halluzinogene Pollen"] = {
146350,
146353,
},
["Leerenwaffe"] = {
146351,
},
["Trägt Getreide"] = {
146357,
147336,
147337,
147338,
147339,
},
["Shadowmoon Valley - Karabor Temple - Orc Looter - JP3"] = {
146363,
},
["Deathdealer Turret Visual"] = {
146371,
},
["Laser Targetting"] = {
146372,
},
["Todesbote"] = {
146373,
146374,
146375,
146376,
146377,
200846,
437122,
440422,
440447,
441511,
},
["Deathdealer Turret Control Periodic"] = {
146378,
},
["Summon Deactivated Deathdealer Turret"] = {
146381,
},
["Dämonenverhör"] = {
146382,
188048,
189730,
},
["5.4 - Cooking - Noodle Cart - Lin Chao-Wei - Spawn Spell"] = {
146383,
},
["Zeitlose Nahrung"] = {
146385,
146426,
146492,
146493,
},
["Emote State - Bow"] = {
146388,
},
["Taktiker"] = {
146395,
184783,
199854,
},
["Kunden bedienen"] = {
146396,
147457,
},
["Legendäres Finale"] = {
146397,
146816,
},
["Sitzplatz auswählen"] = {
146398,
},
["Platz frei"] = {
146399,
},
["Spiel vorbereiten"] = {
146403,
},
["Sitzplatz erstellen"] = {
146405,
},
["Desintegration"] = {
146406,
166002,
229151,
229153,
229933,
250443,
285060,
352833,
356995,
362355,
362357,
366738,
366739,
369093,
369503,
369694,
369787,
369819,
369841,
369842,
376852,
377214,
387189,
405391,
405392,
405413,
405423,
405457,
424128,
430825,
1236949,
1239288,
1251649,
1264151,
1264159,
1264196,
},
["Geiferzahn beschwören"] = {
146407,
},
["Elekkwalze"] = {
146410,
},
["Thunderfall: Summon Lokra Guardian"] = {
146412,
},
["Thunderfall: Lokra Guardian"] = {
146413,
},
["Katastoß"] = {
146415,
146416,
},
["Summon Activated Deathdealer Turret"] = {
146418,
},
["Phiole voll Mondwasser"] = {
146419,
},
["Schriften von Elune"] = {
146420,
},
["Nudelsuppe kochen"] = {
146421,
442972,
442973,
},
["Drachennestnudelsuppe kochen"] = {
146422,
442974,
442975,
},
["Nudelsuppe \"Pandarenschatz\" kochen"] = {
146423,
442976,
442977,
},
["Nudelstand"] = {
146424,
},
["Mit der Arbeit beginnen"] = {
146425,
147574,
},
["Furorions Essenz"] = {
146428,
},
["Battle Pet - Spectral"] = {
146429,
},
["Anstellen"] = {
146434,
},
["Ominous Portents: Moon Water Stacks"] = {
146435,
},
["Ominous Portents: Scripture Activator"] = {
146439,
},
["Drachennestnudelsuppe"] = {
146441,
},
["Drill-hand Visual"] = {
146447,
173111,
},
["Wartet auf Essen"] = {
146448,
147408,
},
["Suppe abliefern"] = {
146449,
1235478,
1236295,
1240516,
1240518,
},
["Resonierender Bern"] = {
146452,
146454,
146455,
146499,
146502,
},
["Bohransturm"] = {
146456,
146459,
146460,
146461,
},
["Schlange löschen"] = {
146467,
},
["Ominous Portents: Master Aura"] = {
146468,
},
["Bohrsturm"] = {
146469,
146470,
146476,
146479,
},
["Isst Nudelsuppe"] = {
146472,
},
["Isst Drachennestnudelsuppe"] = {
146473,
},
["Isst Nudelsuppe \"Pandarenschatz\""] = {
146474,
},
["Dunkle Aszendenz"] = {
146480,
},
["Kluftschock"] = {
146481,
},
["Ominous Portents: Scripture 1"] = {
146482,
},
["Ominous Portents: Scripture 2"] = {
146483,
},
["Ominous Portents: Scripture 3-4"] = {
146484,
},
["Ominous Portents: Summon the All-Seeing Eye"] = {
146485,
},
["Launch Quest Kill the Icewind Ogres (JP3)"] = {
146486,
},
["Belagerungstor"] = {
146487,
},
["Schwelende Sporen"] = {
146494,
},
["Geisterzauberschutz"] = {
146495,
146496,
147279,
},
["Ungeduldig"] = {
146497,
422415,
422417,
422430,
422432,
},
["Bernwuchs"] = {
146501,
},
["Vernichtung"] = {
146503,
146504,
201427,
201428,
207620,
207625,
207630,
207631,
209140,
214672,
227518,
235597,
241763,
243035,
244294,
244758,
244761,
244762,
244790,
244795,
244799,
245807,
245808,
245809,
245810,
245811,
245812,
245813,
246657,
246659,
246661,
246664,
246667,
246670,
246968,
246969,
246971,
247413,
247572,
247599,
248925,
248926,
248930,
248931,
250394,
252740,
252741,
252742,
252743,
252744,
252745,
252746,
254012,
272146,
272324,
272325,
272326,
272336,
272338,
272368,
272491,
278150,
278151,
304348,
306982,
307403,
307421,
309774,
310224,
365743,
432807,
432812,
432814,
432818,
432828,
454735,
1232651,
},
["Steht an"] = {
146506,
147401,
},
["Rückkehr aus der Finsternis"] = {
146510,
244676,
},
["Punktestand"] = {
146514,
146515,
245363,
253689,
376285,
},
["Kundenauswahl aufheben"] = {
146519,
},
["Gerichte abräumen"] = {
146521,
},
["Teufelssputum"] = {
146523,
198446,
198499,
198501,
198502,
},
["Karabor Preparation Client Scene"] = {
146524,
},
["Ominous Portents: Scripture 5"] = {
146525,
},
["Verdauungsstörung"] = {
146526,
200913,
200914,
200958,
260793,
315215,
},
["Nudelzeit"] = {
146528,
},
["Vivisektion"] = {
146534,
},
["Auslöschender Stoß"] = {
146537,
},
["Dunkler Einfluss"] = {
146543,
},
["Thrall Chain 01"] = {
146544,
},
["Thrall Chain 02"] = {
146545,
},
["Moon Phase: Dark"] = {
146546,
},
["Moon Phase: Light"] = {
146547,
},
["Mondphase"] = {
146548,
146549,
},
["Thrall Chain 03"] = {
146551,
},
["Thrall Chain 04"] = {
146552,
},
["Thrall Chain 05"] = {
146553,
},
["Thrall Chain 06"] = {
146554,
},
["Trommeln des Zorns"] = {
146555,
146613,
},
["Frostige Gedanken"] = {
146557,
},
["Cloak Transformation Spell 01"] = {
146560,
},
["Rocket Pack Visual"] = {
146561,
},
["Cloak Transformation Spell 02"] = {
146562,
},
["Cloak Transformation Spell 03"] = {
146563,
},
["Cloak Transformation Spell 04"] = {
146564,
},
["Cloak Transformation Spell 05"] = {
146565,
},
["Cloak Transformation Spell 06"] = {
146566,
},
["Blattlingklinge"] = {
146567,
},
["Reverse Cast 1 Damage"] = {
146568,
146569,
158906,
},
["Heranwinken"] = {
146570,
146575,
146664,
148944,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Kor'kron Cosmetic (Dead)"] = {
146587,
},
["Dietrich"] = {
146589,
148153,
},
["Leerenkugel"] = {
146591,
152852,
152853,
152854,
152855,
154081,
170657,
170660,
216455,
216479,
250955,
264902,
264904,
264908,
273467,
273502,
275685,
305524,
314202,
314296,
434950,
448138,
1220602,
1236783,
1236786,
1236787,
1252428,
},
["Leerengleve"] = {
146593,
},
["Schattenfeger"] = {
146598,
403528,
403781,
403833,
403846,
407699,
},
["Leerenklinge"] = {
146601,
455195,
1241285,
1245412,
1245414,
},
["Leerenhieb"] = {
146602,
146603,
165674,
165677,
458090,
1229037,
},
["Leckes Weizenbier"] = {
146604,
},
["Bogenstoß"] = {
146607,
146609,
146612,
146637,
206051,
389082,
389097,
390597,
},
["Catching His Eye: Quest Abandon"] = {
146608,
},
["Leerendolche"] = {
146610,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Boshafter Kriegssäbler der Kaldorei"] = {
146615,
},
["Boshaftes Skelettschlachtross"] = {
146622,
},
["Essence of Wrathion (Aura)"] = {
146624,
},
["Leerenstachel"] = {
146626,
146627,
147113,
373279,
383896,
396895,
420495,
1246215,
},
["Leerengeist beschwören"] = {
146630,
309544,
},
["Leerengeist verstärken"] = {
146632,
},
["Schattentanz"] = {
146636,
169629,
169630,
185313,
185422,
394029,
394929,
},
["Hergestelltes Hartnäckigkeitsmedaillon des bösartigen Gladiators"] = {
146638,
},
["Shadowmoonwell: Moonwell State Visual"] = {
146647,
},
["Glyphe 'Skelett'"] = {
146652,
148266,
},
["Cosmetic - Chains to Draenor Wolf (Above Base -> Below Chest Blood Front)"] = {
146658,
},
["Glyphe 'Verdampfen'"] = {
146662,
148271,
},
["Magmatotem"] = {
146666,
147090,
178061,
178063,
1246820,
},
["Leerentotem"] = {
146667,
146668,
146669,
146670,
147000,
170651,
170653,
170654,
170655,
170656,
170659,
176274,
},
["Void Totem Passive"] = {
146671,
},
["Kron'mar: Karg Torturer Dies"] = {
146678,
},
["Stachelmine werfen"] = {
146681,
},
["Laser Gun Targetting"] = {
146683,
146684,
},
["Szenario neu starten"] = {
146685,
},
["Fly-by"] = {
146687,
146693,
146694,
146698,
146699,
146700,
146702,
},
["Vorbeiflugangriff"] = {
146689,
},
["Instabiler Funken"] = {
146696,
146803,
146820,
146824,
},
["Bodenlose Grube"] = {
146701,
146703,
146705,
146793,
},
["Einschüchterndes Lachen"] = {
146707,
},
["Leerengeschoss"] = {
146713,
146714,
153296,
153297,
165792,
165793,
275584,
282395,
282398,
282403,
282405,
282407,
282409,
282413,
282416,
282417,
282418,
282419,
285408,
285409,
285410,
285411,
285412,
285413,
285414,
285415,
285416,
285417,
285418,
292962,
292965,
293967,
293968,
293969,
307268,
418318,
418350,
1242161,
1242387,
1251754,
1258838,
1260207,
},
["Lokras Axtwurf"] = {
146723,
154411,
},
["Cosmetic - Arcane Force Shield (Yellow 5x)"] = {
146724,
},
["Kron'mar: Force-Cast Karg Torturer Dies"] = {
146730,
},
["Monument Visual"] = {
146731,
},
["Kriegsbanner"] = {
146735,
146736,
147176,
147328,
159964,
236320,
236321,
236435,
236437,
236438,
236439,
270477,
},
["Void Wolf Aura"] = {
146737,
},
["Kopfschuss!"] = {
146743,
},
["Im Fadenkreuz"] = {
146745,
},
["Monument Clean Up"] = {
146746,
},
["Thunderfall: Summon Karg Rescued Actor"] = {
146749,
},
["Elektrischer Impuls"] = {
146759,
154335,
154345,
},
["Thunderfall: Summon Karg Guardian"] = {
146766,
},
["Ruf des Zermalmers"] = {
146769,
146775,
146778,
146780,
},
["Thunderfall: Karg Guardian"] = {
146777,
},
["Schädelspalter"] = {
146797,
146848,
260643,
345315,
398749,
427040,
447261,
447268,
462686,
},
["Thunderfall: Torash Objective Complete"] = {
146800,
},
["Permanent Feign Death -Wolf Carry- JP3"] = {
146811,
},
["A Curse Upon the Woods: Cosmetic Tentacles for Cursed Wolf"] = {
146813,
},
["Aura des Stolzes"] = {
146817,
146818,
},
["Blitzfunke"] = {
146821,
470092,
},
["Cursed Wolf: On Death or Combat Return"] = {
146838,
},
["Ogre holding Wolf ( JP3)"] = {
146841,
},
["Zerschmetterndes Spalten"] = {
146849,
},
["Kron'mar: Dead w/ Throwing Axe"] = {
146851,
},
["Kron'mar: See Karg Torturer Dead"] = {
146858,
},
["Blutiger Schlag"] = {
146863,
147262,
147263,
147264,
147265,
184382,
465213,
},
["Schattengang"] = {
146864,
150470,
171126,
232060,
259632,
},
["Schattenangriff"] = {
146868,
146872,
},
["Cosmetic - Shrink 99% - Until Cancelled - Always Allow - DND"] = {
146870,
},
["Thunderfall: Summon Nerok Guardian"] = {
146871,
},
["Thunderfall: Nerok Guardian"] = {
146873,
},
["Mehl umstoßen"] = {
146886,
},
["Jungtier"] = {
146887,
},
["Kunchongjungtier herbeirufen"] = {
146890,
},
["Hungrigen Kunchong herbeirufen"] = {
146891,
},
["Soul Shards of Summoning: Light Beam"] = {
146894,
},
["Mehlexplosion"] = {
146895,
},
["Zerschmetterndes Brüllen"] = {
146897,
147204,
},
["Adam's Ribbon Bug"] = {
146900,
},
["Giftbenetzte Klingen"] = {
146902,
},
["Teleskop"] = {
146903,
146909,
146910,
146911,
146912,
146913,
147230,
147381,
262636,
},
["Void Wolf Death Aura"] = {
146907,
},
["Ganz ruhig"] = {
146908,
},
["Cosmetic - Chains v2 (Base --> Special 1)"] = {
146914,
},
["Gul'dans Seelenfalle"] = {
146915,
},
["See Celestials at Tree"] = {
146917,
},
["Gewürzprise"] = {
146918,
146919,
147146,
147152,
},
["Spawn"] = {
146920,
157767,
158131,
227298,
237834,
272000,
272048,
272943,
273011,
274184,
276853,
281864,
281865,
319739,
336565,
336589,
343544,
343545,
345664,
350613,
350662,
350663,
350664,
350666,
350668,
350669,
350670,
351347,
351610,
351616,
369511,
462125,
1232899,
1237370,
1237821,
1237982,
1238820,
1238823,
1253944,
1302034,
1302070,
1302806,
1302866,
1303329,
1303508,
1303510,
1303514,
1303515,
1303516,
1303517,
1303518,
1303522,
1303525,
1304622,
1304686,
1304692,
1304730,
1304732,
1306003,
1307027,
1308124,
1308382,
1308612,
1310144,
1311166,
1311567,
1311652,
1311708,
1311784,
1311960,
1312231,
1312246,
1312352,
1312473,
1312480,
1312739,
1312744,
1312751,
1312847,
1315086,
1315735,
1316325,
1317672,
1317691,
1317698,
1317700,
1317706,
1317710,
1318223,
1318224,
1318828,
1318925,
1319338,
1319471,
1319494,
1319495,
1319496,
1319574,
1319599,
1319696,
1319698,
1319699,
1319795,
1319798,
1319799,
1319800,
1319801,
1319802,
1319808,
1320893,
1320985,
1320986,
1320987,
1321109,
1321110,
1321111,
1321533,
1321534,
1321536,
1321537,
1321538,
1321539,
1323712,
1323713,
1323714,
1323715,
1323716,
1323717,
1323718,
1323719,
1323720,
1323721,
1323722,
1323723,
1323724,
1323725,
1323905,
1323906,
},
["Beschleunigter ausgeglichener Trilliumbarren"] = {
146921,
},
["Beschleunigter gehärteter prächtiger Balg"] = {
146923,
},
["Beschleunigter himmlischer Stoff"] = {
146925,
},
["Echo von Y'Shaarj"] = {
146926,
},
["Bücherstapel"] = {
146928,
},
["Elixier der ausdauernden Weisheit"] = {
146929,
146939,
},
["Ranziger Schaum"] = {
146940,
148584,
148585,
148586,
},
["Frostfire Ridge - Grimfrost Garrison - Wounded Ogre - JP3"] = {
146942,
},
["Schleimerzeuger"] = {
146944,
146949,
147141,
147166,
302536,
},
["Widerruf des Lichts"] = {
146956,
},
["Glyphe 'Säule des Lichts'"] = {
146959,
148064,
148274,
},
["Phase Three De-Transform"] = {
146966,
146967,
147608,
147893,
148806,
},
["Phase 3 De-Transform Missile"] = {
146972,
},
["Glyphe 'Waffenmeister'"] = {
146974,
148292,
},
["Säureschauer"] = {
146975,
146977,
146978,
146979,
310385,
325782,
330647,
1227495,
1307485,
1307496,
1307497,
1307500,
1307503,
1307504,
1307506,
1307507,
},
["Glyphe 'Unbändiger Elementar'"] = {
146976,
148270,
},
["Echo of Y'Shaarj: Clean Up"] = {
146980,
},
["Die Getreuen der Klaxxi"] = {
146983,
},
["Garroshs Reich betreten"] = {
146984,
146985,
},
["Phase Four Transform"] = {
146987,
},
["Instakill Ooze"] = {
146990,
},
["Flammen von Galakrond"] = {
146991,
146992,
147029,
147068,
148778,
},
["Gezacktes Spalten"] = {
146995,
236975,
445492,
},
["Frostfire Ridge - Grimfrost Garrison- JP3 Summon Dead Orc - JP3"] = {
146997,
},
["Cosmetic - Chains v2 (Base --> Breath)"] = {
146998,
},
["Gul'var Chain Victim: Fel Chain to Right Foot"] = {
147001,
},
["Gul'dans Seelenfalle herstellen"] = {
147002,
},
["Cave-in: Summon Treasure"] = {
147005,
},
["Forging the Soul Trap: Forging Gul'dan's Soul Trap 02"] = {
147006,
},
["Cave-in: Summon Spelurk"] = {
147008,
},
["Wut manifestieren"] = {
147011,
},
["Manifestation der Wut"] = {
147013,
147035,
},
["Cave-in: Summon Canh Silentsky"] = {
147016,
},
["Canhs Schatz"] = {
147020,
},
["Rauschendes Wasser"] = {
147023,
147185,
147213,
149164,
197228,
219914,
219915,
415158,
431623,
},
["Raketensturm"] = {
147026,
147027,
147030,
147031,
},
["Blattexplosion"] = {
147037,
},
["Berserkerbrand"] = {
147038,
147588,
},
["Pulsierende Flammen"] = {
147042,
147043,
370410,
437965,
},
["Zarhym beschwören"] = {
147044,
},
["Dunkle Kommunion"] = {
147045,
153153,
153164,
200805,
200809,
211722,
211723,
213971,
326794,
326802,
326806,
326822,
326832,
356021,
1263416,
},
["Instabilen eisernen Stern abfeuern"] = {
147047,
},
["Krater des eisernen Sterns"] = {
147048,
},
["Eisernen Stern abfeuern"] = {
147053,
172349,
},
["Singender Kristall"] = {
147055,
},
["Glyphe 'Inspirierte Hymnen'"] = {
147065,
147072,
148278,
},
["Rauschende Ströme"] = {
147074,
},
["Ooze Killing Trigger"] = {
147077,
},
["General Trigger 2"] = {
147081,
258228,
259315,
262846,
275070,
298283,
316926,
},
["Geringe Sha-Rückstände"] = {
147083,
},
["Gewaltige Waffe"] = {
147085,
147086,
},
["Leerenschock"] = {
147089,
165702,
1246862,
},
["Lebendiges Lehmgeschoss"] = {
147092,
149170,
},
["Start Siege Engineer Wing Intro"] = {
147094,
148571,
},
["Überkopfschlag"] = {
147095,
148240,
155299,
155300,
155301,
158631,
173190,
175765,
266998,
304202,
337714,
369751,
376472,
1248475,
},
["Magmageschoss"] = {
147097,
147101,
151386,
151387,
},
["Centrifuge NYI"] = {
147098,
147099,
},
["Bodenteiler"] = {
147103,
174769,
},
["Steinblitz"] = {
147104,
149368,
149369,
151018,
151019,
164592,
166585,
169730,
186269,
209910,
213516,
219091,
300439,
308875,
316836,
360569,
369399,
411958,
412285,
416254,
416256,
416257,
416258,
429422,
1253037,
},
["Kaiserlicher Befehl"] = {
147106,
},
["Die Dunkelheit erhebt sich"] = {
147108,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["Flasche brechen"] = {
147111,
},
["Steinschildtrümmer"] = {
147112,
},
["Brechende Flasche"] = {
147114,
},
["Prügelei"] = {
147117,
177102,
401573,
},
["Urtümlicher Kampfrausch"] = {
147118,
173526,
174561,
},
["Ansehen"] = {
147119,
},
["Bombardement herbeirufen"] = {
147120,
},
["Ping Bottle"] = {
147121,
},
["Klein Bling"] = {
147124,
},
["Sylene beschwören"] = {
147128,
},
["Dread Ship Cosmetic"] = {
147137,
},
["Launch Quest Free the Frostwolves (JP3)"] = {
147142,
},
["Kette zerbrechen"] = {
147145,
},
["Instabiler eiserner Stern"] = {
147148,
147173,
147177,
147179,
},
["Furorions Schrei"] = {
147149,
},
["Shadowmoon Glider Blaster Test"] = {
147150,
147151,
},
["Geringe geläuterte Überreste"] = {
147155,
},
["Hungrig wie ein Wolf"] = {
147159,
},
["Health Watcher"] = {
147163,
},
["Warum kämpfen wir?"] = {
147165,
},
["See Wrathion Tantrum"] = {
147168,
},
["Brandende Wellen"] = {
147169,
186540,
186543,
228853,
228869,
302622,
302623,
417365,
455102,
455133,
455155,
1253090,
},
["Durchdringendes Lied"] = {
147170,
},
["Verspielter Wasserschwall"] = {
147171,
},
["The Tree of New Seasons"] = {
147172,
},
["Tainted Wolf in Gul'var: Chains"] = {
147174,
},
["Teleport Player to Tree"] = {
147175,
},
["Swirl Zone N"] = {
147178,
},
["5.4 Cooking - Noodle Cart - Noodle Time - Stand Spawn"] = {
147180,
},
["Swirl Zone NE"] = {
147181,
},
["Swirl Zone NW"] = {
147182,
},
["Wirbelzone"] = {
147184,
},
["Verderbnisriss"] = {
147186,
147199,
147205,
147210,
147211,
},
["Luftschiff anfordern"] = {
147187,
},
["Swirl Zone SE"] = {
147189,
},
["Swirl Zone SW"] = {
147191,
},
["Nudelzeit - Intro"] = {
147197,
},
["Cosmetic - Shadow Fissure (3x)"] = {
147212,
},
["Safe Passage: Summon Archmage Khadgar Outside Throm'var"] = {
147219,
},
["What Must Be Done: Play Burial Scene"] = {
147222,
},
["Buch der Zeitalter"] = {
147226,
},
["Weisheit der Zeitalter"] = {
147227,
147228,
243877,
441167,
},
["Enable Unit Frame"] = {
147233,
177629,
177630,
177631,
},
["Bösartige Explosion"] = {
147235,
},
["Bösartige Energie"] = {
147236,
},
["Wolkenschlag"] = {
147277,
},
["Helm der Familie Wolkenschlag"] = {
147278,
},
["Zeitverlorene Weisheit"] = {
147280,
},
["Niuzaos Ausdauer"] = {
147281,
440832,
440838,
},
["Yu'lons Weisheit"] = {
147282,
},
["Chi-Jis Hoffnung"] = {
147283,
},
["Xuens Stärke"] = {
147284,
},
["Ordos' Brandopfer"] = {
147285,
},
["Herausforderung"] = {
147286,
244594,
283789,
459803,
},
["Flüchtiger Bernklumpen"] = {
147287,
147292,
},
["Riesige Giftzähne"] = {
147288,
147291,
},
["Riesiger Giftzahn"] = {
147289,
147290,
167429,
},
["Vergehender Atem beschwören"] = {
147295,
147296,
},
["Wastes Rockworm: Submerge Aura"] = {
147298,
},
["Comsetic - Attack Unarmed w/Breath Blood Impact"] = {
147299,
},
["Garrosh Finale - Horde"] = {
147301,
147314,
147329,
149978,
},
["Garrosh Finale - Alliance"] = {
147302,
147331,
147332,
149979,
},
["test - hw"] = {
147303,
},
["Windfeder"] = {
147306,
148521,
},
["Heilender Gesang"] = {
147309,
},
["Lavaschuss"] = {
147311,
},
["Strip See Invis - TONG"] = {
147315,
},
["Letzter Ruhmesglanz - Explosion"] = {
147316,
149332,
},
["In einem Turm"] = {
147317,
},
["Ping Tong"] = {
147318,
},
["Zermürbende Angst"] = {
147319,
147320,
147324,
147325,
147326,
147327,
257930,
},
["Auswahlkasten"] = {
147330,
},
["Cosmetic - Green Cat Mark State"] = {
147334,
},
["Wütender Schwall"] = {
147335,
},
["Ultimative Verzweiflung"] = {
147341,
147342,
},
["Last der Ewigkeit"] = {
147343,
},
["Ranziger Bierregen"] = {
147346,
147347,
147348,
},
["Verderbtes Wasser"] = {
147351,
},
["Zeitlose Beweglichkeit"] = {
147355,
},
["Ping Tong 02"] = {
147356,
},
["Zeitlose Intelligenz"] = {
147357,
},
["Glyphenverwandlung des Wasserelementars"] = {
147358,
},
["Zeitlose Stärke"] = {
147359,
},
["Tablett umstoßen"] = {
147360,
},
["Zeitlose Ausdauer"] = {
147361,
},
["Reverse Mirror Image Aura"] = {
147366,
},
["Eisenpelz"] = {
147368,
},
["Cosmetic - Tiger Cloak"] = {
147375,
},
["Cosmetic - Crane Cloak"] = {
147376,
},
["Cosmetic - Dragon Cloak"] = {
147377,
},
["Cosmetic - Ox Cloak"] = {
147378,
},
["Kollabierender Riss"] = {
147388,
210688,
210750,
235885,
235889,
235890,
235907,
306987,
},
["The Sleeper Has Awakened: Ground Rumble Controller"] = {
147397,
},
["The Sleeper Has Awakened: Ground Rumble Effect"] = {
147399,
},
["Happen"] = {
147400,
161711,
},
["Elixier der wandernden Geister"] = {
147402,
147403,
147405,
147406,
147407,
147409,
147410,
147411,
147412,
},
["Herrlichkeit der Naaru"] = {
147414,
147428,
147432,
147443,
147491,
147504,
149805,
},
["Eins mit der Natur"] = {
147420,
1238648,
},
["Brandopfer"] = {
147422,
},
["Create Class Helm"] = {
147433,
147434,
147435,
},
["Eye Need That: Ogzor's Soul Ribbons"] = {
147436,
},
["Blut von Y'Shaarj"] = {
147437,
147554,
},
["Blasenzerstörer"] = {
147445,
400864,
400878,
400887,
400889,
},
["Geisterfeuerblitz"] = {
147446,
},
["Unheilsstoß"] = {
147447,
},
["Geisterfeuerschlag"] = {
147448,
},
["Der Zahn der Zeit"] = {
147453,
},
["The Crumble Bundle - Clean-Up"] = {
147455,
},
["Jadeflammenschlag"] = {
147456,
},
["Stop the Flow: Summoning Circle Explosion"] = {
147460,
},
["Desecration of the Dead: Summon Fel Wolf Visual"] = {
147461,
},
["Stop the Flow: Summoning Circle Soul Ribbons Effect"] = {
147462,
},
["Aggro Radius Marker"] = {
147466,
},
["Shrouding Stones: Shrouding Stone Destroyed - Southern"] = {
147474,
},
["Tau des ewigen Morgens"] = {
147476,
147482,
},
["Riesentöterhieb"] = {
147477,
},
["Gul'var Chain Victim: Fel Chain to Left Hand"] = {
147480,
},
["Healing Rain Visual"] = {
147490,
383343,
383345,
},
["Geisterhafte Leere"] = {
147495,
},
["Cosmetic - Burrow Earth Brown Missile V2 State"] = {
147505,
},
["Schlachtstandarte der Frostwölfe"] = {
147507,
148884,
},
["The Sleeper Has Awakened: Cho'gall Area Trigger 2 Dummy to Cho'gall"] = {
147508,
},
["Akrobatik"] = {
147518,
363966,
364069,
},
["Magmaflut"] = {
147524,
147755,
147774,
},
["Gorenzahn"] = {
147530,
},
["Zahnstoß"] = {
147533,
1301405,
},
["Leiche teleportieren"] = {
147534,
147536,
340847,
345378,
},
["Toxin spucken"] = {
147535,
177341,
},
["Verteidiger Erryl beschwören"] = {
147548,
},
["Bindung der Erde"] = {
147549,
},
["Test Flak Cannon"] = {
147550,
},
["Von Y'Shaarj berührt"] = {
147553,
},
["Krallenhagel"] = {
147557,
147558,
147559,
147560,
219858,
219859,
317846,
317847,
454367,
454370,
1320835,
1320837,
},
["Großer Zorn"] = {
147562,
167231,
},
["Sonnenanbetung"] = {
147565,
},
["Blut von Y'Shaarj beschwören"] = {
147566,
147567,
},
["Fällender Hieb"] = {
147580,
},
["Ping Self 02"] = {
147593,
},
["Sturmkrähe"] = {
147595,
223184,
223185,
},
["Shadowmoon Intro: Rope Visual"] = {
147596,
},
["Rüstungsbehälter öffnen"] = {
147597,
148099,
148103,
148104,
},
["Beutel voll zeitloser Münzen"] = {
147598,
},
["Türsteher"] = {
147602,
243596,
244202,
},
["Versunkenen Schatz aufschließen"] = {
147604,
},
["Abrissbirne"] = {
147606,
147607,
147609,
147662,
147906,
147952,
148143,
148144,
148145,
180867,
215569,
215570,
},
["Berserkerbrand - Explosion"] = {
147611,
},
["Improvisiertes Harpunengewehr"] = {
147612,
},
["Ich will nicht laufen"] = {
147614,
147615,
},
["Mod Speed -80%"] = {
147616,
},
["Mod Damage Done 100%"] = {
147617,
},
["Gefrorene Kraft"] = {
147620,
192055,
287459,
321992,
},
["Timer Visual - 30"] = {
147621,
},
["Timer Visual - 25"] = {
147622,
},
["Timer Visual - 20"] = {
147623,
},
["Timer Visual - 16"] = {
147624,
},
["Druckplatte"] = {
147626,
147639,
193274,
197157,
},
["Gwarrr!"] = {
147628,
},
["Trophäe des Riesentöters"] = {
147630,
147750,
147751,
147753,
},
["Verfluchter Taucherhelm"] = {
147636,
},
["Ogerwutgebräu"] = {
147637,
147663,
},
["Wirbelschnitter"] = {
147642,
},
["Verfluchter Matrosenhelm"] = {
147643,
},
["Schnitter"] = {
147644,
391260,
436749,
436757,
436759,
436762,
1245040,
1245041,
1245042,
1245043,
1250845,
1250846,
1250847,
1250848,
1295754,
},
["Zerfetzender Hieb"] = {
147646,
158453,
244835,
251794,
340619,
373947,
},
["Griff von Y'Shaarj"] = {
147647,
147648,
},
["Ausweichsprung"] = {
147650,
218953,
},
["Großer Hieb"] = {
147652,
147653,
174776,
},
["Toxische Haut"] = {
147654,
},
["Schluckfroschtoxin"] = {
147655,
147656,
},
["Arkonitkristall an"] = {
147660,
},
["Gul'var Chain Victim: Fel Chain to Left Foot"] = {
147664,
},
["Cosmetic - Chains (Base to Right Foot)"] = {
147667,
},
["Vignette - Ancient Ancestor Master"] = {
147668,
},
["Vignette - Ancient Ancestor - Send Event"] = {
147670,
},
["Cosmetic - Chains (Base to Wrist)"] = {
147671,
},
["Gul'var Chain Victim: Fel Chain to Right Hand"] = {
147675,
},
["Griff der Ewigkeit"] = {
147676,
147677,
147678,
147686,
147687,
},
["All is Revealed: Play Scene"] = {
147679,
},
["Freigabehebel geschlossen"] = {
147680,
},
["Eid des Schutzes"] = {
147682,
},
["Freigabehebel offen"] = {
147692,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Left Hand)"] = {
147693,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Right Hand)"] = {
147695,
},
["Area Trigger Teleport"] = {
147700,
248409,
248410,
254052,
},
["Feuriger Ansturm"] = {
147704,
157347,
157402,
175377,
},
["Froschregen"] = {
147709,
147745,
},
["Cloak Reveal - Xuen"] = {
147710,
},
["Fluch des Giftes"] = {
147711,
},
["Schwarzflammenzorn"] = {
147717,
},
["Legendary Music 1"] = {
147718,
},
["Legendary Music 2"] = {
147719,
},
["Legendary Music 3"] = {
147721,
},
["Leibesübungen"] = {
147727,
},
["Abgetrennter Purpurschuppenkopf"] = {
147728,
},
["Test Beam 2"] = {
147729,
},
["Ball"] = {
147730,
188390,
393253,
},
["Bösartige Energieexplosion"] = {
147733,
},
["All is Revealed: Client-Side Scene Complete 01"] = {
147734,
},
["Gedächtnisstein"] = {
147737,
147738,
147742,
147743,
166944,
166950,
166958,
166960,
},
["Gebundene Macht Y'Shaarjs"] = {
147754,
},
["Cosmetic - Legendary Cloak Effect"] = {
147761,
},
["Cloak Reveal - Nuizhao"] = {
147764,
},
["Cloak Reveal - Chiji"] = {
147766,
},
["Cloak Reveal - Yulon"] = {
147768,
},
["Umhangenthüllung"] = {
147771,
},
["Break the Circle: Task Launcher"] = {
147773,
},
["Glyphe 'Sha'"] = {
147776,
148276,
},
["Zeitlose Schnellen"] = {
147782,
147802,
147806,
147809,
147920,
147936,
147937,
147938,
147939,
147940,
147941,
147942,
147944,
147945,
},
["Glyphe 'Geisterraptoren'"] = {
147783,
148281,
},
["Glyphe 'Beistand der Ahnen'"] = {
147784,
148282,
},
["Furorions Handlanger in der Taverne sehen"] = {
147793,
},
["Furorions geplünderten Hort in der Taverne sehen"] = {
147795,
},
["Dummy Trap Spell"] = {
147796,
},
["Frostiger Zustand"] = {
147801,
},
["Trübe Wolke"] = {
147805,
147807,
},
["Zeitfixiert"] = {
147813,
147841,
167413,
419132,
},
["Mündungsfeuer"] = {
147823,
147824,
147825,
147830,
},
["Stürmische Blüte"] = {
147827,
147828,
147829,
},
["Thrall angreifen"] = {
147831,
},
["Ertrinken"] = {
147834,
204773,
204774,
235866,
241362,
264427,
275922,
303200,
428171,
1295664,
1295665,
1295666,
1295667,
1295668,
},
["Burn Frostwolf Bodies (Self)"] = {
147835,
},
["Wasserschlund"] = {
147843,
147844,
},
["The Master of Disguise: Hat 1"] = {
147860,
},
["Karabor Scene - Draenei Attack Tank 01"] = {
147862,
},
["Adrenalinbombe"] = {
147868,
147871,
147876,
147877,
},
["The Master of Disguise: Hat 2"] = {
147869,
},
["The Master of Disguise: Hat 3"] = {
147870,
149364,
},
["The Master of Disguise: Hat 4"] = {
147872,
},
["The Master of Disguise: Hat 5"] = {
147873,
},
["Glühendheiß"] = {
147885,
},
["End Area Aura"] = {
147890,
},
["Garrosh angreifen"] = {
147892,
},
["Rubinblitz"] = {
147896,
},
["Die komplizierteste Bombe der Welt"] = {
147897,
147916,
},
["Glyphe 'Verschobenes Aussehen'"] = {
147898,
},
["Gegen Thrall verteidigen"] = {
147899,
},
["Raptor Transform"] = {
147908,
},
["Ancestor Visual"] = {
147943,
},
["Wrecking Ball Visual"] = {
147946,
},
["Skelett"] = {
147963,
306811,
306813,
},
["Hat die Bombe"] = {
147966,
},
["Unbändiger Elementar"] = {
147970,
},
["Vampirraserei"] = {
147977,
147978,
147980,
147981,
},
["Despawn Spirit Cat"] = {
147982,
},
["Rune der Aszendenz"] = {
147983,
},
["Merkwürdige bronzene Taschenuhr"] = {
147985,
147988,
},
["Hebel ziehen"] = {
147986,
195273,
353090,
},
["Blitzkette"] = {
147987,
158119,
158120,
165561,
293657,
293659,
452868,
452883,
452887,
1258400,
1258504,
},
["Aufruhr"] = {
147989,
294497,
294498,
319273,
376343,
376484,
376487,
391572,
},
["Knallschuss"] = {
147991,
279507,
280473,
280476,
},
["Raum ist unruhig"] = {
147992,
},
["Raum ist weniger unruhig"] = {
147993,
},
["Wärter töten"] = {
147994,
},
["Kanalisierungsunterbrechung"] = {
147995,
},
["Flammenkerngolem herbeizaubern"] = {
148001,
},
["Großer Pyroschlag"] = {
148002,
203286,
255998,
295231,
450421,
},
["Flammender Schlag"] = {
148003,
185782,
450565,
452712,
452713,
},
["Ewigen Flammenkessel beschwören"] = {
148004,
},
["Brennofenfeuer"] = {
148005,
},
["Drachenspalten"] = {
148025,
},
["Schreckensschiff Vazuvius beschwören"] = {
148026,
},
["Albatrosansturm"] = {
148027,
},
["Albatross Ride Trigger"] = {
148028,
},
["Umgestürzt"] = {
148030,
},
["Teleport nach Orgrimmar"] = {
148032,
148034,
192758,
208517,
326311,
473998,
},
["Barriere des Glaubens"] = {
148039,
388536,
395180,
},
["Sacred Shield Overridde (Holy)"] = {
148040,
},
["Stichelei"] = {
148041,
148042,
188368,
},
["Eschenblattgeistling"] = {
148046,
},
["Azurblaues Kranichküken"] = {
148047,
},
["Rußschmieds Bömbchen"] = {
148049,
},
["Rubinrotes Tröpfchen"] = {
148050,
},
["Löwenzahnwitzbold"] = {
148051,
},
["Todesnatterjungtier"] = {
148052,
},
["Hält eine Ratte."] = {
148057,
},
["Tröpfchen von Y'Shaarj"] = {
148058,
},
["Glibbriges kleines Sha"] = {
148059,
},
["Jadenebeltänzer"] = {
148060,
},
["Kovok"] = {
148061,
},
["Ominöse Flamme"] = {
148062,
148551,
},
["Ranziger Bierlementar"] = {
148063,
},
["Federwolkenmotte"] = {
148065,
},
["Dornzangenkrabbe"] = {
148066,
},
["Schluckfroschling"] = {
148067,
},
["Aschenflügelmotte"] = {
148068,
},
["Flammenringmotte"] = {
148069,
},
["Unterernährt"] = {
148072,
},
["Inspirierte Hymnen"] = {
148074,
},
["Verfluchtes Grab"] = {
148078,
},
["Geisterraptoren"] = {
148079,
},
["Beistand der Ahnen"] = {
148080,
},
["Heilender Schauer"] = {
148085,
},
["Geisterskelettpirat"] = {
148086,
},
["Wolfswelpenleine"] = {
148089,
},
["Summon Genest Visual"] = {
148093,
},
["Cosmetic - Flies (Base, Forward/Up 0.5 yds)"] = {
148094,
},
["Elementarfamiliar"] = {
148098,
148101,
},
["Holzstücke tragender Oger"] = {
148102,
},
["Elementarfamiliar beschwören"] = {
148118,
},
["Turmstärke"] = {
148119,
148120,
148207,
},
["Cosmetic - Chains (Base to Right Hand)"] = {
148123,
},
["Cosmetic - Chains (Base to Left Hand)"] = {
148124,
},
["Finding Your Center: Quest Abandon"] = {
148125,
},
["The Golden Dream: Summon Outro Bunny"] = {
148126,
},
["Geaxt"] = {
148127,
148436,
149676,
149677,
},
["A Timeless Question Kill Credit"] = {
148129,
},
["Zermürbender Hieb"] = {
148133,
158141,
158146,
175438,
222452,
357920,
},
["Skybox"] = {
148137,
199644,
231970,
239453,
243347,
244538,
281846,
297309,
310302,
337389,
},
["Vergifteter Schattenschritt"] = {
148141,
},
["Ashwing Moth Visual (DNT)"] = {
148142,
},
["Player Farm - Reverse Cast Summon Squatting Virmen"] = {
148151,
},
["Lavaextrusion"] = {
148160,
148161,
207296,
207298,
},
["Anhaltende Essenz des Kranichs"] = {
148162,
},
["Marcio's Test Live Update [DNL]"] = {
148163,
},
["Schädelaugen"] = {
148167,
},
["Schlackeschuss"] = {
148169,
},
["Geisterpirat"] = {
148170,
},
["Cosmetic - HoldRifle and Shoot"] = {
148179,
},
["Trial End Kill Credit"] = {
148180,
},
["Phase Three De-Transform 4"] = {
148185,
},
["Stormsea Landing - Pet Caller"] = {
148189,
},
["Flug abbrechen"] = {
148194,
195364,
},
["Karabor Scene - Elekk Stampede 01"] = {
148195,
},
["Lavaexplosion"] = {
148205,
152832,
406161,
407636,
408855,
},
["\"Feiner Herr\""] = {
148206,
},
["Ordon Cosmetic Aura"] = {
148209,
},
["Kiste tragender Orc"] = {
148210,
},
["Karabor Scene - Draenei Attack Tank 02"] = {
148216,
},
["Karabor Scene - Draenei Attack Tank 03"] = {
148217,
},
["Karabor Scene - Elekk Stampede 02"] = {
148218,
},
["Karabor Scene - Elekk Stampede 03"] = {
148219,
},
["Karabor Scene - Simple Plume Explosion 01"] = {
148220,
},
["Karabor Scene - Simple Plume Explosion 02"] = {
148221,
},
["Karabor Scene - Simple Plume Explosion 03"] = {
148222,
},
["Karabor Scene - Simple Plume Explosion 04"] = {
148223,
},
["Karabor Scene - Simple Plume Explosion 05"] = {
148224,
},
["Karabor Scene - Simple Plume Explosion 06"] = {
148226,
},
["Karabor Scene - Simple Plume Explosion 07"] = {
148227,
},
["Karabor Scene - Simple Plume Explosion 08"] = {
148228,
},
["Karabor Scene - Simple Plume Explosion 09"] = {
148229,
},
["Karabor Scene - Simple Plume Explosion 10"] = {
148230,
},
["Entweihte Pfeile"] = {
148231,
148239,
},
["Kiste werfen"] = {
148236,
148237,
148358,
152169,
163691,
163697,
165915,
171193,
171569,
171570,
175435,
183459,
183460,
183464,
211959,
240088,
259049,
261779,
280146,
280213,
286786,
296745,
324786,
430535,
430537,
430542,
430543,
},
["Ogerspeise verzehren"] = {
148238,
},
["\"Kleine Prinzessin\""] = {
148244,
},
["\"Schrecklicher Pirat\""] = {
148245,
},
["Große rosa Schleife"] = {
148246,
},
["SPEIs und Trank"] = {
148247,
},
["Effektives Team"] = {
148248,
148249,
},
["Tränenregen"] = {
148251,
},
["Frostfire Ridge - Grimfrost Hill - Ogre Wolf Spawn (JP3)"] = {
148297,
},
["Event - AO - Big Jump Aura"] = {
148306,
},
["Hiebe"] = {
148313,
148315,
151788,
151789,
151791,
253712,
},
["Ordos Bonus Loot"] = {
148314,
151559,
},
["Ordos Bonus"] = {
148316,
},
["Celestials Bonus"] = {
148317,
},
["Celestials Push Loot"] = {
148318,
},
["Lokra's Chains Base"] = {
148319,
},
["Celestials Bonus Loot"] = {
148320,
},
["Big Jump UNUSED"] = {
148335,
},
["Megaschnecke vs. Riesendinosaurier"] = {
148348,
148353,
148355,
},
["Sklaven bestrafen"] = {
148349,
},
["Drachenfeuer"] = {
148351,
148352,
148560,
},
["Blutig"] = {
148354,
150103,
167741,
167746,
},
["Felsen tragender Orc"] = {
148357,
},
["Cosmetic - Druid Morph w/ Cast"] = {
148360,
},
["Maske des Zorns"] = {
148361,
},
["Cosmetic Missile"] = {
148364,
160886,
},
["Maske der Angst"] = {
148366,
270455,
270456,
},
["Maske des Hasses"] = {
148367,
},
["Maske der Gewalt"] = {
148368,
},
["Himmlischer Verteidiger"] = {
148369,
149228,
149229,
},
["Windschnittertechnik"] = {
148370,
148371,
},
["Flipps"] = {
148373,
},
["Battle Pet - Bonkers"] = {
148374,
},
["Brutale Blutung"] = {
148375,
},
["Rauchbrenner der ewigen Pein"] = {
148385,
},
["Schwarze Asche"] = {
148386,
},
["Eid des Feuerhüters"] = {
148387,
},
["Weiße Asche"] = {
148388,
},
["Throw Wolf Dummy Spell (Jp3)"] = {
148389,
},
["Überlegtes Blutbad"] = {
148391,
148397,
148423,
148426,
},
["Brut von Galakras"] = {
148392,
},
["Kriegswolf der Kor'kron"] = {
148396,
},
["Verbrennung der ewigen Pein"] = {
148398,
},
["The Master of Disguise: Chest 1"] = {
148401,
},
["The Master of Disguise: Chest 2"] = {
148402,
},
["The Master of Disguise: Chest 3"] = {
148403,
},
["Camp Pack"] = {
148404,
},
["The Master of Disguise: Chest 4"] = {
148405,
},
["The Master of Disguise: Chest 5"] = {
148406,
},
["The Master of Disguise: Legs 1"] = {
148407,
},
["The Master of Disguise: Legs 2"] = {
148408,
},
["The Master of Disguise: Legs 3"] = {
148409,
},
["The Master of Disguise: Legs 4"] = {
148410,
},
["The Master of Disguise: Legs 5"] = {
148411,
},
["Summon Master of Disguise Vehicle: Head"] = {
148412,
},
["Frostfire Ridge - Grimfrost - Summon wolf"] = {
148413,
},
["Hilfe"] = {
148414,
149392,
337326,
},
["Gruppe verlassen"] = {
148416,
},
["Koloss der Kor'kron"] = {
148417,
},
["Teleport"] = {
148418,
149498,
149519,
149521,
149526,
149528,
149531,
149533,
150059,
150060,
150063,
150517,
150521,
150522,
150542,
153414,
154129,
155039,
155689,
160594,
160595,
162899,
164233,
167431,
167433,
167434,
167435,
167436,
167437,
167438,
168578,
169470,
172661,
172708,
179638,
180447,
181714,
184723,
187984,
187986,
188813,
188815,
188816,
190676,
227360,
227361,
231931,
232610,
232621,
232883,
234216,
234521,
237399,
242530,
247461,
247467,
247468,
247469,
249103,
249104,
249116,
254245,
254673,
257027,
258927,
258928,
260780,
261372,
261375,
261382,
261383,
261384,
262661,
262902,
263039,
273878,
273884,
279101,
279484,
279488,
280033,
280034,
280035,
280036,
280296,
280463,
280469,
280532,
280783,
280796,
280805,
280814,
280819,
280822,
280879,
280892,
280893,
281144,
281145,
281249,
281295,
281309,
281310,
281313,
281476,
281498,
281499,
281539,
281568,
281614,
281616,
281696,
282012,
282013,
282014,
282064,
282334,
283586,
283811,
284167,
284224,
284790,
286091,
286092,
286423,
286469,
286731,
286774,
286775,
287301,
288058,
288745,
288874,
289058,
289222,
289240,
289242,
289243,
289321,
289325,
290336,
290359,
290858,
291771,
294742,
296668,
297002,
297431,
298793,
298961,
299080,
299694,
300980,
303432,
303465,
304900,
304940,
305029,
305091,
305196,
305570,
305615,
305616,
305712,
306175,
306709,
307077,
308593,
308892,
308893,
309015,
310186,
310192,
310197,
310203,
310980,
311745,
313468,
314969,
314970,
315027,
315029,
315491,
317010,
319487,
320586,
320587,
322670,
323807,
324997,
326489,
326490,
326645,
326648,
326684,
326914,
326920,
328510,
329443,
329691,
329827,
332374,
332379,
332449,
332450,
332451,
332520,
332521,
332559,
332995,
333330,
333331,
333332,
333864,
335965,
336461,
336570,
336573,
336574,
336576,
336577,
336580,
336582,
336583,
336585,
336770,
336771,
337853,
337856,
337858,
337968,
337969,
338025,
339174,
339320,
339584,
339585,
339679,
340242,
341744,
343127,
344213,
344236,
344538,
346542,
346545,
346764,
346785,
347016,
347746,
347870,
348386,
348577,
348669,
349902,
350461,
350464,
351123,
351456,
351466,
351593,
351594,
351596,
351597,
351598,
351599,
351600,
351601,
351602,
351613,
351689,
351744,
353316,
353402,
353609,
353710,
353783,
353786,
353812,
353825,
354579,
354893,
355053,
355251,
355252,
355254,
355673,
355891,
356475,
356835,
357103,
357167,
357391,
357400,
357601,
358084,
358376,
358875,
359470,
360186,
360195,
360914,
361630,
362957,
363257,
363402,
364782,
365984,
365985,
366153,
366327,
367763,
367813,
367824,
368564,
368885,
369214,
375099,
397450,
397596,
405110,
405210,
405305,
406125,
406129,
407176,
407177,
407234,
407235,
407246,
407247,
407288,
407309,
407310,
408523,
409381,
409382,
409383,
409564,
409569,
410675,
410679,
410689,
410691,
410947,
410948,
411787,
414315,
414714,
414715,
414716,
414717,
414718,
414721,
417158,
1285408,
1285410,
1295006,
1297332,
1297822,
1297839,
1297842,
1297873,
1298846,
1300750,
1302118,
1302128,
1302129,
1303798,
1303801,
1303802,
1304528,
1306725,
1306728,
1306776,
1307168,
1307192,
1308217,
1308230,
1308231,
1308232,
1308233,
1308234,
1308235,
1308236,
1308495,
1308572,
1308574,
1308882,
1312470,
1318523,
1318616,
},
["Nächster Hut"] = {
148419,
},
["Cosmetic - Chain Breaking"] = {
148420,
152335,
},
["Nächste Brustrüstung"] = {
148421,
},
["Nächste Hosen"] = {
148422,
},
["Verteidigung von Karabor starten"] = {
148425,
160532,
},
["Rachsüchtiges Stachelschweinchen"] = {
148427,
},
["Aschefellmushan"] = {
148428,
},
["Eid des Feuerwächters"] = {
148429,
},
["Portal Effect: Garrosh Raid Exit"] = {
148431,
},
["Start Siege Engineer Wing Intro Teleport"] = {
148432,
},
["Cosmetic - Seamus Goldenkicks Portal Cast"] = {
148433,
},
["The Master of Disguise: Exit Vehicle"] = {
148434,
},
["Game Over"] = {
148441,
177634,
},
["Leerenjauler beschwören"] = {
148442,
154001,
},
["Waffe der Lehmgeister"] = {
148443,
148444,
},
["Felsen tragen"] = {
148445,
149867,
262928,
263662,
267664,
344657,
1229416,
},
["Wind der Zeit"] = {
148446,
148447,
},
["Meisterschaft der Alchemie"] = {
148448,
148451,
148456,
},
["Felsen werfen"] = {
148449,
148457,
176891,
},
["The Master of Disguise: Credit"] = {
148454,
},
["Iron Juggernaut Death"] = {
148459,
},
["Obsidianumarmung"] = {
148461,
},
["Schlackeelementar beschwören"] = {
148464,
},
["Slag Elemental Spawn"] = {
148465,
},
["Donnernde Onyxwolkenschlange"] = {
148476,
},
["Generic - Scale NPC by 133%"] = {
148486,
},
["Saurfang RP Event"] = {
148492,
},
["Saurfang RP Axe"] = {
148498,
},
["Zerschmetterte Rüstung"] = {
148510,
209619,
},
["Geschmolzene Faust"] = {
148517,
148518,
},
["Jadenebel"] = {
148523,
240761,
},
["Flakgeschütz"] = {
148524,
},
["Schwach leuchtendes Kraut"] = {
148525,
},
["Klebrige Seide"] = {
148526,
1226913,
1226915,
1227035,
1227036,
1231692,
},
["Schwarmling von Gu'chi"] = {
148527,
},
["Krabblerpanzer"] = {
148528,
},
["Reif des zeitverlorenen Seefahrers"] = {
148529,
},
["Harmonisches Stachelschweinchen"] = {
148530,
},
["Land Trigger"] = {
148531,
148532,
},
["Geschmolzenes Wort von Ordos"] = {
148533,
},
["Totenglocke von Ordos"] = {
148534,
148535,
148536,
},
["Flammenschnuppe"] = {
148537,
},
["Schwarzflammendolche"] = {
148538,
},
["Sturzflut"] = {
148539,
148543,
154202,
154206,
154207,
154208,
154210,
154212,
259370,
259373,
259376,
427694,
},
["Sonnenuntergang"] = {
148541,
148546,
232549,
},
["Aschesturm"] = {
148542,
148545,
422142,
},
["Regenstein"] = {
148547,
},
["Blizzardstein"] = {
148548,
},
["Aschestein"] = {
148549,
},
["Sonnenuntergangsstein"] = {
148550,
},
["Jadefeuergeist"] = {
148552,
},
["Ewiger Flammenkessel"] = {
148553,
},
["Seltsame Sporen"] = {
148554,
172652,
},
["Golden Moss Effect 3"] = {
148555,
},
["Golden Moss Effect 2"] = {
148556,
},
["Golden Moss Effect"] = {
148557,
},
["Goldenes Moos"] = {
148558,
},
["Golden Moss Effect 4"] = {
148559,
},
["Spektraler Grog"] = {
148563,
148564,
148565,
},
["Remove Saurfang RP Axe"] = {
148566,
},
["Mieser kleiner Helfer"] = {
148567,
},
["Zerfetzende Explosion"] = {
148572,
148575,
148576,
},
["Herzschlaggeräusch"] = {
148574,
148591,
},
["Benutzt die Fliegersteuerung"] = {
148577,
},
["_JKL Blink Trail Missile Test"] = {
148580,
},
["Raketenangriff"] = {
148581,
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Jadesturm"] = {
148582,
148583,
},
["Fehlgeschlagene Mutation"] = {
148587,
148589,
},
["Rotten Little Helper Unsummon"] = {
148588,
},
["Kovok Swarm [REPLACE]"] = {
148592,
},
["Going Undercover: Force Reaction"] = {
148593,
150454,
},
["Schredderkiste öffnen"] = {
148595,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Besatzung der Seepocke beschwören"] = {
148597,
},
["Kovokschwarm"] = {
148598,
},
["Barnacle Crew Despawn"] = {
148599,
},
["Verkleidung: Orc des Schattenmondklans"] = {
148600,
148601,
150455,
150456,
},
["Leerenwolf beschwören"] = {
148602,
159125,
159138,
178707,
},
["Hammeraura"] = {
148603,
},
["We Ride For Vengeance"] = {
148604,
},
["Hamma Numma Ains"] = {
148606,
148802,
},
["Schredder besteigen"] = {
148607,
149284,
},
["Hamma Numma Zwai"] = {
148609,
148800,
},
["Hamma Numma Fümf"] = {
148613,
148757,
148758,
148759,
290485,
290486,
290488,
290489,
},
["Thurgs Bericht abliefern"] = {
148614,
},
["Start Corrupted Vale Intro"] = {
148615,
},
["Melee Controller"] = {
148617,
},
["Wolkenschlange des tyrannischen Gladiators"] = {
148618,
},
["Wolkenschlange des erbitterten Gladiators"] = {
148619,
},
["Wolkenschlange des stolzen Gladiators"] = {
148620,
},
["Corrupted Vale Cutscene Phase"] = {
148621,
},
["Corrupted Vale Return to Normal Phase"] = {
148622,
},
["Kauterisierender Kern"] = {
148623,
},
["Kern benutzen"] = {
148624,
},
["Wütendes Aschefellmushan"] = {
148626,
},
["Warnschild"] = {
148627,
148628,
148629,
148630,
148631,
148632,
148633,
148634,
148635,
148636,
148637,
148638,
148639,
148640,
148641,
148642,
148643,
148644,
148645,
148646,
148647,
176430,
176431,
176432,
176433,
176434,
176435,
176436,
176437,
},
["Karabor Scene - Karabor Prep"] = {
148657,
},
["\"Let the Hunt Begin\" - Pre-quest Flavor Spawns"] = {
148658,
},
["Kurier des Schattenmondklans"] = {
148659,
},
["Hämmer packen"] = {
148661,
},
["Hammer Hold Aura"] = {
148662,
148666,
148667,
148668,
148669,
148670,
148671,
148672,
148673,
},
["Summon Leifling Guardian (Jp3)"] = {
148665,
},
["Hammer Hold Right"] = {
148674,
148675,
},
["Hämmer wegwerfen"] = {
148679,
148680,
148682,
148689,
148690,
148691,
148711,
148712,
148713,
},
["Himmelslaterne"] = {
148684,
},
["We Ride For Vengeance: Begin Intro - Timer"] = {
148686,
},
["We Ride For Vengeance: Begin Intro - Event"] = {
148687,
},
["Kuruna beschwören"] = {
148692,
148716,
},
["Flamering Moth Visual (DNT)"] = {
148693,
},
["Skywisp Moth Visual (DNT)"] = {
148694,
},
["Iron Horde Event: Summon Vorka"] = {
148695,
},
["Iron Horde Event: Summon Iron Horde 1"] = {
148696,
},
["Iron Horde Event: Summon Iron Horde 2"] = {
148697,
},
["Iron Horde Event: Summon Iron Horde 3"] = {
148698,
},
["Iron Horde Event: Summon Iron Horde 4"] = {
148699,
},
["Iron Horde Event: Forcecast Summon Vorka"] = {
148706,
},
["Kill Blackrock Iron Horde Forces: Task Launcher"] = {
148709,
},
["Destroy Iron Horde Banners: Task Launcher"] = {
148710,
},
["Felsbrocken werfen"] = {
148717,
148751,
148752,
148753,
148767,
149042,
149043,
149451,
149831,
167719,
167723,
168270,
168279,
218588,
220160,
220524,
226228,
232232,
232233,
240018,
244890,
244893,
244988,
244989,
269793,
269794,
279436,
279437,
282679,
282680,
282815,
282816,
287705,
288095,
288278,
310768,
323336,
383232,
383233,
403283,
406669,
407131,
412416,
412418,
412475,
412477,
412589,
422796,
},
["Feuergrube"] = {
148718,
},
["Seine Aufmerksamkeit erregen: Cordana Teufelsangs Kette des Wächters"] = {
148719,
},
["Geisterhaften Braumeister beschwören"] = {
148732,
},
["Spektralen Windläufer beschwören"] = {
148733,
},
["Geisterhaften Nebelwirker beschwören"] = {
148734,
},
["All is Revealed: Client-Side Scene Complete 02"] = {
148735,
},
["Have a Heart: Chain to Fernus - Left Hand"] = {
148737,
},
["Have a Heart: Chain to Fernus - Right Hand"] = {
148738,
},
["Anhänger herstellen"] = {
148740,
},
["Übermacht"] = {
148741,
148750,
148795,
271546,
271547,
271548,
271550,
324872,
369606,
369608,
369609,
424626,
424627,
424628,
},
["Kuriosität erschaffen"] = {
148746,
},
["Ominous Portents: Play Scene"] = {
148754,
},
["Pheromonwolke"] = {
148760,
148762,
},
["Complete \"Taking Back What's Ours\" Clean Up"] = {
148766,
},
["Abandon  \"Taking Back What's Ours\" Clean Up"] = {
148769,
},
["Kuruna helfen"] = {
148771,
},
["Goldener Gleiter"] = {
148773,
},
["Relay Close Pipe Handler"] = {
148779,
},
["Ping Kuruna - Journal 1"] = {
148782,
},
["Ping Kuruna - Journal 2"] = {
148783,
},
["Ping Kuruna - Journal 3"] = {
148784,
},
["Thresher Turret Base"] = {
148788,
},
["Area RAF"] = {
148790,
},
["Kochen einreihen"] = {
148791,
},
["Kill Credit: Enter Foreling Forest Kill Credit"] = {
148792,
},
["Platzierung einreihen"] = {
148793,
},
["Auslieferung einreihen"] = {
148794,
},
["Dummy to Foreman/Kill Credit for \"A Light In the Dark\""] = {
148796,
},
["Kriegshorn"] = {
148797,
157965,
170909,
178385,
},
["Explosive Lava"] = {
148798,
151579,
191572,
275452,
305143,
400453,
},
["Unheilige Fesseln"] = {
148799,
326618,
},
["Orc Aggro Trigger"] = {
148801,
},
["Randaleschlag"] = {
148805,
1251830,
1251893,
1251950,
},
["33% Gesundheit"] = {
148808,
},
["Tally (Chain Bonus)"] = {
148809,
},
["Timer Visual - 40"] = {
148811,
},
["Timer Visual - 12"] = {
148812,
},
["Timer Visual - 37.5"] = {
148813,
},
["Timer Visual - 50"] = {
148814,
},
["Schattenbindung"] = {
148816,
172181,
201196,
252875,
252879,
270954,
1246300,
1264041,
1264185,
1264186,
1264991,
},
["Schattenketten"] = {
148820,
148821,
158714,
158721,
175292,
},
["Area Trigger OnLeave Bug"] = {
148822,
},
["Durchschlagen"] = {
148826,
148829,
149722,
149723,
},
["Strafe (verschwendetes Essen)"] = {
148830,
},
["Big Leap (Front)"] = {
148832,
},
["Shadowmoon Valley - Foreling Forest - Evil Phlox Switch dummy - Jp3"] = {
148833,
},
["Summon Evil  Leifling Guardian (Jp3)"] = {
148834,
},
["Strafe"] = {
148835,
339447,
340042,
383136,
392263,
403530,
},
["New Spears"] = {
148836,
},
["Mondstein"] = {
148843,
},
["Chens Festgebräu"] = {
148846,
},
["Shadowmoon - Foreling Forest - Summon Captured Critter (Jp3)"] = {
148850,
},
["The Fel Crystals: Magical Barrier Visual"] = {
148851,
},
["Ner'zhul Event 1"] = {
148853,
},
["Skull Banner TEST"] = {
148854,
},
["Stormlash Totem TEST"] = {
148856,
},
["Schattenhafte Erscheinung"] = {
148859,
341263,
405746,
413231,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Cosmetic - Chains (Base to Spell Right Hand)"] = {
148865,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Cosmetic - Chains (Base to Spell Left Hand)"] = {
148867,
},
["Thresher Turret Destroyed"] = {
148881,
},
["Apfelkübel"] = {
148885,
148886,
302192,
},
["Beißender Sturm"] = {
148888,
148889,
148890,
148891,
},
["Benutzen"] = {
148892,
271500,
332130,
366784,
407754,
457472,
1226798,
},
["Glitzer"] = {
148893,
219574,
284432,
322812,
1237894,
},
["Telescope Scene"] = {
148894,
},
["Extravagante Visionen"] = {
148897,
},
["Hartnäckig"] = {
148899,
},
["Felsgeschoss"] = {
148900,
148902,
148929,
149061,
},
["Boshaft"] = {
148903,
338510,
339254,
341189,
341194,
350961,
350962,
},
["Geschossfelsenritt"] = {
148905,
},
["Toxische Macht"] = {
148906,
1292200,
1298955,
},
["Mal der Errettung"] = {
148908,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Alphaschlag"] = {
148910,
},
["Lindernde Macht"] = {
148911,
},
["The Fel Crystals: Southern Fel Crystal"] = {
148913,
},
["Delayed Pipe Rejection Jump"] = {
148920,
},
["Drescherkontrolle"] = {
148921,
},
["Launch Task: Free Karabor Citizens"] = {
148924,
},
["The Fel Crystals: Central Fel Crystal"] = {
148925,
},
["Drei Sprengsätze"] = {
148927,
151674,
},
["Boulderbolt Visual"] = {
148928,
},
["Shanna Death Visual"] = {
148930,
},
["Flag Finale Tracking Quest"] = {
148931,
},
["Stählendes Blut"] = {
148938,
148940,
},
["Fire Missile"] = {
148939,
},
["Drescherschrapnell"] = {
148941,
},
["Gefrierstrahl"] = {
148942,
377798,
393810,
396738,
},
["Shadowmoon Valley - Foreling Forest - Use Standing JP3"] = {
148946,
},
["5.4 Tradeskills - Cooking - Noodle Cart - Vendor Chef Apparel"] = {
148947,
},
["Clone Me! - No Weapons"] = {
148948,
149716,
},
["Teufelsschutz"] = {
148951,
208775,
210762,
229336,
},
["Remove Leifling Guardian (Jp3)"] = {
148953,
},
["Pandarengebräu trinken"] = {
148961,
305428,
},
["Türexplosion"] = {
148964,
},
["Tractor to Dest"] = {
148973,
},
["Üble Verbindung"] = {
148974,
149189,
},
["Gefahrenimmunität"] = {
148975,
},
["Mut"] = {
148980,
148982,
148983,
154493,
345743,
434037,
},
["Aufgeladene Verteidigungsmatrix"] = {
148990,
},
["Zuversicht"] = {
148991,
148992,
148994,
},
["Summon Distraction Dummy NE"] = {
148993,
},
["Bitterbräu trinken"] = {
148995,
},
["Sturmbräugebräu trinken"] = {
148996,
},
["Ungabräu trinken"] = {
148997,
},
["Affenbandengebräu"] = {
148999,
},
["Affenbandengebräu trinken"] = {
149000,
305441,
},
["Entangling Roots Trap"] = {
149001,
},
["Hoffnung"] = {
149002,
149003,
149004,
183604,
183608,
1259994,
},
["Safe Passage: Summon Cordana Felsong in the Frostwind Dunes"] = {
149005,
},
["Hammerbräu trinken"] = {
149006,
},
["Tier befreien"] = {
149007,
},
["Grünsteinbräu trinken"] = {
149009,
},
["Launch Quest Captured Critters (JP3)"] = {
149010,
},
["Verschlungener Mut"] = {
149011,
},
["Bernbräu trinken"] = {
149012,
},
["Danger Detector Jump"] = {
149013,
},
["Medium Leap (Front)"] = {
149015,
},
["Gefahrensprint"] = {
149018,
149496,
},
["Befreundetes Kleintier beschwören"] = {
149019,
},
["Drachenbrühe"] = {
149023,
},
["Loderbräu trinken"] = {
149024,
},
["Ätherische Verderbnis"] = {
149027,
149031,
},
["The Fel Crystals: Northern Fel Crystal"] = {
149029,
},
["Danger Detector Jump (in water)"] = {
149030,
},
["Verschlungene Hoffnung"] = {
149032,
},
["Verschlungene Zuversicht"] = {
149033,
},
["Das Herz von Fernus beschwören"] = {
149036,
149073,
},
["Boba"] = {
149037,
},
["The Fel Crystals: Magical Barrier Explodes"] = {
149046,
},
["Launch Quest Collect Moonstones (JP3)"] = {
149048,
},
["General - Camera Shake: Large Explosion - Only Seen By Caster"] = {
149052,
},
["Marker 1"] = {
149057,
},
["Geschossfelsenrückschlag"] = {
149058,
},
["Quest Launch: Kill Orcs"] = {
149063,
},
["Rennen abgebrochen"] = {
149066,
},
["Shockwave Destruction Visual"] = {
149069,
},
["Shado-Pan-Übermacht"] = {
149070,
},
["Marker 2"] = {
149072,
},
["Siegecrafter Blackfuse Holiday Decoration"] = {
149077,
},
["Launch Quest: To The Last"] = {
149078,
},
["To Catch a Shadow: Gul'dan's Repulsor Field"] = {
149085,
},
["Sawblade Holiday Visual"] = {
149086,
},
["Sha-Kristall herstellen"] = {
149087,
},
["Ogerstampfer"] = {
149090,
149095,
},
["Crawler Mine Holiday Visual"] = {
149091,
},
["Mit Ligra sprechen"] = {
149103,
},
["Flag Tom Bone Apart Tracking"] = {
149109,
},
["Shadowmoon Valley - Foreling Forest - Friend talks about Squirrel- (JP3)"] = {
149111,
},
["Katapultdrachen beschwören"] = {
149115,
149129,
149247,
149248,
149259,
149260,
149263,
149264,
149269,
149270,
},
["Prophetische Vision"] = {
149119,
160941,
},
["To Catch a Shadow: Gul'dan's Repulsor Foot Drag"] = {
149120,
},
["Flag Intro Tracking - Tom Bone Apart"] = {
149122,
},
["To Catch a Shadow: Quest Complete - Play Scene"] = {
149124,
},
["To Catch a Shadow: Razuun Growth Effect"] = {
149126,
},
["Stopping Kil'jaeden: Bone Missile"] = {
149128,
},
["Cosmetic - Demonic Circle"] = {
149133,
},
["Yrels Wächter"] = {
149134,
163757,
177725,
},
["To Catch a Shadow: Razuun Growth Controller"] = {
149135,
},
["Shadow Rise Chain Victim: Fel Chain to Neck"] = {
149136,
},
["Remove Kuruna Area Aura"] = {
149137,
},
["Force Cast - Remove Kuruna Area Aura"] = {
149138,
},
["Hit Marker ( In Multiplayer, Charge it)"] = {
149139,
},
["End Trial"] = {
149141,
},
["Cosmetic - Demonic Circle (scale x2)"] = {
149145,
},
["Himmlischer Strahl"] = {
149149,
},
["Powerup Bunny onSpawn - Dash"] = {
149151,
},
["Leave Nothing Behind!"] = {
149152,
},
["Remove Powerup Bunny"] = {
149153,
},
["Spawn Crawler Mine"] = {
149154,
},
["Shadowmoon Join the Iron Horde: Play Scene"] = {
149155,
},
["Marker 3"] = {
149158,
},
["Marker 4"] = {
149159,
},
["In der Arena der Erhabenen"] = {
149162,
},
["Evil  Leifling Guardian Adds (Jp3)"] = {
149165,
},
["Auto Launch - \"A Little Action On the Side\""] = {
149166,
},
["Ping Kuruna - \"A Little Action On the Side\" - Quest Accept"] = {
149167,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 1"] = {
149168,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 2"] = {
149169,
},
["Explosions and Burning"] = {
149171,
},
["Schädel aufsammeln"] = {
149173,
},
["Summon Spell"] = {
149177,
},
["Erschüttern"] = {
149179,
181470,
444659,
444841,
454765,
1254354,
1254378,
},
["Großer Metallstiefel"] = {
149181,
},
["Ignored By Smart Heals"] = {
149182,
},
["Kopfknacker"] = {
149183,
},
["Schädelscheppern"] = {
149184,
},
["Prellung"] = {
149185,
325182,
},
["Knochenbrechender Hieb"] = {
149186,
},
["Powerup Bunny onSpawn - Jump"] = {
149193,
},
["Bruchfester Schild"] = {
149197,
149198,
149201,
149225,
},
["Catapault Feign Death"] = {
149200,
},
["Trigger to Explosion Bunnies"] = {
149205,
},
["Start Multiplayer Quest"] = {
149208,
},
["[UNUSED]Talk with Cordana"] = {
149211,
},
["Schmerzhafter Schildhieb"] = {
149212,
171539,
},
["Kill Credit - Destroy Cannon"] = {
149214,
},
["Garrosh Raid - Paragons - Amber Bomb - Spawn"] = {
149215,
},
["Force Cast - Trigger to Explosion Bunnies"] = {
149216,
},
["Explosion - Cannon"] = {
149217,
},
["Beutel der ausdauernden Weisheit"] = {
149222,
},
["Übergroßer Beutel der ausdauernden Weisheit"] = {
149223,
},
["Cosmetic - Wearable Warsong Banner"] = {
149226,
},
["Cosmetic - Wearable Blackrock Banner"] = {
149227,
},
["Nicht eingereiht"] = {
149234,
},
["Dunkelrausch"] = {
149236,
149237,
149238,
149239,
149240,
160476,
160481,
160498,
},
["Ga'nars Wolf beschwören"] = {
149244,
},
["Eichhörnchenverwandlung"] = {
149246,
},
["GJC Dummy Effect 1"] = {
149251,
},
["Schotlingranken"] = {
149253,
},
["Track Humanoids"] = {
149256,
},
["Panzerknacker"] = {
149268,
310210,
355048,
388875,
},
["Ordos geopfert"] = {
149274,
149275,
149624,
},
["Blutrote Säure"] = {
149280,
},
["Pet Roar (Zao)"] = {
149281,
149282,
},
["Korga beschwören"] = {
149286,
150153,
151716,
155269,
},
["Flammender Agent"] = {
149287,
},
["Axt packen"] = {
149288,
},
["Frostwolfleutnant beschwören"] = {
149289,
150587,
},
["Schneller Schuss"] = {
149292,
},
["Powerup - Area Trigger - Generic - OnSpawn"] = {
149293,
},
["Powerup - Generic Effect"] = {
149294,
},
["Panzerhieb"] = {
149295,
},
["Gestohlenen Schredder besteigen"] = {
149299,
},
["Spinnenpanzer zerstören"] = {
149300,
},
["Celestials Push Loot Nth time"] = {
149304,
},
["Celestial Spawn"] = {
149307,
},
["Eistritt"] = {
149318,
},
["Erhabene Winde"] = {
149322,
},
["Kairoz Quest Complete Spell"] = {
149323,
},
["Dummy Aggro"] = {
149329,
161026,
},
["Trigger Nearby Barrels"] = {
149331,
},
["Flammenherzschal"] = {
149333,
},
["Flammenherz"] = {
149335,
149339,
},
["Tracht Prügel"] = {
149341,
},
["Launch Task: Test Blackrock Creatures"] = {
149342,
},
["Kill Credit: Ogre King"] = {
149343,
},
["Launch Task: Under the Shadowmoon"] = {
149344,
},
["Dreizack des Flusssprechers"] = {
149345,
},
["Flussruf"] = {
149346,
},
["Schneeklaue"] = {
149349,
},
["Schneewehentigerkrallen"] = {
149350,
},
["Nahkampf"] = {
149356,
154121,
171438,
185657,
189012,
248229,
248230,
260421,
262046,
281388,
281389,
296348,
296477,
301622,
312600,
313008,
313009,
313011,
319903,
320580,
320591,
350163,
356309,
358214,
361294,
363720,
364678,
369543,
418991,
418992,
418993,
427989,
471485,
1226507,
1226508,
1226509,
1253873,
1253875,
1253877,
1261315,
1278944,
1278950,
1282477,
1282478,
1282663,
1282664,
1311556,
1311572,
1317558,
},
["Ginni beschwören"] = {
149357,
},
["Donnerfürstentarnung"] = {
149358,
},
["Ping Ginni: Correct"] = {
149359,
},
["Racheschrei"] = {
149360,
149362,
},
["Vision der Naaru"] = {
149361,
},
["Vision of Time Scene 1"] = {
149370,
},
["Vision of Time Scene 2"] = {
149371,
},
["Vision of Time Scene 3"] = {
149372,
},
["Vision of Time Scene 4"] = {
149373,
},
["Vision of Time Scene 5"] = {
149374,
},
["Vision of Time Scene 6"] = {
149375,
},
["Shadowmoon Valley - Foreling Forest - Chief Attack (Jp3)"] = {
149376,
},
["Kron'mar: Despawn Karg Rescued Actor"] = {
149377,
},
["Siege Engineer Cosmetic Death Explosion [DO NOT TRANSLATE]"] = {
149388,
},
["Trial Step Visual (Blue)"] = {
149390,
},
["Siege Engineer On Fire [DO NOT TRANSLATE]"] = {
149391,
},
["Siege Engineer Burnt [DO NOT TRANSLATE]"] = {
149393,
},
["Foreling Flower"] = {
149399,
149400,
149405,
151035,
},
["Schotlingpollen"] = {
149404,
},
["Fluch der See"] = {
149406,
149408,
149409,
},
["Teleport in die Kammer von Y'Shaarj"] = {
149407,
},
["Powerup Visual - Dash"] = {
149414,
},
["Powerup Visual - Jump"] = {
149415,
},
["Trial Step Visual (Red)"] = {
149423,
},
["Gefesselter Gronn"] = {
149424,
149497,
},
["Trial Step Visual (Green)"] = {
149429,
},
["Trial Step Visual (Purple)"] = {
149430,
},
["Trial Step Visual (Blue) - Summon Bunny"] = {
149433,
},
["Trial Step Visual (Green) - Summon Bunny"] = {
149437,
},
["Propaganda verbrennen"] = {
149439,
},
["Gronn befreien"] = {
149446,
},
["Trial Step Visual (Red) - Summon Bunny"] = {
149447,
},
["Trial Step Visual (Purple) - Summon Bunny"] = {
149448,
},
["Trial Step Visual (Camp)"] = {
149450,
},
["Trial Step Visual (Camp) - Summon Bunny"] = {
149452,
},
["Frostwolke"] = {
149453,
149454,
},
["Schwarzer Himmel"] = {
149455,
149456,
150274,
150280,
151691,
153578,
160741,
160742,
160781,
160782,
160783,
160786,
160790,
160927,
160928,
161165,
},
["Brazen beschwören"] = {
149461,
},
["Launch Task: Propaganda Tactics"] = {
149462,
},
["Thrall beschwören"] = {
149464,
154565,
154566,
154646,
154647,
154655,
154656,
154667,
154668,
154674,
161664,
168774,
338587,
338588,
350610,
356862,
},
["Kreatur verzehren"] = {
149471,
},
["Bogenschütze"] = {
149474,
149572,
218643,
218644,
218645,
272677,
},
["Purge of Grommar Scene - Orc Cluster Explosions"] = {
149478,
},
["Summon Distraction Dummy NW"] = {
149480,
},
["Launch Speak to Thrall"] = {
149484,
},
["Kill Credit: Speak to Thrall"] = {
149486,
},
["Jump Forward (Flying)"] = {
149487,
},
["Apply Chat Bubble"] = {
149488,
},
["Taunt Nearby"] = {
149493,
},
["Großes Geschwofe"] = {
149499,
149500,
},
["Send Event: Boss Battle Intro"] = {
149504,
},
["Send Event: Thrall Speak"] = {
149510,
},
["Schwarzfelssprengpulver"] = {
149511,
},
["Markiert"] = {
149512,
189502,
245410,
251136,
400275,
1318377,
},
["Out of Sight: Summon Vehicle"] = {
149514,
},
["Cancel Telescope"] = {
149515,
},
["Kanone sabotieren"] = {
149517,
263783,
},
["Summon Distraction Dummy N"] = {
149522,
},
["AE - General Trigger 101"] = {
149527,
},
["Launch Purge of Grommar (3 Player)"] = {
149529,
},
["Kill Credit:Thunderlord Supplies"] = {
149530,
},
["Faction Override -> Foreling"] = {
149534,
},
["Eine helfende Hand"] = {
149539,
340714,
},
["Gronngrotte"] = {
149540,
},
["Launch General Problems Quests"] = {
149542,
},
["Powerup Visual - Heal"] = {
149549,
},
["Launch Task: Kill Ogres"] = {
149550,
},
["Powerup Visual - Bubble"] = {
149551,
},
["Shield"] = {
149552,
},
["Powerup Visual - Shield"] = {
149554,
},
["Big Leap (Front, Large)"] = {
149559,
},
["Start Trial"] = {
149562,
},
["Teleport zum Hafen"] = {
149563,
},
["Cancel Powerup Visual"] = {
149566,
},
["Hall of the Hunter - Initialize Aura"] = {
149568,
},
["Zur Garnison"] = {
149573,
150624,
},
["Dummy - Ping Ga'nar"] = {
149574,
},
["Zähler für blau"] = {
149576,
},
["Start Trial, Marker 1 (blue)"] = {
149578,
},
["Red Timer"] = {
149579,
},
["Green Timer"] = {
149580,
},
["Purple Timer"] = {
149581,
},
["Zieleinlaufzähler"] = {
149585,
},
["Total Time"] = {
149587,
},
["Find Total Ticks"] = {
149588,
},
["Start Trial, Marker 3 (red)"] = {
149589,
},
["Kill Credit: Enter Foreling Cave Kill Credit"] = {
149598,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Trigger Toss Frostwolf"] = {
149607,
149608,
},
["Frostwolf greifen"] = {
149609,
149613,
},
["Frostwolf werfen"] = {
149610,
},
["Force Cast Jump Charge"] = {
149611,
149612,
},
["Shadowmoon Stalker - Defensive Leap"] = {
149614,
},
["Event - ao - Nagle area draw test - cube"] = {
149619,
},
["Event - ao - Nagle area draw test - sphere - CRASH"] = {
149622,
},
["Ligra beschwören"] = {
149623,
150152,
},
["Iron March Bombing Run Scene"] = {
149625,
},
["Mod Threat 40"] = {
149626,
150237,
},
["Mod Threat 60"] = {
149627,
},
["Die Wut des Rudels"] = {
149628,
222495,
},
["Start Trial, Marker 1 (blue), Long"] = {
149630,
},
["Furchteinflößendes Knurren"] = {
149631,
},
["Kill Credit: Korga"] = {
149632,
},
["Trial Check Pass or Fail"] = {
149635,
},
["Time Limit: 15"] = {
149637,
},
["Trial Passed"] = {
149638,
},
["Fail All Trials"] = {
149639,
},
["Time Limit: 12"] = {
149641,
},
["Wurfarm"] = {
149643,
149651,
},
["Aklana befreien"] = {
149644,
},
["Felseinschlag"] = {
149645,
149649,
150876,
},
["Dodg'em Area Trigger"] = {
149646,
},
["Wurfarm (Beschwörung)"] = {
149647,
149652,
},
["Sound Bell"] = {
149648,
},
["Time Limit: 9"] = {
149650,
},
["Jump Forward - Land"] = {
149653,
},
["Elekkansturm"] = {
149656,
149657,
151108,
151109,
152365,
152366,
1249130,
},
["Trial Check Fail"] = {
149658,
},
["Gorenleichname"] = {
149659,
},
["Trial Failed"] = {
149660,
},
["Klatsch"] = {
149663,
149673,
213846,
455301,
},
["Powerup - Area Trigger - Start Arch"] = {
149665,
},
["Marker - Start Race"] = {
149666,
},
["Zwei Sprengsätze"] = {
149667,
151677,
},
["Ein Sprengsatz"] = {
149675,
151678,
},
["Dringlichkeit der Naaru"] = {
149678,
},
["Naaru's Urgency UNUSED"] = {
149679,
},
["Macht der Naaru"] = {
149680,
149681,
149683,
149686,
149687,
149688,
149689,
149691,
149692,
149693,
149694,
153591,
},
["See Start Arch Arrow"] = {
149685,
},
["Elekkspurt"] = {
149690,
},
["Gefangenen Orc befreien"] = {
149697,
},
["Cosmetic - Chains (Breath to Chest)"] = {
149698,
},
["K'aras Gunst"] = {
149699,
},
["Güte der Naaru"] = {
149703,
149705,
149707,
149736,
},
["Jump Forward - Pre-Land"] = {
149704,
},
["Big Leap (Front, Large) test"] = {
149710,
},
["Big Leap (Front) test"] = {
149711,
},
["Frostwolf Movement Ping"] = {
149712,
149715,
},
["Kill Credit: Goren Wave 2"] = {
149718,
},
["Schwarzfelsschmettern"] = {
149719,
149721,
},
["Powerup - Area Trigger - Marker"] = {
149720,
},
["Hit Marker Area Effect"] = {
149724,
},
["Schwarzfelsschockwelle"] = {
149726,
149728,
149730,
149731,
},
["Communing with the Spirits - Complete"] = {
149733,
},
["Sitzen und essen"] = {
149734,
},
["Kill Credit: Meet at Stairs"] = {
149735,
},
["Summon Phlox 001"] = {
149737,
},
["Charges Remaining: Abandon Quest"] = {
149739,
},
["Geisterfell beschwören"] = {
149740,
150162,
151535,
},
["Geisterfell reiten"] = {
149741,
150176,
},
["Charges Remaining: Client-Side Fire Controller at Train A"] = {
149742,
},
["Sprengsatz platzieren"] = {
149743,
151591,
155308,
},
["Schwarzfelshieb"] = {
149744,
149745,
149749,
149752,
},
["Powerup - Area Trigger - Camp"] = {
149746,
},
["Summon Phlox 002"] = {
149747,
},
["Charges Remaining: Summon Scene - Train A Fires"] = {
149748,
},
["Summon Phlox 003"] = {
149751,
},
["Aura Very Tall - Yellow - State"] = {
149754,
151532,
245672,
},
["Summon Shelly Hamby 001"] = {
149756,
},
["Frostiges Leuchten"] = {
149757,
},
["Charges Remaining: Summon Satchel Charge B"] = {
149758,
},
["Charges Remaining: Client Scene Train B"] = {
149759,
},
["Charges Remaining: Summon Scene - Train B Fires"] = {
149761,
},
["Force Cast General Trigger 1"] = {
149765,
},
["General Trigger 2 (Target Self and Summons)"] = {
149771,
172701,
177406,
},
["Force Cast Demon Creator General Trigger 2"] = {
149772,
},
["Void Bar"] = {
149780,
},
["Fill Void"] = {
149782,
149808,
},
["Time Limit: 8"] = {
149783,
},
["Time Limit: 7"] = {
149784,
},
["Filling the Void: Kill Credit"] = {
149785,
},
["Avatar des Feuers"] = {
149786,
},
["Alteracbräuhund"] = {
149787,
},
["Charges Remaining: Client-Side Fire Controller at Train B"] = {
149788,
},
["Charges Remaining: Summon Scene - Train C Fires"] = {
149789,
},
["Charges Remaining: Client Scene Train C"] = {
149790,
},
["D'kaans Leuchtsignal"] = {
149791,
},
["Murkalot"] = {
149792,
},
["Merkwürdiger Pilz"] = {
149793,
150094,
150119,
150654,
150656,
150657,
233565,
459684,
},
["Our Gun's Bigger: North Tower Flared"] = {
149794,
},
["Our Gun's Bigger: South Tower Flared"] = {
149795,
},
["Metalworker's Strike: Quest Accept Spacer to Maraad 01"] = {
149796,
},
["Garlocs Axt"] = {
149797,
},
["Kara herbeirufen"] = {
149798,
},
["Nach Karabor teleportieren"] = {
149800,
165484,
},
["Smaragdgrüner Hippogryph"] = {
149801,
},
["Blackfathom Deeps - Entrance - Wounded (Cosmetic)"] = {
149802,
},
["Schwarzfelsrumpeln"] = {
149803,
150075,
150079,
150080,
},
["Draka beschwören"] = {
149804,
149822,
154657,
154658,
172925,
325519,
326105,
350608,
357248,
},
["Gianstalker - Done"] = {
149806,
},
["Cancel Void Bar"] = {
149807,
},
["Schatzgoblin"] = {
149810,
},
["Schattensog"] = {
149811,
},
["Außer Gefecht setzen"] = {
149813,
246555,
},
["Lavalisk - Tod"] = {
149815,
149816,
},
["Charges Remaining: Client Scene Train A"] = {
149817,
},
["Erdkanalisierung"] = {
149820,
},
["Jog"] = {
149821,
},
["Drek'Thar beschwören"] = {
149823,
154322,
154323,
154562,
154563,
154651,
154652,
165179,
172904,
},
["Send General Trigger 10"] = {
149824,
152878,
},
["Trilo-Glider"] = {
149825,
},
["Far From Invulnerable: Garloc's Axe 02"] = {
149826,
},
["Time Limit: 10"] = {
149829,
},
["Makars Heilung"] = {
149833,
},
["Zu Boden schlagen"] = {
149834,
149835,
},
["Crawler Mine Immunity"] = {
149836,
},
["Ambush Trigger"] = {
149840,
},
["Versteckt"] = {
149843,
215703,
270504,
311989,
316903,
326945,
335793,
338030,
343082,
343084,
355461,
372191,
431015,
463324,
463325,
471118,
471138,
},
["Bauchweh"] = {
149851,
151547,
},
["Event - AO - Northshire Sprint Official"] = {
149853,
},
["Wasserflügel"] = {
149855,
},
["Gieriger Biss"] = {
149856,
199185,
211877,
271782,
368514,
438471,
438945,
438949,
438950,
439200,
},
["Water Wings (Under Water)"] = {
149857,
},
["Schwarzfelssprengstoff"] = {
149858,
},
["Panzertrauma"] = {
149861,
149865,
149866,
149868,
149869,
149875,
},
["Big Leap (Front, Large) Water Wings"] = {
149863,
},
["Flankieren"] = {
149871,
149964,
149965,
254724,
331387,
331388,
1311848,
1311849,
},
["Draka and Drek'Thar are near - Clean Up"] = {
149872,
},
["Water Wings Jump Buildup UNUSED"] = {
149876,
},
["Krogas Klinge"] = {
149882,
},
["Besudelter Taifun"] = {
149886,
149887,
149888,
152799,
231749,
231750,
231752,
231753,
},
["Event - AO - Elwynn Official"] = {
149889,
},
["Geschmolzene Fessel"] = {
149891,
151566,
},
["Schlund des Todes"] = {
149893,
149894,
152456,
},
["Schutzbarriere"] = {
149895,
152973,
152975,
309054,
309300,
},
["Bloodsplat no bones"] = {
149899,
},
["Tick beschwören"] = {
149900,
},
["Zeitportal durchschritten"] = {
149901,
},
["Jump Forward - Land - Stun"] = {
149902,
},
["Umarmung der Schatten"] = {
149903,
149914,
149925,
},
["Launch Quest Clip King Pinguicula"] = {
149904,
},
["Start Trial, Marker 1 (red), Long"] = {
149905,
},
["Charges Remaining: PC Satchel Charge Controller"] = {
149906,
},
["Far From Invulnerable: Kroga's Blade 02"] = {
149907,
},
["Fang des Tages"] = {
149908,
149909,
149910,
149911,
232227,
302951,
302955,
302956,
},
["Send Event Spooky path sit down (Jp3)"] = {
149912,
},
["Fleischfilet"] = {
149913,
},
["Zertrümmernder Gesang"] = {
149916,
194534,
263785,
},
["Time Limit: 20"] = {
149917,
},
["Time Limit: 25"] = {
149918,
},
["Time Limit: 30"] = {
149919,
},
["Rakishs Hammer"] = {
149926,
},
["Aufsammeln"] = {
149927,
170102,
170122,
170161,
173973,
173984,
173987,
173991,
174001,
188951,
197697,
200098,
214766,
218934,
220364,
221238,
221250,
233060,
},
["Yrel Has A Plan: Quest Accept Spacer to Maraad 01"] = {
149928,
},
["Goc's Revenge: See Goc's Gifts Aura"] = {
149930,
},
["Sprudelnde Seuche"] = {
149933,
149934,
151923,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Schaden absorbiert - Temposchub"] = {
149940,
},
["Grober Hieb"] = {
149941,
},
["Steinherz"] = {
149942,
},
["Hieb des Scharfrichters"] = {
149943,
152550,
152592,
},
["Odem des Wahnsinns"] = {
149944,
},
["Ritual Summoning"] = {
149946,
},
["Giftwaffe"] = {
149947,
},
["Höhlengift"] = {
149949,
},
["Verschlingendes Dunkel"] = {
149955,
409177,
418134,
},
["Erde erschüttern NO"] = {
149959,
},
["Überlebenden Draenei beschwören"] = {
149966,
},
["Erde erschüttern NW"] = {
149968,
},
["Erde erschüttern SO"] = {
149969,
},
["Erde erschüttern SW"] = {
149970,
},
["Dummy 5.0 Talent B"] = {
149971,
},
["Dummy 5.0 Talent C"] = {
149972,
},
["Powerup - Area Trigger - Start Arch - DMF Multiplayer"] = {
149973,
},
["Marker - Start Race - DMF Multiplayer"] = {
149974,
},
["Skelette verspotten"] = {
149981,
1297413,
},
["Far From Invulnerable: Rakish's Hammer 02"] = {
149985,
},
["Leben erneuern"] = {
149988,
},
["Sklavenzähler"] = {
149991,
},
["Start Trial, Marker 1 (blue), Multiplayer"] = {
149993,
},
["Kill Credit: Speak to Durotan"] = {
149995,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Left Head"] = {
149999,
},
["Goc's Revenge: Goc's Agreement"] = {
150000,
},
["Magmasperrfeuer"] = {
150004,
150006,
150007,
150011,
150306,
167465,
},
["Cancel Timer Ticks"] = {
150008,
},
["Thralls Vision"] = {
150012,
150109,
},
["Schatzgoblin - Tod"] = {
150013,
153317,
},
["Flammenden Diener beschwören"] = {
150015,
150016,
150067,
},
["Pet Drain Targeting Dummy"] = {
150018,
},
["Powerup Visual - Super Jump"] = {
150021,
},
["Schlackehieb"] = {
150023,
},
["Heilende Wasser beschwören"] = {
150024,
},
["Toga durchsuchen"] = {
150026,
},
["Zeitverzerrt"] = {
150028,
456666,
459064,
459069,
459073,
},
["Gefangenen Wolf befreien"] = {
150029,
},
["Taschen durchsuchen"] = {
150031,
150731,
},
["Siechflammen"] = {
150032,
150524,
160374,
358243,
471927,
471930,
472006,
472009,
472197,
473278,
1233381,
},
["Lendenschurz plündern"] = {
150033,
},
["Würgende Asche"] = {
150034,
},
["Heilende Absorption"] = {
150035,
},
["Geschmolzener Einschlag"] = {
150038,
150045,
152170,
},
["Nahkampfangriff"] = {
150039,
150042,
},
["Caster Attack"] = {
150040,
150041,
},
["Free Our Brothers and Sisters: Cosmetic Chain to Wolf"] = {
150043,
},
["Vulkanischer Wutanfall"] = {
150048,
150049,
150055,
},
["Volcanic Tantrum NE"] = {
150050,
},
["Volcanic Tantrum NW"] = {
150051,
},
["Volcanic Tantrum SE"] = {
150052,
},
["Volcanic Tantrum SW"] = {
150053,
},
["Erdwächter beschwören"] = {
150061,
},
["Flammenwächter beschwören"] = {
150062,
},
["Bolas State"] = {
150064,
},
["Far From Invulnerable: Garloc's Axe Picked Up"] = {
150065,
},
["Far From Invulnerable: Kroga's Blade Picked Up"] = {
150066,
},
["Caught Cheating"] = {
150068,
},
["Got Away with it"] = {
150069,
},
["Netzfaser"] = {
150070,
150072,
150074,
214451,
1225339,
},
["Goc's Revenge: Summon Yrel at Quest Accept"] = {
150073,
},
["Erde schleudern"] = {
150076,
},
["Flammen schleudern"] = {
150078,
254847,
254848,
254850,
254854,
254860,
254864,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Verseuchter Biss"] = {
150082,
},
["Gunst des Veteranen"] = {
150083,
},
["Die Wut bändigen"] = {
150086,
},
["Beam Bunny, Mineral Node"] = {
150087,
},
["Make Powerup Near Mineral Nodes, High Jump"] = {
150088,
},
["Permanent Feign Death (Drowned Anim Kit + Stun) (No Movement)"] = {
150090,
},
["Permanent Feign Death (Sleep Anim Kit + Stun) (No Movement)"] = {
150092,
359877,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Flag Tracking Quest - Barrier Destroyed"] = {
150095,
},
["Safe Fall"] = {
150098,
},
["Cosmetic - Stun (Permanent)  No swirl above head"] = {
150099,
},
["Powerup Visual - Rocket"] = {
150104,
},
["Launch Task: Kill Goren"] = {
150107,
},
["Goc's Revenge: Quest Abandon"] = {
150112,
},
["Goc's Revenge: Maintain Summon Yrel at Quest Accept"] = {
150113,
},
["Cosmetic Pustule Scale"] = {
150115,
},
["Cosmetic Pustule"] = {
150116,
},
["Platzende Pustel"] = {
150118,
152229,
},
["Kampfeber"] = {
150130,
},
["Summon Phlox 002A"] = {
150131,
},
["Arbeitsaxtemote"] = {
150135,
},
["Netzschleudergespinst"] = {
150138,
150139,
},
["Summoning of Arkeddon"] = {
150149,
150190,
},
["Cosmetic Web Creator"] = {
150154,
},
["Goc's Revenge: Goc Mounted"] = {
150155,
},
["Generic - Dummy to Self and Summons"] = {
150156,
},
["Schmiedefessel"] = {
150157,
},
["Gor'thogg beschwören"] = {
150158,
},
["Nahkampfschildhieb"] = {
150159,
},
["Frostwolfreiter beschwören"] = {
150163,
150164,
150165,
},
["Goren Emerge"] = {
150166,
},
["Ping Morkra 01"] = {
150167,
},
["Charges Remaining: Client-Side Fire Controller at Train C"] = {
150168,
},
["Schneezorn beschwören"] = {
150170,
153577,
},
["Schneezorn reiten"] = {
150173,
},
["Wölfe reiten"] = {
150175,
},
["Drek'Thar, heilt mich!"] = {
150179,
},
["Drakas Wut"] = {
150182,
339014,
339017,
339022,
},
["Splitter"] = {
150184,
150185,
375605,
383455,
386985,
394000,
408551,
1308853,
1312363,
1312853,
1312868,
1313394,
},
["Beam to Target, green lightning"] = {
150186,
},
["Verwirrt"] = {
150187,
307769,
322737,
405869,
1271277,
1302282,
1306667,
1314781,
1317497,
},
["Smokebelcher Depot: Area Trigger Flavor - D'kaan to Maraad Spacer"] = {
150188,
},
["Kristallfeuertotem"] = {
150194,
150214,
150221,
153525,
153526,
},
["Eruptionsstoß"] = {
150200,
275174,
},
["Shadowmoon Valley 6.0 - Gloomshade Grove - Summon phlox 001 aura (JP3)"] = {
150201,
},
["Cleanse Curse"] = {
150203,
},
["Reset Storming the Citadel"] = {
150206,
},
["Alphajaulen"] = {
150207,
},
["Camera Shake - Huge"] = {
150209,
166769,
},
["Zufallsbedrohung"] = {
150211,
150212,
},
["Karabor Scene - Chronalis Crash"] = {
150213,
},
["Hitzesplitter"] = {
150215,
150217,
},
["Explosiver Tod"] = {
150218,
},
["Unnatürliche Stärke"] = {
150220,
208622,
352047,
352049,
363241,
},
["Summon Borisari 001"] = {
150224,
},
["Waffe verstecken"] = {
150225,
},
["Kind des Zorns"] = {
150226,
150305,
},
["Beulenpest"] = {
150229,
150230,
},
["Kristallfeuerentladung"] = {
150231,
150235,
150246,
150263,
153553,
153554,
153555,
153556,
},
["Smoking"] = {
150232,
181734,
},
["Cosmetic Shadowform"] = {
150248,
},
["Despawn Vomit"] = {
150249,
},
["Launch Quest Gloomshade Game Hunter"] = {
150251,
},
["Shadowcaster Cosmetics"] = {
150252,
},
["Katapultsicht"] = {
150253,
150254,
150255,
},
["Air Defense Crystal Scene"] = {
150257,
},
["Donnerfürstenhaken"] = {
150258,
},
["Save Wolf Home: Thunderlord Banner - Male Orc"] = {
150260,
},
["Dunkle Opfergabe"] = {
150264,
203896,
203897,
308872,
309512,
309514,
},
["Smokebelcher Depot: Area Trigger Flavor - Maraad to Hansel Spacer"] = {
150266,
},
["Ins Eis gegraben"] = {
150268,
},
["Placing Resonator Crystal"] = {
150269,
},
["Air Defense Crystal Scene (Broken)"] = {
150270,
},
["Kill Credit: Speak to Ga'nar"] = {
150271,
},
["Ping Morkra 02"] = {
150272,
},
["Deckungsfeuer: Schwarzer Himmel"] = {
150273,
160743,
160929,
},
["Wind Turbine"] = {
150275,
},
["Save Wolf Home: Thunderlord Banner - Female Orc"] = {
150282,
},
["Tractor Beam Pull"] = {
150285,
},
["Naturbeschuss"] = {
150286,
},
["Tractor Beam Root"] = {
150287,
},
["Rankenstrick"] = {
150301,
150304,
150510,
150646,
150650,
150651,
167234,
},
["Tractor Beam Pull Delay"] = {
150303,
},
["Gronn Theft Autocannon: Summon Draka on Goc"] = {
150308,
},
["Goc's Revenge: Summon Yrel on Goc"] = {
150310,
},
["Goc's Revenge: Maintain Yrel Summons on Goc"] = {
150311,
},
["Goc's Revenge: Player Seat Spell"] = {
150312,
},
["Siegel von Karabor"] = {
150317,
},
["Create Sigil of Karabor"] = {
150318,
},
["Cosmetic - Anthricyst-Style Fire (with Sound)"] = {
150321,
},
["Sonnensplittertotem"] = {
150326,
150329,
153528,
153530,
},
["Unterbrechender Spurt"] = {
150330,
150331,
150332,
},
["Find Total Speed"] = {
150336,
},
["Total Speed, Land Internal"] = {
150337,
},
["Back To Bladespire Fortress: Unlearned Taxi from Wor'gol"] = {
150340,
},
["Follow The Tracks: Ogre Corpses Investigated"] = {
150342,
},
["Feuerling beschwören"] = {
150346,
},
["Gesamtgeschwindigkeit zu Land"] = {
150347,
153705,
},
["Spawn Warlord"] = {
150348,
},
["Erryl Run Back A"] = {
150349,
},
["Erryl Run Back B"] = {
150350,
},
["Sonnensplitterstrahl"] = {
150351,
150352,
150353,
150354,
150356,
150357,
153547,
153548,
153549,
153550,
153551,
},
["OnDamage Proc Detector"] = {
150355,
},
["Yoraal Run Back A"] = {
150358,
},
["Yoraal Run Back B"] = {
150360,
},
["Demenz"] = {
150362,
150469,
150471,
150472,
},
["Taalo Run Back"] = {
150363,
},
["Giral Run Back"] = {
150364,
},
["So schnell!"] = {
150369,
},
["Infizierte Klauen"] = {
150372,
150373,
207272,
247361,
247362,
432550,
432551,
1241786,
1241792,
},
["Kraftvoller Schuss"] = {
150378,
150379,
150381,
150384,
264574,
273907,
},
["Vereinigender Schatten"] = {
150383,
150385,
150386,
150388,
},
["Foul Taint"] = {
150387,
},
["Steineinschlag"] = {
150389,
150390,
213110,
252131,
372067,
380485,
380487,
380557,
381298,
383460,
383461,
383462,
386352,
386360,
386381,
387312,
387739,
389284,
389555,
397725,
440400,
1228449,
1228462,
1228473,
1229341,
1230365,
1230480,
},
["Gallenstoß"] = {
150394,
215810,
},
["Ogre Barricade Death Event: Dust Explosion Effect"] = {
150395,
},
["Ogre Barricade Death Event: Dust Explosion Trigger"] = {
150396,
},
["Cosmetic Summon Splinterbone Skeleton"] = {
150398,
150412,
150413,
150802,
150803,
150804,
150805,
156375,
},
["Geschmolzene Pfütze"] = {
150399,
150400,
150401,
306824,
403383,
403384,
427898,
427900,
449536,
1214039,
1214075,
},
["Blackrock Flamethrower Periodic"] = {
150402,
},
["Flammenwerferausrichtung"] = {
150403,
},
["Fanatische Entschlossenheit"] = {
150404,
},
["Ruf der Freiheit"] = {
150406,
},
["Shadowmoon Valley 6.0 - Iron Horde - Taxi - (JP3)"] = {
150409,
},
["Frostfeuerschock"] = {
150410,
},
["Cosmetic - Combat Attack Unarmed (ignore target requirements, impact)"] = {
150411,
},
["Save Wolf Home: Throw Torch"] = {
150416,
},
["Blackrock Flamethrower Visual"] = {
150417,
},
["Time Limit: 11"] = {
150420,
},
["Illusorischer Blitz"] = {
150421,
160375,
},
["Spineling Knockback 15 (Self)"] = {
150422,
},
["Time Limit: 99"] = {
150423,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, impact)"] = {
150427,
},
["Blink"] = {
150429,
240081,
},
["Powerup Visual - Blink"] = {
150430,
},
["Booster"] = {
150432,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, blood spurt impact)"] = {
150434,
},
["Cosmetic - Large Fire"] = {
150437,
},
["Messerscharfer Wirbel"] = {
150438,
150442,
},
["Chaossalve"] = {
150439,
150440,
150441,
150443,
170636,
170637,
170639,
183596,
183597,
183599,
183602,
183609,
185808,
185809,
185810,
432569,
432592,
432596,
},
["Flammenwerferfixierung"] = {
150444,
},
["[DND] Shadowy Ghost Visual (Light)"] = {
150445,
},
["Damage Self 100%"] = {
150446,
},
["Illusorischer Angriff"] = {
150448,
150457,
150458,
364888,
364889,
364890,
364891,
},
["Lokra beschwören"] = {
150449,
150450,
},
["Kadaversekret"] = {
150451,
150453,
},
["Sprengkörper platzieren"] = {
150459,
156329,
156360,
156361,
156362,
156364,
},
["Frenzied Strikes Cooldown Trigger"] = {
150460,
150461,
},
["Gnomkopter reparieren"] = {
150467,
},
["Powerup Hover"] = {
150468,
},
["Lavaflut"] = {
150476,
150478,
395200,
395214,
395216,
395274,
},
["Scouting Clues: Area Trigger Dummy to D'kaan"] = {
150477,
},
["Mit aller Macht"] = {
150479,
},
["Kriechersprung"] = {
150480,
150482,
150484,
},
["Marker Charge Up"] = {
150481,
},
["Marker Charge Up, Dash Internal"] = {
150491,
},
["Marker Charge Up, Dash"] = {
150492,
},
["Fade To Black (2 sec, Client Side)"] = {
150497,
153398,
154130,
},
["On a Trial, Multiplayer"] = {
150501,
},
["Summon Thaelin's Bomb 001"] = {
150503,
},
["Übergang"] = {
150505,
206808,
206809,
252569,
1312091,
},
["[DND] Maxima Jets"] = {
150512,
},
["Toxinnova"] = {
150513,
224460,
338937,
437417,
438676,
438784,
438789,
438804,
438947,
440699,
440701,
440703,
447278,
450950,
452291,
452392,
453587,
454019,
1309061,
1309067,
},
["Teufelsfelspaket"] = {
150515,
150523,
},
["Fel Rocket Takeoff"] = {
150516,
},
["Explodierenden Gnomkopter beschwören"] = {
150518,
},
["Beam to Target, green lightning, 2 seconds High impact"] = {
150519,
},
["Summon Green Lightning Bunny"] = {
150520,
},
["Ringen"] = {
150525,
150530,
},
["Summon Thaelin's Bomb 002"] = {
150526,
},
["Summon Exploding Copter 002"] = {
150527,
},
["Arachniden verstärken"] = {
150528,
},
["Tailthrasher Basin: Maintain Summon Rangari D'kaan"] = {
150532,
},
["[DND] Maxima Armor"] = {
150535,
},
["Tailthrasher Basin: Summoned Rangari D'kaan's Guardian Aura"] = {
150538,
},
["Ogerleichen untersuchen"] = {
150539,
},
["Zufälliges Lieblingsreittier beschwören"] = {
150544,
},
["Random Powerup"] = {
150545,
},
["Dienstbarer Stein"] = {
150546,
},
["Powerup Visual - Random"] = {
150547,
},
["Erdrückende Singularität"] = {
150548,
150549,
},
["Summon Powerup -  Dash"] = {
150552,
},
["Summon Voidwalker Stalker"] = {
150553,
},
["Stärkender Impuls"] = {
150554,
152745,
},
["Power Lobber Missile - Dash"] = {
150555,
},
["Taylor Text Trigger"] = {
150557,
},
["Maxima Blast"] = {
150558,
},
["Frostwolfseil"] = {
150560,
},
["Frostwolf Rope Aura"] = {
150561,
},
["Trap - Jump Back"] = {
150563,
},
["Powerup - Area Trigger - Generic TRAP"] = {
150564,
},
["Trap - Wander Cloud"] = {
150566,
},
["Charge Straight Forward"] = {
150567,
},
["Powerup Visual - Wander Cloud"] = {
150571,
},
["Summon Powerup -  Wander Cloud - West"] = {
150576,
},
["Create Power Lobber: Wander Cloud"] = {
150577,
},
["Powerup Visual - Loot"] = {
150578,
},
["Random Loot"] = {
150579,
},
["Create Power Lobber: Jump Back"] = {
150580,
},
["Pool of Visions: Play Scene"] = {
150581,
},
["Root Powerup"] = {
150583,
},
["Akama Run To Staging Area"] = {
150586,
},
["Stacheleberkrieger"] = {
150591,
150592,
150593,
},
["Pfeilsalve"] = {
150598,
150599,
150604,
150606,
150610,
166039,
167249,
167250,
167251,
167266,
167290,
167293,
167294,
167354,
167368,
167369,
200343,
200344,
200345,
200643,
204492,
204500,
204501,
208068,
208069,
208071,
234051,
234058,
235838,
235839,
235840,
284052,
284053,
1308113,
1308116,
},
["Crushing Singularity Cosmetic Beam"] = {
150602,
},
["Train"] = {
150605,
178189,
178215,
178231,
178232,
178255,
},
["Bogenschützenfeuer"] = {
150607,
150609,
},
["Cast Spell After Delay: Trap"] = {
150617,
},
["Blick in die Leere"] = {
150619,
},
["Drachengestalt"] = {
150621,
150622,
152718,
177428,
294505,
294875,
306556,
419117,
1240864,
},
["Powerup Visual - Back Jump"] = {
150623,
},
["Mächtiger Segen der Könige"] = {
150629,
},
["Summon Burning Bunny Cannon"] = {
150632,
},
["Reiter beschwören"] = {
150633,
},
["Griff des Leviathans"] = {
150634,
150638,
},
["Cosmetic Souls"] = {
150635,
150636,
},
["Amnennar beschwören"] = {
150637,
150882,
},
["Anhaftende Flora"] = {
150640,
},
["Rankennetz"] = {
150641,
150711,
150712,
},
["Teron'gor Alliance Rep"] = {
150647,
},
["Oberschenkelbiss"] = {
150648,
},
["Teron'gor Horde Rep"] = {
150649,
},
["S.E.L.F.I.E.-Kamera 1.0 erstellen"] = {
150653,
},
["Rankenausbruch"] = {
150655,
150658,
151849,
},
["Herbeirufen des Dunklen Gottes"] = {
150662,
},
["Erlöster Boden"] = {
150663,
150664,
150665,
150666,
150853,
150865,
},
["Gargantuan Flora Test"] = {
150667,
},
["Riesengroßen Sitz wählen"] = {
150668,
},
["Get Gargantuan Flora Buff"] = {
150669,
},
["Siege Break Scene"] = {
150671,
},
["Zehenzwischenräume prüfen"] = {
150675,
},
["Geschmolzener Kern"] = {
150678,
159609,
205007,
378172,
378281,
378282,
378301,
378311,
},
["Zeitwanderung"] = {
150683,
1244087,
},
["Luck"] = {
150689,
},
["Halluzination beschwören"] = {
150692,
},
["Zeitverzerrte Lava"] = {
150698,
150699,
},
["Felsbrocken rollen"] = {
150701,
150758,
150760,
},
["Schattenbogen"] = {
150706,
},
["Vorräte"] = {
150708,
287421,
},
["Force Conclusion Scene"] = {
150713,
},
["Summon Gnome on Claw Copter"] = {
150718,
},
["Schwingen der Zeit"] = {
150720,
},
["Velen Text Trigger"] = {
150721,
},
["Summon Draenei on Copter"] = {
150723,
},
["Summon Gnome Bomb Copter"] = {
150724,
},
["Summon Gnome Iron Horde Cannon"] = {
150726,
},
["Summon Thaelin's Bomb 003"] = {
150727,
},
["Summon Gnome Bomb Copter 001"] = {
150728,
},
["Summon Thaelin's Copter 001"] = {
150729,
},
["Summon Gnome Bomb Copter 003"] = {
150730,
},
["Flammen entziehen"] = {
150732,
},
["Entfesselte Flammen"] = {
150734,
151575,
},
["Abgesonderter Giftkristall"] = {
150735,
},
["Ping - Player is <= 10% Health"] = {
150742,
},
["Gezeitensturmkristall"] = {
150744,
},
["Blue Coloration"] = {
150747,
},
["Kralranken"] = {
150748,
151510,
151783,
154047,
},
["Leerenfragment"] = {
150749,
150750,
151059,
151075,
151077,
151136,
151140,
151141,
151142,
151143,
250187,
250188,
251117,
251118,
},
["Flung Powerup - Find Multiplayer Target"] = {
150754,
},
["Instabile Schlacke beschwören"] = {
150755,
},
["Schlacke versklaven"] = {
150756,
},
["Wilder Schrei"] = {
150759,
204990,
223503,
},
["Entfesseltes Magma"] = {
150761,
150766,
150767,
150824,
150825,
150827,
150828,
151194,
151195,
},
["Schröpfungsritual"] = {
150765,
154183,
},
["Bodenschlag"] = {
150770,
150790,
150793,
150794,
361211,
},
["Flung Powerup Periodic"] = {
150772,
},
["Flung Powerup, Ping"] = {
150773,
},
["Verflochtene Elemente"] = {
150774,
},
["Bergarbeiter herbeirufen"] = {
150775,
150779,
150780,
150801,
},
["Leerenportal"] = {
150781,
151842,
159571,
159781,
170485,
171920,
249973,
250012,
261614,
261615,
275025,
275246,
275284,
288635,
304301,
306074,
307510,
315269,
319029,
453701,
453755,
463496,
1231750,
1231751,
1233501,
1233509,
1234436,
1245062,
1245386,
1245845,
1245855,
1245873,
1245877,
1245882,
1245913,
1247533,
1254430,
1255858,
1256846,
1265605,
1265609,
1265626,
1265628,
1267212,
1267229,
1267230,
1267274,
1269238,
1277953,
1281409,
1293389,
1293390,
},
["Void Portal 2"] = {
150782,
},
["Adam's - Test Channel"] = {
150788,
},
["Feuerzorngeist"] = {
150789,
150806,
},
["Seilfalle"] = {
150792,
150809,
151818,
},
["Netherfeuer"] = {
150798,
},
["Klingenmeister des Schwarzfelsklans"] = {
150800,
},
["Traumaschlag"] = {
150807,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Shrink Effect"] = {
150810,
},
["Geschwächter Wille"] = {
150811,
},
["Shrink - Counter"] = {
150812,
},
["Shrink Cast"] = {
150814,
},
["Powerup Visual - Shrink"] = {
150815,
},
["Aufstand der Bergarbeiter"] = {
150816,
},
["Kriegshund beschwören"] = {
150817,
},
["Dodg'em Boulder Vehicle Base"] = {
150819,
150821,
},
["Leerengefängnis"] = {
150820,
150829,
150888,
161835,
162093,
181098,
312110,
417212,
1232632,
1232633,
1247564,
},
["Summon Draenei on Copter 02"] = {
150831,
},
["Summon Thaelin on Claw Copter 02"] = {
150832,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Dodg'em Boulder 01"] = {
150836,
},
["Summon Powerup -  Wander Cloud - East"] = {
150837,
},
["Summon Powerup -  Wander Cloud"] = {
150838,
},
["Dodg'em Boulder 02"] = {
150840,
},
["Dodg'em Boulder 03"] = {
150841,
},
["Dodg'em Boulder 04"] = {
150842,
},
["Summon Zipfizzle Taxi Home (Jp3)"] = {
150844,
},
["Half Power Regen"] = {
150845,
},
["Runenwaffenfixierung"] = {
150846,
},
["Unterjocht"] = {
150847,
254703,
291289,
339408,
339843,
436142,
441439,
1289624,
},
["Düsterer Schlag"] = {
150848,
},
["Giftpfeilsalve"] = {
150849,
},
["Strickleiter erklimmen"] = {
150851,
},
["Summon Powerup - Jump Back"] = {
150856,
},
["Summon Powerup - Jump Back - East"] = {
150857,
},
["Summon Powerup - Jump Back - West"] = {
150858,
},
["Remove Powerup Visual"] = {
150860,
},
["Graben"] = {
150861,
171372,
171373,
215331,
246726,
246857,
254080,
259523,
259724,
266072,
274327,
274523,
296434,
307474,
307934,
324206,
324216,
329902,
337703,
337872,
337906,
337908,
363325,
370349,
370383,
370385,
370386,
370387,
370464,
374632,
390753,
400143,
415469,
433043,
434489,
441635,
455805,
465469,
471001,
1216541,
1240554,
1244389,
1247037,
1273297,
},
["Dodg'em Boulder Player Trigger"] = {
150862,
},
["Trap - Wander Cloud - Dest Area"] = {
150863,
},
["Buddeln"] = {
150864,
163682,
369997,
369998,
},
["Coiled Rope Usable"] = {
150866,
},
["Pilz essen"] = {
150867,
},
["Summon Scene"] = {
150870,
160226,
187468,
207598,
207657,
},
["Luftraum"] = {
150871,
150872,
},
["Halten"] = {
150877,
304945,
304947,
330845,
1268667,
},
["Amnennar Phylactery Cosmetics"] = {
150878,
},
["Felsbrocken schleudern"] = {
150883,
150885,
150887,
150894,
150899,
160142,
177290,
213803,
264252,
264259,
270663,
270825,
271009,
271915,
274521,
275313,
275314,
276116,
279824,
279992,
280111,
280478,
280481,
280482,
282424,
282425,
282431,
288529,
288530,
320210,
336945,
336946,
336947,
454815,
456778,
},
["Trigger Devour Ogre"] = {
150890,
},
["Oger verschlingen"] = {
150891,
},
["Devoured Effect"] = {
150892,
151330,
},
["Akkordarbeiter der Grimmfrostoger greifen"] = {
150895,
},
["Kartentisch der Allianz"] = {
150900,
},
["Warteschlange für Inseln (normaler Schwierigkeitsgrad)"] = {
150901,
268366,
},
["Kultisten töten"] = {
150902,
231822,
},
["Garrosh"] = {
150903,
},
["Leerenstrahl"] = {
150905,
153259,
156920,
157628,
157638,
157639,
157647,
160082,
166232,
169905,
170898,
170900,
170902,
170904,
170910,
245175,
250591,
287229,
302633,
304214,
304215,
304216,
311338,
311363,
311366,
312597,
413431,
431633,
443925,
468720,
473728,
1213649,
1214595,
1220961,
1220970,
1220984,
1224352,
1233108,
1233156,
1233157,
1233158,
1233173,
1233174,
1233204,
1233207,
1237252,
1242157,
1242831,
1242832,
1249001,
1249003,
1266026,
1277826,
1284672,
1299686,
1300138,
1300156,
},
["Marker Passed Counter"] = {
150906,
},
["Auseinanderreißen"] = {
150911,
150920,
150923,
1239414,
},
["Dunkle Opferung"] = {
150913,
195069,
},
["Eberwutspray"] = {
150916,
150953,
},
["Dark Sacrifice Hover"] = {
150919,
150922,
},
["Auseinandergerissen"] = {
150924,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire"] = {
150925,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Mellositkristallstrahl"] = {
150960,
150976,
150977,
150978,
150979,
151050,
151053,
151054,
151536,
151537,
151724,
151725,
},
["Hauerangriff"] = {
150967,
150968,
},
["Cancel Carrying Aura"] = {
150980,
},
["Spielercharakter verschlingen"] = {
150984,
},
["Der 10. Geburtstag von WoW"] = {
150986,
},
["Random Loot - Wheel of Fortune USE WHEN THERE'S MORE LOOT"] = {
150987,
},
["Random Powerup - Picked up Visual - Dash"] = {
150988,
},
["Verdaut"] = {
150989,
312814,
},
["Stacheleberschlachtruf"] = {
150990,
},
["Random Powerup - Picked up Visual - Blink"] = {
150991,
},
["Random Powerup - Picked up Visual - Jump"] = {
150992,
},
["Random Powerup - Picked up Visual - Heal"] = {
150993,
},
["Random Powerup - Picked up Visual - Shield"] = {
150994,
},
["Random Powerup - Picked up Visual - Shrink"] = {
150995,
},
["Mächtiger Sprung"] = {
150996,
151002,
151067,
167069,
167070,
367346,
418315,
},
["Fütterungsbereich"] = {
151007,
151190,
},
["Schlitzender Wirbel"] = {
151008,
},
["Random Powerup - Picked up Visual - Wander Cloud"] = {
151009,
},
["Random Powerup - Picked up Visual - Back Jump"] = {
151011,
},
["Powerup Rotating Effect - DashJumpShield"] = {
151017,
},
["Slain Hero Cosmetic (Dead)"] = {
151020,
},
["Powerup - Area Trigger - Generic - Load Data"] = {
151025,
},
["Powerup Rotating Effect - BlinkRocketJump"] = {
151031,
},
["Eisengronn"] = {
151032,
154136,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire Zap Visual"] = {
151034,
},
["Adam's - Test Chain Cast"] = {
151036,
},
["Beutesack"] = {
151037,
307073,
},
["Summon Powerup - Tripwire Stake - E"] = {
151042,
},
["Summon Powerup - Tripwire Stake - W"] = {
151043,
},
["Adam's - Test Chain Cast - Dummy Spell"] = {
151046,
},
["Mod Scale 70-130%"] = {
151051,
},
["Schleimspritzer"] = {
151052,
151079,
},
["Random Loot - Base Visual"] = {
151055,
},
["Ritualstärke"] = {
151056,
},
["Kill Credit: Portal Destroyed"] = {
151057,
151544,
151727,
},
["Lava Burst (Left Hand)"] = {
151060,
},
["Feuerform"] = {
151062,
},
["Frischer Kadaver"] = {
151064,
151121,
},
["Feuerspritzer"] = {
151066,
},
["Rakosh - Ankunft"] = {
151069,
},
["Knochentrophäe"] = {
151073,
151078,
},
["Save Auchenai: Interaction Spell"] = {
151074,
},
["Invert Gravity"] = {
151076,
},
["Leerenverschmelzung"] = {
151081,
},
["Halskette der verbotenen Liebe"] = {
151084,
},
["Bindende Talismane"] = {
151085,
},
["Leerenimpuls"] = {
151086,
151254,
152964,
242980,
450960,
1238879,
1238881,
1281373,
1281374,
},
["Verängstigen"] = {
151087,
375976,
375978,
432662,
469707,
469711,
},
["Teufelspfütze beschwören"] = {
151089,
151095,
151096,
151177,
151178,
151179,
},
["Kristalline Entartung beschwören"] = {
151090,
},
["Kristallinen Splitter beschwören"] = {
151091,
},
["Traumastoß"] = {
151092,
},
["Kristalliner Splitter"] = {
151093,
},
["Würgegriff"] = {
151094,
151097,
151133,
151146,
152226,
152227,
152243,
},
["Angstwachenaura"] = {
151099,
},
["Kette erklimmen"] = {
151102,
},
["Scheu"] = {
151104,
169790,
373810,
373814,
},
["Kristalline Entartung"] = {
151105,
},
["Beruhigend streicheln"] = {
151106,
},
["Stampfwalze"] = {
151110,
},
["Elekk reiten"] = {
151111,
},
["Teufelsstrahl"] = {
151113,
157019,
180122,
182375,
182413,
182415,
182679,
187554,
189952,
194781,
194783,
194810,
194811,
197848,
198303,
198305,
198306,
198307,
198806,
205368,
205370,
205383,
205391,
213901,
219084,
221090,
221105,
221106,
229243,
229244,
229248,
244472,
249995,
418476,
418477,
418480,
1215871,
1215872,
1215961,
1215985,
1218187,
1218195,
1218996,
},
["Elekk beschwören"] = {
151115,
},
["Erschaffen"] = {
151120,
158342,
167191,
167195,
181018,
181045,
181046,
181048,
182569,
189057,
193737,
207969,
208247,
209366,
209377,
209396,
210755,
210756,
211008,
213457,
216178,
216686,
216713,
236170,
236172,
236193,
236215,
240045,
241342,
245325,
245625,
246182,
246183,
246951,
246959,
246960,
247934,
250086,
255685,
259018,
259020,
259468,
259469,
259470,
259472,
261373,
261374,
263911,
264597,
265272,
265296,
265338,
265769,
266020,
266315,
266971,
267047,
267584,
267790,
268641,
268737,
271772,
271966,
278885,
279780,
279784,
284396,
288500,
289567,
291603,
292146,
303204,
319793,
319801,
320055,
320107,
320296,
320303,
320470,
320479,
320760,
320765,
320795,
323991,
324753,
324847,
325000,
325048,
325306,
325307,
326924,
326950,
326961,
327019,
327042,
327799,
327837,
327838,
327840,
327843,
327846,
327853,
327854,
327855,
327858,
327869,
327874,
327906,
327916,
328066,
328083,
328088,
328102,
328113,
328114,
328116,
328138,
328144,
328147,
328151,
328153,
328156,
328159,
328240,
328244,
328245,
328252,
328340,
328794,
329024,
329039,
329833,
329847,
330126,
330281,
330283,
330291,
330293,
330306,
330321,
330322,
330328,
330441,
330442,
330533,
330534,
330536,
330539,
330876,
331111,
331281,
331298,
331308,
331556,
331560,
331564,
331602,
331996,
332297,
332465,
333039,
333048,
333052,
333055,
333566,
333569,
333572,
333591,
333594,
333596,
334105,
334841,
336032,
336072,
336173,
336174,
336175,
337226,
338326,
339337,
339611,
340614,
342642,
344586,
349790,
350519,
350807,
351191,
351592,
352375,
352395,
352931,
355280,
355289,
355791,
357325,
358279,
358745,
358746,
359118,
359147,
362478,
362485,
363792,
367390,
376648,
376717,
388571,
406252,
406253,
406269,
420196,
430140,
432105,
432484,
434614,
434731,
434858,
434867,
435002,
445276,
447109,
450171,
458024,
471283,
473382,
1219465,
1225048,
1225049,
1225052,
1225053,
1231121,
1234346,
1257108,
1282597,
1282926,
1283765,
1283768,
1292394,
1294259,
1331350,
1331352,
},
["Cancel Timers - turn in lasso"] = {
151123,
},
["Die Barrikade brechen"] = {
151126,
151147,
151148,
},
["Update Nearby Powerup Area Triggers"] = {
151129,
},
["Aufzugsschmettern"] = {
151130,
},
["Counter Aura Removed - ping powerup"] = {
151138,
},
["Flammen abbrechen"] = {
151145,
},
["Drive Powerup"] = {
151150,
},
["Mauerbrecherschuss"] = {
151155,
151244,
151256,
152014,
164206,
},
["Wildes Wachstum"] = {
151156,
172881,
172882,
172883,
173006,
173008,
173011,
203651,
203652,
219270,
227370,
322486,
322487,
328704,
328708,
337563,
337564,
337565,
338474,
338578,
344885,
344886,
344892,
359747,
359748,
359945,
419975,
422416,
441412,
441414,
441417,
441418,
441419,
441420,
441469,
},
["Die Dunkelheit ruft"] = {
151157,
151159,
151161,
151172,
253917,
253921,
1282005,
1282009,
1282010,
},
["Drive Powerup - Dismount"] = {
151158,
},
["Wirbelsturmfutter"] = {
151162,
},
["Cyclone Stalker Area Trigger 2"] = {
151167,
},
["Abbild von Großmeister Vorpil beschwören"] = {
151168,
},
["Cyclone Stalker Area Trigger 1"] = {
151169,
},
["Plündert"] = {
151171,
171161,
175673,
},
["Schreckliche Flammen"] = {
151173,
151578,
},
["Magenstein speien"] = {
151180,
},
["Todesschlund"] = {
151182,
},
["Instabiles Teufelsblut beschwören"] = {
151183,
151184,
151185,
},
["Crafty Spell"] = {
151186,
},
["Dämonisches Harz"] = {
151188,
},
["Lichtwall"] = {
151189,
},
["Wirbelsturmtotem platzieren"] = {
151192,
},
["Wirbelsturmtotem"] = {
151193,
151197,
},
["Ogerstampede"] = {
151201,
},
["Cosmetic - Green Cat Mark State (5.00)"] = {
151205,
},
["Magmareflux"] = {
151207,
151208,
151209,
},
["Shadowmoon Scene - Orc Cluster Explosions"] = {
151212,
},
["Verdauungssäfte"] = {
151215,
321208,
322156,
1302319,
},
["Unterbrochene Verbindung"] = {
151218,
},
["Seelenberster"] = {
151220,
338609,
348024,
350475,
},
["Stachelebergeist"] = {
151223,
151225,
151233,
},
["Crystal Assignments Scene"] = {
151234,
},
["Summon Exploding Copter 003"] = {
151235,
},
["Roltal Summon Visual"] = {
151236,
164535,
},
["Rommul beschwören"] = {
151237,
},
["Zipfizzel beschwören"] = {
151238,
},
["Gorr'thogs Tod"] = {
151243,
},
["Verschlingende Schatten"] = {
151245,
151246,
151285,
151288,
188858,
304879,
304880,
304882,
304902,
307435,
307436,
307440,
307441,
307442,
307444,
308158,
308168,
427447,
427450,
427462,
1217087,
1265977,
},
["Tropfen der Leere"] = {
151248,
151249,
151250,
151251,
151252,
151280,
151281,
151282,
179194,
},
["Akkordarbeiter der Grimmfrostoger tragen"] = {
151262,
},
["Toxische Galle"] = {
151267,
151268,
151269,
272167,
466808,
},
["Maske aufheben"] = {
151271,
152249,
},
["Wheel of Pain Knockback"] = {
151272,
},
["See Dead Laughing Skull Sparkles"] = {
151276,
},
["Satchel Charges: Summon Thaelin Darkanvil"] = {
151277,
},
["Trigger Spells"] = {
151279,
},
["Vorräte zerstören"] = {
151287,
},
["Amputation"] = {
151290,
153386,
},
["Summon Lorgosh (Now Durotan)"] = {
151291,
151292,
},
["Sprengsatz einsammeln"] = {
151295,
},
["Summon Image of Grandmaster Vorpil"] = {
151296,
},
["Satchel Charges: Throw Satchel to Thaelin"] = {
151297,
},
["Haken lösen"] = {
151298,
},
["Chain Vehicle Exit Teleport"] = {
151299,
},
["Glühendheißer Speichel"] = {
151300,
151301,
},
["Satchel Charges: Thaelin Satchel Controller"] = {
151302,
},
["Gähnende Leere"] = {
151303,
151304,
151305,
151306,
},
["Grauenhafte Nachricht"] = {
151308,
},
["Frostwolfehre"] = {
151310,
},
["Geisteraxt"] = {
151312,
151323,
},
["Schreckensmaul"] = {
151314,
151315,
},
["Satchel Charges: 1 Satchel"] = {
151316,
},
["Satchel Charges: 2 Satchels"] = {
151317,
},
["Satchel Charges: 3 Satchels"] = {
151318,
},
["Satchel Charges: 4 Satchels"] = {
151319,
},
["Satchel Charges: 5 Satchels"] = {
151320,
},
["Satchel Charges: 6 Satchels"] = {
151321,
},
["Limbflayer Credit"] = {
151324,
151909,
},
["Dunkler Geist"] = {
151326,
},
["Dunklen Geist abbrechen"] = {
151328,
},
["Magie entziehen"] = {
151329,
208427,
209485,
209490,
210241,
218427,
218429,
218432,
436106,
459462,
1257936,
},
["Gorgrond - Rock Forest - Spineling - Area Trigger Knockback (JP3)"] = {
151331,
},
["Schinder ist verrückt...er geworden"] = {
151333,
},
["Nuke Laughing Skull Scene"] = {
151338,
},
["Smoke Bomb test area trigger"] = {
151339,
},
["Smoke Bomb Test"] = {
151340,
},
["Schmiedeflammen"] = {
151342,
151344,
151373,
151395,
151492,
151495,
151497,
151498,
159364,
159368,
338157,
358728,
359033,
},
["Puls überprüfen"] = {
151343,
196421,
244630,
287942,
},
["Kill Credit: Laughing Skull Survivors"] = {
151345,
},
["Powerup Visual - Fork"] = {
151348,
},
["Powerup Visual - Fork - Beams"] = {
151351,
},
["Void Fragment"] = {
151352,
},
["Lorgosh beschwören"] = {
151354,
151714,
},
["Gol'kosh beschwören"] = {
151355,
151356,
151374,
151556,
151557,
151715,
},
["Vortex: Lord Magmathar On Death"] = {
151360,
},
["Powerup Visual - Fork - Beams Periodic Launch"] = {
151365,
},
["Jump to Powerup (Get Target) - Fork, Long"] = {
151366,
},
["Totemtarnung"] = {
151379,
},
["Conversation Trigger to Liadrin"] = {
151382,
151383,
},
["Blutfuror"] = {
151388,
},
["Jump to Powerup (Get Target) - Fork, Long, Widest"] = {
151394,
},
["The Big Cannon: Big Cannon Button Pushed 02"] = {
151402,
},
["Gesicht anspringen"] = {
151417,
151418,
151458,
151474,
151476,
},
["Urqualm beschwören"] = {
151420,
},
["Urölementar beschwören"] = {
151422,
},
["Urschwarzfels beschwören"] = {
151423,
},
["Cancel Vehicle"] = {
151426,
},
["Jump Forward (Flying) - Powerup"] = {
151428,
},
["Thaelin Schwarzamboss"] = {
151430,
},
["Kill Credit - Camp 001"] = {
151433,
},
["The Big Cannon: Cosmetic Cannon Fire"] = {
151453,
},
["Powerup Rotating Effect -JumpForkWander"] = {
151460,
},
["Sengendes Netz"] = {
151461,
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["Untätige Fledermaus"] = {
151485,
151500,
},
["Conclusion Scene"] = {
151486,
},
["Verderbten Todesnetzspringer beschwören"] = {
151488,
},
["Velens Reaktion"] = {
151494,
151496,
},
["Summon Jagahari (Jp3)"] = {
151504,
},
["Scouting Clues: Quest Accept Dummy to D'kaan"] = {
151508,
},
["Jünger der Sturmreiter beschwören"] = {
151515,
},
["Leeres Ei"] = {
151516,
456505,
},
["Todesnetzspringer beschwören"] = {
151518,
},
["Wildfeuerfeld"] = {
151523,
152185,
152187,
152349,
},
["Schallmauer"] = {
151525,
268531,
268532,
314323,
314332,
314384,
},
["Controlled Burn"] = {
151530,
},
["The Big Cannon: Big Cannon Button Pushed 01"] = {
151533,
},
["Kristalliner Befehl"] = {
151534,
152035,
152090,
},
["Altar of Blood (Cosmetic)"] = {
151538,
},
["Geschmolzener Infernokristall"] = {
151539,
},
["Cosmetic Scale"] = {
151540,
},
["Schwerfälliger Sprung"] = {
151541,
151542,
},
["Furchteinflößendes Gebrüll"] = {
151545,
152235,
171155,
},
["Abweisende Barriere"] = {
151546,
},
["Kristallines Totem"] = {
151549,
151554,
151555,
},
["Rokk beschwören"] = {
151550,
},
["Sklaven beherrschen"] = {
151553,
},
["Gezeitensturm"] = {
151560,
151562,
151564,
299778,
299881,
},
["Abgesondertes Gift"] = {
151565,
151569,
151570,
151571,
151573,
151574,
151576,
1241301,
1241302,
},
["Cast Spell After Delay: Fork"] = {
151567,
},
["Before We Can Leave: War Machine Fire 01"] = {
151568,
},
["Barriere zerstören"] = {
151572,
},
["Elementarbindung"] = {
151580,
151583,
151604,
151605,
151606,
286963,
399242,
400128,
406159,
},
["Unterdrückungsfeld"] = {
151581,
151582,
151638,
161306,
161328,
161330,
161331,
161345,
161358,
162588,
162595,
246677,
246685,
246688,
248529,
249081,
303810,
347359,
353448,
363740,
1232539,
1257747,
1269283,
1269286,
1282950,
1298991,
},
["Flüchtling von Telmor beschwören"] = {
151585,
},
["Conversation Trigger to Maladaar"] = {
151586,
151587,
},
["What the Draenei Found: Effects"] = {
151589,
},
["Turn Creature into Monster/Hostile"] = {
151590,
},
["Before We Can Leave: Explosive Timer"] = {
151592,
},
["Schwach"] = {
151593,
160149,
},
["Conversation Trigger to Stormreaver Captive"] = {
151594,
151631,
151633,
151662,
},
["Conversation Trigger to Player"] = {
151595,
151596,
151632,
151634,
151635,
151663,
151664,
},
["No NPC Damage Below 45-90%"] = {
151597,
},
["Before We Can Leave: Satchel Charge Explosion"] = {
151599,
},
["Before We Can Leave: Iron War Machine Explosion"] = {
151600,
},
["Ping Creator"] = {
151603,
},
["Cosmetic Death"] = {
151607,
351625,
355194,
356795,
},
["Wants to Drive"] = {
151612,
},
["Eisernes Geschoss"] = {
151621,
151628,
151692,
},
["Fleischige Innereien"] = {
151629,
151636,
151689,
151690,
},
["Remove Quest Invis 11"] = {
151642,
},
["Frostfire Ridge Intro Graveyard Aura"] = {
151645,
},
["Plünderer der Sturmreiter beschwören"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["Deckungsfeuer: Schwärzester Himmel"] = {
151659,
},
["Schwärzester Himmel"] = {
151661,
151694,
},
["Gebeugte Gliedmaßen"] = {
151665,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["Verbeulte Rüstung"] = {
151685,
},
["Frostwölfe beschwören"] = {
151688,
},
["Scouting Clues: Quest Accept"] = {
151695,
},
["Follow The Tracks: Quest Accept"] = {
151696,
},
["Igrimar beschwören"] = {
151713,
},
["Kill Credit - Gorgrond - Spineling Spires - Muddy Waters Quest - Kill Credit (JP3)"] = {
151717,
},
["Schockangriff"] = {
151718,
},
["Lavabogen"] = {
151720,
},
["Kriegsmaschinenfeuer"] = {
151721,
},
["Conversation Area Trigger"] = {
151723,
174817,
},
["Frostwolfleutnants beschwören"] = {
151728,
},
["Häscherfeuer"] = {
151730,
},
["Kampfhuf!"] = {
151733,
},
["Jagahari schließt sich an"] = {
151736,
},
["Gasstau"] = {
151738,
},
["Zauberfokus beschwören"] = {
151739,
},
["Kettenreichweite"] = {
151740,
},
["Frostwolftaxi beschwören"] = {
151741,
151743,
154276,
154277,
},
["Greifende Ketten"] = {
151749,
},
["Getriebe"] = {
151753,
155375,
},
["Telmor: Summon Nitrin Guardian"] = {
151754,
},
["Telmor: Maintain Summon - Nitrin Guardian"] = {
151759,
},
["Qualmender Schwarzfels"] = {
151760,
151762,
151773,
},
["Ogerfelswurf"] = {
151768,
151770,
},
["Geladener Schwarzfels"] = {
151769,
},
["Geladenen Schwarzfels beschwören"] = {
151771,
},
["Mortar Rocket TEST"] = {
151772,
},
["Send General Trigger 30"] = {
151776,
},
["Force Cast Threat List"] = {
151777,
151779,
151781,
},
["Send General Trigger 31"] = {
151778,
151780,
},
["Reinigender Zauberschutz"] = {
151782,
151784,
151785,
},
["Kettensturm"] = {
151786,
151799,
},
["Send General Trigger 99"] = {
151787,
152398,
155117,
},
["Aku'mais Gabe"] = {
151792,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Missgestalt"] = {
151801,
152273,
},
["Telmor: Summon Blood Golem Guardian"] = {
151802,
},
["Telmor: Maintain Summon - Blood Golem Guardian"] = {
151803,
},
["Launch Task: Kill Stormreavers"] = {
151805,
},
["Kette ziehen"] = {
151806,
316057,
316059,
325882,
},
["Leichnam einäschern"] = {
151807,
},
["Gefrorene Bombe"] = {
151810,
152190,
152267,
},
["Medium Leap (Front, Short)"] = {
151812,
},
["Stechender Regen"] = {
151813,
151814,
151815,
152884,
424969,
424972,
425001,
},
["Reißender Sprung"] = {
151817,
445804,
445807,
445808,
445810,
445829,
451792,
451793,
},
["Gleitflug nach Sprung"] = {
151819,
},
["Draeneigeister beschwören"] = {
151823,
151825,
},
["Flammenhammer"] = {
151827,
151830,
151832,
151833,
151834,
151846,
151850,
151873,
151882,
},
["Gebundene Seelen"] = {
151831,
284291,
1295909,
1295910,
1295911,
},
["Kralschlag"] = {
151838,
},
["Boss Emote: Total Time"] = {
151841,
},
["Adam's Hunter's Mark Aura"] = {
151845,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Violetter Schatten"] = {
152311,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Danger Detector Claxon"] = {
151855,
},
["Ziehender Stoß"] = {
151856,
},
["Katapulte und Grollhuf"] = {
151857,
},
["Feurige Verbindung"] = {
151859,
151867,
154961,
162308,
},
["Angelschnur"] = {
151865,
175303,
247830,
437883,
},
["Fire Line - I'm New"] = {
151866,
},
["Geomancer Visual"] = {
151868,
},
["Stalker"] = {
151869,
},
["Go go go"] = {
151874,
},
["Extend Trigger"] = {
151876,
},
["Big Plant Death Response"] = {
151877,
},
["Nuke Laughing Skull Credit"] = {
151883,
},
["Clone"] = {
151884,
381916,
},
["Morph Powerup: Generic"] = {
151885,
},
["Flammensturm"] = {
151887,
151889,
151890,
151892,
227480,
230213,
230215,
230226,
231952,
231963,
231978,
358425,
358426,
358427,
449242,
449249,
449252,
449255,
449263,
449266,
},
["Teleport: Blutschlägermine"] = {
151895,
169762,
},
["Dominanzgebaren"] = {
151896,
},
["Diener entlassen"] = {
151901,
},
["See Outcast Chat Bubbles"] = {
151902,
},
["Brennende Glutgrube"] = {
151907,
},
["Drive Powerup - Autotarget"] = {
151912,
},
["Detonate"] = {
151913,
},
["Detonate Visual"] = {
151919,
},
["Frostwolf reiten"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["Detonate Aftermath"] = {
151926,
},
["Brennende Schlacke"] = {
151927,
151946,
151956,
152913,
152918,
152938,
152939,
153227,
163726,
163744,
},
["Ekliger Schleim"] = {
151928,
151929,
320243,
320255,
320256,
320263,
320282,
320283,
320290,
320312,
320778,
343918,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["Zubereitete Mahlzeit"] = {
151931,
},
["Auf Spielercharakter fokussieren"] = {
151932,
151938,
191157,
191158,
274228,
274229,
},
["Limbflayer Escort Control"] = {
151933,
151939,
},
["Trägt Fleisch"] = {
151936,
1253620,
},
["Go go go Charged Visual 2"] = {
151940,
},
["Go go go Charged Visual"] = {
151941,
},
["Shadowmoon Gronn Warning Sound"] = {
151948,
},
["Shadowmoon Gronn Warning Aura"] = {
151950,
},
["Shadowmoon Gronn Threat"] = {
151951,
},
["Shadowmoon Gronn Threat Aura"] = {
151952,
},
["Kristallbeschwörung"] = {
151955,
151958,
},
["Ogerzug"] = {
151959,
},
["Wut des Sklaventreibers"] = {
151965,
},
["What the Draenei Found: Summon Outro"] = {
151967,
},
["Arrive at Outcast Camp"] = {
151969,
},
["Auge von Mordresh"] = {
151970,
},
["Shadowmoon Scene - Looming Army"] = {
151972,
},
["Going to Eleven"] = {
151973,
151974,
151975,
151976,
},
["Kettengriff"] = {
151990,
151991,
152000,
152024,
156173,
156174,
156175,
170574,
320678,
},
["Schlackestacheln"] = {
151992,
},
["Verfaulendes Gift"] = {
151998,
151999,
},
["Charges Remaining: Summon Satchel Charge C"] = {
152002,
},
["Obsidianstacheln"] = {
152015,
152037,
152065,
152066,
},
["Mud Effect"] = {
152017,
},
["Vorräte der Blutschläger"] = {
152022,
152034,
152036,
},
["Alteracglühwein"] = {
152028,
},
["Forbidden Knowledge: Complete"] = {
152053,
},
["Kura's Vengeance: Complete"] = {
152054,
},
["The Purge of Veil Shadar: Complete"] = {
152055,
},
["Orcs tragen"] = {
152056,
159541,
},
["Powerup Visual - Loot - Wander Cloud"] = {
152059,
},
["Shadow Orbs (Spawn Spell)"] = {
152064,
170643,
},
["What the Draenei Found: Complete"] = {
152068,
},
["Ping Iskar 1"] = {
152070,
},
["Schockbola"] = {
152073,
152089,
},
["Ping Iskar 0"] = {
152074,
},
["Powerup Visual - Loot - Jump Back"] = {
152075,
},
["Barum and Melani Escape: Summon Barum"] = {
152076,
},
["Machterfüllte Flammen"] = {
152091,
152092,
},
["Flung Trap Root"] = {
152093,
},
["Eisiger Blick"] = {
152094,
152095,
152096,
206565,
206569,
223411,
},
["Eisbrutjunges beschwören"] = {
152097,
152098,
152099,
152102,
},
["I just threw Wander Clouds"] = {
152100,
},
["Zersetzender Speichel"] = {
152101,
152133,
269340,
347273,
1217633,
1228198,
},
["Toxin von Aku'mai beschwören"] = {
152103,
152104,
152105,
152106,
},
["Grimoire der Überlegenheit"] = {
152107,
},
["Feuerbombardement"] = {
152113,
},
["Klarheit des Willens"] = {
152118,
},
["Glitzermarkierung"] = {
152125,
},
["Quieken"] = {
152132,
},
["Throne Room Secondary Condition Aura"] = {
152134,
},
["Throne Room Backup Ogre Aura"] = {
152135,
},
["Optional Boss Killed Cosmetic"] = {
152137,
},
["Wirbelsturmszene starten"] = {
152138,
},
["Fire of Aku'mai Visual"] = {
152140,
},
["Fire of Aku'mai Smoke Visual"] = {
152141,
},
["Vision of Aku'mai Cosmetic"] = {
152142,
},
["Lava Caster Visual"] = {
152148,
},
["What the Draenei Found: Summon Darktalon A"] = {
152149,
},
["Toxischer Rausch"] = {
152152,
160345,
252284,
256522,
298543,
298544,
298545,
},
["Schwebender Dolch"] = {
152153,
},
["Powerup Visual - Drive"] = {
152155,
},
["Summon and Drive Powerup -  Jump Back"] = {
152156,
},
["Wants to Drive - Auto Overharge"] = {
152157,
},
["Schattenritual"] = {
152158,
160603,
425172,
435471,
1238244,
},
["What the Draenei Found: Summon Darktalon B"] = {
152159,
},
["Gallewolke"] = {
152160,
152161,
152163,
},
["Drive Powerup, me, auto-charge"] = {
152162,
},
["Cosmetic - Orc Male Carrying Iron Horde Crate 01"] = {
152167,
180808,
180809,
},
["Schwebende Tote"] = {
152171,
160467,
178094,
},
["Kristalle nutzen"] = {
152172,
153162,
},
["Wirbelnder Drachenschlag"] = {
152175,
158221,
196742,
451767,
},
["Flammenkesseltritt"] = {
152177,
},
["Flammenkesselfeuer"] = {
152178,
},
["Gorgrond Clefthoof: Chain to Left Tusk"] = {
152181,
},
["Gorgrond Clefthoof: Chain to Right Tusk"] = {
152182,
},
["Spawn Dead and On Fire"] = {
152186,
167968,
},
["Wrought Iron Havoc: Black Powder Keg - Explosion"] = {
152197,
},
["Gazebosplosion Aura"] = {
152199,
160468,
},
["Karabor Aftermath Aura"] = {
152205,
},
["Wühler schließt sich an"] = {
152206,
},
["Kill Credit - Gorgrond - Stray Animal -  Rooter the Ravenous Quest - Kill Credit (JP3)"] = {
152207,
},
["Würgeranke"] = {
152210,
152218,
152224,
152231,
152232,
152233,
152287,
1271136,
},
["Leibwächter"] = {
152212,
152213,
188738,
211945,
212145,
213871,
216090,
217849,
218154,
218603,
219995,
220125,
220212,
220814,
221496,
221625,
221713,
222070,
222080,
222365,
222820,
222827,
222842,
222964,
229258,
231701,
},
["Murlocpampe"] = {
152214,
152215,
152303,
},
["Feurige Pirouette"] = {
152216,
417772,
426524,
427506,
427507,
},
["Summon Rooter (Jp3)"] = {
152219,
},
["Sternenrausch"] = {
152222,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["Kristallernte"] = {
152230,
152345,
152346,
},
["Heilende Wässerung"] = {
152241,
152242,
},
["Anpassung"] = {
152244,
195756,
195845,
195885,
195895,
214027,
234756,
235757,
240153,
240178,
240179,
273890,
273933,
336135,
336136,
336145,
336146,
361481,
362281,
362284,
362285,
362289,
448976,
},
["Kartätschenschuss"] = {
152247,
152248,
158695,
158696,
256990,
256993,
256994,
258352,
258381,
347366,
347367,
347371,
347373,
347375,
348246,
348247,
348317,
348318,
348322,
348323,
348324,
348325,
348327,
348328,
348329,
348331,
},
["Sandschauer"] = {
152258,
},
["Clean Up Throne Room Auras"] = {
152260,
},
["Mächtige Siegel"] = {
152263,
172319,
},
["Climb the Chain Cancel"] = {
152264,
},
["Nadelschlag"] = {
152265,
},
["Trial Step Road Sign (Green)"] = {
152272,
},
["Trial Step Road Sign State"] = {
152274,
},
["Cancel Secondary Phase Aura"] = {
152275,
},
["Aggressionsmanagement"] = {
152278,
},
["Sindragosas Hauch"] = {
152279,
155166,
155168,
174552,
175546,
175796,
303753,
1226969,
1231316,
1234304,
1249658,
},
["Summon Darktalon A"] = {
152285,
},
["Summon Darktalon B"] = {
152286,
},
["Zerbröckeln"] = {
152289,
152322,
152323,
171028,
171032,
374013,
392369,
392372,
1293909,
},
["So Fast!"] = {
152297,
},
["Glutspritzer"] = {
152298,
152299,
},
["Murloc zerquetscht"] = {
152300,
},
["Opferritual"] = {
152308,
156708,
162584,
1306962,
1306965,
},
["Area Trigger - Baby Centipede"] = {
152321,
},
["Kriegsmaschine sabotieren"] = {
152324,
155930,
},
["Get the Ogre: Summon Cosmetic Slavemaster Ok'mok"] = {
152326,
},
["Zermürbender Ansturm"] = {
152329,
152334,
},
["Get the Ogre: Chain to Demon Master"] = {
152330,
},
["Get the Ogre: Captured"] = {
152332,
},
["Get the Ogre: Vehicle Chain Bunny Force Cast"] = {
152337,
},
["Gorgrond - Giant Cauldron - Pick Up Centipede (JP3)"] = {
152340,
},
["Get the Ogre: Wrist Manacles"] = {
152342,
},
["Außerhalb der Grenzen (Hordenbegrenzung für 6.0 auf der BlizzCon)"] = {
152344,
},
["Flug des Phönix"] = {
152348,
},
["Mittelgroßes Feuer"] = {
152352,
159946,
},
["Sägehieb"] = {
152354,
},
["Splittergranate"] = {
152358,
152359,
},
["Speerhagel"] = {
152362,
152363,
331718,
331721,
393432,
463193,
},
["Summon Y'kish (Jp3)"] = {
152367,
},
["Vernichtersalve"] = {
152368,
152371,
152372,
152409,
},
["Vernichterladung"] = {
152373,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["Außerhalb der Grenzen (Allianzbegrenzung für 6.0 auf der BlizzCon)"] = {
152381,
},
["Vernichterrüstung"] = {
152387,
},
["Shadowy Ghost Visual (Purple)"] = {
152388,
250609,
278810,
284675,
295711,
},
["Unkontrollierbarer Zorn"] = {
152393,
152400,
152413,
152415,
152416,
443598,
},
["Sharptusk Lake: Maintain Summon - Illona Guardian"] = {
152399,
},
["Talador Farm: Summon Illona Guardian"] = {
152401,
},
["Summon Swiftshadow Attack (Jp3)"] = {
152403,
},
["Send General Trigger 40"] = {
152408,
},
["Aura, Large Blue"] = {
152410,
},
["Aura, Large Green"] = {
152411,
},
["Aura, Large Red"] = {
152412,
},
["Behemoth"] = {
152419,
152420,
},
["Bipsis schlingernde Scholle"] = {
152421,
},
["Rafting Visual (Ice)"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["Fortschrittsbalken"] = {
152433,
180725,
185663,
188629,
},
["Fortschrittsbalken auffüllen"] = {
152435,
},
["Eiserne Horde beschwören"] = {
152436,
152450,
152454,
152459,
154642,
156695,
164467,
164472,
},
["Forcecast Summon Iron Horde Wave 1"] = {
152437,
},
["Fortschrittsbalken abbrechen"] = {
152438,
},
["Bastion Rise: Nuke Client-Side Scene"] = {
152444,
},
["Bastion Rise: Client-Side Fire Scene Controller"] = {
152445,
},
["Hammerkrater"] = {
152446,
152449,
152458,
152472,
},
["Versperrte Sicht"] = {
152447,
152448,
152452,
173640,
268283,
},
["Forcecast Summon Iron Horde Wave 2"] = {
152451,
},
["Heilendes Licht"] = {
152453,
196809,
196817,
198930,
198931,
276724,
430981,
1224761,
},
["Forcecast Summon Iron Horde Wave 3"] = {
152455,
},
["Forcecast Summon Iron Horde Boss Wave"] = {
152460,
},
["Crushto Dies Last"] = {
152463,
},
["Send General Trigger 42"] = {
152464,
},
["Fortschrittsanzeige auffüllen"] = {
152465,
},
["Tuning Machine"] = {
152466,
},
["Bastion Rise: Fires Scene"] = {
152467,
},
["Summon Visual Bunny"] = {
152473,
},
["Forcecast Summon Visual Bunny"] = {
152474,
},
["Feuerzornprüfung"] = {
152475,
152604,
152664,
},
["Visual Bunny"] = {
152477,
152482,
},
["Blöcke in der Nähe wegschaffen"] = {
152479,
},
["Big Lightning Visual"] = {
152483,
},
["Blitzfinale"] = {
152485,
},
["Clear Elekk Lake Visual Bunny"] = {
152487,
},
["Forcecast Clear Elekk Lake Visual Bunny"] = {
152488,
},
["Ölspritzer"] = {
152490,
331422,
473910,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Bombensäckchen"] = {
152496,
152497,
152507,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Powerup - Area Trigger - Checkpoint - OnSpawn"] = {
152504,
},
["Cannot Mine Aura"] = {
152505,
},
["Powerup Visual - Checkpoint"] = {
152506,
},
["Powerup - Generic Effect - no zap"] = {
152509,
},
["Trophäe des Gronnjägers"] = {
152510,
152512,
152513,
152514,
},
["Zurückziehen"] = {
152511,
268752,
312622,
423199,
},
["Schwarzpulver"] = {
152520,
216230,
319175,
319178,
319190,
1269565,
1269634,
},
["Cosmetic - Autoattack Override - 1H Melee Attack"] = {
152522,
},
["Cosmetic - 1H Melee Attack Mainhand"] = {
152523,
},
["Cosmetic - 1H Melee Attack Offhand"] = {
152524,
},
["Vorräte verbrannt"] = {
152525,
},
["Lager verbrannt"] = {
152527,
},
["Withdraw Eligible Ping"] = {
152529,
},
["Streichholzschnipper"] = {
152536,
152537,
152596,
},
["Öltopf"] = {
152541,
152546,
},
["Check Point Invis, Blue"] = {
152543,
},
["Check Point Invis, Green"] = {
152544,
},
["Check Point Invis, Red"] = {
152545,
},
["Check Point Invis, Purple"] = {
152547,
},
["Check Point Invis, End"] = {
152549,
},
["Summon Skreek on Red (Y'kish Owl)"] = {
152551,
},
["Ölbedeckte Füße"] = {
152553,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Balanceverlust"] = {
152556,
346038,
},
["Shadow Ritual 2"] = {
152557,
},
["Schwarzes Energieloch"] = {
152558,
152588,
},
["Barrikadenfeuer"] = {
152559,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Flüchtlingssorgen"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["Beschützer von Karabor suchen"] = {
152572,
},
["Kill Command: Gore"] = {
152575,
},
["Movement Update"] = {
152576,
},
["Magmolatus Dies Last"] = {
152582,
},
["Sturzgefahr"] = {
152583,
},
["Verbleibende Zeit"] = {
152585,
230872,
230885,
230886,
230887,
231668,
232557,
293510,
452815,
},
["Aschlingzerquetschen"] = {
152586,
},
["Gas geben"] = {
152597,
152720,
296817,
298626,
298651,
299057,
299060,
299164,
299261,
},
["Kill Command: Trample"] = {
152602,
},
["Show Race History"] = {
152616,
},
["Get the Ogre: Chain to Rangari D'kaan"] = {
152638,
},
["Kill Command: Swoop"] = {
152640,
},
["Landarbeiterwarnung"] = {
152641,
},
["Pflanzenangreifer"] = {
152646,
},
["Cosmetic - Kick"] = {
152648,
},
["Eingesperrtes Kleintier"] = {
152651,
152653,
},
["Self Destruction: Play Scene"] = {
152652,
},
["Self Destruction: Thaelin's Cower - QZ-S 1 Aura Vision Rq'd"] = {
152655,
},
["Gewehrschild"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["Schildexplosion"] = {
152660,
152716,
204208,
312872,
},
["Waffen der Eisernen Horde"] = {
152666,
152675,
},
["Grollhuf beschwören"] = {
152667,
},
["Hauerfeger"] = {
152668,
152669,
152670,
},
["Cancel Dorogg Encounter Secondary Condition Aura"] = {
152671,
},
["Self Destruction: Client-Side Fire Scene Controller"] = {
152673,
},
["Start Lap"] = {
152676,
},
["Schildexplosionstritt"] = {
152677,
},
["Zaunpfahl zerstören"] = {
152678,
},
["Rückhandschmetterschlag"] = {
152679,
},
["Gronnkette"] = {
152680,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Shadow Rune 1"] = {
152684,
170037,
},
["Schmetterhieb"] = {
152689,
152697,
152698,
152700,
152701,
152702,
152703,
152708,
163182,
178493,
217325,
224512,
260177,
262004,
272710,
272711,
272712,
272713,
278222,
286763,
288421,
288496,
310614,
317231,
329908,
355950,
1312084,
},
["Shadow Rune 2"] = {
152691,
170036,
},
["In Sicherheit springen"] = {
152692,
199247,
199248,
284095,
286123,
},
["Shadow Rune 3"] = {
152695,
170038,
},
["Self Destruction: Prototype Fires Scene"] = {
152699,
},
["Purple Dark Banish State"] = {
152704,
},
["Wooden Explosion (Smaller)"] = {
152705,
161458,
},
["Lasst frei den Gronn"] = {
152706,
},
["Wird angegriffen"] = {
152714,
262230,
268428,
274901,
282669,
288752,
},
["Gronnausrüstung sabotieren"] = {
152715,
},
["Summon Red Saberon Servent Snip Scene (Jp3)"] = {
152719,
},
["Summon Saberon Holding Red 000 (Jp3)"] = {
152721,
},
["Summon Saberon Holding Red 001 (Jp3)"] = {
152722,
},
["Summon Saberon Holding Red 002 (Jp3)"] = {
152723,
},
["Aufschlitzender Schlag"] = {
152724,
1288485,
1288486,
},
["Sprungbooster"] = {
152725,
},
["Eisernen Öler beschwören"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Ride Vehicle (Pacify)"] = {
152731,
},
["Leerensingularität"] = {
152732,
152736,
152737,
152743,
152752,
},
["Kill Cultists Transform"] = {
152733,
152738,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Sacrifice: Completion Spell"] = {
152739,
},
["Free Yrel: Unarmored 01"] = {
152740,
},
["Gefrorener Impuls"] = {
152746,
194909,
195750,
},
["Eiserner Ansturm"] = {
152747,
152754,
152766,
152798,
152912,
153011,
254162,
254163,
254164,
},
["Reittierverbundenheit"] = {
152751,
152936,
152957,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["Gerüsteter Peon"] = {
152758,
},
["Todeswindungen"] = {
152759,
180224,
180225,
180820,
182381,
182382,
207655,
207656,
229026,
229028,
229029,
229030,
229031,
249148,
249149,
272796,
278659,
278941,
1232221,
},
["Powerup - Area Trigger - Pitstop - OnSpawn"] = {
152760,
},
["[UNBENUTZT]Kriegsnebelmaschinen: Quest abgeschlossen/Abbrechen"] = {
152761,
},
["DEFEKT"] = {
152762,
177394,
},
["Powerup Visual - Pitstop - Rocketeer Basic"] = {
152763,
},
["Powerup Visual - Pitstop - Wanderluster Standard"] = {
152764,
},
["Mod Scale 135-150%"] = {
152765,
},
["Sah'rhee in Geistgestalt"] = {
152767,
},
["Fütterungszeit"] = {
152774,
179382,
181936,
181938,
181939,
181940,
181941,
181942,
185199,
185200,
212364,
212373,
212375,
213143,
214275,
214305,
214311,
243833,
244020,
274235,
327027,
327039,
327085,
327086,
327089,
360903,
360904,
360905,
360908,
372803,
1228451,
1228468,
1228470,
1228471,
},
["Ogre Ogre Burning Bright"] = {
152775,
},
["Gronnate"] = {
152777,
152778,
},
["Begrüßung"] = {
152779,
152780,
152892,
307890,
},
["Aspekt des Wächters"] = {
152782,
},
["Talbuk beschwören"] = {
152783,
},
["Scale Gronn"] = {
152784,
},
["Gronnreiter beschwören"] = {
152788,
},
["Mod Scale 65-80%"] = {
152790,
},
["Überwältigend"] = {
152791,
152794,
358347,
},
["Gronn stehlen"] = {
152793,
},
["Send Event"] = {
152795,
152802,
152810,
152924,
152926,
152928,
153619,
153633,
153682,
153729,
154141,
154156,
154364,
154366,
154388,
154404,
154704,
154707,
154710,
154770,
155537,
155541,
155547,
155804,
155887,
156024,
156616,
156794,
156808,
156809,
156812,
156813,
156873,
156929,
157046,
157499,
157500,
157565,
158129,
158551,
158552,
158561,
158572,
158582,
158583,
158650,
158651,
158793,
158865,
158868,
159476,
159498,
159764,
159767,
159976,
160023,
160831,
161046,
161047,
161051,
161054,
161055,
161058,
161463,
161490,
161491,
161492,
161743,
161754,
162556,
162564,
162635,
162790,
163380,
163548,
163549,
164382,
164386,
164475,
164633,
164658,
164661,
164679,
164680,
164970,
164992,
165157,
165172,
165270,
165852,
165856,
165992,
166410,
166411,
166412,
166776,
166777,
167658,
167662,
167743,
168053,
168055,
168152,
168220,
168221,
168268,
168497,
168818,
168917,
169296,
169314,
169323,
169347,
169618,
169619,
169915,
169947,
170948,
173198,
173970,
174012,
175081,
179305,
180497,
181030,
181109,
181110,
181111,
181898,
182386,
182394,
182396,
182397,
182402,
182403,
182553,
182555,
183177,
183178,
183184,
183186,
183380,
183382,
183387,
183388,
183714,
183716,
184208,
186395,
186664,
186707,
187046,
188834,
189678,
191345,
191356,
196066,
196399,
196825,
196826,
196886,
196887,
197120,
197337,
197338,
197339,
197340,
197519,
197770,
199316,
199326,
199605,
199632,
199757,
200096,
201320,
202280,
202492,
202962,
204124,
204129,
204130,
204131,
204191,
204193,
204194,
204200,
204202,
204203,
204322,
204323,
204325,
204326,
204815,
205130,
205193,
205194,
205195,
207467,
207568,
207570,
207950,
208312,
208315,
208316,
208317,
208324,
208491,
208496,
208982,
209101,
209815,
209975,
210200,
210527,
210530,
212651,
214943,
215091,
215574,
215577,
215579,
228349,
228544,
228580,
229505,
229715,
229719,
232764,
232824,
232914,
233148,
233425,
234407,
234590,
234593,
234595,
234832,
243678,
244082,
244083,
244119,
244563,
246788,
247265,
247295,
247297,
247299,
247903,
247907,
247979,
248109,
248388,
248391,
248393,
248613,
248708,
248710,
248717,
250371,
250860,
251001,
251168,
251169,
251991,
251996,
251997,
252657,
254004,
254096,
254371,
254938,
255347,
255348,
255353,
255355,
255356,
255357,
255358,
255359,
256412,
256426,
256431,
256448,
257009,
257796,
258129,
258392,
259924,
260236,
260238,
260239,
260298,
260299,
260346,
260424,
260499,
260500,
260501,
260502,
260743,
260744,
260745,
260746,
260747,
260748,
262352,
262353,
262354,
262355,
262356,
262452,
262453,
263726,
263968,
264414,
264852,
264853,
264854,
264856,
264978,
264979,
264980,
264981,
269196,
269385,
272141,
272328,
274620,
274652,
274653,
274654,
274655,
274656,
274657,
274658,
274659,
274660,
274661,
274662,
274663,
276670,
277727,
280804,
281552,
281618,
281619,
281623,
281624,
281671,
281717,
282693,
282696,
283639,
283788,
283841,
284746,
284982,
286307,
286677,
287529,
297926,
298560,
301732,
301733,
302541,
305568,
306450,
314781,
317028,
317036,
319270,
319561,
320292,
326117,
326119,
326687,
326688,
328598,
331739,
332286,
333592,
333665,
335405,
340610,
341376,
344062,
381345,
398596,
},
["Trigger"] = {
152796,
152803,
152811,
152925,
152927,
152929,
154138,
154602,
154603,
154604,
187509,
203723,
281335,
},
["Forcecast"] = {
152797,
152804,
152826,
153406,
154338,
154342,
154387,
154408,
155805,
156811,
156815,
156874,
},
["Leerenvortex"] = {
152800,
152801,
316754,
316755,
},
["Free Yrel: Unarmed"] = {
152805,
},
["Instabiles Magma"] = {
152806,
},
["Sklavenmeister Ok'mok"] = {
152807,
153168,
155875,
},
["Klappernde Knochen"] = {
152816,
192557,
274036,
},
["Schattenwort: Gebrechlichkeit"] = {
152819,
},
["Rescue Talbuk: Interaction Spell"] = {
152820,
},
["Invisible Man Transform"] = {
152821,
187027,
195056,
207185,
284366,
},
["Eisengronn stehlen"] = {
152823,
},
["Zusammentreiben"] = {
152825,
207413,
210112,
210113,
245298,
245305,
247989,
},
["Mod Scale 20-30%"] = {
152827,
},
["Vergesslich"] = {
152828,
},
["Verderbtes Heiltotem beschwören"] = {
152830,
},
["Corrupted Healing Totem Aura"] = {
152833,
},
["Heilung des verderbten Heiltotems"] = {
152834,
},
["CC Check"] = {
152844,
},
["Free Yrel: Setting It Up - Summon Cosmetic Slavemaster Ok'mok"] = {
152846,
},
["Break CC"] = {
152851,
},
["Spineling Crevice: Chain to Rangari D'kaan"] = {
152857,
},
["Talador Scene - Beach Explosions"] = {
152861,
},
["Im Schatten des Raben"] = {
152862,
},
["Gewaltige Magmaexplosion"] = {
152864,
178676,
},
["Danger Detector"] = {
152874,
},
["Gefahrenzone"] = {
152875,
259700,
259701,
259702,
259704,
275039,
418218,
},
["Lasso"] = {
152876,
163315,
163610,
163611,
172527,
172528,
172551,
173686,
174070,
248722,
420910,
420912,
420914,
1218551,
1218555,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["Talbuks zusammentreiben"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["Selbsteinklappender Gleiter"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["Saberontarnung"] = {
152891,
},
["Solarheilung"] = {
152893,
},
["Throw Y'kish Potion (JP3)"] = {
152895,
},
["Free Yrel: Force Reaction Controller"] = {
152898,
},
["Sklavenverkleidung"] = {
152899,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Self-wrapping Glider Initial"] = {
152901,
},
["Ausrangierten Eisenschredder beschwören"] = {
152903,
152904,
161488,
161489,
},
["Luftschmuckstück herstellen"] = {
152906,
},
["Post Turn Update"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["Allgemeine Massenbannung"] = {
152910,
},
["Auto-Detecting Parachute - Can Use Cooldown"] = {
152915,
},
["Beldos beschwören"] = {
152920,
153403,
153404,
153446,
},
["Free Yrel: Unarmored 02"] = {
152922,
},
["Free Yrel: Unarmored 03"] = {
152923,
},
["Summon Greatscar Opening Snip Scene"] = {
152931,
},
["Geschmolzener Griff"] = {
152941,
},
["Reinvoke Powerup"] = {
152942,
},
["Lassobooster"] = {
152943,
315643,
316043,
},
["Geheiligter Stoß"] = {
152954,
163559,
163583,
165064,
165065,
169705,
},
["Reißnarbes Angriff"] = {
152956,
},
["Gazlowes Lösung"] = {
152958,
},
["You Can Summon Gazlowe's Solution"] = {
152959,
177843,
},
["Seelenverzerrung"] = {
152960,
},
["Fallende Trümmer"] = {
152963,
152965,
152966,
152967,
162579,
162580,
162583,
162585,
162590,
193267,
193270,
193271,
193273,
198717,
198719,
202059,
202063,
202066,
202092,
202093,
202094,
251059,
259763,
259765,
259766,
304203,
306526,
306529,
349997,
350008,
365802,
365810,
369212,
415506,
415537,
436848,
436849,
452018,
452019,
1286885,
1297940,
1297942,
1297943,
},
["Explosive Gasnova"] = {
152968,
},
["Druckwellenauswirkung"] = {
152969,
},
["Bissattacke"] = {
152971,
152972,
},
["Unorthodoxe Existenz"] = {
152976,
},
["Wärterquest annehmen"] = {
152977,
},
["Seele zerfetzen"] = {
152979,
},
["You Can't Summon Gazlowe's Solution"] = {
152980,
152981,
},
["Saboteur"] = {
152983,
},
["Autokanone bereit"] = {
152984,
},
["Überschalten"] = {
152985,
},
["Explosion Wind Impact + Vertical Plume"] = {
152986,
154943,
},
["Sturm des Zerstörers"] = {
152987,
161121,
167819,
167935,
177380,
},
["Letzte Riten"] = {
152992,
174559,
175550,
210226,
210321,
210322,
218425,
218604,
245610,
245622,
304129,
1259482,
1259483,
1264234,
},
["Holy Fill Precast"] = {
152993,
},
["Verteidiger beschwören"] = {
152994,
152996,
244947,
318031,
},
["Verteidigerin beschwören"] = {
152995,
152997,
},
["Keule werfen"] = {
153003,
},
["Spellbar Cast Visual"] = {
153004,
},
["Geheiligtes Licht"] = {
153006,
153024,
156746,
},
["Seelenheil"] = {
153007,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["Fallender Staub"] = {
153019,
288603,
456177,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 02 (JP3)"] = {
153022,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 03 (JP3)"] = {
153023,
},
["Aufbewahrter Booster"] = {
153025,
},
["Verteidigungskonstrukt von Auchindoun"] = {
153030,
156885,
156887,
156890,
156893,
},
["Thurible State"] = {
153031,
},
["Zurückgewonnene Seele"] = {
153033,
},
["Fallender Staub mit Felsen"] = {
153036,
},
["Ziel: Maximale Feuerkraft"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["Brandschatzen und plündern"] = {
153055,
},
["Mauer durchbrechen"] = {
153059,
},
["Ihr seid unwürdig"] = {
153060,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Fels zerstören"] = {
153062,
},
["Ihr seid würdig"] = {
153063,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["Dampfkraft"] = {
153066,
},
["Leerenverwüstung"] = {
153067,
153068,
153070,
153072,
313787,
},
["Powerup Visual - Dash, Grabbed"] = {
153069,
},
["Powerup Visual - Heal, Grabbed"] = {
153071,
},
["Funktionierenden Eisenschredder beschwören"] = {
153073,
153074,
},
["Powerup Visual - Shield, Grabbed"] = {
153075,
},
["Weihrauchschwenker betreten"] = {
153076,
},
["Raschelndes Gebüsch"] = {
153077,
153102,
153103,
},
["Todesstachel"] = {
153079,
153089,
162696,
354731,
364926,
},
["Powerup Visual - Fork, Grabbed"] = {
153080,
},
["Powerup Visual - Super Jump, Grabbed"] = {
153082,
},
["Powerup Visual - Rocket, Grabbed"] = {
153085,
},
["Powerup Visual - Blink, Grabbed"] = {
153086,
},
["Powerup Visual - Random, Grabbed"] = {
153087,
},
["Hinter dem Spiegel"] = {
153088,
},
["Powerup Visual - Drive, Grabbed"] = {
153090,
},
["Trigger Elekk Attacks"] = {
153091,
},
["Einflüsterungen des dunklen Sterns"] = {
153093,
153094,
},
["Fog of War Machines: Summon Smoke"] = {
153095,
},
["Powerup Visual - Back Jump, Grabbed"] = {
153096,
},
["Powerup Visual - Shrink, Grabbed"] = {
153097,
},
["Powerup Visual - Wander Cloud, Grabbed"] = {
153098,
},
["Powerup Visual - Loot, Grabbed"] = {
153099,
},
["Powerup Visual - Loot - Wander Cloud, Grabbed"] = {
153100,
},
["Powerup Visual - Loot - Jump Back, Grabbed"] = {
153101,
},
["Chakram Appearance"] = {
153105,
},
["Morph Last"] = {
153122,
},
["Gronn Theft Autocannon - Clean-uP"] = {
153126,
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
["Violette Schattenflut"] = {
153136,
},
["Vier Winde"] = {
153139,
156634,
156636,
166623,
166664,
},
["Barum and Melani Escape: Begin"] = {
153140,
},
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Cosmetic - Orc Male Carrying Frostwind Rock A01"] = {
153144,
},
["Barum and Melani Escape: Summon Melani"] = {
153145,
},
["Ölig"] = {
153146,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Summon Clickable Quest Box"] = {
153149,
153150,
153151,
},
["Train Depot/Pipeworks Choice"] = {
153152,
153156,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Rückzug!"] = {
153157,
191436,
191437,
191439,
},
["Free Yrel: Proving Your Worth - Quest Accept"] = {
153158,
},
["What the Draenei Found: Accept"] = {
153159,
},
["Dampfschlot"] = {
153160,
437107,
452882,
1286890,
1286892,
1286893,
1286894,
1294228,
1294231,
1294232,
},
["Cosmetic - Chains (Base -> Left Hand) - Breaks On Combat"] = {
153166,
},
["Cosmetic - Chains (Base -> Right Hand) - Breaks On Combat"] = {
153167,
},
["Free Yrel: Tracking Her Down - Summon Cosmetic Slavemaster Ok'mok"] = {
153169,
},
["Y'kish schließt sich der Gruppe an"] = {
153171,
},
["Kill Credit - Gorgrond - Giant Cauldron - Y'kish the Wingless Quest - Kill Credit (JP3)"] = {
153172,
},
["Gerfrorener Impuls"] = {
153173,
},
["Summon Swiftshadow Taxi (Jp3)"] = {
153174,
},
["Brennendes Schrapnell"] = {
153175,
153176,
153180,
153181,
153208,
153211,
153249,
170804,
188893,
257308,
460391,
460407,
460415,
460416,
460624,
460625,
},
["Gerupfte Flügel"] = {
153177,
153178,
171432,
},
["Launch Wander Cloud Variable Dest"] = {
153179,
},
["Cosmetic - Dwarf Male Carrying Frostwind Rock A01"] = {
153182,
},
["Summon Ancestors"] = {
153184,
},
["Cosmetic - Dwarf Female Carrying Frostwind Rock A01"] = {
153185,
},
["Cosmetic - Worgen Male Carrying Frostwind Rock A01"] = {
153186,
},
["Cosmetic - Worgen Female Carrying Frostwind Rock A01"] = {
153187,
},
["Cosmetic - Orc Female Carrying Frostwind Rock A01"] = {
153188,
},
["Niederen Arakkoa beschwören"] = {
153190,
170798,
},
["Aura"] = {
153192,
158030,
164341,
164488,
172749,
425472,
1231439,
},
["Unshackled: Slave Carrying Rock Master"] = {
153193,
},
["Unshackled: Cancel Slave Carrying Rock"] = {
153194,
},
["Aufseher"] = {
153195,
154368,
},
["Ader abbauen"] = {
153196,
153198,
155079,
},
["Aufsicht"] = {
153197,
253738,
253877,
253879,
253882,
253885,
253886,
253887,
287364,
287366,
287367,
287495,
288317,
288323,
355989,
355991,
},
["Arkane Zone"] = {
153199,
157852,
},
["Dolchsturz"] = {
153200,
153216,
153225,
153232,
153236,
153240,
153335,
153369,
153370,
153373,
},
["Vertikale Linie"] = {
153205,
},
["Horizontale Linie"] = {
153206,
},
["Line Triggered"] = {
153207,
},
["Verwüstergeschoss"] = {
153215,
153229,
153230,
153242,
153246,
153767,
153768,
},
["Abandon Your Vehicle"] = {
153217,
},
["Tarnungsstaub beschwören"] = {
153218,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Orc beschwören"] = {
153220,
153221,
153222,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Tiefer Biss"] = {
153226,
},
["Defiiled Burial Site"] = {
153238,
},
["Free Yrel: Tracking Her Down - PC Area Trigger"] = {
153241,
},
["Centipede Invisible Transfrom (JP3)"] = {
153250,
},
["Raketensalve"] = {
153251,
153253,
286295,
},
["Search and Rescue: Interaction Spell"] = {
153252,
},
["Free Yrel: Tracking Her Down - Quest Accept 01"] = {
153254,
},
["Free Yrel: Tracking Her Down - Quest Accept 02"] = {
153255,
},
["Beldos' Tapferkeit"] = {
153258,
},
["Geschliffener Kristall"] = {
153260,
},
["Muuras Segen"] = {
153261,
},
["Polierter Kristall"] = {
153262,
},
["Send General Trigger"] = {
153263,
153264,
153287,
153288,
154983,
157295,
175016,
175073,
175079,
175080,
175211,
175213,
175214,
175249,
},
["Harmonischer Kristall"] = {
153265,
},
["Krypta ausheben"] = {
153268,
153275,
},
["Weich"] = {
153270,
},
["Objekt zerstören"] = {
153274,
175001,
383138,
},
["Exhume the Crypts"] = {
153276,
},
["Slain Boss Cosmetic (Dead)"] = {
153277,
},
["Pfad des Lichts"] = {
153278,
},
["Schwarzeisenbrocken abbauen"] = {
153279,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["Illonas Verschlagenheit"] = {
153284,
},
["Dampfkraft gewähren"] = {
153290,
},
["Unheilvolles Abbild beschwören"] = {
153291,
153321,
},
["Leerenauffüllung"] = {
153295,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 01"] = {
153298,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 02"] = {
153299,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 02"] = {
153300,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 01"] = {
153301,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 02"] = {
153302,
},
["Chain From Post"] = {
153303,
},
["Summon My Chain"] = {
153304,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 01"] = {
153305,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 02"] = {
153306,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 01"] = {
153307,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 02"] = {
153308,
},
["Sabotageschuss"] = {
153310,
},
["Windwall"] = {
153311,
153314,
153315,
153593,
153594,
153759,
191032,
261468,
261470,
261471,
261472,
261473,
261474,
261934,
261936,
288700,
288701,
288702,
288703,
288704,
288705,
385911,
},
["Kettenpfahl"] = {
153313,
},
["Opfergrube"] = {
153316,
153318,
153333,
153334,
153353,
153382,
153384,
},
["Münzen fallenlassen"] = {
153319,
178986,
},
["Verlorene Münzen"] = {
153322,
},
["Aggro Trigger"] = {
153325,
167892,
},
["Hochexplosive Fackel werfen"] = {
153327,
},
["Keulenhieb"] = {
153331,
},
["Leerenschutz"] = {
153332,
1233960,
1259118,
},
["Totgewalzt"] = {
153336,
153340,
},
["Goo Flow State Purple"] = {
153338,
},
["Eisenhammer"] = {
153341,
},
["Eiserne Muskete"] = {
153342,
},
["Free Yrel: PC Chain to Ok'mok"] = {
153345,
},
["Fallschirm abbrechen"] = {
153347,
339157,
},
["Harmonische Energie"] = {
153348,
153349,
},
["Free Yrel: Tracking Her Down - Quest Abandon"] = {
153350,
},
["Besen beschwören"] = {
153355,
233158,
236458,
342988,
1261661,
},
["Ping Broom"] = {
153359,
},
["Free Yrel: Tracking Her Down - Mining Blackiron Rock - Cover"] = {
153361,
},
["Launch Wander Cloud - Find Target"] = {
153367,
},
["Launch Wander Cloud Fixed Dest"] = {
153374,
},
["Tailthrasher Basin: Summon Cosmetic Rangari D'kaan"] = {
153375,
},
["Gong läuten"] = {
153376,
},
["Yrel"] = {
153377,
154197,
},
["Angriffstausendfüßer beschwören"] = {
153378,
},
["Yrel beschwören"] = {
153381,
154196,
155895,
155956,
158594,
158617,
158761,
160216,
161108,
162562,
168823,
169241,
169477,
172897,
},
["Seltsame Purpurenergie"] = {
153383,
153388,
},
["Rennreagenzien"] = {
153385,
153387,
},
["Summon Ostrich Attack (Jp3)"] = {
153390,
},
["Flammenvorhang"] = {
153392,
153396,
153400,
213448,
213449,
213450,
},
["Sprung zu Gefahr"] = {
153397,
},
["Transition"] = {
153399,
},
["Debug - Garrison - Create Townie, Female"] = {
153402,
},
["Free Yrel: Tracking Her Down - Cancel PC Chain to Ok'mok"] = {
153408,
},
["Bombentimer"] = {
153409,
1299973,
},
["Test Shadow Bolt Volley"] = {
153410,
},
["Schattenzauberschutz"] = {
153415,
177763,
301676,
},
["Dampfkraft beseitigen"] = {
153417,
},
["Free Yrel: Escape! - Summon Cosmetic Yrel"] = {
153424,
},
["Live Centipede Item Push"] = {
153427,
},
["Can See Sparkles"] = {
153428,
},
["Glitzernde Wächtereier"] = {
153429,
},
["Gesegneter Boden"] = {
153430,
161457,
289655,
289657,
357481,
387479,
387480,
387486,
387795,
411372,
411374,
425556,
},
["Free Yrel: Escape! - Quest Accept 01"] = {
153435,
},
["Free Yrel: Escape! - Quest Accept 02"] = {
153436,
},
["Free Yrel: Escape! - Yrel's Armor"] = {
153438,
},
["Greatscar Sleep Visual"] = {
153447,
},
["Cosmetic Channel 01"] = {
153448,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 01"] = {
153449,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 02"] = {
153450,
},
["Cosmetic Channel 02"] = {
153451,
},
["Summon Swiftshadow Attack Bird(Jp3)"] = {
153455,
},
["Free Yrel: Escape! - Quest Abandon"] = {
153462,
},
["Launch Gorgrond Finale Scenario (H)"] = {
153468,
},
["Debug - Garrison - Remove Townie"] = {
153469,
},
["Schädelbrecher"] = {
153470,
160690,
187486,
211810,
300296,
316609,
369790,
369791,
369792,
1280158,
},
["Debug - Garrison - Remove Townie, 5"] = {
153471,
},
["Debug - Garrison - Spellbar - NPCs"] = {
153472,
},
["Debug - Garrison - Create Townie, Spread, Female"] = {
153473,
},
["Debug - Garrison - Create Townie, Multi"] = {
153474,
},
["Cosmetic Shadow Channel (Left Hand)"] = {
153476,
},
["Cosmetic Shadow Channel (Right Hand)"] = {
153479,
},
["Cosmetic Soul Missiles 01"] = {
153482,
},
["Dungeon abgeschlossen"] = {
153483,
},
["Cosmetic Soul Missiles 02"] = {
153484,
},
["Stinkender Auswurf"] = {
153485,
153496,
153680,
153681,
1306381,
1308862,
},
["Seele zurückfordern"] = {
153486,
153487,
154921,
154925,
362091,
},
["Eiserner Himmelsjäger"] = {
153489,
},
["Lavawerferrucksack"] = {
153490,
},
["Sklaventreiberschlüssel"] = {
153491,
},
["Die Rache ist mein"] = {
153492,
},
["Mirror Image"] = {
153493,
166901,
166968,
177699,
185339,
},
["Bösartiger Aufprall"] = {
153499,
},
["Teufelspfütze"] = {
153500,
153616,
180863,
183141,
183142,
184067,
184235,
184242,
184246,
184626,
184991,
185011,
186290,
189106,
230348,
233294,
233596,
233597,
234330,
236969,
236971,
252170,
},
["Remove Reagents"] = {
153502,
},
["Aggrobots beschwören"] = {
153503,
153801,
},
["Summon Distraction Dummy, powermonger,  N"] = {
153504,
},
["Summon Distraction Dummy, powermonger, NE"] = {
153505,
},
["Summon Distraction Dummy, powermonger, NW"] = {
153506,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Powerup Visual - Blank"] = {
153520,
},
["Sonnenschmuckstück herstellen"] = {
153521,
},
["Zyklonschmuckstück herstellen"] = {
153522,
},
["Pestspucker"] = {
153524,
197785,
201835,
270549,
},
["Free Yrel: Escape! - Maraad's Ready State - QZ-S 1 Aura Vision Rq'd"] = {
153532,
},
["Free Yrel: Escape! - Cancel See Maraad's Ready State"] = {
153533,
},
["Free Yrel - Slaves in Line Chains"] = {
153534,
},
["Stammesstein"] = {
153539,
153540,
153541,
153542,
153543,
},
["Powerup Visual - Pitstop - Tallstrider Basic"] = {
153552,
},
["Tallstrider, Basic Aura"] = {
153566,
},
["Free Yrel: Escape! - D'kaan Summon Controller"] = {
153567,
},
["Free Yrel: Escape! - Summon Cosmetic D'kaan"] = {
153569,
},
["Spellbar - Wanderluster, Tallstrider"] = {
153570,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 01"] = {
153571,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 02"] = {
153572,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Basic"] = {
153573,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Basic"] = {
153575,
},
["Powerup Visual - Pitstop - Powermonger, Tallstrider Basic"] = {
153576,
},
["Pfeile"] = {
153579,
153580,
286081,
286082,
286089,
},
["Leuchtschritt"] = {
153592,
},
["Kometenhagel"] = {
153595,
153596,
167352,
167361,
216316,
216330,
216332,
216337,
223330,
223331,
228601,
242208,
242210,
242216,
285120,
285126,
285127,
287309,
287313,
287325,
287330,
287405,
320772,
320774,
320775,
320784,
321949,
321951,
321953,
321956,
322478,
326670,
326674,
326675,
329877,
329879,
438609,
1247777,
},
["Von D'kaan anvisiert"] = {
153601,
},
["Eisernen Reiter beschwören"] = {
153603,
},
["Purge of Grommar: Black Powder Keg - Explosion - Scalable 6.0"] = {
153615,
},
["Wind Ramp A"] = {
153622,
},
["Leerenketten"] = {
153624,
153980,
},
["Stahlblitz"] = {
153642,
166996,
169414,
},
["Winterwespengift heilen"] = {
153669,
154882,
154884,
154887,
},
["Steinsturm"] = {
153670,
153671,
153672,
153708,
153720,
269706,
269711,
1261266,
1261267,
1261268,
1261303,
},
["Gehärtete Rüstung"] = {
153674,
},
["Raketenrenner"] = {
153675,
179252,
},
["Spellbar - Powermonger, Tallstrider"] = {
153676,
},
["Stiller Selbstmord (Arkan)"] = {
153678,
},
["Send Trigger"] = {
153683,
234064,
},
["Soul Missile Visual"] = {
153684,
},
["Nekrotischer Teer"] = {
153689,
153690,
153691,
153692,
},
["Ketten des Donnerfallgronn (linke Hand)"] = {
153695,
},
["Ketten des Donnerfallgronn (rechte Hand)"] = {
153696,
},
["Zermalmender Biss"] = {
153697,
206795,
343722,
393411,
},
["Wasserrausch"] = {
153699,
},
["Kampf des Donnerfallgronns"] = {
153700,
},
["Draenisches Eisenerz erschaffen"] = {
153702,
},
["Frostwolf beschwören"] = {
153703,
153830,
},
["Boulder Cosmetic"] = {
153704,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["Ausbruch des Donnerfallgronns"] = {
153712,
},
["Wechselhaft"] = {
153714,
},
["Das Licht ihrer Liebe"] = {
153715,
},
["Heiterer Himmel"] = {
153716,
},
["Rennschreiter"] = {
153722,
179283,
179750,
},
["Teufelsfunke"] = {
153725,
153726,
195745,
},
["Fel Spark Periodic Creation"] = {
153727,
},
["Gronn Theft Autocannon: Maintain Draka Summons"] = {
153728,
},
["Schmerzhieb"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
},
["Weinender Landarbeiter"] = {
153738,
154520,
},
["Entkommender Flüchtling"] = {
153740,
153744,
154525,
},
["Pulsierende Batterie"] = {
153741,
153751,
},
["Create Area Trigger"] = {
153745,
180949,
180951,
266929,
292439,
302808,
446897,
},
["Schockpeitsche"] = {
153748,
153750,
},
["Racer, Basic"] = {
153756,
},
["Angriffswarnung"] = {
153758,
},
["Werft"] = {
153760,
},
["Klauen von Argus"] = {
153762,
153764,
153772,
},
["Karmaan beschwören"] = {
153763,
},
["Kräftiger Biss"] = {
153769,
153770,
167945,
},
["Schwarzfelstiegel"] = {
153771,
154111,
},
["Flügelansturm"] = {
153774,
},
["Dämonischer Einbruch"] = {
153775,
153777,
164127,
164128,
},
["Mokriks Bomben"] = {
153776,
},
["Unterstützungsbanner"] = {
153792,
153799,
153803,
174419,
174420,
174421,
303502,
303503,
303506,
},
["Durchbohrte Rüstung"] = {
153795,
167615,
},
["Event Controller Stack Wave 0"] = {
153796,
165332,
},
["Protuberanz beschwören"] = {
153810,
},
["Silbererz erschaffen"] = {
153811,
},
["Zinnerz erschaffen"] = {
153812,
},
["Golderz erschaffen"] = {
153813,
},
["Eisenerz erschaffen"] = {
153814,
},
["Thoriumerz erschaffen"] = {
153815,
},
["Echtsilbererz erschaffen"] = {
153816,
},
["Mithrilerz erschaffen"] = {
153817,
},
["Teufelseisenerz erschaffen"] = {
153818,
},
["Adamantiterz erschaffen"] = {
153819,
},
["Eterniumerz erschaffen"] = {
153820,
},
["Khoriumerz erschaffen"] = {
153821,
},
["Kobalterz erschaffen"] = {
153822,
},
["Saroniterz erschaffen"] = {
153823,
},
["Obsidiumerz erschaffen"] = {
153824,
},
["Elementiumerz erschaffen"] = {
153825,
},
["Pyriterz erschaffen"] = {
153826,
},
["Korona"] = {
153827,
160964,
165288,
169810,
},
["Sonnenkranz"] = {
153828,
},
["Klebegranate"] = {
153833,
153886,
153889,
153891,
168655,
168659,
168804,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Stack Wave 1"] = {
153836,
165343,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Schlangenzunge erschaffen"] = {
153838,
},
["Urflechte erschaffen"] = {
153839,
},
["Arthas' Tränen erschaffen"] = {
153840,
},
["Azsharas Schleier erschaffen"] = {
153841,
},
["Blindkraut erschaffen"] = {
153842,
},
["Wilddornrose erschaffen"] = {
153843,
},
["Beulengras erschaffen"] = {
153844,
},
["Aschenblüte erschaffen"] = {
153845,
},
["Brennnessel erschaffen"] = {
153846,
},
["Drachenzahn erschaffen"] = {
153847,
},
["Traumblatt erschaffen"] = {
153848,
},
["Traumwinde erschaffen"] = {
153849,
},
["Erdwurzel erschaffen"] = {
153850,
},
["Blassblatt erschaffen"] = {
153851,
},
["Teufelsgras erschaffen"] = {
153852,
},
["Feuerblatt erschaffen"] = {
153853,
},
["Feuerblüte erschaffen"] = {
153854,
},
["Geisterpilz erschaffen"] = {
153855,
},
["Goldklee erschaffen"] = {
153856,
},
["Goldenen Sansam erschaffen"] = {
153857,
},
["Golddorn erschaffen"] = {
153858,
},
["Grabmoos erschaffen"] = {
153859,
},
["Gromsblut erschaffen"] = {
153860,
},
["Herzblüte erschaffen"] = {
153861,
},
["Eiskappe erschaffen"] = {
153862,
},
["Eisdorn erschaffen"] = {
153863,
},
["Khadgars Schnurrbart erschaffen"] = {
153864,
},
["Königsblut erschaffen"] = {
153865,
},
["Lichblüte erschaffen"] = {
153866,
},
["Lebenswurz erschaffen"] = {
153867,
},
["Maguskönigskraut erschaffen"] = {
153868,
},
["Manadistel erschaffen"] = {
153869,
},
["Bergsilbersalbei erschaffen"] = {
153870,
},
["Netherblüte erschaffen"] = {
153871,
},
["Alptraumranke erschaffen"] = {
153872,
},
["Lila Lotus erschaffen"] = {
153873,
},
["Zottelkappe erschaffen"] = {
153874,
},
["Trauermoos erschaffen"] = {
153875,
},
["Sturmwinde erschaffen"] = {
153876,
},
["Würgetang erschaffen"] = {
153877,
},
["Sonnengras erschaffen"] = {
153878,
},
["Flitzdistel erschaffen"] = {
153879,
},
["Talandras Rose erschaffen"] = {
153880,
},
["Terozapfen erschaffen"] = {
153881,
},
["Tigerlilie erschaffen"] = {
153882,
},
["Schattenjasmin erschaffen"] = {
153883,
},
["Gertenrohr erschaffen"] = {
153884,
},
["Wildstahlblume erschaffen"] = {
153885,
},
["Titanerz erschaffen"] = {
153890,
},
["Debug - Garrison - Create Townie, Male"] = {
153893,
},
["Debug - Garrison - Create Townie, Spread, Male"] = {
153894,
},
["Susanna beschwören"] = {
153900,
153951,
},
["Lebensorchideen mahlen"] = {
153901,
},
["Lebensorchidee"] = {
153902,
},
["Derwisch"] = {
153905,
153907,
261476,
261477,
261478,
261480,
},
["Debug - Garrison - Spellbar - Objects - Loiter"] = {
153910,
},
["Ping Frostwolves"] = {
153911,
153912,
153919,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Debug - Garrison - Create Object, Seat"] = {
153916,
},
["Debug - Garrison - Create Object, Campfire"] = {
153917,
},
["Teleport to 7"] = {
153922,
},
["Aufregen"] = {
153923,
},
["Schmucke Explosion"] = {
153924,
},
["Draenei Waffe geben"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["Flussbestienherz hinzufügen"] = {
153928,
},
["Herz hinzugefügt"] = {
153930,
},
["Metzelschuss"] = {
153931,
},
["Sporenseglergift hinzufügen"] = {
153932,
},
["Gift hinzugefügt"] = {
153933,
},
["Giftrankenwedel hinzufügen"] = {
153934,
},
["Wedel hinzugefügt"] = {
153935,
},
["Schrapnellsturm"] = {
153936,
153941,
153942,
166999,
167000,
167001,
169415,
169416,
169417,
},
["Adam's Hunter's Mark Invisible"] = {
153938,
},
["Growing Aura"] = {
153939,
153940,
},
["Cosmetic - Blue Fog"] = {
153943,
},
["Gefesselte Seele"] = {
153945,
153993,
154002,
154025,
191896,
194119,
312394,
314681,
322675,
341361,
341453,
},
["Play Rulkan Event"] = {
153947,
},
["Shadow Skeleton Aura"] = {
153948,
182400,
},
["Shadow Skeleton Death Aura"] = {
153949,
},
["Free Our Brothers and Sisters: Cosmetic Slap"] = {
153952,
},
["Schotling beschwören"] = {
153953,
153975,
},
["Hinabstürzen"] = {
153954,
153955,
156789,
165845,
},
["Waffe geben"] = {
153956,
154475,
154485,
267503,
267577,
267594,
326069,
329920,
},
["Wedel ausgewählt"] = {
153957,
},
["Bestäubung"] = {
153958,
153965,
153968,
327334,
367181,
},
["Gift ausgewählt"] = {
153959,
},
["Kraut ausgewählt"] = {
153960,
},
["Mokrik explodiert"] = {
153963,
154091,
},
["Save Wolf Home: Cosmetic Combat Attack Slam"] = {
153966,
},
["Herz ausgewählt"] = {
153969,
},
["Mondlichtkraut hinzufügen"] = {
153970,
},
["Teleport to 5"] = {
153972,
},
["Kraut hinzugefügt"] = {
153973,
},
["Debug - Garrison - Create Townie, Blacksmith"] = {
153976,
},
["Stab der Seelen"] = {
153978,
154038,
155848,
},
["Debug - Garrison - Create Object, Blacksmith, Anvil"] = {
153979,
},
["Brandmunition"] = {
153981,
156642,
156765,
159090,
162536,
162541,
173832,
229352,
229354,
264762,
265092,
265097,
265098,
265099,
},
["Mechanischer Weitschreiter"] = {
153982,
},
["Kolosshieb"] = {
153985,
356088,
357146,
357639,
358011,
392366,
412081,
412083,
412317,
412328,
},
["Entrissene Geister"] = {
153991,
153992,
153994,
154000,
174328,
},
["Debug - Garrison - Create Object, Outhouse"] = {
153995,
},
["General Trigger"] = {
153997,
154004,
154005,
154006,
154360,
154601,
154618,
161701,
161708,
161745,
161812,
161853,
161858,
161913,
161949,
162063,
162107,
162464,
162468,
162469,
162492,
162511,
162655,
162721,
162722,
162723,
162724,
162773,
163013,
163014,
163015,
163459,
163461,
164272,
164701,
165252,
175044,
175045,
175046,
175048,
175049,
175050,
175083,
175084,
175201,
175203,
175204,
175205,
175206,
175239,
175242,
175243,
175244,
175251,
175252,
175253,
175254,
175255,
175257,
180738,
180948,
190891,
195316,
197904,
200206,
201232,
204950,
206527,
208624,
232588,
262221,
324873,
345012,
345016,
345017,
345018,
345101,
415411,
},
["Debug - Garrison - Activate Object - Custom 1"] = {
154003,
},
["Give Item - Iron Horde Weapons"] = {
154007,
},
["Ertrunken"] = {
154010,
262262,
},
["Schwarzfelstollwut"] = {
154017,
},
["Kein Entkommen"] = {
154021,
154022,
154024,
167492,
167497,
167498,
167499,
311326,
311327,
315930,
315931,
316437,
318458,
435215,
451204,
451210,
470337,
1244037,
1293941,
1330559,
},
["Blutiges Zerhacken"] = {
154023,
},
["Erdrosselt werden"] = {
154026,
},
["Verteidiger"] = {
154027,
154051,
200373,
200376,
402500,
402678,
},
["Richter"] = {
154028,
154050,
},
["Lichtreflex"] = {
154029,
154031,
154032,
154034,
154044,
156091,
156097,
156099,
165782,
1253531,
1253840,
},
["Kill Credit - Shadowmoon Valley 6.0 - Iron Horde -  Quest: Enslaved Draenei - Kill Credit (JP3)"] = {
154030,
},
["Aufsässiger Geist"] = {
154033,
},
["Dive Bomb Explosion"] = {
154035,
},
["Smart Heal Change"] = {
154036,
},
["Teleport to 12"] = {
154037,
},
["Wildes Zerfleischen"] = {
154039,
154041,
164837,
285893,
285894,
289489,
447429,
447439,
447443,
},
["Thaelin Schwarzamboss rufen"] = {
154040,
154042,
},
["Lodernde Erde"] = {
154043,
},
["Teleport to 3"] = {
154046,
},
["Teleport to 9"] = {
154048,
},
["Zusätzliche Gegner rufen"] = {
154049,
156791,
},
["Magi"] = {
154053,
154056,
},
["Shadow Skeleton Giant Aura"] = {
154054,
},
["Abschirmen"] = {
154055,
158641,
168264,
169075,
365639,
369019,
},
["Teleportlogik"] = {
154057,
},
["Debug - Garrison - Create Object, Blacksmith, Forge"] = {
154061,
},
["Debug - Garrison - Create Object, Blacksmith, Trough"] = {
154062,
},
["Anachoret"] = {
154065,
154082,
},
["Auf Schwarzeisenkanonenfuß reiten"] = {
154071,
},
["Strahl"] = {
154072,
154074,
173303,
173304,
182908,
183062,
193372,
193373,
194180,
194261,
194262,
194272,
194463,
194468,
194523,
194953,
196366,
200077,
200081,
201042,
201043,
202046,
213218,
218431,
218433,
221153,
266972,
266973,
266992,
266993,
266994,
267807,
286503,
286504,
306314,
306904,
306905,
306907,
306908,
306909,
306912,
306913,
306914,
308089,
328370,
328412,
328720,
331216,
331503,
336218,
336482,
336547,
336554,
401173,
406466,
462399,
1252127,
1283607,
1302848,
1302868,
1304835,
1309286,
},
["Shadow Skeleton Giant Death Aura"] = {
154076,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Hologrammifizieren"] = {
154084,
154806,
155059,
179375,
201239,
207408,
449225,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 1)"] = {
154085,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 2)"] = {
154086,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Right Head"] = {
154087,
},
["Vorkatex"] = {
154088,
},
["Der Älteste - Zurücksetzen"] = {
154089,
},
["Schrotladung"] = {
154090,
285204,
290083,
},
["Save Wolf Home: Go To Wor'gol Step Complete 01"] = {
154092,
},
["Save Wolf Home: Go To Wor'gol Step Complete 02"] = {
154093,
},
["Fahlenfalle"] = {
154094,
},
["Save Wolf Home: Zhakta Slain Step Complete 01"] = {
154095,
},
["Save Wolf Home: Zhakta Slain Step Complete 02"] = {
154096,
},
["Falle beschwören"] = {
154097,
},
["Save Wolf Home: Trokar Slain Step Complete 01"] = {
154098,
},
["Save Wolf Home: Trokar Slain Step Complete 02"] = {
154099,
},
["Schwarzfelstiegel und ihre Verwendung"] = {
154100,
},
["Save Wolf Home: Korhol Slain Step Complete 01"] = {
154101,
},
["Save Wolf Home: Korhol Slain Step Complete 02"] = {
154102,
},
["Save Wolf Home: Thunderlord Raider's Slain Step Complete 01"] = {
154103,
},
["Save Wolf Home: Thunderlord Raider's Slain Step Complete 02"] = {
154104,
},
["Forcecast Summon Blackrock Elemental"] = {
154105,
},
["Schwarzfelselementar beschwören"] = {
154106,
},
["The Farseer: Warleader Gargrak Slain Step Complete 01"] = {
154107,
},
["The Farseer: Warleader Gargrak Slain Step Complete 02"] = {
154108,
},
["Feuriges Schmettern"] = {
154110,
154113,
154115,
154132,
},
["Fahlen beschwören"] = {
154112,
154116,
154117,
154146,
},
["Purge of Grommar Scene - Garrosh and Ner'zhul"] = {
154122,
},
["Debug - Garrison - Create Townie, Infirmary"] = {
154123,
},
["Test - Safe Fall"] = {
154124,
},
["Debug - Garrison - Create Object, Infirmary, Cot"] = {
154126,
},
["Debug - Garrison - Spellbar - Objects - Blacksmith"] = {
154127,
},
["Debug - Garrison - Spellbar - Objects - Infirmary"] = {
154128,
},
["Debug - Garrison - Create Object, Infirmary, Operating Table"] = {
154133,
},
["Corpses - Daggermaw Ravine"] = {
154143,
},
["Corpses - Gronn Grotto"] = {
154144,
},
["Eiserne Salve"] = {
154145,
154153,
154154,
154155,
167856,
167857,
169311,
169312,
},
["Fluchtknopf"] = {
154148,
},
["Rok'nar beschwören"] = {
154151,
155104,
},
["Periodic Trigger"] = {
154157,
154365,
154367,
154405,
154600,
154625,
154682,
154703,
154705,
154706,
154708,
154709,
154711,
154712,
154771,
155538,
155542,
155548,
155888,
156122,
156810,
156814,
158447,
161464,
161702,
161709,
161744,
161746,
161755,
161756,
164387,
164388,
164487,
164659,
164662,
164681,
164971,
164993,
165173,
166804,
169324,
182736,
209259,
209271,
228441,
228499,
228530,
228574,
232765,
251300,
324719,
},
["Debug - Garrison - Job - Infirmary - Operating Table, Heal"] = {
154158,
},
["Geschmolzener Stahl"] = {
154160,
385273,
385281,
385292,
398086,
398096,
},
["Draenischen Stahlbarren herstellen"] = {
154161,
},
["Play Karabor Shield Event"] = {
154166,
},
["Summon Crucible Spell Focus"] = {
154167,
},
["Blacksmithing Daily Cooldown Targetting"] = {
154168,
},
["6.0 Archaeology - Dig site discovery"] = {
154169,
},
["Gemütszustand"] = {
154172,
157953,
},
["Ausgewachsener Kaliri"] = {
154180,
},
["Kriegsvogel ermächtigen"] = {
154181,
154182,
156042,
156043,
156045,
167849,
167850,
167851,
167852,
167853,
},
["TEST"] = {
154184,
165726,
328566,
329994,
1221437,
1271428,
},
["Debug - Garrison - Job - Infirmary - cot, Heal"] = {
154189,
},
["Ruf zu den Waffen: Wachposten"] = {
154190,
},
["Dunkelheitsgeschoss"] = {
154191,
},
["Heimsuchung der Dunkelheit"] = {
154192,
},
["Spotlight Visual"] = {
154198,
},
["Beschworene Banner entfernen"] = {
154199,
},
["Donnerhuf beschwören"] = {
154204,
},
["Roka beschwören"] = {
154205,
},
["Wächter - Tod"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["Wachturm inaktiv"] = {
154213,
},
["Ruf zu den Waffen: Alarm"] = {
154215,
},
["Heilende Solarnova"] = {
154216,
},
["Roka zurückbringen"] = {
154220,
},
["Teufelsschlag"] = {
154221,
164656,
167092,
178837,
186271,
188105,
190223,
191132,
193545,
195884,
200582,
204092,
205818,
209017,
211744,
211745,
215848,
215849,
217522,
217523,
217524,
217525,
217802,
219065,
220854,
222156,
222617,
222620,
236491,
236566,
236737,
238489,
238490,
239276,
239573,
239635,
239636,
240151,
240276,
240279,
240381,
241688,
241689,
241690,
241691,
242733,
249887,
389277,
432597,
1216839,
1253497,
1311579,
},
["Schwanzwelle"] = {
154224,
167439,
188281,
},
["Ende der Beaufsichtigung"] = {
154225,
},
["Runenleuchten"] = {
154226,
},
["Debug - Garrison - Create Townie, Infirm Follower"] = {
154229,
},
["Debug - Garrison - Hover"] = {
154230,
},
["Klebrige Sporen"] = {
154231,
154233,
154234,
154249,
154250,
154251,
154252,
154254,
},
["Debug - Garrison - Create Object, Blacksmith, Worktable"] = {
154236,
},
["Schleimer"] = {
154241,
},
["Cosmetic - Drink On Ground State"] = {
154242,
},
["Durotan Area Trigger"] = {
154245,
},
["Experte für Argus beschwören"] = {
154912,
},
["Debug - Garrison - Create Object, Blacksmith, Ingot"] = {
154246,
},
["Schamanenstein: Segen des Wolfs"] = {
154253,
154274,
},
["Segen des Wolfs"] = {
154255,
154256,
},
["Debug - Garrison - Dowse At Trough"] = {
154258,
},
["Schamanenstein: Geist des Wolfs"] = {
154259,
154275,
},
["Strahlende Wut"] = {
154261,
154262,
154264,
154301,
155525,
157786,
157787,
157788,
157789,
},
["Kette des Wächters"] = {
154263,
154639,
154683,
154831,
},
["Ungezügelte Macht"] = {
154265,
386735,
},
["Wurzelritt"] = {
154278,
},
["Ner'zhuls Ritual"] = {
154281,
154966,
155023,
163882,
},
["Debug - Garrison - Create Townie, Infirm Follower, Operation table"] = {
154282,
},
["Cosmetic - Chains (Hand Right to Breath)"] = {
154283,
},
["Cosmetic - Chains (Hand Left to Breath)"] = {
154284,
},
["Force Demon Creator to Generate Orc Circle Cheer Event"] = {
154285,
154286,
},
["Mordresh Leash Aura"] = {
154287,
},
["Debug - Garrison - Create Object, Infirmary, Crate"] = {
154289,
},
["Energieverbindung"] = {
154294,
154315,
166168,
177587,
296450,
330884,
330894,
},
["Verbindung unterbrechen"] = {
154296,
314355,
},
["Ner'zhul Finale Skybox"] = {
154297,
},
["Absolut gewöhnliche Ketten"] = {
154298,
},
["Suicide, Always"] = {
154299,
},
["Debug - Garrison - Create Object, Infirmary, Cloth Bolt"] = {
154300,
},
["Verbindung versiegeln"] = {
154302,
154900,
154901,
},
["Gebundener Klagegeist"] = {
154303,
154310,
154355,
154369,
},
["Play 'The Beginning of the End' Event"] = {
154304,
154308,
},
["Debug - Garrison - Create Townie, Spread, Infirmary"] = {
154305,
},
["Debug - Garrison - Create Townie, Spread, Blacksmith"] = {
154306,
},
["Debug - Garrison - Create Object, Infirmary, Books"] = {
154307,
},
["Debug - Garrison - Infirmary - IV Visual"] = {
154309,
},
["Abgestandenes Keuchen"] = {
154311,
154377,
154379,
},
["Japsendes Maul"] = {
154312,
},
["Harter Schädel"] = {
154313,
},
["Heaving Craw"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["Regeneriert"] = {
154317,
154398,
},
["Kill Credit: 'The Beginning of the End'"] = {
154318,
},
["Chest Bump NPC"] = {
154319,
},
["Debug - Garrison - Infirmary - IV tube"] = {
154320,
},
["Play Ner'zhul Ritual On State"] = {
154321,
},
["Entfesselte Seele"] = {
154329,
1305631,
},
["Tess Graumähne beschwören"] = {
154330,
154344,
},
["Verwesender Schleim"] = {
154333,
154334,
154336,
154383,
154384,
154431,
394381,
394382,
394383,
},
["Kadus beschwören"] = {
154337,
154406,
},
["Last Steps: Cancel Scene"] = {
154339,
},
["Debug - Garrison - Create Object, Infirmary, IV with Docking Station"] = {
154340,
},
["General Trigger 20 (Target Self and Summons)"] = {
154341,
199421,
},
["Debug - Garrison - Push Advert - Dehydrate (NOT WORKING. NEEDS UNIQUE SCRIPT)"] = {
154348,
},
["Venomshade Copy Damage Aura"] = {
154349,
},
["Todesomen"] = {
154350,
154351,
154352,
154353,
175988,
177691,
},
["Psychoterror"] = {
154354,
154356,
154359,
154362,
154382,
},
["Heilt Passagiere auf 100%"] = {
154358,
},
["Trank verabreichen"] = {
154361,
272656,
453985,
},
["Moving Target: Summon Iron Wolf"] = {
154378,
},
["Hemma beschwören"] = {
154380,
},
["Auf Felshuf reiten"] = {
154385,
154389,
},
["Sperrfeuer der Leere"] = {
154392,
154399,
154400,
166238,
200693,
200694,
200695,
200697,
278065,
278066,
278068,
278101,
304790,
304791,
439754,
443636,
443637,
443638,
443639,
451255,
451257,
457484,
457495,
1214742,
1214743,
1214744,
1214745,
1216699,
1216702,
1216705,
1216706,
1228133,
1228597,
1228864,
1238047,
1238050,
1242836,
1242837,
1242838,
1247080,
1260000,
},
["Solarentladung"] = {
154396,
165473,
275344,
312987,
312988,
312990,
},
["Hemma und Kadus beschwören"] = {
154401,
154402,
},
["Give Item - Ritual Remains"] = {
154407,
},
["Feuchte Hitze"] = {
154409,
},
["Eisenwolf-Speerwurf"] = {
154412,
},
["Geist"] = {
154416,
161020,
181783,
208343,
221641,
223872,
258826,
309794,
315067,
361762,
419273,
468317,
1266714,
1306653,
},
["Klingen aus Stahl"] = {
154417,
},
["Lichtstrahlen"] = {
154420,
158556,
158557,
198737,
241623,
241627,
},
["Debug - Garrison - Advert - Converse with passerby"] = {
154422,
},
["Macht der Ahnen"] = {
154423,
154424,
154425,
154426,
155055,
},
["Debug - Garrison - Advert - Converse with passerby (target self)"] = {
154427,
},
["Magnetitstachel"] = {
154428,
154435,
},
["PvP Test Buff 6.0"] = {
154429,
},
["Vergeltung der Naaru"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Narbenflügel beschwören"] = {
154437,
},
["Shadowy Ghost Cosmetic Spawn Spell Purple"] = {
154441,
},
["Thunderfall: Torash and Karg 01"] = {
154443,
},
["Ga'nar-Szene starten"] = {
154446,
},
["Schrapnellnova"] = {
154448,
},
["Seelenbinder"] = {
154452,
},
["Child of Fury - Credit"] = {
154456,
},
["Drüsenüberladung"] = {
154460,
154473,
},
["Uralte Welle der Heilung"] = {
154461,
},
["Knochenritual"] = {
154462,
154468,
154469,
154559,
154671,
156312,
160445,
160537,
168639,
333604,
333613,
},
["Debug - Garrison - Create Townie, cat"] = {
154463,
},
["Debug - Garrison - Spellbar - NPCs 2"] = {
154464,
},
["Ebermutter reiten"] = {
154465,
},
["Von Ebermutter absteigen"] = {
154466,
},
["Verstärkung herbeirufen"] = {
154467,
181156,
196758,
244923,
245546,
263112,
287161,
287440,
321823,
322730,
328518,
342255,
456272,
456276,
1234275,
},
["Permanent Feign Death (Flies)"] = {
154470,
235678,
},
["Garnisonsspezialisierung: Rückrufportal erlernen"] = {
154471,
},
["Licht des Kristalls"] = {
154472,
154492,
},
["Zanky Rottfaust beschwören"] = {
154476,
},
["Spawn Broodling"] = {
154479,
},
["Versengender Atem"] = {
154481,
},
["Summon Cocoon Spiderling Attack"] = {
154484,
},
["Summon Cocoon Dead Skeleton"] = {
154486,
},
["Launch Frostfire Finale Scenario"] = {
154487,
},
["Spitze Hörner"] = {
154489,
},
["Spawn Ghosts Visual"] = {
154494,
},
["Toxische Brühe"] = {
154508,
},
["Wärme"] = {
154511,
154513,
288394,
372801,
390160,
398118,
398849,
423811,
441110,
441112,
441115,
441118,
1295528,
},
["Seelenbrunnenbeschwörung"] = {
154512,
},
["Pilz"] = {
154515,
154517,
154595,
179123,
179125,
1222409,
1327493,
1327496,
1327497,
},
["Schröpfende Pilze"] = {
154519,
},
["Todesatem"] = {
154522,
154523,
154533,
196814,
331084,
331085,
331098,
332839,
346244,
346247,
414540,
414543,
},
["Kontrollierter Wille"] = {
154527,
},
["Gewaltiger Ansturm"] = {
154531,
154532,
154575,
454728,
454730,
454737,
},
["Schröpfende Sporen"] = {
154536,
154541,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["Arbeit, Arbeit"] = {
154542,
},
["Quiekender Schrecken"] = {
154543,
},
["Debug - Garrison - Create Object, Guardpost - Brazier"] = {
154544,
},
["Debug - Garrison - Spellbar - Objects - Guards"] = {
154545,
},
["Debug - Garrison - Face Your Direction, unit Target"] = {
154551,
},
["Debug - Garrison - Face Your Direction, object Target"] = {
154553,
},
["Massenkatapultschuss"] = {
154556,
154557,
155263,
155264,
162710,
162711,
},
["Summon Client-Side Scene: Orc Boat to Wor'gol"] = {
154558,
},
["Weezer Ability Timer"] = {
154564,
},
["Rüstungsbrecher"] = {
154568,
154585,
154589,
154596,
154597,
154598,
},
["Explodierender Pilz"] = {
154571,
163777,
163793,
163794,
163796,
163813,
163815,
},
["Soul Reaper Visual"] = {
154572,
},
["Thrall, Drek'Thar und Weisohr beschwören"] = {
154573,
},
["Debug - Garrison - Create Townie, Vendor"] = {
154574,
},
["Debug - Garrison - Create Bunny, Vendor"] = {
154578,
},
["Debug - Garrison - Remove Bunny"] = {
154579,
},
["Debug - Garrison - Remove Bunny, 5"] = {
154580,
},
["Launch Quest The Spider's Venom"] = {
154581,
},
["Debug - Garrison - Create Bunny, Gather Cats"] = {
154582,
},
["Debug - Garrison - Spellbar - Bunnies"] = {
154583,
},
["Debug - Garrison - Push Advert - Catnip"] = {
154586,
},
["Cancel Summon Thrall, Drek'thar, Wise-ear"] = {
154587,
},
["Debug - Garrison - Spellbar - Adverts"] = {
154590,
},
["Kilroggs Portal"] = {
154591,
},
["Piece of Cake Abandon Aura"] = {
154593,
},
["Riches to Rags"] = {
154599,
},
["Energize Periodic"] = {
154607,
},
["Summon Illona Vehicle"] = {
154610,
},
["Biosporen"] = {
154611,
},
["Geheimnisse des Pilzes"] = {
154614,
},
["Zersplittern"] = {
154617,
330508,
385000,
385006,
1268822,
},
["Drek'Thar Summon Stopper Aura"] = {
154619,
},
["General Trigger 21 (Target Self and Summons)"] = {
154620,
},
["Voll von Sporen"] = {
154621,
},
["Ping Leafreader"] = {
154622,
},
["Leerenheilung"] = {
154623,
165031,
175809,
},
["Maschinenteile werfen"] = {
154624,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["Spore fressen"] = {
154629,
},
["Sporenreich"] = {
154630,
},
["Massiver Schwung"] = {
154632,
},
["Play Scene: Ga'nar Arrives at Beach"] = {
154634,
},
["Weisohr beschwören"] = {
154637,
154638,
156207,
},
["SmeltCraft Scene"] = {
154640,
},
["Eiserne Verstärkung herbeirufen"] = {
154643,
154644,
154645,
},
["Debug - Garrison - Populate, Increase"] = {
154649,
},
["Drek'Thar, Thrall beschwören"] = {
154650,
},
["Debug - Garrison - Population, Remove People"] = {
154653,
},
["SmeltCraft - Ping"] = {
154654,
},
["Geschützturm aktivieren"] = {
154659,
165401,
},
["Dunkle Prophezeihung"] = {
154660,
154687,
154689,
154690,
154691,
154692,
154716,
347106,
},
["Bibbers"] = {
154662,
},
["Landmine platzieren"] = {
154664,
160068,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
},
["Karawane beschwören"] = {
154666,
},
["Anhängerin: Waffenschmiedin Na'Shra"] = {
154672,
},
["Durotan und Thrall beschwören"] = {
154673,
},
["Geistereisenvorkommen beschwören"] = {
154675,
},
["Trilliumvorkommen beschwören"] = {
154676,
},
["Vorkommen Lebendigen Stahls beschwören"] = {
154677,
},
["Dust Cosmetic"] = {
154678,
},
["Schnaufi"] = {
154685,
},
["Szenario: Schwarzfelsspitze"] = {
154686,
},
["Debug - Garrison - Noodle Cart"] = {
154688,
},
["Debug - Garrison - Create Bunny, Noodle Cart"] = {
154693,
},
["Krachbummwalze"] = {
154694,
},
["Krachbummtodesraupe"] = {
154696,
},
["Krachbummkanone"] = {
154697,
},
["Krachbummmörser"] = {
154698,
},
["Krachbummflambierer"] = {
154699,
},
["Infernopanzer erschaffen"] = {
154701,
},
["Debug - Garrison - Create Bunny, Noodle Cart Vendor Station"] = {
154714,
},
["Debug - Garrison - Noodle Cart, Loiter Bunny"] = {
154717,
},
["Arm Tuurem Refugees: Interaction Spell"] = {
154721,
},
["Bewaffnet"] = {
154722,
179670,
192444,
196769,
265491,
267489,
278786,
291154,
291557,
472815,
},
["Seelengeysir"] = {
154724,
154727,
154737,
154739,
},
["Debug - Garrison - Push Advert to Self - Vendor"] = {
154726,
},
["Aufseherhammer"] = {
154729,
154730,
154738,
154740,
154741,
154773,
154775,
154852,
},
["Debug - Garrison - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
154732,
},
["Zerstörungsritual"] = {
154733,
154734,
154735,
154805,
154822,
154823,
154974,
171717,
},
["Arkanes Gespür"] = {
154742,
},
["Kraftpaket"] = {
154743,
},
["Debug - Garrison - Visual - Eating Noodles"] = {
154750,
},
["Soul Geyser Visual"] = {
154751,
154752,
154753,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Helga - Kill Credit (JP3)"] = {
154754,
},
["Debug - Garrison - Cloud of Indigestion"] = {
154759,
},
["Geist der Frostwölfe"] = {
154760,
},
["Geschwächtes Immunsystem"] = {
154761,
},
["Uralte Seele beschwören"] = {
154763,
},
["Sporen beschwören"] = {
154765,
},
["Ahnengeister beschwören"] = {
154766,
154768,
},
["Die Schlucht einstürzen lassen"] = {
154776,
154777,
154778,
154783,
},
["Debug - Garrison - Suppress Advert - Converse"] = {
154779,
},
["Debug - Garrison - Suppress Advert on Self - Converse"] = {
154780,
},
["Uraltes Leiden"] = {
154781,
},
["Jagaharis Schild"] = {
154782,
},
["Geisterbinder beschwören"] = {
154784,
},
["Debug - Garrison - Smelting"] = {
154786,
},
["Auf ins Getümmel"] = {
154787,
202602,
202603,
232342,
235105,
240256,
288281,
288524,
},
["Todsichere Immunität"] = {
154788,
},
["Geisterbinder"] = {
154789,
},
["Seelenwelle"] = {
154790,
154794,
},
["Jagaharis Glücksbringer"] = {
154791,
154792,
},
["Geisterbindung"] = {
154793,
154809,
166253,
307786,
},
["Verstohlenheitsanimation"] = {
154795,
},
["Elunes Berührung - Tag"] = {
154796,
},
["Elunes Berührung - Nacht"] = {
154797,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["Tiefsteinsalz"] = {
154807,
},
["Ranke herbeirufen"] = {
154810,
},
["Rankenritt"] = {
154812,
},
["Frostlotus beschwören"] = {
154816,
},
["State Applicator"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Sporenbombe"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
231468,
},
["Rundumschlag"] = {
154828,
189259,
189262,
256014,
278324,
315533,
},
["Heilende Ranke"] = {
154829,
154830,
},
["Gol'kosh Cosmetic Sustain Aura"] = {
154832,
},
["Seele spalten"] = {
154834,
224364,
224373,
},
["Seelenspaltung"] = {
154835,
322557,
340707,
1306147,
},
["Geistwelle"] = {
154836,
1305638,
},
["Seelenentfesselung"] = {
154837,
154839,
},
["Rattenmeute"] = {
154838,
230240,
270208,
},
["Leerenstasis"] = {
154840,
160633,
174223,
251353,
251354,
1288128,
1291511,
},
["Capture Point - Defending"] = {
154847,
},
["Debug - Garrison - Visual - Fishing"] = {
154848,
},
["Debug - Garrison - Create Object, Fishing Bucket"] = {
154861,
},
["Leichen beschwören"] = {
154862,
155461,
},
["Debug - Garrison - Target Says - Guard 01b"] = {
154869,
},
["Belohnung - Verängstigter Volen"] = {
154871,
},
["Send Durotan Cheer Event"] = {
154872,
},
["Wahrsagung"] = {
154873,
1227628,
},
["Tresor durchsuchen"] = {
154874,
154877,
154878,
154879,
},
["Play 'Crystal Assignments' Event"] = {
154875,
},
["Play Client-Side Scene: Orcs Wor'gol to Bladespire"] = {
154881,
},
["Zielerfassungsmechanismus rekalibrieren"] = {
154886,
},
["Sprungschlag"] = {
154889,
154891,
160334,
160335,
373638,
470727,
470756,
},
["Debug - Garrison - Create Object, Tombstone"] = {
154893,
},
["Sicherheitsprotokolle"] = {
154894,
},
["Velen beschwören"] = {
154895,
155892,
155906,
155915,
155955,
158760,
241568,
244641,
245499,
},
["Wildschweinmutter Kuu'rat"] = {
154897,
},
["Donnerkakophonie"] = {
154899,
},
["Debug - Garrison - Create Object, Look at Me Object"] = {
154902,
},
["Argushologramm"] = {
154903,
},
["Fury of Frostfire: Summon Conversation Stalker"] = {
154905,
},
["Panzerung"] = {
154907,
297166,
342849,
},
["Experte für Kil'jaeden beschwören"] = {
154908,
},
["Experte für Velen beschwören"] = {
154909,
},
["Experte für die Naaru beschwören"] = {
154910,
},
["Experte für die Notlandung beschwören"] = {
154911,
},
["Ga'nars Zorn"] = {
154913,
},
["Lavaschnitt"] = {
154914,
154915,
155297,
155314,
155318,
155357,
247084,
},
["Verteidigungsprisma herstellen"] = {
154917,
154918,
},
["Miniatur des dunklen Portals beschwören"] = {
154919,
},
["Seelenaura"] = {
154920,
351471,
},
["Lebenspakt"] = {
154923,
154924,
159308,
159309,
159317,
159320,
159353,
},
["Lebenspaktfamiliar beschwören"] = {
154926,
},
["Lebenspakt: Opferung"] = {
154927,
159310,
},
["Dunkler Sturm"] = {
154928,
154929,
154930,
154931,
210948,
211033,
211038,
211049,
211122,
211124,
213936,
},
["Geschmolzene Sturzflut"] = {
154932,
154938,
155402,
155847,
155849,
155852,
155890,
},
["Play Scene"] = {
154933,
155901,
156867,
157598,
157747,
158199,
158286,
158380,
158597,
158614,
159081,
159323,
159341,
159342,
159343,
159352,
159376,
161174,
161175,
161758,
161759,
161760,
161762,
162060,
163413,
165258,
166523,
166524,
167257,
169788,
170312,
178459,
187864,
207842,
213175,
218317,
219979,
229649,
229969,
239255,
239285,
241681,
283670,
289340,
289341,
289342,
289343,
289345,
289346,
328645,
357162,
357292,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Populate, Plateau - Infirmary"] = {
154939,
},
["Debug - Garrison - Populate, Plateau - Blacksmith"] = {
154940,
},
["Play 'Moonbeam' Event"] = {
154941,
},
["Run In"] = {
154944,
},
["Apply Area Trigger"] = {
154945,
},
["Seelenlos"] = {
154947,
319539,
},
["Festnageln"] = {
154951,
154956,
155365,
155376,
210394,
210395,
210396,
210400,
210416,
210426,
210444,
210700,
210704,
},
["Debug - Garrison - Create Object, Event - Danger - Hide"] = {
154957,
},
["Seelenkristall beschwören"] = {
154958,
},
["Soul Recovery"] = {
154972,
},
["Debug - Garrison - Event - Danger - Headless Horseman"] = {
154977,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Ner'zhul's Ritual"] = {
154979,
154985,
154995,
},
["Infernoatem"] = {
154988,
154989,
154991,
154997,
154998,
155026,
392284,
},
["Ernte"] = {
154992,
155734,
184476,
184478,
184479,
184558,
184632,
184635,
184652,
247492,
259848,
337392,
337576,
342559,
345447,
345448,
403730,
1235261,
1242654,
1244519,
},
["Einhüllendes Feuer"] = {
154996,
155025,
155029,
155031,
155056,
},
["Ormus beschwören"] = {
155001,
},
["Erlösung beschwören"] = {
155002,
250859,
},
["Schattenstrom"] = {
155014,
155015,
155016,
155018,
},
["Skull Eater Cosmetic"] = {
155021,
},
["Versklavungsketten"] = {
155024,
},
["Sengende Reißzähne"] = {
155028,
330624,
411730,
},
["Versengtes Fleisch"] = {
155030,
318565,
},
["Monströse Klauen"] = {
155032,
},
["Frostfire Finale Scenario - Attack Boss"] = {
155034,
},
["Orac beschwören"] = {
155035,
},
["Seelenbombe"] = {
155036,
218677,
218678,
218685,
226376,
226377,
226379,
226380,
247454,
247455,
251570,
260227,
346592,
346593,
346594,
346596,
346597,
346598,
346622,
346623,
},
["Macht der Stärkung"] = {
155040,
158012,
},
["Kriegshorn des Arenameisters"] = {
155042,
155043,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["Frostwolfwelpe beschwören"] = {
155045,
},
["Interaktion"] = {
155046,
155071,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["Gladiatoransturm"] = {
155054,
},
["Magmapfütze"] = {
155057,
164173,
164177,
215679,
283957,
374545,
374554,
391476,
403103,
403105,
409878,
411701,
411707,
462984,
462985,
},
["Beißen und Reißen"] = {
155060,
155061,
155066,
155385,
155515,
155567,
162279,
162283,
162284,
162285,
190177,
204053,
265151,
270979,
1290981,
1290982,
},
["Bloody Explosion Front"] = {
155063,
},
["Neu entfachen"] = {
155064,
185828,
225814,
253193,
},
["Reißende Klaue"] = {
155065,
},
["Außer Gefecht"] = {
155068,
},
["Verkohlender Atem"] = {
155074,
155745,
},
["Garnisonsbesitzer"] = {
155075,
},
["Teuflischer Spalt"] = {
155076,
228656,
228657,
},
["Überwältigende Schläge"] = {
155077,
155078,
},
["Infernoschlitzer"] = {
155080,
158953,
},
["Eisspinne beschwören"] = {
155082,
},
["Sklavenhalsband entfernen"] = {
155083,
},
["Cosmetic - Sit (Anim Kit)"] = {
155085,
},
["Draenei Camp Explosion (Flag Quest)"] = {
155086,
},
["Play Client-Side Scene: Draenei Camp Explosion (Beach)"] = {
155087,
},
["Riesige Draenormuschel"] = {
155089,
},
["Zitterfells Mutter beschwören"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["Initiandenklinge"] = {
155092,
},
["Summon Found Pup 002"] = {
155093,
},
["Summon Found Pup 000"] = {
155094,
},
["Gathering"] = {
155095,
},
["Gelbes Ausrufezeichen"] = {
155096,
155098,
196230,
196231,
},
["Zorn des Gronn"] = {
155097,
155099,
},
["Befreien"] = {
155103,
159378,
178389,
188455,
188462,
189457,
194321,
202595,
207930,
222387,
222693,
234025,
236723,
253096,
254991,
257322,
257325,
258632,
260624,
262085,
263850,
264017,
272857,
276750,
291308,
296317,
302375,
312914,
317764,
319761,
338710,
340096,
342127,
345965,
348919,
354178,
360445,
369194,
369389,
369390,
369440,
370089,
371064,
374888,
374951,
375292,
376242,
385177,
386807,
400409,
430638,
430809,
433001,
433596,
445796,
449497,
457538,
461070,
468614,
470895,
473832,
474643,
474646,
1222952,
1234215,
1235167,
1254397,
1259357,
1272843,
1280243,
1288072,
1313207,
},
["Netherschild"] = {
155110,
155113,
156729,
},
["Persönliches Hologramm"] = {
155111,
162214,
},
["Sensenschwinger"] = {
155112,
155115,
},
["Debug - Garrison - Fullfill  Need Value: Converse"] = {
155116,
},
["Debug - Garrison - Face Me if Not Sitting"] = {
155120,
},
["Debug - Garrison - Get Sit State"] = {
155121,
},
["Volen retten"] = {
155122,
},
["Verängstigte Volen gerettet oder getötet"] = {
155124,
},
["Climbing Rope Aura"] = {
155125,
},
["Kletterseil"] = {
155126,
1227927,
1227934,
},
["Gefangenschaftsketten"] = {
155136,
},
["Play Client-Side Scene: Telescope Orgrim"] = {
155137,
155477,
156010,
156142,
},
["Spinnen"] = {
155139,
},
["<Pool Pony>"] = {
155142,
},
["Debug - Garrison - Target Stays in Place, 5 seconds"] = {
155143,
},
["Rafting Visual (Pool Pony)"] = {
155144,
},
["Viel zu stark"] = {
155147,
428064,
},
["Zündeln"] = {
155148,
1254194,
},
["Thermale Leere"] = {
155149,
1247729,
1247730,
},
["Debug - Garrison - Face You if Not Sitting"] = {
155151,
},
["Flowerpicker's Mark"] = {
155154,
},
["Welpenkäfig aufschließen"] = {
155155,
},
["Summon Named Frostwolf 001"] = {
155156,
},
["Update Phases/Remove Spirit World Debuff"] = {
155162,
},
["Reaktiver Erdschild"] = {
155171,
155173,
156966,
},
["Lade"] = {
155180,
155181,
},
["Cosmetic (Dead)"] = {
155184,
},
["Eindämmung"] = {
155185,
155265,
155266,
155267,
224182,
304179,
1231675,
},
["Wunden kauterisieren"] = {
155186,
392638,
},
["Unterdrückungsmaschine"] = {
155203,
},
["Protodrachen losketten"] = {
155205,
},
["Einschüchterndes Schmettern"] = {
155206,
},
["Remove Invisibility"] = {
155210,
},
["Dunkle Verschmelzung beschwören"] = {
155212,
155227,
},
["Suicide (No Log, Wood Burst)"] = {
155214,
},
["Bergbauvorräte zerstören"] = {
155218,
},
["Einsamer Wolf"] = {
155228,
164273,
295390,
},
["Erdrutschschlag"] = {
155230,
},
["Verderbnis aufgehoben"] = {
155231,
155232,
},
["Seelenorkan"] = {
155234,
155258,
155261,
155293,
155303,
155350,
},
["Rüstung zerquetschen"] = {
155236,
158553,
163477,
221425,
223912,
321124,
336453,
345236,
456861,
},
["Play Client-Side Scene: Flowerpicker Homage"] = {
155237,
},
["Linker Kolben"] = {
155243,
},
["Flowerpicker Homage - Talador"] = {
155244,
},
["Flowerpicker Homage - Frostfire Ridge"] = {
155249,
},
["Flowerpicker Homage - Gorgrond"] = {
155250,
},
["Flowerpicker Homage - Nagrand"] = {
155251,
},
["Flowerpicker Homage - Shadowmoon Valley"] = {
155252,
},
["Flowerpicker Homage - Spires of Arak"] = {
155253,
},
["Flowerpicker Homage - Tanaan Jungle"] = {
155254,
},
["Rechter Kolben"] = {
155255,
},
["Rakla beschwören"] = {
155257,
},
["Attacking While Invisible"] = {
155262,
},
["Verheißungsvolle Geister"] = {
155271,
},
["Rachsüchtige Axt"] = {
155279,
155292,
},
["Kanonenkugelsalve"] = {
155280,
155281,
155282,
155283,
155284,
155295,
155296,
},
["Herz des Schmelzofens"] = {
155288,
},
["Kaz Visuals"] = {
155302,
},
["Verbrannter Leichnam"] = {
155304,
194072,
251596,
},
["Award Loot - PvP - Battleground - Winner - Gold"] = {
155306,
},
["Award Loot - PvP - Battleground - Loser - Bronze"] = {
155307,
},
["Kaz beschwören"] = {
155309,
},
["Schamanenstein: Feuerberührung"] = {
155313,
155315,
},
["NLC Aura Test"] = {
155316,
},
["Feuerberührung"] = {
155317,
},
["Feuerrülpser"] = {
155319,
155322,
155328,
161914,
161915,
162088,
163421,
163423,
170460,
170463,
395115,
},
["Unaufhaltsam"] = {
155320,
155321,
155823,
173538,
200853,
335522,
352471,
371791,
371890,
},
["Versteinerndes Schmettern"] = {
155323,
155326,
155798,
},
["Rubble Open Visual"] = {
155324,
},
["Shamanstone: Touched by Ice"] = {
155333,
155334,
},
["Eisberührung"] = {
155335,
},
["Ogerkraft"] = {
155337,
},
["Sprengsatzexplosion"] = {
155338,
},
["Stürmische Zornböen"] = {
155339,
},
["Shamanstone: Buffeting Galefury"] = {
155343,
155344,
},
["Schamanenstein: Ogerkraft"] = {
155345,
155346,
},
["Shamanstone: Spirit of the Wolf"] = {
155347,
},
["Segen des Wolfs entdeckt"] = {
155348,
},
["Fackeln"] = {
155349,
},
["Geist des Wolfs entdeckt"] = {
155351,
},
["Stürmische Zornböen entdeckt"] = {
155352,
},
["Ogerkraft entdeckt"] = {
155353,
},
["Feuerberührung entdeckt"] = {
155354,
},
["Eisberührung entdeckt"] = {
155355,
},
["Flammenkette"] = {
155356,
},
["Draenei Mine Cave-In Dustfall"] = {
155359,
},
["Dünger werfen"] = {
155372,
},
["Blasebalg"] = {
155373,
},
["Talador 6.x: JLR - Side Quest - Jorune Mine - Intro Sequence Flag Quest"] = {
155374,
},
["D'kaans Mal des Jägers"] = {
155386,
},
["Draenisches Fläschchen der Beweglichkeit"] = {
155396,
156073,
156561,
},
["Fassschmettern"] = {
155397,
155398,
155417,
155418,
},
["Fernrohr"] = {
155411,
156009,
156011,
159494,
202133,
220252,
268438,
275706,
277884,
288062,
372457,
396292,
401431,
401432,
401536,
},
["Cauterization"] = {
155419,
},
["Follow The Tracks: Area Trigger Dummy to D'kaan"] = {
155420,
},
["Zufälliges Ziel anblicken, das kein Tank ist"] = {
155423,
},
["General Trigger 77"] = {
155425,
155431,
155434,
275118,
},
["Survey The Battlefield: Play Scene"] = {
155428,
},
["Incineration Chains"] = {
155429,
},
["Incineration Chains - Pull"] = {
155430,
},
["Eisernes Boot"] = {
155439,
},
["Kapsel im Anflug"] = {
155440,
160773,
165666,
179581,
},
["Meteorit verarbeiten"] = {
155445,
},
["Blattschatten"] = {
155446,
164676,
},
["Gepanzerter Elekkstoßzahn"] = {
155447,
},
["Pilz der Verheißung"] = {
155449,
},
["Zorn des Berges"] = {
155454,
155456,
155457,
155656,
},
["Incineration Chains - Explosion"] = {
155455,
},
["Listigkeit des Wolfs"] = {
155458,
155565,
},
["Geist des Rylak"] = {
155459,
},
["Wut des Elekks"] = {
155460,
163247,
},
["Herz des Grollhufs"] = {
155462,
},
["Schänder"] = {
155463,
237683,
},
["Into the Boneslag: Abandon"] = {
155464,
},
["After Them!: Abandon"] = {
155465,
},
["Soul Ignition"] = {
155469,
155470,
155472,
},
["Generic - Summons Transfer Threat to Demon Creator"] = {
155473,
},
["Sawpeggio OLD"] = {
155478,
155479,
155483,
},
["Ride Dethroller - Teleport"] = {
155481,
},
["Todeswalze steuern"] = {
155482,
},
["Vakuumbehandeltes Eichhörnchen"] = {
155485,
},
["Fliegendes Sägeblatt"] = {
155490,
155491,
},
["Orgrim Exposition"] = {
155495,
},
["Give 99 Mana"] = {
155496,
},
["Supererhitztes Schrapnell"] = {
155497,
155499,
155500,
155501,
155502,
155503,
},
["Verjüngungsserum"] = {
155498,
161203,
188938,
326376,
326377,
},
["Rippenbrecher"] = {
155510,
},
["Knochenmalmer"] = {
155513,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["Sprungansturm"] = {
155517,
155528,
164636,
164638,
164639,
190741,
190743,
202928,
213059,
227617,
230245,
271309,
308667,
308668,
317386,
323139,
323140,
323141,
331506,
346786,
459464,
1213925,
1213926,
1254111,
},
["Genickbrecher"] = {
155518,
155519,
156113,
156130,
156144,
156163,
},
["Zertrümmerndes Brüllen"] = {
155529,
158866,
175209,
176604,
211786,
211787,
211788,
211792,
},
["Orgrim bekämpfen"] = {
155533,
},
["Wutregeneration"] = {
155534,
173204,
},
["The Iron Front: Flavor Area Trigger Summon Iron Front Survivor"] = {
155535,
},
["Generic - Timer Aura - 2 Seconds"] = {
155536,
},
["Zerstörerischer Amoklauf"] = {
155539,
240928,
240948,
240951,
},
["Bebende Welt"] = {
155540,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["Dunkle Manifestation"] = {
155545,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["Ketyas verstärkte Rüstung"] = {
155551,
},
["Spam Prevention"] = {
155552,
},
["Eisenschredder sabotieren"] = {
155553,
},
["Clickable Box"] = {
155554,
},
["Orgrim Fight Phase"] = {
155559,
},
["Orgrims Ketten"] = {
155560,
},
["Failure Aura"] = {
155562,
167451,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["Glutwolf beschwören"] = {
155570,
},
["Sprung aus der Lava"] = {
155571,
},
["Yrels Angriff"] = {
155573,
},
["Yrel Aura"] = {
155574,
},
["Wächter von Elune"] = {
155578,
213680,
},
["Mondinspiration"] = {
155580,
155627,
},
["Leerensklave"] = {
155591,
},
["Flame Vault"] = {
155596,
},
["The Ascent - Clean up (self)"] = {
155602,
},
["Zufälligem Nicht-Tank zuwenden"] = {
155603,
},
["Flammeninfusion"] = {
155604,
155650,
155653,
155657,
341399,
341401,
391018,
391247,
1293971,
1298489,
},
["Flame Vault - Effects"] = {
155608,
},
["Cosmetic Lava"] = {
155609,
},
["Suchende Funken"] = {
155610,
155611,
},
["Fire Trap - Effect"] = {
155626,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["Flammen los"] = {
155634,
155635,
},
["Barriere durchbrechen"] = {
155637,
},
["Cosmetic Explosion"] = {
155638,
},
["Abandon Quest"] = {
155639,
155642,
155660,
156518,
159117,
159154,
159370,
161170,
162396,
163161,
163396,
163406,
163449,
164291,
164293,
164486,
165527,
165528,
165539,
165541,
166525,
168936,
169602,
171175,
172137,
172669,
176618,
176621,
176733,
176737,
178400,
183836,
185793,
186014,
186149,
186171,
188430,
188826,
199206,
204329,
204759,
204761,
204796,
204797,
204798,
204799,
204800,
204801,
205469,
205539,
206142,
206719,
206806,
206975,
206976,
207214,
208657,
208995,
208996,
209145,
209146,
210008,
210454,
210455,
211274,
211275,
211598,
211599,
214310,
214365,
214367,
216321,
217388,
218024,
219651,
220474,
221624,
221848,
221849,
221897,
222013,
222055,
222096,
222161,
222184,
222246,
222301,
222315,
223167,
223323,
223489,
225180,
227957,
229723,
230896,
231076,
231077,
231078,
231079,
231080,
231081,
231082,
231083,
231084,
231085,
231087,
231088,
231091,
231092,
231095,
231096,
231097,
231098,
231099,
231101,
231102,
231103,
231105,
231106,
231107,
231108,
231109,
231110,
231111,
231113,
231116,
231117,
231118,
231119,
231120,
231121,
231122,
231123,
231125,
231126,
231131,
231132,
231134,
231135,
231138,
231139,
231140,
231141,
231148,
231149,
231560,
232042,
233122,
233231,
240129,
240390,
241284,
243577,
243649,
243650,
247210,
250461,
250462,
250587,
251199,
251331,
251534,
251535,
358285,
},
["Durotan Enters Stonemaul"] = {
155640,
},
["Elekkfliegen"] = {
155645,
},
["NPC Reaction"] = {
155647,
},
["Brustklatscher"] = {
155649,
155695,
155842,
155844,
155845,
},
["Scharf machen"] = {
155652,
165949,
167920,
169448,
169449,
171934,
184593,
184604,
184605,
237764,
265138,
269295,
291162,
291555,
441766,
1294841,
},
["Wutaufbau"] = {
155654,
},
["Red CTF Flag Visual"] = {
155655,
},
["Aufgepumpt"] = {
155665,
},
["Sklaven freilassen"] = {
155666,
},
["Debug - Garrison - Create Object, Wanted Poster"] = {
155667,
},
["Zerstörerischer Hieb"] = {
155673,
169158,
280155,
},
["Verschmelzung"] = {
155675,
184987,
},
["Generic Mount-Pet Love Trigger"] = {
155676,
190368,
230419,
230420,
230421,
230422,
241120,
241135,
241137,
241138,
241143,
},
["Replace Death with Drown"] = {
155677,
},
["Zermürbendes Brüllen"] = {
155681,
155691,
155703,
155727,
155730,
155735,
155742,
157960,
157967,
157968,
157969,
157970,
158855,
158856,
158857,
158860,
158862,
158864,
158923,
158924,
170170,
170173,
},
["enchant gloves - test"] = {
155692,
},
["Iron Star Area Trigger"] = {
155693,
},
["Launch Talador Iron Horde Finale Scenario"] = {
155696,
},
["Orgrim in Ketten legen"] = {
155698,
},
["Das Land besäen"] = {
155699,
},
["Target Vehicle"] = {
155702,
},
["Querschlägerklinge"] = {
155705,
155711,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["Zug verlassen"] = {
155719,
156164,
163827,
},
["Schwarzeisenzyklon"] = {
155720,
155721,
155728,
166149,
},
["Magmakern"] = {
155723,
},
["Capture Orgrim"] = {
155724,
},
["Tuurem Explosion (Flag Quest)"] = {
155725,
},
["Play Client-Side Scene: Tuurem Explosion"] = {
155726,
},
["Magmakern: Sprung"] = {
155732,
},
["Schlackepfütze"] = {
155738,
155743,
163532,
},
["Schreckensrabe"] = {
155741,
},
["Aufgeladener Apexiskristall"] = {
155744,
},
["Küken des Schreckens"] = {
155748,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Funktionierenden Eisenschredder beschwören abbrechen"] = {
155750,
166076,
},
["Urmagma"] = {
155754,
},
["Apexisladung"] = {
155755,
},
["Khadgar and Durotan Conversation"] = {
155761,
},
["Uralte Lavaeruption"] = {
155763,
},
["Schließt sich"] = {
155764,
},
["Seele beschwören"] = {
155768,
196053,
196073,
306214,
306236,
306243,
310409,
310410,
318327,
},
["Give 49 Mana"] = {
155770,
},
["Unterdrückungsmaschine erschaffen"] = {
155771,
},
["Debug - Garrison - NPC Takes Break - Current Target"] = {
155775,
},
["Glutwölfe beschwören"] = {
155776,
},
["Verjüngung (Verschmelzung)"] = {
155777,
419205,
},
["Wildlife Self Fear"] = {
155778,
},
["Dunkelschlund"] = {
155779,
155781,
197383,
},
["Debug - Garrison - NPC Takes Break - Self Target"] = {
155780,
},
["Meisterschaft: Wächter der Natur"] = {
155783,
159195,
},
["Self Destruction: Trigger Scene Advance"] = {
155787,
},
["Lavageysir"] = {
155789,
155792,
216373,
216385,
216407,
402985,
403365,
403367,
},
["Klingenspurt"] = {
155794,
155830,
155840,
155841,
155843,
160796,
173878,
173879,
},
["Schlackesplitter beschwören"] = {
155799,
155800,
},
["Debug - Garrison - Push Need - 1-Shot, Despawn"] = {
155801,
},
["Debug - Garrison - Push Need - 1-Shot, Comfort"] = {
155806,
},
["Kaduz beschwören"] = {
155808,
},
["Datenanalyse beginnen"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["See Torture"] = {
155813,
},
["Eiserne Rekrutierung"] = {
155817,
},
["Treibender Hunger"] = {
155819,
165127,
},
["Schlackesplitter"] = {
155821,
},
["Dummy Consume Blackrock Spell"] = {
155822,
},
["Visionen aus der Leere"] = {
155825,
155828,
155829,
155831,
},
["Unstet"] = {
155826,
162276,
},
["Romuul beschwören"] = {
155833,
},
["Gesträubtes Fell"] = {
155835,
204031,
362723,
362725,
},
["Eisernes Sternchen"] = {
155838,
},
["Samaara verbannen"] = {
155846,
},
["Kyresh beschwören"] = {
155851,
},
["Taucherkappe aus Froschhaut"] = {
155853,
},
["Hitzestufe steigt an"] = {
155855,
},
["Schwarzfelserz erzeugen"] = {
155856,
155857,
155859,
},
["Schwarzfelserz verbrauchen"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["Impulsgranatenprototyp"] = {
155864,
165190,
165191,
165194,
165195,
165206,
},
["Verheerender Wirbel"] = {
155865,
206851,
219114,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["Velens Stab beschwören"] = {
155871,
155896,
155904,
155914,
241612,
},
["Meeting Request: Summon Cosmetic Slavemaster Ok'mok"] = {
155874,
},
["Loot Sparkles"] = {
155876,
},
["Schattenlilie"] = {
155877,
},
["Abbild von Velen beschwören"] = {
155880,
},
["RKS Dummy Effect Periodic Aura A"] = {
155882,
},
["RKS Dummy Effect Periodic Aura B"] = {
155883,
},
["RKS Dummy Effect Periodic Aura C"] = {
155884,
},
["Sabotage War Machine 02 - Dummy"] = {
155886,
},
["Velens Aufladung"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
352930,
369446,
},
["Maraad beschwören"] = {
155894,
155941,
161665,
164797,
165800,
172898,
178326,
},
["Erderschütternde Kollision"] = {
155897,
},
["Rollende Wut"] = {
155898,
155900,
174183,
},
["Instabile Schlacke ausstoßen"] = {
155907,
155908,
155916,
},
["Explosion instabiler Schlacke"] = {
155910,
155923,
},
["Arkanverstärkung"] = {
155911,
177603,
},
["Allow Molten Torrent Cast"] = {
155912,
},
["Tretmine der Eisernen Horde"] = {
155918,
155919,
},
["In Brand setzen"] = {
155921,
168615,
168616,
168617,
168648,
171406,
175903,
175904,
185835,
221397,
221399,
225815,
252585,
432440,
432442,
432450,
433362,
444016,
444017,
445740,
},
["Zug"] = {
155926,
156632,
156635,
156650,
156651,
162455,
163868,
163870,
164263,
164265,
164266,
164319,
164320,
164342,
164343,
164550,
164551,
164553,
164620,
164689,
164690,
165231,
165232,
165233,
165234,
167632,
167633,
167634,
174643,
174806,
174807,
174809,
174810,
174812,
176080,
176081,
176082,
176083,
176865,
177416,
177417,
177420,
177421,
177424,
178260,
178261,
178264,
178265,
},
["Schlitzende Ketten"] = {
155928,
},
["Wind Ramp B"] = {
155929,
},
["Launch Quest - The Iron March"] = {
155931,
},
["The Prototype: Summon Hansel Actor"] = {
155933,
},
["K'ara Videosequenz"] = {
155940,
},
["Limbflayer Stabbing Scenes"] = {
155944,
},
["Darkness Falls Completion"] = {
155953,
},
["Darkness Falls Completion Event"] = {
155954,
},
["Velen Holy State"] = {
155958,
},
["Wind Ramp C"] = {
155964,
},
["Wind Ramp D"] = {
155965,
},
["Wind Ramp E"] = {
155966,
},
["Wind Ramp L"] = {
155968,
},
["Wind Ramp M"] = {
155969,
},
["Wind Ramp R"] = {
155970,
},
["Wind Ramp T"] = {
155971,
},
["Die Eiserne Front: Pulverfassexplosion"] = {
155973,
},
["Debug - Garrison - Population, Remove People and Props"] = {
155975,
},
["Summon Thaelin Suit Transition"] = {
155979,
},
["To the Garrison - Clean Up"] = {
155980,
},
["Summon Suit Transition"] = {
155981,
},
["Summon Suit Guardian"] = {
155982,
},
["Spear Arm Visual"] = {
155983,
},
["Kiste offen"] = {
155986,
},
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["Schutz des dunklen Sterns"] = {
155993,
},
["Sengende Platten"] = {
155994,
161570,
162538,
162545,
},
["Stanzpressen"] = {
155995,
158139,
160143,
160346,
160578,
160718,
174826,
178334,
},
["Staubprobe herstellen"] = {
155999,
},
["Speerarmkette"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["Zerreißender Blick"] = {
156015,
156017,
},
["Ruptering Gaze Cosmetic"] = {
156019,
158242,
},
["Garnison errichten: Schattenmondtal, Allianz"] = {
156020,
},
["Licht von Ata'luur"] = {
156021,
},
["Dreifachschlag"] = {
156022,
156023,
156027,
176043,
413487,
413489,
466446,
466449,
466452,
466456,
},
["Schlackebomben werfen"] = {
156030,
156031,
156033,
156034,
156991,
156996,
156997,
156998,
156999,
159179,
},
["Schlackebombe"] = {
156032,
156035,
156036,
156037,
156044,
156053,
156057,
157015,
176133,
},
["Holzhammermethode"] = {
156038,
156039,
156040,
},
["Ruf der Schatten"] = {
156041,
156048,
207816,
331993,
},
["Verschlackt"] = {
156047,
156420,
156548,
157018,
157322,
},
["Give Item - Barbed Thunderlord Spear"] = {
156049,
},
["Glotz' Raketenspalter"] = {
156050,
156055,
162202,
},
["Cosmetic - Dark Portal"] = {
156051,
},
["Oglethorpe's Missile Splitter (DND)"] = {
156052,
},
["Cosmetic - Shadow Beam - Duskfall Island"] = {
156054,
},
["Schlackeloch"] = {
156056,
156065,
157021,
},
["Brutaler Tritt"] = {
156058,
176194,
176688,
319167,
},
["Megawatt Filament (DND)"] = {
156059,
},
["Megawattglühfaden"] = {
156060,
156061,
162203,
},
["Großes draenisches Fläschchen der Beweglichkeit"] = {
156064,
156569,
},
["Draenisches Fläschchen der Vielseitigkeit"] = {
156067,
156072,
},
["Draenisches Fläschchen des Tempos"] = {
156069,
},
["Draenisches Fläschchen der Intelligenz"] = {
156070,
156563,
},
["Draenisches Fläschchen der Stärke"] = {
156071,
156564,
},
["Draenisches Fläschchen der Rüstung"] = {
156074,
156567,
},
["Thaelins Notlösung"] = {
156075,
},
["You Can Summon Thaelin's Quick Fix"] = {
156076,
177844,
},
["Draenisches Fläschchen der Ausdauer"] = {
156077,
156568,
},
["Großes draenisches Fläschchen des Tempos"] = {
156078,
},
["Großes draenisches Fläschchen der Intelligenz"] = {
156079,
156571,
},
["Großes draenisches Fläschchen der Stärke"] = {
156080,
156572,
},
["Großes draenisches Fläschchen der Vielseitigkeit"] = {
156081,
},
["Großes draenisches Fläschchen der Willenskraft"] = {
156082,
},
["UNBENUTZT"] = {
156083,
},
["Großes draenisches Fläschchen der Ausdauer"] = {
156084,
156576,
},
["Ritual der Ango'rosh"] = {
156087,
},
["Zauberfoliant der Bindung beschwören"] = {
156092,
},
["Teerbombenexplosion"] = {
156101,
157004,
},
["Zauberbuch der Ango'rosh beschwören"] = {
156102,
},
["Aufspießender Wurf"] = {
156107,
156110,
156111,
156141,
168269,
168273,
168274,
175013,
},
["Gassporenschote"] = {
156108,
},
["Schattenkrämpfe"] = {
156109,
156112,
156214,
176874,
216106,
216107,
},
["Cosmetic - Red Beam"] = {
156117,
},
["Leash Aura"] = {
156118,
},
["Gassporen"] = {
156119,
156133,
156159,
},
["Cosmetic - Blue Beam"] = {
156124,
},
["Fleischerhaken"] = {
156125,
156127,
221226,
221231,
221232,
221239,
221462,
221463,
248148,
248151,
257340,
257342,
257348,
257354,
257367,
257394,
257405,
257431,
257434,
275107,
279370,
282065,
301820,
320208,
320314,
320317,
321102,
322548,
322560,
322681,
322795,
327028,
327041,
327088,
327461,
327463,
327952,
334606,
454544,
},
["Weltschrumpfer"] = {
156132,
162206,
},
["Grobschlächtig"] = {
156135,
156138,
179003,
179004,
1235088,
},
["Der Spalter"] = {
156143,
156147,
},
["Submerged + 30% Grow"] = {
156145,
},
["Wilde Ranke"] = {
156148,
156149,
},
["Fließende Gedanken"] = {
156150,
},
["Der Fleischklopfer"] = {
156151,
},
["Macht der Ango'rosh"] = {
156154,
},
["[DND] Shadowy Ghost Visual - Custom Talador"] = {
156155,
},
["Weites Spalten"] = {
156160,
156171,
156197,
156257,
},
["Reaktion erzwingen"] = {
156161,
177138,
268484,
273393,
398826,
},
["Schleudern"] = {
156162,
183466,
183536,
184057,
184297,
185902,
185903,
185966,
185979,
190342,
190414,
190415,
190428,
241192,
246458,
246621,
284950,
285166,
285186,
285759,
285880,
287034,
287036,
288320,
288321,
288969,
289084,
289129,
289139,
289252,
289255,
289291,
289365,
289370,
314492,
323682,
357187,
357198,
384498,
384503,
472466,
472468,
},
["Khadgar and Maraad Conversation"] = {
156166,
},
["Leichen verbrennen"] = {
156167,
156168,
160852,
169811,
383716,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["Schleimiger Schwarzfels"] = {
156177,
156179,
156186,
156203,
},
["Debug - Garrison - Create Object, Lumberjack, wood"] = {
156183,
},
["Summon Remnants Controller"] = {
156188,
},
["Wildtier finden"] = {
156190,
},
["Cosmetic - Large Fire 6FX"] = {
156191,
},
["Wildtier anstürmen"] = {
156192,
},
["Überreste beschwören"] = {
156193,
},
["Cosmetic - Large Fire 6FX 2.00"] = {
156196,
},
["Debug - Garrison - Port to Target"] = {
156200,
},
["Shadowy Ghost Cosmetic Spawn Spell Blue"] = {
156204,
},
["Weißzahn beschwören"] = {
156205,
},
["Nachtpirscher beschwören"] = {
156206,
},
["Verweilender Schatten"] = {
156210,
156218,
382524,
385960,
386081,
453984,
},
["Rune aktiv"] = {
156219,
},
["Debug - Garrison - Create Townie, Lumberjack"] = {
156221,
},
["Damaged Tanked Cosmetic"] = {
156224,
},
["Gebrandmarkt"] = {
156225,
197996,
227490,
227491,
227498,
227499,
227500,
229579,
229580,
229581,
229582,
229583,
1252138,
1252793,
},
["Beschädigter Panzer"] = {
156226,
156227,
156229,
156230,
156231,
156232,
158002,
462822,
1279516,
1280275,
},
["Arkaner Zorn"] = {
156234,
156238,
156239,
160369,
160370,
163968,
178419,
302270,
},
["Prefight Cosmetic Boss Aura"] = {
156237,
},
["Säurestrom"] = {
156240,
156243,
156297,
156300,
156309,
156324,
160465,
},
["Prefight Cosmetics - Stalker Periodic Aura - MRN"] = {
156255,
},
["Screen Effect"] = {
156262,
},
["Update Phases and Zone Auras"] = {
156263,
},
["Sprengfassexplosion"] = {
156265,
},
["Hat Fass"] = {
156267,
156271,
156272,
156273,
156275,
156276,
},
["Ore Visual"] = {
156268,
347296,
347297,
347583,
347586,
347587,
347590,
347592,
},
["Erzkollision"] = {
156269,
347298,
347352,
347582,
347585,
347588,
347589,
347591,
},
["Gewehr abfeuern"] = {
156270,
189000,
195900,
205207,
360804,
365425,
416162,
1228037,
1233855,
},
["Standpauke"] = {
156274,
164684,
},
["Rund gemacht"] = {
156281,
166385,
},
["Champion starten"] = {
156284,
},
["Cleanup"] = {
156286,
168871,
172096,
172136,
179540,
179544,
179702,
179788,
179973,
180099,
188754,
258715,
262271,
279923,
280638,
298819,
299311,
299462,
333830,
343513,
345354,
347752,
},
["Chest-Bump NPC"] = {
156298,
156299,
},
["Schwarzfelsmörser"] = {
156301,
160963,
161258,
163541,
163544,
163550,
163741,
166084,
176116,
},
["Schrapnellexplosion"] = {
156303,
160943,
166675,
166676,
167516,
168910,
170750,
176283,
177001,
221357,
221358,
221432,
221433,
221438,
247923,
247927,
247929,
247932,
247939,
247944,
247949,
251223,
251224,
255641,
268222,
268223,
268224,
273778,
283868,
283869,
465089,
},
["Schweres Schmettern"] = {
156305,
465905,
},
["Eiserne Tobsucht"] = {
156307,
156308,
},
["Lavaschock"] = {
156310,
273448,
273449,
273453,
},
["Chest-Bump VFX Stalker"] = {
156313,
156315,
156316,
},
["Force Player to Cast Rope"] = {
156317,
},
["Spear Throw - Rope"] = {
156318,
},
["Kauterisierender Blitz"] = {
156323,
160140,
160177,
1236116,
},
["Dämonenflügel"] = {
156326,
},
["Mod Scale 10-30%"] = {
156328,
},
["Skall Trigger"] = {
156331,
},
["Mama?"] = {
156339,
156342,
},
["Dummy to Confused Peachick"] = {
156343,
},
["Taucherhelm von Grommar"] = {
156344,
},
["Taucheranzug von Grommar"] = {
156347,
156353,
},
["Vulkanbombe"] = {
156348,
156349,
156413,
},
["Gallenpfütze"] = {
156351,
156352,
156355,
156356,
157537,
},
["Chat Bubble"] = {
156354,
382694,
382695,
},
["Schwarzfelsschrapnelle"] = {
156357,
160996,
},
["Grimmgleisdepot"] = {
156363,
161181,
161287,
164736,
164739,
166293,
166324,
166328,
166329,
166583,
167027,
167030,
167042,
167044,
167045,
167046,
167591,
171568,
171756,
171774,
171941,
174940,
174941,
178417,
178494,
178745,
178746,
178747,
178799,
178800,
387282,
387287,
387366,
},
["Cosmetic"] = {
156365,
159522,
179296,
179300,
191722,
276983,
279498,
279592,
279594,
279601,
279602,
280326,
280597,
280925,
280998,
281040,
281348,
281401,
281421,
281434,
313317,
313328,
396723,
397075,
397492,
398071,
398072,
398073,
429361,
472404,
472405,
472411,
472412,
472413,
472414,
472415,
472418,
472419,
472420,
1215152,
1215638,
1215788,
1215851,
1216115,
1216128,
1216888,
1216889,
1223181,
1223185,
1249175,
},
["Blutwirbel"] = {
156366,
163616,
1216637,
1216643,
1270805,
},
["Blutiger Vortex"] = {
156367,
},
["Verseuchtes Blut"] = {
156368,
1284471,
1284483,
1284484,
},
["Thunderlord Outer Barrier Credit"] = {
156372,
},
["Explosiver Splitter"] = {
156374,
156388,
156390,
160453,
},
["Cosmetic - Chains (Base -> Breath) - Breaks On Combat"] = {
156376,
},
["Exercise: Force Cast"] = {
156378,
},
["Explosion der Annäherungsmine"] = {
156380,
167308,
},
["Essenztransfer"] = {
156381,
244494,
252776,
252777,
366744,
366749,
},
["Nervenschocker"] = {
156385,
156387,
156389,
},
["Play Yuuri Scene"] = {
156394,
},
["Test Cup Visual"] = {
156397,
},
["Eisenrückhand"] = {
156398,
},
["Explosion des Vorratsraums"] = {
156399,
},
["Geschmolzene Schlacke"] = {
156400,
156401,
156825,
177377,
229394,
229395,
403040,
403043,
427729,
},
["AUSLÖSCHUNG"] = {
156406,
156439,
175139,
},
["Minenfeldleger"] = {
156407,
},
["Placed Proximity Mine"] = {
156416,
},
["Draenischer Trank der Beweglichkeit"] = {
156423,
156577,
},
["Draenischer Trank der Intelligenz"] = {
156426,
156578,
},
["Roboraserei"] = {
156427,
},
["Draenischer Trank der Stärke"] = {
156428,
156579,
},
["Draenischer Trank der Vielseitigkeit"] = {
156430,
156580,
},
["Debug - Garrison - Create Townie, Alchemist"] = {
156431,
},
["Draenischer Trank der Manakanalisierung"] = {
156432,
156581,
},
["Debug - Garrison - Create Object, Alchemist - Chair"] = {
156433,
},
["Debug - Garrison - Create Object, Alchemist - Use Standing"] = {
156434,
},
["Schwarzstichgiftpirscher beschwören"] = {
156435,
156911,
},
["Draenischer Manatrank"] = {
156436,
156582,
},
["Eilige Benommenheit"] = {
156437,
},
["Heiltonikum"] = {
156438,
172540,
},
["Demolition Random"] = {
156440,
},
["Demolition Player"] = {
156441,
},
["Demolition Falloff"] = {
156442,
},
["Schwarzstichgift beschwören"] = {
156443,
},
["Mikrowellenschlag"] = {
156444,
},
["Draenischer Trank der Verjüngung"] = {
156445,
156584,
},
["Schwarzstichgiftnetz"] = {
156447,
},
["Hyperbohrerrakete"] = {
156450,
},
["Knochenmalmerseile"] = {
156456,
156459,
156462,
156463,
},
["Gewaltiger Einsturz"] = {
156460,
156479,
156503,
},
["Berauschende Visionen"] = {
156461,
},
["Magnetische Schleuder"] = {
156464,
156465,
156466,
},
["Destruktive Resonanz"] = {
156467,
156469,
156639,
156673,
156734,
156799,
156800,
156923,
156941,
159200,
160342,
164074,
174106,
174116,
178410,
178413,
},
["Blutschattens Gefängnis"] = {
156468,
},
["Höllenenergie"] = {
156470,
},
["Arkane Entartung beschwören"] = {
156471,
164318,
},
["Schockstarter"] = {
156473,
156474,
},
["Trümmerhaufen"] = {
156480,
},
["UNUSED"] = {
156481,
156562,
156565,
156566,
156570,
156573,
156574,
156575,
156583,
160961,
160967,
160976,
160980,
160985,
160988,
163345,
163521,
255613,
281918,
296929,
311807,
316282,
316284,
316289,
316290,
316293,
316294,
316430,
316431,
322558,
336831,
1239280,
1239686,
},
["Magnetische Persönlichkeit"] = {
156482,
156483,
156484,
},
["Magnetischer Ausbruch"] = {
156485,
},
["Verzögerte Belagerungsbombe"] = {
156489,
158084,
159480,
159481,
159482,
160050,
162286,
174816,
},
["Knochenmalmerspeer beschwören"] = {
156490,
},
["Create Reset Area Triggers"] = {
156492,
},
["Knochenmalmerspeer"] = {
156495,
},
["Gravitationsleere"] = {
156499,
156502,
156516,
},
["Cosmetic Spear"] = {
156504,
},
["Schleichende Trugbilder"] = {
156512,
},
["Trugbilder verschwinden lassen"] = {
156514,
},
["Dämonische Essenz"] = {
156519,
159803,
221431,
221434,
221436,
221437,
229293,
},
["Animate Obliterator"] = {
156525,
},
["Send General Trigger 7"] = {
156526,
},
["Animate Obliterator 2"] = {
156528,
},
["Brandkontrolle"] = {
156532,
},
["Brandausbreitung"] = {
156533,
},
["Blaze Summon"] = {
156535,
},
["Boss Emote To Player"] = {
156536,
156557,
156558,
},
["Disabled"] = {
156538,
},
["Dunkler Stern"] = {
156539,
156545,
156551,
178607,
178609,
184540,
369774,
397631,
397632,
397633,
397634,
397635,
397636,
1225405,
1225452,
1225453,
1225473,
1226659,
1226660,
1248134,
1248137,
},
["Fahlen Koloss reiten"] = {
156540,
},
["Von fahlem Koloss springen"] = {
156541,
},
["Verkrüppelnder Suplex"] = {
156542,
156543,
156546,
156547,
156609,
156611,
156612,
156613,
156938,
156971,
},
["Fahrender Zug"] = {
156553,
156554,
165197,
176312,
176822,
176823,
},
["Draenischer Stein der Weisen"] = {
156560,
157136,
},
["Sichelöl"] = {
156585,
},
["Alchemistenkessel"] = {
156586,
160434,
167622,
},
["Alchemischer Katalysator"] = {
156587,
168042,
},
["Alchemischer Katalysator - Feuerwurz"] = {
156588,
},
["Alchemischer Katalysator - Fliegenfalle"] = {
156589,
},
["Alchemischer Katalysator - Sternenblume"] = {
156590,
},
["Uralchemie"] = {
156591,
},
["Alchemischer Katalysator - Orchidee"] = {
156592,
},
["Alchemischer Katalysator - Lotus"] = {
156593,
},
["Buch verbrannt"] = {
156594,
},
["Buch verbrennen"] = {
156595,
160016,
},
["Debug - Garrison - Create Townie, Laborer"] = {
156597,
},
["Blutstöße"] = {
156601,
156610,
},
["Blaze Check Valid Location"] = {
156602,
156625,
156627,
},
["Alchemist von Draenor"] = {
156608,
},
["Eine Abhandlung über die Alchemie Draenors"] = {
156614,
},
["Gegner beschwören"] = {
156615,
207796,
207823,
207829,
253669,
255336,
262608,
298766,
301790,
},
["Spinnling zerstampfen"] = {
156622,
209829,
246449,
311575,
},
["Deathweb Spiderling Aura"] = {
156623,
},
["Mutationsserum"] = {
156624,
},
["Kugelfessel"] = {
156638,
167049,
254966,
327863,
331014,
331165,
331170,
},
["Entsetzt"] = {
156645,
209349,
265350,
343024,
346308,
},
["Konzentriertes Schnellfeuer"] = {
156649,
},
["Andenken eines Frostwolfveteranen"] = {
156654,
},
["Schwarzstichgiftbiss"] = {
156658,
},
["Water Burst"] = {
156663,
156674,
156680,
156682,
158068,
158072,
158073,
158074,
},
["Spinnengegengift"] = {
156664,
},
["Eisengeschoss"] = {
156666,
156669,
167239,
167365,
168994,
172327,
174177,
174209,
176285,
},
["Schwarzeisenpanzerung"] = {
156667,
},
["Helga beschwören"] = {
156668,
},
["Grulk beschwören"] = {
156670,
156697,
156700,
156703,
156865,
},
["6675"] = {
156675,
},
["Elementarpfeil"] = {
156677,
},
["Head Shot Bloody Explosion"] = {
156679,
},
["Brennendes Abfangen"] = {
156686,
},
["Brennende Detonation"] = {
156687,
},
["Unauslöschliche Flamme"] = {
156689,
156713,
298907,
},
["Helga Cosmetic"] = {
156690,
},
["Helga Leaves Cosmetic"] = {
156691,
},
["Force Player to Summon Helga"] = {
156693,
},
["Sprenggeschoss"] = {
156698,
156728,
156730,
156731,
},
["Bombardment Tracking Quest Complete"] = {
156699,
},
["Alex Force Skybox Debug"] = {
156707,
},
["Thunderlord Middle Barrier Credit"] = {
156711,
},
["Thunderlord Inner Barrier Credit"] = {
156712,
},
["Gegenstand geben - Babyrylak"] = {
156714,
},
["Babyrylak"] = {
156715,
},
["Kugel fixieren"] = {
156716,
156721,
},
["Todesgift"] = {
156717,
},
["Nekrotischer Ausbruch"] = {
156718,
313261,
323038,
343165,
343169,
343171,
349861,
416267,
417404,
},
["Verzauberte Bewaffnung beschwören"] = {
156724,
156725,
161409,
163644,
163822,
174217,
},
["Ping Spear Stalker"] = {
156732,
},
["Chain - Baby Rylak"] = {
156735,
},
["\"Mole Machine, Go Home!\""] = {
156736,
},
["Außerhalb der Grenzen -> Frostfeuergrat (Horde)"] = {
156737,
},
["Außerhalb der Grenzen -> Schattenmondtal (Allianz)"] = {
156740,
},
["Schmutzböe"] = {
156741,
246262,
},
["Sengende Federn"] = {
156742,
159381,
159382,
1253362,
1253527,
1253528,
},
["Character Upgrade Spell Tier"] = {
156747,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log"] = {
156748,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log - Self"] = {
156749,
},
["GUMM-E"] = {
156756,
},
["Laborexplosion"] = {
156760,
},
["Eisernen Grünschnabel herbeirufen"] = {
156761,
},
["Laserverteidigung"] = {
156771,
156786,
176565,
},
["Teleport zum Frostfeuergrat"] = {
156773,
},
["Teleport zum Dunklen Portal, Verwüstete Lande."] = {
156774,
347354,
},
["Verwundender Leerenschlag"] = {
156776,
},
["Feueraugen"] = {
156777,
156778,
173421,
},
["Neuraler Stummschalter"] = {
156779,
},
["Splitter der Seelen nehmen"] = {
156781,
},
["Debug - Garrison - Remove Need, LumberJack - Store Log - Self"] = {
156782,
},
["Podling Vignette Boss"] = {
156783,
},
["Garrison - Human Male - Carrying Lumber"] = {
156784,
},
["High Soulpriest Durem Visual"] = {
156787,
},
["Drain Soul Cosmetic"] = {
156792,
156862,
175502,
},
["Chakramvortex"] = {
156793,
1252843,
1281396,
1281411,
1281786,
1281809,
1281839,
1281845,
},
["Panzer der Eisernen Horde beschwören"] = {
156795,
},
["Uncorrupted Spirit Visual"] = {
156797,
156798,
},
["Überschuss"] = {
156802,
156804,
159172,
159173,
159183,
213180,
221772,
224320,
224321,
224323,
224354,
224356,
},
["In Reichweite"] = {
156805,
197985,
205698,
235174,
243750,
},
["Cancel Summon Thrall, Drek'thar, Durotan"] = {
156820,
},
["Supererhitztes Fragment"] = {
156823,
},
["Infernoscheiterhaufen"] = {
156824,
},
["Schlackekrater"] = {
156826,
156827,
},
["Debug - Garrison - Create Townie, Jewelcrafter"] = {
156828,
},
["Im Wasser"] = {
156830,
1297722,
},
["Draenor Scaling Aura"] = {
156832,
},
["Schwarzfelsstacheln"] = {
156834,
},
["Verderbnisstrahl"] = {
156835,
159437,
229665,
362506,
362507,
},
["Disenchant Visual - Indefinite"] = {
156837,
},
["Molch beschwören"] = {
156846,
245677,
},
["Debug - Garrison - Push Need - 1-Shot, Laborer - Store Stone - Self"] = {
156847,
},
["Debug - Garrison - Remove Need, Laborer - Store Stone - Self"] = {
156848,
},
["Schallkanalisierung"] = {
156849,
},
["Garrison - Human Male - Carrying Stone"] = {
156850,
},
["Demonic Circle Visual"] = {
156860,
},
["Transformation: Gebrechen"] = {
156863,
},
["Steinmauer"] = {
156864,
156931,
156939,
156940,
156946,
156969,
156970,
157008,
157010,
157011,
157012,
161146,
162392,
},
["Transformation: Zerstörung"] = {
156866,
},
["Schreienden Einwohner von Telmor beschwören"] = {
156869,
},
["Apply Aura"] = {
156870,
156871,
156976,
205613,
205657,
205663,
205664,
205665,
205666,
205728,
},
["Restalaan und Wachen beschwören"] = {
156875,
},
["Script Effect"] = {
156876,
},
["Schwarzfelssperrfeuer"] = {
156877,
156878,
156879,
159289,
173459,
173461,
},
["Corki beschwören"] = {
156884,
},
["Überfahren"] = {
156889,
},
["Aurabeschwörung"] = {
156894,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Restalaan beschwören"] = {
156900,
},
["Drucküberladung"] = {
156902,
},
["Murmurs Glitzern"] = {
156904,
},
["Ride Out: Summon Suit Actor Outro"] = {
156905,
},
["Create Murmur Pet"] = {
156906,
},
["Wache 1 beschwören"] = {
156907,
165615,
},
["Wache 2 beschwören"] = {
156908,
165616,
},
["Flamme der Zuversicht"] = {
156910,
295722,
1279303,
},
["Ride Out: Summon Thaelin Actor Outro"] = {
156912,
},
["Garrison - Human Male - Carrying Ingots"] = {
156915,
},
["Debug - Garrison - Push Need - 1-Shot, Mining - Store ingots - Self"] = {
156916,
},
["Druckregler"] = {
156918,
},
["Transformation: Dämonologie"] = {
156919,
},
["Saat der Böswilligkeit"] = {
156921,
156924,
166451,
},
["Seelenaegis"] = {
156922,
},
["Schlackeausbruch"] = {
156928,
156930,
157029,
389059,
395656,
},
["Helga Entrance Tmer"] = {
156942,
},
["Create Shipment Test"] = {
156944,
},
["Riesiger Schlackeausbruch"] = {
156948,
157032,
},
["Helga steigt auf Riesenreittier"] = {
156949,
156950,
},
["Garrison - LumberJack - Drop Lumber"] = {
156951,
},
["Helga Instant Kill Gargantuan"] = {
156952,
},
["Garrison - Create LumberPile"] = {
156953,
},
["Leerenform"] = {
156955,
163715,
253253,
259404,
266301,
268305,
275135,
277605,
296549,
318538,
},
["Replikationsmine"] = {
156957,
},
["Stärkungsmine"] = {
156958,
},
["Verschiebungsmine"] = {
156959,
},
["Standardmine"] = {
156961,
},
["Berührung des Chaos"] = {
156967,
156968,
169028,
174754,
},
["Replikationsoptik"] = {
156977,
},
["Send General Trigger 333"] = {
156978,
156979,
},
["Rune der zerschmetternden Erde"] = {
156980,
156981,
157042,
161807,
161839,
161841,
161923,
},
["Fortification Visual"] = {
156982,
},
["Displacement Visual"] = {
156983,
},
["Ultravernichterexplosion"] = {
156985,
},
["Turalyons Gerechtigkeit"] = {
156987,
},
["Uthers Einsicht"] = {
156988,
},
["Liadrins Rechtschaffenheit"] = {
156989,
},
["Maraads Wahrheit"] = {
156990,
},
["Siegel brechen"] = {
156992,
315838,
315844,
315846,
356221,
392420,
},
["Darmspießer beschwören"] = {
156993,
},
["Rost reparieren"] = {
156995,
},
["Schlackebomben befestigen"] = {
157000,
},
["Chaoswelle"] = {
157001,
157002,
177288,
177289,
217954,
217958,
218118,
248650,
248663,
248665,
},
["Teufelshöhle"] = {
157003,
},
["Massiver Hieb"] = {
157005,
173582,
183791,
253523,
292903,
320734,
347091,
},
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["Dickhäutertöter"] = {
157013,
},
["template"] = {
157016,
},
["Solarzorn"] = {
157020,
158429,
177452,
204842,
264125,
283386,
292668,
292669,
312964,
326690,
387091,
1236972,
},
["Geknickter Frostwurzstängel"] = {
157022,
},
["Geknickter Feuerwurzstängel"] = {
157023,
},
["Sekret einer Gorgrondfliegenfalle"] = {
157024,
},
["Sternenblüte"] = {
157025,
},
["Nagrandpfeilkelchblüte"] = {
157027,
},
["Taladororchideenblüte"] = {
157028,
},
["Heiliger Strahl"] = {
157030,
158565,
313569,
372969,
1234583,
1234897,
1235193,
},
["Ride Out: The Suit's Rockets"] = {
157033,
},
["Widerstandskraft der Naaru"] = {
157035,
},
["Schnelligkeit der Naaru"] = {
157038,
},
["Dämonischer Sprung"] = {
157039,
157040,
157041,
169157,
169183,
173207,
173697,
176020,
176022,
176340,
179936,
183391,
183408,
185512,
185515,
190011,
190012,
190042,
},
["Vom Licht gerettet"] = {
157047,
157128,
461578,
},
["Letztes Urteil"] = {
157048,
162221,
198038,
282124,
315822,
315825,
315828,
336872,
337228,
337247,
383327,
383328,
383329,
414949,
1251812,
},
["Donnernde Hiebe"] = {
157054,
157055,
162355,
},
["Rune der klammernden Erde"] = {
157056,
157059,
157060,
157061,
157212,
},
["Klammernde Erde"] = {
157062,
157063,
157064,
157065,
160957,
161163,
},
["Walter"] = {
157066,
},
["Schwarzfelszephyrium"] = {
157067,
},
["Wormhole 01"] = {
157074,
},
["Wind Ramp F"] = {
157075,
},
["Wormhole 02"] = {
157079,
},
["Wormhole 03"] = {
157080,
},
["Leerenstöße"] = {
157081,
157094,
157588,
157589,
166749,
},
["Wind Ramp G"] = {
157082,
},
["Wind Ramp H"] = {
157083,
},
["Wind Ramp I"] = {
157084,
},
["Wind Ramp J"] = {
157085,
},
["Wind Ramp K"] = {
157086,
},
["Wind Ramp N"] = {
157087,
},
["Wind Ramp O"] = {
157088,
},
["Wind Ramp P"] = {
157089,
},
["Wind Ramp Q"] = {
157090,
},
["Wind Ramp S"] = {
157091,
},
["Wind Ramp U"] = {
157092,
},
["Wind Ramp V"] = {
157093,
},
["Reverse Death"] = {
157099,
},
["Wormhole 04"] = {
157104,
},
["Wormhole 05"] = {
157105,
},
["Wormhole 06"] = {
157106,
},
["Wormhole 07"] = {
157107,
},
["Wormhole 08"] = {
157108,
},
["Wormhole 09"] = {
157109,
},
["Wormhole 10"] = {
157110,
},
["Wormhole 11"] = {
157111,
},
["Wormhole 12"] = {
157112,
},
["Wormhole 13"] = {
157113,
},
["Wormhole 14"] = {
157115,
},
["Wormhole 15"] = {
157116,
},
["Wormhole 16"] = {
157117,
},
["Phase Transition Teleport"] = {
157119,
157123,
},
["Savage Vengeance Accepted"] = {
157130,
},
["Kürzlich vom Licht gerettet"] = {
157131,
},
["An Deck springen"] = {
157137,
157198,
},
["Wirbelbruch"] = {
157139,
},
["Endszenario für 'Sturz von Shan'Bu' starten"] = {
157140,
},
["Debug - Garrison - Create Townie, dog"] = {
157155,
},
["Wurmlochteleport"] = {
157157,
157186,
157187,
157189,
157190,
157192,
163833,
163834,
163835,
163836,
163837,
163838,
163839,
163840,
163841,
163842,
207123,
207130,
207131,
207132,
207136,
250796,
299083,
299084,
324031,
},
["Drill Engine A Death"] = {
157162,
},
["Drill Engine B Death"] = {
157164,
},
["Sehne durchtrennen"] = {
157165,
157167,
375430,
},
["Class Specific Res"] = {
157175,
},
["Griff der Leere"] = {
157176,
157204,
},
["Schattenstasis"] = {
157177,
157179,
157188,
157196,
},
["Garrison - Farm - Fear Varmints"] = {
157185,
},
["Ticker beschwören"] = {
157191,
245931,
},
["Burn Them Down Accepted"] = {
157195,
},
["Um eine gefallene Legende trauern"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["Knochenhäuter beschwören"] = {
157213,
},
["Ehrgeiz"] = {
157224,
157658,
305772,
},
["Eulkinraserei"] = {
157228,
231042,
},
["Leerenhülle"] = {
157234,
160312,
165880,
430748,
430754,
430758,
445262,
1231932,
1237689,
1257181,
1264148,
1271770,
},
["Rangari Arepheon beschwören"] = {
157236,
},
["Thunderlord Barricade Destroyed - Middle"] = {
157237,
},
["Thunderlord Barricade Destroyed - Outer"] = {
157238,
},
["Chaotische Entladung"] = {
157240,
243477,
407395,
407396,
407398,
407399,
},
["Wehklagen der Rastlosen"] = {
157241,
},
["Replikator"] = {
157249,
},
["Zorn der Vergessenen"] = {
157251,
},
["Das Lied des Ambosses"] = {
157253,
173709,
176458,
},
["Verschiebungsladung"] = {
157254,
},
["Aufgeregt"] = {
157259,
},
["Gyrokopter beschwören"] = {
157260,
157876,
276249,
277238,
280606,
299855,
383484,
383741,
},
["Aura Purple Short"] = {
157262,
},
["Phase Controller"] = {
157263,
},
["Unstete Anomalien"] = {
157265,
158503,
158512,
159158,
159159,
161376,
161377,
161378,
161380,
161381,
161382,
},
["Vigilant Submerge State"] = {
157266,
},
["Runenstein erwecken"] = {
157278,
158025,
},
["Beute fressen"] = {
157285,
},
["Teufelsbarriere"] = {
157297,
181966,
185249,
202955,
202971,
234222,
235424,
235639,
416251,
1250238,
1250240,
},
["Sturmelementar"] = {
157299,
192249,
},
["Cosmetic - Evil Teleport Visual Only (Spawn)"] = {
157315,
},
["Machtnova"] = {
157316,
157320,
157325,
157327,
157349,
157353,
164227,
203090,
203139,
},
["Ursturmelementar"] = {
157319,
},
["Raleens Segen"] = {
157321,
},
["Machtnova: gestärkt"] = {
157323,
},
["Raleen beschwören"] = {
157324,
157456,
},
["Verderbnisritual"] = {
157326,
157419,
159439,
},
["Break the Seals - Abandon"] = {
157329,
},
["Besudelte Seele"] = {
157330,
},
["Windböe"] = {
157331,
190567,
204853,
217185,
217198,
217206,
217211,
217212,
226180,
263806,
314120,
314123,
322806,
385003,
385016,
385017,
392389,
},
["Leerenzustand"] = {
157350,
157510,
160041,
250611,
255954,
256112,
256482,
},
["Lähmender Stich"] = {
157356,
295158,
362976,
},
["Machtnova: Reproduktion"] = {
157357,
164240,
164254,
},
["Schreckensschlag"] = {
157360,
188907,
251094,
252027,
258162,
},
["Rollgeschwindigkeitssteuerung"] = {
157361,
},
["Feurige Spur"] = {
157364,
157420,
167270,
170778,
170779,
170780,
176343,
176344,
176347,
181772,
},
["Leerenzorn"] = {
157368,
317019,
1236802,
1236953,
},
["Sturmzorn"] = {
157375,
157382,
157384,
269005,
301039,
334175,
1233179,
1233181,
1233196,
1239375,
1242225,
},
["Kuu'rat"] = {
157385,
},
["Spähersignal"] = {
157386,
158374,
},
["Jägersignal"] = {
157387,
158375,
},
["Schlächtersignal"] = {
157388,
158377,
},
["Kriegsanführersignal"] = {
157390,
158378,
},
["Schattenkriecher"] = {
157405,
},
["Knisternde Leere"] = {
157406,
161632,
},
["Windlaufen"] = {
157411,
166646,
219222,
219223,
364944,
365080,
377860,
460478,
},
["Launch NPC Pet Battle"] = {
157417,
},
["Kopf von Giftschatten"] = {
157418,
},
["Ping Back"] = {
157423,
219103,
},
["Magmakrabblermatsch"] = {
157429,
},
["Magmakrabbler zerstampfen"] = {
157430,
},
["Kritische Treffer"] = {
157442,
157443,
157444,
157445,
157447,
221351,
},
["Cosmetic Phase 3132"] = {
157463,
},
["Flammenausbruch"] = {
157467,
288256,
376783,
394652,
413005,
454837,
},
["Arkanblitze"] = {
157505,
157506,
157507,
157508,
169614,
169615,
271694,
},
["Schattenlande der Blutschläger"] = {
157509,
157511,
},
["Schwarzfelsfragment"] = {
157516,
},
["Echteisennugget"] = {
157517,
},
["Heiliger Zauber"] = {
157518,
},
["Garrison Test Creature Spell 2"] = {
157519,
},
["Garrison Test Creature Spell 3"] = {
157520,
},
["Garrison Test Creature Spell 4"] = {
157521,
},
["Garrison Test Creature Spell 5"] = {
157522,
},
["Garrison Test Creature Spell 6"] = {
157523,
},
["Kill Credit / Aura"] = {
157524,
164814,
},
["Leerenschildtotem"] = {
157526,
},
["Sumpfschlag"] = {
157528,
},
["Tracking Quest: Blook"] = {
157539,
},
["Cancel Aura - Demon Creator"] = {
157540,
},
["Cosmetic Phase - Blook"] = {
157541,
},
["Signal des Rutengängers"] = {
157543,
},
["Debug - Garrison - Push Advert - Conga"] = {
157544,
},
["Summon Sentry Bunny"] = {
157546,
232157,
232166,
232167,
232168,
232172,
232191,
232409,
232416,
232423,
232446,
232447,
232465,
286697,
286707,
291921,
310983,
311297,
},
["Erde unterwerfen"] = {
157548,
157551,
},
["Summon Gazlowe Actor"] = {
157550,
},
["Wärme der Erde"] = {
157552,
},
["Rückkehr zur Erde"] = {
157554,
157555,
},
["Gleichmut"] = {
157558,
221476,
285272,
},
["Frost Nova"] = {
157563,
236601,
},
["Tickers Gyrokopter beschwören"] = {
157566,
},
["Test multistrike Buff"] = {
157574,
},
["Test crit Buff"] = {
157575,
},
["Test haste Buff"] = {
157577,
},
["Test mastery Buff"] = {
157579,
},
["Test Versatility Buff"] = {
157580,
167104,
},
["Test armor Buff"] = {
157587,
},
["NLC Script Test"] = {
157591,
},
["Wellenschlag"] = {
157592,
157659,
161049,
161437,
173812,
173813,
173825,
},
["Bug 383622 - No Apply Aura Root"] = {
157596,
},
["Fehler 383622 - Fehler? Was für ein Fehler?"] = {
157597,
},
["Bohrerkupplung A offen"] = {
157600,
},
["Bohrerkupplung B geschlossen"] = {
157602,
},
["Tuulani und Mehlar beschwören"] = {
157626,
},
["Ping Void Claw"] = {
157635,
},
["Realitätszerreißung"] = {
157649,
157650,
157655,
},
["The Search for...: Slaves - On Gossip"] = {
157690,
},
["Sklaveninformation"] = {
157691,
157692,
157693,
157694,
157706,
},
["General Trigger 99"] = {
157710,
219474,
234662,
255576,
275120,
},
["Debug - Garrison - Impose Need, Conga"] = {
157720,
},
["Faszinierender Fruchthut"] = {
157737,
},
["At Arms"] = {
157739,
173331,
},
["Tuulani und Namuun beschwören"] = {
157746,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Rune der Verschiebung aktivieren"] = {
157819,
},
["Replication Power Up Visual"] = {
157820,
},
["Flix beschwören"] = {
157827,
},
["Tigerschildfliege"] = {
157829,
},
["Gesucht: Darmquetsch der Zerstörer"] = {
157833,
157835,
},
["Gesucht: Kopfgeld für Grondo"] = {
157834,
157836,
},
["Shoulder Charge Visual"] = {
157844,
157845,
},
["Gronnjägerspäher rufen"] = {
157847,
},
["Pfadfinderspäher rufen"] = {
157848,
},
["Void State (50% Alpha)"] = {
157849,
},
["Debug - Garrison - Report ClockHour worldstate test"] = {
157850,
},
["Bombardementmuster: Alpha"] = {
157854,
157856,
},
["Die Leere entfesseln"] = {
157855,
171901,
221156,
221158,
428532,
428538,
},
["Heilung der Ango'rosh"] = {
157864,
157865,
},
["Leerensplitter beschwören"] = {
157866,
157868,
466074,
},
["Owynn steht auf"] = {
157869,
},
["Burned Cancel"] = {
157871,
},
["Debug - Garrison - Create Object, Seat - Inn"] = {
157873,
},
["Hinter dem Schleier"] = {
157874,
159396,
162563,
178509,
},
["Fly - !INTERNAL!"] = {
157875,
},
["Verdammniswache umbenennen"] = {
157877,
},
["Mod Aura Vision - Quest Zone-Specific 1"] = {
157881,
163469,
172458,
209198,
250328,
250332,
},
["Adam Test Missile"] = {
157883,
},
["Aus Krug der Eisernen Horde trinken"] = {
157885,
},
["Bombardementmuster: Omega"] = {
157886,
},
["Teufelskette (Hals)"] = {
157887,
},
["Angreifende Ratten beschwören"] = {
157888,
},
["Schneeuntertauchmodus"] = {
157889,
},
["Teufelskette (Rechte Hand)"] = {
157890,
},
["Teufelskette (Linke Hand)"] = {
157891,
},
["Teufelskette (Rechter Fuß)"] = {
157892,
},
["Teufelskette (Linker Fuß)"] = {
157893,
},
["Terrorwache umbenennen"] = {
157894,
},
["Höllenbestie umbenennen"] = {
157895,
},
["Abyssal umbenennen"] = {
157896,
},
["Rexxars Vogel"] = {
157911,
},
["Anhänger: Schattenjäger Rala"] = {
157914,
},
["Austreibung"] = {
157915,
},
["Sprungschmettern"] = {
157922,
157923,
157925,
157926,
161906,
1258168,
1258173,
},
["Puff"] = {
157928,
159046,
188947,
422316,
424518,
1219727,
},
["Summon Owynn Graddock (Seeking The Truth)"] = {
157930,
},
["Verderbter Schlitzer"] = {
157932,
185977,
228068,
231304,
232162,
},
["Owynn"] = {
157935,
},
["Cosmetic - Smoke / Spark"] = {
157937,
},
["Bumerangaxt"] = {
157949,
},
["Bluttriefender Herzsucher"] = {
157950,
158008,
158009,
158010,
},
["Aggressiver Gemütszustand"] = {
157951,
},
["Ogron-Abwehrmittel"] = {
157954,
},
["Thisalee beschwören"] = {
157955,
170311,
238701,
239120,
239203,
},
["Aren beschwören"] = {
157956,
171509,
},
["Maker's Mark: Credit Check"] = {
157958,
},
["Kill Credit 001"] = {
157963,
},
["Macht der Replikation"] = {
157964,
166389,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["Versengende Hitze"] = {
157973,
308094,
326332,
451898,
},
["Stillstehen und Fleisch fressen"] = {
157989,
},
["Stillstehen und Knochen fressen"] = {
157990,
},
["Gorengrabung"] = {
157991,
},
["Gorenfelsenfresser"] = {
157992,
},
["Erdbebenerschütterung mit Ton (nur Spielercharaktere)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["Seelenschänder"] = {
157999,
163157,
176585,
176601,
176602,
},
["Soulgrinder Death Beam"] = {
158000,
},
["Rylakjunges beschwören"] = {
158003,
},
["Ins Eis graben"] = {
158004,
159282,
},
["Dunkeleisenmine platzieren"] = {
158005,
},
["Dunkeleisenmine"] = {
158007,
},
["Macht der Verschiebung"] = {
158013,
},
["Aufbäumender Ansturm"] = {
158014,
158020,
199146,
302972,
314852,
330394,
},
["Wütender Gemütszustand"] = {
158016,
},
["Wilder Gemütszustand"] = {
158017,
},
["Todesurteil entfernen"] = {
158021,
},
["Womp"] = {
158024,
310330,
},
["Schwächendes Brüllen"] = {
158026,
158057,
357233,
},
["Köder für kieferlose Schleicher"] = {
158031,
},
["Sanfter Fall"] = {
158032,
},
["Temperatur messen"] = {
158033,
},
["Köder für dicke Schläfer"] = {
158034,
},
["Köder für blinde Seestöre"] = {
158035,
},
["Köder für Feuerammoniten"] = {
158036,
},
["Köder für Seeskorpione"] = {
158037,
},
["Köder für Tiefenschluckaale"] = {
158038,
},
["Köder für Schwarzwasserpeitschflossen"] = {
158039,
},
["Stone Cosmetic"] = {
158041,
167302,
167537,
168337,
},
["Kolossales Herz sammeln"] = {
158042,
},
["Orcs werden in den Boden gezogen"] = {
158043,
},
["Staubtritt"] = {
158045,
158046,
},
["Alle bannen"] = {
158047,
160208,
},
["Garrison - Banter with Target"] = {
158048,
},
["Gabe des Talbuks"] = {
158050,
158056,
158058,
158059,
},
["Das Schattentor"] = {
158051,
},
["Massives vernichtendes Schmettern"] = {
158054,
176447,
},
["Auchindounteleporter"] = {
158055,
164001,
172653,
172654,
172706,
},
["Williges Opfer"] = {
158060,
260626,
1250957,
},
["Gesegnete Wasser der Reinheit"] = {
158061,
},
["Summon Rylak Taxi/Scene"] = {
158062,
},
["Summon Gazlowe Guardian"] = {
158064,
},
["Maintain Summon: Gazlowe Guardian"] = {
158065,
},
["Ein Ei tragen"] = {
158066,
},
["Summon Rylak Taxi"] = {
158077,
},
["Kristallisiertes Blut"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["Kampfgestählt"] = {
158082,
306272,
385088,
},
["Durchbohrender Ansturm"] = {
158085,
165328,
165731,
165732,
165733,
166982,
323752,
336029,
387965,
421400,
},
["Wirbelnde Chakram"] = {
158086,
158088,
},
["Corpse Phase"] = {
158092,
},
["Unterbrechender Schrei"] = {
158093,
158102,
162232,
162256,
162259,
183455,
302398,
304646,
321240,
386071,
458397,
1315273,
},
["Summon Owynn Graddock (The Shadow Gate)"] = {
158096,
},
["Geladene Chakram"] = {
158099,
158100,
158105,
158107,
},
["Wirbelnder Spalter"] = {
158101,
1271744,
},
["Geladene Wolke"] = {
158103,
158115,
158116,
},
["Teufelsbrecherketten"] = {
158109,
158121,
158122,
158123,
159000,
},
["Raketenausstieg"] = {
158113,
283038,
1217190,
},
["Kettenchakram"] = {
158114,
158117,
158118,
},
["Schredderwirbel"] = {
158128,
},
["Rune des Steingeysirs"] = {
158130,
158132,
158135,
158137,
158138,
158169,
158170,
158173,
161886,
161892,
161909,
162382,
170469,
},
["Pulverisiert"] = {
158140,
174452,
174825,
1257094,
},
["Chakram"] = {
158142,
158143,
166998,
375891,
375892,
375893,
375894,
},
["Chain - Infant Rylak"] = {
158145,
},
["Motorkontrollschlüssel der Eisernen Horde"] = {
158147,
},
["Chakramfächer"] = {
158149,
},
["Zerfleischender Hieb"] = {
158150,
162672,
329563,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["Einschüchtern"] = {
158158,
158189,
161595,
198557,
},
["Kaleidoskop"] = {
158160,
158161,
158163,
158167,
158178,
158179,
158180,
158181,
158182,
160038,
},
["Gazlowe Throws Fuel to Thaelin"] = {
158164,
},
["Geplatzte Trommelfelle"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["Bestienbrecher reiten"] = {
158184,
},
["Vorräte abwerfen"] = {
158191,
},
["Leuchten"] = {
158192,
209826,
244539,
244540,
268398,
283307,
320177,
320184,
1266503,
},
["Brutales Zerschmettern"] = {
158193,
174478,
200424,
200425,
369811,
},
["Vorratskiste schleppen"] = {
158196,
},
["Mama rufen"] = {
158197,
184038,
194861,
255209,
257554,
},
["Ritual abgeschlossen"] = {
158202,
173002,
213417,
235035,
298723,
332827,
},
["Rachgieriger Gemütszustand"] = {
158203,
},
["Vorratskiste der Frostwölfe"] = {
158211,
},
["Flammenbinder verwandeln"] = {
158214,
},
["Ruf des Berges"] = {
158215,
158217,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Von Wölfen und Kriegern"] = {
158228,
},
["Of Wolves and Warriors - Clean Up"] = {
158229,
},
["Splitterbomben"] = {
158240,
158243,
158266,
213974,
},
["Splitterbombe werfen"] = {
158244,
158265,
166077,
166078,
172572,
},
["Heißblütig"] = {
158246,
158247,
213049,
227683,
227684,
227685,
227686,
227687,
239304,
239305,
299992,
},
["Garrison - Guard - Hold Ready Pose"] = {
158248,
},
["Scene: Rocket Chicken Carries Cog"] = {
158249,
},
["Debug - Garrison - Face Your Opposite Direction, object Target"] = {
158250,
},
["Getriebeprüfung"] = {
158251,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Kristall überladen"] = {
158255,
158262,
220006,
},
["Play Scene: End"] = {
158257,
},
["Rüstung anlegen"] = {
158258,
267140,
267141,
},
["Monstrositätchen"] = {
158261,
},
["Feigling"] = {
158263,
194958,
},
["Aufgerüstet"] = {
158264,
},
["Mondschimmerodem"] = {
158267,
158268,
},
["Reitzauber"] = {
158269,
244993,
348125,
1232173,
1285449,
1285460,
1285717,
1285718,
},
["Camera Shake 1"] = {
158270,
},
["Camera Shake 2"] = {
158274,
},
["Camera Shake 3"] = {
158275,
},
["Elementar konsumieren"] = {
158276,
158288,
},
["Seele läutern"] = {
158278,
196166,
323436,
},
["Ambient Camera Shakes"] = {
158279,
},
["RP Theater - Prop - House"] = {
158281,
},
["Geläuterte Seele"] = {
158282,
158520,
258121,
},
["Scene: Rocket Chicken Carries Carbonfrost Flamecore"] = {
158283,
},
["RP Theater - Prop - Tree"] = {
158284,
},
["Scene: Rocket Chicken Carries Condensed Geyser Gas"] = {
158289,
},
["test area trigger"] = {
158294,
},
["test area trigger effect"] = {
158295,
},
["test area trigger2"] = {
158296,
},
["Bedrohlicher Schlag"] = {
158302,
},
["Zauber 'Bestienbrecher reiten' umkehren"] = {
158303,
},
["Beschützende Wut"] = {
158304,
214464,
},
["RP Theater - Chimney Smoke"] = {
158306,
},
["Ping Nearby Elekk"] = {
158308,
},
["RP Theater - Prop - Bush"] = {
158310,
},
["Selbstmörderische Fixierung"] = {
158311,
158422,
158427,
158451,
},
["RP Theater - Prop - Balcony"] = {
158312,
},
["rp theater - Make Prop Driver Emote - Talk"] = {
158313,
},
["rp theater - Make Prop Driver Emote - Exclaim"] = {
158314,
},
["Dunkle Jagd"] = {
158315,
190018,
201517,
201564,
201595,
1267121,
1267122,
1267124,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Scene: Mole Machine Ride"] = {
158317,
},
["test area trigger3"] = {
158318,
},
["Dunkle Jagd: Exekution"] = {
158321,
},
["Frostige Abrechnung"] = {
158324,
},
["Owynn Graddock beschwören"] = {
158325,
158925,
},
["Spawn Attackers"] = {
158326,
158327,
158672,
158673,
},
["Orlana Starkstirn beschwören"] = {
158328,
158926,
},
["Eingesammeltes Holz"] = {
158329,
},
["Desorientierungsgranate"] = {
158330,
158470,
158471,
},
["Tazer"] = {
158338,
178442,
298669,
298671,
},
["Metzelprojektile"] = {
158339,
},
["Wahnsinnige Seele"] = {
158344,
},
["Schilde unten"] = {
158345,
},
["Summon Wave Event 001"] = {
158346,
},
["Lumberjack Test Phase Terrain Aura"] = {
158347,
},
["Wave Event Interaction Aura"] = {
158348,
},
["Stachelige Hörner"] = {
158349,
},
["Creeping Moss 2"] = {
158351,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Sprengkörper der Eisernen Horde"] = {
158353,
163494,
163496,
163497,
170514,
},
["Summon Wave Event - Rylak Rider Boss"] = {
158354,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Horn fallenlassen"] = {
158361,
},
["Lavawerfer ausrüsten"] = {
158363,
},
["Gespenst beschwören"] = {
158368,
198276,
198278,
198279,
318246,
318247,
330789,
330790,
1245796,
1270080,
},
["Gaswolke"] = {
158369,
197243,
197245,
219257,
220044,
238443,
238445,
241804,
},
["Jagdhorn der Donnerfürsten"] = {
158370,
},
["Temporal Dispell"] = {
158379,
},
["Pulsierende Batterie - Verschwinden"] = {
158383,
158384,
},
["Eiserne Bindung"] = {
158388,
158393,
},
["Iron Binding Summon"] = {
158389,
158391,
},
["Iron Binding Instakill"] = {
158390,
},
["Iron Binding Visual"] = {
158394,
158399,
158400,
},
["Schattentorteleport"] = {
158396,
},
["Garrison - Guard - Hold Ready Pose - Bow"] = {
158401,
},
["Schattentor - geschlossen"] = {
158403,
},
["Dunkelspeere"] = {
158404,
},
["Client Scene Teleport"] = {
158406,
178093,
},
["Summon Rylak Wave 001"] = {
158426,
},
["Gaswolke verschwinden lassen"] = {
158428,
},
["Auferstandener Geist - Verschwinden"] = {
158430,
},
["Temporal Distortion 2"] = {
158432,
},
["Sonnenstrahlen"] = {
158433,
222399,
222402,
222405,
},
["Sonnenzone"] = {
158438,
158439,
158440,
158441,
160281,
160935,
163330,
},
["Kristallexplosion"] = {
158443,
158444,
182124,
243689,
243690,
396861,
432364,
},
["Attack Unit"] = {
158446,
},
["Letzter der Herde"] = {
158456,
},
["Überwältigende Verzweiflung"] = {
158458,
158460,
245178,
343916,
},
["Void Horror Cosmetic"] = {
158462,
},
["Donnerfürstenrylak beschwören"] = {
158463,
},
["Summon Rylak Wave 002"] = {
158466,
},
["Summon Rylak Wave 003"] = {
158469,
},
["Vorübergehende Erblindung"] = {
158472,
},
["Actor Dialogue"] = {
158473,
162803,
169873,
},
["Wilder Safarihelm"] = {
158474,
},
["Tracking Aura"] = {
158475,
159130,
161421,
331513,
353283,
},
["Tracking Aura Remove"] = {
158479,
161424,
},
["Ortsgebundener Sturm"] = {
158480,
158481,
158492,
174770,
},
["Orlana Event Complete"] = {
158482,
181993,
},
["Pflichtfeiern"] = {
158483,
},
["Goblinische Backkartoffel"] = {
158484,
158494,
},
["Wirbelvortex"] = {
158485,
158488,
160435,
160436,
},
["Safarihelm"] = {
158486,
},
["Feiert!"] = {
158487,
},
["Rückschlag des goblinischen heißen Eisens"] = {
158489,
158510,
},
["Goblinischer Bodybuilding Wettbewerb"] = {
158490,
},
["Goblinbodybuilder"] = {
158491,
},
["Bindendes Zermalmen"] = {
158493,
158499,
158813,
},
["Hüpfendes Zerschmettern"] = {
158502,
158811,
158812,
278703,
278705,
1257840,
1257841,
},
["Pechschlag"] = {
158505,
158585,
158588,
158593,
},
["Libellenwegelagerer"] = {
158511,
},
["Play Client-Side Scene: Flight to Wor'gol"] = {
158513,
},
["Geisterverblassung"] = {
158514,
},
["Lederwasserball"] = {
158515,
},
["Ritual des Schattens"] = {
158516,
158517,
158518,
158522,
158524,
269067,
269076,
269078,
269079,
269081,
},
["Doppelschlitzer"] = {
158521,
164218,
167198,
},
["Vertical Tree Chop"] = {
158523,
},
["Eisbärenüberraschung"] = {
158525,
158526,
158527,
158529,
158604,
},
["Chemische Keule"] = {
158528,
158531,
158532,
},
["Libelle überfallen"] = {
158533,
158545,
},
["Eitrige Spaltung"] = {
158534,
},
["The Totems that Bind - Gossip"] = {
158536,
},
["The Totems that Bind - Accept"] = {
158538,
},
["Mind Controller (Visual)"] = {
158539,
},
["Polarbeißer"] = {
158541,
},
["Garrison - Attack - Leadership (Reinforcements) Bar - Horde"] = {
158543,
},
["Ping Dranei"] = {
158544,
},
["Verheerende Schockwelle"] = {
158547,
},
["Heiße Hände"] = {
158548,
256705,
},
["Von Schatten umschlossen"] = {
158550,
},
["Scene: Rocket Chicken Ride Out"] = {
158554,
},
["Lederwasserball Ver. 2"] = {
158555,
},
["Lederwasserball Ver. 3"] = {
158562,
},
["Tritt ins Gesicht"] = {
158563,
199645,
306399,
433539,
1270770,
},
["Hammer schleudern"] = {
158566,
460298,
460303,
460304,
},
["Garrison Lumberjack Test - Carrying Lumber"] = {
158568,
},
["Cosmetic: Arcane Siphon"] = {
158569,
},
["Garrison - Attack - Enemies Killed - Remove Power Bar"] = {
158577,
},
["Gedankenkontrollgerät"] = {
158581,
},
["Magmaelementar binden"] = {
158586,
},
["Dominator Blast Timing Aura"] = {
158598,
},
["Geschützturm aufstellen"] = {
158599,
159585,
},
["Dominatorsalve"] = {
158601,
158602,
},
["Mal des Chaos"] = {
158605,
158609,
164161,
},
["Test - Larry's Prod"] = {
158613,
},
["Fessel"] = {
158619,
374638,
374655,
388523,
389080,
},
["End Intermission"] = {
158622,
},
["Void Horror Cosmetic Summon"] = {
158627,
},
["Test Garrison - Strike (Pierce Anim)"] = {
158629,
},
["Timber! [DNT]"] = {
158630,
},
["All is Revealed: Replay Scene"] = {
158633,
},
["Kugeln des Chaos"] = {
158639,
160447,
178415,
},
["Dominator Turret Death Visual"] = {
158640,
},
["Gelbe Sonne"] = {
158642,
},
["Scene: Mole Machine Ride Out"] = {
158645,
},
["Ladekette reiten"] = {
158646,
},
["Arkane Zerstreuung"] = {
158647,
},
["Kugel des Chaos"] = {
158648,
},
["Flammen entfesseln"] = {
158653,
175612,
175613,
},
["Gebundener Elementar"] = {
158654,
},
["Säuremagen"] = {
158655,
},
["Nicht bereit"] = {
158656,
},
["Schleuderwaffe"] = {
158661,
},
["Debug - Garrison - Test Push Advert"] = {
158663,
},
["Gesichtstritt"] = {
158665,
},
["Speer des Kriegsanführers"] = {
158667,
},
["Void Slave Cosmetic"] = {
158668,
},
["Rattenwächter beschwören"] = {
158670,
},
["Parasitärer Seestern"] = {
158671,
},
["Summon Rat Guardian 02"] = {
158674,
},
["Multiple Spells - Rat Guardians"] = {
158675,
},
["Der Auftakt"] = {
158676,
},
["Garrison - Attack - Stage 2 - Enemies Killed (Send Event)"] = {
158677,
},
["Getöteten Gegner hinzufügen"] = {
158678,
},
["Zurücksetzen"] = {
158679,
235742,
241020,
265137,
265180,
265184,
345768,
361740,
373906,
397457,
403560,
406541,
407101,
407105,
407106,
407130,
409349,
409350,
412817,
417578,
1225565,
1234437,
1246634,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Flammenwellen"] = {
158685,
158697,
158700,
159104,
159460,
421954,
421961,
421969,
424918,
},
["Wolfswächter beschwören"] = {
158687,
},
["Multiple Spells - Wolf Guardians"] = {
158688,
},
["Fischpheromone"] = {
158693,
},
["Kollabierende Entität"] = {
158703,
158705,
},
["Schattenzone"] = {
158704,
158711,
158848,
158852,
183161,
183162,
183762,
190818,
},
["Schützende Erde"] = {
158706,
158707,
},
["Summon Spirit 001"] = {
158715,
},
["Verzauberer von Draenor"] = {
158717,
},
["Schattenstatuetten beschwören"] = {
158719,
158854,
},
["Fackel werfen (Granate)"] = {
158720,
},
["End Ship Phase"] = {
158724,
},
["Auf einem Boot"] = {
158726,
246946,
246948,
247247,
276918,
},
["Schattenstatuette beschwören"] = {
158728,
158853,
},
["Schlachtschiffzerstörung"] = {
158730,
178845,
178853,
},
["Blutverderbnisaura"] = {
158731,
},
["Temporal Disturbance is Near"] = {
158736,
},
["Schmied von Draenor"] = {
158738,
},
["Ingenieur von Draenor"] = {
158740,
},
["Erste Hilfe von Draenor"] = {
158742,
},
["Angeln von Draenor"] = {
158744,
271664,
271665,
},
["Kräuterkundiger von Draenor"] = {
158746,
},
["Schreiber von Draenor"] = {
158749,
},
["Juwelenschleifer von Draenor"] = {
158751,
},
["Lederverarbeiter von Draenor"] = {
158753,
},
["Minenarbeiter von Draenor"] = {
158755,
},
["Kürschner von Draenor"] = {
158757,
},
["Schneider von Draenor"] = {
158759,
},
["Archäologie von Draenor"] = {
158763,
},
["Koch von Draenor"] = {
158766,
},
["Frozen Treasure Initiate"] = {
158767,
},
["Velen Cancels Grip of Death"] = {
158787,
},
["Anhänger: Abbild von Erzmagier Vargoth"] = {
158791,
},
["Gabe von Gul'dan"] = {
158799,
},
["Giftige Haut"] = {
158806,
158808,
1295095,
1295096,
},
["Phantomblitz"] = {
158809,
176696,
177287,
},
["Wolf Shled: Rope to Left Side"] = {
158814,
},
["Wolf Shled: Rope to Right Side"] = {
158815,
},
["Summon Spirit 000"] = {
158817,
},
["Qiana beschwören"] = {
158818,
},
["Ice Fury Death Visual"] = {
158820,
},
["Ice Block Shatters Visual"] = {
158822,
},
["Leuchtender Ruhestein"] = {
158825,
171258,
171259,
171324,
171325,
171326,
},
["Ice Block Start Visual"] = {
158826,
},
["Ping Ner'zhul"] = {
158829,
},
["Das Dunkle im Innern"] = {
158830,
158844,
158845,
158846,
},
["Wizard Ping Velen"] = {
158832,
},
["Wizard Ping Ner'zhul"] = {
158833,
},
["Summon Wizards Duel Target"] = {
158835,
},
["Warm Up Frostfire Finale Scenario"] = {
158837,
},
["Heilige Fesseln"] = {
158838,
422244,
1233178,
1233269,
},
["Regenguß"] = {
158839,
},
["Ner'zhuls Strahl"] = {
158840,
},
["Velens Strahl"] = {
158841,
},
["Shamanstone Visual Effect"] = {
158842,
},
["Garrison Event"] = {
158843,
},
["Mod Aura Vision - Quest Zone-Specific 2"] = {
158847,
159198,
211295,
364316,
},
["Owynn Visual/Pause Aura"] = {
158858,
},
["Zur Front schicken"] = {
158869,
158870,
},
["Utility Belt Visual Male"] = {
158875,
},
["Hauch des kritischen Trefferwerts"] = {
158877,
158880,
158892,
158907,
},
["Hauch des Tempos"] = {
158878,
158893,
158895,
158908,
},
["Hauch der Meisterschaft"] = {
158879,
158894,
158909,
158910,
},
["Hauch der Vielseitigkeit"] = {
158881,
158896,
158911,
},
["Gabe des kritischen Trefferwerts"] = {
158884,
158887,
158899,
158914,
},
["Gabe des Tempos"] = {
158885,
158900,
158902,
158915,
1266966,
},
["Gabe der Meisterschaft"] = {
158886,
158901,
158916,
158917,
1266967,
},
["Rost zerstören"] = {
158888,
},
["Gabe der Vielseitigkeit"] = {
158889,
158903,
158918,
1266969,
},
["Nisha beschwören"] = {
158921,
258266,
309503,
},
["Force Demon Creator to Ride Haratha"] = {
158922,
},
["Manduil beschwören"] = {
158930,
},
["Elandra beschwören"] = {
158932,
},
["Kristall beschwören"] = {
158933,
165618,
},
["Temporale Gegenüberstellung"] = {
158935,
176849,
},
["Kaelynara beschwören"] = {
158937,
},
["Todesstoßgift"] = {
158939,
158940,
176072,
243120,
243121,
},
["Orlana Casting Visual"] = {
158941,
},
["Achievement"] = {
158942,
},
["Borgal's Totem Active Visual"] = {
158944,
},
["Erfolg freischalten"] = {
158945,
},
["Kein Stärkungseffekt für Euch!"] = {
158946,
},
["Entropie"] = {
158947,
165103,
165116,
296895,
296898,
296902,
296903,
296904,
296905,
312934,
314345,
314349,
423393,
457456,
457465,
1261684,
},
["Donnergurglers Gurgelherausforderung"] = {
158948,
},
["Garrison - Event - Attack - Torch - Building Burning"] = {
158949,
},
["Abyssischer Riss"] = {
158952,
158978,
},
["Keuchen der Urtume"] = {
158956,
159053,
},
["Warteschlange für Grünstein"] = {
158957,
},
["Warteschlange für Unga Ingu"] = {
158958,
},
["Warteschlange für Gruft der Vergessenen Könige"] = {
158959,
},
["Warteschlange für Arena der Auslöschung"] = {
158960,
},
["Warteschlange für Ein Sturm braut sich zusammen"] = {
158961,
},
["Warteschlange für Angriff auf Zan'vess"] = {
158962,
442479,
442480,
},
["Warteschlange für Braumondfest"] = {
158963,
},
["Warteschlange für Theramores Sturz"] = {
158964,
442469,
442471,
},
["Warteschlange für Dolch im Dunkel"] = {
158965,
442470,
442472,
},
["Warteschlange für Schlacht auf hoher See"] = {
158966,
442475,
442476,
},
["Warteschlange für Löwenlandung"] = {
158967,
},
["Warteschlange für Die Herrschaftsfeste"] = {
158968,
},
["Warteschlange für Ein wenig Geduld"] = {
158969,
442473,
442474,
},
["Warteschlange für Blutroter Schnee"] = {
158970,
},
["Warteschlange für Das dunkle Herz Pandarias"] = {
158971,
},
["Warteschlange für Geheimnisse des Flammenschlunds"] = {
158972,
},
["Summon Unmanned Iron Shredder 001"] = {
158975,
},
["Hover Ogre Mage w. Staff"] = {
158976,
},
["Teufelsschattenschlag"] = {
158977,
183598,
183634,
183795,
183817,
189430,
219143,
219145,
229060,
},
["Boxpose"] = {
158979,
},
["Borgal Unheilfaust beschwören"] = {
158980,
},
["To Capture Gul'dan: Portal to Throm'var"] = {
158981,
},
["Zersetzender Biss"] = {
158982,
205113,
205114,
432549,
},
["Dark Portal: Run In"] = {
158983,
},
["Dark Portal: Run Through"] = {
158984,
},
["Dark Portal: Run Away"] = {
158985,
},
["[DND] Warlord Zaela Dread Eye Visual"] = {
158990,
},
["To Capture Gul'dan: Quest Complete - Play Scene"] = {
158991,
},
["Feuersäulenrückstoß"] = {
158994,
},
["Gul'dan's Dome Visual"] = {
158995,
164512,
},
["Summon Unmanned Iron Shredder 002"] = {
158996,
},
["Rollender Ansturm"] = {
158997,
158998,
167508,
167510,
328859,
328860,
},
["Kill Credit 002"] = {
159003,
},
["Kaleidoskop B"] = {
159010,
159011,
159012,
159013,
159014,
},
["Taking Aim"] = {
159016,
},
["Debug - Garrison - Push Need - 1-Shot, Gather Water"] = {
159020,
},
["Grimoire der Knechtschaft"] = {
159021,
},
["Schild der Negation"] = {
159026,
},
["Frostsplitter"] = {
159032,
178520,
443722,
},
["Zorniges Spalten"] = {
159035,
},
["Mehrere Zauber wirken"] = {
159038,
159039,
},
["Teleport Visual"] = {
159040,
167050,
286210,
},
["Bwu'ja steht auf"] = {
159042,
},
["Warteschlange für Schlacht auf hoher See - Heroisch"] = {
159047,
442477,
442478,
},
["Warteschlange für Das dunkle Herz Pandarias - Heroisch"] = {
159048,
},
["Warteschlange für Geheimnisse des Flammenschlunds - Heroisch"] = {
159049,
},
["Warteschlange für Blutroter Schnee - Heroisch"] = {
159050,
},
["Warteschlange für Ein Sturm braut sich zusammen - Heroisch"] = {
159051,
},
["Warteschlange für Gruft der Vergessenen Könige - Heroisch"] = {
159052,
},
["Werkzeuggürtel"] = {
159057,
},
["Utility Belt Visual Female"] = {
159058,
},
["Garrison - Event - Roll Random Event, Stage 2"] = {
159059,
},
["Bwu'ja"] = {
159060,
},
["Umschlingende Ranke"] = {
159061,
159064,
},
["Feuersplitter"] = {
159062,
159065,
},
["Summon Shadow Hunter Bwu'ja (Seeking The Truth)"] = {
159067,
},
["Rohe Tierlederfetzen"] = {
159069,
},
["Kargath Trigger"] = {
159070,
159073,
},
["Garrison - Event - Clear Random Event Worldstates"] = {
159071,
},
["Cosmetic Corrutped Growth"] = {
159072,
},
["Spinnenfeld"] = {
159076,
159181,
},
["Garrison - Event - Attack - Place Bomb"] = {
159077,
},
["Picker abschießen"] = {
159084,
},
["Loading Chain Visual"] = {
159086,
},
["Mörsersalven"] = {
159092,
},
["Napalmmunition"] = {
159093,
},
["Cosmetic Aura"] = {
159095,
165942,
167079,
180047,
303973,
425743,
427101,
468738,
},
["Napalmschuss"] = {
159097,
159316,
},
["Oglom the Arm: Steam from Forge"] = {
159099,
},
["Halluzinieren"] = {
159102,
159109,
163592,
164694,
182791,
},
["Resonierende Splitter"] = {
159106,
159108,
},
["Giftrücken"] = {
159118,
},
["Giftrückenpfütze"] = {
159119,
159121,
159686,
},
["Projected  Texture Test Bug - EP"] = {
159120,
},
["Summon Bwu'ja (The Shadow Gate)"] = {
159122,
},
["Eastern Cage Scene"] = {
159126,
},
["Southern Cage Scene"] = {
159127,
},
["Bwu'ja beschwören"] = {
159132,
159143,
243356,
243615,
251185,
},
["Schattenwindung"] = {
159145,
},
["Void Idle Cosmetic 01"] = {
159146,
},
["Raketenrucksack"] = {
159147,
269585,
287989,
1213208,
},
["Garrison - Event - Roll Random Event, Stage 1"] = {
159149,
},
["Garrison - Event - Roll Random Event, Stage 3"] = {
159150,
},
["Rexxars Axtschlag"] = {
159152,
},
["Jagd"] = {
159153,
202576,
202579,
202656,
398800,
398946,
405705,
422655,
422667,
1245050,
1245054,
1252457,
1253219,
1277375,
1307057,
},
["Bloody Explosion (No Vertex Color)"] = {
159155,
},
["Arkaner Zyklon"] = {
159157,
159162,
159163,
161335,
162343,
167003,
167004,
167005,
},
["Phase Transition Safe Fall"] = {
159160,
161359,
},
["Blutiger Rylak"] = {
159161,
},
["Meisterschaft: Urtümliche Hartnäckigkeit"] = {
159164,
},
["Sprengsatz entschärfen"] = {
159168,
159174,
},
["Kriechermoos"] = {
159169,
163590,
164125,
164637,
165494,
165495,
173229,
173272,
173274,
},
["Abendessen!"] = {
159170,
},
["Runterschlucken"] = {
159175,
},
["Blood Bowl Scene"] = {
159176,
},
["Rooftop Hatchet Scene"] = {
159177,
},
["Verletzten Rylak beschwören"] = {
159185,
},
["Jungtiere füttern"] = {
159186,
},
["Cosmetic - Quench Blade"] = {
159187,
},
["Garrison - Event - Attack - Under Attack Icon"] = {
159189,
},
["Flickwerk"] = {
159190,
},
["Summon Rexxar Summon 001"] = {
159191,
},
["Holen"] = {
159192,
159193,
159194,
315107,
342952,
342955,
1250844,
},
["Khadgar Transform"] = {
159196,
},
["Mod Aura Vision - Quest Zone-Specific 02"] = {
159197,
160008,
},
["Seelengriff"] = {
159201,
258113,
258119,
319298,
1290604,
1290609,
1290610,
1293213,
1295090,
1295091,
1295093,
},
["Ghost Image Cosmetic"] = {
159209,
170301,
216360,
},
["Garrison - Event - Attack - Bomb Exploded"] = {
159210,
},
["Monsterrauferei"] = {
159213,
160135,
174838,
177815,
},
["Sonnensturm"] = {
159215,
159216,
159218,
159221,
159226,
1253367,
1254329,
1254330,
1254332,
1281876,
},
["Nekrotischer Hauch"] = {
159219,
159220,
288376,
324787,
324788,
324816,
329332,
329333,
333488,
333489,
333493,
334674,
337047,
337073,
337074,
337108,
342137,
342149,
342152,
342154,
342163,
382712,
382720,
382805,
383107,
},
["Emoticon: Schlackebomben werfen"] = {
159223,
},
["Schild der Negation aufheben"] = {
159229,
},
["Ursa Major"] = {
159233,
},
["Mal des Donnerfürsten"] = {
159234,
159235,
159243,
},
["Mal der Zerschmetterten Hand"] = {
159236,
159239,
},
["Schattenwindungsportal"] = {
159237,
},
["Erschütterte Blutung"] = {
159238,
},
["Verteidigerhaltung"] = {
159241,
271884,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Spiegelbild erschaffen"] = {
159246,
159247,
160386,
260826,
307170,
},
["Verjüngender Pilz"] = {
159253,
177820,
},
["Ganahmas Stachel"] = {
159254,
166322,
},
["Rune der Teufelsbrecher"] = {
159255,
159279,
},
["Horn von Kairozdormu"] = {
159256,
159281,
},
["Dark Portal: Gul'dan's Freedom"] = {
159260,
},
["Ping Kargath"] = {
159261,
170228,
},
["Eisklingenwirbel"] = {
159262,
1282937,
1282945,
1282947,
},
["Divine Star area trigger test"] = {
159263,
},
["Cosmetic Water Toss"] = {
159264,
159267,
},
["Arktischer Hieb"] = {
159266,
},
["Eistiefenverderbnis"] = {
159276,
},
["Summon Rexxar Summon 002"] = {
159277,
},
["Speak with Ariok Credit"] = {
159278,
},
["Lebender Pilz"] = {
159280,
160022,
},
["Auftauen"] = {
159284,
159346,
159349,
},
["Tauen"] = {
159285,
159347,
159348,
275810,
422617,
422632,
},
["Irdener Griff"] = {
159287,
160398,
160402,
236023,
354900,
354901,
354907,
409724,
410836,
},
["Lebende Sporen"] = {
159291,
159463,
324824,
},
["Verjüngende Sporen"] = {
159292,
159426,
},
["Kleiner Essensrest"] = {
159296,
},
["Pilzanzeige"] = {
159299,
},
["Pilzanzeige auffüllen"] = {
159300,
},
["Summon Great Rylak Finale"] = {
159312,
},
["Picker zurückziehen"] = {
159321,
},
["Qiana/Olin Credit"] = {
159324,
},
["Incendiary Cancel"] = {
159331,
},
["Eiserner Wille"] = {
159336,
159337,
175429,
214105,
315532,
315933,
},
["Rexxar wirft Goblin"] = {
159351,
},
["Icebound Frost-Singer Axe"] = {
159354,
},
["Unstable Ammunition Callout"] = {
159355,
},
["Graupel"] = {
159356,
},
["Dialog Trigger"] = {
159369,
},
["Urukags Tod"] = {
159371,
},
["Anhaltender Kampf"] = {
159380,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["Fortgeschrittene Kampfmechaniken"] = {
159388,
},
["Kontrollmechaniken"] = {
159389,
166313,
},
["Abklingzeiten"] = {
159390,
166314,
},
["Zunichte machen"] = {
159397,
159398,
159399,
159400,
171165,
296823,
421368,
428623,
428625,
428631,
429655,
456571,
1264378,
1264379,
},
["Verkrüppelnder Suplexansturm"] = {
159402,
159406,
},
["Ariok beschwören"] = {
159403,
161618,
},
["Ariok Summon Aura"] = {
159404,
},
["Combobrecher: Chiexplosion"] = {
159407,
},
["Malmbräu"] = {
159410,
159412,
159413,
159414,
},
["Früchtekorb"] = {
159411,
},
["Draeneikorb"] = {
159420,
},
["Mantel von Gul'dan"] = {
159435,
164322,
},
["Blutenden Schamanen beschwören"] = {
159440,
},
["Altar angreifen"] = {
159446,
},
["Bloody Ritualist Check"] = {
159447,
},
["Leiche schleppen"] = {
159451,
},
["Sack of Draenor Herbs (TEMP)"] = {
159466,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Ability Timings"] = {
159472,
159512,
159516,
159524,
159529,
159554,
159576,
159590,
159595,
159601,
159694,
159711,
159716,
159719,
159725,
159726,
159779,
159798,
159801,
159917,
159940,
159945,
159950,
159971,
159977,
159983,
159999,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune)"] = {
159474,
188885,
193048,
193842,
196391,
208348,
245302,
246970,
248748,
},
["Verderbtes Herzstück"] = {
159477,
159478,
},
["Tollkühner Hieb"] = {
159483,
163750,
163751,
163752,
166377,
166378,
166379,
166380,
184822,
239855,
},
["Schamanismus"] = {
159488,
193876,
},
["Gedankenfungus"] = {
159489,
159499,
159500,
159501,
159570,
160136,
160179,
163138,
163140,
171862,
},
["Bridge Credit"] = {
159491,
},
["Shattered Hand: Run to Cave"] = {
159506,
},
["Shadowmoon: Run to Quarry"] = {
159507,
},
["Blackrock: Run to Tank"] = {
159508,
},
["Grommash: Run to Boat"] = {
159509,
},
["Rollende Bewegung"] = {
159511,
},
["Leerenblitze"] = {
159514,
159695,
159696,
159698,
160717,
1250600,
},
["Beschleunigter Angriff"] = {
159515,
},
["Pyroschlag!"] = {
159517,
},
["Chain - Sedated Rylak"] = {
159530,
},
["Unterweltlicher Schrecken"] = {
159532,
},
["Yu'lons Gabe"] = {
159534,
232879,
},
["Reitet den Wind"] = {
159535,
201372,
201376,
201381,
201394,
201435,
201447,
390586,
390783,
},
["Schlachtgebrüll"] = {
159547,
},
["Cosmetic - SitGround and Eat Meat Breakable"] = {
159549,
},
["Geisterschwinge freigeben"] = {
159553,
},
["Todeswolke von Cerus"] = {
159555,
},
["Rexxars Horn"] = {
159559,
},
["Cosmetic - Sit and Eat Meat Breakable Effect"] = {
159560,
},
["Goblinhändler herbeirufen"] = {
159563,
159564,
159565,
159566,
},
["Rexxars Ruf"] = {
159574,
},
["Haratha beschwören"] = {
159577,
},
["Haratha freigeben"] = {
159578,
},
["Monstermöhre"] = {
159581,
},
["Resource Cost"] = {
159591,
},
["Summon Hungry Wolf 001"] = {
159600,
},
["Nagrandpferch"] = {
159604,
},
["Nagrand Corral - Remove"] = {
159605,
},
["Krötensaft"] = {
159619,
161544,
},
["Anhänger: Mulverick"] = {
159622,
},
["Unstillbarer Hunger"] = {
159631,
159632,
159700,
258876,
299489,
299490,
299492,
299494,
327823,
353699,
353720,
353729,
361741,
364752,
372441,
1238799,
1238801,
1265629,
1269561,
1269568,
1269593,
1269625,
},
["Summon Rexxar Final Snip Scene"] = {
159633,
},
["Rudeljäger"] = {
159639,
159641,
286001,
286007,
},
["Invisible Creature"] = {
159645,
},
["Zurück zum Frieden"] = {
159654,
159737,
},
["Brotoculus Futterkiste"] = {
159664,
},
["Arm Prisoner Scene"] = {
159668,
161978,
},
["Mal des Kriegshymnenklans"] = {
159671,
159675,
159682,
},
["Mal des Frostwolfs"] = {
159672,
159676,
159683,
},
["Mal des Schattenmonds"] = {
159673,
159678,
159684,
},
["Mal des Schwarzfels"] = {
159674,
159679,
159685,
},
["Attrappe"] = {
159690,
159727,
159729,
159730,
159731,
159955,
181002,
181003,
181014,
181039,
182857,
186069,
187685,
187691,
187975,
188075,
188469,
189171,
191697,
193467,
195657,
196960,
197411,
202849,
205173,
205614,
205667,
205668,
205669,
205670,
205671,
205672,
205711,
205715,
205716,
205982,
207034,
210618,
244411,
244452,
244459,
244492,
244537,
247984,
252002,
298505,
300167,
306283,
314065,
314184,
317127,
317251,
319084,
319097,
319335,
320598,
332149,
333718,
342516,
344899,
345732,
346731,
348550,
348670,
348671,
357308,
357309,
357310,
357311,
357312,
357313,
357314,
357315,
357316,
357317,
359260,
365628,
368526,
415057,
467422,
474364,
1219647,
1219650,
1220598,
1220612,
1220613,
1222029,
1243085,
1243459,
1289924,
1299200,
},
["Arm Prisoner Credit"] = {
159699,
},
["Fire Pillar Target Selector"] = {
159705,
159712,
},
["Feuersäule aktiviert"] = {
159706,
},
["Fire Pillar Killed"] = {
159717,
},
["Die Welpen sind frei!"] = {
159718,
161651,
},
["Todeszone: hinten"] = {
159723,
},
["Steinschuppen"] = {
159733,
385192,
},
["Explosives Fass beschwören"] = {
159742,
159743,
159744,
159746,
},
["Geisterwolf freigeben"] = {
159745,
},
["Druckwellen"] = {
159749,
159750,
159751,
159752,
159755,
159757,
159760,
221235,
221236,
221240,
221241,
221242,
249403,
249404,
249406,
249407,
249408,
1266048,
1266065,
1266067,
},
["Splittersalve"] = {
159769,
159775,
159921,
160087,
160088,
160228,
},
["Schlag des Scharmützlers"] = {
159770,
},
["Bazwix Phase Aura"] = {
159771,
},
["Void Torrent Aura"] = {
159774,
},
["Geschwindigkeit des Scharmützlers"] = {
159780,
},
["Eiserne Wut"] = {
159782,
161985,
},
["Schild des Löwen"] = {
159783,
},
["Herz des Löwen"] = {
159784,
364416,
},
["Summon Anima Rexxars Mount 001"] = {
159785,
},
["Lavafell"] = {
159786,
159788,
160124,
},
["Dreckige Ratten angenommen"] = {
159789,
},
["Sturmaxt"] = {
159790,
434603,
434609,
434610,
},
["Geist von Asha"] = {
159800,
},
["Spawn - Spirit of Asha"] = {
159806,
},
["Eisenmarsch"] = {
159847,
159857,
},
["Frostwolfbeistand"] = {
159890,
159891,
159994,
},
["Pfad der Blutschläger"] = {
159895,
},
["Pfad des Eisernen Bugs"] = {
159896,
},
["Pfad der Wachsamen"] = {
159897,
},
["Pfad der Himmel"] = {
159898,
},
["Pfad des Sichelmonds"] = {
159899,
},
["Pfad der Dunklen Bahn"] = {
159900,
},
["Pfad der Unerfahrenen"] = {
159901,
},
["Pfad des Brennenden Berges"] = {
159902,
},
["Kampagne des Kriegsherrn"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Schlag des Eisernen Marsches"] = {
159922,
},
["Ability Timings Targeted"] = {
159933,
},
["Säureschlund"] = {
159939,
173471,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Ring of Fire Scene"] = {
159942,
},
["Ashas Führung"] = {
159943,
},
["Verteidigung des Eisernen Marsches"] = {
159944,
},
["Kettenschleudern"] = {
159947,
159948,
159995,
160061,
160062,
},
["Schuss des Eisernen Marsches"] = {
159949,
},
["Todeszone"] = {
159952,
},
["Lebensstaub"] = {
159956,
},
["Erderschütterndes Stampfen"] = {
159958,
198073,
209895,
216430,
},
["Schatzkarte: Frostfeuergrat"] = {
159960,
},
["Kriegsbanner des Eisernen Marsches"] = {
159962,
},
["Schicksal des Eisernen Marsches"] = {
159963,
},
["Fire w/ Smoke"] = {
159965,
},
["Bombe des Eisernen Marsches"] = {
159967,
},
["Teufelsfeuerbombe"] = {
159968,
159969,
159980,
168191,
168192,
168198,
168199,
170091,
170092,
170095,
170834,
170835,
170836,
170837,
173210,
173211,
173212,
174878,
174879,
174880,
180869,
180870,
180871,
190643,
190644,
190650,
190654,
190656,
190658,
190659,
190661,
190662,
190663,
190665,
190666,
190667,
217785,
217786,
217787,
217788,
219638,
},
["Fleischfresser"] = {
159972,
159973,
173245,
},
["Waffe des Felsbeißers"] = {
159974,
},
["Wahl zwischen Arsenal/Magierturm"] = {
159975,
160028,
176503,
176587,
},
["Preisgekrönter Kürbis"] = {
159978,
},
["Leerenberührter Kürbis"] = {
159979,
},
["Außenposten Arsenal"] = {
159984,
159985,
160026,
160027,
176505,
176506,
176589,
176590,
180992,
180995,
},
["Außenposten Magierturm"] = {
159986,
159987,
160024,
160025,
176508,
176509,
176591,
176592,
180993,
180994,
},
["Magnaronprojektion"] = {
159989,
},
["Lightning Beam - The Great Rylak"] = {
159991,
},
["Ring of Fire Credit"] = {
159993,
},
["Sporenbefall"] = {
159996,
163242,
},
["Ed Piper's Base Raid heal"] = {
159998,
},
["Fackel des Eisernen Marsches"] = {
160000,
160001,
},
["Summon Anima Final Taxi"] = {
160005,
},
["Feuerveredelte Waffe"] = {
160009,
160010,
},
["Flexible Reflexe"] = {
160011,
358874,
},
["Verrottung"] = {
160013,
173246,
455398,
458233,
458264,
},
["Quest Bang for Talador Outpost Choice"] = {
160015,
},
["Grausamer Biss"] = {
160018,
234669,
242114,
},
["Verjüngenden Pilz beschwören"] = {
160021,
},
["Wiederbelebung im Gang"] = {
160030,
160031,
160032,
160033,
391110,
},
["Cosmetic - Tend to Pumpkin"] = {
160037,
},
["Urtümliche Beweglichkeit"] = {
160044,
},
["Steinrüstung"] = {
160048,
160049,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["Kriegswolf des Eisernen Marsches"] = {
160055,
},
["Feinde erschnüffeln"] = {
160056,
},
["Wolfsbiss"] = {
160059,
},
["Robuster Panzer"] = {
160063,
},
["Blendbombe"] = {
160066,
},
["Landmine des Eisernen Marsches"] = {
160071,
},
["Springender Ansturm"] = {
160072,
200396,
237564,
244991,
},
["Zerfetzender Speer"] = {
160079,
},
["Leben aufspüren"] = {
160081,
},
["Anhänger: Gronnjäger Rokash"] = {
160086,
},
["Blumen gepflückt"] = {
160091,
},
["Reißender Hieb"] = {
160092,
166185,
251218,
272106,
369408,
388377,
390194,
396641,
418624,
1227756,
1233587,
1290138,
},
["Mysteriöse Blumen"] = {
160093,
},
["Tarnersucher"] = {
160094,
},
["Kanonenkugel schleudern"] = {
160095,
261821,
},
["Anhängerin: Lokra"] = {
160096,
},
["Vernichtender Schlag"] = {
160102,
172046,
180256,
180260,
183502,
187170,
197807,
197829,
230438,
258155,
296976,
328927,
1259096,
},
["Ogerstatue"] = {
160105,
},
["Combat Elekk"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["Panzer der Brutmutter"] = {
160110,
},
["Lodernde Berührung"] = {
160111,
160112,
160354,
330397,
},
["Gefräßige Rolle"] = {
160113,
160114,
160116,
160125,
160126,
},
["Take the Hill Credit"] = {
160115,
},
["Kargath Fight Scene"] = {
160117,
},
["Arenaränge"] = {
160118,
},
["Düsterer Atem"] = {
160119,
},
["Shadowmoon Garrison Teleport 001"] = {
160121,
},
["Fleischschlitzer braucht Knochen: Knochen in den Kochtopf werfen"] = {
160122,
},
["Test Grow"] = {
160123,
},
["Stamping Presses Animation Trigger"] = {
160127,
},
["Timber! (JP3)"] = {
160130,
},
["Allianzholzfäller beschwören"] = {
160134,
167902,
167969,
168201,
170207,
170500,
},
["Cosmetic - Cower - Recast when out of Combat - MRN"] = {
160139,
},
["Felsbrocken"] = {
160144,
196218,
213801,
226230,
264253,
264258,
270662,
270838,
273010,
273012,
276854,
279744,
279745,
279746,
280110,
362573,
362586,
390619,
431264,
},
["Standarte des Eisernen Marsches"] = {
160145,
},
["Shredder Visual"] = {
160146,
},
["Schredder beschwören"] = {
160148,
165933,
165945,
265179,
265293,
287898,
470825,
},
["Elektrostatische Verzerrung"] = {
160151,
160152,
173000,
173015,
},
["Verrückte Raketen"] = {
160153,
160154,
},
["Task ID: 70987 Test Cast"] = {
160155,
},
["Cosmetic - Ball & Chain (Right Foot)"] = {
160158,
},
["Ride Vehicle - Infinite Range"] = {
160159,
},
["Maraad Cosmetic Weapon"] = {
160160,
},
["Totem des Erdbebens"] = {
160161,
188523,
204036,
220178,
223964,
},
["Kristallgalle"] = {
160163,
},
["Kristalliner Atem"] = {
160164,
},
["Charge"] = {
160167,
160168,
236599,
240180,
},
["Attract Ooze"] = {
160171,
160175,
160176,
},
["Schwarm rufen"] = {
160172,
160173,
316021,
316022,
316023,
316024,
450899,
1296473,
},
["Explodierende Tür"] = {
160174,
},
["Zwergischen Mörsertrupp beschwören"] = {
160178,
},
["Sekundärexplosion"] = {
160185,
},
["Mörserzwerg beschwören"] = {
160186,
},
["Kampfanzug"] = {
160188,
},
["Manuelle Steuerung"] = {
160189,
},
["Telaaripanzer"] = {
160192,
},
["Leyportal"] = {
160196,
171600,
171602,
181914,
181915,
181917,
181918,
185334,
185335,
198818,
199798,
223820,
223821,
},
["Mines After"] = {
160202,
160270,
},
["Set Self to All Phases"] = {
160207,
},
["Leyvortex"] = {
160212,
},
["Keg Pack Cosmetic"] = {
160213,
},
["<DEPRECATED> Raining Blood Trigger"] = {
160215,
},
["Aufklärer der Rangari beschwören"] = {
160217,
160220,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Blutige Schläge"] = {
160222,
},
["Bloody Strikes Trigger"] = {
160223,
},
["Artefaktexplosion"] = {
160224,
365847,
},
["Leysprint"] = {
160230,
160234,
},
["Abklingzeit für Verwüster von Wor'var"] = {
160232,
},
["Abklingzeit für Telaaripanzer"] = {
160238,
},
["Belagerungsmaschine der Telaari"] = {
160240,
},
["Verwüster von Wor'var"] = {
160241,
},
["Todesregen"] = {
160242,
160283,
177293,
280116,
280117,
456338,
456340,
456342,
},
["Bomb Pack Cosmetic"] = {
160249,
272895,
},
["Okularverschiebung"] = {
160252,
160258,
},
["Schwarzfelsfeuerstab"] = {
160253,
168913,
},
["Blutaufladung"] = {
160257,
},
["Leykraft"] = {
160267,
},
["Säureansturm"] = {
160271,
160272,
160273,
160280,
},
["Solarschauer"] = {
160274,
160275,
313136,
313137,
313139,
},
["Ner'zhul Event 2"] = {
160276,
},
["Solardetonation"] = {
160282,
160288,
160303,
314721,
314722,
},
["Quecksilberbeschichtung"] = {
160286,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["Gefrorene Schockwelle"] = {
160290,
},
["Frosteisenbeschichtung"] = {
160291,
},
["Säurespur"] = {
160293,
160294,
160295,
174938,
174958,
},
["Eisige Klingen"] = {
160296,
},
["Artillerieschlag anfordern"] = {
160297,
160300,
162333,
163637,
},
["Cosmetic Shaz'gul Void Portal"] = {
160301,
160302,
},
["Shaz'gul Void Portal Summon - Reaver"] = {
160304,
},
["Shaz'gul Void Portal Summon - Voidaxe"] = {
160307,
},
["Shaz'gul Void Portal Summon - Ritualist"] = {
160308,
},
["Eine Abhandlung über den Bergbau auf Draenor"] = {
160315,
},
["Ein Kompendium der Kräuter Draenors"] = {
160319,
},
["Ratgeber zur Kürschnerei auf Draenor"] = {
160321,
},
["Auchindoun Teleporter Visual"] = {
160322,
},
["Giftklauen"] = {
160323,
160325,
260018,
465882,
},
["Replizieren"] = {
160324,
160341,
178406,
178407,
},
["Anglerhandbuch für Draenor"] = {
160326,
},
["Fishing Guide to Draenor - test"] = {
160327,
},
["Stutzen"] = {
160328,
374519,
},
["Erste Hilfe auf Draenor"] = {
160329,
},
["Gefangenen schlagen"] = {
160330,
},
["Abbauen"] = {
160333,
213393,
246731,
252179,
252180,
274126,
274127,
274128,
274129,
283310,
286789,
290732,
291257,
291280,
295583,
298985,
300943,
346758,
382705,
382710,
386163,
404022,
1252075,
1258339,
1258340,
},
["Arkanvortex"] = {
160338,
163321,
172638,
172639,
221284,
400576,
400577,
1254342,
},
["Zephirsprung"] = {
160344,
},
["Toxinpfütze"] = {
160347,
1303448,
1303450,
},
["Einem fahrenden Zug ausgewichen"] = {
160350,
},
["Summon Rune Visual"] = {
160351,
},
["Lebhafter Knollenblätterpilz"] = {
160355,
},
["Tanaan Prisoner: Chain to Left Side"] = {
160356,
},
["Tanaan Prisoner: Chain to Right Side"] = {
160357,
},
["Grundlagen des Kochens auf Draenor"] = {
160360,
},
["Muckilaktarius"] = {
160361,
160362,
},
["Gesichtsbiss"] = {
160364,
},
["Versteinerte Bruchstücke"] = {
160365,
},
["Kriegsmagier beschwören"] = {
160366,
},
["Druckimpuls"] = {
160367,
178418,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["Lebenskraft entziehen"] = {
160372,
},
["Ätzendes Gift"] = {
160376,
228995,
307328,
307367,
308123,
308124,
308873,
1286000,
1287232,
1290036,
1296048,
1296565,
},
["Unerträgliches Flüstern"] = {
160378,
222046,
222050,
222052,
304774,
305408,
305409,
},
["Unsichtbare Explosion"] = {
160380,
165472,
272522,
330936,
},
["Aschefrost"] = {
160383,
},
["Fauliger Wind"] = {
160384,
387629,
436841,
},
["Behänder Blätterpilz"] = {
160385,
},
["Schild der Vergeltung"] = {
160387,
184662,
184689,
1261562,
},
["Tanaan Prisoner: Chain to Right Side, Dead"] = {
160391,
},
["Illusorische Verschiebung"] = {
160392,
},
["Forcecast Summon Metamorphic Ooze"] = {
160393,
},
["Metamorphischen Schlamm beschwören"] = {
160394,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Larry Test Polymorph Ancient"] = {
160396,
},
["Cosmetic - Ancient On Fire"] = {
160397,
},
["Cosmetic - Ancient Defeated"] = {
160401,
},
["Mechanischer Axtschnabel"] = {
160403,
162209,
},
["Summon - Alliance Garrison Guard"] = {
160404,
},
["Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
160405,
},
["Elementare Rückkopplung"] = {
160408,
160409,
160410,
},
["Seismische Schockwelle"] = {
160412,
160414,
},
["Ruf der Gezeiten"] = {
160413,
160425,
163755,
163798,
263181,
274713,
297322,
},
["Tuulani Unlock Visual"] = {
160415,
},
["Summon - Alliance Garrison Guard 002"] = {
160416,
},
["Summon - Zipfizzle (Portal Summon)"] = {
160417,
},
["Summon - Packmule (Portal Summon)"] = {
160418,
},
["Baros Alexston beschwören"] = {
160419,
},
["Geistschmettern"] = {
160423,
},
["Verblassender Schlag"] = {
160428,
336257,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["Beruhigen"] = {
160430,
248951,
262239,
268299,
280299,
281874,
291331,
353371,
353479,
353541,
355862,
360517,
369724,
401104,
410979,
439542,
446143,
467140,
1233868,
1234267,
1251519,
1287985,
},
["Brennende Reflexe"] = {
160433,
},
["Aschenfrostschlag"] = {
160438,
},
["Instabiles Schmettern"] = {
160439,
160443,
160458,
160463,
171890,
177949,
260000,
},
["Invisible Weapon"] = {
160440,
},
["Test - Give Sword"] = {
160441,
},
["Faulwindschlag"] = {
160442,
},
["Sporenspeier"] = {
160446,
163594,
324825,
},
["Schmackhaftes Fleisch"] = {
160448,
160449,
160450,
160459,
160461,
},
["Play Client Scene: Cordana Gul'dan Accept"] = {
160451,
},
["Netherwinde"] = {
160452,
277055,
381585,
},
["Ätzendes Schmettern"] = {
160457,
},
["Verwitternder Schlag"] = {
160462,
},
["Satt und schläfrig"] = {
160464,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["Völlig panisch"] = {
160469,
},
["Collect"] = {
160470,
},
["Follower 001"] = {
160471,
},
["Brennender Hieb"] = {
160473,
},
["Nagrand Vehicle: Loot Corpses"] = {
160482,
},
["Nagrand Vehicle: Open Objects"] = {
160483,
},
["Brennendes Harz"] = {
160484,
160485,
160487,
},
["Missile Swarm Test"] = {
160486,
},
["Schreckenszahns Tod"] = {
160499,
160504,
},
["Artefakt aus Ashran"] = {
160500,
},
["TEST - Kill Credit Highmaul Ogres"] = {
160501,
},
["TEST - Force Kill Credit Highmaul Ogres"] = {
160502,
},
["TEST - Lava Blast"] = {
160507,
},
["Gepeinigte Seele"] = {
160508,
166452,
188948,
199425,
200831,
277225,
347017,
347148,
386251,
386309,
1291793,
1291794,
1291795,
1306916,
},
["Übergreifende Dunkelheit"] = {
160510,
436704,
},
["Spell"] = {
160511,
},
["TEST - Lava Bomb"] = {
160512,
},
["Glorias glorreiche Gleitleckerlis"] = {
160514,
},
["Schattensprung"] = {
160516,
160517,
1247078,
1247115,
1247117,
},
["Kargath Trigger Cosmetic Aura"] = {
160519,
},
["Play Client Scene: Dagg Freed"] = {
160520,
160588,
},
["Schrecklicher Atem"] = {
160521,
163973,
163974,
164753,
164754,
172588,
172704,
172732,
220490,
289025,
289026,
395653,
},
["Geistesgestört"] = {
160522,
},
["Void Wolf Aura - Vertex Color & Alpha"] = {
160524,
},
["Void Wolf Aura - Eyes and Void Form"] = {
160525,
},
["Void Skeleton Aura"] = {
160530,
160531,
165419,
},
["Instabiler Frost"] = {
160534,
341897,
341904,
341905,
341906,
394819,
394820,
394821,
394823,
426919,
},
["TEST - Lava Grenade Impact"] = {
160536,
},
["Furchtlose Wut"] = {
160538,
160954,
176786,
},
["Jump Aura"] = {
160556,
160666,
},
["TEST -  Lava Grenade"] = {
160577,
},
["Forcecast Summon Savage Shark"] = {
160579,
},
["Umarmung der Hoffnung"] = {
160580,
160583,
},
["Stanzer ausweichen"] = {
160582,
},
["Urteil der Hoffnung"] = {
160584,
},
["TEST - Fire Vortex"] = {
160585,
},
["TEST - Fire Vortex Impact"] = {
160586,
},
["Instabiler Wind"] = {
160591,
},
["Erbstück erschaffen"] = {
160597,
},
["Shattered Hand: Run to Hill"] = {
160601,
},
["Garrison - Event - Attack - Destroyed Icon"] = {
160602,
},
["Gefangene freilassen"] = {
160604,
160607,
160608,
160609,
160610,
160612,
160613,
160614,
160615,
160616,
160617,
160618,
160619,
160620,
160621,
160622,
160623,
160624,
160625,
160626,
160627,
160628,
160629,
160630,
160631,
160632,
},
["Krallenpriesterkanalisierung"] = {
160605,
},
["Entfesselung"] = {
160606,
323953,
323993,
324053,
324056,
324060,
336250,
374541,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Garrison - Attack - Enemy - Has Torches (grenades)"] = {
160634,
},
["Schattengestalt des Krallenpriesters"] = {
160636,
},
["Instabile Flammen"] = {
160639,
279899,
279900,
279902,
401394,
},
["Käfigtarnung"] = {
160640,
174083,
},
["Instabiles Toxin"] = {
160642,
183852,
423522,
1298812,
1301476,
1301478,
1301481,
1301484,
},
["TEST - Fire Jet Pop"] = {
160643,
},
["Baumtarnung"] = {
160645,
},
["TEST - Fire Jet Pop Impact"] = {
160647,
},
["Abyssisches Geschoss"] = {
160649,
},
["TEST - Comet Attack MAIN"] = {
160651,
},
["Leerentor geschlossen"] = {
160652,
},
["Zweiköpfige Tarnung"] = {
160653,
},
["Belagerungswaffe der Auchenai"] = {
160655,
},
["Holzfäller beschwören"] = {
160657,
257259,
257261,
},
["Hypnocroak Cosmetics"] = {
160658,
},
["Flammen von Xandros"] = {
160659,
160696,
160697,
160700,
160706,
160709,
},
["Larry Test Polymorph Portal"] = {
160660,
},
["TEST - Summon Trap - JMC"] = {
160661,
},
["Mauererschütterndes Gebrüll"] = {
160662,
164108,
164109,
164111,
164112,
164113,
164114,
164115,
},
["Fight Started Credit"] = {
160663,
},
["Rollende Kiste"] = {
160665,
},
["TEST - Aura of Stealth - JMC"] = {
160667,
},
["Ätzende Verbrennung"] = {
160668,
402770,
402771,
1264441,
1264442,
1292535,
},
["TEST - Movement Aura Cast - JMC"] = {
160669,
},
["TEST - Aura of Ghost - JMC"] = {
160670,
},
["Leerenbesudelungswelle"] = {
160673,
},
["Leerenbesudelung"] = {
160675,
309777,
448609,
1214747,
},
["Leerenkanalisierung"] = {
160677,
167217,
173753,
173754,
236616,
241896,
245344,
276941,
287009,
299214,
305531,
310255,
417495,
447099,
1226122,
},
["Schwelende Stiefel"] = {
160688,
},
["Kistenleuchten"] = {
160691,
},
["Berührung des Frosts"] = {
160693,
},
["Elemente verschlingen"] = {
160694,
177951,
259999,
},
["Peitsche der Leere"] = {
160698,
317290,
317291,
319241,
},
["Aeluun-Laser"] = {
160699,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["Schwarzfelsmörsergranaten"] = {
160702,
160965,
},
["Schwarzfelsgranaten"] = {
160703,
160997,
},
["Zielsuchgranate"] = {
160705,
160776,
167688,
},
["Garrison - Event - Clear Random Events, Stage 1"] = {
160707,
},
["Garrison - Event - Clear Random Events, Stage 3"] = {
160710,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Portals Scene"] = {
160714,
},
["Draenei Shackle Visual"] = {
160716,
},
["Ätzende Energie"] = {
160720,
161242,
1284729,
1285190,
},
["Runenaufladung"] = {
160721,
174415,
},
["Bombeneinschlag"] = {
160733,
},
["Verwundbarkeit"] = {
160734,
170967,
183239,
383891,
389976,
1257011,
},
["Festmahl des Blutes"] = {
160740,
173978,
208230,
216421,
216423,
},
["Außergewöhnlicher Alkohol"] = {
160748,
},
["The Might of the Warsong: Client-Side Knockdown"] = {
160751,
},
["Garrison - Event - Roll Random Event, Reset Event Table"] = {
160754,
},
["Mod Scale 140%"] = {
160758,
},
["Create Garrison: Frostfire Ridge Horde"] = {
160767,
},
["The Might of the Warsong: Quest Accept - Play Scene"] = {
160770,
},
["Ankova Credit"] = {
160774,
},
["Gazlowe Kill Credit"] = {
160775,
},
["Schwarzer Himmel anvisiert"] = {
160785,
},
["Log"] = {
160787,
},
["Ashran Currency Handler"] = {
160798,
},
["Summon - Shelly Hamby  (Portal)"] = {
160800,
},
["Summon - Jarrod Hamby (Portal)"] = {
160801,
},
["Garrison - Attack - Enemy - Has Bombs"] = {
160803,
},
["Garrison - Event - Toggle Stage 2"] = {
160804,
},
["Gladiatorenkampf einleiten"] = {
160805,
160806,
160807,
160808,
160809,
},
["Sparring"] = {
160810,
195425,
198217,
232045,
232245,
266116,
},
["Shadowmoon Opening"] = {
160811,
},
["Fackel werfen (Artillerie)"] = {
160812,
},
["Summon Velen 001 (Walk to Garrison)"] = {
160815,
},
["Schnelle Korrosion"] = {
160818,
},
["Item - Attacks Proc Critical Strike"] = {
160819,
165835,
165838,
},
["Olin Combat Anim"] = {
160820,
},
["Garrison - Event - Roll Random Event, Stage 2 (Force Artillery)"] = {
160821,
},
["Geiferzahn rufen"] = {
160822,
},
["Losbrechen"] = {
160823,
160827,
160833,
},
["Knochenhäuter rufen"] = {
160824,
},
["Spielercharakter heilen"] = {
160825,
},
["Summon Karabor Elekk (Walk to Garrison)"] = {
160834,
},
["Force Demon Creator to Ride Elekk"] = {
160837,
},
["Störendes Brüllen"] = {
160838,
160845,
160847,
160848,
160850,
},
["Summon Currency Area Trigger"] = {
160842,
},
["Rune Closed Credit"] = {
160849,
},
["Play Client-Side Scene: Iconics Go Up to Top of Hill [Cancel]"] = {
160851,
},
["Summon Maraad 001 (Walk to Garrison)"] = {
160855,
},
["Trigger Multi Spell - Garrison Intro (Walk to Garrison)"] = {
160856,
},
["Summon Yrel 001 (Walk to Garrison)"] = {
160857,
},
["Säuredrüse"] = {
160858,
},
["Summon Khadgar 001 (Walk to Garrison)"] = {
160859,
},
["[Deprecated] Summon Khadgar 001 (Walk to Garrison) [Deprecated]"] = {
160861,
},
["Summon Cordana Felsong 001 (Walk to Garrison)"] = {
160862,
},
["Ashran Lane Aura"] = {
160866,
},
["Set Health (Uses Override Points) - Emote State: Dead"] = {
160868,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Garrison - Attack - Attack Cleanup"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Scene: Intro Laser"] = {
160882,
},
["Carry Lumber"] = {
160888,
},
["Summon Quartermaster Targetting"] = {
160891,
},
["Nazgrel beschwören"] = {
160892,
},
["Chain Hurl NPC Knockdown"] = {
160904,
},
["K'aras Energie"] = {
160909,
160936,
},
["Holz abliefern"] = {
160910,
160926,
},
["Gotteswort: Barriere"] = {
160912,
160993,
},
["Thaelins Gyrokopter"] = {
160913,
160975,
},
["Festmahl der Gewässer"] = {
160914,
173979,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 01"] = {
160919,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 01"] = {
160920,
},
["A Choice to Make: Choice - Stables/Workshop - Alliance"] = {
160921,
},
["Ashran Alliance Currency Turn-in"] = {
160922,
},
["Operation: Surprise Party: Copter Mini-Explosion"] = {
160923,
},
["Play Scene: End Camera"] = {
160931,
},
["Cancel Weather (Rainstorm, Snowstorm)"] = {
160934,
},
["Despawn All Summons (Garrison Intro Only)"] = {
160938,
},
["Dramatic Player Death"] = {
160939,
},
["Operation: Surprise Party: Thaelin's Copter Crash"] = {
160940,
},
["Anhänger: Dagg"] = {
160946,
},
["Anhängerin: Qiana Mondschatten"] = {
160947,
},
["Der Schmelzofen"] = {
160950,
},
["Anhänger: Olin Umberfell"] = {
160951,
},
["Yrels Schild"] = {
160955,
},
["Yrel's Glowy Aura"] = {
160956,
},
["Herzhaftes Elekksteak"] = {
160958,
},
["Schwarzfelsschinken"] = {
160962,
},
["Sautierter Talbuk"] = {
160966,
},
["Geschmorte Flussbestie"] = {
160968,
},
["Rylakcrepes"] = {
160969,
},
["Player Health Tracker - MRN"] = {
160970,
167855,
},
["Grollhufwürstchen"] = {
160971,
},
["K'aras Essenz"] = {
160972,
160974,
},
["Gedünstete Skorpione"] = {
160973,
},
["Eierdieb"] = {
160977,
161770,
},
["Gegrillter Schlucker"] = {
160978,
},
["Störeintopf"] = {
160979,
},
["Schläferstäbchen"] = {
160981,
},
["Feurige Calamares"] = {
160982,
},
["Sämige Schleichersuppe"] = {
160983,
},
["Meeresschnitzel Talador"] = {
160984,
},
["Schwarzfelsbarbecue"] = {
160986,
},
["Frostiger Eintopf"] = {
160987,
},
["Schläfer Surprise"] = {
160989,
},
["Arkane Wächter"] = {
160990,
},
["Herausforderung!"] = {
160991,
192120,
192121,
},
["Arenarivale"] = {
160992,
},
["Arkaner Wachposten"] = {
160995,
161025,
161057,
161063,
161064,
193931,
193932,
193933,
193934,
193935,
382102,
401088,
},
["Calamarescrepes"] = {
160999,
},
["Gorgronder Fischsuppe"] = {
161000,
},
["Sichelfischbrühe"] = {
161001,
},
["Gegrillter Sichelfisch"] = {
161002,
},
["Ei auf Boden werfen"] = {
161005,
},
["Allianzillusion"] = {
161008,
},
["Geschütz bemannen"] = {
161012,
165324,
},
["Hordenillusion"] = {
161013,
},
["Mo'mor Might Know: Rappelling Rope - Down"] = {
161016,
},
["Mo'mor Might Know: Rappelling Rope Beam"] = {
161018,
},
["Garrison - Event - Danger - Gather at Garrison Owner"] = {
161019,
},
["Cosmetic - Slap"] = {
161022,
},
["Spielen!"] = {
161023,
},
["Play Scene: Ga'nar Arrives at Beach [Flag Quest]"] = {
161024,
},
["Percys Schriftrollen"] = {
161028,
},
["Blutsbande"] = {
161029,
161030,
276655,
276667,
277162,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["K'aras Präsenz"] = {
161032,
},
["Kill Credit - Shadowmoon Valley 6.0 - Garrison Intro - Establish you Garrison"] = {
161033,
},
["Skalierung"] = {
161037,
210874,
263817,
263823,
328712,
342190,
345347,
367678,
431605,
473480,
473481,
},
["K'aras Verteidigung"] = {
161045,
161048,
161154,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Schwarzfelsgranate"] = {
161060,
161062,
161073,
161150,
161153,
163539,
163742,
},
["Reshads Schriftrollen"] = {
161061,
},
["Cordana beschwören"] = {
161065,
163448,
},
["Maladaar/Liadrin Credit"] = {
161066,
},
["The Others: Summon Caregiver Felaani"] = {
161067,
},
["The Others: Summon Isel"] = {
161068,
},
["Exploding Door Stalker"] = {
161070,
},
["Play Scene: End Orcs"] = {
161071,
},
["Rasender Animus"] = {
161072,
193804,
},
["Alliance Summon Aura"] = {
161074,
},
["Maladaar Summon Aura"] = {
161075,
},
["[INTERNAL] - Destroy Supply Crate"] = {
161076,
},
["Cave Escort Credit"] = {
161078,
},
["Swirling Vortex Restriction Aura"] = {
161079,
},
["Operation: Just Arrowhead - Rangari Arrow Summon Controller"] = {
161081,
},
["Operation: Just Arrowhead - Summon Rangari Arrow Bunny"] = {
161082,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 01"] = {
161083,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 02"] = {
161084,
},
["Scene: Eggtender Thanks"] = {
161086,
},
["Rasender Sprint"] = {
161088,
161089,
161090,
161102,
162160,
169225,
175726,
},
["Neuer Plan!"] = {
161091,
163927,
163929,
163930,
},
["Ungezügelte Aggression"] = {
161092,
},
["Eimer halten"] = {
161095,
},
["Arkanriss"] = {
161096,
388537,
388545,
388546,
388547,
388651,
388653,
454314,
},
["Ruf nach den Weiten"] = {
161097,
161098,
},
["Instabile Manifestation"] = {
161099,
},
["Bersten"] = {
161100,
269696,
269700,
269701,
},
["Arkanentzug"] = {
161101,
224934,
225300,
225304,
227073,
227074,
227075,
227590,
1228100,
1228103,
1231540,
1231543,
1246233,
1269151,
1269162,
},
["Yrel Escort Credit"] = {
161107,
},
["Yrel Summon Aura"] = {
161109,
},
["K'aras Triumph"] = {
161114,
},
["K'ara's Triumph Visual"] = {
161115,
161116,
161130,
161138,
161151,
},
["Durchbohrender Hauer"] = {
161117,
},
["Arenaränge räumen"] = {
161118,
},
["Keli'dan FX Scene"] = {
161119,
},
["Teuflisch tastender Terror"] = {
161122,
161124,
161134,
161137,
161139,
161416,
161429,
},
["Quest - Ironfist Harbor - Peon Carrying Supply Crate"] = {
161125,
},
["Quest - Ironfist Harbor - Peon Drop Supply Crate"] = {
161126,
},
["The Others: Summon Hansel Heavyhands"] = {
161127,
},
["Kleine Sichelfische"] = {
161131,
},
["Elixier der Klarheit"] = {
161135,
},
["Göttlichkeitselixier zerstören"] = {
161136,
},
["Maladaar and Yrel Leave"] = {
161140,
},
["Play Scene: Epilogue"] = {
161144,
},
["Stand Variation 1 (Medium Priority Anim Kit)"] = {
161149,
},
["Hanz & Franz Doors, Open and loop Opened"] = {
161155,
},
["Schweinehintern"] = {
161158,
},
["Schwarzfelsmunition"] = {
161159,
167709,
167716,
167721,
462036,
},
["Sturmangriffsucher"] = {
161160,
},
["Olin beschwören"] = {
161166,
},
["Liadrin beschwören"] = {
161167,
},
["Horde Summon Aura"] = {
161168,
},
["Liadrin Summon Aura"] = {
161169,
},
["Shields Down!: Arkonite Shield - Play Scene"] = {
161171,
},
["Liadrin and Yrel Leave"] = {
161183,
},
["Shields Down!: Quest Accept 01"] = {
161185,
},
["Shields Down!: Quest Accept 02"] = {
161186,
},
["Shields Down!: Quest Accept 03"] = {
161190,
},
["Zephirsturm"] = {
161191,
161193,
161357,
161428,
161439,
},
["Summon Timothy Leens (Complete Menace in the Mine)"] = {
161194,
},
["Missile Test"] = {
161195,
},
["Geschützturmbeschuss"] = {
161198,
161500,
277621,
},
["Entkräftende Fixierung"] = {
161199,
161200,
177660,
},
["Saberon Prisoners - Interaction Spell"] = {
161201,
},
["Reißender Wirbel"] = {
161206,
320611,
320617,
},
["Ekelblutserum"] = {
161207,
161209,
161210,
161233,
161235,
161288,
},
["Kettenstrahl"] = {
161208,
161271,
164630,
164631,
165259,
165272,
165680,
165681,
165682,
165683,
166827,
166830,
166971,
167113,
167400,
167484,
167485,
167486,
167487,
167501,
167502,
167504,
167505,
167595,
167598,
167599,
167600,
167602,
167603,
167604,
167607,
167609,
167725,
167726,
184284,
184286,
184287,
184288,
189860,
218596,
219071,
226422,
271989,
306749,
312374,
312424,
321769,
321771,
329912,
329914,
329915,
334531,
340119,
346558,
1256390,
},
["Verzauberkunst der Garnison"] = {
161211,
},
["Summon Miner 001"] = {
161213,
},
["Summon Miner 002"] = {
161214,
},
["Summon Miner 003"] = {
161215,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Gotteswort: Barriere - Effekt"] = {
161217,
},
["Maul Meaty Explosion 01"] = {
161219,
},
["Maul Meaty Explosion 02"] = {
161221,
},
["Sichelfische"] = {
161225,
},
["Riesige Sichelfische"] = {
161226,
},
["Maul Meaty Explosion 03"] = {
161227,
},
["Hedontron beschwören"] = {
161228,
161285,
},
["Kleine kieferlose Schleicher"] = {
161230,
},
["Kleine blinde Seestöre"] = {
161231,
},
["Kleine dicke Schläfer"] = {
161232,
},
["Kleine Feuerammoniten"] = {
161234,
},
["Reißende Hiebe"] = {
161236,
161239,
161243,
161298,
161309,
162910,
168184,
},
["Kleine Seeskorpione"] = {
161237,
},
["Debug - Garrison - Create Townie, Male, Orc"] = {
161240,
},
["Kleine Tiefenschluckaale"] = {
161241,
},
["Area 1"] = {
161244,
},
["Area 2"] = {
161245,
},
["Area 3"] = {
161246,
},
["Area 4"] = {
161247,
},
["Area 5"] = {
161248,
},
["Area 6"] = {
161249,
},
["Rune der Nullifikation"] = {
161252,
172886,
178529,
},
["Urzeitlicher Angriff"] = {
161256,
171422,
},
["Kleine Schwarzwasserpeitschflossen"] = {
161261,
},
["Flame Breath Stalker"] = {
161262,
},
["[PH] Test"] = {
161265,
},
["Schwarzwasserpeitschflossen"] = {
161266,
},
["Tiefenschluckaale"] = {
161267,
},
["Seeskorpione"] = {
161269,
},
["Feuerammoniten"] = {
161270,
},
["Blinde Seestöre"] = {
161272,
},
["Dicke Schläfer"] = {
161273,
},
["Kieferlose Schleicher"] = {
161274,
},
["Riesige Schwarzwasserpeitschflossen"] = {
161275,
},
["Riesige Tiefenschluckaale"] = {
161276,
},
["Riesige Seeskorpione"] = {
161277,
},
["Riesige Feuerammoniten"] = {
161279,
},
["Bazwix beschwören"] = {
161280,
161432,
},
["Riesige blinde Seestöre"] = {
161281,
},
["Riesige dicke Schläfer"] = {
161283,
},
["Riesige kieferlose Schleicher"] = {
161284,
},
["Vom Grimmzug fallen"] = {
161289,
178486,
},
["Unheilschwinges Flamme"] = {
161291,
},
["Karsts Entschlossenheit"] = {
161292,
},
["Eisenmalmers Zorn"] = {
161293,
},
["Rohfangs Schnelligkeit"] = {
161294,
},
["Glitterwing Cosmetics"] = {
161296,
},
["Starker Speichel"] = {
161299,
161304,
161305,
},
["Anbindepfostenkette"] = {
161300,
},
["Klebespucke"] = {
161308,
161310,
161311,
161314,
316361,
396819,
},
["Sickerspucke"] = {
161315,
161316,
161317,
161319,
161321,
161322,
1291993,
1291999,
1292005,
},
["Cosmetic Flamethrower"] = {
161320,
},
["Explosivspucke"] = {
161323,
161324,
161325,
161327,
},
["Garrison - Orc Male - Carrying Lumber"] = {
161329,
},
["Düngerspucke"] = {
161336,
161342,
161344,
},
["Sprung zur ersten Etage"] = {
161347,
},
["Sprung zur zweiten Etage"] = {
161348,
},
["Fruchtbarer Auswurf"] = {
161349,
161350,
},
["Morkeths Käfig geöffnet"] = {
161352,
},
["Anhänger: Lantresor von der Klinge"] = {
161361,
},
["Exterminieren"] = {
161362,
196142,
203649,
441378,
441416,
441424,
441426,
447954,
},
["Garrison - Attack -  Leadership (Reinforcements) Bar - Alliance"] = {
161374,
},
["Garrison - Attack - Reinforcements Bar - Branch"] = {
161375,
},
["Gebissen"] = {
161379,
},
["Bonusrüstung"] = {
161393,
},
["Bonus Armor %"] = {
161394,
},
["Generic - Spawn Alpha (50%)"] = {
161396,
},
["S.N.U.R.F.-Kanone"] = {
161398,
},
["Wechseln"] = {
161399,
313774,
},
["Garnisonsbauplan erstellen: Alchemielabor, Stufe 1"] = {
161400,
164105,
},
["Garnisonsbauplan erstellen: Schmiede, Stufe 1"] = {
161401,
},
["Garnisonsbauplan erstellen: Edelsteinboutique, Stufe 1"] = {
161402,
},
["Garnisonsbauplan erstellen: Schreibstube, Stufe 1"] = {
161403,
},
["Garnisonsbauplan erstellen: Maßschneiderei, Stufe 1"] = {
161404,
},
["Garnisonsbauplan erstellen: Verzaubererwerkstatt, Stufe 1"] = {
161405,
},
["Garnisonsbauplan erstellen: Gerberei, Stufe 1"] = {
161407,
},
["Garnisonsbauplan erstellen: Ingenieurlabor, Stufe 1"] = {
161408,
},
["Arnokk Area Discovery"] = {
161410,
},
["Magie ausstoßen: Frost"] = {
161411,
172747,
172813,
177709,
},
["Garrison - Fishing Shack - Create Fish Shipment"] = {
161412,
},
["Blingtron 5000"] = {
161414,
162218,
},
["Kampf beginnen"] = {
161415,
161426,
249685,
249862,
253671,
253672,
317307,
317319,
330336,
},
["Ogerimmunität"] = {
161417,
},
["Teach Taxi Node: Wor'gol"] = {
161419,
},
["Morketh beschwören"] = {
161420,
162188,
162189,
162192,
162331,
},
["In der Grube"] = {
161423,
178129,
1308041,
},
["Sternwurzelknolle"] = {
161427,
161495,
},
["No Mirror Image Test"] = {
161434,
},
["Makellose Sternenlilie herstellen"] = {
161435,
},
["Poison Spit Periodic Buff"] = {
161436,
},
["Mission: Frostfeuerpatrouille"] = {
161438,
},
["Schattenmondillusion"] = {
161440,
},
["Minion Proc Spell"] = {
161441,
163410,
},
["Cancel Minion Proc Spell"] = {
161442,
163411,
},
["Hüpfende Spucke"] = {
161443,
161444,
161451,
161453,
161462,
},
["Entkräftender Speichel"] = {
161445,
306946,
306952,
306953,
307350,
307351,
307358,
307408,
},
["Test for Jon"] = {
161454,
},
["<Recipe Template>"] = {
161455,
},
["AI Minion Clear Target"] = {
161456,
},
["Hüpfender Schleim"] = {
161465,
161466,
161467,
161468,
161470,
},
["Hüpfender Auswurf"] = {
161471,
161472,
161473,
161475,
161476,
161478,
},
["Blinde Vergeltung"] = {
161474,
161479,
161502,
176773,
176776,
249681,
249682,
249684,
249852,
},
["Sprunghafte Instabilität"] = {
161480,
161481,
161482,
161483,
161485,
},
["Standhafter Verteidiger"] = {
161493,
},
["Garrison Building Skip Construction Time - Large Plot 1"] = {
161494,
},
["Hüpfende Saat"] = {
161503,
161504,
161505,
161507,
},
["Faulatem"] = {
161509,
215820,
215825,
229103,
251355,
261716,
290241,
},
["Brechatem"] = {
161510,
161511,
161512,
},
["Licht der Wahrheit"] = {
161513,
161515,
209196,
335059,
},
["Vertikales Hängen"] = {
161514,
161516,
},
["Geteilter Atem"] = {
161517,
161519,
161520,
},
["Kriechender Atem"] = {
161521,
161524,
161525,
161526,
161528,
171233,
},
["Mechanische Trainingsattrappe"] = {
161522,
},
["Shooting Gallery Client Scene"] = {
161523,
278470,
},
["Geschützturm verlassen"] = {
161529,
},
["Unbeständige Spore"] = {
161532,
},
["Alchemist's Cauldron"] = {
161535,
},
["Clear Tiger Pits Teleport"] = {
161536,
161537,
178130,
178131,
},
["Spawn K'ara Visual"] = {
161538,
},
["Schattenkrankheit"] = {
161542,
170694,
170695,
},
["Nadur beschwören"] = {
161546,
},
["Löwenmäulchenelixier"] = {
161548,
},
["Garrison - Orc Male - Carrying Stone"] = {
161555,
},
["Feder ausrupfen"] = {
161556,
},
["Diffusionsenergie"] = {
161558,
161588,
161589,
},
["Ping Peon"] = {
161566,
},
["Ladungsatem"] = {
161569,
161572,
162239,
162254,
},
["Ping Peasant"] = {
161573,
},
["Überströmende Energie"] = {
161574,
161576,
161612,
161700,
163471,
163473,
173029,
263972,
390218,
394195,
},
["Ladungseinschlag"] = {
161575,
161579,
161580,
},
["Leerenraub"] = {
161590,
},
["Spore Spawn"] = {
161593,
},
["Eisenstampfer"] = {
161602,
161603,
161604,
161615,
161616,
161617,
},
["Blutschüssel"] = {
161606,
},
["Spalte: Funken"] = {
161607,
},
["Blumenzauber"] = {
161609,
165960,
165966,
165973,
165976,
},
["Pylon Spell Effect"] = {
161614,
161638,
},
["Zank am Altar: Aura beschwören"] = {
161625,
},
["Saberon Follower - Interaction Spell"] = {
161628,
},
["Geschmolzene Bombe"] = {
161630,
161631,
161634,
161635,
},
["Ping Pylon - Insert Crystal [INTERNAL ONLY]"] = {
161636,
},
["Auf dem Altar"] = {
161637,
},
["Fragment erscheinen lassen"] = {
161639,
},
["Elektrisierte Schuppen"] = {
161640,
214480,
214481,
256111,
256113,
272658,
272659,
},
["Königspfauenjunges"] = {
161643,
},
["Einen Kristall tragen"] = {
161644,
},
["Chamäleon"] = {
161645,
163702,
163703,
163704,
165400,
165453,
165454,
165457,
},
["Geodenfragment beschwören"] = {
161649,
},
["Summon Root Effect Bunny"] = {
161657,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Widerhallender Donner"] = {
161659,
161660,
161662,
161663,
},
["The Chase Continues: Summon Aura (H)"] = {
161666,
},
["The Chase Continues: Summon Aura (A)"] = {
161667,
},
["Shields Down!: Arkonite Crystal Explosion"] = {
161669,
},
["Hataaru beschwören"] = {
161671,
165611,
},
["Mo'mor Might Know: Rappelling Rope - Up"] = {
161672,
},
["Charging Up"] = {
161673,
161674,
},
["Explosiver Speer"] = {
161675,
163445,
189460,
189463,
229052,
229053,
229055,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 01"] = {
161681,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 01"] = {
161682,
},
["A Choice to Make: Choice - Stables/Workshop - Horde"] = {
161683,
},
["Hataaru verbannen"] = {
161685,
},
["Erzmagier Khadgar beschwören"] = {
161686,
161737,
161749,
161752,
161753,
180394,
182193,
199896,
},
["Ping Tiger"] = {
161687,
161688,
},
["Verlorenes Heulen"] = {
161689,
},
["Garnisonsfähigkeit"] = {
161691,
},
["Gernisonsfähigkeit aufheben"] = {
161693,
161694,
},
["Bleeding Hollow: Khadgar Leaves"] = {
161695,
},
["Schmelzfelsstatue"] = {
161696,
161698,
},
["Steinerne Brüder"] = {
161697,
},
["Wächter der Kirin Tor beschwören"] = {
161704,
161751,
},
["Primärpylon - Verstärkungseffekte"] = {
161706,
},
["Disenchant Helper (DO NOT DISPLAY)"] = {
161710,
},
["Flieht!"] = {
161714,
169789,
321371,
323420,
332128,
336171,
350180,
395158,
1226776,
1235121,
1255678,
1255681,
1269164,
},
["Auge des Tigers"] = {
161716,
196607,
196608,
282716,
284678,
},
["Sekundärpylon - Verstärkungseffekte"] = {
161720,
},
["Tertiärpylon - Verstärkungseffekte"] = {
161721,
},
["Portal"] = {
161722,
161727,
162394,
162395,
162659,
162792,
162793,
162797,
163554,
163560,
163562,
163563,
163564,
163565,
163624,
163625,
163639,
163640,
172474,
172477,
172479,
172482,
172485,
172486,
177791,
177792,
177793,
177795,
177796,
183009,
183010,
185996,
200886,
213358,
216299,
220365,
229136,
232642,
233343,
245804,
250590,
255746,
303468,
303469,
306515,
312176,
312178,
326775,
326776,
326777,
326778,
329244,
329246,
329248,
333060,
334109,
334415,
334427,
335564,
341125,
342643,
343140,
362779,
369903,
389545,
416102,
416761,
448197,
448199,
448210,
460053,
460382,
462501,
471271,
1224043,
1227635,
1231036,
1233921,
1233934,
1233971,
1233975,
1235241,
1235242,
1237150,
1239596,
1241418,
1245598,
1247033,
1259858,
1259884,
1266015,
1266194,
1266198,
1266202,
1268894,
1268909,
1268911,
1268927,
1270119,
1270127,
1270128,
1275544,
1283520,
1283521,
1284540,
1284545,
1290753,
1311052,
1311728,
1311749,
1311753,
1311770,
1311779,
1311789,
1319653,
1320019,
1320547,
1320621,
1321347,
1324000,
1324047,
1324129,
1324275,
},
["Essenzeinstimmung"] = {
161724,
375722,
},
["Primärpylon beschwören"] = {
161725,
},
["Sekundärpylon beschwören"] = {
161726,
},
["Tertiärpylon beschwören"] = {
161728,
},
["Plünderbar"] = {
161733,
},
["Pack Boar"] = {
161734,
},
["Summon Ironbarb Skyreaver Vehicle"] = {
161738,
},
["Alchemiemission gewähren"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["Luminrath beschwören"] = {
161741,
162384,
},
["Protestschild halten"] = {
161764,
},
["Eisenaxt"] = {
161765,
},
["6FX Bonfire"] = {
161766,
},
["Wächterkugel"] = {
161767,
161768,
215900,
215901,
},
["Bleeding Hollow: Kilrogg Reveal"] = {
161771,
},
["Verbrennender Atem"] = {
161772,
161882,
161883,
161884,
},
["Fauliges Gas"] = {
161774,
240870,
240871,
320637,
320646,
328146,
},
["Gorengasextraktor"] = {
161775,
},
["Beschwörer Luminrath beschwören"] = {
161776,
161777,
161897,
162326,
162327,
162328,
},
["Blick des Schwarzen Prinzen"] = {
161780,
},
["Felbark Spawn Cosmetics"] = {
161782,
},
["Void Precast Omni"] = {
161783,
},
["In Flammen baden"] = {
161784,
209250,
378066,
378067,
},
["Hand Attachment Point"] = {
161785,
},
["Debug - Garrison - Impose Need, Enemy Objective (Run) Self"] = {
161786,
},
["Eine Abhandlung über die Inschriftenkunde Draenors."] = {
161789,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
161790,
283299,
},
["Astraldiener beschwören"] = {
161793,
},
["Herz des Tapferen"] = {
161795,
},
["Donneratem"] = {
161796,
161801,
165817,
171900,
171902,
171914,
371276,
},
["Fahlmondastrologen beschwören"] = {
161799,
},
["Frosttoxin"] = {
161809,
},
["Knisternder Donner"] = {
161814,
161815,
161817,
161819,
197324,
197326,
203201,
409834,
},
["Goblinausgräber herbeirufen"] = {
161829,
161830,
161831,
161832,
},
["Ingenieursbedarf"] = {
161836,
},
["Eisfadennetz"] = {
161844,
161852,
},
["Rollender Donner"] = {
161845,
161848,
161849,
161871,
273076,
273077,
280400,
392640,
392641,
392642,
454026,
1316716,
},
["Wrenchwrecker's Inventory Report"] = {
161864,
},
["Skaggit's Inventory Report"] = {
161866,
},
["Lästigen Wichtel beschwören"] = {
161872,
},
["Kaskadendonner"] = {
161873,
161874,
161875,
161876,
},
["Donnerdröhnen"] = {
161877,
161878,
161879,
161881,
312737,
312742,
312744,
313750,
313753,
313755,
},
["Garrison - Cosmetic - Orc - Accessory"] = {
161885,
},
["Validieren"] = {
161888,
162187,
162193,
162194,
162329,
162782,
162933,
162934,
162936,
},
["Störfeld"] = {
161889,
161934,
162325,
162779,
254771,
},
["Frostiger Boden"] = {
161894,
178583,
},
["Frostrülpser"] = {
161895,
161896,
},
["Khadgar beschwören"] = {
161898,
161916,
189902,
191739,
202367,
230064,
},
["Take the Hill: Summon Aura"] = {
161899,
},
["Teufelsbrecherrune"] = {
161901,
},
["Garrison - Force Banter"] = {
161908,
},
["Generic - Face Random StringID (100 yds)"] = {
161917,
},
["Wut des Verteidigers"] = {
161919,
165903,
326470,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Male)"] = {
161926,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Female)"] = {
161927,
},
["Not Without My Honor: Horde - Open Fake Chest Kill Credit"] = {
161928,
},
["Wildes Schnappen"] = {
161932,
161933,
170487,
170489,
171231,
},
["Bannzauberin Belmara beschwören"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["Reißendes Schnappen"] = {
161937,
161939,
220222,
},
["Validate"] = {
161941,
},
["Disziplin unter Feuer"] = {
161945,
},
["The Crone: Summon Reshad Actor Outro"] = {
161951,
},
["Ankunft des Schattengrauens"] = {
161954,
},
["Verschlingendes Schnappen"] = {
161955,
161967,
},
["Goblindemonstranten herbeirufen"] = {
161958,
161959,
161960,
161961,
161962,
161964,
},
["Dunkle Erscheinung beschwören"] = {
161963,
},
["Vorarbeiter Thazwix herbeirufen"] = {
161965,
},
["The Crone: Summon Percy Actor Outro"] = {
161966,
},
["Entfernt alle Gestaltwandlungen, Transformation und Spiegelbilder."] = {
161969,
},
["Durchbohrender Biss"] = {
161970,
161971,
1216985,
1271749,
1290565,
},
["Sergeant Create Area Trigger"] = {
161976,
},
["Strike Broken Scene"] = {
161977,
},
["Verschlingender Biss"] = {
161979,
161982,
278671,
},
["Weapon Visual"] = {
161983,
161991,
161992,
161994,
161998,
161999,
174112,
174113,
174114,
175311,
175312,
175316,
177850,
377318,
383160,
},
["Eiserner Häscher"] = {
161987,
161989,
162000,
162458,
162459,
169087,
186246,
},
["Cosmetic Green Fire - MRN"] = {
161988,
179802,
},
["Hataaru Suchaura"] = {
161993,
},
["Cosmetic Fel Fireball"] = {
161995,
},
["Fließbänder"] = {
162011,
},
["Heroische Inspiration"] = {
162026,
184264,
234042,
299825,
},
["Hauptmann: Gebietsauslöser erschaffen"] = {
162027,
},
["Seelenerfüllt"] = {
162028,
},
["Lunarblossom Visual"] = {
162029,
},
["Alle Pylonen entfernen"] = {
162053,
},
["Zukaza beschwören"] = {
162054,
},
["Wirbelnder Speer"] = {
162055,
162057,
162058,
166436,
166440,
},
["Urteil des Gefängniswärters"] = {
162056,
},
["Frostige Verlangsamung"] = {
162059,
162062,
162065,
162066,
162080,
},
["Summon Frost Wolf Taxi"] = {
162072,
},
["Schwanz"] = {
162073,
255372,
255373,
},
["Kalte Hauer"] = {
162079,
162081,
},
["Tiefer Einschlag"] = {
162082,
162101,
162102,
162104,
1254857,
},
["Permanent Feign Death (Burned)"] = {
162084,
166794,
301208,
301421,
301422,
302713,
},
["Magische Eisenaxt"] = {
162085,
162090,
162091,
162092,
162097,
},
["Garrison - Attack - Assign Invasion Kill Credit"] = {
162094,
},
["Scene: Gyrocopter Carry Crate"] = {
162103,
},
["Flammende Fackel"] = {
162110,
},
["Erdzerreißender Schlag"] = {
162111,
},
["Trefft mich in der Höhle: Ruft Lantresor von der Klinge"] = {
162115,
},
["Lehrbuch: Rückzug"] = {
162116,
},
["Ankunft in Gormaul"] = {
162117,
},
["Cosmetic - Fire FX - Smoldering"] = {
162121,
180075,
},
["Schlaues Stanzen"] = {
162123,
},
["Schlaue Stanzer"] = {
162124,
162223,
162690,
162730,
},
["Eingestürzter Boden"] = {
162125,
},
["Scene: Recovercopter Carry Crate"] = {
162126,
},
["Warm Up Fate of Karabor Scenario"] = {
162129,
},
["Garnisonsfähigkeit aufheben"] = {
162130,
162131,
},
["Auswahlmeister"] = {
162134,
171738,
183257,
},
["Lebensechter mechanischer Frosteber"] = {
162135,
162210,
},
["Despawn Self and Summons"] = {
162159,
},
["Phase 2 - Leap"] = {
162161,
},
["Höher gelegene Position"] = {
162162,
},
["Trigger Borka to Charge"] = {
162164,
},
["Raketenblüte"] = {
162167,
162385,
162386,
},
["Grappling Hook and rope aura"] = {
162168,
},
["Enterhaken und Seil"] = {
162169,
162173,
162330,
},
["Bessere Position"] = {
162171,
162571,
},
["Festwurzeln zwischen Positionswechseln"] = {
162172,
},
["Supply Recovery Tracking"] = {
162176,
162177,
162931,
162932,
},
["Prized Repossessions Tracking"] = {
162178,
162179,
162928,
162929,
},
["Punching Through Tracking"] = {
162180,
162181,
162926,
162927,
},
["Magie ausstoßen: Schatten"] = {
162184,
163580,
},
["Magie ausstoßen: Feuer"] = {
162185,
163582,
172685,
},
["Magie ausstoßen: Arkan"] = {
162186,
162397,
162398,
},
["Beängstigendes Schreien"] = {
162190,
},
["Cybergenetische Mechbrille"] = {
162195,
},
["Nachtsichtmechbrille"] = {
162196,
},
["Plasmamechbrille"] = {
162197,
},
["Klingenschutzmechbrille"] = {
162198,
},
["Eisenschredders Schredder"] = {
162199,
},
["Goblingleiterbausatz"] = {
162204,
},
["Findels Plünderang"] = {
162205,
},
["Tarner 54"] = {
162207,
},
["Ultimatives gnomisches Armeemesser"] = {
162208,
169140,
},
["Wurmlochzentrifuge"] = {
162216,
},
["Wechselblaster"] = {
162217,
},
["Sengende Rüstung"] = {
162231,
177704,
177705,
306015,
334456,
},
["Krötenwächter beschwören"] = {
162241,
},
["Dämonenbiss"] = {
162243,
190226,
344859,
472554,
},
["Versengte Rüstung"] = {
162249,
},
["Rolle"] = {
162250,
174779,
271823,
},
["Artefakt von Hochfels"] = {
162253,
162255,
162266,
},
["Scene: Morketh Runs Off"] = {
162260,
},
["Schlammfrösche freigeben"] = {
162262,
},
["Quest - Mage Portal Explosion Part 1"] = {
162267,
},
["Portal zerstören"] = {
162268,
164131,
172041,
184693,
200598,
218184,
220176,
245882,
247315,
},
["Scene: Morketh Scale Wall"] = {
162269,
},
["Erdbrecher"] = {
162271,
162304,
162467,
162472,
162972,
163933,
170573,
250453,
375685,
397639,
397641,
397643,
408995,
408996,
418119,
433216,
435018,
435020,
435021,
435022,
435023,
435024,
435025,
},
["Challenge of the Masters: Blade Pulled Horde Kill Credit"] = {
162272,
},
["Zeigt \"Gnade\""] = {
162273,
170792,
},
["Der lebende Berg"] = {
162287,
},
["Zuwachs"] = {
162288,
162893,
356305,
364569,
407876,
411932,
},
["Draenorfläschchen der Rüstung"] = {
162289,
},
["Machterfüllte Waffen"] = {
162293,
162336,
162337,
},
["Schnitt bis auf die Knochen"] = {
162295,
222789,
1270709,
1270840,
},
["Lebender Stein"] = {
162302,
162303,
162305,
162307,
},
["Sichere Passage"] = {
162315,
},
["Astralkristall zerstören"] = {
162316,
},
["Quest Complete - Tracking Quest - Stealthed Rangari"] = {
162317,
},
["Ermächtigendes Brüllen"] = {
162321,
312428,
},
["Permanent Feign Death (Untrackable, Uninteractible, Immune)"] = {
162323,
},
["Jovitbombe"] = {
162332,
177455,
},
["Lunge einfrieren"] = {
162339,
},
["Katapulte markieren"] = {
162352,
162354,
162376,
162430,
162515,
162550,
},
["In Garnisonsressourcen umwandeln"] = {
162367,
170888,
175836,
176549,
189386,
},
["Garrison - Cosmetic - Added Currency"] = {
162368,
},
["Raketenbatterien"] = {
162372,
},
["Rückkehr zum Boden"] = {
162373,
162374,
203379,
},
["Flagquest"] = {
162389,
},
["Astrapivorkommen konsumieren"] = {
162401,
},
["Glänzende Perle"] = {
162402,
},
["Transmorphische Tinktur"] = {
162403,
},
["Raketensalve X21-01A"] = {
162407,
162422,
162423,
},
["Collecting"] = {
162411,
},
["Fressrausch"] = {
162418,
278529,
279607,
297896,
297897,
298424,
298428,
305915,
384724,
384725,
384764,
388473,
388474,
388954,
455281,
458920,
467137,
},
["Sengender Spritzer"] = {
162421,
},
["TEST SPELL"] = {
162425,
316945,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["Im Wirbelnden Nether"] = {
162427,
170305,
172082,
172330,
230298,
},
["Mod Scale -50%"] = {
162428,
},
["Lavaschleim beschwören"] = {
162429,
162453,
162454,
162456,
170117,
},
["Ga'nar Shovel Visual"] = {
162431,
},
["Cosmetic - Shadowy Windwalk State"] = {
162436,
163728,
},
["I Help Ya Kill Dem: Kajassa Summon Controller"] = {
162441,
},
["Cosmetic - Sit and Drink Breakable Effect"] = {
162442,
265885,
280986,
1249255,
},
["Cosmetic - SitGround and Drink Breakable"] = {
162443,
},
["I Help Ya Kill Dem: Summon Shadow Hunter Kajassa"] = {
162444,
},
["Generic - 1H Melee Instakill"] = {
162445,
},
["Shadow Hunter Kajassa: Hex Instakill"] = {
162446,
},
["Shadow Hunter Kajassa: Lightning Instakill"] = {
162447,
},
["Astrapivorkommen beschwören"] = {
162449,
},
["Mod Scale -70%"] = {
162457,
},
["Throw (Garrison Ambient)"] = {
162461,
},
["Cosmetic - Spirit Rises from the Corpse (Not on player)"] = {
162462,
},
["Instabile Drift"] = {
162465,
162466,
},
["Vulaa beschwören"] = {
162470,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Garrison - Goblin Explosive Charge"] = {
162473,
},
["Garrison - Goblin Explosive Charge - Detonate"] = {
162474,
},
["Tektonische Unruhe"] = {
162475,
162510,
178568,
},
["Stahlfalle"] = {
162480,
162487,
162488,
162496,
287194,
287209,
287218,
432625,
432627,
432783,
432784,
432786,
432787,
432790,
432791,
},
["Garrison - Goblin Explosive Charge, Self"] = {
162481,
},
["Stadtbrecherplan zusammenkleben"] = {
162483,
162484,
162485,
162486,
},
["Zieleliminierer VX18-B"] = {
162494,
162500,
162509,
162513,
},
["Samedis Fetisch"] = {
162495,
},
["Auf der Jagd"] = {
162497,
338069,
346230,
346853,
353711,
1241102,
1241120,
1241123,
1241124,
1241147,
1241154,
1241311,
1241319,
1247734,
1256780,
1262568,
1271711,
1292592,
1292597,
1292609,
},
["The Blessing of Samedi: Shadow Hunter J'wan - Play Scene"] = {
162503,
},
["The Blessing of Samedi: Shadow Hunter Maloa - Play Scene"] = {
162504,
},
["The Blessing of Samedi: Shadow Hunter Spar'kuhl - Play Scene"] = {
162505,
},
["Larvenwurm aufheben"] = {
162517,
},
["Irdene Säule"] = {
162518,
162519,
162520,
162522,
166024,
171045,
370991,
371187,
372322,
372323,
373055,
396343,
397130,
397134,
},
["Ikkys Ei ausbrüten"] = {
162521,
},
["Eisernes Bollwerk"] = {
162523,
162547,
},
["Garnison: Angelhütte"] = {
162524,
},
["Garnisonsspezialisierung: Fischlieferung erlernen"] = {
162527,
},
["Erquickender Jadewind"] = {
162530,
196725,
457397,
},
["Exotische Munition"] = {
162534,
},
["Warm Up Battle for Shattrath Scenario"] = {
162535,
162733,
},
["Giftmunition"] = {
162537,
162543,
170661,
173831,
},
["Eismunition"] = {
162539,
162546,
173833,
205784,
205785,
},
["Blackrock: Blackhand Reveal"] = {
162540,
},
["Periodic Taunt Impact (Head - Orange - No Sound)"] = {
162542,
162544,
},
["TEMPLATE - Gender Specific Transform"] = {
162549,
},
["Troll verwandeln"] = {
162551,
},
["Endlose Nacht"] = {
162552,
},
["Agrea verwandeln"] = {
162553,
},
["Geodenkraft"] = {
162560,
},
["Erhebliches Elixier der Schatten"] = {
162565,
},
["Trillium Geode Death Tracker"] = {
162566,
281709,
},
["Magier der Kirin Tor beschwören"] = {
162567,
162643,
162646,
180496,
184950,
},
["Schriftrolle der Massenteleportation"] = {
162568,
164202,
164203,
},
["Stärke des Brechers"] = {
162569,
},
["Raketenrauch"] = {
162572,
},
["Baupläne abliefern"] = {
162573,
},
["Stichflamme"] = {
162574,
162576,
162577,
162578,
176758,
216374,
216375,
216376,
279909,
279911,
279913,
},
["Zwergen helfen"] = {
162575,
},
["Garrison Activate Building Test"] = {
162582,
},
["Astrale Vernichtung"] = {
162586,
162597,
162599,
},
["AICast Targetting Template"] = {
162587,
170119,
},
["Toxische Dampfsalve"] = {
162589,
162600,
162644,
},
["Spore konsumieren"] = {
162592,
},
["Cosmetic - Archimonde Fire (Sha)"] = {
162598,
},
["Prize Visual"] = {
162601,
},
["Ashran Horde QA Test Area Trigger"] = {
162603,
},
["Ashran Alliance QA Test Area Trigger"] = {
162607,
},
["Temp Earth Fury Wall Spawn"] = {
162613,
},
["Amputieren"] = {
162618,
},
["Reinheit des Mondes"] = {
162620,
162652,
282773,
282774,
282786,
},
["Zünder herunterdrücken"] = {
162626,
},
["Vertex Shade Black (Allow While Dead)"] = {
162629,
},
["Beute konsumieren"] = {
162636,
},
["Gar'rok beschwören"] = {
162645,
},
["Shields Up!: Telaari Crystal Glow"] = {
162648,
},
["Agrea beschwören"] = {
162650,
},
["Summon Agrea Aura"] = {
162654,
},
["Ashran Currency Reset"] = {
162656,
},
["Splitter des Berges"] = {
162658,
},
["Verflüssigung"] = {
162661,
164459,
},
["Debug - Garrison - Push Need - Skaggit Becomes a Townie"] = {
162669,
},
["Fragment des Berges"] = {
162674,
176974,
},
["Schießpulverfass mit Loch"] = {
162676,
},
["No'losh Spawn Cosmetics"] = {
162677,
},
["Wildes Arkana"] = {
162679,
162686,
162687,
162688,
},
["Sicht"] = {
162680,
187396,
229485,
229594,
229609,
297933,
},
["Vision abbrechen"] = {
162681,
162755,
162756,
},
["Blackrock: Dam Staff Scene"] = {
162685,
},
["Stanzerkollision"] = {
162691,
162731,
},
["Karst"] = {
162694,
374335,
374790,
374792,
},
["Blutklauenseil"] = {
162695,
162718,
},
["Stat Negation Aura - Agility DPS"] = {
162697,
},
["Stat Negation Aura - Strength DPS"] = {
162698,
},
["Stat Negation Aura - Intellect DPS"] = {
162699,
},
["Stat Negation Aura - Agility Tank"] = {
162700,
},
["Stat Negation Aura - Intellect Healer"] = {
162701,
},
["Stat Negation Aura - Strength Tank"] = {
162702,
},
["Debug - Garrison - Push Need - Put Peon to Work"] = {
162707,
},
["Garrison - Farm - Fear Peons"] = {
162708,
},
["Shields Up!: Telaari Crystal Glow Flavor"] = {
162709,
},
["Debug - Garrison - Push Need - Put Peon to Work, Self"] = {
162712,
},
["Rope Channel (current target)"] = {
162713,
},
["Debug - Garrison - Impose Need, Put Peon to Work (Skaggit)"] = {
162714,
},
["Graupel, kosmetisch"] = {
162715,
},
["Regenschlag beschwören"] = {
162716,
},
["Aufgespießter Schreckensrabe"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["Olin freilassen"] = {
162720,
},
["Challenge of the Masters: Blade Pulled Alliance Kill Credit"] = {
162725,
},
["No'losh Stalker Death Cosmetic"] = {
162727,
},
["Cosmetic - Orc Male Carrying Leather Bags"] = {
162728,
},
["Saberon töten Schreckensraben"] = {
162732,
},
["Ruf des Hexenfürsten"] = {
162735,
162736,
162737,
},
["Fertigstellen"] = {
162743,
163215,
164610,
166877,
172040,
172043,
172056,
172083,
172104,
172105,
172414,
192963,
},
["Flammenkanonen"] = {
162745,
162774,
},
["Not Without My Honor: Alliance - Open Fake Chest Kill Credit"] = {
162766,
},
["Kniesehnenrückwärtssalto"] = {
162769,
},
["Arakkoa mit Schriftrolle"] = {
162770,
},
["Play Client-Side Scene: Head Toward Shattrath"] = {
162771,
},
["Kolossales Brüllen"] = {
162772,
164582,
332682,
332687,
332692,
332695,
332696,
332698,
346663,
},
["Ausbildungskampfstein der Prüfung"] = {
162784,
},
["Belmara beschwören"] = {
162791,
},
["test!!!"] = {
162795,
281461,
},
["Test: Alchemistenkessel"] = {
162796,
},
["Summon Dialog Bunny"] = {
162799,
169872,
178332,
},
["Alptraumwidersacher"] = {
162801,
},
["Nightmare Aggro Visual"] = {
162804,
},
["Eisenkartenset"] = {
162887,
},
["Nightmare Orb Spawn Flavor"] = {
162888,
},
["Mondkartenset"] = {
162889,
},
["Kriegskartenset"] = {
162890,
},
["Visionendeck"] = {
162891,
},
["Gabe der Erde"] = {
162894,
162895,
},
["Notfallraketenrucksack"] = {
162896,
162897,
},
["Notfallschirm"] = {
162898,
},
["Scene: The Only Way to Travel"] = {
162900,
163628,
},
["Kampfmoral"] = {
162902,
},
["Verzauberter Staub"] = {
162906,
162948,
},
["Cosmetic - Sleep Zzz Breakable, Low"] = {
162907,
},
["Abscheuliches Blut"] = {
162908,
167129,
202314,
202315,
},
["Visionen der Zukunft"] = {
162913,
},
["Geflügeltes Stundenglas"] = {
162914,
},
["Geist der Kriegsfürsten"] = {
162915,
},
["Schädel des Krieges"] = {
162916,
},
["Stärke des Stahls"] = {
162917,
},
["Ritterabzeichen"] = {
162918,
},
["Alptraumfeuer"] = {
162919,
193395,
193400,
221067,
},
["Sandmannsbeutel"] = {
162920,
},
["Krah-krah"] = {
162922,
162924,
162970,
},
["Alptraumverwirrung"] = {
162923,
},
["Schreibtisch halten"] = {
162935,
},
["Scene: Miall Runs Off"] = {
162937,
},
["NLC Encounter Grid Test"] = {
162938,
},
["Allianzsoldaten herbeirufen"] = {
162943,
},
["Miall herbeirufen"] = {
162944,
162945,
163646,
163655,
},
["Federtaifun"] = {
162946,
162947,
331063,
331064,
},
["Aufschlitzende Stacheln"] = {
162949,
162951,
165115,
169585,
},
["Warteschlange für Die Wächter von Mogu'shan"] = {
162952,
},
["Warteschlange für Das Gewölbe der Mysterien"] = {
162953,
},
["Warteschlange für Der Schreckensvorstoß"] = {
162954,
},
["Warteschlange für Shek'zeers Alptraum"] = {
162955,
},
["Warteschlange für Terrasse des Endlosen Frühlings"] = {
162956,
},
["Warteschlange für Das letzte Gefecht der Zandalari"] = {
162957,
},
["Warteschlange für Vergessenen Tiefen"] = {
162958,
},
["Warteschlange für Hallen der Fleischformer"] = {
162959,
},
["Warteschlange für Die Spitze der Stürme"] = {
162960,
},
["Warteschlange für Tal des Ewigen Kummers"] = {
162961,
},
["Warteschlange für Tore der Vergeltung"] = {
162962,
},
["Warteschlange für Die Tiefenfestung"] = {
162963,
},
["Warteschlange für Niedergang"] = {
162964,
},
["Cancel Scene Test"] = {
162965,
},
["Garrison - Goblin Explosives - Dustcloud"] = {
162966,
},
["Garrison - Goblin Explosive Charge - Detonate - Damage"] = {
162967,
},
["Irdene Pfeile"] = {
162968,
},
["Schlummerspore"] = {
162969,
},
["Feuriger Belagerungsbrecher"] = {
162971,
},
["Feurig"] = {
162973,
},
["Drehstoß"] = {
162974,
},
["Alptraumhafter Anbindepfosten"] = {
162979,
163022,
},
["Zischen"] = {
162981,
275745,
},
["Area Trigger - Botani Bloom"] = {
162983,
},
["Kampfübungsstein Bestie"] = {
162984,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Blackrock: Backup Building Explosion"] = {
162988,
},
["Verstärkter Belagerungsbrecher"] = {
162989,
},
["Schläfriger Spritzer"] = {
162991,
},
["Iktis beschwören"] = {
162993,
},
["Alptraumhafte Zügel"] = {
162997,
},
["Überladener Belagerungsbrecher"] = {
163002,
},
["Explosiver Belagerungsbrecher"] = {
163003,
163004,
},
["Cosmetic - SitChairHigh and Eat Meat Breakable"] = {
163005,
},
["Cosmetic - SitChairMed and Eat Meat Breakable"] = {
163006,
1225595,
},
["Cosmetic - Combat Attack Offhand (Thrust) (No Target)"] = {
163012,
},
["Kriegsgeschmiedeter Nachtmahr"] = {
163016,
163024,
},
["Erdabgleich"] = {
163018,
},
["Windabgleich"] = {
163019,
},
["Feuerabgleich"] = {
163020,
},
["Wasserabgleich"] = {
163021,
},
["Shattered Hand: Bridge Explosion"] = {
163023,
},
["Grinsender Häscher"] = {
163025,
},
["Entweichende Lebensessenz"] = {
163026,
163027,
},
["Teufelsbrecherkanalisierung"] = {
163028,
},
["Escaping Life Essence Area Trigger"] = {
163029,
},
["Warteschlange für Belagerung des Wyrmruhtempels"] = {
163031,
},
["Warteschlange für Todesschwinges Sturz"] = {
163032,
},
["Summon Snowfury (Spawned)"] = {
163033,
},
["Shattered Hand: Felbreaker FX"] = {
163034,
},
["Krabbelschlag"] = {
163035,
},
["Hinabspringen"] = {
163036,
190857,
190862,
199132,
200948,
200972,
218382,
320569,
431092,
},
["Blaseneffekt (bis Abbruch)"] = {
163038,
},
["Flame Vent Cosmetics"] = {
163039,
163045,
},
["Vitriol der Fahlen"] = {
163042,
163046,
},
["Anhänger: Magister Krelas"] = {
163043,
},
["Anhängerin: Magistra Serena"] = {
163044,
},
["Fahlhängnis"] = {
163047,
163051,
},
["Geißeln"] = {
163048,
},
["Sohn von Sethe beschwören"] = {
163049,
},
["Verzauberte Bewaffnung erzeugen"] = {
163050,
},
["Garrison - Attack - Complete Kill Credit"] = {
163052,
},
["Adrenalinerfülltes Gebrüll"] = {
163054,
169775,
},
["Violettes Freudenfeuer"] = {
163055,
163056,
},
["Bringing Down the Canyon (Fire)"] = {
163066,
},
["Garrison - Goblin Explosive Charge - Detonate Precast Advert"] = {
163067,
},
["Versteinerter Kultist"] = {
163068,
163072,
170444,
},
["Bringing Down the Canyon (Air)"] = {
163069,
},
["Fein ausgearbeitete Statue"] = {
163070,
},
["Bringing Down the Canyon (Earth)"] = {
163071,
},
["Schwächende Infektion"] = {
163074,
278190,
},
["Veteraneneigenschaft"] = {
163076,
},
["Waffe verzaubern"] = {
163089,
163093,
163167,
327332,
327403,
327404,
327655,
327660,
327662,
},
["Permanentes Totstellen (nicht aufspürbar) (kein Betäuben)"] = {
163090,
},
["Permanent Stun (No Visual)"] = {
163091,
},
["Cosmetic - Amber Gas State"] = {
163094,
},
["Enchanted Armament - Periodic"] = {
163096,
},
["Waffen borgen"] = {
163104,
163117,
163118,
},
["Ping Trash Shaman"] = {
163105,
},
["Don't Imbue Aura"] = {
163106,
},
["Fionas Heilmittel"] = {
163107,
},
["Sulfuror"] = {
163108,
},
["Force Cast - Wake up the Gnome"] = {
163114,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Erdsplitternova"] = {
163116,
},
["Verantwortlich gemacht"] = {
163121,
163125,
},
["Knochengitarre"] = {
163123,
},
["Tiger Trigger"] = {
163128,
163129,
},
["Waffe borgen"] = {
163131,
},
["Summon - Paralyzed Herbalist"] = {
163132,
},
["Summon Iron Horde Battlebeast Vehicle"] = {
163139,
163158,
},
["Gedankenfungus beschwören"] = {
163141,
},
["Fleischfresserfungus beschwören"] = {
163142,
},
["Rune der Dunkelheit"] = {
163145,
},
["Sporendunst"] = {
163147,
},
["Oberster Rabensprecher"] = {
163148,
},
["Pfote holen"] = {
163150,
},
["Bewaffnung verzaubern"] = {
163152,
163153,
178168,
},
["Tiger Target Selector"] = {
163154,
163156,
},
["Aktive Waffen verschwinden lassen"] = {
163159,
},
["Geschwärzte Drachenschuppe"] = {
163164,
163216,
},
["Tiefseeschuppe"] = {
163168,
163218,
},
["Prismatische Schuppe"] = {
163171,
163220,
},
["Ominous Portents: Generic Quest Zone-Specific 23 Invisibility"] = {
163172,
},
["Statue des Schwarzen Ochsen"] = {
163177,
},
["Eisige Drachenschuppe"] = {
163179,
163222,
},
["Dowse"] = {
163183,
},
["Todeserkennung"] = {
163184,
},
["Set Loot"] = {
163185,
},
["Nerubisches Chitin"] = {
163186,
163223,
214492,
214493,
214494,
},
["Pause (1 Sek.)"] = {
163187,
},
["Jormungarschuppe"] = {
163188,
163224,
},
["Dickes Grollhufleder"] = {
163190,
163225,
},
["Kristalldurchströmtes Leder"] = {
163191,
},
["Teufelsschuppen"] = {
163193,
163228,
},
["Letzte Flamme"] = {
163194,
1258738,
1258739,
1260083,
1260092,
1260520,
1264704,
1264705,
},
["Dämonenhautleder"] = {
163195,
163229,
},
["Da Hamma von Bult"] = {
163197,
},
["Netherdrachenschuppen"] = {
163202,
163230,
},
["Kobraschuppen"] = {
163203,
163231,
},
["Windschuppen"] = {
163204,
163232,
},
["Mitschreiben"] = {
163207,
164999,
},
["Throw (Garrison Ambient), Axe Sticks"] = {
163213,
},
["Garrison Ambient, Axe Sticks, bullseye"] = {
163217,
},
["Reflektierendes Prisma"] = {
163219,
163260,
170731,
},
["Garrison Ambient, Axe Sticks, Choose loc"] = {
163221,
},
["Kristalldurchdrungenes Leder"] = {
163226,
},
["Tapferkeitspunkte +100"] = {
163227,
},
["Kolossales Stampfen"] = {
163233,
342898,
},
["Seelenschänder beschwören"] = {
163234,
},
["Seelen schinden"] = {
163235,
},
["On Arrival Despawn"] = {
163237,
},
["Okk-Schmettern"] = {
163243,
163244,
},
["Blackrock: Arming Prisoners (H)"] = {
163246,
},
["Richtspruch"] = {
163250,
},
["Schädelsammlung"] = {
163251,
},
["Aus der Höhle heraus"] = {
163255,
},
["Frosthauers Rückstoßaura"] = {
163258,
},
["Garrison, Practice Axe For Players"] = {
163259,
},
["Garrison Ambient, Axe Sticks, Choose loc, For Players"] = {
163261,
},
["Garrison Ambient, Axe Sticks, Near Bull, 10 oclock"] = {
163262,
},
["Schwarzfels: Von Khadgar zum Damm"] = {
163263,
},
["Garrison Ambient, Axe Sticks, Near Bull, 2 oclock"] = {
163265,
},
["Leerengeistaura"] = {
163266,
},
["Prismatische Reflexion"] = {
163267,
},
["Rabensprecherlager"] = {
163268,
},
["Chisphäre"] = {
163271,
163272,
179124,
179126,
327561,
},
["Ogerfallen"] = {
163275,
163278,
163279,
163303,
163304,
163305,
163306,
163307,
163390,
163642,
166568,
177395,
},
["Gerissene Sehnen"] = {
163276,
163498,
},
["Ogerfalle"] = {
163277,
177391,
177392,
177396,
},
["Garrison Ambient, Axe Sticks, Near Bull, 7 oclock"] = {
163280,
},
["Garrison Ambient, Axe Sticks, Near Bull, 6 oclock"] = {
163281,
},
["Garrison Ambient, Axe Sticks, Near Bull, 5 oclock"] = {
163282,
},
["Garrison - Target Axe - Lootable"] = {
163285,
},
["Arkanverzerrt"] = {
163289,
163297,
},
["Dunkelmond-Karte von Draenor"] = {
163294,
},
["Attach Spell Template"] = {
163298,
},
["Waffen tragen"] = {
163300,
164137,
216352,
259749,
441008,
1258238,
},
["Beifall"] = {
163302,
},
["Irrer Angriff"] = {
163312,
163318,
163323,
},
["Schwarzfels: Dammexplosion"] = {
163319,
},
["Asche"] = {
163324,
186985,
187113,
187115,
405654,
405655,
},
["Amboss benutzen"] = {
163328,
},
["Frostfire - Garrison - Horde - Bind"] = {
163331,
},
["Pyroatem"] = {
163332,
163333,
170457,
170458,
},
["Tiefschuss"] = {
163334,
},
["Garrison - Summon Lightning Strike"] = {
163335,
},
["Arkaner Ansturm"] = {
163336,
167271,
214268,
231513,
262905,
262906,
299968,
395270,
395271,
395279,
395406,
395412,
395586,
395665,
395666,
395670,
395671,
395676,
395677,
395678,
395679,
},
["Dunkles Portal: Seelenzug"] = {
163341,
},
["Deaggro > 100yds"] = {
163343,
163344,
},
["Creeping Moss 1"] = {
163347,
},
["Brut von Vorka"] = {
163348,
},
["Scheiterhaufen anzünden"] = {
163349,
},
["Rangari Station Intro"] = {
163350,
163351,
163354,
163355,
},
["Abbausicht"] = {
163352,
163353,
165526,
165537,
176619,
176620,
176731,
176736,
},
["Arkantrümmer"] = {
163359,
163360,
163365,
163382,
163915,
166192,
166193,
166194,
166195,
166196,
},
["Bombling"] = {
163362,
},
["Seele schinden"] = {
163363,
163364,
},
["Liebling der Massen"] = {
163366,
163368,
163369,
163370,
},
["Ga'nar Full Shovel Visual"] = {
163367,
},
["Sporen ernten"] = {
163371,
},
["Arkane Flüchtigkeit"] = {
163372,
163374,
163378,
166199,
166200,
166201,
166202,
},
["Rückenschlag"] = {
163375,
},
["Defekte Überbrückungskabel 9000-XL"] = {
163376,
},
["Der große Knall"] = {
163379,
1262513,
1262515,
},
["Tor öffnen"] = {
163381,
190586,
190587,
248460,
248461,
271375,
350470,
1265989,
1270790,
},
["Iktis transition out to hub"] = {
163383,
},
["Sprung aus dem Hinterhalt"] = {
163384,
171917,
},
["Garrison - Nagletest - Create Unit"] = {
163385,
},
["Thaelin beschwören"] = {
163387,
163436,
172899,
279688,
279689,
},
["A Taste of Iron: Summon Aura"] = {
163388,
},
["Tod eines Untergebenen aus der Menge"] = {
163392,
},
["Dauerläufer"] = {
163393,
},
["Summon - Paralyzed Troop 001"] = {
163394,
},
["Earthworker Backpack"] = {
163398,
},
["Summon - Paralyzed Troop 002"] = {
163401,
},
["Summon - Paralyzed Troop 003"] = {
163403,
},
["Eisrülpser"] = {
163404,
163407,
},
["Fegen"] = {
163405,
259904,
259906,
259907,
267220,
273630,
315468,
455216,
455371,
1219118,
1248750,
1261981,
},
["Zwischenrufe"] = {
163408,
471274,
471276,
1245372,
},
["Gefrorener Boden"] = {
163409,
215182,
215323,
246264,
261172,
261174,
300715,
300961,
303473,
303518,
303567,
353143,
353144,
387149,
387150,
1306353,
},
["Rankenbau von Gorgrond"] = {
163412,
},
["Niedermetzeln"] = {
163414,
163581,
164588,
164593,
164595,
262308,
263313,
337214,
383873,
383877,
},
["CK Test Transform"] = {
163418,
},
["Trefft uns beim Außenposten Sternenfall: Questabbruch"] = {
163419,
},
["Lithic Event"] = {
163425,
173420,
},
["Von Pfeilen durchbohrt"] = {
163426,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Grulkor beschwören"] = {
163428,
163873,
171565,
173158,
},
["Bergbauoperation der Draenei"] = {
163429,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["Ahnenwind"] = {
163437,
},
["Ahnenwindaura"] = {
163438,
},
["Prismatische Fokuslinse"] = {
163441,
170732,
},
["Rangari D'kaan herbeirufen"] = {
163442,
},
["Rangari Kaalya herbeirufen"] = {
163443,
},
["Krikka Spawn"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["Explosives Schwarzfelserz ernten"] = {
163453,
},
["Explosives Schwarzfelserz tragen"] = {
163454,
},
["Explosives Erz werfen"] = {
163455,
175672,
},
["Periodically Check Demon Creator for Stealth"] = {
163460,
},
["Gewährung von Ahnenwind"] = {
163462,
},
["Trigger Miall"] = {
163467,
},
["Miall Stand"] = {
163470,
},
["Beherrschende Macht"] = {
163472,
173151,
},
["Cho'gall Teleport"] = {
163474,
},
["Brut von Miall"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["Spawnpunkte der Fahlen zeigen"] = {
163478,
163479,
166122,
},
["Depot Leash Aura"] = {
163480,
},
["Credit - Dead Fungal Heart"] = {
163481,
},
["Standing Anim"] = {
163482,
},
["Bergbauoperation der Draenei Aufprall"] = {
163484,
},
["Alchemistenkessel - Orchidee"] = {
163486,
167619,
},
["Alchemistenkessel - Lotus"] = {
163487,
167618,
},
["Alchemistenkessel - Frostwurz"] = {
163488,
},
["Alchemistenkessel - Feuerwurz"] = {
163489,
167623,
},
["Alchemistenkessel - Fliegenfalle"] = {
163490,
167617,
},
["Alchemistenkessel - Sternenblume"] = {
163491,
167621,
},
["Alchemistenkessel - Pfeilkelch"] = {
163493,
167620,
},
["Explosive Bombe"] = {
163500,
189277,
},
["Explosive Bombe werfen"] = {
163501,
189278,
},
["Rune der Pein"] = {
163502,
163503,
},
["Firestorm - v2 Aura"] = {
163504,
},
["Offen: Pein"] = {
163513,
},
["Offen: Schatten"] = {
163514,
},
["Offen: Dunelheit"] = {
163515,
},
["Macht aushändigen"] = {
163517,
},
["Scene: Miall Scale Wall"] = {
163519,
},
["Stinkschummerbombe"] = {
163522,
163523,
},
["Iron Bastion Progress A"] = {
163524,
},
["Iron Bastion Progress B"] = {
163525,
},
["Iron Bastion Progress C"] = {
163526,
},
["Iron Bastion Progress D"] = {
163527,
},
["Iron Bastion Progress E"] = {
163528,
},
["Iron Bastion Progress F"] = {
163529,
},
["Iron Bastion Progress G"] = {
163530,
},
["Interaktion (Heilen)"] = {
163531,
},
["Schwarzfelsklingenhandschuhe"] = {
163536,
163537,
},
["Summon - Ragari"] = {
163542,
},
["Ore Achievement Completed"] = {
163543,
163556,
},
["Arkane Aura"] = {
163546,
298615,
1250712,
1264016,
},
["Ritual Circle Credit A"] = {
163551,
},
["Grulkor zum Finale beschwören"] = {
163552,
},
["Draenei Carrying a Plank"] = {
163553,
},
["Set Player To Check for Combat"] = {
163555,
},
["Hinrichten (Schildhand)"] = {
163558,
},
["Summon - Ragari 002"] = {
163561,
},
["Summon - Ragari 004"] = {
163566,
},
["Summon - Ragari 003"] = {
163567,
},
["Erfolg abschließen"] = {
163569,
},
["Astrale Immunität"] = {
163572,
},
["Anhänger: Morketh Klingenschrei"] = {
163574,
},
["Schlächter des Sklaventreibers"] = {
163577,
},
["Monster beschwören"] = {
163578,
163595,
163596,
340396,
},
["Genesaurierkampf starten"] = {
163579,
},
["Alternate Power Bar"] = {
163584,
163585,
},
["Force Player to Summon Monsters"] = {
163588,
},
["Wilder Hieb"] = {
163589,
166783,
238660,
256607,
276707,
277593,
289384,
344980,
375929,
401366,
1237889,
},
["Scene: Sethekk Ritual Circle A"] = {
163591,
},
["Der Stolz von Lok-rath: Uruk Feindschlächter beschwören"] = {
163593,
},
["Kriegsbeilwurf"] = {
163597,
163598,
173112,
173113,
193265,
212357,
},
["Check Out of Combat"] = {
163600,
},
["Combat Ping Aura"] = {
163601,
},
["Rastender Uralter"] = {
163605,
},
["Ritualkreis zerstampfen"] = {
163609,
},
["Geschunden"] = {
163614,
},
["Iron Bastion Scene"] = {
163618,
},
["Magier beschwören"] = {
163619,
163620,
163621,
163622,
163650,
163651,
163653,
163654,
202381,
202382,
202383,
318782,
318783,
},
["Allianz-Teleport"] = {
163627,
},
["Anhängerin: Miall"] = {
163629,
},
["Ping Firestorm Stalker"] = {
163631,
},
["Firestorm V2 - Targeting"] = {
163632,
},
["Magmamonsun"] = {
163633,
},
["Firestorm V2 - Pick Stalker to Fire"] = {
163634,
},
["Firestorm V2 - Missile"] = {
163636,
},
["Trigger Artillery Strike"] = {
163638,
},
["Draenisches Kristallschmieden"] = {
163643,
},
["Hinsetzen und arbeiten"] = {
163645,
},
["Cro-man beschwören"] = {
163647,
163652,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Scene: Sethekk Ritual Circle B"] = {
163656,
},
["Scene: Sethekk Ritual Circle C"] = {
163658,
},
["Update Interactions (Area 150 yds)"] = {
163659,
166555,
},
["Cancel Combat Check Aura"] = {
163660,
},
["Cho'galls Nacht"] = {
163661,
},
["Flammenhieb"] = {
163662,
163664,
163665,
163670,
394811,
407544,
407547,
},
["Pulsierende Hitze"] = {
163666,
429740,
429742,
},
["Flamethrower \"Regen\""] = {
163667,
},
["Erz tragen abbrechen"] = {
163673,
},
["Cosmetic Grow"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["Holz sägen"] = {
163681,
283079,
},
["Schnellschritt"] = {
163683,
},
["Wenn du leben willst – komm mit mir!"] = {
163684,
},
["Prisma"] = {
163686,
235460,
235461,
235462,
235473,
235474,
235475,
},
["Verzauberte Flamme"] = {
163687,
163692,
163694,
1292740,
},
["Kriegsmaschinen zum Schweigen bringen: Kriegsmaschinenfeuer"] = {
163688,
},
["Blutige Sphäre"] = {
163689,
166591,
},
["Vignetten-EP-Belohnung"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["Resonanzsplitter"] = {
163696,
163699,
},
["Gefangener in Tanaan: Hals in Ketten"] = {
163701,
},
["Plötzliche Wiederherstellung"] = {
163705,
},
["Schimmerstaub"] = {
163706,
163707,
278917,
},
["Verzaubertes Freudenfeuer"] = {
163708,
},
["Heu tragen"] = {
163709,
218099,
},
["Schimmerschuss"] = {
163710,
},
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Summon - Ragari (Exploring The Bloom)"] = {
163718,
},
["Harfe spielen"] = {
163720,
311139,
346012,
371097,
386734,
},
["Item - 2H Weapon Proc Instant Damage"] = {
163721,
},
["Item - 2H Weapon Proc Instant AoE Damage"] = {
163722,
},
["Item - Trinket Proc Summon Guardian"] = {
163727,
},
["Gorenwegelagerer beschwören"] = {
163729,
163730,
164893,
},
["Auswahl: Sägewerk/Übungsarena"] = {
163731,
164025,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["Außenposten Übungsarena"] = {
163734,
163735,
164027,
164029,
171462,
171463,
171865,
171866,
180988,
180990,
},
["Außenposten Sägewerk"] = {
163736,
163737,
164026,
164028,
171440,
171460,
171868,
171869,
180989,
180991,
},
["Garnisonsspezialisierung lernen: Köderfischen"] = {
163738,
},
["Garnisonsspezialisierung lernen: Höhlenbewohner"] = {
163739,
},
["Unreines Blut"] = {
163740,
184357,
255558,
255559,
255592,
260670,
1214373,
1241785,
1310013,
1310099,
1310102,
1310104,
},
["Erdvortex"] = {
163743,
},
["Ascheschlag"] = {
163745,
},
["Outcast Fire Missile State"] = {
163746,
},
["Malfunctioning Crystal Aura [INTERNAL ONLY]"] = {
163748,
},
["Zerstört diese Attrappe"] = {
163749,
},
["Eisernes Gebrüll"] = {
163753,
163754,
},
["Witwenmutter"] = {
163758,
},
["Kalter Biss"] = {
163759,
163760,
},
["Späher Valdez beschwören"] = {
163761,
},
["Reiffrostelementar"] = {
163764,
163766,
},
["Ogerzahnhalskette"] = {
163767,
},
["Fisch werfen"] = {
163769,
217402,
240780,
240781,
240793,
260533,
269927,
373945,
399941,
399943,
430332,
},
["Schwarzfels: Von der Höhle bis zum Grat"] = {
163770,
},
["Shadowmoon: Ner'zhul Reveal"] = {
163772,
},
["Blutiges Zermalmen"] = {
163773,
277014,
},
["Cosmetic - Attack Unarmed w/Large Metal Sound (seen only by caster)"] = {
163774,
},
["Cosmetic - Arakkoa Outcast Read Scroll"] = {
163775,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Goren Emerge from Vertical Wall"] = {
163779,
},
["Blackrock Dam: Force Phase"] = {
163783,
},
["Explodierende Pilze"] = {
163784,
},
["Injured Crewman Healing Tracker Dummy"] = {
163787,
},
["Verletztes Besatzungsmitglied - Heilungszähler"] = {
163788,
},
["Goren Climb a Wall"] = {
163789,
},
["Kriegsmaschinen zum Schweigen bringen: Eiserne Kriegsmaschine beschwören (Allianz)"] = {
163795,
},
["Besondere Vermeidung"] = {
163797,
},
["Dunkles Portal: Armee im Anmarsch"] = {
163799,
},
["Seelenzerstreuung"] = {
163800,
163801,
169694,
188495,
188500,
},
["Der dunkle Stern naht"] = {
163805,
},
["Dunkles Portal: Khadgar detoniert Bomben"] = {
163806,
},
["Dunkles Portal: Gul'dans Enthüllung"] = {
163807,
},
["Kraft umlenken"] = {
163812,
163814,
},
["Totem zerstören"] = {
163819,
184060,
191525,
192481,
192952,
200413,
211828,
262225,
},
["Ich bin eine Draenei-Schubkarre"] = {
163821,
},
["Tausendfüßer-Felsbau"] = {
163824,
},
["Heilige Präsenz"] = {
163825,
163826,
},
["Zum Absprungpunkt springen"] = {
163828,
},
["Zum Absprungpunkt teleportieren"] = {
163829,
},
["Summon Intro Dread Raven"] = {
163831,
243303,
},
["Ehre des Champions"] = {
163869,
164012,
164107,
164123,
164139,
164151,
164213,
164221,
164407,
164415,
164420,
},
["Pack Talbuk Aura [INTERNAL ONLY]"] = {
163872,
165141,
},
["Uber Mana Regen"] = {
163874,
},
["Talbuk Bridle [INTERNAL ONLY]"] = {
163875,
},
["Tod des Tentakels"] = {
163877,
},
["C5"] = {
163879,
},
["Aufmauls Blutdurst"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["Gladiator beschwören"] = {
163881,
163899,
},
["Cosmetic - Mushroom Infection"] = {
163889,
163892,
163894,
},
["Launch A Deal With Darkness"] = {
163890,
},
["Einstürzendes Dach"] = {
163891,
},
["Labor Beam"] = {
163893,
},
["Tank Interstitial"] = {
163895,
},
["Labor Beam (Wood)"] = {
163896,
},
["Fallende Felsen"] = {
163897,
163900,
},
["We Need An Outpost - Abandon"] = {
163901,
163904,
163905,
},
["Zermalmende Felsen"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["Glimmerstrahl"] = {
163909,
163910,
163911,
168484,
168486,
},
["Entweichen"] = {
163912,
},
["Glimmer Beam Visual"] = {
163914,
},
["Gorenbaby fangen"] = {
163917,
},
["AE Ping"] = {
163919,
},
["Intro Narrator"] = {
163922,
},
["Manabombe legen"] = {
163928,
245010,
},
["Don't Target Me!"] = {
163932,
},
["Knockback Inclusion Aura"] = {
163934,
},
["Wünscht mir Glück"] = {
163935,
},
["Knockback Targetting"] = {
163937,
},
["Rückstoß zermalmender Felsen"] = {
163938,
},
["Brennender Boden"] = {
163940,
213278,
228910,
228988,
267874,
377542,
401167,
401168,
401170,
401237,
401244,
401249,
403808,
406988,
406989,
413326,
417610,
417631,
417632,
421788,
426629,
426630,
429265,
430532,
},
["Carrier Has Arrived: Summon Thaelin Darkanvil"] = {
163942,
},
["Entpilzung: Brennender Pilz"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["Aufrappeln"] = {
163947,
},
["Flammenwerfer QR58"] = {
163949,
},
["Trägt einen Korb der Ausgestoßenen"] = {
163951,
},
["Flammenkauterisierer"] = {
163955,
163959,
163960,
},
["Teleport zermalmender Felsen"] = {
163956,
},
["Sporenblitz"] = {
163957,
440181,
1258893,
},
["Can Use Slam"] = {
163961,
},
["Cancel 163961 on Brute"] = {
163962,
},
["Carrier Has Arrived: Mod Aura Vision - Quest-Specific 1"] = {
163963,
},
["Feuersäulen-Dampftimer"] = {
163967,
},
["Eiserner Stern Typ III"] = {
163969,
163971,
163972,
163979,
},
["Fire Pillar Steam Cosmetic"] = {
163970,
},
["Übler Einschlag"] = {
163975,
163977,
163978,
},
["Üble Spucke"] = {
163981,
163982,
163983,
163985,
163986,
},
["Arkaner Zorn: Verschiebung"] = {
163988,
},
["Arkaner Zorn: Stärkung"] = {
163989,
},
["Arkaner Zorn: Reproduktion"] = {
163990,
},
["Konzentrierte Galle"] = {
163991,
163993,
163994,
163995,
1303484,
},
["Platzende Galle"] = {
163996,
163998,
163999,
164000,
},
["Schlägerei"] = {
164002,
171385,
171386,
},
["Gebrandmarkt: Verschiebung"] = {
164004,
},
["Gebrandmarkt: Stärkung"] = {
164005,
},
["Gebrandmarkt: Reproduktion"] = {
164006,
},
["In Reichweite: Verschiebung"] = {
164007,
},
["In Reichweite: Reproduktion"] = {
164008,
},
["Transzendieren"] = {
164009,
},
["Verhinderung von Gorenwegelagerer beschwören"] = {
164011,
},
["Gronn/Rexxar beschwören"] = {
164016,
164056,
164085,
},
["Kriegshymnenbanner"] = {
164024,
},
["Schwarzfels: Wasserportal von Khadgar"] = {
164031,
},
["Your Base, Your Choice - Abandon"] = {
164032,
164033,
164034,
},
["Shooting Gallery Teleport"] = {
164041,
},
["Taste of Iron Game Aura"] = {
164042,
},
["Cancel Game Aura"] = {
164043,
},
["Nagrand Warriders Encounter: Earth Dust Cloud, Small Trail"] = {
164045,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Chapmans Alptraum"] = {
164048,
},
["Mechaschredder 5000 beschwören"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Rotsporendunst"] = {
164057,
},
["Rumble 2"] = {
164060,
},
["Eisernen Stern aktivieren"] = {
164062,
168500,
},
["In Reichweite: Stärkung"] = {
164069,
},
["Kill Credit - Y'kish"] = {
164070,
},
["Elektroschmettern"] = {
164072,
164073,
},
["Destruktive Resonanz: Verschiebung"] = {
164075,
164086,
},
["Destruktive Resonanz: Stärkung"] = {
164076,
164088,
},
["Destruktive Resonanz: Reproduktion"] = {
164077,
164096,
},
["Hydrauliktritt"] = {
164078,
},
["Kill Credit - Bruto"] = {
164079,
},
["Garrison - Attack - Goren Spawn in"] = {
164082,
},
["Tiegel tragen"] = {
164083,
},
["Ölanzeige auffüllen"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Cancel Summons"] = {
164098,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["Shredder Ride Vehicle"] = {
164101,
},
["Schwinger"] = {
164102,
170099,
259899,
287712,
295992,
361399,
368662,
386532,
418566,
1313630,
},
["Speer halten"] = {
164104,
164121,
187792,
205449,
286590,
1278002,
},
["Kriegsmauls Pfad"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["Waffenrauch"] = {
164122,
},
["Anims: Hover -> Stand"] = {
164126,
},
["Goren fressen Kristall"] = {
164129,
},
["Beschwören - Auchindoungeist"] = {
164130,
164146,
164147,
164148,
164149,
164150,
164152,
164153,
},
["Investigating"] = {
164132,
},
["Vaandaams Vergeltung"] = {
164133,
164134,
164135,
164136,
},
["Kill Credit Anima"] = {
164138,
},
["Quest Object Interact"] = {
164141,
},
["Schreddertrümmer"] = {
164142,
164157,
},
["Sashas Schnelligkeit"] = {
164143,
164144,
164145,
},
["Kash'drakors Gnadenschuss"] = {
164154,
164156,
164158,
164159,
},
["Kill Credit Weaponizer Brak"] = {
164155,
},
["Garrison - Attack - Stage 2 - Assign Invasion Kill Credit"] = {
164160,
},
["Kill Credit - Heart of Zangar"] = {
164162,
},
["Hauen und schlagen"] = {
164163,
},
["Accept Quest"] = {
164164,
164165,
164289,
164292,
177308,
178185,
},
["Versklavung"] = {
164166,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["Schreddertrümmerrakete"] = {
164172,
164184,
164185,
},
["Slavemaster Broon Phasing"] = {
164174,
},
["R&C 08/15"] = {
164175,
},
["Mal des Chaos: Verschiebung"] = {
164176,
},
["Mal des Chaos: Stärkung"] = {
164178,
},
["Schwarzfelsbombe"] = {
164183,
164187,
164188,
164236,
164237,
164238,
168102,
168112,
168118,
168370,
168373,
168386,
169013,
169014,
169015,
169016,
},
["Magma Pool"] = {
164189,
},
["Versklavter Elementar"] = {
164190,
},
["Mal des Chaos: Reproduktion"] = {
164191,
},
["50.000 Volt"] = {
164192,
164224,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["Identifikationsschild von Knackerrakete G-14"] = {
164196,
},
["Knackerrakete G-14"] = {
164197,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["Flug von der Garnison nach Talador"] = {
164201,
164244,
},
["And Justice for Thrall: Play Cinematic in Scenario w/Teleport"] = {
164204,
},
["And Justice for Thrall: Play Cinematic on Gorehowl w/o Teleport"] = {
164205,
177082,
},
["And Justice for Thrall: End of Cinematic 02 - Teleport to the Stones of Prophecy"] = {
164208,
},
["In Deckung"] = {
164209,
164210,
164211,
},
["Terokrallenjungtier"] = {
164212,
},
["Akaanis Annullierung"] = {
164214,
164215,
164216,
164217,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage, Sub-boss"] = {
164219,
},
["Kriegswolf des Frostwolfklans"] = {
164222,
},
["Y'kishs Y'llusion"] = {
164223,
164229,
164230,
},
["Illusionärer Schleier"] = {
164226,
},
["Machtnova: Verschiebung"] = {
164232,
164252,
},
["Brandpfeile"] = {
164234,
164628,
164632,
164635,
166186,
166805,
166903,
172810,
},
["Machtnova: Stärkung"] = {
164235,
164253,
},
["Achivement Credit"] = {
164239,
164711,
164737,
176322,
176326,
176328,
178379,
187045,
188429,
207766,
215376,
233346,
253603,
316724,
335976,
335978,
336172,
358178,
391315,
391363,
415430,
418804,
455604,
1216776,
1271933,
},
["Blutende Wunden"] = {
164241,
282592,
},
["Living Mushroom L1 VISUAL"] = {
164245,
},
["Rejuvenating Mushroom L1 VISUAL"] = {
164246,
},
["Gegenstände geben - Shellys Bericht"] = {
164249,
},
["Fahrzeug der Gorenmetro herbeirufen"] = {
164250,
164333,
164359,
164360,
164361,
170549,
},
["Klumpfußtritt"] = {
164251,
276992,
},
["Verteufelter Dämon"] = {
164256,
164267,
},
["Durchbohrender Schuss"] = {
164264,
164271,
164279,
199210,
289850,
},
["Ka'la von den Frostwölfen anheuern"] = {
164268,
},
["Der Kampf wird nach Nagrand getragen: Flucht von der Garnison der Allianz nach Nagrand"] = {
164269,
},
["Tunnelstampfer"] = {
164270,
},
["Teufelsgewandelt"] = {
164274,
},
["Brüchige Rinde"] = {
164275,
177091,
},
["Erdbohren"] = {
164276,
194175,
202142,
281397,
361396,
460183,
},
["Funktionslosen Kristall beschwören"] = {
164277,
},
["Hakenpfeilsalve"] = {
164278,
164370,
164371,
164373,
164374,
164648,
166896,
166914,
166923,
},
["Hitzschlag"] = {
164280,
395541,
395542,
395543,
395544,
},
["Mission: Tod den Verderbten"] = {
164281,
},
["Gul'dan's Prison: Summon Aura A"] = {
164282,
},
["Gul'dan's Prison: Summon Aura B"] = {
164283,
},
["Gul'dan's Prison: Summon Aura C"] = {
164284,
},
["Nieti - Übergang"] = {
164285,
},
["Summon Felbreaker A"] = {
164286,
},
["Summon Felbreaker B"] = {
164287,
},
["Summon Felbreaker C"] = {
164288,
},
["Ungezügeltes Gewächs"] = {
164290,
164294,
164295,
164296,
164302,
164306,
164375,
164554,
164556,
},
["Verschiebende arkane Entartung beschwören"] = {
164299,
},
["Gestärkte arkane Entartung beschwören"] = {
164301,
},
["Replizierende arkane Entartung beschwören"] = {
164303,
},
["Felbreaker Soul FX"] = {
164308,
},
["Ashran Lane Mob Scaling Aura"] = {
164310,
178838,
},
["Rückstoßzielfindung"] = {
164312,
},
["Daleera Mondfang anheuern"] = {
164316,
},
["Der Kampf wird nach Nagrand getragen: Flucht von der Garnison der Horde nach Nagrand"] = {
164317,
},
["Sargereiverkleidung herstellen"] = {
164321,
},
["Präziser Schlag"] = {
164323,
},
["Beratung mit Drek'Thar"] = {
164326,
},
["Fluch des Sethe"] = {
164329,
},
["Gorenverkleidung"] = {
164332,
172033,
175832,
183110,
},
["Fluch des Sethe - Einschlag"] = {
164335,
},
["Zur Verschiebung teleportieren"] = {
164336,
},
["Teron'gors Zorn"] = {
164338,
},
["Tunnelmetro"] = {
164339,
},
["Teufelsbrecherimmunität"] = {
164344,
},
["Give Item - Perfect Pelts"] = {
164345,
},
["Hatred Undying: Completion Spell"] = {
164346,
},
["Burrian Kohlenstaub beschwören"] = {
164347,
166725,
},
["Sargereiverkleidung"] = {
164352,
164353,
164354,
176567,
176568,
176569,
},
["Trockenes Keuchen"] = {
164357,
},
["Kaiserliche Befehle"] = {
164358,
},
["Wolfspelz sammeln"] = {
164365,
},
["Ruf der Leere abgeschlossen"] = {
164372,
},
["Teufelsbrecherstrahl"] = {
164376,
164510,
164511,
},
["Poltern 1"] = {
164377,
},
["Kristall tragen"] = {
164379,
179875,
250309,
369753,
369769,
369797,
371552,
408554,
408568,
},
["_JKL Performance Test"] = {
164383,
},
["Feuerbombe platzieren"] = {
164385,
},
["Globule Cosmetics"] = {
164391,
},
["Kanalisierung abbrechen"] = {
164393,
},
["Garnisonswagengepäck"] = {
164395,
},
["Garnisonskarren - Seil links"] = {
164400,
},
["Beschwören - Verteidigergeist"] = {
164401,
164402,
164404,
164405,
},
["Von Kriegsgeheul begleitete Pfeilsalve"] = {
164403,
},
["Kriegsgeheul entfachen"] = {
164406,
},
["Schinders Delirium"] = {
164409,
164412,
164413,
164414,
},
["Jonaas Gerechtigkeit"] = {
164416,
164417,
164418,
164419,
},
["Garnisonskarren - Seil rechts"] = {
164422,
},
["Flugbirne"] = {
164423,
},
["Schinders Feuer"] = {
164424,
164425,
164430,
164431,
164432,
},
["Tollkühne Provokation"] = {
164426,
},
["Vexin beschwören"] = {
164433,
},
["Cosmetic Jump Charge From Water"] = {
164434,
},
["Birnenexplosion"] = {
164435,
},
["Aquäussphäre beschwören"] = {
164437,
},
["Treten"] = {
164440,
170014,
170015,
170029,
170030,
170059,
170062,
184447,
189468,
190709,
193853,
209989,
268812,
1224287,
1224289,
1235283,
1242533,
1248683,
1294785,
1294795,
1294796,
1294878,
1302101,
1302102,
},
["Schildkanalisierung"] = {
164442,
},
["Schlickexplosion"] = {
164447,
},
["Garrison - Update Conditional Spawns"] = {
164451,
},
["Schattenwort: Wahnsinn"] = {
164452,
335467,
471800,
},
["Gorenverkleidung ablegen"] = {
164453,
165121,
},
["Wor'gol Area Credit"] = {
164454,
},
["Übles Gift"] = {
164462,
173965,
173968,
},
["Summon - Qiana Moonshadow - Pale Fight"] = {
164473,
},
["Klauen schärfen"] = {
164474,
},
["Schnelle Katzengestalt"] = {
164476,
},
["Animaflug zum Außenposten beschwören"] = {
164477,
},
["Schwärender Schlund"] = {
164478,
171526,
},
["Hexenmeister beschwören"] = {
164483,
},
["Schreckensfelsstampfen"] = {
164489,
},
["Kugeln beschwören"] = {
164490,
428215,
428217,
428870,
428875,
},
["Nickerchen"] = {
164495,
},
["Instantly Despawn Personal Phase"] = {
164496,
165853,
165854,
165910,
172128,
173046,
177800,
251273,
262676,
269345,
270989,
272384,
274629,
275693,
280048,
280138,
284761,
290777,
},
["Flammender Pfeil"] = {
164499,
},
["Garnison: Mine"] = {
164500,
},
["Garrison - Attack - Stage 3 - Exit - Clean Up Units"] = {
164503,
},
["Kniet nieder und heilt"] = {
164505,
174609,
},
["Teerschleim beschwören"] = {
164509,
164528,
164529,
164534,
},
["NSCs beschwören - Hauptmann A"] = {
164514,
164516,
},
["NSCs beschwören - Hauptmann B"] = {
164515,
164517,
},
["NSCs beschwören - Durotan"] = {
164518,
164519,
},
["NSCs beschwören - Orgrim"] = {
164520,
164521,
},
["NSCs beschwören - Alle + Credit"] = {
164522,
},
["NSCs beschwören - Boot"] = {
164523,
164524,
},
["Probeschuss"] = {
164525,
},
["Garrison - Goren scoot back"] = {
164526,
},
["Dark Portal: Power Spires N"] = {
164530,
},
["Singende Klinge"] = {
164532,
164533,
},
["Start Conversation"] = {
164536,
164537,
175319,
175320,
175322,
175323,
175324,
175325,
175326,
175327,
196954,
198417,
212441,
212442,
212443,
212444,
212445,
243326,
243571,
257353,
257360,
257361,
257362,
257365,
270135,
270138,
277127,
279106,
279107,
279113,
281483,
289130,
289136,
289455,
290018,
290126,
301801,
301932,
301967,
302785,
304195,
320643,
332715,
340775,
341211,
342336,
343471,
344256,
344409,
352437,
352770,
352989,
352990,
410921,
410922,
410923,
410924,
410925,
410926,
410927,
410928,
410929,
},
["Aquäusausbruch"] = {
164538,
164990,
177713,
181357,
231729,
231754,
240725,
},
["Teuflische Berührung"] = {
164540,
181321,
},
["Portal zusammenbrechen lassen"] = {
164541,
},
["Eisenschredderprototyp beschwören"] = {
164544,
},
["Kill Credit - Foreman Zipfizzle"] = {
164548,
},
["More Lazy Peons: Summon Motivated Peon"] = {
164552,
},
["Collapse Portal Force Cast"] = {
164555,
},
["Beritten"] = {
164557,
244457,
261963,
270265,
375372,
1229466,
},
["Dismounted Aura"] = {
164558,
},
["[DNT] Cosmetic - Heart & Shy State"] = {
164559,
},
["Kill Credit - Baros Runs to Barracks"] = {
164560,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Elektromagnetische Desintegration"] = {
164563,
164594,
164596,
},
["Zauber zum Währungserhalt an POI der Legion"] = {
164565,
},
["Hattock Backup Kill Credit"] = {
164566,
},
["_JKL Swap Locations Test"] = {
164580,
},
["Send Personal Phase Begin Event On Periodic"] = {
164584,
},
["Zermalmer der Ango'rosh herbeirufen"] = {
164591,
},
["Hansel Bleihand herbeirufen"] = {
164599,
164654,
},
["Geschärfte Klauen"] = {
164600,
202110,
204056,
204061,
204155,
210637,
268517,
268525,
279943,
303080,
394465,
472524,
},
["Verdutztes Pony"] = {
164601,
},
["Gegenstand geben"] = {
164602,
262339,
264008,
304676,
304714,
346365,
},
["Draenor Master Alchemist"] = {
164606,
},
["Ponykanone"] = {
164607,
},
["Anhänger: Genussbot 8000"] = {
164608,
},
["Blutendes Auge: Stellung halten"] = {
164609,
},
["Blutendes Auge: Spur der Flamme"] = {
164611,
},
["Anhängerin: Vivianne"] = {
164614,
},
["Flammen kanalisieren"] = {
164615,
164616,
},
["Explodierende Flammen"] = {
164617,
164618,
167701,
},
["Adam's - Test Explosion Spell"] = {
164622,
},
["Gul'dan"] = {
164623,
206500,
207728,
208903,
210277,
210969,
211101,
211162,
212029,
227260,
227290,
227398,
227399,
227400,
227401,
227639,
227682,
231228,
232852,
},
["Wütende Stöße"] = {
164624,
164627,
164629,
197047,
225593,
225682,
225810,
329121,
329136,
},
["Stärkungseffekt auf Entfernung"] = {
164626,
},
["Summon Qiana Moonshadow 001 (Follower Quest)"] = {
164640,
},
["Verseuchte Gewässer"] = {
164642,
164644,
291545,
295852,
296028,
296029,
296030,
297174,
305401,
},
["Trigger Kimzee"] = {
164647,
},
["Summon Luuka (Follower Quest)"] = {
164649,
},
["Dämon beschwören"] = {
164650,
180284,
202949,
209986,
210077,
224482,
463942,
465780,
465781,
},
["Iyus Gegenwart"] = {
164651,
},
["In Belagerungsmunition kanalisieren"] = {
164652,
},
["Iyu - Abandon"] = {
164653,
},
["Höllenbestieneinschlag"] = {
164655,
170317,
170318,
170350,
170351,
180954,
185293,
190433,
190470,
194641,
194642,
194643,
194644,
194646,
194648,
194649,
194650,
195142,
195143,
200956,
223394,
239649,
269778,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Alliance"] = {
164664,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Horde"] = {
164666,
},
["Bounty of Bladespire Credit"] = {
164668,
},
["Thaelin Event"] = {
164677,
},
["Dark Portal: Dwarves Event"] = {
164678,
},
["Ritual der Schatten"] = {
164683,
},
["Verdunkelung"] = {
164685,
164686,
164704,
164705,
164706,
164710,
164974,
361548,
362276,
362806,
370814,
},
["Verdammnisgeschoss"] = {
164687,
164688,
173846,
},
["Thaelin Event Flag"] = {
164691,
},
["Trigger Thaelin"] = {
164692,
},
["Mondrune 1"] = {
164693,
},
["Mondrune 2"] = {
164695,
},
["Mondrune 3"] = {
164696,
},
["Zorn von Auchindoun"] = {
164703,
},
["Liadrins Zorn"] = {
164707,
164708,
383361,
383362,
},
["Widerliche Ranken"] = {
164712,
},
["Cosmetic Roots"] = {
164715,
},
["Cancel Brittle Bark"] = {
164718,
},
["Cancel Petrified Bark"] = {
164719,
},
["Verletztes Besatzungsmitglied"] = {
164720,
},
["+3 Bergbau & Kürschnerei"] = {
164722,
},
["Schreddernde Hiebe"] = {
164730,
164731,
164732,
164733,
164734,
164735,
},
["Pulverisierte Preziosen"] = {
164738,
},
["Rollende Galle"] = {
164740,
164741,
164742,
164743,
170824,
},
["Gallenreste"] = {
164744,
164745,
},
["Aas verschlingen"] = {
164746,
},
["Wirbelnden Nether verlassen"] = {
164747,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Innereien Spucken"] = {
164750,
},
["Zur Stärkung teleportieren"] = {
164751,
},
["unused"] = {
164752,
},
["Ekelhafter Strahl"] = {
164755,
164756,
164757,
1213778,
1289330,
1289334,
},
["Feuriger Einschlag"] = {
164760,
164762,
164763,
168379,
270200,
296392,
296442,
},
["Unbeständiges Magma"] = {
164771,
164773,
164774,
164775,
164776,
164804,
462983,
},
["Pyroklastisches Sperrfeuer"] = {
164777,
164779,
164780,
},
["Feuriges Geschoss"] = {
164793,
164794,
164795,
253666,
253667,
275789,
},
["Zwerg beschwören"] = {
164799,
},
["Menschen beschwören"] = {
164800,
},
["Pandaren beschwören"] = {
164801,
},
["Arbeitspferd beschwören"] = {
164802,
},
["Gorgrondpeitscher"] = {
164806,
},
["Zur Replikation teleportieren"] = {
164810,
},
["Schwarzfelsgeschützturm"] = {
164813,
167682,
},
["Fire Crossbow at Target"] = {
164816,
164825,
168476,
168480,
168542,
168543,
172648,
},
["Schimäre beschwören"] = {
164824,
},
["Fire Bow at Target"] = {
164826,
},
["Fire Crossbow at Ground"] = {
164827,
},
["Flavor: Orc beschwören"] = {
164829,
},
["Taxi: Frostfire Garrison to Anchorite's Rise, Shadowmoon Valley"] = {
164831,
},
["Anhängerin: Rangari Kaalya"] = {
164832,
},
["Laubsperrfeuer"] = {
164834,
164836,
165113,
172714,
172715,
275767,
275768,
338490,
338508,
441513,
441515,
},
["Geheul des Aderlasses"] = {
164835,
},
["Machterfülltes blendendes Licht"] = {
164838,
},
["Stachelbewehrte Bola"] = {
164839,
171134,
},
["Sichel des Rechtschaffenen"] = {
164840,
},
["Schild von Ereduun"] = {
164853,
},
["Ogersprung"] = {
164854,
},
["Überlebenskünstler"] = {
164856,
164857,
194347,
194348,
213362,
391011,
},
["Zamaya Completion Phase"] = {
164859,
164861,
},
["25X Allianzwährung abgeben"] = {
164864,
166484,
167122,
167125,
},
["Scene: The Mother Lode"] = {
164865,
},
["Ogerlandung"] = {
164868,
165096,
},
["Bleeding Hollow Altar FX"] = {
164869,
},
["Ritual des Blutes"] = {
164870,
},
["Bleeding Hollow Hulk Channel FX"] = {
164871,
},
["Klauenwache von Terokkar beschwören"] = {
164873,
164874,
164875,
164876,
},
["Blutendes Auge: Auge von Kilrogg"] = {
164877,
},
["Blättersturm"] = {
164878,
173751,
173757,
174931,
175194,
175195,
176291,
367379,
367380,
},
["Napalm"] = {
164879,
164882,
168126,
280140,
280142,
},
["Kreiselnder Vortex"] = {
164880,
},
["Blutvortex"] = {
164881,
164883,
165151,
},
["Gorenei werfen"] = {
164884,
},
["Schreckensblütenpollen"] = {
164885,
164886,
},
["Holy Channeling Test"] = {
164890,
},
["Nahkampfangreifer beschwören"] = {
164891,
},
["Zauberangreifer beschwören"] = {
164892,
},
["Totem des brennenden Windes beschwören"] = {
164896,
},
["Schattenjäger Ukambe beschwören"] = {
164898,
165056,
},
["Lodernder Wind"] = {
164899,
164903,
},
["Jasper Teufel beschwören"] = {
164900,
165060,
},
["Lavahieb"] = {
164901,
164956,
},
["Stangenwaffen halten"] = {
164902,
},
["Transformation: Versklavter Ausgestoßener"] = {
164905,
165033,
},
["Feueransturm"] = {
164906,
164908,
164909,
296177,
445209,
445210,
445211,
445214,
},
["Leerenschlitzer"] = {
164907,
224723,
251034,
315746,
316439,
408422,
408425,
408429,
408431,
408435,
1252089,
1263440,
1263484,
1263492,
1263494,
},
["Kinetischer Einschlag"] = {
164915,
164917,
164918,
},
["Krater"] = {
164924,
164926,
164927,
164928,
273123,
273125,
1229329,
1229330,
},
["Schlammloch"] = {
164939,
164940,
164941,
164942,
},
["Entzweiendes Leben"] = {
164943,
164964,
},
["Schmutziger Sturm"] = {
164944,
164945,
164946,
164947,
164948,
165269,
},
["Irdener Blitz"] = {
164951,
164952,
164953,
250586,
409016,
},
["Rumble 3 (Impact)"] = {
164954,
},
["Ride Vehicle/Maintain Summon"] = {
164968,
},
["Geraubter Atem"] = {
164969,
169291,
181366,
},
["Tanzende Dornen"] = {
164973,
169571,
173762,
},
["Spielerwahl"] = {
164977,
165001,
176719,
176720,
191811,
191814,
197124,
197135,
197143,
197999,
198000,
198257,
198430,
198431,
198902,
198922,
199411,
199654,
199699,
199700,
199985,
199992,
201092,
201343,
201344,
203654,
205790,
213702,
219907,
222871,
222877,
223033,
223050,
223051,
223196,
223244,
223261,
223300,
223393,
223569,
223720,
223833,
226031,
226320,
226346,
226384,
226401,
226500,
226503,
226513,
226596,
226601,
226684,
226688,
226729,
226752,
226771,
305226,
311061,
1226829,
1238790,
1242858,
1244230,
1244231,
1244232,
1244233,
1244234,
1285599,
1310084,
1310085,
1310107,
1310109,
1310111,
1310112,
1310113,
1310114,
1310115,
1310632,
},
["Gasthaus"] = {
164980,
164981,
165002,
165003,
176708,
176709,
176712,
176713,
180997,
181000,
},
["Handelsposten"] = {
164982,
164983,
165004,
165006,
176710,
176711,
176715,
176716,
180996,
180998,
},
["Kreis der natürlichen Macht"] = {
164984,
164985,
},
["Darkscryer's Dome FX Beam"] = {
164986,
},
["Ring der Dornen"] = {
164987,
},
["Cosmetic Swirl State"] = {
164988,
},
["Ein kurzer Überflug"] = {
164995,
},
["Hymne des Feuers"] = {
164998,
165204,
},
["Garrison - Force Banter - Guard - Danger"] = {
165005,
},
["Bildnis aufladen"] = {
165007,
},
["Fixierungserfassung"] = {
165008,
},
["Tau manifestieren"] = {
165011,
},
["Anhängerin: Ang'kra die Alchemistin"] = {
165012,
165229,
},
["Lebendige Flüssigkeit beschwören"] = {
165014,
165015,
},
["Leiche einer Spinne halten"] = {
165016,
},
["Ride Vehicle Cancel"] = {
165018,
},
["Glyphe 'Sturm'"] = {
165020,
},
["Kurzkanone beschwören"] = {
165022,
},
["Illusionsbildnis beschwören"] = {
165025,
165107,
},
["Illusionsbildnisse platzieren"] = {
165026,
165110,
},
["Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165027,
},
["Cancel Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165028,
},
["Maraad eskortieren"] = {
165032,
},
["Eisiges Niesen"] = {
165034,
},
["Hirnfrost"] = {
165035,
190446,
190447,
205423,
231584,
278813,
280605,
382730,
},
["Kilrogg Reveal Phase Aura"] = {
165052,
},
["Cancel Phase Aura"] = {
165053,
},
["Dunkler Zug"] = {
165059,
},
["Blutendes Auge: Raffinierte Armee"] = {
165061,
},
["Tastes Like Chicken: Quest Complete"] = {
165066,
},
["Kure's Chamber - Summon Bunny Controller"] = {
165067,
},
["Teich anreichern"] = {
165068,
},
["Bunny Controller Spell"] = {
165069,
},
["Reverse Cast Summon Camo Outcast"] = {
165070,
},
["Getarten Ausgestoßenen beschwören"] = {
165071,
},
["Der Armee Druck machen"] = {
165072,
},
["Jungen Wiesentrampler anlocken"] = {
165073,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 01"] = {
165074,
},
["New Babies: Quest Completion - Summon Oli"] = {
165075,
},
["Garnison: Kräutergarten"] = {
165077,
},
["New Babies: Quest Completion - Summon Vera"] = {
165079,
},
["Fruitful Ventures: Mod Aura Vision - Quest-Specific 1"] = {
165080,
},
["Trauriger Elekk"] = {
165081,
},
["Close Personal Phase"] = {
165084,
},
["Iyu ist gekommen"] = {
165087,
},
["Vereiste Zuflucht"] = {
165090,
},
["Mod Scale -20%"] = {
165091,
},
["Geheiligt"] = {
165092,
},
["Ansteckendes Keuchen"] = {
165093,
},
["Decimatus Transform"] = {
165095,
},
["Unendliche Finsternis"] = {
165102,
313039,
313040,
313041,
},
["Debug - Garrison - Remove Need, Ground Target"] = {
165104,
},
["Gronn Fußkette (Rechter Fuß)"] = {
165105,
},
["Gronn Fußkette (Linker Fuß)"] = {
165106,
},
["Gronn Armkette (Linker Arm)"] = {
165108,
176002,
},
["Gronn Armkette (rechten Arm)"] = {
165109,
176003,
},
["SMV - Garrison - Alliance - Bind"] = {
165111,
},
["Wandering Spirit Dummy"] = {
165112,
},
["Shadowy Ghost Visual"] = {
165114,
173216,
209381,
211179,
213677,
231201,
295709,
},
["Ping Hataaru - First Crystal"] = {
165118,
},
["Ping Hataaru - Finished"] = {
165119,
},
["Gorenanzug"] = {
165120,
},
["Toxischer Ausbruch"] = {
165123,
426350,
428450,
435437,
435440,
},
["Reißende Ranken"] = {
165124,
165125,
165130,
165147,
165198,
},
["Hört auf, einen Kristall zu tragen"] = {
165126,
},
["Erbauung"] = {
165131,
165511,
},
["Fluch des Krong"] = {
165134,
},
["Hungertod"] = {
165135,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 02"] = {
165136,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 03"] = {
165137,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 04"] = {
165139,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 05"] = {
165140,
},
["Play Client-Side Scene: Rexxar's Arrival"] = {
165149,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
