local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["See Invis 10"] = {
85945,
152674,
},
["Creator Cast See Invis"] = {
85947,
},
["Schwärender Stoß"] = {
85948,
295871,
295893,
1240994,
},
["Camera Eject"] = {
85949,
},
["Ping Clone"] = {
85951,
86841,
87399,
87686,
97653,
},
["Cities in Dust"] = {
85952,
},
["AICast Arthura & Co. Summon"] = {
85956,
},
["Cancel Daschla"] = {
85957,
},
["Cancel Arthura"] = {
85958,
},
["Cancel Agatha"] = {
85959,
},
["Cancel Cromush"] = {
85960,
},
["BFF Finale Zone Aura"] = {
85961,
},
["Summon Air Ravagers 01"] = {
85969,
},
["Summon Air Ravagers 02"] = {
85970,
},
["Summon Air Ravagers 03"] = {
85971,
},
["Summon Ramkahen Infantry 0"] = {
85972,
},
["Summon Sandstorm Elemental 01"] = {
85973,
},
["Summon Sandstorm Elemental 02"] = {
85974,
},
["Scorched Expanse Battle Master"] = {
85975,
},
["Forcecast Scorched Expanse Battle Master"] = {
85976,
},
["Summon Scorched Expanse Camera"] = {
85977,
},
["Camera Invisibility 19"] = {
85978,
},
["Up to the Citadel: Summon Cho'gall - Alliance"] = {
85998,
},
["Stinkabsorption"] = {
86002,
},
["Unansprechbar"] = {
86003,
86022,
},
["Schwarzfahltinte"] = {
86004,
},
["Infernotinte"] = {
86005,
},
["Erhabener Großmeister der Inschriftenkunde"] = {
86009,
},
["Zwielichtmeteorit"] = {
86013,
86014,
88518,
},
["Up to the Citadel: Cho'gall's Backhand"] = {
86032,
},
["Hand von Gul'dan"] = {
86040,
105174,
176725,
194227,
196282,
206844,
209125,
209126,
210015,
212256,
212258,
212262,
212721,
212722,
215736,
215738,
215739,
270215,
464890,
464895,
1250188,
1250273,
},
["Erde entfesseln"] = {
86042,
99708,
},
["Vulkankartenset"] = {
86043,
},
["Tiefer Atem"] = {
86059,
125030,
353759,
357210,
362010,
362019,
367980,
386509,
405814,
406098,
406227,
406229,
406233,
406247,
408570,
408576,
409026,
409675,
413074,
433874,
449647,
459478,
459479,
1236943,
1247728,
},
["Cancel See Invis 11"] = {
86060,
},
["Up to the Citadel: Summon Cho'gall - Horde"] = {
86062,
},
["Wandernde Schatten"] = {
86064,
86065,
},
["Flammenwerferrucksack"] = {
86066,
158495,
},
["Decontaminate Stage 1"] = {
86075,
},
["Gieriges Schlitzen"] = {
86076,
},
["Generic Bravo Company Tech"] = {
86078,
},
["Bodenhieb"] = {
86079,
},
["Clean Cannon Clean Burst"] = {
86080,
},
["Lightning Nova Periodic"] = {
86083,
},
["Decontaminate Stage 2"] = {
86084,
},
["Decontaminate Stage 3"] = {
86086,
},
["Hochenergieschuss"] = {
86090,
},
["Nethermantie"] = {
86091,
},
["Lederspezialisierung"] = {
86092,
86093,
86096,
86097,
86104,
120224,
120225,
120227,
178976,
226359,
1277734,
},
["Decontaminate Stage 2 (alternate)"] = {
86098,
},
["Kettenspezialisierung"] = {
86099,
86100,
86108,
86538,
366524,
},
["Plattenspezialisierung"] = {
86101,
86102,
86103,
86110,
86113,
86535,
86536,
86537,
86539,
},
["Dekontamination"] = {
86106,
},
["Eisfeld"] = {
86107,
86111,
86122,
440933,
1259488,
},
["Summon Southsea Parrots"] = {
86109,
86114,
86196,
86197,
86198,
},
["Hillbreaker AoE"] = {
86112,
},
["Summon Southsea Engineer"] = {
86115,
86225,
},
["Summon Southsea Grenadier"] = {
86116,
86117,
86186,
86187,
86188,
},
["Summon Southsea Burnmaster"] = {
86118,
86119,
86120,
86178,
86179,
},
["Seuchenanimus"] = {
86137,
},
["Greymane Combat Transform FX"] = {
86141,
},
["Spin"] = {
86142,
},
["Shake"] = {
86145,
},
["Schneidender Orkan"] = {
86182,
239432,
276282,
276286,
},
["Tornados beschwören"] = {
86192,
},
["A Fiery Reunion: Initiate Goldmine Channel at Magmatooth"] = {
86201,
},
["Beruhigende Brise"] = {
86204,
86205,
86206,
86207,
86208,
95217,
95218,
184907,
185098,
290654,
374426,
},
["Zwielichtzone"] = {
86210,
86214,
93553,
},
["Hurrikankartenset"] = {
86217,
},
["Zwielichtauslöschung"] = {
86226,
86227,
87945,
},
["Erdbebenkartenset"] = {
86229,
},
["Pirschen"] = {
86237,
206676,
285632,
417023,
},
["Tsunamikartenset"] = {
86241,
},
["Right Check, Master"] = {
86252,
},
["Left Check, Master"] = {
86253,
},
["Speed Check, Master"] = {
86254,
},
["Buck Left Warning"] = {
86255,
},
["Buck Right Warning"] = {
86256,
},
["Speed Warning"] = {
86257,
},
["Kugeln der Sterne"] = {
86263,
},
["Teleportersignal aktivieren"] = {
86264,
},
["Maximus Shoot"] = {
86265,
87021,
},
["Wirbelsturmschild"] = {
86267,
86292,
414573,
},
["Camera to Clone Beam"] = {
86269,
},
["Apply Dummmy Aura"] = {
86272,
},
["Teleport to Surface"] = {
86278,
},
["Move the Mountain: Skullcrusher's Jump Anim Kit"] = {
86283,
},
["Ausläufer des Sturms"] = {
86284,
86295,
86299,
86309,
86310,
86311,
86329,
413156,
},
["Liam Camera Channel"] = {
86285,
},
["Kistenschlitzer"] = {
86286,
},
["Summon Twilight Portal"] = {
86288,
},
["Zusammenbrechendes Zwielichtportal"] = {
86291,
86296,
},
["[DND] Vehicle Force Passenger 1 Send Event Points"] = {
86294,
},
["Refresh Gnomeregan Zone Aura"] = {
86297,
},
["Force Cast Refresh Gnomeregan Zone Aura"] = {
86298,
},
["Forged Documents Trigger Spell"] = {
86300,
},
["Instabiles Zwielicht"] = {
86301,
86302,
86305,
103766,
},
["Stärke sammeln"] = {
86307,
245754,
},
["Portal Overload: Lightning Xplosion"] = {
86313,
},
["Portal Overload: Dust Xplosion"] = {
86322,
},
["Portal Overload: Frost Xplosion"] = {
86323,
},
["Click to Ride Trigger"] = {
86324,
},
["Smuggler's Hole Kill Credit"] = {
86325,
},
["Gimme Shelter Qualification Aura"] = {
86326,
},
["Signal Adarrah"] = {
86327,
},
["Peck Pufferfish"] = {
86328,
},
["Unbinding: Enslaved Inferno On Death"] = {
86333,
},
["Herbeirufung des Infernos"] = {
86334,
},
["Unbinding: Enslaved Tempest On Death"] = {
86335,
},
["Sturmsegen"] = {
86336,
},
["Unbinding: Enslaved Waterspout On Death"] = {
86337,
},
["Gunst des Wassers"] = {
86338,
},
["Sturm beschwören"] = {
86340,
205074,
241329,
377414,
377426,
394936,
394937,
398707,
398710,
398711,
398712,
413150,
413151,
413152,
413153,
413154,
413155,
},
["Warden's Game: Summon Pawn"] = {
86342,
},
["Warden's Game: Summon Controller"] = {
86343,
},
["Sparking Console With Less Smoke"] = {
86348,
},
["Seahorse Mount Instruction"] = {
86358,
},
["Banner des Drachenmals"] = {
86366,
86409,
},
["Warden's Game: Teleport Effect"] = {
86368,
},
["Adornment of Shells"] = {
86370,
},
["Erunak Success Ping"] = {
86372,
},
["Ult Checker"] = {
86373,
},
["Weitreichender Wirbelwind"] = {
86374,
},
["Flinkstahlinschrift"] = {
86375,
},
["Banner der Wildhämmer"] = {
86376,
86393,
},
["Blendende Zerstörung"] = {
86379,
86380,
86386,
86406,
86408,
93063,
},
["Dazzling Destruction Stalker Visual"] = {
86383,
},
["Distract Them for Me: Alys Finnsson's Worgen Transform"] = {
86384,
},
["Dazzling Destruction Summon"] = {
86385,
},
["Hakkars Präsenz"] = {
86387,
86390,
},
["Main Gauche"] = {
86392,
},
["Warden's Game: Despawn All Summons"] = {
86394,
},
["SUMMON DRAGONSPAWN VEHICLE (RENAME)"] = {
86399,
},
["Leper Gnome Slime Drip"] = {
86400,
},
["Inschrift der Löwenmähne"] = {
86401,
},
["Inschrift des Erdprinzen"] = {
86402,
},
["Inschrift des Teufelsfeuers"] = {
86403,
},
["Flugmuschel"] = {
86405,
},
["Schillerndes Gefängnis"] = {
86407,
},
["Blasenexplosion"] = {
86411,
86412,
86413,
},
["Leper Gnome Zombie Anim"] = {
86414,
},
["Twilight Protection Buff"] = {
86415,
},
["Dekonstruieren"] = {
86416,
366297,
},
["Cayden Ambush Quest Credit"] = {
86417,
},
["Summon Fusion Core"] = {
86418,
},
["Fusionskern"] = {
86419,
86427,
},
["Fusion Core Aura"] = {
86420,
},
["Fusion Core Trample"] = {
86422,
},
["Gnaws to Bait Beam Ping"] = {
86423,
},
["Ziegenblasterschub"] = {
86425,
},
["Burning"] = {
86426,
160719,
162977,
164331,
},
["Sentinel's Game: Summon Start Pawn"] = {
86429,
},
["Sentinel's Game: Summon Complete Pawn"] = {
86430,
},
["Sentinel's Game: Summon Pawn 01"] = {
86431,
},
["Sentinel's Game: Beam"] = {
86432,
},
["Gnaws Wince"] = {
86433,
},
["Sentinel's Game: Validated Beam"] = {
86435,
},
["Teleport Grub"] = {
86436,
},
["Observe Gnaws 02"] = {
86437,
},
["Bloody Explosion LARGE"] = {
86438,
105920,
},
["Windsturm"] = {
86453,
86454,
86455,
136577,
177600,
177602,
192082,
260633,
260634,
403706,
},
["Mount Speed Mod: Standard Ground Mount"] = {
86457,
},
["Mount Speed Mod: Epic Ground Mount"] = {
86458,
},
["Mount Speed Mod: Standard Flying Mount"] = {
86459,
},
["Mount Speed Mod: Epic Flying Mount"] = {
86460,
},
["Mount Speed Mod: Legendary Flying Mount"] = {
86461,
},
["Launch Shark Weak Aura"] = {
86462,
},
["Launch Shark Weak"] = {
86463,
},
["Die Elementiumaxt"] = {
86466,
},
["Undearwater Breath"] = {
86482,
},
["Single Rainbow"] = {
86483,
},
["[DND] Gossip NPC Master Appearance"] = {
86484,
442190,
},
["Coup de Grace: Lirastrasza's Fireball - Trigger"] = {
86485,
},
["Coup de Grace: Lirastrasza's Fireball - Effect"] = {
86486,
},
["Wunderbare Flammen"] = {
86495,
86497,
86503,
86505,
86506,
},
["Mount Speed Mod: Walking Speed Ground Mount"] = {
86496,
86518,
},
["Wasser des Lebens"] = {
86499,
128292,
308296,
308303,
},
["Gnaws II Timer"] = {
86509,
},
["Mount Speed Mod: Epic Swimming Mount"] = {
86510,
},
["Gnaws II to Bait Beam Ping"] = {
86511,
},
["Ping Self"] = {
86515,
95842,
147307,
155739,
161564,
161565,
190267,
190910,
210243,
265932,
307906,
311099,
376877,
},
["Gnaws Stun Player"] = {
86517,
},
["Invisible Beam - track channel target"] = {
86520,
},
["Gnaws reiten II"] = {
86521,
},
["Nagers Todesurteil"] = {
86523,
},
["Loot Coilshell Sifter Ping"] = {
86527,
},
["Aufgehitzter Heißluftballon"] = {
86533,
},
["Coup de Grace: Loot FX + Stun"] = {
86540,
},
["Summon Harpoon Chain Bunny"] = {
86542,
},
["Ramkahen Prisoner Credit"] = {
86544,
},
["Sentinel's Game: Summon Pawn 02"] = {
86546,
},
["Sentinel's Game: Summon Pawn 03"] = {
86547,
},
["Sentinel's Game: Summon Pawn 04"] = {
86548,
},
["Sentinel's Game: Summon Pawn 05"] = {
86549,
},
["Sentinel's Game: Summon Pawn 06"] = {
86550,
},
["Sentinel's Game: Summon Pawn 07"] = {
86551,
},
["Sentinel's Game: Summon Pawn 08"] = {
86552,
},
["Sentinel's Game: Summon Pawn 09"] = {
86553,
},
["Sentinel's Game: Despawn All Summons"] = {
86555,
},
["Summon Nar'shola Ward Bunny"] = {
86556,
},
["TDDC 1: Summon Theldurin"] = {
86557,
},
["Bloody Explosion (HUGE - Purple)"] = {
86558,
},
["Kill Me!"] = {
86559,
},
["Detect Exclamation!"] = {
86560,
89811,
},
["Theldurins Faust"] = {
86561,
},
["TDDC 1: Knockback Elemental"] = {
86563,
},
["TDDC 1: Destroy Rock Heap"] = {
86564,
},
["Auf die Mondlichtung teleportieren"] = {
86565,
86587,
224881,
},
["Modifizierter Erdelementar"] = {
86566,
},
["Cancel Spirit Vision"] = {
86567,
},
["Background Aura"] = {
86568,
86576,
},
["Winzige Zähne!"] = {
86569,
86593,
},
["Schieferschlaghagel"] = {
86570,
86571,
},
["Blutrotes Starren"] = {
86572,
},
["Krokodile abschütteln"] = {
86573,
},
["Pilzstampfer"] = {
86574,
},
["Fungal Strike"] = {
86575,
},
["Ride Aura"] = {
86577,
},
["Körbchen Krokos"] = {
86578,
},
["Holzfloß"] = {
86579,
},
["Phasenverschobene Rüstung"] = {
86583,
},
["Zwielichtsturmangriff"] = {
86584,
},
["Kill Captured Gryphon"] = {
86586,
},
["Ping Caimas"] = {
86588,
},
["Forcecast Ping Caimas"] = {
86590,
},
["Caimas Activate Egg"] = {
86594,
},
["Caimas Periodic"] = {
86595,
},
["Cancel Phase Binding"] = {
86596,
},
["See MacHurley's Ambush"] = {
86597,
},
["Kill Credit Backup"] = {
86598,
},
["Ping Budd"] = {
86599,
},
["Dwarf Carrying a Keg"] = {
86600,
},
["Leichnam des Drachenmals verbrennen"] = {
86601,
},
["Bösartiges Schlitzen"] = {
86604,
87337,
1223111,
},
["Donnernder Ansturm"] = {
86606,
},
["Engulfing Magic"] = {
86607,
},
["Mysteriöse Glückskarte"] = {
86609,
},
["Kristalliner Tritt"] = {
86610,
},
["TDDC 1: Skybox Effect"] = {
86612,
},
["Dunkelmond-Karte der Zerstörung"] = {
86615,
},
["Buch des Blutes"] = {
86616,
},
["Smaragdregen"] = {
86617,
86639,
86651,
},
["Unerträglicher Ruf"] = {
86620,
1223112,
},
["TDDC 1: Theldurin Transform"] = {
86621,
},
["Einhüllende Magie"] = {
86622,
86631,
},
["Mr. Goldmine's Wild Ride: Summon Mine Cart"] = {
86625,
},
["Minenwagen reiten"] = {
86626,
},
["TDDC 1: Summon Deathwing"] = {
86628,
},
["SOTS Targeting"] = {
86632,
},
["Lord Rottingtons geheimes Irrwischbuch"] = {
86640,
},
["Handbuch der Dungeonerkundung"] = {
86641,
},
["Göttlicher Begleiter"] = {
86642,
},
["Schlachtfoliant"] = {
86643,
},
["Origamischlamm"] = {
86644,
89211,
},
["Origamistein"] = {
86645,
89201,
},
["Origamikäfer"] = {
86646,
89187,
89188,
},
["Schlüssel zu den Ebenen"] = {
86648,
},
["Runenverzierter Stab"] = {
86649,
},
["Rosendornstab"] = {
86652,
},
["Stab mit Silberintarsien"] = {
86653,
},
["Gefälschte Dokumente"] = {
86654,
89244,
},
["Uralter Wächter"] = {
86657,
97978,
97980,
},
["SOTS Summon"] = {
86658,
},
["Wächter der Uralten Könige"] = {
86659,
174535,
175548,
212641,
337851,
393108,
},
["Halthar Sends His Mount Away"] = {
86671,
},
["TDDC 3: Summon Martek's Hog"] = {
86675,
},
["Licht der Uralten Könige"] = {
86678,
},
["TDDC 3: Martek's Hog Transform"] = {
86680,
},
["TDDC 2: Summon Deathwing"] = {
86681,
},
["Vehicle - Switch to Seat 5"] = {
86683,
},
["Summon Baron's Cannon Bunny (South)"] = {
86685,
},
["Kanone des Barons"] = {
86686,
},
["The Baron's Cannon - Force Cast Fall Aura (South To Baba's)"] = {
86687,
},
["Uralter Kreuzfahrer"] = {
86701,
86703,
},
["Uralter Furor"] = {
86704,
},
["Machtvoller Feger"] = {
86709,
},
["Zwielichtstoß"] = {
86713,
93551,
95362,
203112,
456751,
},
["TDDC 2: Channel to Deathwing"] = {
86714,
},
["Souveränität des Sturms"] = {
86715,
86930,
87328,
87518,
87521,
87553,
413191,
},
["Drachenbann"] = {
86717,
86975,
},
["TDDC 2: Weather"] = {
86723,
},
["Umgeschichtete Erde"] = {
86725,
},
["Wilde Stecherei"] = {
86726,
86727,
131661,
131662,
},
["Seelenriss"] = {
86728,
184591,
184606,
184611,
184619,
184628,
184631,
188288,
190753,
239001,
239004,
336806,
336807,
336809,
338599,
338601,
342328,
344864,
409604,
},
["Mr. Goldmine's Wild Ride: Summon Initiate Goldmine QG"] = {
86730,
},
["Cosmetic - Thin Rope (Base -> Left Hand)"] = {
86731,
},
["Cosmetic - Thin Rope (Base -> Right Hand)"] = {
86732,
},
["Schinderwirbel"] = {
86733,
86734,
},
["Initiand Goldmine"] = {
86735,
},
["Böser blauer Fleck"] = {
86738,
},
["Mr. Goldmine's Wild Ride: Resummon Initiate Goldmine QG"] = {
86739,
},
["Mr. Goldmine's Wild Ride: Mine Cart Sound 02"] = {
86742,
},
["Kettenhaken"] = {
86744,
302173,
343369,
346608,
},
["Begin Croc Pit Event"] = {
86746,
},
["Tahet Freed Credit"] = {
86747,
},
["Initialize Uldum Intro"] = {
86748,
},
["Player Prep"] = {
86750,
},
["Summon Caravan"] = {
86752,
87170,
93641,
118780,
},
["Summon Pack Mule"] = {
86754,
},
["Summon Budd's Camel"] = {
86755,
},
["Summon Samir's Camel"] = {
86756,
},
["Summon Mack's Camel"] = {
86757,
},
["Summon Adarrah's Camel"] = {
86758,
},
["Wartenden Bürger inspizieren"] = {
86762,
87143,
},
["Summon Stormwind Guard"] = {
86764,
},
["Merkuriale Absorption"] = {
86766,
},
["Proklamation des Königs vorlesen"] = {
86767,
},
["Show Me Your Papers Completion Inquiry"] = {
86775,
87190,
},
["Fiery Alesplosion"] = {
86776,
},
["Create Suspicious Note"] = {
86779,
},
["Talk"] = {
86781,
},
["Sickerndes Quecksilber"] = {
86785,
},
["Quecksilberverderbnis"] = {
86790,
},
["Cosmetic - Nature Beam State Base"] = {
86794,
},
["Kristalline Geschosse"] = {
86798,
86799,
},
["Wilde Energie"] = {
86800,
136738,
232017,
232020,
232021,
232023,
237396,
237397,
237398,
389007,
1225834,
},
["Wild Energy Passive"] = {
86801,
},
["Magnetische Anziehungskraft"] = {
86804,
},
["Abwehrfeld"] = {
86806,
166892,
173922,
},
["Ride Horde Hauler"] = {
86807,
},
["Kochender Ausstoß"] = {
86808,
},
["Zünden"] = {
86809,
132977,
},
["Quecksilberregen"] = {
86810,
86811,
},
["Player Transform"] = {
86813,
},
["Ping Camera 00"] = {
86815,
},
["Riesenbann"] = {
86816,
},
["Zauberschutz"] = {
86817,
390667,
},
["Wahnsinniger Sprint"] = {
86820,
},
["Talk (With UseStanding impact)"] = {
86823,
},
["[DND] Cloned Cultist - 01 - Summon"] = {
86828,
},
["Nüchtern"] = {
86829,
},
["Bevorstehender Untergang"] = {
86830,
86838,
86851,
},
["[DND] Cloned Cultist - 02 - Visual Appearance"] = {
86831,
},
["Verschlingende Flammen"] = {
86832,
86833,
86840,
86844,
90944,
90945,
90949,
90950,
},
["Kultisten festnehmen"] = {
86839,
87355,
},
["Experimentelles Eingraben"] = {
86842,
},
["Ping All Actors 00"] = {
86843,
},
["Schatteneruption"] = {
86845,
86846,
86849,
167458,
170181,
176236,
179155,
269833,
313260,
317782,
317783,
373513,
413012,
413059,
440779,
440780,
440793,
440795,
441802,
441811,
444379,
448144,
448145,
457446,
457448,
1226917,
1226918,
1226919,
1241812,
1242075,
1242076,
1242089,
1244599,
1244600,
1263336,
1263348,
1265832,
1282060,
1315574,
1315575,
1315576,
1315579,
1315580,
1315581,
1315582,
},
["Inschrift des unzerbrechlichen Quarzes"] = {
86847,
},
["Master Ping All Actors"] = {
86848,
},
["Cosmetic Green Cloud"] = {
86853,
},
["Große Inschrift des unzerbrechlichen Quarzes"] = {
86854,
},
["Einsammeln"] = {
86855,
160349,
180123,
233885,
238572,
238573,
238575,
243708,
243709,
243710,
250662,
252532,
252557,
252665,
254800,
256161,
258249,
258250,
258252,
258288,
258290,
260488,
262151,
262752,
263030,
263032,
265253,
267985,
268054,
269490,
269638,
270057,
272498,
272614,
272616,
279588,
279674,
279680,
280378,
280859,
282183,
282616,
284151,
284400,
290581,
291920,
292180,
295877,
296433,
298960,
301108,
301161,
301658,
305151,
310335,
311162,
311583,
311674,
312942,
314724,
315433,
315455,
315457,
315458,
320827,
320847,
320848,
321890,
324033,
328639,
329453,
333938,
333989,
335400,
335479,
335502,
335530,
335784,
335798,
335837,
336188,
336199,
336203,
336271,
336272,
336273,
339961,
339965,
340591,
340822,
342275,
342293,
346221,
346449,
352820,
353079,
355140,
355152,
355178,
355182,
355193,
355213,
355227,
355242,
355443,
357299,
357301,
357307,
357319,
358928,
361757,
362113,
362297,
362453,
362456,
365598,
365599,
365763,
366819,
368334,
368483,
368486,
368487,
371684,
374373,
374608,
375858,
387540,
388727,
389120,
389150,
389899,
390752,
391134,
396468,
399015,
400125,
406306,
407417,
407741,
408064,
411785,
419824,
420034,
422993,
441032,
441033,
457914,
457919,
471432,
471433,
471438,
1224360,
1224362,
1226375,
1226430,
1226433,
1226434,
1226435,
1226438,
1226481,
1226490,
1226495,
1228148,
1239068,
1243407,
1243414,
1243436,
1243440,
1243469,
1243565,
1243810,
1243812,
1243913,
1243992,
1244003,
1244027,
1244041,
1244047,
1244052,
1244060,
1244063,
1244072,
1244086,
1245140,
1245660,
1245766,
1245781,
1245785,
1245973,
1245977,
1246000,
1246007,
1246012,
1246014,
1246043,
1246045,
1246046,
1246049,
1246050,
1246051,
1246052,
1246054,
1246055,
1246789,
1248480,
1248482,
1248484,
1248485,
1248486,
1250115,
1250116,
1250117,
1250118,
1250124,
1257321,
1258359,
1258366,
1258748,
1258766,
1258846,
1258936,
1259065,
1259092,
1259445,
1260761,
1261420,
1265473,
1265477,
1265506,
1265508,
1270167,
1270168,
1277858,
1282377,
1287700,
1312747,
},
["Zinntrinkbecher"] = {
86857,
},
["Tönerne Urne"] = {
86864,
},
["Abgenutztes Jagdmesser"] = {
86865,
},
["Knöcherne Würfel"] = {
86866,
},
["Qual der zerrissenen Erde"] = {
86867,
},
["Summon Beak"] = {
86868,
},
["Beak Guardian Aura"] = {
86869,
},
["Steuerung des Feuerportals"] = {
86873,
},
["Schlingen"] = {
86878,
},
["Juwelenschliffdesign aufschreiben"] = {
86887,
},
["Lederverarbeitungsmuster aufschreiben"] = {
86889,
},
["Verzauberkunstformel aufschreiben"] = {
86891,
},
["[DND] Arrested Cultist Credit"] = {
86897,
},
["Inschrift des geladenen Leitsteins"] = {
86898,
},
["Große Inschrift des geladenen Leitsteins"] = {
86899,
},
["Inschrift des gezackten Steins"] = {
86900,
},
["Große Inschrift des gezackten Steins"] = {
86901,
},
["Inschrift des zerborstenen Kristalls"] = {
86906,
86909,
},
["Große Inschrift des zerborstenen Kristalls"] = {
86907,
},
["[DND] Arrest Cultist Credit Aura"] = {
86910,
},
["Instabiles Erdungsfeld"] = {
86911,
},
["Take Off Anim Kit"] = {
86915,
92569,
},
["Storm Rune Beam A"] = {
86921,
},
["Storm Rune Beam B"] = {
86923,
},
["[DND] Arrested Cultist Delivery Credit"] = {
86924,
},
["Storm Rune Beam C"] = {
86925,
},
["SOTS Trigger"] = {
86926,
},
["Arkanum des Irdenen Rings"] = {
86931,
},
["Arkanum des Hyjal"] = {
86932,
},
["Arkanum des Hochlands"] = {
86933,
},
["Arkanum von Ramkahen"] = {
86934,
},
["Verhaftet"] = {
86938,
87177,
},
["Tagebuch lesen"] = {
86939,
},
["Kultistenkerze platzieren"] = {
86940,
},
["Summon Beam Target Bunny"] = {
86942,
105109,
105270,
105668,
},
["Ping Camera 01"] = {
86943,
},
["Ping Beam Target"] = {
86944,
},
["Rune Ruination: Twilight Rune of Fire"] = {
86945,
},
["Rune Ruination: Twilight Rune of Air"] = {
86946,
},
["Ping Detained Cultist"] = {
86950,
},
["Detained Cultist Credit"] = {
86951,
},
["Ping All Actors 01"] = {
86953,
},
["Ejection Spell"] = {
86954,
},
["Rune Ruination: Twilight Rune of Water"] = {
86955,
},
["Rune Ruination: Twilight Rune of Earth"] = {
86957,
},
["Master Summon Beam Target 02"] = {
86960,
},
["Aus Schaden wird man klug"] = {
86963,
},
["Summon Beam Target Bunny 02"] = {
86964,
},
["Switch to Seat 3"] = {
86967,
},
["Forcecast Switch to Seat 3"] = {
86968,
},
["Ping Camera 02"] = {
86970,
97927,
},
["Pre-Forcecast Switch to Seat 3"] = {
86971,
},
["Terrainexperte"] = {
86972,
},
["Zugelassene Flugzone"] = {
86973,
},
["Dämonenschlächter"] = {
86974,
},
["Feuer und Wasser"] = {
86976,
},
["Knietreter"] = {
86977,
},
["Invisible Beam TEST"] = {
86979,
},
["Mordlüsternheit"] = {
86980,
},
["Storm Rune Beam AA"] = {
86981,
},
["Mehr Power!"] = {
86982,
},
["28 Kapitel später"] = {
86983,
},
["Tol'vir Stoneform"] = {
86985,
},
["Ritual der Portale"] = {
86986,
87149,
},
["Donnelly Ping"] = {
86987,
},
["Ewiges Leben"] = {
86988,
},
["Teleport Lady Humps"] = {
86990,
},
["Die große Jagd"] = {
86992,
},
["Teleport Adarrah's Camel"] = {
86993,
},
["Cosmetic - Goblin Lightbulb"] = {
86994,
},
["Teleport Mule"] = {
86995,
},
["Donnelly Ping from Player"] = {
86996,
},
["Teleport Caravan"] = {
86997,
},
["Donnelly Ping from Player, Master"] = {
86998,
},
["Teleport Mack's Camel"] = {
86999,
},
["Teleport Samir's Camel"] = {
87001,
},
["Teleport Budd's Camel"] = {
87002,
},
["Dwarf Pushing a Wheelbarrow [Looks bad - don't use]"] = {
87005,
},
["Master Summon Skarf"] = {
87010,
},
["Beak Timer Aura"] = {
87011,
},
["Summon Skarf"] = {
87012,
},
["Epicus Shrink"] = {
87016,
},
["Summon Holographic Projector"] = {
87017,
87018,
87019,
87020,
},
["Kauterisiert"] = {
87024,
280583,
},
["Kabummturm"] = {
87027,
},
["Troggish Troubles: Summon Ruffian (Random)"] = {
87029,
},
["Troggish Troubles: Summon Goon (Random)"] = {
87031,
},
["Hacking the Gibson Visual"] = {
87032,
},
["Hacking the Gibson Animkit"] = {
87033,
},
["Elektrizitätsentladung"] = {
87034,
},
["Master Summon Pygmies"] = {
87035,
},
["Summon Pygmy 00"] = {
87036,
},
["Summon Pygmy 01"] = {
87037,
},
["Summon Pygmy 02"] = {
87039,
},
["Summon Pygmy 03"] = {
87040,
},
["Summon Pygmy 04"] = {
87041,
},
["Summon Pygmy 05"] = {
87042,
},
["Hacking the Gibson FX 01"] = {
87043,
},
["Summon Hyena 00"] = {
87044,
},
["Summon Hyena 01"] = {
87045,
},
["Summon Hyena 02"] = {
87046,
},
["Summon Hyena 03"] = {
87047,
},
["Hacking the Gibson FX 02"] = {
87048,
},
["Summon Hyena 04"] = {
87049,
},
["Summon Hyena 05"] = {
87050,
},
["Summon Hyena 06"] = {
87051,
},
["Hacking the Gibson FX 03"] = {
87052,
},
["Eissturm"] = {
87053,
87055,
87103,
87406,
87408,
87469,
87470,
87472,
88239,
91020,
159475,
190201,
190203,
190204,
301737,
301742,
376657,
376658,
376659,
393914,
393915,
393917,
397023,
1243575,
1243596,
1294028,
},
["Ritual unterbrechen: Zwergendistrikt"] = {
87054,
},
["Ritual unterbrechen: Kathedralenplatz"] = {
87056,
},
["Ritual unterbrechen: Der Park"] = {
87058,
},
["Cosmetic - Gift of the Water Spirit"] = {
87062,
},
["Periodic Water Visual"] = {
87063,
},
["Portal Backfire"] = {
87064,
},
["Cancel Hacking the Gibson Visual"] = {
87072,
},
["Troggish Troubles: KC1"] = {
87073,
},
["Troggish Troubles: KC2"] = {
87074,
},
["Troggish Troubles: KC3"] = {
87075,
},
["Troggish Troubles: KC4"] = {
87076,
},
["Summon Pygmy 06"] = {
87078,
},
["Summon Pygmy 07"] = {
87079,
},
["Summon Spiderling"] = {
87082,
},
["Spinnlinge beschwören"] = {
87084,
155215,
227307,
257498,
339540,
394918,
394920,
},
["Goblinisches Trike"] = {
87090,
},
["Goblinisches Turbotrike"] = {
87091,
},
["Fusionstempo"] = {
87094,
},
["Gefangen"] = {
87097,
134111,
181701,
225373,
239823,
251722,
253564,
259703,
269824,
271918,
272894,
273341,
283602,
285602,
287203,
287216,
287518,
289182,
299731,
300960,
305926,
307822,
316734,
316908,
329173,
330635,
332278,
334589,
340104,
346027,
346191,
356130,
360444,
364683,
365193,
370902,
372781,
372782,
383780,
383837,
383839,
383841,
383842,
383868,
384057,
387561,
398902,
405602,
413100,
429498,
444432,
444436,
445773,
453319,
453320,
453321,
453355,
473831,
1216466,
1225297,
1251414,
1260230,
1260243,
},
["Macht von Lordaeron"] = {
87104,
},
["Marshtide Knight - Kill Ogre Instantly"] = {
87105,
},
["Stonard Ogre - Kill Knight Instantly"] = {
87106,
},
["Fade to Black"] = {
87107,
88267,
88629,
89147,
89315,
89321,
90060,
90092,
91102,
93371,
93481,
93488,
93949,
94044,
94053,
94198,
94642,
95942,
97526,
97710,
98819,
98894,
99989,
100025,
100039,
100046,
100047,
100139,
102687,
102846,
102852,
104363,
104948,
104982,
105129,
105278,
111015,
114426,
125471,
130411,
154008,
165407,
167161,
171505,
177484,
},
["Teleport Camera 01"] = {
87108,
94096,
94279,
},
["Master Summon Scene"] = {
87109,
},
["Summon Beam Target Bunny 03"] = {
87110,
},
["Ping Camera 03"] = {
87111,
},
["Teleport Clone"] = {
87112,
91569,
97652,
},
["Ritual of Summoning - Summon Portal"] = {
87116,
},
["Summon Prince Nadun"] = {
87119,
89077,
},
["Summon Final Pygmy 00"] = {
87120,
},
["Summon Final Pygmy 01"] = {
87121,
},
["Holographic Projector Effect - Eredar"] = {
87122,
},
["Summon Neferset Guardian 00"] = {
87123,
},
["Summon Neferset Guardian 01"] = {
87124,
},
["Holographic Projector Effect - Strider"] = {
87125,
},
["Holographic Projector Effect - Shark"] = {
87126,
},
["Summon Warden"] = {
87127,
},
["Summon Samir FINAL"] = {
87128,
},
["Summon Adarrah FINAL"] = {
87129,
},
["Summon Mack FINAL"] = {
87130,
},
["Summon Budd FINAL"] = {
87131,
},
["Ping All Actors 02"] = {
87132,
},
["Master Ping All Actors 02"] = {
87133,
},
["Ancient Protectors: Guardian Freeze Aura"] = {
87134,
},
["Proklamation des Kriegshäuptlings vorlesen"] = {
87140,
},
["Ritual unterbrechen: Die Gasse"] = {
87144,
},
["Ritual unterbrechen: Tal der Ehre"] = {
87145,
},
["Ritual unterbrechen: Westliches Tor"] = {
87146,
},
["Ancient Protectors: Awaken"] = {
87147,
},
["Summon Orgrimmar Grunt"] = {
87148,
},
["Summon Tanzar FINAL"] = {
87150,
},
["Summon Harkor FINAL"] = {
87157,
},
["Ping All Actors 03"] = {
87165,
},
["Caravan Ready"] = {
87167,
},
["Nyxondra's Prison"] = {
87169,
},
["Der lange Arm des Gesetzes"] = {
87172,
87173,
205279,
205280,
},
["Enable Caravan Event"] = {
87181,
},
["Summon Bandit"] = {
87183,
},
["Player Summon Bandit Aura"] = {
87184,
},
["Return to Blam: Summon Whelp Corpse + Aura"] = {
87186,
},
["Return to Blam: Summon Wild Egg"] = {
87196,
},
["Return to Blam: Summon Nyxondra's Egg"] = {
87197,
},
["Return to Blam: Eye Visual"] = {
87199,
},
["Return to Blam: Summon Eye"] = {
87203,
},
["Sünde und Strafe"] = {
87204,
131556,
292485,
},
["Return to Blam: Corruption Visual"] = {
87206,
},
["Return to Blam: Summon Corruption 1"] = {
87207,
},
["Return to Blam: Summon Corruption 2"] = {
87208,
},
["Return to Blam: Summon Corruption 3"] = {
87209,
},
["I am a Wheelbarrow"] = {
87211,
},
["Nach links lehnen!"] = {
87217,
},
["Return to Blam: Summon Viable Egg"] = {
87218,
},
["Nach rechts lehnen!"] = {
87219,
},
["Twilight Power"] = {
87220,
},
["Feurige Entschlossenheit"] = {
87221,
425653,
},
["Hexerklinge werfen"] = {
87222,
},
["Wolfoiden beschwören"] = {
87223,
87224,
},
["Verderbnisschädel beschwören"] = {
87225,
},
["Overseer Idra'kess: Nespirah Abscess"] = {
87227,
},
["Feurige Barriere"] = {
87229,
87231,
95791,
},
["Copy Damage"] = {
87230,
180331,
},
["Beam Clash"] = {
87234,
},
["Generic Quest Invisibility 18"] = {
87237,
},
["Keine Kraft"] = {
87239,
123476,
},
["Arkaner Ausstoß"] = {
87249,
385958,
1214081,
1223859,
1227631,
1242071,
1242088,
1249133,
1283395,
},
["Building Fire"] = {
87252,
},
["Water of Life: Ribbon of Souls"] = {
87254,
},
["Water of Life: Loot FX + Ghost State"] = {
87256,
},
["Cancel Event"] = {
87258,
},
["Permanent Feign Death (Drowned Anim Kit)"] = {
87259,
153706,
167503,
195137,
231580,
},
["Aggro Bandit"] = {
87260,
87261,
},
["The Lost Vikings: Summon Eric"] = {
87262,
},
["The Lost Vikings: Summon Baelog"] = {
87263,
},
["The Lost Vikings: Summon Olaf"] = {
87264,
},
["Lost Vikings: Guardian Aura - Alliance"] = {
87265,
},
["The Hammer of Twilight: Hammer Visual State + Invis"] = {
87266,
},
["Has Water Bucket"] = {
87268,
87270,
},
["Player Water Bucket Check"] = {
87271,
},
["Give Player Water Bucket"] = {
87272,
},
["Olafs mächtiger Ruf"] = {
87274,
87283,
},
["Olafs Schildwall"] = {
87275,
87282,
},
["Baelogs Valhallaschuss"] = {
87276,
87281,
},
["Baelogs Kriegsschrei"] = {
87277,
87280,
87285,
},
["Erics Sturmangriff"] = {
87278,
},
["Eriks Taschentrank"] = {
87279,
87284,
},
["Stonard Attack - Skybox"] = {
87292,
},
["Für Bergung markiert"] = {
87293,
87296,
},
["Gasping for Breath"] = {
87294,
87295,
},
["Play Sound: Rock Loop"] = {
87297,
},
["Horn von Ramkahen"] = {
87298,
},
["Only Swimming/Surface Swimming Mounts Underwater"] = {
87300,
},
["Harrison Cast Sound Foot Seat"] = {
87301,
},
["Harrison Foot Seat Sound"] = {
87302,
},
["Harrison Cast Sound Calf Seat"] = {
87303,
},
["Harrison Calf Seat Sound"] = {
87304,
},
["Harrison Cast Sound Hand Seat"] = {
87306,
},
["Harrison Hand Seat Sound"] = {
87307,
},
["Harrison Cast Sound Shoulder Seat"] = {
87308,
},
["Harrison Arm Seat Sound"] = {
87311,
},
["Harrison Shoulder Seat Sound"] = {
87312,
},
["Harrison Head Seat Sound"] = {
87313,
},
["Harrison Cast Sound Head Seat"] = {
87314,
},
["[PH] Enchanted Lantern Passive"] = {
87315,
},
["Holographic Projector Periodic - Shark"] = {
87316,
},
["Holographic Projector Periodic - Eredar"] = {
87317,
},
["Holographic Projector Periodic - Strider"] = {
87318,
},
["Rock Fall Sound"] = {
87319,
},
["Rock Fall Timer"] = {
87320,
},
["Schleier aus schimmerndem Sand"] = {
87322,
},
["Pyrrhischer Fokus"] = {
87323,
},
["Harrison Rope Sound"] = {
87331,
},
["Force Player to Ride Goldrinn"] = {
87332,
},
["Harrison Cast Sound Calf Seat EXIT"] = {
87333,
},
["Harrison Calf Seat Exit Sound"] = {
87334,
},
["Harrison Long Swing Sound"] = {
87340,
},
["Blasrohr schießen"] = {
87341,
},
["Harrison Cast Sound Calf Seat EXIT 02"] = {
87343,
},
["Todesschwingchen"] = {
87344,
},
["Harrison Calf Seat ROPE Sound"] = {
87345,
},
["Statue Impact Sound 02"] = {
87348,
},
["Statue Impact Sound 03"] = {
87349,
},
["Statue Impact Sound 04"] = {
87350,
},
["[DND] Cloned Cultist - 02 - Summon"] = {
87353,
},
["Astralgestalt"] = {
87354,
114302,
208258,
236067,
296497,
},
["Skullcrusher the Mountain: Summon Skullcrusher the Mountain"] = {
87357,
},
["Skullcrusher the Mountain: Summon Cho'gall"] = {
87358,
},
["Stoß des Gruftenpirschers"] = {
87360,
},
["Skullcrusher the Mountain: Cast Mirror Image"] = {
87361,
},
["Skullcrusher the Mountain: Summon Mirror Image"] = {
87362,
},
["Skullcrusher the Mountain: Summon Camera Vehicle"] = {
87363,
},
["Disarm Bomb Bot"] = {
87365,
},
["Mechkontrollenscrambler"] = {
87368,
},
["Starting Emote"] = {
87371,
},
["Victory Emote"] = {
87372,
},
["Quest Invisibility 25"] = {
87375,
90510,
},
["I am a Twilight Cage"] = {
87380,
},
["Fluch des Grabes"] = {
87382,
},
["Wikingerhelm"] = {
87391,
},
["Sägeschnitt"] = {
87395,
128051,
131203,
143327,
143328,
145370,
145381,
155701,
277517,
277518,
1258207,
},
["Saphirblick"] = {
87396,
},
["Star Power"] = {
87397,
},
["Master Cast See Invis"] = {
87400,
},
["Invisibility Detection Quest 25"] = {
87401,
89323,
90511,
93947,
94259,
},
["Abenteureransturm"] = {
87402,
},
["Kollabierender Stern"] = {
87405,
136800,
227161,
227236,
306989,
307772,
307795,
311957,
311960,
311985,
312733,
350799,
353632,
353635,
1221150,
1221162,
1221167,
1221171,
1223174,
1223183,
1223186,
1223194,
1224785,
1226096,
1226098,
1227308,
1227349,
1227352,
1227429,
1227431,
1227432,
1227434,
1227460,
1227476,
1227702,
1233093,
1233098,
1233103,
1233104,
1233165,
1233175,
1244886,
1271343,
1319061,
1319066,
},
["Siphon Stars"] = {
87409,
},
["Summon Worgen Vandal 01"] = {
87411,
},
["Summon Worgen Vandal 02"] = {
87412,
},
["Summon Worgen Vandal 03"] = {
87413,
},
["Summon Worgen Vandal 04"] = {
87414,
},
["Summon Worgen Vandal 05"] = {
87415,
},
["Summon Worgen Vandal 06"] = {
87416,
},
["Invisibility Detection Quest 24"] = {
87418,
},
["Schattenflammenschlag"] = {
87420,
169020,
184724,
184725,
407290,
},
["Dash n' Kill"] = {
87421,
},
["Camera Dummmy Aura"] = {
87422,
},
["Camera to Big Beam"] = {
87423,
},
["RG: Summon Rhea"] = {
87433,
},
["RG: Summon Player Mirror Image"] = {
87434,
},
["RG: Summon Camera"] = {
87435,
},
["RG: Master Force Phase/Invis"] = {
87436,
},
["RG: Cancel Phase and Teleport"] = {
87437,
},
["RG: Mirror Image Aura"] = {
87439,
},
["RG: Script Effect Player Cast Mirror Image"] = {
87440,
},
["RG: Summon Deathwing"] = {
87442,
},
["Holz"] = {
87443,
261665,
269789,
282590,
291925,
},
["RG: Channel to Deathwing"] = {
87444,
},
["RG: Trigger to Deathwing"] = {
87445,
},
["RG: Channel to Player Mirror Image"] = {
87446,
},
["Skullcrusher the Mountain: Skullcrusher's Backhand"] = {
87448,
},
["RG: Summon Note"] = {
87456,
},
["RG: Hold Egg"] = {
87457,
},
["Deathwing FlySitGround"] = {
87458,
},
["RG: Summon Egg"] = {
87460,
},
["Cosmetic - Emote State: Fall"] = {
87462,
},
["Cosmetic - Stand Variation 2"] = {
87463,
},
["HOLY POWWAAAAA"] = {
87464,
},
["Stormwind Citizen: Update Interacitons"] = {
87473,
},
["Erdungsfeld"] = {
87474,
87514,
87725,
87726,
411914,
},
["Released Gryphon Ping"] = {
87475,
},
["Orgrimmar Citizen: Update Interacitons"] = {
87476,
},
["Bloody Mouth"] = {
87478,
},
["Periodic Player Search Trigger"] = {
87482,
},
["Periodic Player Search Effect"] = {
87483,
},
["Periodic Player Search Event"] = {
87484,
},
["Summon Goldrinn Hub Ysera"] = {
87486,
},
["Exodar Portal State"] = {
87488,
},
["Mullan Gryphon Credit"] = {
87513,
},
["Summon Tortolla Hub Ysera"] = {
87516,
},
["Grounding Field Visual Beams"] = {
87517,
},
["Prinzessins Schleife"] = {
87519,
},
["Summon Aviana Hub Ysera"] = {
87522,
},
["Extreme Unction"] = {
87524,
},
["Rise to the Light"] = {
87525,
},
["Remember the Light - Master Summon Trigger"] = {
87530,
},
["Remember the Light - Summon Anchorite Avuun"] = {
87534,
},
["Remember the Light - Summon Prophet Velen"] = {
87536,
},
["Remember the Light - Summon Magtoor"] = {
87538,
},
["Harrison Anim Replacement"] = {
87541,
},
["Shadow Volley Boss Emote"] = {
87542,
},
["Shadowstride"] = {
87543,
},
["Ein kalter Schauer"] = {
87569,
294293,
},
["Shadow's Orders Periodic Trigger"] = {
87576,
},
["Flame's Orders Periodic Trigger"] = {
87581,
},
["Aktivierungsgerät der Titanen erschaffen"] = {
87585,
},
["Ex-KEF: Summon Amakkar"] = {
87589,
},
["Ex-KEF: Summon Gargal"] = {
87590,
},
["Ex-KEF: Summon Jurrix"] = {
87591,
},
["Ex-KEF: Active Aura"] = {
87592,
},
["Jurrix' feurige Explosion"] = {
87593,
87612,
},
["Jurrix' Zeitschleife"] = {
87596,
87598,
87611,
},
["Shadowstride Reversecast"] = {
87600,
},
["Summon Shadowstride Bunny"] = {
87605,
},
["Gargals mächtiger Ruf"] = {
87606,
87614,
},
["Gargals Schildwall"] = {
87607,
87613,
},
["Amakkars Nierenhieb"] = {
87608,
},
["Amakkars Taschentrank"] = {
87609,
87610,
},
["Feuerball eines titanischen Wächters"] = {
87620,
},
["Sturmfront"] = {
87621,
87652,
87855,
87856,
87860,
88779,
88781,
91104,
91110,
91115,
91129,
95757,
},
["Wächter aktivieren"] = {
87623,
},
["Greifende Schatten"] = {
87624,
87629,
186350,
190482,
190736,
221208,
221217,
249465,
249466,
249467,
274245,
},
["Gripping Shadows Search Periodic"] = {
87625,
},
["[DNT] Cancel"] = {
87626,
367625,
368565,
372676,
375202,
398955,
399791,
406226,
406248,
407340,
416274,
416724,
417267,
417305,
417389,
417719,
417850,
419515,
419525,
421498,
421582,
421871,
422231,
423091,
423112,
423492,
429367,
429369,
430449,
434238,
434239,
434392,
434882,
434959,
434988,
435545,
437220,
444464,
445472,
455965,
455999,
456009,
456014,
456015,
456016,
456019,
456484,
456921,
463336,
1231193,
1231269,
1231791,
1239462,
1239465,
1239796,
1239921,
1240087,
1241607,
1241891,
1246646,
1266226,
1276886,
1279776,
1281346,
1282102,
1286030,
1286031,
1286032,
},
["Glückskeks"] = {
87628,
88019,
},
["Bloodlust State"] = {
87631,
},
["Erschütternde Explosion"] = {
87632,
87638,
212127,
273388,
336875,
367975,
400296,
1296247,
1297860,
1299947,
},
["Concussive Blast Search Periodic"] = {
87633,
},
["Remember the Light - Reapply Quest Invis"] = {
87639,
},
["Gebratenes Drachenfestmahl"] = {
87643,
87763,
88011,
},
["Meeresfrüchtefestmahl Magnifique"] = {
87644,
87806,
88036,
},
["Köder mit Federn"] = {
87646,
88017,
},
["Sternenfeuerespresso"] = {
87648,
88045,
},
["Zufrieden"] = {
87649,
1276012,
},
["Ex-KEF: Guardian Aura - Horde"] = {
87651,
},
["Zwielichtpanzer"] = {
87654,
},
["Zwielichtinfusion"] = {
87655,
95564,
},
["Heruntergekommene Ruine"] = {
87656,
},
["Brennender Adrenalinrausch"] = {
87657,
},
["Beinah tödlicher Sturz"] = {
87658,
},
["Tailgunner Initialize"] = {
87664,
},
["Notify Stalker of Presence"] = {
87674,
},
["Summon Burly Sea Trooper"] = {
87675,
},
["Weitreichender Angriff"] = {
87680,
88102,
88105,
119775,
144774,
290437,
},
["Summon Unconscious Trooper"] = {
87681,
},
["Summon Bomber"] = {
87682,
},
["Vergeltung des Drachen"] = {
87683,
},
["Skullcrusher the Mountain: Lightning Storm Cloud"] = {
87685,
},
["Reverse Cast Generic Invisible Beam"] = {
87687,
},
["Phase Player"] = {
87688,
88111,
130750,
},
["Harrison Ping Plane"] = {
87695,
},
["Clone Ping Plane"] = {
87696,
},
["Reverse Cast Ride S2 (Current Target)"] = {
87700,
},
["Biker Helmet"] = {
87703,
},
["Brawler Explosion"] = {
87705,
},
["Brawler Parts 00"] = {
87706,
},
["Brawler Parts 01"] = {
87708,
},
["Brawler Parts 02"] = {
87711,
},
["Nach Itharius teleportieren"] = {
87712,
},
["[DND] Summon Mossflayer Abducter"] = {
87714,
87715,
95995,
},
["Sturmtotem"] = {
87720,
},
["Beam A"] = {
87721,
},
["Beam B"] = {
87722,
},
["Beam C"] = {
87723,
},
["Prism Beams"] = {
87724,
},
["Summon Officer"] = {
87730,
},
["Summon Sea Troops"] = {
87731,
},
["Transform Player"] = {
87734,
},
["TDDC 2: Summon Lucien"] = {
87737,
},
["Summon Trooper 01"] = {
87738,
},
["Helgrum - Master Summon Trigger"] = {
87739,
},
["TDDC 2: Lucien Transform 1"] = {
87741,
},
["Welt schrumpfen"] = {
87743,
},
["Summon Trooper 02"] = {
87744,
},
["Walk (Anim Replacement)"] = {
87745,
361671,
},
["Put It On: Camera Channel"] = {
87746,
},
["Launch Meteor"] = {
87747,
},
["TDDC 2: Lucien Transform 2"] = {
87748,
},
["Put It On: Summon Quartermaster Rallings"] = {
87752,
},
["Lohende Eruption"] = {
87753,
87754,
87755,
89547,
244912,
375059,
375061,
},
["Throne of the Tides Discovery"] = {
87758,
},
["Put It On: Summon Darkbreak Guard"] = {
87760,
},
["Cloud Visual"] = {
87769,
},
["Sicherer Stoß"] = {
87771,
103693,
},
["Diamant Ping 006"] = {
87773,
},
["Diamant Ping 006, Master"] = {
87774,
},
["Diamant Ping 007"] = {
87775,
},
["Diamant Ping 007, Master"] = {
87776,
},
["Wolke durchstöbern"] = {
87777,
},
["Verzweifeltes Tempo"] = {
87780,
},
["Summon Turret"] = {
87781,
},
["Ride Vehicle Seat 3 - JSB"] = {
87782,
},
["TDDC 2: Ride Vehicle - Seat 8"] = {
87783,
},
["See Quest Invis 1 - Vehicle"] = {
87785,
},
["TDDC 2: Lucien Boss Whisper 08"] = {
87786,
},
["Put It On: Summon Taley"] = {
87787,
},
["TDDC 2: Sunny Weather Effect"] = {
87788,
},
["Put It On: Summon Innkeeper Nerius"] = {
87789,
},
["TDDC 2: Summon the Sun"] = {
87790,
},
["Put It On: Summon Cavern Grunt"] = {
87792,
},
["Cancel Transform"] = {
87797,
},
["Reverse Cast Ride Tailgun"] = {
87798,
},
["TDDC 2: Lucien Boss Whisper 09"] = {
87799,
},
["TDDC 2: Lucien Boss Whisper 10"] = {
87800,
},
["TDDC 2: Summon Cowardly Deathwing"] = {
87802,
},
["Spider Egg Aura"] = {
87803,
},
["TDDC 2: Helm Visual"] = {
87808,
},
["TDDC 2: Lucien Boss Whisper 11"] = {
87809,
},
["TDDC 2: Lucien Boss Whisper 12"] = {
87810,
},
["TDDC 2: Eject Passenger 8"] = {
87811,
},
["TDDC 2: Force Summon Cowardly Deathwing"] = {
87814,
},
["Free Wil'hai: Tentacle Horror - Base Effect"] = {
87815,
},
["Lens of the Sun - Completion Effect"] = {
87817,
},
["TDDC 2: Deathwing Falling Effect"] = {
87818,
},
["Ignition Completion Spell"] = {
87819,
},
["Script See invis 10"] = {
87821,
},
["TDDC 3: Summon Attractive Night Elf"] = {
87823,
},
["TDDC 3: Summon Attractive Human"] = {
87824,
},
["TDDC 3: Summon Attractive Orc"] = {
87825,
},
["TDDC 3: Summon Attractive Blood Elf"] = {
87826,
},
["TDDC 3: Ride Vehicle - Seat 5 (BE)"] = {
87830,
},
["Unsichtbarkeitsgeschwindigkeit"] = {
87833,
},
["Wilde Hatz"] = {
87840,
94098,
223350,
262421,
},
["TDDC 3: Ride Vehicle - Seat 5 (NE)"] = {
87847,
},
["TDDC 3: Ride Vehicle - Seat 5 (Human)"] = {
87848,
},
["TDDC 3: Ride Vehicle - Seat 5 (Orc)"] = {
87849,
},
["TDDC 3: Fly"] = {
87853,
},
["TDDC 3: Summon Theldurin"] = {
87857,
},
["TDDC 3: Summon Lucien"] = {
87858,
},
["Flammenfäuste"] = {
87859,
87874,
87896,
87897,
},
["Frostfäuste"] = {
87861,
87899,
87900,
87901,
},
["Death State Visual"] = {
87862,
},
["Das Ei essen"] = {
87863,
},
["See Quest Invis 21"] = {
87868,
89950,
90742,
99355,
107028,
129240,
152492,
152494,
},
["See Quest Invis 22"] = {
87869,
89951,
94525,
97995,
107032,
129241,
},
["Orkanwind"] = {
87870,
422997,
422998,
422999,
423001,
},
["Generic Quest Invisibility 21"] = {
87871,
},
["Generic Quest Invisibility 22"] = {
87872,
},
["Heftiger Orkansturm"] = {
87875,
87880,
},
["TDDC 3: Martek Boss Whisper 04a"] = {
87876,
},
["TDDC 3: Martek Boss Whisper 04b"] = {
87877,
},
["TDDC 3: Martek Boss Whisper 04c"] = {
87878,
},
["TDDC 3: Martek Boss Whisper 04d"] = {
87879,
},
["TDDC 3: Martek Boss Whisper 05"] = {
87881,
},
["TDDC 3: Martek Boss Whisper 06"] = {
87882,
},
["TDDC 3: Martek Boss Whisper 07"] = {
87883,
},
["TDDC 3: Martek Boss Whisper 08"] = {
87885,
},
["TDDC 3: Martek Boss Whisper 09a"] = {
87886,
},
["TDDC 3: Martek Boss Whisper 09b"] = {
87888,
},
["TDDC 3: Martek Boss Whisper 09c"] = {
87889,
},
["TDDC 3: Martek Boss Whisper 09d"] = {
87890,
},
["TDDC 3: Martek Boss Whisper 10"] = {
87892,
},
["TDDC 3: Martek Boss Whisper 11"] = {
87893,
},
["TDDC 3: Martek Boss Whisper 12"] = {
87894,
},
["TDDC 3: Martek Boss Whisper 13"] = {
87895,
},
["Schmelzexplosion"] = {
87898,
382565,
390908,
408478,
408483,
},
["Vulkanischer Zorn"] = {
87903,
87910,
},
["Sturmling"] = {
87905,
87906,
87907,
87908,
87913,
87914,
87919,
88272,
},
["TDDC 3: Martek Boss Whisper Empty"] = {
87911,
},
["TDDC 3: Punch Deathwing"] = {
87912,
},
["Goblinbarbecuefestmahl"] = {
87915,
87916,
},
["Haut versteinern"] = {
87917,
},
["Ambassador Kill Credit"] = {
87924,
},
["Tremors"] = {
87932,
},
["Luftnova"] = {
87933,
},
["Gentleman Kill Credit"] = {
87936,
},
["Artist Kill Credit"] = {
87938,
},
["Starlet Kill Credit"] = {
87939,
},
["Cancel Whirly-wind Guardian Aura"] = {
87940,
},
["Lorvarius' Whirly-wind, Summoned Red"] = {
87941,
},
["Inform Controller of Jump"] = {
87942,
},
["Teleport: Temple Completion"] = {
87943,
},
["Temple Finale Phase Timer"] = {
87944,
},
["Light Show"] = {
87949,
},
["Mr. Goldmine's Wild Ride: Mine Cart Visual"] = {
87955,
},
["Raketenritt ins Ödland"] = {
87956,
142902,
},
["Create Desert Fox"] = {
87960,
},
["Create Desert Fox Cover"] = {
87961,
},
["See Desert Fox Sparkles"] = {
87962,
},
["Create Fox"] = {
87963,
},
["Desert Fox Interact"] = {
87964,
},
["Brutfütterung"] = {
87966,
},
["Activation Beam"] = {
87968,
},
["Release Beam"] = {
87970,
87979,
87980,
},
["Fashionism Interact"] = {
87974,
},
["Create Uniform Cover"] = {
87975,
},
["Krabblerei"] = {
87978,
434558,
},
["See Trooper Sparkles"] = {
87981,
},
["Creeper Juice"] = {
87982,
},
["Dead Trooper Transform 01"] = {
87983,
},
["Dead Trooper Transform 02"] = {
87984,
},
["Dead Trooper Transform 03"] = {
87986,
},
["Dead Trooper Transform 04"] = {
87987,
},
["Crate State"] = {
87992,
},
["LPBK abfeuern"] = {
87996,
},
["Gebackener Barsch"] = {
88003,
},
["Basiliskenleberwurst"] = {
88004,
},
["Krokilisk in Biersauce"] = {
88005,
},
["Schwarzgebratene Überraschung"] = {
88006,
},
["Silberschnapps Schwimmtonikum"] = {
88008,
88026,
88416,
},
["Gebratene Bergforelle"] = {
88012,
},
["Schokoladenkeks"] = {
88013,
},
["Krokiliskengratin"] = {
88014,
},
["Dunkelbräu Lagerbier"] = {
88015,
},
["Köstlicher Weisenfischschwanz"] = {
88016,
},
["Backfisch"] = {
88018,
},
["Gegrillter Drache"] = {
88020,
},
["Herzhafte Meeresfrüchtesuppe"] = {
88021,
},
["Hochlandschnaps"] = {
88022,
},
["Goldenes Tuch"] = {
88023,
},
["Lavaschuppenfilet"] = {
88024,
},
["Lavaschuppenminestrone"] = {
88025,
},
["Leicht angebratener Lauerer"] = {
88028,
},
["Lauererlunch"] = {
88030,
},
["Matschflosser in Pilzsauce"] = {
88031,
},
["Gebeizter Guppy"] = {
88033,
},
["Schwarzbauchsushi"] = {
88034,
},
["Gesalzenes Auge"] = {
88035,
},
["Gewürzte Krabbe"] = {
88037,
},
["Gestohlener Silberschnappirinha"] = {
88038,
},
["Abgetrennter Weisenfischkopf"] = {
88039,
},
["Amethystrückstände"] = {
88041,
88049,
},
["Aal am Spieß"] = {
88042,
},
["Südinseleistee"] = {
88044,
},
["Zart gekochte Schildkröte"] = {
88046,
},
["Weißfinnengumbo"] = {
88047,
},
["Statische Detonation"] = {
88048,
},
["Statische Absorption"] = {
88050,
},
["Attack Me Ping"] = {
88051,
},
["Attack Me Aura"] = {
88052,
116459,
},
["Erhabener Großmeisterkoch"] = {
88054,
},
["Aufziehende Winde"] = {
88057,
88058,
},
["Mantaure"] = {
88059,
88062,
88069,
88070,
},
["Orkanschlag"] = {
88060,
88061,
286973,
306289,
307041,
307047,
310205,
323777,
444957,
1259804,
},
["Elementar mit Macht erfüllen"] = {
88065,
372665,
408678,
409188,
425867,
},
["Create Uniform"] = {
88068,
},
["Arcane Fire Beam"] = {
88072,
},
["Summon Possessed Mullan Gryphon"] = {
88083,
},
["Arcane Frost Beam"] = {
88093,
},
["Bomben los"] = {
88094,
102209,
102210,
102211,
133329,
153802,
153805,
155913,
155917,
287277,
287281,
472627,
472628,
472629,
1231792,
},
["Junges der Holzschlundfeste tragen"] = {
88095,
},
["Miss Me Aura"] = {
88103,
},
["Miss Me Ping"] = {
88104,
},
["Zwielichtblitzschlag"] = {
88106,
88209,
88255,
},
["Gobbles Initialize"] = {
88107,
},
["Summon Schnottz 00"] = {
88108,
},
["Summon Ve'vah"] = {
88109,
},
["Firebeard's Attack Flight Aura"] = {
88110,
},
["See Invis Q1"] = {
88112,
},
["Creator Summon Gobbles"] = {
88116,
},
["Summon Gobbles"] = {
88117,
},
["Fire LPAC at Gobbles"] = {
88118,
},
["Gobbles Ping"] = {
88119,
},
["Schnottz Ping"] = {
88121,
},
["Forgotten Hill - Force Cast"] = {
88122,
},
["Static Charge Boss Emote"] = {
88125,
},
["Clean-up Ping"] = {
88128,
96450,
96451,
},
["Wirbelnde Klingen"] = {
88133,
88136,
90396,
90397,
90960,
90962,
105855,
105856,
105857,
127393,
127693,
127694,
168981,
168982,
168983,
168984,
209378,
273910,
273911,
273916,
273922,
313160,
313631,
327270,
327296,
327336,
343692,
343698,
417430,
417511,
417512,
417513,
417514,
417516,
417517,
417540,
461817,
461819,
1275176,
},
["Teleport to Cutscene"] = {
88139,
91616,
},
["Blossom Targetting"] = {
88140,
},
["Clean-up"] = {
88143,
},
["Zwielichtessenz"] = {
88146,
89284,
89288,
},
["Forgotten Hills Summons"] = {
88149,
},
["Spider Bite"] = {
88151,
},
["Summon Lunk"] = {
88152,
88166,
88212,
88291,
88292,
88450,
},
["Bauchgift"] = {
88154,
},
["Firebeard's Attack Objective Check"] = {
88156,
},
["Firebeard's Attack Boss Elibility Ping"] = {
88158,
},
["Fire Blossom Visual"] = {
88164,
},
["Frost Blossom Visual"] = {
88165,
},
["Searing Gorge Guardian Aura"] = {
88167,
},
["Frostblüte"] = {
88169,
88177,
},
["Faction Override -> Horde"] = {
88172,
},
["Faction Override -> Alliance"] = {
88174,
},
["Ersticken"] = {
88175,
93422,
93423,
93424,
108194,
126872,
147853,
180424,
180425,
180445,
180446,
193850,
221562,
222183,
285266,
370610,
400226,
410814,
428168,
452733,
457934,
457937,
457959,
457975,
1250129,
1250130,
1250131,
1250132,
1250133,
1303257,
},
["Stasisschlag"] = {
88178,
},
["Teleport from Cutscene"] = {
88179,
89484,
93065,
},
["Steinerner Greif"] = {
88180,
},
["Silberhalsring"] = {
88181,
},
["Lethargisches Gift"] = {
88182,
88184,
273124,
440162,
},
["Nebelform"] = {
88186,
},
["Elektrostatische Quelle"] = {
88189,
88207,
88211,
},
["Static Flux Detonation"] = {
88190,
88208,
},
["Brutale Angriffe"] = {
88192,
199556,
199557,
},
["Eisiger Stoß"] = {
88194,
191982,
191988,
191990,
285173,
285177,
285179,
285181,
285184,
336046,
336047,
336148,
336149,
336282,
336313,
352378,
352379,
352380,
352381,
356249,
},
["Captured"] = {
88200,
},
["Brunnen der Heilung"] = {
88201,
411910,
411911,
},
["Arkan erfüllte Fäuse"] = {
88204,
},
["Gebüschversteck"] = {
88205,
},
["Plant Cover Periodic"] = {
88206,
},
["Uniform"] = {
88210,
},
["Static Flux Reversecast"] = {
88216,
},
["Brennendes Zwielicht"] = {
88218,
88219,
},
["Summon Image of Archduke Calcinder"] = {
88220,
},
["Calcinder Fire Visual"] = {
88221,
},
["Static Flux Boss Emote"] = {
88222,
},
["Wild Mine Cart Ride: Mine Cart Visual"] = {
88223,
},
["Make Yourself Useful - Uniform 01"] = {
88225,
},
["Purpurrote Flammen"] = {
88226,
88231,
88232,
88233,
},
["Aufgemöbelte Elitesoldatenuniform"] = {
88236,
},
["Carrying the Eye of Twilight"] = {
88237,
},
["Ping Slacker"] = {
88240,
},
["Den Wind rufen"] = {
88244,
88276,
88772,
},
["Boss Landing Ping"] = {
88245,
},
["Boss Landing Rider Ping"] = {
88246,
},
["Ankunft des Windschreckens"] = {
88247,
},
["Windschrecken"] = {
88248,
},
["Force Cast Ping Slacker"] = {
88249,
},
["Cho'gall Glares"] = {
88252,
},
["Honig stehlen"] = {
88254,
},
["Nachtdrachengeschicklichkeit"] = {
88257,
},
["Summon Possessed Firebeard Gryphon"] = {
88258,
},
["Zwielichttripetrizin erschaffen"] = {
88259,
},
["Voodoopuppe der Zandalari"] = {
88262,
},
["Summon Bomb"] = {
88265,
},
["Throw Bomb Targetting"] = {
88268,
},
["Water Bucket Quest Aura"] = {
88269,
},
["Ride Oaf"] = {
88277,
},
["Force Player to Ride Oaf"] = {
88278,
},
["Mit dem Wind"] = {
88282,
},
["Cosmetic - Chains (Base -> Right Hand, Thinner)"] = {
88283,
},
["Cosmetic - Chains (Base -> Left Hand, Thinner)"] = {
88284,
},
["Gegen den Wind"] = {
88286,
182308,
191771,
191772,
413319,
},
["Oaf Grab Targetting"] = {
88289,
},
["Säureregen"] = {
88290,
88301,
91216,
1291454,
1291462,
1291469,
1291470,
1291476,
1292766,
1300504,
1300505,
1300506,
1300507,
1300511,
1300513,
},
["Cancel Water Bucket Quest Aura"] = {
88293,
},
["Gauntlent Started Event 01"] = {
88294,
},
["Destroy Meara's Roses"] = {
88297,
},
["Destroy Aprika's Doll"] = {
88298,
},
["Destroy Parlan's Hammer"] = {
88299,
},
["Trampel zerquetscht"] = {
88300,
},
["Gauntlent Started Event 02"] = {
88302,
},
["Summon Warlock Guide"] = {
88303,
},
["Gildentruhe"] = {
88304,
88306,
},
["Cranky Little Dwarfs: Suffocating"] = {
88305,
},
["Twister Aura"] = {
88313,
128463,
132669,
},
["Arming Visual Yellow"] = {
88315,
},
["Arming Visual Orange"] = {
88316,
},
["Arming Visual Red"] = {
88317,
},
["Mirror Item Level"] = {
88318,
},
["Sticky Bomb Armed State"] = {
88319,
},
["Beute halten"] = {
88320,
117990,
267263,
},
["Wieder im Spiel"] = {
88323,
},
["Summon Warrior Guide"] = {
88326,
},
["Summon Rogue Guide"] = {
88328,
},
["Sticky Bomb Periodic Trigger"] = {
88329,
},
["Verzauberter Wichtelsack"] = {
88330,
88354,
},
["Vulkansteindrache"] = {
88331,
},
["Gar'gols Oger freundlich gestimmt"] = {
88334,
},
["Drache des Ostwinds"] = {
88335,
},
["Portal Effect: Tol Barad - Fail - Too Low Level"] = {
88336,
},
["Helix Ride"] = {
88337,
},
["Portal Effect: Tol Barad"] = {
88339,
88341,
},
["Summon Mage Guide"] = {
88340,
},
["Teleport: Tol Barad"] = {
88342,
88344,
89597,
89598,
218595,
},
["Loot"] = {
88343,
},
["Portal: Tol Barad"] = {
88345,
88346,
121860,
121861,
333312,
},
["Summon Priest Guide"] = {
88347,
},
["Offline"] = {
88348,
91732,
},
["Ride Face Targetting"] = {
88349,
},
["Helix Ride Face Timer Aura"] = {
88351,
},
["Force Cast Eject Passenger 1"] = {
88353,
},
["Master Ping Ve'vah 01"] = {
88355,
},
["Summon Bodyguard"] = {
88356,
},
["Ping Ve'vah"] = {
88358,
},
["Trägt Holz"] = {
88361,
129651,
130846,
131791,
167958,
172044,
262422,
317350,
1232536,
},
["Master Ping Ve'vah 02"] = {
88364,
},
["Ping Ve'vah 02"] = {
88365,
},
["Teufelsblocker"] = {
88366,
},
["Dämonische Abstoßung"] = {
88367,
},
["Duel Aura Check"] = {
88368,
192124,
},
["Hold Thrown"] = {
88373,
},
["Attack Thrown"] = {
88374,
},
["Tödlichkeitsanalysator"] = {
88375,
},
["Gob Squad Master Summon"] = {
88409,
},
["See Garona in Bloodgulch"] = {
88413,
},
["See Eye in Bloodgulch"] = {
88414,
},
["See Eye in Black Sunder"] = {
88415,
105968,
},
["Create Silversnap Swim Tonic"] = {
88417,
},
["Ofenflasche füllen"] = {
88418,
},
["Baumstammschlag"] = {
88421,
220955,
},
["Heilung der Natur"] = {
88423,
173406,
311698,
426186,
},
["Bienen! BIENEN!"] = {
88425,
},
["Splash Bees"] = {
88426,
},
["Summon Nespirah Fluid"] = {
88429,
},
["Immunreaktion"] = {
88431,
},
["Magnetisierter Schrottsammler"] = {
88434,
},
["Verschoben"] = {
88438,
},
["Summon Bound Groundshaker"] = {
88439,
},
["Scraps"] = {
88440,
88441,
88442,
},
["Scrap Master Summon"] = {
88443,
},
["Dämonische Wiedergeburt"] = {
88448,
88461,
193897,
},
["Ködern"] = {
88449,
123799,
355131,
355181,
389153,
394239,
},
["Lunk's Infectious Dance"] = {
88451,
88586,
},
["SchrEIS-Kryokanone"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Location Marker (Green)"] = {
88455,
95474,
},
["Summon Guild Cauldron - Horde"] = {
88456,
},
["Summon Dancer 1"] = {
88457,
},
["Location Marker (Yellow)"] = {
88458,
},
["Summon Dancer 2"] = {
88459,
},
["Summon Dancer 3"] = {
88460,
},
["Summon Baited Black Drake"] = {
88463,
},
["Phasenleine"] = {
88465,
},
["Imp Explosion"] = {
88468,
},
["Summon Phaseleashed Imp"] = {
88471,
},
["Questgeber"] = {
88476,
244542,
},
["Cancel Questgiver"] = {
88477,
88574,
},
["We All Scream for Ice Cream... and then Die!: Hook Dead Employee"] = {
88478,
},
["We All Scream for Ice Cream... and then Die!: Tow Hook"] = {
88479,
},
["Down in the Deeps: Speedbarge Diving Helm - Underwater Secondary"] = {
88480,
},
["Twilight's Hammer Wagon, 4 Wheel Covered"] = {
88483,
},
["Twilight's Hammer Wagon, 4 Wheel"] = {
88485,
},
["Twilight's Hammer Wagon, 2 Wheel"] = {
88486,
},
["Summon Ramkahen Traitor 01"] = {
88487,
},
["Summon Ramkahen Traitor 02"] = {
88488,
},
["Summon High Prophet"] = {
88489,
},
["Schnitterstoß"] = {
88490,
91723,
},
["Dragonmaw Straggler Attack Ping"] = {
88494,
},
["Ernten"] = {
88495,
88497,
88501,
275196,
275197,
278063,
328994,
332866,
334828,
334855,
334857,
364319,
377514,
426537,
434412,
474631,
1220859,
1223815,
1223830,
1223832,
1223838,
1223839,
1223840,
1223870,
1225823,
1226019,
1226731,
1228053,
1228055,
1228056,
1242586,
1242671,
1242673,
1242679,
1242680,
1261679,
1295749,
1299380,
1301136,
1301137,
1301138,
1301139,
1301140,
1308936,
1311839,
1311840,
1311841,
},
["Summon Brotherhood Flying Machine"] = {
88498,
},
["Dragonmaw Straggler Mercy Ping"] = {
88499,
},
["Holding Lance Test Aura"] = {
88500,
},
["Summon Cauldron Defender"] = {
88502,
},
["Knockback (hw)"] = {
88504,
},
["Lost City Intro"] = {
88505,
},
["Summon Dragonmaw Weapon"] = {
88506,
},
["Erntebereit"] = {
88508,
},
["Terrifying Rainbow"] = {
88509,
89620,
},
["Summon Lost City Intro Betrayal Camera"] = {
88510,
},
["Forcecast Uldum Intro Betrayal Master"] = {
88513,
},
["Hittin' Ya Proc Effect"] = {
88519,
},
["Hittin' Ya Proc Trigger"] = {
88520,
},
["Erntefeger"] = {
88521,
},
["Sicherheitsbeschränkungen deaktiviert"] = {
88522,
},
["Summon Ramkahen Traitor 03"] = {
88523,
},
["Flüssige Flamme"] = {
88524,
},
["Forcecast Summon Lost City Intro Betrayal Camera"] = {
88525,
},
["Rettet den Wyverling"] = {
88527,
},
["Twilight Sermon Screen Effect"] = {
88528,
},
["Free the Pridelings: Summon Highperch Prideling"] = {
88532,
},
["Yetimussprung"] = {
88533,
},
["Yetimuskracher"] = {
88535,
},
["Heavy Hands"] = {
88537,
},
["Summon Skeletal Steed"] = {
88542,
},
["Ride Skeletal Steed"] = {
88543,
},
["From Whence He Came: Banish Effect"] = {
88545,
},
["Geweihter Tripetrizin"] = {
88547,
},
["Subduer Rope"] = {
88548,
},
["From Whence He Came: Summon Banish Visual"] = {
88549,
},
["Red Dragon Strafe Cosmetic Aura"] = {
88550,
},
["Generic Camera Channel - LAB"] = {
88552,
107340,
107341,
},
["Truhe der Zwielichtkarawane öffnen"] = {
88553,
},
["Free the Pridelings: Loot FX"] = {
88554,
},
["We All Scream for Ice Cream... and then Die!: Loot FX"] = {
88556,
},
["Summon Dumass"] = {
88559,
88564,
},
["Summon Orkus"] = {
88560,
88575,
89983,
90000,
90132,
90205,
},
["Lost City - Transform Channel"] = {
88561,
},
["Summon Johnny Awesome"] = {
88562,
},
["Summon High Executor Darthalia"] = {
88563,
},
["Betrayal Dummy"] = {
88565,
},
["Free the Pridelings: Prideling Diving Helm Visual"] = {
88567,
},
["Trigger to Dumass"] = {
88571,
},
["Summon Johnny"] = {
88576,
89296,
},
["Trigger to Orkus"] = {
88577,
},
["Trigger to Johnny"] = {
88581,
},
["Klingenherz"] = {
88590,
},
["The Twilight Skymaster: Summon Heartrazor 1b"] = {
88591,
},
["The Twilight Skymaster: Summon Heartrazor 2b"] = {
88592,
},
["The Twilight Skymaster: Cower Anim Kit"] = {
88598,
},
["The Twilight Skymaster: Summon Richtofen's Wind Rider"] = {
88601,
},
["The Twilight Skymaster: Richtofen's Hover"] = {
88602,
},
["I am a Firelands Egg"] = {
88604,
},
["Mounting a Guardian"] = {
88606,
},
["Floating Death"] = {
88613,
},
["Vehicle Camera Channel - Camera 3"] = {
88621,
},
["Vehicle Camera Channel - Camera 4"] = {
88623,
},
["The Twilight Skymaster: Summon Aerie Gunner Wind Rider"] = {
88624,
},
["Segenswort: Züchtigung"] = {
88625,
200196,
200200,
290110,
},
["Kanone des Barons - Sicheres Fallen"] = {
88632,
},
["Summon Baron's Cannon Bunny (Ship to Shore)"] = {
88633,
},
["Statue"] = {
88636,
88637,
88638,
88639,
88640,
88641,
88642,
88643,
88644,
200924,
203862,
210319,
211130,
309993,
310594,
},
["Operation: Stir the Cauldron: Plane Boss Whisper"] = {
88645,
},
["Heu verbrennen"] = {
88646,
},
["Remember the Light - Drop Player from Invis"] = {
88647,
},
["Sit Throne"] = {
88648,
},
["Big Gate Explosion"] = {
88649,
},
["Zielsuchende Luftabwehrrakete"] = {
88650,
},
["Dragonmaw Gate Invis Switch/Credit"] = {
88652,
},
["Summon Turret SCRIPT"] = {
88659,
88892,
},
["Zamaels Gebet"] = {
88663,
},
["Ruumbos alberner Tanz"] = {
88665,
},
["Narkrall's Dragon Beam"] = {
88681,
},
["Phase Feedback"] = {
88692,
},
["Glorious Harvest Dummy"] = {
88694,
},
["Create Creeper Egg"] = {
88695,
},
["Schlitzer von Tichondrius"] = {
88697,
},
["Machine Gun Impact"] = {
88698,
93479,
},
["Rote Flasche trinken"] = {
88699,
},
["Blaue Flasche trinken"] = {
88700,
},
["See Narkrall in Bloodgulch"] = {
88701,
},
["See Zaela in Bloodgulch"] = {
88702,
},
["Master Summon Fighter Planes 00"] = {
88705,
},
["Summon Schnottz Fighter Plane 00"] = {
88706,
},
["Summon Highbank Sniper"] = {
88707,
},
["Summon Highbank Demolitionist"] = {
88708,
},
["Summon Highbank Lieutenant"] = {
88709,
},
["Summon Highbank Medic"] = {
88710,
},
["Summon Highbank Marine"] = {
88711,
},
["Alliance Squad Master Summon"] = {
88712,
},
["Crying Violet Attunement"] = {
88713,
},
["Tarngrün"] = {
88715,
88728,
},
["Herbalism Transform Extra Effect"] = {
88717,
},
["Phosphorsteindrache"] = {
88718,
},
["Slime State"] = {
88729,
},
["Patch Action Record Switch"] = {
88730,
},
["Durst nach Blut"] = {
88736,
88737,
104753,
104754,
220533,
266107,
266108,
266109,
266124,
1295741,
1295743,
},
["Break Them Out: Summon Twilight Jailer"] = {
88738,
},
["Drache des Westwinds"] = {
88741,
},
["Drache des Nordwinds"] = {
88742,
},
["Drache des Südwinds"] = {
88744,
},
["Vitriolsteindrache"] = {
88746,
},
["Wildpilz"] = {
88747,
88751,
324846,
361724,
392996,
},
["Braunes Reitkamel"] = {
88748,
},
["Hellbraunes Reitkamel"] = {
88749,
},
["Graues Reitkamel"] = {
88750,
},
["Nebel"] = {
88755,
88768,
88783,
106100,
126429,
126430,
126435,
137086,
165644,
179354,
180699,
261776,
284088,
316246,
336237,
1230358,
},
["Cosmetic - Twilight Fire Channel"] = {
88757,
},
["See Torth Attack Bloodgulch"] = {
88758,
},
["Cancel Creeper Ride Aura"] = {
88759,
},
["Eingesponnen!"] = {
88760,
431014,
},
["Torths Flammenatem"] = {
88761,
},
["Hungriger Minenkrabbler"] = {
88762,
},
["Specimen Collected"] = {
88769,
},
["Winna Slime Room State"] = {
88770,
},
["Zwielichtfeuerbrand"] = {
88771,
95390,
},
["Winna's Slime Drips"] = {
88774,
},
["Zum Vortexgipfel teleportieren"] = {
88775,
88776,
},
["Lieutenant: Rifle Ready"] = {
88777,
},
["Lieutenant: Rifle Unready"] = {
88778,
},
["Dämonenkette"] = {
88780,
182690,
182765,
201237,
201242,
201266,
226150,
226174,
226183,
226198,
226200,
},
["Schnelle Behandlung"] = {
88788,
88789,
},
["In Chains"] = {
88791,
88795,
94956,
},
["Gefangener Mensch aus dem Hügelland"] = {
88793,
88799,
88800,
88801,
88802,
88803,
88807,
},
["Bollwerksverkleidung"] = {
88796,
},
["See Zaela in Gullet"] = {
88798,
},
["Gefangener Mensch des Hügellands"] = {
88804,
88805,
},
["Behind You!: Bulwark Disguise 02"] = {
88806,
},
["Grim Batol Completion Credit"] = {
88808,
},
["CSA Area Trigger Dummy Timer Aura"] = {
88811,
92571,
100340,
151266,
},
["Ermordung"] = {
88812,
},
["Geheiligter Boden"] = {
88814,
152951,
154171,
154526,
155646,
171496,
174184,
174212,
178266,
196429,
216861,
216868,
236198,
},
["Trigger Action"] = {
88815,
88816,
},
["Geräuschbalken"] = {
88824,
89683,
},
["Sound Bar Increase"] = {
88827,
},
["Summon Vermillion Skyscreamer Vehicle"] = {
88829,
},
["Vermillion Skyscreamer Flight Aura"] = {
88830,
},
["Summon Vapor"] = {
88831,
},
["Cancel Vermillion Skyscreamer Flight Aura"] = {
88832,
},
["Summon Vapor Targeting"] = {
88833,
},
["Sound Bar Decrease"] = {
88834,
},
["Wind Bosses All Dead"] = {
88835,
},
["An die Kehle gehen"] = {
88836,
104750,
144531,
144535,
144546,
150612,
150613,
150614,
199179,
199182,
212670,
459550,
},
["The Elder Crone: Invisibility & Anim Kit"] = {
88837,
},
["Go For the Throat Targeting"] = {
88838,
104751,
},
["Kauterisierender Schnitt"] = {
88844,
},
["Sturmaufladung"] = {
88845,
},
["See Quest Invis 23"] = {
88847,
89952,
92835,
95525,
107033,
129242,
},
["Blitzkrieg Initialize"] = {
88851,
},
["Lightning Slurp"] = {
88856,
},
["The Elder Crone: Controller Disabled"] = {
88857,
},
["Scherenzwicker"] = {
88859,
336315,
},
["Energie umleiten"] = {
88861,
298655,
1261944,
1277898,
},
["Ruf der Viper"] = {
88862,
88864,
},
["Erbarmungsloser Sturm"] = {
88866,
89104,
201643,
201652,
201672,
201848,
201852,
201865,
398526,
398527,
398528,
398530,
398531,
398532,
398533,
398534,
398535,
398536,
398592,
398594,
398595,
398806,
398807,
398810,
398811,
398812,
398813,
398814,
399953,
},
["Anästhetika"] = {
88867,
},
["Erhabener Anglergroßmeister"] = {
88869,
},
["Summon Siege Tank"] = {
88870,
},
["Summon Siege Tank Turret"] = {
88871,
},
["Fehde"] = {
88872,
},
["Cookie's Hat"] = {
88873,
},
["Summon Siege Tank Driver"] = {
88874,
},
["Relentless Storm Channel"] = {
88875,
},
["To the Withering: Invisibility, See Invisibility & Storm Cloud"] = {
88877,
},
["Skorpion rufen"] = {
88879,
},
["The Elder Crone: Chain - Left"] = {
88880,
},
["The Elder Crone: Chain - Right"] = {
88881,
},
["Gift entziehen"] = {
88882,
99411,
1287331,
1287355,
},
["Pakt der Dunkelheit"] = {
88883,
88884,
89560,
89561,
91804,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR)"] = {
88885,
256487,
335273,
335879,
396761,
416113,
},
["Send General Trigger to Tapper"] = {
88889,
},
["Dichter Glutseidenverband"] = {
88893,
},
["Coastal Delicacies Credit"] = {
88894,
},
["Unbound: Bound Fury Fire Beam"] = {
88895,
},
["Devour Murloc"] = {
88898,
},
["Storm Distance Check"] = {
88899,
88903,
},
["Reverse Cast Ride Seat 1 (MASTER)"] = {
88905,
},
["Cosmetic - Stand Variation 0"] = {
88906,
},
["Fetisch von Hir'eek"] = {
88907,
},
["Echsenkrallenglücksbringer"] = {
88908,
},
["Hölzerne Trillerpfeife"] = {
88909,
},
["Gürtelschnalle mit dem Wappen von Ambossar"] = {
88910,
},
["Krude Schattenhammerverkleidung"] = {
88911,
},
["Portal zu Wildherzens Lager"] = {
88912,
},
["Summon Portal to Wildheart Point"] = {
88913,
},
["Wyrmjägerhaken"] = {
88914,
},
["Passthrough for Kill Credit"] = {
88918,
},
["Cosmetic - Frosty Circle"] = {
88919,
},
["Cosmetic - Frosty Circle Fire"] = {
88920,
},
["Cosmetic - Frosty Circle Nature"] = {
88921,
},
["Cosmetic - Frosty Circle Sand"] = {
88922,
},
["Cosmetic - Twilight's Hammer Portal (Vertical)"] = {
88923,
},
["Cosmetic - Twilight's Hammer Portal (Horizontal)"] = {
88924,
},
["Unbound: Bound Vortex Air Beam"] = {
88925,
},
["Elementarer Nullifizierer"] = {
88928,
},
["Schwarzer Trilobit"] = {
88929,
},
["Schöner konservierter Farn"] = {
88930,
},
["Crude Twilight Disguise 2"] = {
88931,
},
["Riding Chain"] = {
88947,
},
["Meteor Slash Visual"] = {
88949,
217951,
},
["Meteor Slash Visual Effect"] = {
88950,
217950,
},
["The Doomstone: Animus Enlarge"] = {
88953,
},
["Verschlingende Dunkelheit"] = {
88954,
308061,
443831,
443833,
443842,
445980,
451409,
451411,
451412,
},
["See Quest Invis 10 (Gnomer)"] = {
88957,
},
["See Quest Invis 11 (Gnomer)"] = {
88958,
},
["Neferset Obelisk"] = {
88960,
88966,
},
["Illidan - Transform"] = {
88967,
},
["Teufelsfeuersturm"] = {
88972,
88973,
88977,
88987,
88996,
103888,
103889,
103894,
103895,
103896,
150643,
150644,
150645,
176573,
176574,
182050,
182053,
186752,
186754,
186755,
186757,
188210,
188211,
197817,
197818,
208731,
208732,
208998,
208999,
209008,
209179,
224548,
224726,
224821,
414628,
414629,
},
["The Doomstone: Doomstone Visual"] = {
88978,
},
["Carrying Light of Souls Aura"] = {
88980,
},
["Geisterreich"] = {
88981,
188023,
1266238,
},
["Light of Souls Target Spell"] = {
88982,
},
["Läuterndes Licht"] = {
88983,
103565,
103578,
183962,
236186,
269310,
274737,
304553,
305490,
318960,
368428,
419672,
419695,
},
["Summon Buunu"] = {
88984,
},
["Summon Loading Room Guide"] = {
88988,
},
["Set Quest Invis 11"] = {
88989,
},
["Dunkler Phönix"] = {
88990,
},
["Cosmetic - Blacksmith Smoke (World - scale x0.10)"] = {
88997,
},
["Item Level: 359"] = {
88998,
},
["Pharaoh's Mark"] = {
89005,
},
["Summon Obsidian Whelp"] = {
89006,
},
["Flamme der Mutter"] = {
89008,
},
["Schminkschatulle einer Hochgeborenen"] = {
89009,
},
["Verzierter Elfenbeinkamm"] = {
89012,
},
["Skandalöses Seidennegligé"] = {
89014,
},
["Summon Ramkahen Soldier"] = {
89016,
89017,
},
["Summon King Phaoris"] = {
89018,
},
["AI Clear Target"] = {
89020,
161356,
202588,
202599,
208743,
208744,
228191,
294330,
},
["Mod Speed 5%"] = {
89025,
},
["Mod Speed 8%"] = {
89026,
},
["Mod Speed 10%"] = {
89027,
},
["Mod Speed 13%"] = {
89028,
},
["Mod Speed 15%"] = {
89029,
},
["Mod Speed 18%"] = {
89030,
},
["Mod Speed 20%"] = {
89031,
},
["Obsidian Whelp Spawn"] = {
89033,
},
["AE Mirror Item Level"] = {
89034,
},
["Tol Barad - The Hole Teleport"] = {
89035,
},
["Forcecast Despawn Same Creator"] = {
89036,
},
["Tol Barad - D-Block Teleport"] = {
89037,
},
["Tol Barad - Cursed Depths Teleport"] = {
89038,
},
["Dunkles Phönixküken"] = {
89039,
},
["Alexstraszas Träne"] = {
89040,
},
["Growing Flower, Redish 1"] = {
89041,
},
["Growing Flower, Redish 2"] = {
89042,
},
["Growing Flower, Green 1"] = {
89043,
},
["Growing Flower, Green 2"] = {
89044,
},
["Growing Flower, Blurple 1"] = {
89045,
},
["Growing Flower, Blurple 2"] = {
89046,
},
["Flower Scaling"] = {
89047,
},
["Segen der brennenden Wildnis"] = {
89049,
89050,
},
["Summon Guild Cauldron - Alliance"] = {
89051,
},
["Suchscheinwerfer von Tol Barad"] = {
89054,
},
["Summon Lost City Intro MANTAUR Camera"] = {
89074,
},
["Summon Mantaur 01"] = {
89075,
},
["Summon Mantaur 02"] = {
89076,
},
["Baradinheiltrank"] = {
89078,
},
["Forcecast Uldum Intro MANTAUR Master"] = {
89080,
},
["Lost City Intro MANTAUR Master"] = {
89081,
},
["MANTAUR Custom Ride"] = {
89082,
},
["Baradinmanatrank"] = {
89083,
},
["Vulkan"] = {
89088,
99207,
99571,
176144,
192520,
192622,
248598,
248601,
251935,
252140,
265580,
277003,
277004,
},
["Schaufel"] = {
89089,
244389,
266066,
277868,
316688,
316712,
},
["Vulkanische Zerstörung"] = {
89091,
},
["Fade to Black - LAB"] = {
89092,
89120,
89404,
91966,
228590,
},
["Despawn Same Creator with Fade to Black"] = {
89093,
89414,
},
["Summon Mantaur Camera Target 01"] = {
89094,
},
["Do the Right Thing"] = {
89095,
89197,
},
["Seedling Anim Replacement"] = {
89098,
},
["Vehicle Exit Safe Fall"] = {
89099,
122154,
132011,
},
["Assassination Event Initialize"] = {
89100,
},
["Summon Adarrah - Mantaur Event"] = {
89101,
},
["Summon Mantaur Smoke"] = {
89106,
},
["Summon Explosion Bunny 01"] = {
89108,
94156,
},
["Summon Explosion Bunny 02"] = {
89109,
94172,
},
["Summon Explosion Bunny 03"] = {
89110,
94173,
},
["Summon Explosion Bunny 04"] = {
89111,
94175,
},
["Relentless Storm Guard"] = {
89112,
},
["Summon Explosion Bunny 05"] = {
89113,
94176,
},
["Summon Explosion Bunny 06"] = {
89114,
94177,
},
["Ermordungsexplosion"] = {
89115,
},
["Teleport to Ramkahen"] = {
89116,
},
["Forcecast Fade to Black Passenger 1"] = {
89117,
89405,
},
["Item Level Cheat"] = {
89118,
},
["Assassination Kill Credit and Knockback"] = {
89119,
},
["On-line"] = {
89121,
89198,
},
["Micro Mechachicken: Grow"] = {
89125,
},
["Zurück zur Basis"] = {
89128,
288238,
},
["Archäologiegeselle"] = {
89129,
},
["Solarfeuer"] = {
89131,
89133,
90919,
1258217,
1258218,
1258219,
1258220,
},
["Return to Base"] = {
89134,
},
["Lightning Beam Bunny: Lightning Beam"] = {
89138,
},
["Lightning Impact Bunny: Lightning Impact"] = {
89139,
},
["Dämonische Wiedergeburt: Abklingzeit"] = {
89140,
},
["Player Eject Self"] = {
89141,
},
["Kopf Asplodiert"] = {
89142,
},
["Generic Camera Channel"] = {
89143,
},
["Summon Sludge Fields Camera"] = {
89144,
},
["7. Gildenbankplatz"] = {
89145,
},
["8. Gildenbankplatz"] = {
89146,
},
["Teleport to Sludge Fields Lab"] = {
89148,
},
["Sludge Field Camera"] = {
89149,
},
["Sündschwelgers Augenbinde"] = {
89151,
89152,
},
["No One Here Gets Out Alive Credit"] = {
89154,
},
["Aegis der Energie"] = {
89159,
},
["Nomarch Conversation Credit"] = {
89162,
},
["Sun Priest Conversation Credit"] = {
89163,
},
["The Slave Pits: Summon Footbomb Uniform"] = {
89164,
},
["Asaq Conversation Credit"] = {
89165,
},
["Summon Vermillion Skyscreamer 1"] = {
89166,
},
["Summon Vermillion Skyscreamer 2"] = {
89167,
},
["Summon Vermillion Skyscreamer 3"] = {
89168,
},
["Summon Vermillion Skyscreamer 4"] = {
89169,
},
["Summon Vermillion Skyscreamer 5"] = {
89170,
},
["Summon Vermillion Skyscreamer 6"] = {
89171,
},
["Summon Vermillion Skyscreamer 7"] = {
89172,
},
["Summon Vermillion Skyscreamer 8"] = {
89173,
},
["Fußbombentrikot"] = {
89174,
},
["Red Flight Master Summon"] = {
89175,
},
["Cosmetic - Channel Cast Omni (Anim Kit)"] = {
89176,
122011,
},
["Missed Me Initialize"] = {
89177,
},
["Summon Commander Schnottz"] = {
89178,
},
["Update Zone Auras DEMON CREATOR"] = {
89180,
},
["Mächtiges Erdbeben"] = {
89181,
},
["Riesenwelle"] = {
89182,
1307045,
1307047,
1307048,
1307049,
1307062,
},
["Stehlen"] = {
89185,
175715,
182747,
192272,
210216,
210217,
262501,
262504,
347785,
347787,
1216621,
1217117,
},
["Smoking Schnottz"] = {
89186,
},
["Eat Face"] = {
89189,
89190,
89271,
89272,
},
["Up in Flames"] = {
89191,
},
["Summon Nespirah Seahorse"] = {
89192,
},
["Voice of Nespirah State"] = {
89194,
},
["Summon Tamed Sea Horse"] = {
89195,
91114,
91172,
91200,
},
["Anim Kit Dead"] = {
89196,
},
["Dirt Explosion"] = {
89199,
},
["Electric Charge"] = {
89202,
},
["Isorath Blackout"] = {
89203,
},
["Falling Into Iso'rath"] = {
89204,
},
["Isorath Nightmare Phase"] = {
89206,
},
["Isorath Nightmare Phase Timer"] = {
89207,
},
["Up in Ooze"] = {
89209,
},
["Stabilisierende Winde"] = {
89210,
},
["Isorath Awakened Phase"] = {
89213,
},
["Runestones of Binding: Compelled Elemental Transform 2"] = {
89214,
},
["Summon Writer"] = {
89218,
},
["Summon Artist"] = {
89219,
},
["Summon Socialite"] = {
89220,
},
["Summon Businessman"] = {
89221,
},
["Summon Gentleman"] = {
89222,
},
["Summon Starlet"] = {
89223,
},
["Polymorph Poof"] = {
89224,
},
["The Great Escape Initialize"] = {
89225,
},
["Körperliche Reinigung"] = {
89226,
},
["All that Rises: Hallazeal's Anim Kit"] = {
89227,
},
["Blut von Iso'rath"] = {
89228,
},
["Feuergetauften Zerstörer beschwören"] = {
89242,
89245,
},
["Ripsnarl's Fog Aura"] = {
89247,
},
["Iso'raths Säure"] = {
89248,
},
["Krümels Kessel"] = {
89250,
},
["Cookie's Cauldron Spawn Visual"] = {
89251,
},
["Kesselfeuer"] = {
89252,
89262,
},
["Schwarzfelsorcverkleidung"] = {
89253,
89254,
},
["Feuermagenogerverkleidung"] = {
89255,
89256,
},
["Goblinsöldnerverkleidung"] = {
89257,
89258,
},
["Verkleidung eines Trolls der Gluthauer"] = {
89259,
89260,
},
["Schwarzfelsverkleidung"] = {
89261,
},
["Essen werfen"] = {
89263,
89739,
90555,
90556,
90557,
90559,
90560,
90602,
90603,
90604,
90605,
90606,
90680,
121725,
121726,
121727,
121728,
121729,
263595,
330968,
348575,
386061,
420253,
420274,
433286,
},
["Throw Food"] = {
89264,
89266,
89269,
89736,
89737,
89738,
90566,
90567,
90568,
90569,
90570,
90571,
90572,
90573,
90574,
90575,
90576,
90577,
90578,
90579,
90580,
90587,
90588,
90589,
90590,
90591,
90592,
90593,
90594,
90595,
90596,
90597,
90598,
90599,
90600,
90601,
90682,
90683,
90684,
},
["Gesättigt"] = {
89267,
99359,
176850,
263537,
263556,
326809,
390872,
427010,
427437,
1235079,
1239149,
},
["Throw Food Targeting - Corn"] = {
89268,
},
["Mod Aura Vision - Quest Zone-Specific 01"] = {
89270,
91982,
91983,
94011,
157882,
163468,
172457,
245482,
290971,
},
["Winna's Slime State"] = {
89273,
},
["Arbeiter rekrutieren"] = {
89278,
},
["Beute verfolgen"] = {
89281,
412021,
412022,
415954,
1282382,
},
["Vomit Slime"] = {
89282,
},
["Summon Purged Slime"] = {
89287,
},
["Sludge Field Summon Controller"] = {
89292,
},
["Lydon/Johnny Broadcast"] = {
89293,
},
["Summon Lydon"] = {
89295,
},
["Ohrmarke zeigen"] = {
89297,
},
["Salhet"] = {
89298,
},
["Zwielichtspucken"] = {
89299,
},
["Hyena Ping Salhet"] = {
89300,
},
["Hyena Kill Credit"] = {
89301,
},
["Generic Quest Invisibility 27"] = {
89302,
},
["Generic Quest Invisibility 28"] = {
89303,
},
["Generic Quest Invisibility 29"] = {
89304,
},
["Quest Invisibility Detection 27"] = {
89305,
100616,
},
["Quest Invisibility Detection 28"] = {
89306,
100615,
},
["Quest Invisibility Detection 29"] = {
89307,
89981,
},
["See Invis Auras"] = {
89308,
},
["Cancel See Invis 27"] = {
89309,
},
["Cancel See Invis 28"] = {
89310,
},
["Cancel See Invis 29"] = {
89311,
},
["Salhet Periodic Aura"] = {
89312,
},
["Strip See Invis Auras"] = {
89313,
},
["Kugel der Sterne"] = {
89314,
},
["Camera to Beam Beam"] = {
89316,
},
["Uldum - Siphon Stars"] = {
89317,
},
["Quest Invisibility 22"] = {
89319,
},
["Invisibility Detection Quest 22 TEMP"] = {
89320,
},
["Summon Neferset Jailer"] = {
89325,
},
["Adarrah's Breakout"] = {
89326,
},
["Summon Adarrah - Breakout"] = {
89327,
},
["Adarrah's Breakout Cage Master"] = {
89328,
},
["Uldum Activate Adarrah Cage"] = {
89329,
},
["Uldum - Forcecast - Activate Adarrah Cage"] = {
89330,
},
["Felwood 4.x - RVM Test Camera"] = {
89336,
},
["Tyrande Event Camera"] = {
89337,
},
["Summon Seedling Protector"] = {
89338,
},
["Wer ist das?"] = {
89339,
},
["Dämonenabwehrstrahl"] = {
89348,
},
["Verfeinert"] = {
89352,
},
["Kampfbereit"] = {
89353,
143542,
151132,
210418,
272184,
287000,
345984,
372612,
393463,
395793,
397476,
403063,
405552,
405707,
406511,
406720,
407700,
409251,
409984,
410006,
410677,
414169,
420989,
423326,
423328,
423386,
427238,
427241,
427242,
429853,
429854,
430872,
431589,
437151,
464099,
464110,
1216470,
1216472,
1216873,
1217335,
1217792,
1224727,
1234834,
1241649,
1241654,
1241655,
},
["Arkanverstärker"] = {
89354,
140024,
140034,
140036,
140055,
140057,
140058,
},
["Perfekt eingestellt"] = {
89355,
},
["Summon Sapling Protector"] = {
89356,
89558,
},
["Summon Fluorishing Protector"] = {
89357,
},
["Strip See Harrison"] = {
89359,
},
["Ausbildung"] = {
89361,
},
["Irontree Woods Guardian Aura"] = {
89362,
},
["Only Swimming/Surface Swimming/Ground Mounts"] = {
89363,
},
["Johnny & Twinkles"] = {
89364,
89365,
},
["Rolle der Intelligenz IX"] = {
89368,
},
["Rolle der Stärke IX"] = {
89369,
},
["Rolle der Beweglichkeit IX"] = {
89370,
},
["Rolle der Vielseitigkeit IX"] = {
89371,
},
["Rolle der Ausdauer IX"] = {
89372,
},
["Rolle des Schutzes IX"] = {
89373,
},
["Pergament wiederherstellen"] = {
89375,
},
["Summon Adarrah CAGE - Breakout"] = {
89382,
},
["Trigger Chiseled Golem"] = {
89383,
},
["Summon Wasp Glob Bunny"] = {
89387,
},
["Release Wisp"] = {
89399,
},
["Lost City Intro Betrayal"] = {
89400,
},
["Mondbrunnenwasser ausgießen"] = {
89406,
},
["Teleport to Twilight Highlands"] = {
89412,
},
["Create War Reaver Parts AB"] = {
89413,
},
["Create War Reaver Parts AC"] = {
89416,
},
["Create War Reaver Parts AD"] = {
89417,
},
["Create War Reaver Parts BC"] = {
89418,
},
["Exit Tailgun"] = {
89419,
},
["Zermürben"] = {
89421,
89435,
249126,
249128,
292880,
358497,
358504,
1283029,
},
["Send General Trigger 5 => Lydon"] = {
89422,
89423,
},
["Unmasked"] = {
89425,
},
["Send General Trigger 1 => Lydon/Johnny"] = {
89426,
89427,
},
["Relentless Storm Initial Vehicle Visual"] = {
89428,
},
["Hammer!"] = {
89431,
89442,
89445,
},
["Pygmy Knockback"] = {
89432,
89433,
89434,
},
["SI:7 Drop: Target Visual"] = {
89436,
},
["Kor'kron Drop: Target Visual"] = {
89437,
},
["Iso'rath Death Prevention Aura"] = {
89444,
},
["Rasiermesserscharfer Skorpidstachel"] = {
89447,
},
["ZERKRACHEN!"] = {
89450,
},
["Iso'rath Fake Death Aura"] = {
89458,
},
["Summon Boot Spiders - 50% Hit"] = {
89465,
},
["Summon Boot Spiders"] = {
89466,
},
["Iso'rath Fake Death Aura 2"] = {
89470,
},
["Maelstrom Nightmare Teleport"] = {
89471,
},
["Rostbergmöwe"] = {
89472,
90268,
90270,
},
["Thrall Post Death Ping"] = {
89473,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
89476,
1284961,
},
["Horn der Rufer"] = {
89477,
},
["Schlachtstandarte der Gilde"] = {
89479,
89481,
90216,
90626,
90628,
90631,
90632,
90633,
90708,
},
["Summon Guild Battle Standard"] = {
89482,
},
["See Eye in Thundermar"] = {
89486,
},
["Iso'rath Fake Death Aura 3"] = {
89487,
},
["Verwüstender Erdstoß"] = {
89497,
},
["Überhitzt"] = {
89502,
154950,
156103,
156106,
156859,
156888,
410683,
421455,
421515,
425372,
425382,
429280,
430677,
},
["Verwüstender Blitzschlagstoß"] = {
89507,
},
["Xaravans Transformation"] = {
89515,
},
["Salhets Sturmangriff"] = {
89516,
},
["Devoured By Flame"] = {
89519,
},
["Goblinisches Mini-Hotrod"] = {
89520,
},
["Relentless Storm Initial Vehicle Ride"] = {
89527,
89661,
90654,
90655,
90656,
90657,
},
["Relentless Storm Initial Vehicle Ride Trigger"] = {
89528,
},
["Meereszyklon"] = {
89529,
89530,
},
["Summon Salhet's Lions"] = {
89532,
},
["Summon Salhet Lion Camera"] = {
89533,
},
["Salhet Lion Master"] = {
89534,
},
["Forcecast Salhet Lion Master"] = {
89535,
},
["Summon Bahrum Flavor"] = {
89537,
},
["Ella Ping 000, Master"] = {
89540,
},
["Ella Ping 000"] = {
89541,
},
["Geschmolzene Barriere"] = {
89542,
372074,
382791,
382795,
383660,
397383,
409242,
409243,
},
["Rich Soil"] = {
89545,
},
["Vine Drink"] = {
89546,
},
["Rune of Healing"] = {
89549,
},
["Fluch des Runenmagiers"] = {
89551,
},
["Seedling Grows to Sapling"] = {
89552,
},
["Runisches Spalten"] = {
89554,
},
["Tragbare Drachenfaust"] = {
89557,
},
["Disziplinarknüppel des Schwarzfels"] = {
89562,
},
["Gewitterwolken"] = {
89564,
89565,
89567,
89569,
89575,
89577,
89583,
89584,
89587,
89588,
89592,
89628,
89639,
},
["Diszipliniert"] = {
89568,
},
["Geladener Schuss"] = {
89571,
89574,
262522,
262593,
269099,
269100,
269429,
289820,
289843,
289844,
302040,
},
["Battle Camera Custom Ride"] = {
89573,
},
["Summon Hyenas Left"] = {
89578,
},
["Forcecast Summon Hyenas Left"] = {
89579,
},
["Feuereruption"] = {
89580,
179154,
368983,
413060,
422960,
424615,
},
["Summon Salhet's Lion Controller"] = {
89585,
},
["In Licht gebadet"] = {
89590,
122858,
},
["Unmask Effect"] = {
89594,
},
["Bandage von Tol Barad"] = {
89595,
},
["Demaskieren"] = {
89596,
},
["Wildes Gebrüll"] = {
89599,
89600,
238657,
241758,
},
["Create Tents"] = {
89602,
},
["Maelstrom Nightmare Credit"] = {
89606,
},
["Summon Thrall"] = {
89607,
99891,
134061,
},
["Bloodsnarl Scavenger Credit"] = {
89608,
},
["Forcecast Bloodsnarl Scavenger Credit"] = {
89609,
},
["Summon Aggra"] = {
89610,
99887,
},
["Summon Muln"] = {
89611,
},
["Summon Nobundo"] = {
89612,
},
["Summon Deathwing"] = {
89613,
97724,
},
["Maelstrom Nightmare Master Summon"] = {
89614,
},
["Maelstrom Nightmare Despawn"] = {
89615,
},
["Summon Hyenas Right"] = {
89616,
},
["The Rattle of Bones: Rattle of Bones Visual Aura"] = {
89617,
},
["Forcecast Summon Hyenas Right"] = {
89618,
},
["Regenbogen hervorrufen"] = {
89622,
132610,
132615,
258635,
},
["Summon Hyenas Left - SINGLE"] = {
89623,
},
["Forcecast Summon Hyenas Left - SINGLE"] = {
89624,
},
["Summon Hyenas Right - SINGLE"] = {
89625,
},
["Forcecast Summon Hyenas Right - SINGLE"] = {
89626,
},
["Ruf des Wassers"] = {
89629,
},
["Ganz großer Knaller"] = {
89637,
95707,
},
["Periodic Flame Aura"] = {
89643,
},
["Flammenbombardement"] = {
89645,
},
["Muln Teleport"] = {
89647,
},
["Aggra Teleport"] = {
89649,
},
["Nobundo Teleport"] = {
89650,
},
["Deathwing Teleport"] = {
89651,
},
["Ogerhafte Motivation"] = {
89652,
92747,
},
["Maelstrom Death Prevention Aura"] = {
89655,
},
["Maelstrom Fake Death Aura"] = {
89656,
},
["Maelstrom Fake Death Aura 2"] = {
89657,
},
["Maelstrom Fake Death Aura 3"] = {
89658,
},
["Iso'rath Awakening Teleport"] = {
89659,
},
["Yevaa Post Death Ping"] = {
89660,
},
["Kerzenschlag"] = {
89663,
},
["Fel Portal"] = {
89664,
},
["Forcecast Summon Salhet Lion Camera"] = {
89665,
},
["Gürteltierjunges"] = {
89670,
96452,
96453,
},
["Burning Steppes Guardian Aura (A)"] = {
89672,
},
["Generic Quest Invisibility Detection 1 to Demon Creator"] = {
89673,
},
["Summon Personal Guardian (Keeshan 01)"] = {
89674,
},
["Summon Blood of Iso'rath"] = {
89675,
89676,
89677,
89678,
},
["Summon Blood of Iso'rath Aura 1"] = {
89679,
},
["Summon Blood of Iso'rath Aura 2"] = {
89680,
},
["Summon Blood of Iso'rath Aura 3"] = {
89681,
},
["Summon Blood of Iso'rath Aura 4"] = {
89682,
},
["Summon Blood of Iso'rath Timer Aura 2"] = {
89686,
},
["Summon Blood of Iso'rath Timer Aura 3"] = {
89687,
},
["Summon Blood of Iso'rath Timer Aura 4"] = {
89688,
},
["Uldum Elite Mercenary Kit"] = {
89695,
},
["Geweihtragende Umhangspange"] = {
89696,
},
["Windtunnel"] = {
89698,
173915,
267878,
267885,
267945,
275919,
281715,
286394,
373023,
373074,
373124,
373173,
},
["Jadenatter mit Rubinaugen"] = {
89701,
},
["Anti-Magic Zone (Cosmetic, Green, Giant)"] = {
89703,
},
["Lit Candle"] = {
89706,
},
["Worgen Ambush"] = {
89707,
89708,
},
["Salhet's Miss Aura"] = {
89709,
},
["Gefiederter Goldohrring"] = {
89711,
},
["Springender Krazer"] = {
89712,
},
["IT'S THE ONLY WAY"] = {
89713,
},
["Hose Pulse"] = {
89715,
},
["Firehose"] = {
89716,
},
["Glutfausts juwelenbesetzter Kelch"] = {
89717,
},
["Archäologieexperte"] = {
89723,
},
["Archäologiefachmann"] = {
89724,
},
["Archäologiemeister"] = {
89725,
},
["Archäologiegroßmeister"] = {
89726,
},
["Erhabener Archäologiegroßmeister"] = {
89727,
},
["Delicious Aura"] = {
89730,
},
["Angeekelt"] = {
89732,
},
["Faulige Aura"] = {
89734,
89735,
},
["Throw Food Targeting - Rotten Corn"] = {
89740,
},
["Magische Kunst"] = {
89744,
},
["Mystizismus"] = {
89745,
},
["Teufelssturm"] = {
89751,
89753,
131447,
181862,
181863,
183701,
183703,
183704,
183879,
184006,
184279,
184280,
187086,
200949,
206363,
206558,
206564,
211917,
211919,
211921,
211933,
216038,
216039,
216720,
217810,
221078,
221079,
221080,
221081,
231915,
231917,
242985,
385111,
442949,
1262250,
1262252,
1264106,
1264110,
},
["Iso'roth Maw Credit"] = {
89754,
},
["Teleport to Ruins of Constellas"] = {
89755,
},
["Forcecast Iso'rath Fall Aura"] = {
89761,
},
["Summon Battle Camera Melee Move Bunny"] = {
89763,
},
["Player Vehicle"] = {
89770,
},
["Worgsäge"] = {
89776,
},
["Buch des Schattenhammers verbrennen"] = {
89777,
},
["Summon Small Fire"] = {
89779,
},
["Summon Flourishing Protector"] = {
89780,
},
["Release Wisps"] = {
89782,
},
["Slime Anger"] = {
89783,
89784,
89785,
},
["Sieg auf Tol Barad"] = {
89789,
89791,
94763,
99337,
99338,
},
["I'm an Oil Balloon"] = {
89790,
},
["Flüchten"] = {
89792,
93282,
},
["Tol Barad Niederlage"] = {
89793,
},
["Tol Barad Turm verteidigt"] = {
89794,
},
["Tol Barad Turm beschädigt"] = {
89795,
},
["Tol Barad Turm zerstört"] = {
89796,
},
["Meisterabenteurerauszeichnung"] = {
89798,
},
["Summon Battle Camera Ranged Move Bunny"] = {
89799,
},
["Thrall Quest Ready Ping"] = {
89800,
},
["Thrall Quest Ready Aura"] = {
89801,
},
["Summon Battle Camera Ranged Target Bunny"] = {
89802,
},
["Flammenpfeile"] = {
89803,
92715,
92721,
146763,
146764,
146765,
147438,
147552,
},
["Meteorsplitter"] = {
89804,
245729,
265353,
},
["Explosive Pfeile"] = {
89805,
89816,
},
["Ping Ramkahen Archers - Shoot"] = {
89806,
},
["I'm an Oil Gusher!"] = {
89807,
},
["Magie versengen"] = {
89808,
119905,
132411,
137178,
212620,
212623,
1276623,
},
["Megaleuchtfeuer"] = {
89809,
},
["Cancel Thrall Quest Ready Aura"] = {
89810,
},
["Extremes Schleichen"] = {
89812,
},
["Romo's Death Grip Effect"] = {
89819,
},
["Romo's Death Grip Jump Charge"] = {
89820,
},
["Helculars Rute"] = {
89821,
},
["Ölballon einsammeln"] = {
89822,
},
["Summon Earthen Ring Gryphon Exit"] = {
89823,
},
["Helculars Zorn"] = {
89824,
},
["Create Irontree Oilcan"] = {
89825,
},
["Romo's Vaporizing Explosion"] = {
89826,
},
["Forcecast Iso'rath Exit"] = {
89827,
},
["Ölschredder"] = {
89828,
},
["Geölt"] = {
89829,
257829,
257950,
},
["Panischen Arbeiter ohrfeigen"] = {
89830,
},
["Flame Geyser"] = {
89833,
},
["Cosmetic - Flame Patch 1.0 (WhileDead)"] = {
89834,
},
["Belobigungsabzeichen der Wächter von Baradin"] = {
89835,
},
["Belobigungsabzeichen von Höllschreis Hand"] = {
89836,
},
["Power Drain"] = {
89840,
},
["Power Gain"] = {
89841,
89898,
},
["Getränketablett"] = {
89842,
90909,
278657,
279180,
},
["Teleport To Center (North)"] = {
89843,
},
["Teleport To Center (West)"] = {
89844,
},
["Summon Personal Guardian (Keeshan 02)"] = {
89868,
},
["Summon Personal Guardian (Keeshan 03)"] = {
89869,
},
["Summon Personal Guardian (Troteman)"] = {
89871,
},
["Unheimlicher Gluthauergötze"] = {
89890,
},
["Cinnabaritschmuckstück"] = {
89891,
},
["Münze aus Eldre'Thalas"] = {
89893,
},
["Zerschmetterte Gleve"] = {
89894,
},
["Spiralförmige Ammonitenschale"] = {
89895,
},
["Gründrachenring"] = {
89896,
},
["Power Gain Periodic"] = {
89897,
},
["Richturteile des Gerechten"] = {
89899,
},
["Grolvitar Hides"] = {
89903,
},
["Vipernstoß"] = {
89904,
},
["Richturteile des Wagemutigen"] = {
89906,
198798,
},
["Elemental Gate State"] = {
89907,
},
["Goblinischer Cocktail"] = {
89908,
},
["Item - Priest T11 Healer 2P Bonus"] = {
89910,
},
["Item - Priest T11 Healer 4P Bonus"] = {
89911,
},
["Chakrenfluss"] = {
89912,
},
["Mildheit den Sündern"] = {
89913,
},
["Atem des Cenarius"] = {
89914,
},
["Item - Priest T11 Shadow 2P Bonus"] = {
89915,
},
["AODR: Summon Xi'lun"] = {
89916,
},
["Nature Zone State"] = {
89917,
98676,
},
["AODR: Summon Neeralak"] = {
89919,
},
["AODR: Summon Thorg'izog"] = {
89921,
},
["Item - Priest T11 Shadow 4P Bonus"] = {
89922,
},
["Item - Hunter T11 2P Bonus"] = {
89923,
},
["Knabbern"] = {
89924,
142445,
142446,
301234,
332656,
335863,
340631,
346861,
382477,
466308,
},
["Item - Hunter T11 4P Bonus"] = {
89925,
96411,
},
["Rumpelnder Steinling"] = {
89929,
},
["Wirbelnder Sturmling"] = {
89930,
},
["Strudelnder Wogling"] = {
89931,
},
["Verwerfungslinie"] = {
89932,
89933,
89936,
90078,
96619,
96620,
96621,
141418,
141419,
141420,
},
["Item - Warlock T11 2P Bonus"] = {
89934,
},
["Item - Warlock T11 4P Bonus"] = {
89935,
},
["Zauberschutz des Weltenbrechers"] = {
89942,
90055,
101309,
},
["Summon Colin to Summit"] = {
89943,
},
["AODR: Summon Camera/Phase"] = {
89947,
},
["Generic Quest Invisibility 23"] = {
89954,
},
["Whisperwind Lasher Trigger Spell"] = {
89960,
},
["Force Update Auras"] = {
89963,
},
["Glyphe entfernen"] = {
89964,
90647,
111621,
},
["Two Tents Completion"] = {
89965,
},
["Smoking Neeralak"] = {
89966,
},
["Arms Behind Back"] = {
89967,
},
["Invisibility Detection Quest 6"] = {
89969,
},
["Orkus Camera"] = {
89970,
},
["Summon Orkus Camera"] = {
89971,
},
["Summon Sullah"] = {
89973,
},
["Unheilsflamme beschwören"] = {
89975,
},
["Forcecast Summon Baleflame"] = {
89976,
},
["AODR: Summon Hellmondath"] = {
89977,
},
["GRANT TRACKING QUEST CREDIT"] = {
89979,
},
["See Two Tents"] = {
89980,
},
["Summon Vanndar"] = {
89984,
90001,
90210,
},
["Summon Kasha"] = {
89985,
90002,
90123,
90278,
},
["Summon Balinda"] = {
89986,
90003,
90211,
},
["Cancel Cinematic"] = {
89987,
90061,
90128,
90711,
91358,
91383,
91607,
91657,
94625,
94681,
},
["Essenz entfesseln"] = {
90028,
},
["Ogre - Owie Tummy Cosmetic"] = {
90043,
},
["Unbezähmbar"] = {
90044,
90045,
108007,
108008,
109785,
109786,
126533,
202095,
316643,
431863,
},
["Sturmvortex"] = {
90046,
371423,
371459,
},
["Renegatenstärke"] = {
90047,
91009,
},
["Torpedosalve"] = {
90048,
90084,
},
["Dragon Fall"] = {
90049,
},
["Fire Torpedo Trigger"] = {
90050,
},
["This is Southshore!"] = {
90057,
},
["The Nothing"] = {
90065,
},
["Quest Invisibility 29"] = {
90066,
},
["AODR: Summon Obsidian-Cloaked Dragon"] = {
90069,
},
["Move Alliance Occupants Blackout"] = {
90070,
},
["Obsidian-Cloaked Dragon Flight"] = {
90071,
},
["Ozumat Cavern Attack"] = {
90072,
},
["Ruf des roten Drachenschwarms"] = {
90079,
},
["Red Exclamation"] = {
90080,
},
["AoDR: Player Teleport"] = {
90081,
},
["Summon Harrison Jones"] = {
90082,
94201,
},
["Tol'vir Backpack"] = {
90085,
},
["Seelenmaschine beschwören"] = {
90086,
},
["Seelenmaschine"] = {
90087,
90168,
},
["Move Horde Occupants Blackout"] = {
90088,
},
["Reduced Productivity Completion Check"] = {
90089,
},
["Missing Pieces Completion Check"] = {
90090,
},
["Chapter 1 Completion Event"] = {
90091,
},
["Go Bananas"] = {
90094,
},
["Axe to the Head Targeting"] = {
90097,
},
["Axt im Kopp"] = {
90098,
},
["Beobachten"] = {
90099,
322716,
},
["Watch Targeting"] = {
90100,
},
["Scorch Mark Animkit"] = {
90101,
},
["Squirrel Scrubber Vehicle Aura"] = {
90102,
},
["Squirrel Gets Scrubbed"] = {
90103,
},
["Squirrel Scrubber Forcecast to Squirrel"] = {
90104,
},
["Squirrel Scrubber Vehicle Aura (No Summon)"] = {
90105,
},
["Essenz absorbieren"] = {
90107,
302326,
404157,
404219,
404221,
1240637,
1241238,
1262529,
1262530,
},
["Explosion (Fire) (3.00)"] = {
90109,
},
["Summon Battle Camera Light Bunny"] = {
90110,
},
["Warning Timer"] = {
90111,
},
["Irrwisch fangen"] = {
90112,
90114,
90156,
},
["Sun's Radiance Effect"] = {
90118,
},
["Ride to Purgation"] = {
90122,
},
["Taxi: Whisperwind Grove to Irontree Clearing"] = {
90126,
},
["Orkus Broadcast"] = {
90129,
},
["Drizle Escapes"] = {
90133,
},
["Myzerian Stealth Detection"] = {
90136,
},
["Tuch der Schöpfer"] = {
90139,
},
["Threat Periodic"] = {
90141,
},
["Chapter 2 Completion Event"] = {
90142,
},
["Summon Nahom Battle Controller"] = {
90143,
},
["Forcecast Summon Neferset Infantry 1"] = {
90144,
},
["Hurl Rock"] = {
90146,
},
["Sindweller's Summon"] = {
90147,
},
["Forcecast Summon Neferset Infantry 2"] = {
90149,
},
["Forcecast Summon Neferset Infantry 3"] = {
90150,
},
["Deputy Clunky Force Cast"] = {
90152,
},
["Forcecast Summon Colossus 1"] = {
90153,
},
["Forcecast Summon Colossus 2"] = {
90154,
},
["Taxi: Whisperwind Grove to Talonbranch Glade"] = {
90155,
},
["Item - Druid T11 Restoration 2P Bonus"] = {
90157,
},
["Item - Druid T11 Restoration 4P Bonus"] = {
90158,
},
["Item - Druid T11 Balance 2P Bonus"] = {
90160,
},
["Generic Quest Invisibility Detection 4"] = {
90161,
},
["Item - Druid T11 Feral 2P Bonus"] = {
90162,
},
["Item - Druid T11 Balance 4P Bonus"] = {
90163,
},
["Item - Druid T11 Feral 4P Bonus"] = {
90165,
},
["Stärke des Panthers"] = {
90166,
},
["Malmermatscher"] = {
90207,
90208,
},
["Summon Purgation Actors"] = {
90213,
},
["<INTERNAL>Old Friends: On Exit Back Seat"] = {
90246,
},
["Generic - Stop Playing Current Music"] = {
90247,
},
["Hotfix Prep"] = {
90248,
},
["Send General Trigger 1"] = {
90252,
90253,
146292,
149695,
149922,
150120,
150169,
150172,
150178,
150180,
150374,
151722,
155697,
157593,
159041,
},
["Send General Trigger 2"] = {
90254,
149714,
149961,
150171,
150183,
155561,
285968,
},
["Summon Mountaineer"] = {
90258,
},
["Detect Invisibility 20"] = {
90260,
},
["Glopgut Rescue Phase"] = {
90261,
},
["Fire State - Chest"] = {
90263,
},
["No Gloves/Bracers/Tabard/Shirt"] = {
90264,
},
["Meisterhaftes Reiten"] = {
90265,
90266,
},
["Fluglizenz"] = {
90267,
90269,
},
["Send General Trigger 3"] = {
90276,
90277,
150191,
},
["Segen des Feuers"] = {
90279,
90280,
},
["Flight, Quest Invis"] = {
90281,
},
["Send Event 27246"] = {
90283,
},
["Cancel Quest Invisibility 9"] = {
90284,
},
["Force Cast Blessing of Fire"] = {
90285,
},
["Summon Elder Twilight Pyremaw"] = {
90288,
},
["Item - Mage T11 2P Bonus"] = {
90290,
},
["Item - Mage T11 4P Bonus"] = {
90291,
},
["Brandwache befreien"] = {
90292,
},
["Item - Warrior T11 DPS 2P Bonus"] = {
90293,
},
["Item - Warrior T11 DPS 4P Bonus"] = {
90295,
},
["Item - Warrior T11 Protection 2P Bonus"] = {
90296,
},
["Item - Warrior T11 Protection 4P Bonus"] = {
90297,
},
["Item - Paladin T11 Retribution 2P Bonus"] = {
90298,
},
["Item - Paladin T11 Retribution 4P Bonus"] = {
90299,
},
["Item - Paladin T11 Protection 2P Bonus"] = {
90301,
},
["Item - Paladin T11 Protection 4P Bonus"] = {
90306,
},
["Item - Paladin T11 Holy 2P Bonus"] = {
90310,
},
["Leuchtend"] = {
90311,
},
["Item - Paladin T11 Holy 4P Bonus"] = {
90313,
},
["Do it Yourself: Cat's Mark - Jack"] = {
90316,
},
["Do it Yourself: Cat's Mark - Bruno"] = {
90317,
},
["Do it Yourself: Cat's Mark - Frankie"] = {
90318,
},
["Summon Elder Twilight Pyremaw, Master"] = {
90324,
},
["Geistwandeln"] = {
90328,
273062,
273719,
289849,
296637,
1288761,
1288764,
1292540,
1310216,
1316746,
},
["Phase Push Aura"] = {
90330,
},
["Phase Qualifying Aura"] = {
90331,
},
["Waffe zerstören"] = {
90332,
},
["Magmaspalte"] = {
90333,
90334,
90335,
},
["Grinch Sled"] = {
90336,
},
["Panzer verhärten"] = {
90339,
438706,
},
["Put Them to Rest - Completion Event"] = {
90340,
},
["Delete Plans"] = {
90343,
},
["Lunarkristall"] = {
90344,
},
["Share Health"] = {
90345,
90346,
94676,
103057,
103058,
109547,
109548,
},
["Criteria Complete"] = {
90349,
125470,
243037,
},
["Summon - Farson Prisoner"] = {
90350,
92141,
},
["Lute on Back"] = {
90353,
90699,
90716,
131771,
},
["Summon - Farson Horse"] = {
90354,
92206,
},
["Force Cast - Farson Horse"] = {
90356,
92227,
},
["Guardian Phase Aura"] = {
90357,
},
["Ping - Farson Prisoner"] = {
90358,
},
["Permanent Feign Death (Orkus Special)"] = {
90359,
},
["Swim State"] = {
90360,
},
["Apply Quest Invis Zone 20"] = {
90362,
},
["Remove Blackrock Disguise"] = {
90365,
},
["Necessary Roughness: Spawned Bilgewater Buccaneer Invisibility"] = {
90366,
},
["Summon Freed Red Whelpling"] = {
90368,
},
["Summon Freed Green Whelpling"] = {
90369,
},
["Summon Freed Blue Whelpling"] = {
90370,
},
["Summon Freed Bronze Whelpling"] = {
90371,
},
["Lavafluss"] = {
90373,
370648,
370649,
416232,
426992,
426993,
426997,
426998,
},
["Summon Slider Cider-Marinated Meat"] = {
90374,
},
["Summon Clear Glass Orb"] = {
90375,
},
["Summon Bag of Sleeping Flamekin"] = {
90376,
},
["Falling Dust A"] = {
90377,
},
["Falling Rock"] = {
90378,
},
["Quest Complete 28400"] = {
90379,
},
["Falling Dust B"] = {
90380,
},
["Sandstrahlschlag"] = {
90381,
},
["Bad Datas Initialize"] = {
90383,
},
["Wutzone"] = {
90385,
90932,
},
["Ping Harrison"] = {
90386,
},
["Blutgeschoss"] = {
90387,
90938,
172619,
179362,
412068,
412071,
},
["Bad Datas Abandon"] = {
90388,
},
["Blood Channeling"] = {
90389,
180561,
274496,
},
["Mondherz"] = {
90393,
},
["Seeschwall"] = {
90398,
101687,
},
["Master Summon Tho'kesh"] = {
90400,
},
["Summon Tho'kesh"] = {
90402,
},
["Shut Down"] = {
90405,
},
["Activate Pools"] = {
90409,
},
["Gekerbtes Schwert von Tunadil dem Erlöser"] = {
90410,
},
["Üppiger Türklopfer"] = {
90411,
},
["Stiefelabsatz mit Ornamenten"] = {
90412,
},
["Goldener Nachttopf"] = {
90413,
},
["Flügelhelm von Kernhammer"] = {
90415,
},
["Eject Passenger All"] = {
90416,
},
["Kornvorrat vergiften"] = {
90417,
},
["Volcanic Skybox"] = {
90418,
},
["Eisensterns versteinerter Schild"] = {
90419,
},
["Schädelförmiger Blumentopf"] = {
90420,
},
["Jadearmband mit Münzen"] = {
90421,
},
["Kolossales Spalten"] = {
90422,
},
["Figur von Gahz'rilla"] = {
90423,
},
["Glubtok Transition Invisibility"] = {
90424,
},
["Carried by Cromush"] = {
90427,
},
["Szepter der Atal'ai"] = {
90429,
},
["Zahn eines Teufelssauriers"] = {
90432,
},
["In Bernstein eingeschlossenes Insekt"] = {
90433,
},
["Lunarschlag"] = {
90434,
90435,
90437,
90439,
237632,
282486,
282487,
282488,
282489,
282491,
292673,
292700,
},
["Master See Harrison"] = {
90438,
},
["Generic Quest Invisibility 17"] = {
90442,
},
["Quest Accept"] = {
90450,
195353,
356686,
},
["Amphore der Kaldorei"] = {
90451,
},
["Uraltes Haifischgebiss"] = {
90452,
},
["Malachitbesetzte Silberhaarnadel"] = {
90453,
},
["Item - Death Knight T11 Blood 2P Bonus"] = {
90454,
},
["Item - Death Knight T11 Blood 4P Bonus"] = {
90456,
},
["Item - Death Knight T11 DPS 2P Bonus"] = {
90457,
},
["Filigrane Spieluhr"] = {
90458,
},
["Item - Death Knight T11 DPS 4P Bonus"] = {
90459,
},
["Item - Rogue T11 2P Bonus"] = {
90460,
},
["Seelenspiegel der Hochgeborenen"] = {
90464,
},
["Tödliche Absichten"] = {
90472,
},
["Item - Rogue T11 4P Bonus"] = {
90473,
},
["Summon Personal Guardian (Ariok 01)"] = {
90481,
},
["Summon Personal Guardian (Ariok 02)"] = {
90482,
},
["Summon Personal Guardian (Ariok 03)"] = {
90483,
},
["Summon Personal Guardian (Eitrigg)"] = {
90485,
},
["The Makers' Engine - Completion Event"] = {
90492,
},
["Statuenpaar: Druidin und Priester"] = {
90493,
},
["Item - Shaman T11 Restoration 2P Bonus"] = {
90494,
},
["Steigende Flut"] = {
90498,
278713,
279181,
279187,
},
["Item - Shaman T11 Restoration 4P Bonus"] = {
90499,
},
["Item - Shaman T11 Enhancement 2P Bonus"] = {
90501,
},
["Item - Shaman T11 Enhancment 4P Bonus"] = {
90502,
},
["Item - Shaman T11 Elemental 2P Bonus"] = {
90503,
},
["Der verbeulte Schild des Horuz Krähentod"] = {
90504,
},
["Item - Shaman T11 Elemental 4P Bonus"] = {
90505,
},
["Versengter Stab von Schattenpriester Anund"] = {
90506,
},
["Todesser"] = {
90507,
},
["Burning Steppes Guardian Aura (H)"] = {
90508,
},
["Szepter von Charlga Klingenflanke"] = {
90509,
},
["Mithrilkette von Zornesschmied"] = {
90518,
},
["Schädelstab von Schattenschmiede"] = {
90519,
},
["Aufziehgnom"] = {
90521,
90523,
},
["Wasserhülle"] = {
90522,
103686,
103688,
103744,
124428,
124653,
},
["Wasserexplosion"] = {
90524,
100598,
226848,
268989,
271568,
385293,
400990,
464509,
},
["Trampelschutz"] = {
90546,
},
["Kelch der Bergkönige"] = {
90553,
},
["Zahn mit Goldfüllung"] = {
90558,
},
["Throw Food Targeting - Melon"] = {
90561,
},
["Throw Food Targeting - Steak"] = {
90562,
},
["Throw Food Targeting - Mystery Meat"] = {
90563,
},
["Throw Food Targeting - Loaf"] = {
90564,
},
["Throw Food Targeting - Bun"] = {
90565,
},
["Opfermesser der Drakkari"] = {
90581,
},
["Throw Food Targeting - Rotten Melon"] = {
90582,
},
["Throw Food Targeting - Rotten Steak"] = {
90583,
},
["Throw Food Targeting - Rotten MM"] = {
90584,
},
["Throw Food Targeting - Rotten Loaf"] = {
90585,
},
["Throw Food Targeting - Rotten Bun"] = {
90586,
},
["Zin'rokh der Weltenzerstörer"] = {
90608,
},
["Kette aus kleinen rosa Perlen"] = {
90609,
},
["Kästchen mit winzigen Glastierchen"] = {
90610,
},
["Gesprungene Kristallphiole"] = {
90611,
},
["Szepter von Xavius"] = {
90612,
},
["Windspiel der Kaldorei"] = {
90614,
},
["Fourth and Goal: Character Earthquake"] = {
90615,
},
["Königin Azsharas Morgenmantel"] = {
90616,
},
["Gefiederter Raptorenarm"] = {
90617,
},
["Bösartiger urtümlicher Fisch"] = {
90618,
},
["Enormous Gyreworm State"] = {
90620,
},
["Goldkönig"] = {
90621,
},
["Winziger Bronzeskorpion"] = {
90622,
},
["Falling Rock, Anim 0"] = {
90624,
},
["Enormous Gyreworm Spawn/Death"] = {
90627,
},
["Enormous Gyreworm Transform"] = {
90629,
},
["Fourth and Goal: Panicked Citizen Invis"] = {
90636,
},
["Fuchswelpe"] = {
90637,
93698,
93699,
},
["Ruby Crystal Cluster Interaction"] = {
90644,
},
["Summon Fallen Flamekin"] = {
90645,
},
["AOE Kill Credit"] = {
90646,
1215758,
},
["Summon Whirlpool Camera Bunny"] = {
90648,
},
["Whirlpool Camera Timer"] = {
90649,
},
["Generic Loot FX - Quest Zone-Specific 1 Vision Required"] = {
90650,
},
["Zu naher Rückstoß"] = {
90658,
},
["Schwerer Schlag"] = {
90662,
285255,
328003,
},
["Too Close Knockback Effect"] = {
90663,
},
["Vortex Water Splash"] = {
90670,
},
["Create Flamefly"] = {
90672,
},
["Wässriger Schild"] = {
90677,
},
["Morgenabends Segen"] = {
90679,
90685,
},
["Throw Food Targeting - Murloc"] = {
90681,
},
["Kitzplosion"] = {
90686,
},
["Schlachtstandarte der Wächter von Baradin"] = {
90687,
90718,
},
["Schlachtstandarte von Höllschreis Hand"] = {
90688,
90725,
},
["Janets Heilung"] = {
90694,
},
["Janets Erneuerung"] = {
90696,
},
["Launch Arcane Sphere"] = {
90701,
},
["Janets heilige Pein"] = {
90702,
},
["Arkane Abstoßung"] = {
90709,
188006,
196028,
210817,
392075,
1223800,
1223801,
},
["Summon Tarren Mill Camera"] = {
90713,
},
["Tarren Mill Camera"] = {
90714,
},
["Schlägel von Steingardist Mur'og"] = {
90720,
},
["Grauer Kerzenstummel"] = {
90728,
},
["Rostiges Steakmesser"] = {
90730,
},
["Szepter von Nekros Schädelberster"] = {
90732,
},
["Vortex Blackout"] = {
90733,
},
["Grimmige Wolfsfigur"] = {
90734,
},
["Feld der Wiederherstellung"] = {
90736,
},
["Vortex Teleport"] = {
90740,
},
["Fire Patch"] = {
90743,
90751,
90752,
},
["Cancel Vortex Water Splash"] = {
90748,
},
["Lavapfütze"] = {
90754,
145621,
145622,
229402,
370034,
370036,
370042,
370049,
393562,
393563,
396748,
401368,
401374,
404848,
412199,
447917,
449337,
454810,
458662,
464198,
},
["Verderbnis läutern"] = {
90757,
196669,
262558,
267768,
269373,
269406,
1295157,
},
["Brennende Klingen"] = {
90759,
185839,
185840,
185841,
201077,
224603,
240280,
241970,
241972,
406163,
452408,
453177,
1245654,
},
["Ride Confiscated Artillery"] = {
90763,
},
["Verdauungssaft"] = {
90765,
},
["Hovering Anim State"] = {
90766,
},
["Verdauungskorrosion"] = {
90782,
},
["Vortex Exit"] = {
90784,
},
["Pet Flight"] = {
90786,
},
["Transform: Wisp"] = {
90793,
},
["Seat 04"] = {
90796,
90797,
91662,
91663,
},
["Released Highborne"] = {
90798,
},
["Reverse Cast Ride ARTILLERY SPECIAL"] = {
90799,
},
["Summon Artillery Vehicle"] = {
90800,
},
["Digestive Screen Effect 1"] = {
90803,
},
["Digestive Screen Effect 2"] = {
90804,
},
["Digestive Screen Effect 3"] = {
90805,
},
["Summon Personal Guardian (Hargoth)"] = {
90813,
},
["The New You: Cat's Mark - Gappy Silvertooth"] = {
90814,
},
["Isorath Squad Team Aura"] = {
90815,
},
["The New You: Cat's Mark - Szabo"] = {
90816,
},
["Earth Ring Team Broadcast"] = {
90817,
},
["The New You: Cat's Mark - Missa Spekkies"] = {
90818,
},
["Flammender Schild"] = {
90819,
90830,
},
["Summon Personal Guardian (Jalara)"] = {
90820,
},
["Summon Personal Guardian (Duarn)"] = {
90822,
},
["Summon Personal Guardian (Mylra)"] = {
90823,
},
["Teuflische Peitsche"] = {
90831,
},
["Glasierte Lehmkachel"] = {
90832,
},
["Trinkschädel"] = {
90833,
},
["Gedankenfiederer"] = {
90842,
},
["Kopfputz des ersten Schamanen"] = {
90843,
172459,
},
["Prismatisch"] = {
90847,
243775,
252905,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Fußkette mit goldenen Glöckchen"] = {
90853,
},
["Visionär"] = {
90854,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Geschnitzte Harfe aus exotischem Holz"] = {
90860,
},
["Seltsamer silberner Briefbeschwerer"] = {
90861,
},
["Szepter der Nathrezim"] = {
90864,
},
["Ruf der Banshee"] = {
90871,
90976,
},
["Carried by Banshee"] = {
90873,
90874,
},
["Hooked Net Summon Effect"] = {
90882,
},
["Hooked Net Summon Trigger"] = {
90883,
},
["Geisterstunde"] = {
90885,
90887,
},
["Item - Proc Haste Rating"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
95763,
},
["Geisterstundenglas"] = {
90888,
},
["Furor der Irdenen"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Kuss des Todes"] = {
90895,
105582,
151384,
241798,
336133,
345267,
1303585,
},
["Finsternisranken"] = {
90896,
90898,
90899,
},
["Blick der Banshee"] = {
90903,
},
["Steaming"] = {
90911,
},
["Quest Credit: Hargoth"] = {
90922,
},
["Quest Credit: Jalara"] = {
90926,
},
["Weltenbezwinger"] = {
90927,
},
["Quest Credit: Duarn"] = {
90934,
},
["Quest Invisibility 17"] = {
90940,
},
["Quest Credit: Mylra"] = {
90942,
},
["Item - Proc Stacking Spell Power"] = {
90943,
91031,
92326,
},
["Ogre Mage Diving Helmet(s)"] = {
90948,
},
["Tote Winde"] = {
90953,
90985,
90986,
},
["Barocke Schwertscheide"] = {
90968,
},
["Cancel Invisibility Detection"] = {
90969,
},
["Spirit Absorb"] = {
90971,
},
["Feiner Kristallkandelaber"] = {
90974,
},
["Würdevolles Porträt"] = {
90975,
},
["Summon Spiritspeaker"] = {
90977,
},
["Ankunft der Naaru"] = {
90983,
91752,
},
["Die letzte Reliquie von Argus"] = {
90984,
},
["Beschlagener Elekktreibstock"] = {
90987,
},
["Komplizierter Schatztruhenschlüssel"] = {
90988,
},
["Hymne der Macht"] = {
90989,
90992,
},
["Crescendo des Leidens"] = {
90996,
91002,
91003,
},
["Bartaxt aus Niffelvar"] = {
90997,
},
["Gesang der Trauer"] = {
90998,
},
["Düstere Magie"] = {
91007,
92318,
},
["Skramasax"] = {
91008,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Zündzeug"] = {
91012,
},
["Zeitwurzel"] = {
91013,
},
["Zahnbesetzte Umhangfibel"] = {
91014,
},
["Seelenkraft"] = {
91019,
195147,
1315556,
},
["Schwäche finden"] = {
91021,
91023,
107988,
109742,
109744,
316219,
316220,
1264521,
},
["Combat Check Aura"] = {
91022,
},
["Item - Proc Mastery"] = {
91025,
92322,
177085,
177098,
},
["Erkenntnis des Herzens"] = {
91027,
92325,
},
["Urteil des Herzens"] = {
91041,
92328,
},
["Kampfmagie"] = {
91047,
},
["Ziel auswählen"] = {
91055,
166573,
166947,
},
["Summon Twilight Hatchling"] = {
91058,
},
["Bloody Explosion - Hands"] = {
91061,
},
["Mau'ari beschwören"] = {
91073,
},
["Rachsüchtiger Irrwisch"] = {
91075,
91076,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Jujuraserei"] = {
91082,
},
["Dornenhalskette"] = {
91084,
},
["Goblinische Hosentaschenbombe platzieren"] = {
91085,
},
["Protodrachenskelett"] = {
91089,
},
["Update Phase Shift (Current Target)"] = {
91098,
},
["Verrottende Galle"] = {
91099,
167533,
167534,
167535,
},
["Schäumende Magensäure"] = {
91100,
},
["Flammenwerferstrahl"] = {
91101,
},
["Digestive Burst"] = {
91105,
91109,
},
["Artillery Impact"] = {
91108,
},
["Cosmetic - Xplosion"] = {
91117,
148006,
},
["Cosmetic - Immolation (Whole Body) 20 Sec"] = {
91119,
},
["Tektonische Erschütterung"] = {
91121,
212989,
},
["Disable Flying Mounts"] = {
91124,
},
["Infantryman KC Dummy"] = {
91126,
},
["Summon Old God Brain"] = {
91131,
},
["Abdruck eines Krakententakels"] = {
91132,
},
["Spinnenartige Sonnenuhr"] = {
91133,
},
["Leviathan"] = {
91135,
179830,
},
["Weisheit des Leviathans"] = {
91136,
429221,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Läuternde Tränen"] = {
91138,
91139,
91140,
},
["Schlachthymne"] = {
91141,
},
["Strömende Schlachthymne"] = {
91143,
},
["Regengesang"] = {
91144,
},
["Infantryman Suicide"] = {
91146,
},
["Segen von Isiset"] = {
91147,
91149,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Restricted Enable Flying Mounts"] = {
91151,
},
["Wache Seele"] = {
91155,
},
["Self Stun Forever - Cower Emote"] = {
91166,
},
["Szepter von Nezar'Azret"] = {
91170,
},
["Teleport to Yeti Cave"] = {
91178,
},
["Yeti Ambush"] = {
91183,
},
["Geerdete Seele"] = {
91184,
92332,
},
["Verseuchter Rubinring"] = {
91188,
},
["Yeti Knockdown"] = {
91190,
},
["Scheußliche Herzschachtel"] = {
91191,
},
["Lichtmuster"] = {
91192,
},
["Item - Proc Intellect"] = {
91193,
126268,
138896,
146183,
},
["Cosmetic - Stealth Anims"] = {
91194,
},
["Simsstein mit sechs Klauen"] = {
91197,
},
["Weisheit des Veteranen"] = {
91198,
},
["Yeti Cave - Teleport Timer Aura"] = {
91204,
},
["Krug mit Jormungarblut"] = {
91209,
},
["Zerknittertes Fahnenband des Wesirs"] = {
91211,
},
["Segen des Alten Gottes"] = {
91214,
},
["Puzzlebox des Yogg-Saron"] = {
91215,
},
["Silberkris des Korl"] = {
91219,
},
["Kriegsschlägel von Brandauge"] = {
91221,
},
["Stachelverbundstulpen von Zorneshammer"] = {
91223,
},
["Wort von Kaiserin Zoe"] = {
91224,
},
["Szepter der Bronzebart"] = {
91225,
},
["Die Tochter des Gastwirts"] = {
91226,
94719,
94727,
255210,
},
["Stab des Zaubererthans Thaurissan"] = {
91227,
},
["Gemeiner Kick"] = {
91233,
},
["Waltz Right In: Beam to Left Hand"] = {
91234,
},
["Waltz Right In: Beam to Breath"] = {
91235,
},
["Waltz Right In: Beam to Chest"] = {
91236,
},
["Waltz Right In: Beam to Base"] = {
91237,
},
["Wintergrasp - Inactive Enable Flying Mounts"] = {
91262,
},
["Fallen sprengen"] = {
91263,
},
["Summon Earthen Ring Gryphon"] = {
91271,
},
["Transition Restricted Enable Flying Mounts"] = {
91276,
},
["Brennende Seele"] = {
91277,
144689,
144690,
204754,
216040,
216041,
274289,
280012,
352325,
352572,
},
["Feuermagenchili"] = {
91278,
91279,
},
["Kurier der Wildhämmer begleiten"] = {
91281,
91282,
},
["Wintergrasp - Active Enable Flying Mounts"] = {
91285,
},
["Ehrenabzeichen von Ramkahen"] = {
91290,
},
["Eierschale"] = {
91296,
91308,
},
["Cosmetic - Sit (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
91298,
},
["Feuerblüte beschwören"] = {
91301,
},
["Summon Frost Blossom"] = {
91302,
},
["Bekehrung"] = {
91303,
},
["Mystisches Ei"] = {
91305,
91306,
91310,
91311,
},
["Höhnende Schatten"] = {
91307,
},
["Ungutes Gefühl"] = {
91315,
},
["Verehren"] = {
91317,
},
["Betreten des Schlachtfeldes"] = {
91318,
309649,
},
["Inneres Auge"] = {
91320,
92329,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Blinder Fleck"] = {
91322,
92331,
},
["Schattenhafte Berührung"] = {
91324,
},
["Schattenvortex"] = {
91325,
119927,
119928,
150146,
218419,
218426,
},
["Finstere Gebete"] = {
91331,
},
["Summon Drek'thar/Crew"] = {
91332,
},
["Schweres Haben"] = {
91336,
},
["Nahrungsergänzungsmittel"] = {
91338,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Segen des Gezeitenjägers"] = {
91340,
},
["Winzige Schieferspinne"] = {
91343,
},
["Kampf!"] = {
91344,
},
["Begünstigt"] = {
91345,
},
["Polarisierung"] = {
91351,
91352,
},
["Item - Proc Haste On Crit"] = {
91353,
92056,
},
["Aid of the Frostwolf Camera"] = {
91354,
},
["Verhängnis"] = {
91355,
},
["Summon Aid of the Frostwolf Camera"] = {
91356,
},
["See Decorations in Kirthaven"] = {
91359,
},
["Summon Drek'Thar/Crew"] = {
91360,
},
["Item - Proc Strength"] = {
91361,
91814,
91817,
92346,
126583,
138701,
138871,
146247,
146251,
148901,
},
["Stoppen"] = {
91362,
248417,
248457,
404746,
459315,
1233982,
},
["Ermutigt"] = {
91363,
91364,
91365,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Summon Phaoris"] = {
91367,
91630,
},
["Auge der Verdammnis"] = {
91368,
91370,
},
["Summon Nadun"] = {
91372,
},
["Rad"] = {
91373,
},
["Kampfstärke"] = {
91374,
91376,
},
["Summon Post-Orsis Event Camera"] = {
91377,
},
["Cosmetic - Shaman Unleash Frost State"] = {
91378,
},
["Post-Orsis Master"] = {
91379,
},
["Forcecast Post-Orsis Master"] = {
91380,
},
["General Trigger Self"] = {
91382,
},
["Ring 1"] = {
91384,
},
["Ring 2"] = {
91385,
},
["Ring 3"] = {
91386,
},
["Reset Ring List"] = {
91389,
},
["Cosmetic - Custom 01 State (Self)"] = {
91390,
},
["Lilith Summon Controller"] = {
91391,
},
["Summon Lilith"] = {
91393,
},
["Verwandlung in einen Agenten des SI:7"] = {
91395,
},
["SI:7 Operative Transform"] = {
91396,
},
["Water!"] = {
91399,
},
["Wasser anbieten"] = {
91400,
256172,
},
["Cloak"] = {
91410,
},
["Enthauptung"] = {
91414,
},
["Ping Vehicle"] = {
91417,
104508,
105131,
115050,
183118,
267295,
339176,
},
["Completion"] = {
91422,
},
["Teleport Timer Aura"] = {
91424,
},
["Smoke From Fire Fast"] = {
91462,
110942,
},
["Cosmetic - Immolation (Whole Body) Until Canceled"] = {
91512,
},
["Dunkle Berührung"] = {
91522,
},
["Teleport Harrison"] = {
91534,
91570,
},
["Fire From the Sky Initialize"] = {
91549,
},
["Schlüssel für den Hot Rod"] = {
91551,
},
["Ping Camera"] = {
91552,
93998,
94058,
94140,
97267,
97654,
97730,
102858,
},
["Stinkwolke"] = {
91554,
},
["Summon Beam Target"] = {
91558,
97416,
97780,
98568,
105995,
202003,
},
["Player Summon Beam Target"] = {
91560,
},
["Schreddergeschoss"] = {
91571,
130162,
130629,
133704,
282537,
282538,
1253131,
1253132,
},
["Helix Chest Bomb Emote"] = {
91572,
},
["Zerstörergeschoss"] = {
91574,
},
["Summon Darnell"] = {
91576,
91938,
92229,
},
["Loot Cannon Powder Ping"] = {
91586,
},
["Force Cannon Powder"] = {
91587,
},
["Summon The Bloody Wave (NPC)"] = {
91588,
},
["General Trigger (Override Points) (AE)"] = {
91589,
195331,
295385,
413171,
},
["General Trigger (Override Points)"] = {
91590,
132677,
},
["Summon Old Puttery"] = {
91591,
},
["Force Cast Summon the Bloody Wave"] = {
91592,
},
["Wedding Phase Aura"] = {
91594,
},
["Auftanken"] = {
91595,
},
["Switch Passenger 1 to Seat (Override Points)"] = {
91596,
},
["Wrap-up"] = {
91597,
},
["Teleport Player - Final"] = {
91598,
},
["Fail Quest"] = {
91599,
},
["Neferset Defiler"] = {
91600,
},
["Instant Boulder Poof Spawn"] = {
91601,
},
["Kill Credit - Race 1"] = {
91602,
},
["Subject Nine: Gizmo Helmet"] = {
91603,
},
["Rennstreckenplan"] = {
91605,
},
["Summon Stormpike Apocalypse"] = {
91608,
},
["Stormpike Apocalypse Camera"] = {
91609,
},
["Zakahns Schlangen"] = {
91614,
},
["Verändertes Tier"] = {
91615,
},
["Global Thermonuclear War"] = {
91617,
},
["Arcane Barrage (Impact)"] = {
91618,
},
["The Lightning and the Thunder"] = {
91619,
},
["Force Cast Fail Quest"] = {
91621,
},
["Fade to Black - DGK"] = {
91627,
101901,
},
["Summon High Council Event Camera"] = {
91628,
},
["Stormpike Apocalypse"] = {
91632,
91648,
},
["Earthsurge"] = {
91633,
},
["Summon High Priest"] = {
91634,
},
["Summon High Commander"] = {
91635,
},
["Summon Magruder"] = {
91636,
},
["Summon Pixin"] = {
91637,
},
["Summon Goblin Pocket Nuke"] = {
91638,
91640,
91641,
91642,
},
["Quest Invisibility Detection 10"] = {
91639,
102595,
},
["Summon Vizier"] = {
91643,
},
["High Council Master"] = {
91645,
},
["Sonnenblume pflanzen"] = {
91646,
},
["Totemüberladung"] = {
91647,
387145,
387146,
387147,
387148,
},
["Speier pflanzen"] = {
91649,
257184,
},
["Frightened Provincial Soldier"] = {
91650,
92999,
},
["Progress Bar"] = {
91651,
92259,
92321,
92597,
92598,
},
["Forcecast High Council Master"] = {
91653,
},
["Summon Skyshredder Landing Bunny"] = {
91654,
},
["Forcecast Fade to Black Current Target"] = {
91656,
},
["Ride Skyshredder Landing Bunny"] = {
91666,
},
["Lilith's Demonstration"] = {
91667,
},
["Instabile Stärke"] = {
91668,
},
["Skyshredder Landing Eject, Passenger 1"] = {
91669,
},
["Skyshredder Eject Aura, Passenger 1"] = {
91670,
},
["Lilith's Demonstration (Final Blow)"] = {
91671,
},
["Landing Impact Visual"] = {
91672,
},
["Eitrige Spucke"] = {
91677,
},
["Flintlocke Cannon Prep Teleport"] = {
91679,
},
["Create Lawnmower"] = {
91680,
},
["Flintlocke Cannon Prep Stun"] = {
91681,
},
["Flintlocke Cannon Trigger"] = {
91682,
},
["Fahrzeug des Botanikers erschaffen"] = {
91683,
},
["Trapped Upside Down"] = {
91684,
},
["Flintlocke Cannon Flying Effect"] = {
91685,
},
["Ice Block"] = {
91686,
240133,
},
["Solarkraft gewinnen"] = {
91687,
94068,
},
["Solarkraft erschaffen"] = {
91688,
},
["Personal Invisibility - Yeti Cave"] = {
91691,
},
["Coffer Shield Camo"] = {
91694,
},
["Present Egg"] = {
91696,
},
["Frierenden Goblin führen"] = {
91698,
},
["Felsnuss pflanzen"] = {
91704,
},
["Sun Sphere"] = {
91707,
},
["Summon Envoy"] = {
91708,
},
["Forcecast Summon Envoy"] = {
91709,
},
["Schlingranke pflanzen"] = {
91710,
},
["Flintlocke Cannon Trigger 2"] = {
91725,
},
["Schnittersturmangriff"] = {
91726,
},
["Hochdruckschlag"] = {
91727,
},
["Forcecast Cannon Prep"] = {
91729,
},
["Obsidianlegierung"] = {
91731,
},
["Explosive Suicide"] = {
91738,
},
["Zombie erschaffen"] = {
91739,
210130,
210141,
210158,
410266,
},
["Create Goal Stalker"] = {
91740,
},
["Quell des Wissens"] = {
91743,
},
["Coffer of Promise Completion Event"] = {
91746,
91882,
},
["Windspiel"] = {
91749,
},
["Sonnensaftcheat"] = {
91750,
},
["Sicht des Ersten Schamanen"] = {
91751,
},
["Letzte Reliquie"] = {
91753,
},
["Den Segen des Alten Gottes empfangen"] = {
91754,
},
["Flüstern"] = {
91756,
170992,
170993,
180980,
180981,
216716,
216717,
300259,
},
["Tyrandes Lieblingspuppe"] = {
91757,
},
["Signal Flare Camo"] = {
91758,
105945,
},
["Skyshredder Explosion"] = {
91759,
},
["Transformation durchleben"] = {
91760,
},
["Knochen der Transformation"] = {
91761,
},
["Collier der einhundert Magi"] = {
91762,
},
["Accept Spells"] = {
91763,
},
["See Invis 11"] = {
91764,
},
["See Invis 12"] = {
91765,
},
["Silberner Schriftrollenbehälter"] = {
91766,
},
["See Invis 13"] = {
91767,
},
["Signal Flare 01"] = {
91770,
},
["Irrwischgestalt"] = {
91771,
144297,
241849,
241980,
242111,
242112,
267275,
267448,
},
["Irrwischamulett"] = {
91773,
},
["Signal Flare 01 Kill Credit"] = {
91774,
},
["Sandburg"] = {
91775,
},
["Tirisfal Guardian Aura"] = {
91777,
},
["Klauenfeger"] = {
91778,
144445,
166774,
176256,
177130,
1278150,
},
["Katzenstatuette mit Smaragdaugen"] = {
91779,
},
["Skarabäushalskette aus Speckstein"] = {
91780,
},
["Signal Flare 02"] = {
91781,
},
["Winziges Oasenmosaik"] = {
91782,
},
["Signal Flare 03"] = {
91783,
},
["Signal Flare 02 Kill Credit"] = {
91784,
},
["Graviertes Krummsäbelheft"] = {
91785,
},
["Ziel würgen"] = {
91786,
},
["Flintlockes Sprengstoff platzieren"] = {
91787,
},
["Kanope"] = {
91790,
},
["Skizze eines Wüstenpalastes"] = {
91792,
},
["Franclorn Schmiedevaters Pfeife"] = {
91793,
},
["Signal Flare 03 Kill Credit"] = {
91794,
},
["Skyshredder Cosmetic Explosion"] = {
91795,
},
["Monströser Hieb"] = {
91797,
155033,
283091,
},
["Torkelnder Ansturm"] = {
91802,
91807,
264951,
264952,
264956,
319266,
},
["Abandon Spell"] = {
91808,
262803,
},
["Schlächter"] = {
91810,
166147,
},
["Ungestüm"] = {
91813,
100803,
},
["Geschmolzener Schild"] = {
91815,
91819,
1217811,
1217813,
},
["Zornesherz"] = {
91816,
92345,
},
["Three if by Air Completion Event"] = {
91818,
},
["Rennen gegen den Tod"] = {
91821,
92342,
},
["Shadow Teleport"] = {
91823,
91854,
},
["Defense of Nahom Credit"] = {
91824,
},
["Forcecast Defense of Nahom Credit"] = {
91825,
},
["Completion Check"] = {
91826,
104507,
},
["Kilram's Chop"] = {
91827,
},
["Freude des Sieges"] = {
91828,
296757,
1240173,
},
["Fixate Targeting"] = {
91831,
97487,
},
["Schwarzer Furor"] = {
91832,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Ghul erschaffen"] = {
91834,
},
["Geschmiedeter Furor"] = {
91836,
},
["Eitriges Bollwerk"] = {
91837,
},
["Summon Molten Slag"] = {
91839,
91841,
91842,
91843,
},
["Grundy Goes Berserk"] = {
91844,
},
["Life Savings: Quest Complete"] = {
91847,
},
["Faceless Transformation"] = {
91848,
},
["Griff des Todes"] = {
91849,
155100,
158732,
},
["Create Glacier Ice"] = {
91850,
},
["Holding a Bouquet"] = {
91852,
},
["Wearing a Wreath"] = {
91855,
},
["Sense der Unterbrechung"] = {
91856,
},
["Überladener Energiegenerator"] = {
91857,
91858,
},
["Summon Marshal Redpath"] = {
91873,
},
["Wedding Fight Phase Aura"] = {
91875,
},
["Summon Valdred Moray"] = {
91876,
},
["Summon Ranger Captain"] = {
91877,
},
["Summon Rangers"] = {
91878,
},
["Arkaner Kurzschluss"] = {
91879,
},
["Rocking Out with Lute"] = {
91920,
},
["Neferset Ambush Threat"] = {
91934,
},
["Slumped Over"] = {
91935,
},
["Frak's Flamethrower"] = {
91940,
91943,
},
["Flamethrower Stream 2.0"] = {
91941,
},
["Select Scarlet Corpse"] = {
91942,
},
["Smoke From Fire Slow, Large"] = {
91946,
},
["Wedding Celebration Phase Aura"] = {
91949,
},
["Kill Credit and Phase Update"] = {
91955,
},
["Summon Fall of Neferset Camera"] = {
91956,
},
["Ping Signal Flare"] = {
91957,
},
["Signal Flare 01 - Current Target"] = {
91958,
},
["Krazzworks Zeppelin Blackout"] = {
91959,
},
["Signal Flare 02 - Current Target"] = {
91960,
},
["Summon Falling Immortal"] = {
91961,
},
["Teleport to Krazzworks Attack Zeppelin"] = {
91962,
},
["Signal Flare 03 - Current Target"] = {
91963,
},
["Forcecast Summon Falling Immortal"] = {
91964,
},
["Ping Fall of Neferset City Camera"] = {
91967,
},
["Forcecast Ping Fall of Neferset City Camera"] = {
91968,
},
["Der Tod scheidet uns"] = {
91969,
},
["Legionäre von Ramkahen beschwören"] = {
91972,
},
["Forcecast Summon Ramkahen Legionnaires"] = {
91973,
},
["Summon High Commander Kamses"] = {
91974,
},
["Forcecast Summon Kamses"] = {
91975,
},
["Tickers Sprengstoff platzieren"] = {
91976,
},
["Ungebetener Gast"] = {
91977,
340857,
},
["tickerexplosion"] = {
91980,
},
["Ticker Bomb Invis Removal"] = {
91981,
},
["Teleport to Highbank"] = {
91984,
},
["Create Spitter Target"] = {
91988,
},
["Jujuinstinkt"] = {
91991,
},
["Jujuheilung"] = {
91992,
},
["Schild des Rufers"] = {
92001,
},
["Schusselig"] = {
92002,
},
["Wirbelnder Dampf"] = {
92007,
},
["Kondensierender Dampf"] = {
92008,
},
["Eiskalter Dampf"] = {
92011,
},
["Kondensierung"] = {
92013,
92017,
92021,
171060,
},
["Kondensieren"] = {
92014,
92016,
92018,
92020,
92029,
92031,
},
["Remove Condense Aura"] = {
92015,
92019,
92030,
},
["Umschließende Schatten"] = {
92023,
},
["Löschpulver"] = {
92026,
},
["Cancel Trap Aura"] = {
92028,
},
["Anderen sofort töten"] = {
92032,
126810,
147153,
223636,
1287274,
},
["Generic Quest Invisibility 7 (Vehicle)"] = {
92034,
},
["Dampfanimus"] = {
92038,
},
["Fixate OnHit Passive"] = {
92039,
92040,
92041,
},
["Macht des Fokus"] = {
92045,
},
["Quest Invisibility Detection 11"] = {
92046,
102613,
105098,
105674,
},
["Schattenleiter"] = {
92051,
92053,
239084,
239085,
},
["Herold der Verdammnis"] = {
92052,
92087,
144201,
},
["Zahnrad aufgespürt!"] = {
92055,
},
["Summon Cenarius Event Camera"] = {
92064,
},
["Letzter Schlüssel"] = {
92069,
92091,
92093,
},
["Item - Proc Agility"] = {
92070,
126552,
138700,
146309,
146311,
148895,
148904,
150233,
226990,
},
["Geschickt"] = {
92071,
},
["Gravitationskern"] = {
92075,
92076,
},
["Firing Squad Completion Event"] = {
92082,
},
["Seuchengas"] = {
92084,
262252,
279769,
279776,
},
["Anmut"] = {
92085,
92089,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Gunst des Herolds"] = {
92088,
},
["Gunst"] = {
92090,
304198,
},
["Lifebinder Foci - Off"] = {
92092,
},
["Auge der Rache"] = {
92094,
92096,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Gedankengeschwindigkeit"] = {
92098,
92099,
},
["Giftige Mischung"] = {
92100,
},
["Fluss des Todes"] = {
92104,
},
["Rücksichtsloses Gemetzel"] = {
92108,
},
["Lifebinder Foci - Red"] = {
92109,
},
["Nefarious Conductor Linked"] = {
92110,
},
["Alptraumelixier"] = {
92113,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Lifebinder Foci - Twilight"] = {
92115,
},
["Zündung"] = {
92118,
92119,
92121,
92128,
92129,
92131,
92134,
165979,
246261,
254480,
254482,
256927,
256931,
256932,
256963,
256970,
256973,
256976,
256978,
257013,
257076,
428598,
428600,
428601,
1254336,
1254338,
1254756,
1270918,
},
["Vanessa's Blackout Aura"] = {
92120,
},
["Enigma"] = {
92123,
219247,
219335,
1224854,
},
["Fieser Plan"] = {
92124,
92349,
},
["Verdreht"] = {
92126,
92351,
},
["Summon Ysera"] = {
92130,
99881,
},
["Circle of Life Preparation"] = {
92132,
},
["Summon Jarod"] = {
92133,
},
["Summon Presence of Cenarius"] = {
92136,
},
["Summon Goldrinn"] = {
92138,
},
["Stab von Ammunae"] = {
92139,
},
["Summon Aviana"] = {
92140,
},
["Summon Twilight Dragons"] = {
92142,
},
["Quality Construction: Oil Leak"] = {
92143,
},
["Feuriges Schlitzen"] = {
92144,
183268,
1249338,
},
["Anhänger des Skarabäussturms"] = {
92145,
},
["Skarabäussturm"] = {
92146,
94037,
94038,
},
["Alexstrasza Humanoid Transform"] = {
92147,
},
["Szepter von Azj'Aqir"] = {
92148,
},
["Mole Machine Anim"] = {
92149,
},
["Cenarius Event Master"] = {
92151,
},
["Forcecast Cenarius Event Master"] = {
92152,
},
["Ultramarinblaue Qirajipanzerdrohne"] = {
92155,
},
["Cancel Phase - Zone-Specific 02"] = {
92156,
},
["Kürbisbombe pflanzen"] = {
92157,
},
["Restore All Mana"] = {
92158,
},
["Kürbisexplosion"] = {
92159,
},
["Pips Maulwurfmaschine fahren"] = {
92160,
92161,
92247,
},
["Mental vorbereitet"] = {
92162,
},
["Krummsäbel des Sciroccos"] = {
92163,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Gehärteter Panzer"] = {
92166,
128406,
129787,
144203,
256069,
265169,
275082,
275186,
296650,
296861,
297240,
297299,
300672,
330500,
366202,
389258,
389271,
423323,
445528,
448050,
450447,
1232738,
},
["Save Current HP"] = {
92167,
},
["Ring des Kindkaisers"] = {
92168,
},
["Alptraumflammen"] = {
92169,
92171,
},
["Set Saved HP"] = {
92170,
},
["Carzinisierungsanpassung"] = {
92174,
92175,
},
["Calen Humanoid Transform"] = {
92178,
},
["Bleiplatten"] = {
92179,
92184,
92185,
},
["Item - Proc Armor"] = {
92180,
126237,
126534,
},
["Apply Quest Invis Zone 25"] = {
92181,
},
["Detect: Quest Invis Zone 25"] = {
92183,
},
["Unglaubliche Seelenstärke"] = {
92186,
92187,
1256126,
},
["Klingenmeister"] = {
92199,
92200,
133969,
202628,
202631,
202633,
},
["Force Ride to Blackrock"] = {
92204,
},
["Duellant"] = {
92205,
92207,
92208,
141153,
141751,
},
["Item - Proc Dodge"] = {
92209,
},
["Icicle Targeting"] = {
92210,
},
["Erinnerung an die Unverwundbarkeit"] = {
92213,
92357,
},
["Abbild der Unsterblichkeit"] = {
92222,
},
["Entartung erschaffen"] = {
92228,
},
["Cosmetic - Yellow Arrow (Mod Aura Vision 1)"] = {
92230,
},
["Spektralross"] = {
92231,
},
["Tektonische Verschiebung"] = {
92233,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Wurmdrehung"] = {
92235,
92355,
},
["Item - Proc Mastery Below 35%"] = {
92236,
92356,
},
["Summon Tarindrella Aura"] = {
92237,
},
["Summon Tarindrella"] = {
92238,
99021,
},
["Tarindrella Guardian Aura"] = {
92239,
},
["Dichtungsband"] = {
92245,
},
["Ruf des Lebens"] = {
92249,
383133,
383135,
},
["Kristallsturm"] = {
92251,
92265,
92300,
92301,
92305,
92306,
197798,
},
["Stärke 90"] = {
92252,
},
["Stärke 70"] = {
92253,
},
["Increased Resilience 400"] = {
92254,
},
["Intelligenz 90"] = {
92255,
92260,
},
["Intelligenz 70"] = {
92256,
92261,
},
["Beweglichkeit 90"] = {
92257,
},
["Beweglichkeit 70"] = {
92258,
},
["Pips Allzwecktauchhelm"] = {
92263,
},
["Item - Collecting Mana"] = {
92272,
},
["Spitter Highlight"] = {
92276,
},
["Spark"] = {
92279,
},
["Seril's Strikes"] = {
92280,
},
["Summon Statue Stalker"] = {
92281,
},
["Quest Bang"] = {
92282,
96766,
134265,
},
["Flag Night Elf Class Skill Tracker Quest"] = {
92298,
},
["Deathwing's Wall of Fire"] = {
92304,
},
["Group Taunt"] = {
92308,
},
["Deathwing Appears"] = {
92313,
},
["Worshipping Linked"] = {
92314,
},
["Notfallpoolpony"] = {
92317,
92335,
465122,
465123,
},
["Player Summon Camel Aura"] = {
92323,
},
["Summon Camel"] = {
92324,
},
["Gefallenen Fußsoldaten beschwören"] = {
92336,
},
["Gefallenen Grunzer beschwören"] = {
92337,
},
["Summon the Captain"] = {
92338,
},
["Schlingrankensamen erhalten"] = {
92339,
},
["Zufällige Schlingranke erschaffen"] = {
92340,
},
["Summon Cenarius"] = {
92347,
},
["Forcecast Summon Cenarius"] = {
92352,
},
["Forcecast Summon Cyclone"] = {
92354,
},
["Transform Meat"] = {
92365,
},
["Schützt Alexstrasza"] = {
92367,
},
["Summon Brann"] = {
92368,
},
["The Heart of the Matter Accept"] = {
92369,
},
["Orc Carrying Horde Crate"] = {
92372,
},
["Lebensstrahl"] = {
92374,
},
["Cyclone Effect"] = {
92377,
},
["Ride Magma Vehicle"] = {
92378,
92379,
},
["Bodenbruch"] = {
92381,
92383,
92393,
95669,
99944,
252629,
},
["+5k Wächter von Baradin"] = {
92385,
},
["-5k Wächter von Baradin"] = {
92386,
},
["Curing Ivveron"] = {
92388,
},
["Gildenpage"] = {
92395,
92396,
},
["Gildenherold"] = {
92397,
92398,
},
["Dampfventil"] = {
92399,
92401,
222091,
222092,
293602,
},
["Lebensexplosion"] = {
92402,
394139,
394144,
},
["Cosmetic - Loot Sparkles (3.00)"] = {
92406,
},
["Tarindrella's Nature Teleport"] = {
92420,
},
["Geschmolzene Magma"] = {
92424,
92425,
},
["Friersythiensamen erhalten"] = {
92434,
},
["Zufälligen Friessythiensack erschaffen"] = {
92435,
},
["Magma Trap Throw To Location"] = {
92438,
},
["Friersythie pflanzen"] = {
92440,
},
["Friersythienschuss"] = {
92441,
},
["Cenarius Entrance Dummy"] = {
92444,
},
["Forcecast Magma Trap Throw"] = {
92489,
},
["Todesexplosion"] = {
92490,
345623,
345624,
345625,
},
["Sonar Pulse Trigger"] = {
92519,
},
["Ysera Transform"] = {
92540,
},
["Sonarbombe"] = {
92553,
92557,
},
["Nightmare Slow"] = {
92559,
},
["Nightmare Aura"] = {
92563,
92565,
92566,
92567,
92568,
},
["Vergiftet"] = {
92564,
157564,
167407,
195479,
200752,
215302,
244526,
246086,
252936,
254137,
255317,
264783,
336564,
403252,
408072,
410714,
429926,
433700,
439903,
440299,
440327,
440330,
446849,
446852,
455209,
465605,
1218002,
1243452,
1266711,
1310360,
},
["Cancel Iverron Mod Aura Vision"] = {
92570,
},
["Biss der Natur beschwören"] = {
92573,
},
["Cannon Dead Fire State"] = {
92574,
},
["Quest - Break Icicle"] = {
92577,
},
["Portal nach Andorhal"] = {
92580,
92581,
},
["Summon Tortolla"] = {
92582,
},
["Cancel Nightmare Aura"] = {
92583,
},
["Cancel Nightmare Aura (Glubtok)"] = {
92584,
},
["Cancel Nightmare Aura (Helix)"] = {
92585,
},
["Cancel Nightmare Aura (Mechanical)"] = {
92586,
},
["Cancel Nightmare Aura (Ripsnarl)"] = {
92587,
},
["Summon Portal to Andorhal"] = {
92590,
92591,
},
["Forcecast Summon Tortolla"] = {
92592,
},
["Gigantic Splash"] = {
92593,
},
["Start Over"] = {
92595,
},
["Wiedergewonnenes Mana"] = {
92596,
},
["Sonar Aggro"] = {
92599,
},
["Ende des Alptraums"] = {
92603,
},
["Adrenalin"] = {
92604,
93822,
97238,
185997,
235667,
262200,
},
["Monstrosität erschaffen"] = {
92606,
},
["Destroy Shield"] = {
92607,
138903,
},
["Cancel Nightmare Elixir"] = {
92609,
},
["Schlachtzugskessel"] = {
92612,
92635,
92643,
92645,
92649,
},
["Summon Enforcer"] = {
92616,
},
["Summon Blood Wizard"] = {
92617,
},
["Summon Shadowguard"] = {
92618,
},
["Rückenschlitzer"] = {
92619,
159796,
206867,
},
["Backslash Targeting"] = {
92620,
},
["Zwielichtfeuerblitz"] = {
92621,
},
["Tödliche Klingen"] = {
92622,
},
["Life Savings: Last Chance Yacht Boarding Mortar - Cover"] = {
92629,
},
["Last Chance Yacht Boarding Mortar"] = {
92633,
},
["Großer Schlachtzugskessel"] = {
92652,
92654,
92688,
92712,
},
["Player Summon Gyrocopter Aura"] = {
92675,
93052,
},
["Nerven"] = {
92677,
},
["Abandon Vehicle"] = {
92678,
116559,
159424,
161563,
165117,
182693,
},
["Fläschchen des Schlachtzugs"] = {
92679,
},
["Forscher"] = {
92682,
},
["Neeeerv!"] = {
92685,
},
["Full Ride Credit"] = {
92686,
},
["Verärgerter Ausbruch"] = {
92700,
},
["Everything But the Kitchen Sink: Storm Hammer Toss"] = {
92705,
},
["Summon Imp Portal"] = {
92707,
},
["Summon Imp Missile"] = {
92708,
92709,
},
["Sky Mine Visual"] = {
92710,
},
["Dispersionssprint"] = {
92711,
},
["Schattengetränkt"] = {
92716,
92749,
},
["Tentacle One"] = {
92718,
},
["Tentacle Two"] = {
92719,
},
["Widerliche Plörre"] = {
92720,
92724,
92732,
92737,
92741,
},
["Zeugs abfeuern"] = {
92733,
92742,
92743,
92744,
92745,
},
["Explosives Zeug"] = {
92734,
},
["Von Dunkelheit umhüllt"] = {
92754,
92787,
},
["Aufseher Stillwasser erschaffen"] = {
92767,
},
["Rickets Ticker platzieren"] = {
92786,
},
["Churning Dirt"] = {
92788,
},
["Kristallformationsexplosion"] = {
92789,
},
["Summon Alabster Crystal"] = {
92791,
},
["Schattennebel"] = {
92792,
102054,
126433,
126443,
},
["Krazzkanone"] = {
92793,
},
["Seelentausch"] = {
92795,
312084,
312087,
312088,
347655,
386951,
399680,
},
["Untersuchungsspezialist"] = {
92806,
92807,
92808,
92809,
92810,
92811,
92812,
},
["Jolt Aura"] = {
92813,
},
["Flame Breath"] = {
92815,
},
["Batterie erschaffen"] = {
92816,
},
["Summon Celestite Crystal"] = {
92817,
},
["Summon Amethyst Crystal"] = {
92818,
},
["Summon Garnet Crystal"] = {
92819,
},
["Bomb Tick Sound"] = {
92825,
},
["Schwarze Flasche trinken"] = {
92828,
},
["Throw Black Bottle"] = {
92831,
92837,
},
["Quest Invis 23"] = {
92836,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Food Container"] = {
92845,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Fuelcell"] = {
92846,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Kaja'Cola Can"] = {
92847,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Pool Pony"] = {
92848,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Tire"] = {
92849,
},
["Zwielichtschlitzer"] = {
92851,
92852,
},
["Spionieren"] = {
92857,
1262722,
},
["Obelisk platzieren"] = {
92862,
93023,
93024,
93030,
},
["Obelisk"] = {
92871,
1252098,
1252633,
},
["Salzige Romanze"] = {
92895,
},
["Crazy Goggles"] = {
92906,
},
["Ping Brann"] = {
92911,
},
["Segen der Lebensbinderin"] = {
92916,
254042,
254097,
},
["Slime Imbued"] = {
92917,
},
["Finaler Schlag"] = {
92918,
409931,
},
["Summon Vermillion Vanguard"] = {
92932,
},
["Heimtückischer Schlag"] = {
92933,
152043,
},
["Pebble Escort Credit"] = {
92936,
},
["Gefühllosigkeit"] = {
92937,
},
["Degenstich"] = {
92945,
},
["Mutagen"] = {
92964,
93049,
176469,
176504,
178095,
178109,
},
["Ping Brann 02"] = {
92992,
},
["Health Trigger"] = {
93006,
},
["Rissschlag"] = {
93019,
250660,
250661,
250730,
250850,
251679,
251680,
251681,
329256,
329458,
329459,
335013,
355306,
355307,
355308,
362841,
},
["Lightning Impact State"] = {
93021,
},
["Place Obelisks"] = {
93025,
},
["Halls of Origination Completion Event"] = {
93026,
},
["Teleport Players"] = {
93027,
286090,
286114,
297567,
},
["Summon Twilight Sentry"] = {
93029,
93034,
93035,
},
["Zwielichtdonnerblitz"] = {
93044,
},
["Miasma der Verzweiflung"] = {
93045,
},
["Turn into Invisible Camera"] = {
93066,
},
["Get Our Boys Back Dummy"] = {
93072,
},
["Wasser von Elune"] = {
93073,
},
["Macht der Irdenen"] = {
93074,
},
["Flüstern des Djinns"] = {
93075,
},
["Geheimnisse der Tol'vir"] = {
93076,
},
["Karte der Architekten"] = {
93077,
},
["Rache der Wildhämmer"] = {
93078,
},
["Katastrophenplan der Dunkeleisenzwerge"] = {
93080,
},
["Launch Quest Aura"] = {
93081,
93216,
97328,
111623,
281530,
281531,
285139,
349791,
398575,
},
["Nerfbat"] = {
93082,
},
["Burgy Blackheart's Pirate Hat"] = {
93083,
},
["Tunnel zur Schattenschmiede"] = {
93084,
93087,
},
["Tunnel zum Domizil"] = {
93085,
93088,
},
["Tunnel zum Eingang"] = {
93086,
93089,
},
["Tied to a Chair"] = {
93090,
},
["Bürgi Schwarzherzens Hübscher Hut"] = {
93095,
},
["Erneuertes Leben"] = {
93097,
345497,
},
["Dünger gewinnen"] = {
93100,
},
["Fertilizer"] = {
93101,
},
["Dünger erschaffen"] = {
93102,
},
["Jujumuckis"] = {
93150,
},
["Jujufuror"] = {
93157,
},
["Jujufrost"] = {
93164,
},
["Dokumente des Schattenhammers"] = {
93167,
},
["Cosmetic - Stun Permanent (Freeze Anim - other)"] = {
93199,
110550,
},
["Umarmung des Lichts"] = {
93215,
95216,
239646,
247237,
253111,
253216,
412791,
423664,
423665,
423682,
425011,
425014,
452693,
1304508,
1304524,
1304525,
1304526,
1304529,
},
["Kampf gegen Windmühlen"] = {
93224,
93225,
},
["Letzter Atemzug"] = {
93229,
270723,
277944,
322967,
322968,
356241,
},
["Bucket Head"] = {
93230,
},
["Kick Impact"] = {
93235,
},
["Dormus Hold Camels Anim"] = {
93237,
},
["Leaking Guts"] = {
93244,
},
["Horn des Verräters"] = {
93248,
},
["Kamelschmettern"] = {
93249,
93252,
},
["Obelisk erschaffen"] = {
93253,
},
["Completion Event - Alliance"] = {
93268,
},
["Dormus' Wut"] = {
93269,
},
["Hunter Pet Exotic Marker (DND)"] = {
93273,
},
["Summon Taylor"] = {
93274,
125942,
130522,
150556,
},
["Ping Gilnean Crow"] = {
93275,
},
["Feuerhülle"] = {
93276,
},
["Zerreißender Sturm"] = {
93277,
},
["Summon Nazgrim"] = {
93300,
102498,
102948,
102954,
105974,
106181,
106192,
106409,
119719,
125717,
131468,
131592,
},
["Completion Event - Horde"] = {
93302,
},
["Zerstäuben"] = {
93306,
},
["Fargo Flintlocke Quest Invis A"] = {
93307,
},
["Fargo Flintlocke Quest Invis B"] = {
93308,
},
["Flintlocke in Harbor A (Prelude)"] = {
93309,
},
["Flintlocke in Harbor B (Seaplane)"] = {
93310,
},
["Anim Kit - Injured Orc"] = {
93314,
},
["Summon Spiked Tentacle Trigger"] = {
93315,
},
["Summon Spiked Tentacle"] = {
93316,
93317,
},
["Summon Flintlocke's Seaplane"] = {
93320,
},
["Summon Gyrocopter Exit Taxi"] = {
93323,
},
["Cosmetic - Stand Variation 1"] = {
93324,
},
["Sandsteindrache"] = {
93326,
},
["Erdbestattung"] = {
93327,
},
["Phiole der Sande"] = {
93328,
},
["Bear Roar"] = {
93330,
},
["Frostwirbel"] = {
93331,
93340,
159904,
},
["Finsternis"] = {
93333,
289862,
289865,
289868,
289871,
442395,
442495,
463606,
463607,
464258,
1237690,
1237691,
1239669,
1244606,
1244607,
1244861,
1245079,
1251008,
1251013,
1251015,
},
["Eisiger Schleier"] = {
93335,
388716,
388717,
388858,
},
["Zauberschutz der Einäscherung"] = {
93336,
},
["Champion von Ramkahen"] = {
93337,
},
["Swagger Walk"] = {
93338,
},
["Champion des Irdenen Rings"] = {
93339,
},
["Champion der Wächter des Hyjal"] = {
93341,
},
["Zuni Lvl 1 Trigger Aura"] = {
93342,
},
["After-Market Burners"] = {
93346,
},
["Champion von Therazane"] = {
93347,
},
["Brennende Erwiderung"] = {
93352,
},
["Open Tesseract Effect"] = {
93361,
},
["Champion des Wildhammerklans"] = {
93368,
},
["Tesseract Arc"] = {
93369,
},
["Blackout Timing Aura"] = {
93374,
},
["Dämon kontrollieren"] = {
93375,
93376,
},
["Zwielichtbruch"] = {
93377,
93378,
93379,
},
["Kältedurchdrungen"] = {
93381,
},
["Teleport to New Twilight Highlands Start"] = {
93390,
},
["Tesserakt schließen"] = {
93392,
},
["Crashed Seaplane FX"] = {
93393,
},
["Closed Tesseract Effect"] = {
93394,
},
["[DND] Love Heart - Generic"] = {
93397,
389296,
},
["Teleport Away"] = {
93416,
},
["Tugendhaftes Vorbild"] = {
93417,
93418,
},
["Update Zone Auras"] = {
93425,
118854,
245418,
269632,
309742,
309743,
344479,
},
["Umbranse Arc"] = {
93427,
},
["Umbranse State"] = {
93429,
},
["Eclipse Visual (Solar)"] = {
93430,
},
["Eclipse Visual (Lunar)"] = {
93431,
},
["Bodenangriff"] = {
93433,
95711,
95714,
361873,
},
["Zwergische Babysöckchen"] = {
93440,
},
["Halskette mit Anhänger der Elune"] = {
93441,
},
["Stück versteinertes Holz"] = {
93442,
},
["Seltsamer pelziger Wurm"] = {
93443,
},
["Feines Besteck der Blutskalpe"] = {
93444,
},
["Zurück zu Haleh"] = {
93445,
},
["Raise Undead"] = {
93446,
},
["Summon Risen Dead"] = {
93447,
},
["Given Right Click Instruction"] = {
93450,
},
["Offhand Book Visual"] = {
93451,
},
["Carcass Collection: Create Carcass"] = {
93455,
},
["Risen Dead Transform"] = {
93460,
},
["Landros XT der Kleine"] = {
93461,
93624,
},
["Cosmetic - Shoot Bow"] = {
93465,
166682,
205562,
433191,
433542,
1241421,
1241423,
1241935,
1250395,
1254963,
1277984,
1303838,
},
["Hinrichtungsaufschub"] = {
93468,
93706,
96988,
97145,
254222,
},
["Sandstorm"] = {
93470,
},
["Cosmetic - Shoot"] = {
93474,
168050,
},
["Antipersonen-Kanone"] = {
93478,
},
["Verschlucken"] = {
93489,
},
["Algen"] = {
93490,
93491,
},
["Nachstrom"] = {
93494,
93495,
},
["Cosmetic - Throw Axe"] = {
93496,
},
["Blasenansturm"] = {
93497,
93498,
},
["Gebundene Flammen"] = {
93499,
93539,
},
["Meeresflucht"] = {
93502,
93504,
},
["Eoin's Keg"] = {
93503,
},
["Frostmixtur beschwören"] = {
93505,
},
["Pistolensperrfeuer"] = {
93520,
93557,
93558,
93564,
93566,
96343,
96344,
96345,
219848,
219849,
219990,
},
["Cannon Camera"] = {
93522,
},
["Summon Possessed Moore Gryphon"] = {
93523,
},
["Blutrotes Schmettern"] = {
93524,
},
["Kristallwurf"] = {
93525,
93526,
193128,
219162,
408541,
408542,
408550,
},
["Blutrotes Beben"] = {
93528,
93529,
},
["Rubinroter Ansturm"] = {
93531,
},
["Schiefermesser"] = {
93540,
},
["Schieferschild"] = {
93541,
},
["Eisbruch"] = {
93548,
93549,
93552,
},
["Furor des Zwielichtschwarms"] = {
93554,
},
["Forcecast Cannon Camera"] = {
93555,
},
["Steinmantel"] = {
93561,
94965,
},
["Eigenartiges Gift beschwören"] = {
93562,
93563,
93695,
},
["Explosion des Mechanismus"] = {
93569,
},
["Toxisches Bindemittel"] = {
93572,
93599,
93617,
},
["Toxic Catalyst"] = {
93573,
93594,
93607,
},
["Furor der Sande"] = {
93574,
93575,
93576,
94941,
94946,
},
["Summon Frost Instruction Bunny"] = {
93577,
},
["Sande der Zeit"] = {
93578,
93579,
105215,
177570,
225124,
225720,
229333,
229457,
246822,
246874,
373770,
373771,
373921,
374224,
374228,
374334,
374844,
374845,
374847,
395153,
413525,
413566,
414914,
414915,
1247642,
1247667,
1247668,
1247699,
1254697,
},
["Punting Season: Turtled Anim Kit"] = {
93588,
},
["Punting Season: Summon Punted Turtle"] = {
93591,
},
["Gürtlogeddon"] = {
93592,
93595,
93596,
},
["Schildkröte absetzen"] = {
93593,
},
["Pistols Visual Passive"] = {
93597,
},
["Stachelansturm"] = {
93598,
},
["Zusammenrollen"] = {
93600,
},
["Summon Fire Instruction Bunny"] = {
93601,
},
["Summon Shadow Instruction Bunny"] = {
93602,
},
["Summon Arcane Instruction Bunny"] = {
93603,
},
["Schildkröte kicken"] = {
93604,
},
["Massive Schockwelle"] = {
93610,
93760,
148810,
148815,
314191,
314193,
340134,
},
["Schwarzer Atem"] = {
93611,
93612,
94633,
94635,
},
["Mesmerisierender BLick"] = {
93620,
94662,
94663,
94664,
94682,
},
["Scheckiger Drache"] = {
93623,
},
["Verfluchte Kugeln"] = {
93629,
},
["Finsteres Lagerfeuer"] = {
93636,
},
["Vernichter der Kor'kron"] = {
93644,
},
["Ride Sullah's Caravan"] = {
93649,
},
["Hochzeitshymne"] = {
93653,
93715,
},
["Faulendes Fleisch heilen"] = {
93654,
},
["Vollständig geronnen!"] = {
93660,
},
["Two Tents Completion Event"] = {
93684,
},
["Böswilliger Stoß"] = {
93685,
},
["Toxischer Katalysator"] = {
93689,
},
["Schild des Hinterhältigen"] = {
93693,
93722,
196186,
196187,
},
["Generic Quest Invisibility 29 (Vehicle)"] = {
93696,
},
["Giftige Mixtur beschwören"] = {
93697,
},
["Blutdürstige Ghule beschwören"] = {
93707,
93709,
93714,
93727,
},
["Zermürbender Schmerz"] = {
93720,
100865,
101221,
101257,
101258,
104876,
250096,
265148,
273045,
329181,
329183,
335372,
345010,
361689,
365126,
367670,
},
["Shredder Round, NPC"] = {
93724,
},
["Destroyer Round, NPC"] = {
93725,
},
["Teleport to Blasted Lands"] = {
93726,
93733,
},
["Wogendes Stampfen"] = {
93738,
},
["Maderich"] = {
93739,
93748,
},
["Gedörrtes Wildbret"] = {
93741,
},
["Runenschriftrolle der Macht"] = {
93743,
},
["Maderichs Sprung"] = {
93746,
},
["Dunkle Ermächtigung"] = {
93747,
185448,
227731,
251321,
252596,
272279,
427151,
427152,
},
["Lunks Dank"] = {
93749,
},
["Explosive Sheep State"] = {
93751,
},
["Sullahs Pygmäenpferch"] = {
93753,
},
["Himmelskralle"] = {
93756,
},
["Dunkle Erzengelgestalt"] = {
93757,
93766,
},
["Kamel Harnisch anlegen"] = {
93759,
},
["Felsen"] = {
93762,
},
["Faust von Cho'gall"] = {
93764,
},
["Hyänenköder"] = {
93770,
},
["Blickwinkel ausgleichen"] = {
93773,
},
["Herbeirufung des Frosts"] = {
93780,
93781,
93782,
},
["Magieerfüllten Krug beschwören"] = {
93785,
},
["Herbeirufung der Luft"] = {
93786,
93787,
93788,
},
["Herbeirufung der Erde"] = {
93789,
93790,
93792,
},
["Landekissen"] = {
93791,
},
["Magieerfüllter Krug"] = {
93793,
},
["Gesegneter Met"] = {
93794,
},
["Champion von Sturmwind"] = {
93795,
},
["Herbeirufung des Schattens"] = {
93796,
93797,
93798,
},
["Trommeln des Drachenmals spielen"] = {
93800,
},
["Horn der Wildhämmer erklingen lassen"] = {
93801,
},
["Abwerfender Sturzflug"] = {
93802,
},
["Stone Dragon Dismount Me Ping"] = {
93803,
},
["Stone Drake Dismount Me Ping Aura"] = {
93804,
},
["Champion von Eisenschmiede"] = {
93805,
},
["Champion von Darnassus"] = {
93806,
},
["Regenbogengenerator"] = {
93809,
95224,
203534,
219585,
1280276,
},
["Katastrophe"] = {
93810,
93812,
124845,
143491,
143493,
143544,
241611,
356624,
356649,
361682,
361683,
361684,
361688,
361693,
361852,
361854,
365070,
365071,
372290,
372299,
387897,
412822,
412823,
412824,
412825,
412826,
412827,
419229,
419230,
419231,
419232,
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1253769,
1255662,
1255663,
1256667,
1256676,
1258021,
1258039,
1273068,
},
["Champion der Exodar"] = {
93811,
},
["Winzige Flammenfliege"] = {
93813,
},
["Blubb"] = {
93815,
412389,
},
["Champion von Gilneas"] = {
93816,
},
["Finchen die Schnecke"] = {
93817,
},
["Lizzy"] = {
93818,
},
["Champion von Gnomeregan"] = {
93821,
},
["Singende Sonnenblume"] = {
93823,
},
["Champion von Orgrimmar"] = {
93825,
},
["Champion der Dunkelspeere"] = {
93827,
},
["Champion von Silbermond"] = {
93828,
},
["Champion des Bilgewasserkartells"] = {
93830,
},
["Segen von Cho'gall"] = {
93835,
94491,
},
["Verzauberte Laterne"] = {
93836,
93841,
},
["Wunderlampe"] = {
93837,
93843,
},
["Elementiumgeode"] = {
93838,
},
["Pilze plattmachen"] = {
93839,
},
["Pilze zerstampfen"] = {
93840,
},
["Über Pilze lachen"] = {
93842,
},
["Unheilige Machterfüllung"] = {
93844,
},
["Pilze verspotten"] = {
93845,
},
["Pilze beweinen"] = {
93846,
},
["Vor Pilzen fliehen"] = {
93847,
},
["Pilze angreifen"] = {
93848,
},
["Auf Pilze springen"] = {
93849,
},
["Pilze explodieren lassen"] = {
93850,
},
["Pilze zermatschen"] = {
93851,
},
["Wort der Schande"] = {
93852,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Worgengeist beschwören"] = {
93857,
1217421,
},
["Summon Spirit of Odo the Blindwatcher"] = {
93858,
93859,
93860,
93864,
},
["Update Zone Auras and Phase Shift"] = {
93862,
105318,
105815,
108387,
120004,
129394,
},
["DGK String Placeholder"] = {
93865,
93866,
93867,
93868,
93869,
93870,
93871,
93872,
93873,
93874,
93875,
93876,
93877,
93878,
93879,
93880,
93881,
93882,
93883,
93884,
93885,
93886,
93887,
93888,
93889,
93890,
93891,
93892,
93893,
93894,
},
["Summon Spirit of Wolf Master Nandos"] = {
93895,
93896,
93897,
93899,
},
["AODR: Teleport to Morgan's Vigil"] = {
93898,
},
["AODR: Teleport to Flame Crest"] = {
93900,
},
["AODR: Teleport Back Master"] = {
93901,
},
["AODR: Force Teleport Back"] = {
93902,
},
["Dummy Self"] = {
93903,
93904,
93905,
93906,
93907,
93908,
93909,
93910,
93911,
93912,
93913,
93915,
93916,
93917,
93918,
93919,
163887,
182735,
187439,
294870,
},
["Spektrales Anstürmen"] = {
93914,
},
["Summon Spirit of Razorclaw the Butcher"] = {
93921,
93922,
93923,
93924,
},
["Summon Spirit of Rethilgore"] = {
93925,
93926,
93927,
93929,
},
["Spektrale Verheerung"] = {
93928,
93930,
},
["Kriegsgebräu"] = {
93935,
},
["Ignition Completion Aura"] = {
93939,
},
["Teleport Player to Harrison"] = {
93943,
},
["Reverse Cast Ride S2 (DEMON CREATOR)"] = {
93945,
101335,
},
["Quill State"] = {
93946,
},
["Blendende Schatten"] = {
93952,
},
["Verfluchter Schleier"] = {
93956,
},
["Selbst festwurzeln"] = {
93960,
106649,
106741,
106822,
110521,
112080,
149633,
194215,
265650,
281509,
314828,
337501,
342974,
355868,
364535,
383027,
414666,
433955,
447431,
468674,
1222990,
1291369,
},
["Zombie Growl"] = {
93961,
},
["Ghoul Growl"] = {
93962,
},
["Abomination Growl"] = {
93963,
},
["Boss Growl"] = {
93965,
},
["Super Zombie Growl"] = {
93966,
},
["Sonnenlicht"] = {
93968,
},
["Lawnmower Startup Sound (DND)"] = {
93969,
},
["Sunflower (DND)"] = {
93971,
},
["Singing Sunflower (DND)"] = {
93972,
},
["Summon Schnottz"] = {
93979,
94395,
},
["Summon Menacing Emissary 00"] = {
93980,
},
["Summon Menacing Emissary 01"] = {
93981,
94333,
},
["Firing Squad Initialize"] = {
93984,
},
["Schädelstoß"] = {
93985,
106839,
142657,
221514,
259478,
292596,
292598,
292599,
314330,
},
["Update Phase DEMON CREATOR"] = {
93997,
},
["Ping All Actors"] = {
93999,
97412,
97666,
97931,
98155,
102785,
},
["Dragon Smoke"] = {
94004,
},
["Dragon Transform"] = {
94005,
},
["Dragon Transform Aura"] = {
94008,
94094,
},
["Ausruhen"] = {
94019,
103959,
126364,
260861,
421448,
427525,
427560,
430202,
1224911,
1273314,
1285174,
},
["Kunststück"] = {
94022,
126259,
422318,
422319,
},
["Summon Harrison Swing Vehicle"] = {
94023,
},
["Reverse Cast Ride Seat 1 (CURRENT TARGET)"] = {
94024,
325860,
},
["Highlight (DND)"] = {
94025,
},
["Beehive State"] = {
94029,
},
["Rocknut Highlight (DND)"] = {
94030,
},
["Summon Schnottz Knockback Vehicle"] = {
94031,
},
["Sunflower Highlight (DND)"] = {
94032,
},
["Quest Kill Credit (DND)"] = {
94033,
94035,
94036,
94040,
125192,
125253,
127427,
127428,
127429,
127430,
127431,
127432,
127453,
127472,
140169,
176806,
176814,
176815,
176816,
176817,
176818,
176819,
176820,
},
["Schnottz' Gewehr werfen"] = {
94039,
},
["Lady Lala's Vestaments"] = {
94048,
},
["Security Alert Initialize"] = {
94054,
},
["Player Summon Scene"] = {
94057,
94135,
94196,
94240,
94280,
94543,
94595,
98097,
102838,
},
["Summon Camera Target Bunny"] = {
94059,
94143,
94192,
},
["Summon Overseer"] = {
94060,
},
["Mod Aura Vision, Quest Zone-Specific 02"] = {
94062,
},
["Security Alert Phase Aura"] = {
94063,
},
["Bees!"] = {
94064,
},
["Reverse Cast Ride S4 (DEMON CREATOR)"] = {
94065,
98816,
},
["Todesflosse"] = {
94070,
},
["Summon Elite 01"] = {
94071,
},
["Player Summon Scene 02"] = {
94072,
102849,
},
["Ping Myzerian"] = {
94076,
},
["Summon Myzerian"] = {
94080,
94153,
},
["Stay Chill Achievement Credit"] = {
94119,
},
["Sharpbeak Taxi - Jintha'Alor to Camp"] = {
94120,
},
["Hittin Ya (15 Seconds)"] = {
94131,
94132,
243593,
},
["Obelisk Explosion Initialize"] = {
94133,
},
["Shoot [TXT - Do not localize]"] = {
94142,
},
["Achievement Fail"] = {
94148,
},
["Summon Twilight Fiend Summon"] = {
94149,
},
["Summon Twilight Fiend Periodic Trigger"] = {
94150,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Champion des Drachenmalklans"] = {
94158,
},
["Fläschchen des fließenden Wassers"] = {
94160,
94162,
},
["Cancel Doomsday Messenger"] = {
94161,
},
["Create Elemental Fire for the Soul"] = {
94163,
},
["Create What Does the End..."] = {
94164,
},
["Create Finding Security and Comfort..."] = {
94166,
},
["Force Cast Create Elemental Fire for the Soul"] = {
94167,
},
["Force Cast Create What Does the End..."] = {
94168,
},
["Force Cast Create Finding Security and Comfort..."] = {
94169,
},
["Grab Neptulon"] = {
94170,
94171,
},
["Explosion (Fire) (Enormous)"] = {
94174,
},
["Summon Explosion Bunny 07"] = {
94178,
},
["Summon Explosion Bunny 08"] = {
94179,
},
["Summon Explosion Bunny 09"] = {
94180,
},
["Summon Explosion Bunny 10"] = {
94181,
},
["Summon Explosion Bunny 11"] = {
94182,
},
["Quest Invisibility Detection 23 SPECIAL"] = {
94184,
},
["Cancel See Invis 23"] = {
94185,
},
["Teleport to Arthas"] = {
94187,
},
["Schnottz So Fast Initialize"] = {
94188,
},
["Krazzworks Ground Blackout"] = {
94191,
},
["Summon Zeppelin Camera Bunny"] = {
94193,
},
["Summon Reprisal Zeppelin"] = {
94194,
},
["Reprisal Zeppelin Aura Timer"] = {
94195,
},
["Zeppelin Visual Aura"] = {
94197,
},
["Werwolfgeist rufen"] = {
94199,
},
["Player Summon Scene 01"] = {
94202,
},
["Aerie Determination"] = {
94203,
},
["Lunge Animation [INTERNAL ONLY]"] = {
94204,
},
["Attack Animation [INTERNAL ONLY][Loud]"] = {
94205,
},
["Twilight Skies: Engine Startup Sound"] = {
94206,
},
["Emote State: Fall"] = {
94208,
},
["Twilight Skies: Engine Loop Sound"] = {
94209,
},
["Twilight Skies: Engine Loop Sound - Zep 2"] = {
94212,
},
["Twilight Skies: Engine Loop Sound - Zep 3"] = {
94213,
},
["Grow"] = {
94214,
120782,
},
["Place Swoop Egg"] = {
94215,
},
["Cancel Wedding Auras"] = {
94216,
},
["Twilight Skies: Main Squadron Loop Sound"] = {
94217,
},
["Grits Flammenwerferrucksack"] = {
94218,
},
["Twilight Skies: Main Squadron Veer Away Sound"] = {
94219,
},
["Twilight Skies: Left Squadron Loop Sound"] = {
94220,
},
["Twilight Skies: Right Squadron Loop Sound"] = {
94221,
},
["Generic Quest Invisibility 26"] = {
94222,
},
["Generic Quest Invisibility 25"] = {
94223,
},
["Generic Quest Invisibility 24"] = {
94224,
},
["Twilight Skies: Zep Ambient Loop Sound"] = {
94225,
},
["See Quest Invis 26"] = {
94226,
115449,
},
["See Quest Invis 27"] = {
94227,
115448,
123317,
},
["See Quest Invis 28"] = {
94228,
115447,
},
["See Calen at Circle of Life [INTERNAL ONLY]"] = {
94231,
},
["Summon Calen [INTERNAL ONLY]"] = {
94232,
94327,
95196,
},
["Summon Possessed Firebeard Gryphon, Boss Exit"] = {
94234,
},
["Forcecast Servias Windterror Exit"] = {
94235,
},
["Sentinel's Game: Bunny Beam"] = {
94236,
},
["Do It By Hand Initialize"] = {
94237,
},
["Charged Stormhammer Boss Emote"] = {
94241,
},
["Summon Camera Target"] = {
94242,
101900,
108992,
109917,
110989,
111188,
111257,
},
["Summon Clone"] = {
94243,
94273,
94537,
94573,
97244,
97631,
99872,
105973,
},
["Summon Funeral Event Camera [INTERNAL]"] = {
94244,
},
["Gilneas Funeral Custom Ride [INTERNAL]"] = {
94245,
},
["Summon Genn [INTERNAL]"] = {
94246,
},
["Forcecast Summon Genn [INTERNAL]"] = {
94247,
},
["See Invis 25"] = {
94248,
97039,
97041,
109242,
109249,
},
["Gilneas Funeral Camera Channel - LAB [INTERNAL]"] = {
94251,
},
["Summon Crowley [INTERNAL]"] = {
94252,
},
["Forcecast Summon Crowley [INTERNAL]"] = {
94253,
},
["Summon Lorna [INTERNAL]"] = {
94254,
},
["Forcecast Summon Lorna [INTERNAL]"] = {
94255,
},
["Summon Clone [INTERNAL]"] = {
94256,
},
["Forcecast Summon Clone [INTERNAL]"] = {
94257,
},
["Small Threat Towards Ambushers"] = {
94258,
},
["Funeral Exit Spell [INTERNAL]"] = {
94260,
},
["Summon Sun's Radiance [INTERNAL]"] = {
94261,
},
["Summon Cinematic Fight [INTERNAL ONLY]"] = {
94263,
},
["Altar of Shadow State"] = {
94265,
},
["Vile Fin Guardian Aura"] = {
94266,
},
["Temple of Uldum Initialize"] = {
94267,
},
["Twilight Skies: Engine Out-of-Control Start Sound"] = {
94268,
},
["Altar of Air State"] = {
94269,
},
["Altar of Flame State"] = {
94271,
},
["Altar of Frost State"] = {
94272,
},
["Twilight Skies: Explosion Sound"] = {
94274,
},
["Altar of Earth State"] = {
94275,
},
["Twilight Skies: Engine Out-of-Control Loop Sound"] = {
94277,
},
["Twilight Skies: Klaxon Loop Sound"] = {
94278,
},
["Teleport Camera 02"] = {
94287,
},
["Beschützer der Unschuldigen"] = {
94289,
},
["Twilight Skies: Dragon Attack Sound"] = {
94290,
},
["Teleport Actor"] = {
94291,
},
["Twilight Skies: Deathwing Aggro Sound"] = {
94292,
},
["Alternative Gestalt"] = {
94293,
97709,
},
["Shadow Port"] = {
94294,
},
["Summon Camera Target Bunny [INTERNAL ONLY]"] = {
94295,
},
["Frost Port"] = {
94296,
},
["Air Port"] = {
94298,
},
["Fire Port"] = {
94299,
},
["Earth Port"] = {
94300,
},
["Teleport to Cutscene [INTERNAL ONLY]"] = {
94301,
},
["See Coffer and Schnottz"] = {
94304,
},
["Absorb Essence <DND>"] = {
94306,
95792,
},
["Twilight Skies: Dragon Attacks Zeppelin Sound"] = {
94308,
},
["Twilight Skies: Dragon Attacks Zeppelin Breath Sound"] = {
94309,
},
["Golden Orb Visual"] = {
94316,
},
["Create Slitherblade Charm"] = {
94325,
},
["Create Slitherblade Trident"] = {
94326,
},
["Coffer Sparkle, Large"] = {
94329,
},
["Coffer Sparkle"] = {
94330,
},
["Summon Schnottz Balloon"] = {
94332,
},
["Summon Menacing Emissary 02"] = {
94334,
},
["Deathwing Aflame [INTERNAL ONLY]"] = {
94341,
},
["Summon Alexstrasza [INTERNAL ONLY]"] = {
94344,
95195,
},
["Forcecast Phase Shift 2: Intro Cave, Self"] = {
94346,
},
["Cancel Spirit Vision, Self"] = {
94347,
},
["Mirror Image Aura [INTERNAL ONLY]"] = {
94348,
},
["Summon Drake Double [INTERNAL ONLY]"] = {
94350,
},
["Summon Player Stunt Double [INTERNAL ONLY]"] = {
94351,
95198,
},
["Summon Brann Bunny"] = {
94352,
},
["Ride Vehicle - Wellson Boat Quest"] = {
94354,
},
["Creature Sparkles (Bigger)"] = {
94357,
},
["Trogg Kill Credit"] = {
94359,
},
["Twilight Minion Kill Credit"] = {
94360,
},
["Forcecast Trogg Kill Credit"] = {
94361,
},
["Summon Alexstrasza Voice Bubble [INTERNAL ONLY]"] = {
94362,
},
["Summon Cofffer Bunny"] = {
94363,
},
["Forcecast Twilight Minion Kill Credit"] = {
94364,
},
["<INTERNAL>Unlimited Potential: Cage"] = {
94365,
},
["<INTERNAL>Unlimited Potential: Boss Whisper to Tap List"] = {
94367,
},
["Banish State Large Yellow"] = {
94368,
},
["Coffer of Promise Beam"] = {
94392,
},
["Fade to Black - DGK [INTERNAL ONLY]"] = {
94394,
},
["<INTERNAL>Put it On: Reverse Cast Ride"] = {
94397,
},
["Creator Summon Schnottz"] = {
94398,
},
["Draenei beschwören"] = {
94400,
},
["<INTERNAL>Skullcrusher the Mountain: Reverse Cast Ride"] = {
94422,
},
["Banish State Small Yellow"] = {
94424,
94602,
},
["<INTERNAL>Skullcrusher the Mountain: Fade to Black"] = {
94425,
},
["Coffer Beam Death"] = {
94426,
},
["Kamel fesseln"] = {
94428,
},
["Wild Camel Master Script"] = {
94429,
},
["Gefangenes Wildkamel"] = {
94431,
},
["Captured Wild Camel"] = {
94432,
94436,
94438,
},
["Schnottz to Skeleton Transform"] = {
94433,
},
["Brann Transform"] = {
94434,
},
["Gefangenes wildes Kamel"] = {
94435,
94437,
},
["Update Phasenverschiebung (selbst) und Zonenaura (Dämonenerschaffer)"] = {
94440,
},
["Twilight Speech Linked Aura [INTERNAL]"] = {
94441,
},
["Luftschiffportal"] = {
94442,
346250,
},
["Arrival of the Naaru - summon naaru"] = {
94443,
},
["Arrival of the Naaru - summon visual"] = {
94444,
},
["Kriegsfürsten Krogg beschwören"] = {
94446,
},
["Deathwing Massive Crash [INTERNAL ONLY]"] = {
94448,
},
["Create Tablets of Earth"] = {
94449,
},
["Force Cast Create Tablets of Earth"] = {
94450,
},
["Create Tablets of Fire"] = {
94451,
},
["Force Cast Create Tablets of Fire"] = {
94452,
},
["Mathias Shaw beschwören"] = {
94461,
},
["Champion von Unterstadt"] = {
94462,
},
["Champion von Donnerfels"] = {
94463,
},
["Force Cast Inspect Waiting Citizen"] = {
94464,
},
["Brew Barrel Aura Canceller"] = {
94465,
},
["Stun-Kneel (Skullcrusher)"] = {
94469,
},
["Replace Recruit's Robe"] = {
94470,
},
["Life Blast [INTERNAL ONLY]"] = {
94471,
},
["Totes Tentakel"] = {
94479,
},
["See Alexstrasza at Grim Batol [INTERNAL ONLY]"] = {
94480,
},
["Ulthok VO"] = {
94481,
94483,
94484,
},
["I am a Worgen Minecart [INTERNAL ONLY]"] = {
94489,
},
["Ride Vehicle: Tentacle of Iso'rath"] = {
94496,
},
["Destroy Recruit's Robe"] = {
94497,
},
["Forcecast Iso'rath Tentacle Grab"] = {
94498,
},
["Iso'rath Tentacle Exit Path"] = {
94499,
},
["Forcecast Iso'rath Tentacle Exit"] = {
94500,
},
["Summon Wildhammer Horn"] = {
94502,
},
["Coffer Activation Visual"] = {
94503,
},
["Play Gilneas Finale C [INTERNAL]"] = {
94504,
},
["Play Gilneas Finale D [INTERNAL]"] = {
94505,
},
["Play Gilneas Finale E [INTERNAL]"] = {
94506,
},
["Ride Vehicle"] = {
94507,
94586,
94587,
94672,
96812,
115560,
115631,
120059,
127740,
127827,
129862,
130811,
137338,
161545,
162738,
163906,
164314,
173426,
173437,
183944,
183982,
184568,
188403,
188424,
188533,
188718,
188730,
190316,
192056,
192550,
198178,
268221,
273368,
275201,
275701,
276783,
276788,
276789,
276796,
276799,
276801,
278246,
278445,
278448,
278449,
278450,
278452,
279845,
279846,
280415,
280472,
280929,
280930,
282828,
283406,
283807,
283851,
283852,
283853,
283854,
284609,
285832,
286660,
289030,
289080,
289085,
289086,
289087,
289331,
289332,
290169,
307344,
368031,
},
["Play Hyjal Intro Flight A [INTERNAL]"] = {
94508,
},
["Play Hyjal Intro Flight B [INTERNAL]"] = {
94509,
},
["Play Hyjal Intro Flight C [INTERNAL]"] = {
94510,
},
["Play Hyjal Intro Flight D [INTERNAL]"] = {
94511,
},
["Green Fuelbot Transform"] = {
94513,
},
["Forcecast Iso'rath Fall Aura, Master"] = {
94515,
},
["Clean Up Toxic Pool (2)"] = {
94516,
},
["Smoke - Dragon Corpse"] = {
94523,
},
["Tentacle Stomach Ground Effects"] = {
94524,
},
["Despawn Goblin Surveyor"] = {
94526,
},
["Manatrank trinken"] = {
94527,
},
["Cancel Detect: Quest Invis Zone 1"] = {
94529,
},
["Cancel Detect: Quest Invis Zone 2"] = {
94530,
},
["Cancel Detect: Quest Invis Zone 3"] = {
94531,
},
["Cancel Detect: Quest Invis Zone 4"] = {
94532,
},
["Voluntary Exit"] = {
94533,
94545,
94668,
102783,
},
["Update Phase Shift (Self) and Zone Aura (Demon Creator)"] = {
94535,
},
["Summon Jock's Chopper"] = {
94538,
},
["Summon Flare Bunny 01"] = {
94539,
},
["Summon Flare Bunny 02"] = {
94540,
},
["Summon Flare Bunny 03"] = {
94541,
},
["Three if by Air Initialize"] = {
94542,
},
["Jock's Signal Flare"] = {
94544,
},
["Quest Abandon Aura"] = {
94547,
},
["Plasmafehlzündung!"] = {
94549,
},
["Holy Light Targeting"] = {
94556,
},
["KLICK MICH"] = {
94557,
94558,
95514,
95527,
98702,
110468,
110469,
127931,
144833,
147479,
147481,
147483,
},
["Elektrostatischer Kondensator"] = {
94559,
95703,
},
["Summon Dragonmaw Drum"] = {
94560,
},
["Heal Targeting"] = {
94561,
},
["Dummy Aura"] = {
94562,
156603,
156897,
157433,
165023,
165024,
165029,
165030,
181028,
181041,
206717,
229674,
231051,
254798,
271315,
284239,
284240,
310971,
392404,
414940,
1294691,
},
["Stun Self"] = {
94563,
191863,
},
["Teleport to Uldum [INTERNAl]"] = {
94564,
},
["Teleport to Hyjal [INTERNAl]"] = {
94565,
},
["Generic Quest Invisibility Detection 5"] = {
94566,
},
["Generic Quest Invisibility Detection 6"] = {
94567,
},
["Generic Quest Invisibility Detection 7"] = {
94568,
},
["Generic Quest Invisibility Detection 8"] = {
94569,
},
["Generic Quest Invisibility Detection 9"] = {
94570,
},
["Coffer of Promise Initialize"] = {
94571,
},
["Summon Brann Bronzebeard"] = {
94575,
},
["Summon Laser Emitter LEFT"] = {
94578,
},
["Summon Laser Emitter RIGHT"] = {
94579,
},
["Summon Laser Target"] = {
94581,
},
["[DND] Rock"] = {
94590,
},
["[DND] Scissors"] = {
94591,
},
["[DND] Paper"] = {
94592,
},
["[DND] Win"] = {
94593,
},
["[DND] Evaluate"] = {
94594,
94615,
},
["[DND] Search"] = {
94596,
94597,
},
["[DND] Busy"] = {
94598,
},
["Set Tracking Quest"] = {
94599,
},
["Titan to Coffer Beam"] = {
94600,
},
["Holy Impact State"] = {
94603,
},
["Quest Abandon Aura - Coffer of Promise"] = {
94605,
},
["Death? 2"] = {
94606,
},
["[DND] Paired Up"] = {
94608,
},
["ReadyUnarmed"] = {
94610,
331507,
331508,
1224866,
1231907,
},
["Jungen Steindrachen beschwören"] = {
94614,
},
["Become Tapped by Target (1 dmg effect)"] = {
94619,
},
["Aeonaxx - Push Loot To Passenger"] = {
94621,
},
["Cancel Bat Mod Aura Vision"] = {
94624,
},
["Pillartumbler Knockback"] = {
94627,
},
["Brushfire Pre-Start Periodic"] = {
94630,
},
["Grow Stacker"] = {
94639,
119937,
143463,
},
["Quest Aggro Check - Forcecast [Internal]"] = {
94646,
},
["Quest Aggro Check [Internal]"] = {
94649,
},
["Aeonaxx Whelp Summon"] = {
94652,
},
["Aeonaxx Fall Animation"] = {
94653,
},
["Feuer beschwören"] = {
94655,
154731,
155453,
451245,
},
["Deathwing Attack Looming"] = {
94656,
},
["Red Glow Silent"] = {
94657,
},
["Aeonaxx Whelp Damage Reduction Aura"] = {
94658,
},
["Tol Barad Victory"] = {
94665,
},
["Timer Aura"] = {
94669,
94688,
97406,
97662,
98158,
98285,
114187,
170322,
},
["Eject Passenger 3"] = {
94673,
95204,
290115,
},
["Despawn Expedition Event [INTERNAL]"] = {
94684,
},
["Camel Tow Completion"] = {
94685,
},
["Wasser der Weitsicht"] = {
94687,
},
["Schwerttanz"] = {
94690,
},
["Summon Sword Dancers"] = {
94691,
},
["ATTACK ME"] = {
94712,
94725,
},
["Maelstrom Movie"] = {
94713,
},
["Activate Movie Object"] = {
94714,
},
["Through the Dream Abandoned (INTERNAL)"] = {
94715,
},
["Elementiumbauchschlitzer"] = {
94718,
},
["Cinematic Timer"] = {
94720,
},
["Maelstrom Fade to Black"] = {
94721,
},
["Return Teleport Aura"] = {
94722,
},
["Teleport Stormwind"] = {
94723,
},
["Teleport Orgrimmar"] = {
94724,
},
["Geschmiedeter Elementiumwillensbrecher"] = {
94732,
},
["Ozumat Special"] = {
94733,
},
["Abandon Script"] = {
94734,
95706,
},
["Despawn Companions"] = {
94735,
95704,
},
["Player Summon Sub - ALLIANCE"] = {
94736,
},
["Player Summon Sub - HORDE"] = {
94737,
},
["Fire Xplosion (DND)"] = {
94738,
},
["Frost Xplosion (DND)"] = {
94739,
},
["Hydro Lance Cosmetic (DND)"] = {
94740,
},
["Summon Bloodfang Stalker [INTERNAL]"] = {
94741,
},
["Forcecast Summon Bloodfang Stalker [INTERNAL]"] = {
94742,
},
["Traum der Zerstörung"] = {
94743,
},
["Geistheiler"] = {
94744,
},
["Todesseide"] = {
94745,
},
["Power Torrent (DND)"] = {
94746,
},
["Hurricane (DND)"] = {
94747,
},
["Elektrifizierter Äther"] = {
94748,
},
["Außerhalb der Grenzen"] = {
94754,
109432,
118397,
118399,
128795,
128796,
142149,
152374,
152375,
156738,
156739,
166613,
166614,
218436,
225470,
228160,
232719,
266308,
266312,
266314,
267186,
267187,
273157,
274142,
274144,
276744,
281599,
281610,
287713,
287714,
287901,
296303,
297458,
327419,
327420,
330262,
332967,
335858,
339747,
372535,
377810,
377868,
382607,
382609,
382612,
382613,
431390,
442297,
460058,
1226971,
1226974,
1235107,
1235109,
1240191,
1240196,
1248155,
1254406,
1254407,
1277739,
1278913,
},
["Achievement Check"] = {
94756,
124356,
124979,
125625,
125724,
134232,
148305,
178604,
356231,
},
["Submarine Sonar Sound"] = {
94758,
95526,
},
["See Fanny in Thundermar [INTERNAL ONLY]"] = {
94765,
},
["See Fanny in Kirthaven"] = {
94767,
},
["Camel Figurine Spell Effect"] = {
94793,
},
["Raketentreibstoffleck"] = {
94794,
},
["Transform: Camel Dust Pile"] = {
94799,
},
["Dusty Suicide"] = {
94824,
},
["Gebräu des Feuerfürsten"] = {
94825,
94826,
},
["Forcecast Update Zone Auras (Passenger 1) [INTERNAL]"] = {
94828,
},
["Missile Impact"] = {
94829,
95658,
},
["Missile Impact 01"] = {
94830,
94887,
},
["Prarie Dog Soldier"] = {
94831,
},
["Rabbit Soldier"] = {
94833,
},
["Escape from the Lost City Exit Spell [INTERNAL]"] = {
94834,
347686,
},
["Mouse Soldier"] = {
94839,
},
["Wild Missile 01"] = {
94873,
},
["Speak to Fallen Spirit [INTERNAL]"] = {
94878,
94879,
},
["Missile Impact 02"] = {
94888,
},
["Wild Missile 02"] = {
94889,
},
["Missile Impact 03"] = {
94894,
},
["Wild Missile 03"] = {
94895,
},
["Missile Impact 04"] = {
94912,
},
["Wild Missile 04"] = {
94913,
},
["Missile Impact 05"] = {
94914,
},
["Wild Missile 05"] = {
94915,
},
["Missile Impact 06"] = {
94926,
},
["Wild Missile 06"] = {
94927,
},
["Exit Cutscene Early [Ally][Internal Only]"] = {
94940,
},
["Exit Cutscene Early [Horde][Internal Only]"] = {
94942,
},
["Despawn Spawn of Smolderos [INTERNAL]"] = {
94947,
},
["Escape from Cutscene [INTERNAL ONLY]"] = {
94952,
95484,
},
["[DND] Cosmetic Heroic Leap (Dest)"] = {
94954,
},
["Teleport to Baradin Hold"] = {
94963,
},
["Schließwarnung der Baradinfestung"] = {
94964,
},
["Forcecast See Dormus Aura"] = {
94966,
},
["Engineering Discovery (DND)"] = {
94979,
},
["Dwarf Carrying Sack of Herbs [INTERNAL ONLY]"] = {
94980,
},
["Azshara Event Credit [INTERNAL]"] = {
94981,
},
["Lightning Channeling with Impact"] = {
94982,
},
["[DND] Vashj'ir Ghost"] = {
94993,
},
["See Tortolla's Camp [INTERNAL ONLY]"] = {
94997,
},
["Grab Targetting"] = {
94999,
},
["AI Clear Targets"] = {
95000,
100246,
136517,
},
["Rülpsen"] = {
95001,
95002,
110296,
272239,
282071,
282104,
306803,
306805,
336230,
336240,
336244,
459015,
459016,
},
["Herbouflage (DND)"] = {
95003,
95004,
},
["Morbidus Kill Credit [DND]"] = {
95006,
},
["Cosmetic - Alpha State 50% (DND)"] = {
95008,
},
["Soul Mirror (DND)"] = {
95010,
95011,
},
["Smoke From Fire Slow, HUGE"] = {
95034,
},
["Egg Disguise"] = {
95035,
},
["Hüter des Ashischwarms beschwören"] = {
95036,
},
["Romo's Generic Summon Trigger (Radius 0050)"] = {
95037,
},
["Blick hinter den Horizont"] = {
95061,
110896,
110897,
},
["[DND] Dismounting Shot"] = {
95163,
},
["Dragon to Humanoid Transform [INTERNAL ONLY]"] = {
95164,
},
["Dismount Target Aura"] = {
95167,
},
["Cancel Grinding Consumption"] = {
95170,
},
["Alexstreasza to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95171,
},
["Alexstreasza to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95174,
},
["Nahom Battle Camera Death Tracker [INTERNAL]"] = {
95182,
},
["Rheas Kind"] = {
95185,
},
["Teleport zum Thron der Vier Winde deaktiviert"] = {
95200,
},
["Teleport zur Bastion des Zwielichts deaktiviert"] = {
95201,
},
["Teleport zum Pechschwingenabstieg deaktiviert"] = {
95202,
},
["Irradiated (NPC)"] = {
95205,
},
["Knobelzangs Schrumpfer"] = {
95227,
},
["Ei zerbricht"] = {
95228,
},
["Nahom Battlecamera Quest Failed [INTERNAL]"] = {
95231,
},
["Teleport Ozumat"] = {
95234,
},
["Cancel Nahom Death Tracker [INTERNAL]"] = {
95236,
95749,
},
["[DND] Instance Check"] = {
95237,
},
["Reverse Cast Ride S5 (DEMON CREATOR)"] = {
95238,
},
["Reverse Cast Ride S6 (DEMON CREATOR)"] = {
95239,
},
["Ride Vehicle - Seat 6"] = {
95240,
},
["Calen to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95241,
},
["Calen to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95242,
},
["Neptulon Submerge Visual"] = {
95250,
},
["Hive'Ashi Clue Credit Spell"] = {
95266,
},
["Pebble Ledge Jump"] = {
95267,
},
["Force Pebble Ledge Jump"] = {
95268,
},
["Force Force Pebble Ledge Jump"] = {
95269,
},
["[DND] Instance Check M"] = {
95270,
},
["Summon Deathwing [INTERNAL ONLY]"] = {
95273,
},
["Transfomieren"] = {
95276,
122090,
122168,
125683,
},
["Pet Hack 1"] = {
95278,
},
["Deathwing Explosion Effects [INTERNAL ONLY]"] = {
95279,
},
["Deathwing Explosion Aura [INTERNAL ONLY]"] = {
95281,
},
["Deathwing Transform to Dragon [INTERNAL ONLY]"] = {
95282,
},
["Deathwing Fire Effects [INTERNAL ONLY]"] = {
95292,
},
["Teleporter Base Visual"] = {
95293,
95299,
},
["Cenarion Hold Skybox <PH>"] = {
95294,
},
["Teleporter Active Visual"] = {
95296,
95298,
},
["See Deathwing's Fires [INTERNAL ONLY]"] = {
95297,
},
["Teleport to Great Hall"] = {
95300,
},
["Teleport to Chapel"] = {
95303,
},
["Teleport to Ramparts"] = {
95304,
},
["Teleport to Laboratory"] = {
95305,
},
["Ping Self [INTERNAL ONLY]"] = {
95306,
},
["Rename Voidwalker"] = {
95307,
},
["Rename Imp"] = {
95308,
},
["Rename Succubus"] = {
95309,
},
["Rename Felhunter"] = {
95310,
},
["Rename Felguard"] = {
95312,
},
["Quake"] = {
95317,
95318,
},
["Ground Rupture"] = {
95321,
},
["Cooldown: Creature Special 1 (5s)"] = {
95323,
143813,
290733,
},
["The Skullcracker"] = {
95324,
95326,
},
["Kopf explodiert"] = {
95328,
98233,
98235,
},
["Dicke Rostschicht"] = {
95330,
},
["Elementium Bulwark"] = {
95331,
},
["Elementium Spike Shield"] = {
95333,
95334,
95336,
},
["Paralyze"] = {
95341,
95343,
95344,
},
["Rupture"] = {
95346,
95348,
},
["Twilight Buffet Forcecast"] = {
95357,
},
["Therazane Base"] = {
95366,
},
["Cenarion Hold - Blackout"] = {
95378,
},
["Twilight Buffet Targeting"] = {
95385,
},
["Summon Chest"] = {
95386,
101095,
106999,
178237,
178238,
178239,
},
["Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95391,
},
["Neptulon Emerge Visual"] = {
95392,
},
["Arkane Läuterung"] = {
95393,
},
["Arcane Purgation - Threat Pulse"] = {
95394,
},
["Reverse Cast Ride S7 (DEMON CREATOR)"] = {
95395,
},
["Ride Vehicle - Seat 7"] = {
95396,
},
["Summon Millhouse [INTERNAL]"] = {
95397,
},
["Forcecast Summon Millhouse [INTERNAL]"] = {
95398,
},
["Summon Azil [INTERNAL]"] = {
95403,
},
["Forcecast Summon Azil [INTERNAL]"] = {
95404,
},
["Forcecast Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95405,
},
["Ripsnarl Cannon Kill"] = {
95408,
},
["Lava Bomb"] = {
95422,
},
["Deathwing Fireburst Effects [INTERNAL ONLY]"] = {
95470,
},
["Avalanche (DND)"] = {
95472,
},
["See Deathwing's Fires 2 [INTERNAL ONLY]"] = {
95473,
},
["Tailgunner Music 01"] = {
95475,
},
["Tailgunner Music 02"] = {
95476,
},
["Quest Invis 5"] = {
95478,
332513,
},
["[DND] Hold Guild Pennant, Alliance"] = {
95479,
295077,
},
["[DND] Hold Guild Pennant, Horde"] = {
95480,
},
["Humanoid to Dragon Transform [INTERNAL ONLY]"] = {
95481,
},
["Teleport from Cutscene [INTERNAL ONLY]"] = {
95482,
},
["See Lirastrasza at Circle of Life [INTERNAL ONLY]"] = {
95483,
},
["Ping Periscope"] = {
95485,
},
["Periskop"] = {
95486,
},
["Summon Periscope Bunny"] = {
95487,
},
["Periscope Initialize"] = {
95488,
},
["Teleport (Horde Sub) - Demon Creator"] = {
95490,
},
["Electrical Discharge Trigger"] = {
95499,
},
["Steam Aura"] = {
95503,
},
["Funken schlagen"] = {
95519,
95520,
},
["+3 Bergbau"] = {
95521,
},
["Ace: Play Goblin Movie"] = {
95523,
},
["Bounce Achievement Aura"] = {
95529,
},
["Bounce Achievement Apply Aura"] = {
95531,
},
["Transform: Scorch Mark"] = {
95533,
},
["Schattenatem"] = {
95536,
109667,
109669,
109673,
170757,
183710,
219960,
219961,
221249,
221251,
305515,
403836,
466868,
467218,
467220,
472217,
1231277,
1231287,
1307494,
1307501,
1307518,
1308214,
1308238,
},
["Achievement Check - Fungalophobia"] = {
95540,
},
["Achievement Check Clear - Fungalophobia"] = {
95541,
},
["Rache von van Cleef"] = {
95542,
},
["Ripsnarl Achievement Aura"] = {
95647,
},
["Remove Ripsnarl Achievement Aura"] = {
95648,
},
["Cookie Achievement Aura"] = {
95650,
},
["Remove Cookie Achievement Aura"] = {
95651,
},
["Heartsong (DND)"] = {
95653,
},
["Vanessa Achievement Spell"] = {
95654,
},
["Säule des Lichts"] = {
95660,
147974,
1258597,
1273074,
},
["Alle Flaschen austrinken"] = {
95662,
},
["Instabiler Mix"] = {
95663,
130154,
},
["Mount Speed Mod: Advanced Swimming Mount"] = {
95664,
},
["Clear Invis Detection"] = {
95670,
},
["Das dunkle Zeichen"] = {
95671,
},
["Die große Welle"] = {
95672,
},
["Segen des Schwarzmeers"] = {
95675,
},
["See Invis"] = {
95676,
},
["Increased Fear Break Threshold"] = {
95677,
},
["In dunkelster Nacht"] = {
95678,
127890,
},
["Bind to Stagecoach Crash Site [INTERNAL]"] = {
95679,
},
["Flame Breath [INTERNAL ONLY]"] = {
95681,
},
["Attack Animation DW [INTERNAL ONLY][Loud]"] = {
95691,
},
["Flame Breath DW [INTERNAL ONLY]"] = {
95692,
},
["Lunge Animation DW [INTERNAL ONLY]"] = {
95693,
},
["Wound Animation DW [INTERNAL ONLY][Loud]"] = {
95694,
},
["Wound Animation [INTERNAL ONLY][Loud]"] = {
95695,
},
["Play Movie [INTERNAL]"] = {
95696,
},
["Gnomischer Gravitationsbrunnen"] = {
95705,
},
["Coffer of Promise Initialize - from gossip"] = {
95708,
},
["Mending (DND)"] = {
95709,
},
["Röntgenzielerfassung"] = {
95712,
},
["Gnomish X-Ray (DND)"] = {
95713,
},
["Twilight Portal Visual"] = {
95716,
},
["Summon Baited Black Drake Vehicle [INTERNAL ONLY]"] = {
95722,
},
["Wut der Erde"] = {
95724,
},
["Emergency Fire Ward [INTERNAL ONLY]"] = {
95730,
},
["Neustarten"] = {
95732,
},
["Klingensturm (Schildhand)"] = {
95738,
225307,
},
["Instakill Valiona"] = {
95741,
},
["Instakill Theralion"] = {
95742,
},
["Clear Achievement Credit"] = {
95745,
98840,
},
["Finsternisenergie"] = {
95746,
},
["Player Summon Camera"] = {
95747,
},
["Battlecamera Threat [INTERNAL]"] = {
95748,
},
["Seelensteinauferstehung"] = {
95750,
152364,
},
["Despawn All Summons LAB [INTERNAL]"] = {
95752,
},
["Forcecast Despawn All Summons LAB [INTERNAL]"] = {
95753,
},
["Eigenwilliger Gluttopas"] = {
95754,
},
["Transparenter Gluttopas"] = {
95755,
},
["Prunkvoller Gluttopas"] = {
95756,
},
["Learn Enable Worgen Altered Form [INTERNAl]"] = {
95758,
},
["Learn Darkflight [INTERNAL]"] = {
95759,
},
["Podium Invisibility [INTERNAL]"] = {
95761,
},
["Agonie und Qualen"] = {
95762,
},
["Zum Mastraum teleportieren"] = {
95770,
},
["Zur Gießerei teleportieren"] = {
95771,
},
["Zum Schiff teleportieren"] = {
95772,
234580,
251381,
},
["Blitzwolken"] = {
95783,
},
["Artillery Setup Aura"] = {
95785,
},
["Mondkinküken"] = {
95786,
95909,
243333,
243348,
244151,
244155,
244157,
244158,
244869,
247428,
247429,
},
["Mini-Ragnaros"] = {
95787,
},
["Twilight Xplosion (DND)"] = {
95789,
},
["Twilight Xplosion Birth (DND)"] = {
95790,
},
["Learning (DND)"] = {
95794,
},
["Blitzkrieg Initialize PREVENT SPELL 01"] = {
95795,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["[DND] LR"] = {
95802,
},
["[DND] LR 1"] = {
95803,
},
["[DND] LR 2"] = {
95804,
},
["[DND] Summon Basic Campfire"] = {
95811,
},
["Moonkin Hatchling Passive [DND]"] = {
95812,
},
["[DND] Despawn Basic Campfire"] = {
95813,
},
["Moonkin Hatchling Flower [DND]"] = {
95815,
},
["Winds Distance Checker, Reset Check"] = {
95816,
},
["Nazgrim's Re-Breather"] = {
95819,
},
["Ride Vehicle vashj'ir HORDE"] = {
95820,
},
["Verderbter Cho'gall"] = {
95821,
},
["Flames (DND)"] = {
95823,
},
["Lava Visual (DND)"] = {
95824,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - WITH WATER BREATHING"] = {
95829,
},
["Ride Vehicle WITH WATER BREATHING"] = {
95830,
},
["Cancel Water Breathing"] = {
95831,
},
["Vashj'ir Vehicle Water Breathing Aura"] = {
95833,
},
["Worgen Enabler Cheat [INTERNAl]"] = {
95834,
},
["Wasseratmung abbrechen"] = {
95835,
},
["Summon Stunt Double [INTERNAL ONLY]"] = {
95837,
},
["Force Player to Cast Double [INTERNAL ONLY]"] = {
95838,
},
["Gilneas Quest Invisibility Detection - 10 min - 10 [INTERNAL]"] = {
95840,
},
["Smoke From Fire Slow (.3) [INTERNAL ONLY]"] = {
95843,
},
["Water Splash Timer Aura"] = {
95844,
},
["Dark Scout Tracker [INTERNAL]"] = {
95845,
},
["Enter Fight Phase Script"] = {
95848,
},
["Phase Aura - Briny Cutter and Honor's Tomb"] = {
95849,
},
["Phase Aura - Immortal Coil"] = {
95850,
},
["Killing Spree (DND)"] = {
95851,
96430,
101879,
101880,
101881,
101882,
109833,
110661,
110662,
140188,
140190,
140191,
140192,
143342,
148590,
},
["Bonbonreiniger"] = {
95853,
},
["Spieler teleportieren"] = {
95856,
95857,
137541,
139936,
140740,
141311,
187031,
239316,
239317,
248859,
248860,
306216,
306219,
320320,
320321,
},
["Update Auras"] = {
95863,
140428,
},
["Versunkene Kiste der Horde öffnen"] = {
95864,
},
["Schwebendes Kadaversammeln"] = {
95868,
},
["Blitz in der Flasche"] = {
95870,
261636,
261642,
261644,
268544,
272696,
272697,
272698,
277659,
277660,
277661,
},
["Meteormagnet"] = {
95871,
},
["Unvergängliche Flammen"] = {
95872,
},
["Item - Proc Crit Rating - hw"] = {
95873,
},
["Sengende Worte"] = {
95874,
223956,
235007,
235008,
},
["Herzfunken"] = {
95875,
},
["La-Las Lied"] = {
95877,
},
["Magen des Verschlingers"] = {
95879,
},
["Uhr des Abgesandten"] = {
95880,
},
["Omarions Gabe"] = {
95881,
},
["Unterfürstenmandibula"] = {
95882,
},
["Fall of Neferset City Check"] = {
95908,
},
["Cosmetic - Ring of Frost Sound"] = {
95910,
},
["The Biggest Egg Ever: Mechachicken's Idle Sound"] = {
95913,
},
["The Biggest Egg Ever: Egg's Idle Sound"] = {
95914,
},
["Ping Brann 03"] = {
95915,
},
["AI Cast Summon Lunk"] = {
95916,
},
["HMC Test Spell - Powerful Mage Channel"] = {
95918,
},
["Cancel See Invis"] = {
95919,
99648,
103052,
},
["Blauschuppensiegel erschaffen"] = {
95921,
},
["Summon Test Pet"] = {
95925,
},
["Bullet Time Credit (Achievement)"] = {
95929,
},
["Bullet Time Reset (Achievement)"] = {
95930,
},
["Blackout Instant"] = {
95941,
},
["Klauenstoß"] = {
95948,
},
["Wintersaber Cub 1.25"] = {
95951,
},
["Wintersaber Cub 1.50"] = {
95952,
},
["Wintersaber Cub 1.75"] = {
95953,
},
["Wintersäblerjunges aufheben"] = {
95954,
97178,
},
["Winterquelljunges aufheben"] = {
95955,
},
["Remove Negotiator Aura (Self)"] = {
95956,
},
["Hold Torch Visual"] = {
95957,
},
["Force Cast Throw Torch Visual"] = {
95960,
},
["Löschmittel"] = {
95964,
96022,
},
["Cancel Flight Aura with Parachute"] = {
95965,
},
["Wutermüdet"] = {
95966,
},
["Wintersäblerjunges füttern"] = {
95968,
95994,
},
["Wintersäblerjunges beschwören"] = {
95971,
},
["Erleichtert"] = {
95987,
162410,
},
["Verehrung der Flamme"] = {
95988,
},
["[DND] Force Cast - Reverence for the Flame"] = {
95989,
},
["Stormwind Wickerman Worgen Transform Spell"] = {
95999,
},
["Gilnean Worgen Transform - Male"] = {
96001,
},
["Gilnean Worgen Transform - Female"] = {
96002,
},
["Startvorbereitung"] = {
96003,
},
["Teleport nach Unterstadt"] = {
96005,
100027,
},
["Teleport nach Sturmwind"] = {
96006,
100028,
192757,
208514,
298252,
299565,
},
["Genn Greymane Worgen Transform"] = {
96008,
},
["Wintersaber Cub Aura Periodic"] = {
96009,
},
["[DND] Hallow's End Event"] = {
96010,
100043,
},
["Wintersaber Cub Aura"] = {
96011,
},
["Burrow Credit to Master"] = {
96012,
},
["Bau reinigen"] = {
96013,
},
["Despawn Burrow"] = {
96015,
},
["Nach Hause zurückkehren"] = {
96017,
100030,
234229,
271747,
272495,
272496,
274249,
321572,
325738,
332639,
365638,
369282,
383151,
1225211,
1227883,
1227964,
},
["Apply Burrow Aura to Cub"] = {
96018,
},
["Cancel Burrow Aura on Cub"] = {
96019,
},
["Schlotternachtsbeschwörung"] = {
96020,
100042,
},
["Snowball Impact Visual (Large)"] = {
96023,
},
["Force Cast Horde Embers Buff"] = {
96025,
},
["Wasser sprühen"] = {
96028,
96029,
140814,
},
["Rabbit Quest Query"] = {
96031,
},
["Waschen"] = {
96040,
1247051,
1284084,
},
["Stinkbombe!"] = {
96041,
},
["+12 Angelfertigkeit"] = {
96043,
},
["Feurige Wiedergeburt"] = {
96047,
101363,
101378,
},
["Wintersäblerspielzeug zusammensetzen"] = {
96048,
},
["Wintersäblerspielzeug werfen"] = {
96059,
},
["Wintersaber Toy - Signal to Cub"] = {
96060,
},
["Dismount Taxi Poof (Cosmetic)"] = {
96086,
},
["Gefüttert"] = {
96087,
123803,
382496,
},
["Pyroschlag des Schreckensmagiers"] = {
96088,
},
["Strohpuppe entzünden"] = {
96090,
},
["Meisterangler"] = {
96091,
},
["Erlass der Dunklen Fürstin"] = {
96092,
96165,
},
["Wintersaber Toy State"] = {
96093,
},
["Look for Children - Make them Run"] = {
96094,
},
["Nach Kindern suchen"] = {
96095,
},
["Wintersäblerspielzeug tragen"] = {
96096,
},
["Öl absaugen"] = {
96106,
96107,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["Wintersaber Cub Daily Counter"] = {
96110,
},
["Force Cast Clear Aura and Growth Credit"] = {
96111,
},
["Launch [INTERNAL]"] = {
96114,
96185,
},
["Böses Lachen"] = {
96116,
},
["[DND] Toss Stink Bomb Credit"] = {
96117,
},
["Kokosnüsse sammeln"] = {
96120,
},
["Teleport to Fungalmancer"] = {
96121,
},
["Aggra Ping [INTERNAL]"] = {
96122,
},
["Forcecast Aggra Ping [INTERNAL]"] = {
96123,
},
["Lebensrettende Vorrichtung aufstellen"] = {
96125,
96132,
},
["Samuelson getötet"] = {
96126,
},
["Schmurgelnde Murgelschnauze"] = {
96133,
},
["Mesmerisierender Blick"] = {
96137,
},
["Wrynn Tonic"] = {
96145,
},
["Kleiner Kriegshäuptling"] = {
96146,
},
["Der Kellnerspion"] = {
96147,
},
["Reichweitenerhöhung von Wurzeln"] = {
96148,
},
["Wyrmrest Guardian: Instant Kill Flame Breath"] = {
96150,
},
["Informationen des Zwielichtspions"] = {
96151,
},
["Gast beschuldigen"] = {
96153,
},
["Verärgerte Betäubung"] = {
96154,
},
["Haustierretter"] = {
96159,
},
["Graumähnes Entschlossenheit"] = {
96161,
96168,
},
["Force Cast Decree of the Dark Lady 80-85"] = {
96164,
},
["Force Cast Decree of the Dark Lady 1-79"] = {
96166,
},
["Aeosera Kill Credit"] = {
96167,
},
["Force Cast Greymane's Resolve 1-79"] = {
96169,
},
["Force Cast Greymane's Resolve 80-85"] = {
96170,
},
["Verderbte Eierschale"] = {
96173,
},
["Portal Effect: Orgrimmar"] = {
96177,
278496,
},
["Portal Effect: Stormwind"] = {
96178,
278492,
},
["Imprisoned Trigger [INTERNAL]"] = {
96180,
},
["Faerie Circle Base"] = {
96181,
},
["Gabe des Herzens"] = {
96184,
},
["Faerie Circle Wind Chimes"] = {
96186,
},
["Faerie Dragon's Song"] = {
96187,
101485,
},
["Fungalmancer Kill Credit"] = {
96188,
},
["Sled Spray"] = {
96194,
},
["Sled Impact"] = {
96195,
},
["Netz der Totenwinde"] = {
96198,
96199,
},
["Kontroller anflüstern"] = {
96200,
},
["Swabbing Duty: Credit (Cheating)"] = {
96202,
},
["Garroshs Autogramm"] = {
96205,
},
["Emote State - ReclinedMount"] = {
96214,
},
["Diamantseele"] = {
96219,
},
["Flammkinnpyromanen beschwören"] = {
96221,
},
["Spur des Brandstifters"] = {
96222,
},
["Run Speed Marker"] = {
96223,
},
["Firestarter Trail Effect"] = {
96224,
},
["Force Reaction Gelkis (SELF)"] = {
96225,
},
["Lebhafter Traumsmaragd"] = {
96226,
},
["Start Quest: Good News... Bad News"] = {
96232,
},
["Käferbegleiter"] = {
96233,
},
["Hundebegleiter"] = {
96234,
},
["Fuchsbegleiter"] = {
96235,
},
["Affenbegleiter"] = {
96236,
},
["Schieferspinnenbegleiter"] = {
96237,
},
["Joust Lance Cleanup"] = {
96238,
},
["Sub Cavern Kill Credit 2"] = {
96240,
},
["Forcecast Move Horde Occupants to Land 2"] = {
96241,
},
["Arkanum der boshaften Intelligenz"] = {
96245,
},
["Arkanum der boshaften Beweglichkeit"] = {
96246,
},
["Arkanum der boshaften Stärke"] = {
96247,
},
["Twilight Totem Despawn"] = {
96248,
},
["Große Inschrift der boshaften Intelligenz"] = {
96249,
},
["Große Inschrift der boshaften Stärke"] = {
96250,
},
["Große Inschrift der boshaften Beweglichkeit"] = {
96251,
},
["Flüchtiger Alchemistenstein"] = {
96252,
},
["Lebhafter Alchemistenstein"] = {
96253,
370677,
375626,
396047,
},
["Leuchtender Alchemistenstein"] = {
96254,
},
["Agiler Irrlichtdiamant"] = {
96255,
},
["Widerscheinender Irrlichtdiamant"] = {
96256,
},
["Brennender Irrlichtdiamant"] = {
96257,
},
["Himmelssturznova beschwören"] = {
96260,
},
["Bewegungsunfähigkeit (Sturmangriff)"] = {
96273,
},
["Earthquake Camera Shake - Only Seen By Caster"] = {
96274,
96275,
},
["Time Out - Rope Effect"] = {
96276,
},
["Time Out - Run Away"] = {
96277,
},
["Vanessa Cosmetic Bomb State"] = {
96280,
},
["Pulverexplosion"] = {
96283,
},
["+1 Angelfertigkeit"] = {
96285,
},
["Verstärkte Angelschnur"] = {
96286,
},
["Keine Manaregeneration"] = {
96301,
262173,
1226737,
},
["See Buzzer Sparkles"] = {
96302,
},
["Abkömmling von Tortolla"] = {
96303,
97984,
},
["Kalythas Spukmedaillon"] = {
96312,
},
["Die \"Nuckelpinne\" beschwören"] = {
96315,
},
["Zanzils Wiederbelebungselixier"] = {
96316,
96317,
96319,
96470,
},
["Lucky Bucket Quest Credit"] = {
96318,
},
["Tol Barad - Farson Hold Escort - Grant Credit Horde2"] = {
96322,
},
["Tol Barad - Farson Hold Escort - Grant Credit Alliance2"] = {
96323,
},
["Frostbrandformel"] = {
96325,
96331,
96449,
96844,
},
["Lucky Bucket Trigger 01"] = {
96327,
},
["Toxische Qual"] = {
96328,
},
["Ruhestein des Helden"] = {
96333,
},
["Ruhestein des Veteranen"] = {
96334,
},
["Zanzils Gruftgas"] = {
96335,
96338,
96339,
},
["Voodoogeschoss"] = {
96346,
},
["Tödliches Tonikum"] = {
96348,
},
["Summon Firebeak Enabler"] = {
96352,
},
["Portalaura des Hyjal"] = {
96353,
},
["Feuerfeste Zügel"] = {
96354,
},
["[DND] Quest Credit - Wickerman"] = {
96355,
},
["Quest starten"] = {
96356,
227326,
231367,
235106,
235665,
235715,
235716,
235722,
235858,
236050,
236051,
236052,
236053,
254294,
264733,
273245,
273250,
274509,
275199,
275292,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278113,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279267,
279477,
279521,
280217,
281532,
284076,
285241,
285242,
285244,
285249,
286356,
286414,
286670,
286757,
287033,
287115,
310656,
318308,
321200,
321201,
325496,
325642,
326143,
337925,
339093,
345483,
345488,
345734,
345735,
348733,
349792,
349867,
360028,
362891,
365454,
389706,
394401,
398560,
439987,
444445,
},
["Kräftemessen"] = {
96357,
},
["Ei von Hakkar erschaffen"] = {
96358,
},
["Schriftrolle von Hakkar erschaffen"] = {
96359,
},
["Summon Firebeak Vehicle"] = {
96360,
},
["Archäologiekiste"] = {
96362,
},
["Warmer Dampf"] = {
96372,
},
["Flammenblüte"] = {
96375,
96376,
167351,
167353,
},
["Portaleffekt: Gnomeregan"] = {
96380,
},
["Gift speien"] = {
96415,
},
["Tränen aus Blut"] = {
96422,
96435,
96438,
96439,
96440,
},
["Peitsche der Agonie"] = {
96423,
},
["Brain of Iso'rath Kill Credit"] = {
96428,
},
["Fiery Barrier (DND)"] = {
96431,
},
["Zerbrochener Zahn"] = {
96432,
},
["Thermalsprung"] = {
96441,
96443,
98132,
98506,
98574,
98832,
101848,
101852,
},
["Finsterer Schlummer"] = {
96446,
},
["Toxisches Tonikum"] = {
96454,
},
["Toxischer Kessel"] = {
96456,
},
["Welle der Agonie"] = {
96457,
96459,
96460,
96461,
96465,
96532,
96542,
98269,
98270,
346829,
346831,
},
["Thermaltasche"] = {
96463,
},
["Einflüsterungen von Hethiss"] = {
96466,
96469,
},
["Schlickbestie beschwören"] = {
96474,
},
["Toxische Verbindung"] = {
96475,
96476,
96477,
96478,
},
["Schlammige Spur identifiziert"] = {
96479,
},
["Aura des Blutfürsten"] = {
96480,
},
["Roten Kessel leeren"] = {
96486,
},
["Grünen Kessel leeren"] = {
96487,
},
["Blauen Kessel leeren"] = {
96488,
},
["Gepanzerter Razzashiraptor"] = {
96491,
},
["Rache des Geistes"] = {
96493,
96494,
115549,
},
["Fire Portal Visual"] = {
96495,
},
["Präsenz von Malorne"] = {
96498,
101376,
},
["Schneller zulianischer Panther"] = {
96499,
},
["Drachenfalke der Amani"] = {
96503,
},
["Punting Season: Child of Tortolla On Interact"] = {
96504,
},
["Mietchopper fahren"] = {
96505,
},
["Effektvorbereitende Windwarnung"] = {
96508,
},
["Atem von Hethiss"] = {
96509,
96744,
96752,
96753,
},
["Vorratstasche"] = {
96510,
447392,
},
["Segen des Schlangengottes"] = {
96512,
97019,
},
["Brennende Klinge beschwören"] = {
96513,
96786,
},
["Wütende kleine Eichel"] = {
96514,
},
["Lache der ätzenden Tränen"] = {
96515,
96520,
96521,
96754,
96755,
96756,
},
["Düsentopfs Teleport"] = {
96522,
},
["Hyjal Blossom Forcecast"] = {
96523,
},
["Hyjal Blossom Visual"] = {
96524,
},
["Hyjal Blossom Effect"] = {
96525,
},
["Silberblitz X-831 beschwören"] = {
96526,
104960,
104966,
104969,
104970,
105042,
},
["Cosmetic - Entangling Roots Visual (Large, Instant)"] = {
96527,
},
["Schrein von Bethekk"] = {
96528,
},
["Thermal Pocket Visual State"] = {
96529,
},
["Urtümliches Erwachen"] = {
96530,
96892,
1250701,
},
["Zorn der Uralten"] = {
96531,
96896,
254801,
},
["Schlangenaugen"] = {
96533,
141967,
275846,
275858,
275863,
},
["4.1 - ZG Event Phase"] = {
96535,
98688,
},
["Venom Totem Beam Left"] = {
96536,
96936,
},
["Venom Totem Beam Right"] = {
96537,
96937,
},
["Pipe Flush Knockback Search Effect"] = {
96538,
},
["Pipe Flush Knockback Search Trigger"] = {
96539,
},
["Mount Caravan Kodo (Part 03)"] = {
96541,
},
["Sethria's Roost Squad Aura"] = {
96543,
},
["Summon Hyjal Protector (Tank)"] = {
96544,
},
["Summon Hyjal Protector (Melee)"] = {
96545,
},
["Summon Hyjal Protector (Ranged)"] = {
96546,
},
["Summon Hyjal Protector (Healer)"] = {
96547,
},
["Lastkodo rufen 3"] = {
96548,
},
["Urtümlicher Segen"] = {
96559,
},
["Wort von Hethiss"] = {
96560,
},
["Gidwin Goldzopf beschwören"] = {
96564,
},
["Summon Kodo Part 3"] = {
96566,
},
["Pantherjunges"] = {
96571,
},
["Pet Sit or Sleep"] = {
96573,
},
["Sleepy Pet (No Zs)"] = {
96577,
},
["Flottenmeister Seehorn beschwören"] = {
96584,
},
["Maximilian von Nordhain beschwören"] = {
96585,
},
["Linken beschwören"] = {
96586,
},
["Tony Zweihauer beschwören"] = {
96587,
},
["Obersten Kriegsfürsten Cromush beschwören"] = {
96588,
},
["Todeswache Darnell beschwören"] = {
96589,
},
["Mankrik beschwören"] = {
96590,
262622,
},
["4.1 - ZG Event Phase - Bwemba"] = {
96591,
},
["Rachsüchtiges Zerkrachen"] = {
96593,
},
["Zen'Kiki beschwören"] = {
96595,
},
["Blondlocke beschwören"] = {
96596,
},
["Norsala beschwören"] = {
96597,
},
["Mrgl-Mrgl beschwören"] = {
96598,
},
["Mog'dorg beschwören"] = {
96599,
},
["Nat Pagle beschwören"] = {
96600,
202775,
},
["Lunk beschwören"] = {
96601,
},
["Remove Dodge/Parry"] = {
96602,
},
["Vanira beschwören"] = {
96603,
},
["Tarenar beschwören"] = {
96604,
},
["Den Springer beschwören"] = {
96606,
},
["Theldurin beschwören"] = {
96607,
},
["Goldmine beschwören"] = {
96608,
},
["Gurgthock beschwören"] = {
96610,
},
["Johnny Imba beschwören"] = {
96611,
},
["Slinky beschwören"] = {
96612,
},
["Bwembas Hilfe"] = {
96613,
},
["Westfall Tour Credit"] = {
96615,
},
["[ph] Bwemba Cleanse Serpent Poison"] = {
96616,
99138,
},
["Transform Removal Primer"] = {
96617,
},
["Choluna beschwören"] = {
96622,
157942,
170413,
},
["Hemet beschwören"] = {
96623,
},
["Xylem beschwören"] = {
96624,
},
["Vargoth beschwören"] = {
96625,
},
["Lan'dalock beschwören"] = {
96626,
},
["Chromie beschwören"] = {
96627,
},
["Calder beschwören"] = {
96628,
202264,
202548,
},
["Hobart beschwören"] = {
96629,
},
["[ph] Bwemba Cleanse Serpent Poison 2"] = {
96630,
},
["Venoxis Ult Cosmetic Missile"] = {
96634,
},
["Blutgift"] = {
96637,
96638,
96842,
97099,
97110,
417406,
417409,
1284208,
1284210,
1284470,
1290178,
},
["Suchen"] = {
96643,
102222,
102223,
102225,
166330,
179341,
179343,
179787,
208755,
208765,
215011,
259487,
263249,
265602,
265608,
265609,
265611,
265612,
285910,
289700,
301946,
309513,
312265,
324243,
326881,
327700,
331218,
331220,
340626,
343348,
349924,
359845,
359881,
359882,
359883,
370300,
383419,
398208,
442126,
472833,
1225738,
1226635,
1242632,
1268691,
1290260,
1290360,
},
["Giftentzug"] = {
96653,
1302018,
1302078,
},
["Hinterhalt der Brennenden Klinge"] = {
96655,
96656,
96692,
},
["Alpträume erwecken"] = {
96658,
},
["Force Cast Summon Burning Blade"] = {
96659,
},
["Netz der Brennenden Klinge"] = {
96661,
},
["Wirbelwind beschwören und aufsitzen"] = {
96663,
},
["Karawanenwagen von Mor'shan stehlen"] = {
96664,
},
["Sand Vortex w/Whirlwind Anim"] = {
96665,
},
["Balgor Peitschschwinger entführen"] = {
96677,
96701,
},
["Giftiger Ausstoß"] = {
96678,
96680,
96681,
96685,
136644,
},
["Enthaupten"] = {
96682,
96684,
134912,
134916,
134919,
134990,
134992,
135000,
135549,
144093,
149334,
274778,
314847,
319334,
410252,
410254,
410255,
410258,
451060,
451067,
451070,
1298810,
1298811,
},
["Geisterwelt"] = {
96689,
98861,
144145,
155161,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis"] = {
96695,
},
["Blitzerfüllung"] = {
96697,
418592,
447982,
},
["Summoned Entrance Effect"] = {
96705,
},
["Schleimangriff!"] = {
96706,
},
["Air to Ground Lightning Visual"] = {
96708,
96709,
},
["Ohgan beschwören"] = {
96717,
},
["Netz der Brennenden Klinge entfernen"] = {
96719,
},
["Slime Attack State"] = {
96720,
},
["Ohgans Befehle"] = {
96721,
96722,
},
["Ohgan wiederbeleben"] = {
96724,
},
["Schleimangriff beenden"] = {
96726,
},
["Ohgan Heart Visual"] = {
96727,
},
["Wildfeuer"] = {
96728,
96731,
116793,
151506,
},
["Permanent Feign Death (Stun)"] = {
96733,
108806,
135781,
},
["Angriff der Wächter aufhalten"] = {
96734,
},
["Hass auf Null"] = {
96735,
},
["Generic Quest Invisibility Detection 11"] = {
96737,
105362,
},
["Vernichtendes Schmettern"] = {
96739,
96740,
96742,
96743,
96760,
96761,
97385,
155992,
156018,
156046,
156088,
156089,
158053,
159142,
165944,
168766,
224664,
279848,
301135,
301145,
301146,
301148,
301150,
301156,
302964,
343911,
347274,
408969,
408972,
408973,
1218457,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle"] = {
96747,
},
["Mount Caravan Kodo (Part 04)"] = {
96748,
},
["Summon Kodo Part 4"] = {
96749,
},
["Lastkodo rufen 4"] = {
96750,
},
["4.1 - ZG Event Phase - Cat Hunter"] = {
96751,
},
["Guise of the Venom Priestess"] = {
96759,
},
["Signal an Ehrenwache"] = {
96763,
},
["Blumen platzieren"] = {
96765,
},
["Schattiger Schuss"] = {
96767,
},
["Furnace Fire Visual"] = {
96769,
97407,
97408,
99667,
99669,
},
["Signal an Berater Belgrum"] = {
96770,
},
["4.1 - ZG Event - Nessingwary - Big Cat Knockdown"] = {
96773,
},
["4.1 - ZG Event - Nessingwary - Big Cat Root"] = {
96775,
},
["Signal an Malfurion Sturmgrimm"] = {
96787,
},
["Mor'shan Delivery Credit"] = {
96788,
},
["Segen ersuchen"] = {
96790,
97559,
126297,
},
["Gift werfen"] = {
96797,
107113,
196039,
331842,
423819,
423826,
},
["Tiki Lord Visual"] = {
96798,
96851,
96853,
97147,
97148,
97236,
97237,
},
["Xylems Feuerrune"] = {
96801,
96808,
},
["Bethekks Segen"] = {
96802,
},
["Blubbernde Mixtur"] = {
96804,
},
["Signal to Malfurion Stormrage 2"] = {
96805,
},
["Malfurion verleiht Euch Flügel!"] = {
96807,
},
["Tiki Torch Visual"] = {
96811,
96994,
97377,
},
["Xylems Frostrune"] = {
96813,
96814,
},
["Xylems Schattenrune"] = {
96815,
96816,
},
["Landros Lichling"] = {
96817,
},
["Nachtsäblerjunges"] = {
96819,
},
["Spirit's Vengeance Cancel"] = {
96821,
},
["Generic Quest Invisibility Detection 12"] = {
96823,
},
["Schmelzofenfeuer"] = {
96824,
97375,
100613,
100614,
283529,
},
["Mysteriöses Wachstum"] = {
96825,
1296484,
},
["Rollende Brocken"] = {
96826,
96833,
},
["Rolling Boulders Summon Left"] = {
96827,
},
["Rolling Boulders Summon Center"] = {
96828,
},
["Rolling Boulders Summon Right"] = {
96829,
},
["Rolling Boulders Visual"] = {
96831,
},
["Generic Quest Invisibility Detection 13"] = {
96832,
},
["Explodierender Brocken"] = {
96836,
},
["Rolling Boulders Search Effect"] = {
96839,
},
["Raketenspur"] = {
96840,
255019,
},
["Vehicle Passenger 1 Dummy"] = {
96841,
},
["[DND] Interaction Spell"] = {
96843,
96921,
},
["Generic Quest Invisibility Detection 15"] = {
96845,
98392,
},
["Blue Doll State"] = {
96847,
},
["Inhalt des Spielzeugwagens"] = {
96850,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle - Force"] = {
96852,
},
["Tikibrand"] = {
96859,
96861,
},
["[DND] Launch Quest"] = {
96862,
},
["Papierdrachen beschwören"] = {
96863,
96866,
},
["Doppelpack Papierdrachen benutzen"] = {
96864,
97584,
},
["Blue Cauldron Skybeam"] = {
96867,
},
["Green Cauldron Skybeam"] = {
96868,
},
["Red Cauldron Skybeam"] = {
96869,
},
["Kite String (ACW)"] = {
96870,
},
["Remove See Quest Invis 10"] = {
96878,
149131,
},
["Federgewicht"] = {
96879,
96881,
97117,
},
["Zünglein an der Waage"] = {
96880,
},
["Tikiaugen"] = {
96885,
},
["Wechselimpulsblitzkondensator"] = {
96887,
97119,
},
["Truppen heilen"] = {
96888,
96893,
96898,
96899,
96900,
96901,
96902,
96903,
96904,
96905,
},
["Köstlicher Fisch"] = {
96894,
96895,
},
["Köstliches Fleisch"] = {
96897,
},
["4.1 - ZG Event - Nessingwary - Summon Dirt Mound"] = {
96906,
},
["Leidvolles Heulen"] = {
96909,
},
["Hungerleider"] = {
96910,
97126,
},
["Giftspitze"] = {
96912,
},
["Zanzils Feuer"] = {
96914,
96916,
},
["4.1 - ZG Event - Nessingwary - Create Direhammer's Boots"] = {
96915,
},
["Toogas Panzer"] = {
96919,
},
["Augen von Occu'thar"] = {
96920,
96931,
96932,
97004,
97005,
},
["Nemesis' Rache"] = {
96922,
},
["Titanische Kraft"] = {
96923,
211740,
214938,
},
["Apparat von Khaz'goroth"] = {
96924,
},
["Fieger der Brennenden Klinge beschwören"] = {
96925,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara (Gossip)"] = {
96926,
},
["Segen des Formers"] = {
96927,
96928,
96929,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara"] = {
96933,
},
["Segen von Khaz'goroth"] = {
96934,
97127,
},
["Blick von Occu'thar"] = {
96942,
96946,
97028,
97029,
},
["Drohendes Schicksal"] = {
96945,
96947,
97129,
97130,
},
["Malornes Geweih"] = {
96960,
},
["Spiralbeschuss"] = {
96961,
},
["Nekromantischer Fokus"] = {
96963,
97132,
},
["The Power of Malorne: Summon Stag"] = {
96965,
},
["Lohe des Lebens"] = {
96966,
97136,
},
["Auge der lodernden Kraft"] = {
96967,
97137,
},
["Occu'thars Zerstörung"] = {
96968,
},
["The Power of Malorne: Stag Light Visual"] = {
96969,
},
["Broken Ground Animkit"] = {
96974,
},
["Matrixrestabilisator"] = {
96976,
97138,
},
["Matrix restabilisiert"] = {
96977,
96978,
96979,
97139,
97140,
97141,
116591,
},
["Gefäß der Beschleunigung"] = {
96981,
97143,
},
["Schlammige Spur glitzert"] = {
96982,
},
["4.1 - ZG Event - RC/GG - Summon Bloodlord Mandokir"] = {
96983,
98003,
98477,
98478,
},
["Hypnotisiert"] = {
96985,
},
["Curtain of Frost State"] = {
96986,
},
["Sludge Beast Explosion"] = {
96989,
},
["The Power of Malorne: Guardian's Staff Lightning"] = {
96990,
},
["The Power of Malorne: Guardian's Staff Launch"] = {
96991,
},
["Rückzug beibehalten"] = {
96993,
},
["Eye of Occu'thar Visual"] = {
96995,
},
["Verteidiger des Rebellenlagers"] = {
96998,
96999,
97011,
97828,
97904,
97917,
98023,
98466,
},
["Yogaflamme"] = {
97000,
97001,
},
["Ruf von Anachronos"] = {
97006,
},
["Mal des Feuerfürsten"] = {
97007,
97146,
},
["Feurige Quintessenz"] = {
97008,
97176,
},
["Uraltes versteinertes Samenkorn"] = {
97009,
97177,
},
["Essenz der ewigen Flamme"] = {
97010,
97179,
},
["Stab des Wächters"] = {
97012,
},
["Schattiger Selbstmord"] = {
97013,
},
["Gurub-Angeln"] = {
97014,
},
["Cosmetic - Rope (Base -> Right Hand)"] = {
97015,
},
["Großer böser Voodoo"] = {
97016,
133892,
133896,
133898,
255775,
258233,
},
["Kältekegel essen"] = {
97020,
97602,
},
["Guter Wirt"] = {
97021,
101039,
101040,
101041,
101042,
101043,
101044,
101045,
101046,
101047,
},
["Hakkars Ketten"] = {
97022,
97091,
},
["Weibliche Blutelfenmaske"] = {
97026,
},
["Männliche Blutelfenmaske"] = {
97030,
},
["Sunder Rift Visual"] = {
97031,
},
["Weibliche Draeneimaske"] = {
97033,
},
["Männliche Draeneimaske"] = {
97034,
},
["Weibliche Zwergenmaske"] = {
97035,
},
["Sunder Rift Periodic Visual Effect"] = {
97036,
},
["Verfluchtes Artefakt"] = {
97040,
97060,
},
["Männliche Zwergenmaske"] = {
97054,
},
["Weibliche Gnomenmaske"] = {
97055,
},
["Männliche Gnomenmaske"] = {
97056,
},
["Weibliche Goblinmaske"] = {
97057,
},
["Männliche Goblinmaske"] = {
97058,
},
["Weibliche Menschenmaske"] = {
97059,
},
["Männliche Menschenmaske"] = {
97061,
},
["Weibliche Nachtelfenmaske"] = {
97062,
},
["Männliche Nachtelfenmaske"] = {
97063,
},
["Temperament"] = {
97064,
98958,
},
["Artefakt zerschmettern"] = {
97065,
},
["Sickerndes Gift"] = {
97079,
99130,
},
["Verfluchtes Portal"] = {
97081,
},
["Anachronos Vision Initialize"] = {
97090,
},
["Gruselige Tikimaske"] = {
97095,
100315,
},
["Weibliche Orcmaske"] = {
97096,
},
["Männliche Orcmaske"] = {
97097,
228687,
},
["Venom Totem Beam Center"] = {
97098,
},
["Ruby Rides Vehicle"] = {
97101,
},
["Rubins Leckerli"] = {
97102,
},
["Weibliche Taurenmaske"] = {
97107,
},
["Männliche Taurenmaske"] = {
97108,
},
["Weibliche Trollmaske"] = {
97109,
},
["Männliche Trollmaske"] = {
97111,
},
["Weibliche Untotenmaske"] = {
97112,
},
["Männliche Untotenmaske"] = {
97113,
},
["Weibliche Worgenmaske"] = {
97115,
470377,
},
["Männliche Worgenmaske"] = {
97116,
},
["Egg Satchel"] = {
97118,
98924,
98955,
99264,
},
["Fire Attacker Portal"] = {
97124,
},
["Feuerfeder"] = {
97128,
98734,
98761,
},
["Große gruselige Kürbismaske"] = {
97133,
},
["Gruseliger Hexenhut"] = {
97134,
},
["Children's Costume Aura"] = {
97135,
},
["Gruselige Kürbismaske"] = {
97144,
},
["Weibliche Murlocmaske"] = {
97150,
},
["Geist rufen"] = {
97152,
},
["Clean Up Stink Bomb Quest Credit"] = {
97157,
},
["Männliche Murlocmaske"] = {
97159,
},
["Weibliche Nagamaske"] = {
97162,
},
["Männliche Nagamaske"] = {
97163,
},
["Weibliche Ogermaske"] = {
97165,
},
["Männliche Ogermaske"] = {
97166,
},
["Weibliche Vrykulmaske"] = {
97167,
},
["Feuerklagegeist erscheint"] = {
97168,
},
["Männliche Vrykulmaske"] = {
97169,
},
["Dämpfungszone"] = {
97170,
97171,
97600,
101360,
},
["Schatten von Hakkar"] = {
97172,
97173,
},
["Powder Keg TEST"] = {
97175,
},
["Grünes Gas"] = {
97180,
},
["Spinnwebenfäden"] = {
97182,
97196,
98148,
98149,
98153,
98623,
100535,
},
["Cub's Cravings Completion"] = {
97188,
},
["hotfixmejjs5"] = {
97200,
},
["Feuernetz spinnen"] = {
97202,
99615,
99616,
99617,
99822,
208498,
212057,
},
["Silver Bullet X-831 Rocket Loop Sound"] = {
97203,
},
["Einschlagsexplosion"] = {
97206,
},
["Hovering Animation"] = {
97207,
},
["Hakkar bricht frei"] = {
97209,
},
["Grimfeather Kill Credit"] = {
97214,
},
["Magmafluss"] = {
97225,
97230,
374485,
374492,
374500,
374505,
392438,
394337,
394338,
394339,
394343,
394349,
394359,
409270,
409271,
409273,
409275,
},
["Raketenbahnreise"] = {
97227,
},
["Federkiel der Vogelkönigin"] = {
97241,
97324,
100893,
},
["Call the Flock: Summon Goldwing Hawk"] = {
97242,
},
["Geschmolzenes Stampfen"] = {
97243,
337556,
338367,
},
["Call the Flock: Fly"] = {
97249,
},
["Seelenschild"] = {
97250,
126920,
157017,
231388,
232761,
352994,
},
["Anachronos beschwören"] = {
97251,
},
["Abheben von der Raketenbahn"] = {
97256,
},
["Zeitwächter beschwören"] = {
97257,
},
["New Class Passive Resource Transform"] = {
97263,
},
["Zentriert"] = {
97265,
},
["[DND] Voodoo Zombie - 00"] = {
97266,
98042,
},
["[DND] Voodoo Zombie - 01"] = {
97268,
},
["Call the Flock: Summon Alpine Songbird"] = {
97269,
},
["Call the Flock: Summon Forest Owl"] = {
97270,
},
["[DND] Voodoo Zombie Survivor - 01"] = {
97273,
98044,
},
["[DND] Voodoo Zombie Survivor - 02"] = {
97274,
},
["Call the Flock: Spin"] = {
97280,
},
["Shade Visual"] = {
97285,
},
["Andersweltliche Präsenz"] = {
97291,
},
["Initialization Timer Aura"] = {
97292,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["[DND] Voodoo Zombie - XX"] = {
97296,
},
["Verzerrten Geist beschwören"] = {
97297,
97302,
136481,
},
["Lava speien"] = {
97306,
119433,
119434,
142650,
229398,
280439,
392471,
},
["Boss Emote Anachronos 01"] = {
97310,
},
["Boss Emote Anachronos 02"] = {
97311,
},
["Boss Emote Anachronos 03"] = {
97312,
},
["Lava Burster Transform"] = {
97313,
97562,
},
["Boss Emote Anachronos 04"] = {
97314,
},
["Entführer der Amani beschwören"] = {
97316,
},
["Ergriffen"] = {
97318,
177132,
},
["Geisteressenz entziehen"] = {
97321,
},
["[DND] Ring"] = {
97322,
98383,
98600,
98602,
98609,
98611,
98617,
98621,
98622,
98625,
98627,
98998,
99072,
99111,
99113,
99394,
99406,
99585,
99630,
99636,
99637,
99651,
99797,
230296,
230299,
230300,
230301,
230302,
230303,
230304,
230305,
230306,
230307,
230308,
230309,
230310,
230311,
230312,
230313,
230314,
230315,
230316,
230317,
230318,
230319,
230320,
281099,
290802,
290809,
296124,
296125,
296130,
296131,
319477,
319478,
319479,
319480,
319482,
319483,
319484,
319485,
},
["Eye of the Inferno Effect"] = {
97325,
},
["Instabiler Flammenschild"] = {
97329,
97333,
},
["Unstable Flame Shield Visual"] = {
97331,
},
["Geringe Priestermaske"] = {
97332,
},
["Kesselneutralisierer"] = {
97337,
},
["Gildenchampion"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Intensive Winde"] = {
97344,
},
["Treants Aflame"] = {
97345,
},
["Verzehrende Winde"] = {
97346,
},
["Orcwaisenkind hat die Kontrolle"] = {
97353,
},
["Hippogryph des Flammenschutzes"] = {
97359,
},
["Kletterbaum"] = {
97363,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Force Cast"] = {
97365,
},
["Verzehrende Winde beschwören"] = {
97366,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Gossip Trigger"] = {
97367,
},
["Spinnenangriff"] = {
97369,
114418,
},
["Spinnenbiss"] = {
97370,
154447,
452229,
},
["Rocketway Quest Credit"] = {
97376,
},
["Signal to Lady Sylvanas"] = {
97381,
},
["Signal to Lady Sylvanas 2"] = {
97382,
},
["Signal an Botschafter Sonnenleid geben"] = {
97384,
},
["Kräuter zerstoßen"] = {
97386,
97603,
},
["Zugpferd"] = {
97390,
},
["Anbindepfosten des Kampftrupps"] = {
97394,
},
["Anbindepfosten nutzen"] = {
97401,
},
["Pferd am Anbindepfosten"] = {
97402,
},
["Freiwilliger Ausstieg"] = {
97405,
97661,
},
["Signal to Lady Sylvanas 3"] = {
97413,
},
["Ping All Actors II"] = {
97414,
},
["Player Summon Time Watcher"] = {
97415,
},
["Brüchige Barriere"] = {
97417,
},
["Gierigen Kobold reiten"] = {
97418,
},
["Boss Emote Anachronos 05"] = {
97419,
},
["Boss Emote Anachronos 06"] = {
97420,
},
["Remove Climbing Tree Aura (Tree)"] = {
97422,
},
["Gierigen Kobold beschwören"] = {
97423,
},
["Kilnara Hover"] = {
97428,
97459,
},
["Springen!"] = {
97442,
97456,
137263,
},
["Player Summon Azeroth"] = {
97458,
},
["Remove See Quest Invis 11"] = {
97467,
},
["Has Quest Invis 11"] = {
97468,
},
["Accept Kill Cat? Quest"] = {
97473,
},
["[DND] Complete Quest"] = {
97478,
97856,
},
["Reinblut-Feuerfalke"] = {
97493,
},
["Teufelsfeuerfalke"] = {
97501,
},
["Erfrischender Strom"] = {
97502,
97505,
377270,
377272,
448441,
},
["Aschenweberkokon"] = {
97503,
97535,
97539,
},
["Super Short Ejection Delay"] = {
97504,
},
["[DND] 4.1 - ZG Event - Flight"] = {
97506,
98026,
},
["Heulen der Seelen"] = {
97511,
},
["Kochender Giftblitz"] = {
97515,
},
["Segen von Aessina"] = {
97517,
},
["Gefangenen Druiden des Hyjal beschwören"] = {
97518,
97986,
},
["Halazzi Achievement Spell"] = {
97519,
},
["Has Quest Invis 12"] = {
97522,
},
["Remove See Quest Invis 12"] = {
97525,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura"] = {
97528,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Pulse"] = {
97529,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Result"] = {
97530,
},
["Nalorakks Fähigkeiten"] = {
97531,
},
["Schaden am Aschenweberkokon"] = {
97532,
},
["Boss Emote Anachronos 07"] = {
97533,
},
["Ping Azeroth"] = {
97534,
},
["Lavaregen"] = {
97536,
97544,
97545,
97549,
97551,
97552,
280441,
280443,
280444,
393332,
393333,
395408,
},
["Summon Lava Parasite Timer, NW"] = {
97540,
},
["Summon Lava Parasite Timer, N"] = {
97541,
},
["Summon Azeroth Bunny"] = {
97542,
},
["Summon Lava Parasite Timer, NE"] = {
97543,
},
["Azeroth brennt"] = {
97546,
},
["Summon Azeroth Burning"] = {
97548,
},
["Talk/Say"] = {
97553,
},
["Katzengold benutzen"] = {
97554,
},
["Katzengold"] = {
97555,
473841,
473857,
473883,
473885,
},
["Verderbter Feuerfalke"] = {
97560,
},
["Schattenwächter beschwören"] = {
97561,
100541,
100542,
100543,
100544,
},
["Boss Emote Anachronos 08"] = {
97563,
},
["Kettenfalle des Wächters"] = {
97564,
},
["Kettenfalle"] = {
97565,
},
["Boss Emote Anachronos 09"] = {
97566,
},
["Boss Emote Anachronos 10"] = {
97567,
},
["Boss Emote Anachronos 11"] = {
97568,
},
["Boss Emote Anachronos 12"] = {
97569,
},
["Boss Emote Anachronos 13"] = {
97570,
},
["Koboldkerzenflamme"] = {
97571,
276422,
},
["Lava Burster Base"] = {
97572,
},
["Class Specific Boss Emote"] = {
97573,
},
["360 Verteidigungsfähigkeiten"] = {
97574,
},
["Player Summon Big Clone"] = {
97575,
},
["Summon Big Clone"] = {
97576,
},
["Handle State"] = {
97577,
},
["Reverse Cast Mirror Image II"] = {
97578,
},
["Ping Camera Target"] = {
97580,
},
["Wilder Raptor"] = {
97581,
},
["4.1 - ZG Event - Bravo Company Tech"] = {
97582,
},
["Bwemba Broadcast"] = {
97585,
},
["Ketten des Wächters"] = {
97586,
97607,
97991,
97994,
97996,
},
["Hält Nozdormus Stab"] = {
97589,
},
["Boss Emote Anachronos 14"] = {
97594,
},
["Boss Emote Anachronos 15"] = {
97595,
},
["Ping Camera II"] = {
97596,
},
["Blick des Geisterkriegers"] = {
97597,
},
["Halo"] = {
97598,
},
["Alphaselbst"] = {
97606,
},
["[DND] 4.1 - ZG Event - FL/Bam - Sick Dwarf"] = {
97608,
},
["Signal to Despawn Orphan"] = {
97611,
98288,
98291,
},
["Kite Credit"] = {
97612,
97613,
},
["Ice Cream Credit"] = {
97614,
97615,
},
["Pyrachnis beschwören"] = {
97617,
},
["Pyrachnis: Remove Poison"] = {
97623,
},
["Tarecgosa Scene Initialize"] = {
97624,
},
["[DND] 4.1 - ZG Event - Bwemba Ghost Aura"] = {
97625,
},
["[DND] 4.1 - ZG Event - Big Cat Glowing Eyes Aura"] = {
97626,
},
["Blutwürmer"] = {
97627,
97628,
97630,
195679,
197531,
198494,
282157,
},
["[DND] 4.1 - ZG Evet - Cat Hunter Spawn Check"] = {
97632,
},
["Tarecgosa beschwören"] = {
97633,
98201,
99808,
99871,
100013,
},
["Summon Camera"] = {
97635,
97718,
98065,
98567,
102493,
102805,
105971,
},
["Winterquelljunges"] = {
97638,
},
["Ride Vehicle - Seat 2"] = {
97641,
},
["Fegende Winde"] = {
97647,
97648,
97824,
97826,
172343,
309418,
},
["Boss Emote Tarecgosa 00"] = {
97655,
},
["Ride Vehicle - Seat 3"] = {
97656,
133312,
},
["Boss Emote Tarecgosa 01"] = {
97657,
},
["Boss Emote Tarecgosa 02"] = {
97658,
},
["Boss Emote Tarecgosa 03"] = {
97659,
},
["Signal to Despawn Orphan (H)"] = {
97660,
},
["Verbrannt"] = {
97664,
156404,
304464,
305034,
305037,
412078,
415465,
425483,
441558,
1221036,
1226128,
1227622,
1253913,
},
["Completion Aura"] = {
97669,
},
["Verzauberte Salbe"] = {
97670,
},
["Conclusion Timer Aura"] = {
97677,
},
["Flammenkatzengestalt"] = {
97678,
},
["Flammenskorpionsgestalt"] = {
97679,
},
["Force Cast Summon Orphan (A)"] = {
97680,
},
["Force Cast Summon Orphan (H)"] = {
97683,
},
["Macht der Flamme"] = {
97684,
315480,
315481,
315537,
},
["Amaniluchs beschwören"] = {
97686,
},
["Zielerfassung von 'Blitzeis'"] = {
97693,
},
["Periodic Ping Aura"] = {
97695,
},
["Ring Out Achievement"] = {
97696,
97697,
},
["Vulkanrauch"] = {
97699,
},
["Ragnaros' Wut"] = {
97701,
97903,
101107,
101108,
101109,
101110,
},
["4.1 - ZG Event - Bwemba Says [DND]"] = {
97705,
},
["Cosmetic - Swing (High/High Mount/Sit Chair Low)"] = {
97706,
},
["EoE Cutscene Initialize"] = {
97707,
},
["Zeitloses Auge"] = {
97708,
},
["Scene Summon Script AURA"] = {
97711,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil"] = {
97712,
},
["Teleport Timer"] = {
97713,
132032,
132034,
},
["Flashback Screen Effect"] = {
97715,
},
["Geistheilungskanalisierung"] = {
97717,
},
["Arygos beschwören"] = {
97722,
98636,
},
["Teleport Deathwing"] = {
97726,
},
["Teleport Arygos"] = {
97727,
},
["[DND] Voodoo Zombie - 01a"] = {
97728,
98050,
},
["[DND] Voodoo Zombie - 02a"] = {
97731,
},
["Flammenschutzrune"] = {
97732,
97750,
97751,
97761,
97762,
97763,
97764,
97765,
97766,
97767,
97768,
97769,
97770,
97771,
97772,
100336,
100337,
},
["Entfesselten Flammenwüter beschwören"] = {
97733,
},
["Summon Unbound Flamerager Aura"] = {
97734,
},
["Instabiler Kern"] = {
97735,
360334,
360452,
360453,
360458,
362214,
362216,
369404,
1230601,
1231244,
1231250,
1231251,
1231252,
},
["Ohgan'aka Rope (LH)"] = {
97736,
},
["Ohgan'aka Rope (RH)"] = {
97737,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil - Force Cast"] = {
97739,
},
["Geistige Führung"] = {
97749,
1250818,
1293772,
1293784,
},
["Solarermächtigung"] = {
97752,
211089,
292663,
},
["Interact With Rune 1"] = {
97753,
},
["Interact With Rune 2"] = {
97754,
},
["Interact With Rune 3"] = {
97755,
},
["Interact With Rune 4"] = {
97756,
},
["Interact With Rune 5"] = {
97757,
},
["Interact With Rune 6"] = {
97758,
},
["Flame Protection Runes Extinguished Credit"] = {
97773,
},
["Geschmolzener Spritzer"] = {
97774,
97775,
},
["Schmetterschwanzjunges"] = {
97779,
},
["Leuchtpistole"] = {
97795,
97796,
98311,
230007,
230270,
230342,
230344,
268951,
268959,
269514,
427994,
428000,
},
["Lashtail Hatchling: Bone in Mouth Visual"] = {
97801,
},
["Lashtail Hatchling: Throw Bone"] = {
97803,
},
["Ping Actors"] = {
97804,
285774,
292202,
},
["Lashtail Hatchling Passive"] = {
97809,
},
["Solarkernexplosion"] = {
97820,
},
["Leerenberührt"] = {
97821,
150930,
159078,
166166,
177303,
186135,
200921,
203500,
277754,
281184,
294623,
299171,
300743,
303898,
313198,
313228,
407430,
426298,
1226720,
1264167,
1264426,
1284260,
1312027,
},
["Wave 1 Aggro Proc"] = {
97848,
},
["Wave 2 Aggro Proc"] = {
97849,
},
["Wave 3 Aggro Proc"] = {
97850,
},
["Wave 4 Aggro Proc"] = {
97851,
},
["4.1 - ZG Event - Booty Bay - Warning Booty Bay Quest Complete [DND]"] = {
97859,
},
["4.1 - ZG Event - Cancel Bwemba Aura [DND]"] = {
97864,
},
["Supplicant Channeling (Channel Anim)"] = {
97865,
},
["[DND] Ring Master"] = {
97866,
},
["Wounded Defender Healed Credit"] = {
97867,
},
["Wounded Defender Healing Tracker Proc"] = {
97868,
113376,
120152,
},
["Wounded Defender Heal Tracker Dummy"] = {
97869,
113377,
},
["Boss Emote Arygos 01"] = {
97878,
98657,
},
["Ping Deathwing 01"] = {
97879,
},
["Boss Emote Deathwing 01"] = {
97880,
},
["Boss Emote Deathwing 02"] = {
97881,
},
["Boss Emote Arygos 02"] = {
97883,
98660,
},
["Feurige Klauen"] = {
97884,
99002,
},
["Central Flame Protection Shield"] = {
97885,
},
["Ahnenzweig beschützen"] = {
97890,
},
["Melissa (Adarrah) Achievement Aura"] = {
97905,
},
["Mawago (Mannuth) Achievement Aura"] = {
97906,
},
["Tyllan (Brennan) Achievement Aura"] = {
97907,
},
["Micah (Christian) Achievement Aura"] = {
97908,
},
["Arinoth (Darwen) Achievement Aura"] = {
97909,
},
["Kaldrick (Deez) Achievement Aura"] = {
97910,
},
["Lenzo (Fudgerick) Achievement Aura"] = {
97911,
},
["Melasong (Galathryn) Achievement Aura"] = {
97912,
},
["Harald (Gunter) Achievement Aura"] = {
97913,
},
["Relissa (Hollee) Achievement Aura"] = {
97914,
},
["Eulinda (Kyren) Achievement Aura"] = {
97915,
},
["Rosa (Mitzi) Achievement Aura"] = {
97916,
},
["4.1 - ZG Event Phase - Remove"] = {
97918,
},
["Furnace Fire A"] = {
97921,
},
["Ping Deathwing 02"] = {
97923,
},
["Boss Emote Deathwing 03"] = {
97924,
},
["Boss Emote Deathwing 04"] = {
97925,
},
["Boss Emote Deathwing 05"] = {
97926,
},
["Gewollter Ausstieg"] = {
97928,
98154,
},
["Flammengeborene Zerstörung beschwören"] = {
97935,
},
["[DND] Bwemba Root"] = {
97936,
},
["Deathwing Transform"] = {
97939,
},
["Arygos Transform"] = {
97940,
},
["Turmfeuer"] = {
97943,
97944,
},
["4.1 - ZG Event - Bwemba Says - Location [DND]"] = {
97946,
},
["4.1 - ZG Event - Bwemba Says - Location (Bunny)[DND]"] = {
97947,
},
["Flagge zurückbringen"] = {
97952,
},
["Umschlingendes Netz"] = {
97955,
97959,
97961,
431612,
1292811,
1292817,
1293369,
1293454,
1293458,
},
["A Ritual of Flame: Power Bar (Player)"] = {
97956,
},
["Cosmetic Magic Aura"] = {
97960,
},
["Thermal Vent Pulse"] = {
97963,
97966,
97968,
98579,
98586,
98835,
},
["Thermalauftrieb"] = {
97964,
97965,
97967,
98501,
98502,
98575,
98578,
98585,
98833,
98834,
101849,
101850,
101851,
462679,
},
["Ruhm der Zandalari"] = {
97969,
97970,
97971,
97972,
},
["Heiligen"] = {
97973,
97974,
192158,
192163,
192206,
192307,
215457,
382536,
382538,
},
["The Sanctuary Must Not Fall: Summon Malorne"] = {
97976,
},
["Segen von Zandalar"] = {
97977,
},
["Enable Tower Assault Unit Frame"] = {
97982,
},
["Tektonische Platten"] = {
97987,
},
["Geringeres Erdbeben"] = {
97988,
},
["Suicide (No Log, Very Bloody, No Red State)"] = {
97997,
},
["Periodic Bloody Explosion Self Fear Suicide"] = {
97998,
},
["Wicked Web Sparkle"] = {
97999,
},
["Ruf der Ahnen"] = {
98000,
274738,
302904,
303075,
1306220,
},
["Flammenfontäne"] = {
98002,
98030,
98031,
98035,
100378,
114684,
114685,
114686,
120320,
120321,
120322,
120353,
127468,
330753,
},
["Verteidiger von Grom'gol"] = {
98004,
98005,
98009,
98011,
98012,
98013,
98022,
98470,
},
["Siegel der Flamme"] = {
98006,
427950,
427951,
427952,
1230657,
1230658,
},
["Totem der Geistverbindung"] = {
98007,
98008,
151175,
151203,
151211,
304273,
304278,
304281,
325174,
},
["Vulkanische Geburt"] = {
98010,
99570,
},
["Siegel des Frosts"] = {
98015,
},
["Geistverbindung"] = {
98017,
98020,
98021,
110548,
136763,
136765,
144226,
144227,
150771,
151191,
151231,
151293,
151294,
204314,
242479,
398337,
419956,
},
["Siegel des Todes"] = {
98018,
},
["Siegel zerschmettern"] = {
98024,
98028,
98037,
98039,
},
["See Kalecgos"] = {
98029,
},
["Magma trinken"] = {
98034,
},
["Flammenregen"] = {
98036,
147723,
147724,
147725,
147726,
248358,
393569,
393588,
393593,
399690,
},
["Forlorn Spire Assault Credit"] = {
98041,
},
["Flamme des Lebens"] = {
98045,
},
["Fire Druid: Summon Hamuul"] = {
98046,
},
["Fire Druid: Summon Leyara"] = {
98047,
},
["Summon Forlorn Spire Assault Camera"] = {
98048,
},
["Fire Druid: Burn"] = {
98049,
},
["Weather - Blizzard"] = {
98051,
98062,
},
["Forlorn Spire Assault Phase Timer"] = {
98052,
},
["Teleport: Forlorn Spire, Post Assault"] = {
98053,
},
["Flammeninjektion"] = {
98054,
98059,
},
["Emergency Extraction Initialize"] = {
98061,
},
["Schwelende Wurzeln"] = {
98064,
98078,
100146,
100555,
100556,
100559,
100643,
100658,
},
["Ping 01"] = {
98074,
},
["Beinchen"] = {
98079,
},
["Fire Druid: Summon Hyjal Protector"] = {
98082,
},
["Flame Protection Rune Burst"] = {
98085,
},
["Boss Emote Kalecgos 01"] = {
98086,
98689,
},
["Temp Portal to Hyjal"] = {
98092,
},
["Pflanzige Zerstörung"] = {
98103,
},
["Summon Portal 00 (MAIN)"] = {
98105,
},
["Lylagars Atem"] = {
98106,
98107,
98110,
98111,
},
["Summon Portal 01"] = {
98113,
},
["Eichel beschwören"] = {
98114,
},
["Summon Portal 02"] = {
98116,
},
["Summon Portal 03"] = {
98117,
},
["Summon Portal 04"] = {
98118,
},
["Summon Portal 05"] = {
98119,
},
["Twilight Wyrmkin Transform"] = {
98120,
},
["Summon Wyrmkin Bunny (MAIN)"] = {
98121,
},
["Arcane Explosion Visual (Large)"] = {
98122,
},
["Summon Wyrmkin Bunny 01"] = {
98127,
},
["Summon Wyrmkin Bunny 02"] = {
98128,
},
["Summon Wyrmkin Bunny 03"] = {
98129,
},
["Summon Wyrmkin Bunny 04"] = {
98130,
},
["Summon Wyrmkin Bunny 05"] = {
98131,
},
["Twilight Spellweaver Transform"] = {
98134,
},
["Fragment von Rhyolith beschwören"] = {
98135,
98136,
},
["Wurfspeerbresche"] = {
98137,
98139,
99077,
99078,
99101,
99198,
},
["Zwielichtstrahl"] = {
98138,
105249,
105263,
107965,
110286,
434145,
},
["Boss Emote Kalecgos 02"] = {
98140,
98690,
},
["Bittstellerkanalisierung"] = {
98141,
},
["Paradiesischer Wuchs"] = {
98142,
},
["Feuerpeitscher beschwören"] = {
98144,
98212,
98220,
98298,
},
["[DND] 4.1 - ZG Event - Bwemba Float Aura"] = {
98145,
},
["Felselementare beschwören"] = {
98146,
},
["Emergency Extraction Triggered Script"] = {
98152,
},
["Magmafalle"] = {
98159,
98164,
98170,
98171,
98172,
98179,
282038,
284373,
284374,
},
["Wisp to Portal Pulse Aura"] = {
98161,
},
["Portal to Wisp Response"] = {
98162,
},
["Wyrmkin Pre-Beam Effect"] = {
98163,
},
["Twilight Beam - Left Front"] = {
98165,
},
["Twilight Beam - Right Front"] = {
98166,
},
["Twilight Beam - Rear"] = {
98167,
},
["Kalecgos Beam Impact"] = {
98173,
},
["Arcane Barrage Visual"] = {
98174,
},
["Magmafalleneruption"] = {
98175,
},
["Rattentarnung erschaffen"] = {
98177,
},
["Ratte erschaffen"] = {
98178,
},
["Ratte werfen"] = {
98181,
128806,
148092,
411630,
411814,
},
["Lavabohrer beschwören"] = {
98182,
},
["Feuerkin beschwören"] = {
98183,
},
["Summon Firekin Aura"] = {
98184,
},
["Portal Closed Credit"] = {
98186,
160712,
},
["Small Threat Towards Hyjal Wisp"] = {
98187,
},
["Lava Burster Flower"] = {
98189,
},
["Dead Anim"] = {
98190,
},
["Magmolienpollen"] = {
98191,
},
["Portal Wisp Guardian Aura"] = {
98193,
},
["Twilight Bomb Cast Aura"] = {
98194,
},
["Boss Emote Twilight 01"] = {
98195,
},
["Arcane Blaster Orb"] = {
98196,
98199,
},
["Boss Emote Kalecgos Struggle"] = {
98197,
},
["Boss Emote Twilight 03"] = {
98198,
},
["Teleport Tarecgosa"] = {
98200,
},
["Reverse Cast Invis Beam"] = {
98202,
98828,
102532,
102816,
102841,
104558,
105273,
105286,
108021,
108073,
110342,
110991,
111037,
},
["Tarecgosa Transform"] = {
98203,
98610,
},
["Kampfbär der Amani"] = {
98204,
},
["Hat Ratte"] = {
98208,
},
["Summon Bomb Bunny"] = {
98209,
},
["Violetter Entzug"] = {
98213,
},
["Purple Lightning Periodic"] = {
98215,
},
["Ratte landet"] = {
98216,
},
["Stickranke beschwören"] = {
98217,
},
["Summon Bomb LIGHTNING Bunny"] = {
98225,
},
["Balanceanzeige"] = {
98226,
},
["Schildhandwaffe wegwerfen"] = {
98227,
},
["Bomb Pulse Visual"] = {
98230,
},
["Bomb Pulse"] = {
98231,
},
["Taunt Nearest Attacker"] = {
98234,
},
["Rattenköder"] = {
98238,
157933,
},
["Blutraserei"] = {
98239,
143440,
143442,
144067,
147300,
149336,
156093,
156094,
156100,
160227,
167057,
167058,
198388,
203961,
203962,
214789,
216282,
221796,
250556,
250557,
250558,
250559,
253194,
254901,
265069,
269093,
277592,
278901,
317672,
444055,
453919,
467769,
1248073,
1248074,
1255765,
1256272,
1260192,
1260193,
1264342,
1264343,
1270875,
1295071,
1331311,
1331312,
},
["Ratte anspringen"] = {
98241,
},
["Rattenknabbern"] = {
98242,
},
["Smothering Grasp: Ride Vehicle"] = {
98243,
},
["Glimmender Griff"] = {
98244,
98246,
},
["Legendäre Konzentration"] = {
98245,
},
["Glimmendes Untertauchen"] = {
98248,
},
["Volcano Base"] = {
98250,
},
["Ride Vehicle (Bypass Immunities)"] = {
98251,
},
["Epische Konzentration"] = {
98252,
},
["Außergewöhnliche Konzentration"] = {
98253,
},
["Ungewöhnliche Konzentration"] = {
98254,
},
["Boss Emote Kalecgos 03"] = {
98257,
98692,
},
["Zorn von Ragnaros"] = {
98259,
98263,
},
["Die bittere Pille"] = {
98261,
},
["Lavaröhre"] = {
98265,
},
["Summon Tarecgosa Deathbed"] = {
98267,
},
["Brennender Hunger"] = {
98268,
98283,
98284,
99200,
196432,
364454,
},
["Tarecgosa Immolation"] = {
98271,
98425,
},
["Tarecgosas Angriff"] = {
98273,
},
["Force Worgen Altered Form"] = {
98274,
},
["Bomb Explosion Pulse"] = {
98278,
},
["Macht der Amani"] = {
98279,
98308,
1284399,
},
["Ruf des Raptors"] = {
98280,
98281,
},
["Winziges Verwunden"] = {
98282,
},
["Winziger Spurt"] = {
98292,
},
["Unterirdischen Magmawurm beschwören"] = {
98294,
},
["Blubbern"] = {
98296,
261553,
298932,
298949,
298953,
300407,
420507,
},
["Avrilla beschwören"] = {
98299,
},
["Voluntary Exit Aura"] = {
98301,
100227,
102495,
102817,
104547,
108017,
108072,
110359,
110997,
111052,
113739,
},
["Camouflage Impact"] = {
98306,
98312,
},
["Feuerlinie"] = {
98315,
98316,
125391,
125392,
125399,
133606,
133607,
133609,
185886,
185897,
},
["Heilender Strahl"] = {
98319,
98320,
98321,
98325,
98326,
98327,
261540,
262631,
1296543,
},
["Head Explode: Bloody Meat"] = {
98328,
},
["Heilende Aura"] = {
98329,
98336,
98338,
1244275,
},
["Geschmolzener Samen"] = {
98333,
98495,
98497,
98498,
98520,
100141,
},
["Has Quest Invis 13"] = {
98345,
},
["Pulse Quest Invis 13"] = {
98347,
},
["Remove See Quest Invis 13"] = {
98349,
},
["See Cub Sparkles"] = {
98350,
},
["Summon Attachment Point 1"] = {
98351,
},
["Remove See Quest Invis 14"] = {
98353,
},
["Pulse Quest Invis 14"] = {
98354,
},
["[DND] Has Direhammer's Boots"] = {
98356,
},
["Pulse Quest Invis 15"] = {
98362,
},
["Has Quest Invis 15"] = {
98363,
},
["Remove See Quest Invis 15"] = {
98364,
},
["Summon Attachment Point 2"] = {
98368,
},
["Wilder Beschuss"] = {
98369,
98370,
98371,
100995,
100996,
},
["Wiederbelebten Baum beschwören"] = {
98372,
},
["Summon Bunny Force Cast"] = {
98373,
},
["Skorpionsgestalt"] = {
98379,
},
["Eiscreme des Waisenkindes"] = {
98381,
},
["Eingewickelt!"] = {
98384,
},
["Form Controller"] = {
98386,
},
["At One Phase Aura"] = {
98389,
},
["Clump Check"] = {
98399,
143430,
147126,
147130,
},
["Aschenhund beschwören"] = {
98401,
455476,
},
["Eichelwuchs"] = {
98403,
},
["Elemental Ice Cream 1"] = {
98404,
},
["Abgetrennter Azurflossenkopf"] = {
98414,
},
["The Furnace: Summon Rappelling Bunny"] = {
98428,
},
["The Furnace: Rope Visual"] = {
98429,
},
["The Furnace: Force Rope Visual"] = {
98430,
},
["The Furnace: Cancel Rope Visual"] = {
98431,
},
["At One Initialize"] = {
98432,
},
["Generic Quest Invisibility Detection 16"] = {
98433,
},
["Essenz von Tarecgosa"] = {
98439,
100169,
},
["[DND] Generate Threat"] = {
98442,
},
["Feuriger Zyklon"] = {
98443,
},
["Trinkhorn der Vrykul"] = {
98444,
98569,
},
["In Bernstein eingeschlossen"] = {
98445,
},
["Heimgesuchte Kriegstrommel"] = {
98447,
98556,
},
["Sengende Samen"] = {
98450,
},
["Brennende Kugeln"] = {
98451,
98565,
},
["Vulkanfeuer"] = {
98462,
98463,
},
["Brennende Säure"] = {
98471,
99647,
99934,
99974,
165669,
260021,
},
["Brennendes Tempo"] = {
98473,
99414,
},
["Flammensichel"] = {
98474,
},
["Springende Flammen"] = {
98476,
98535,
101165,
101222,
369939,
370901,
370917,
394917,
403834,
403853,
404308,
404363,
404367,
404368,
404383,
},
["Angekettet"] = {
98479,
111641,
134728,
138549,
145572,
149249,
149250,
151543,
192195,
192196,
192198,
192200,
192214,
192485,
192486,
201792,
201793,
207879,
207892,
226146,
226172,
226182,
226197,
226199,
321309,
324708,
324709,
329895,
333788,
333904,
335360,
336590,
340337,
343528,
343546,
343654,
344216,
344945,
346165,
349956,
350701,
351319,
351954,
352180,
357940,
359100,
359894,
},
["Summon Effect Vehicle"] = {
98480,
},
["Shield: Arcane Blue"] = {
98481,
},
["Initial Banish"] = {
98482,
},
["Qualifying Aura"] = {
98486,
},
["Tarecgosa intro Triggered Script"] = {
98487,
},
["Erhitzter Vulkan"] = {
98493,
},
["Meteorstoß"] = {
98500,
98517,
396406,
396439,
396455,
396463,
396552,
396891,
},
["Meteorexplosion"] = {
98508,
98529,
98817,
},
["Tholos Thermometer"] = {
98511,
},
["How Hot: Northwestern Credit"] = {
98514,
},
["How Hot: Northeastern Credit"] = {
98515,
},
["How Hot: Central Credit"] = {
98516,
},
["Geschmolzenes Inferno"] = {
98518,
134664,
147878,
147879,
147880,
147881,
151675,
151680,
151701,
151742,
151744,
151774,
263440,
270021,
346506,
},
["Capture Point Flag Visual - Alliance Controlled"] = {
98519,
},
["How Hot: Northwestern Pool Trigger Aura"] = {
98521,
},
["How Hot: Northeastern Pool Trigger Aura"] = {
98522,
},
["How Hot: Central Pool Trigger Aura"] = {
98523,
},
["Kollabierender Fels"] = {
98524,
127256,
},
["Meteorwarnung"] = {
98525,
},
["Capture Point Flag Visual - Horde Controlled"] = {
98527,
},
["Panzer einer ausgestorbenen Schildkröte"] = {
98533,
},
["Meteorbrand"] = {
98534,
99071,
99073,
99076,
99083,
99133,
99146,
99566,
155158,
175396,
175811,
175814,
420219,
420220,
},
["Capture Point Flag Visual - Alliance Contested"] = {
98543,
},
["Invis Detection Swap"] = {
98544,
},
["Capture Point Flag Visual - Horde Contested"] = {
98545,
},
["Generic Quest Invisibility Detection 17"] = {
98546,
},
["Heimgesuchte Kriegstrommel benutzen"] = {
98547,
},
["Funke von Rhyolith beschwören"] = {
98552,
98553,
},
["Capture Point Flag Visual - Neutral"] = {
98554,
},
["Capture Point Flag - Neutral State"] = {
98555,
},
["Rüstungsfragment beschwören"] = {
98557,
98558,
},
["Uralter Bernstein"] = {
98560,
},
["Alignment Initialize"] = {
98563,
},
["Generic Quest Invisibility Detection 18"] = {
98564,
},
["Pterrordaxjunges"] = {
98571,
98576,
98577,
98582,
262800,
262819,
265945,
},
["Brennende Kugel"] = {
98583,
98584,
},
["Voodoostatuette"] = {
98587,
98588,
},
["Anren beschwören"] = {
98590,
},
["Elemental Backwards Death"] = {
98591,
},
["Netherschwingenessenz sammeln"] = {
98592,
},
["Exekution"] = {
98594,
98959,
98960,
},
["Teuflische Wut"] = {
98596,
225141,
225777,
1231256,
},
["Alignment Skybox Effect"] = {
98599,
},
["Kalecgos Casting"] = {
98603,
},
["Clone Transform Prep"] = {
98604,
},
["Kalecgos Transform"] = {
98612,
},
["Thisalee beschützen"] = {
98613,
},
["Tholo und Anren beschützen"] = {
98614,
},
["Ort markieren"] = {
98616,
425220,
},
["Flammenschwingen"] = {
98619,
98624,
98630,
170819,
170820,
221844,
},
["Sengender Samen"] = {
98620,
},
["Vogelpikser"] = {
98628,
98633,
},
["Feather Explosion"] = {
98629,
},
["Summon Tarecgosa Disc"] = {
98634,
},
["Carry Fire Hawk Egg Cancel"] = {
98637,
},
["Ei eines Feuerfalken"] = {
98638,
},
["Glutlache"] = {
98639,
98658,
98659,
98714,
},
["Periodic Grow"] = {
98640,
},
["The Sanctuary Must Not Fall: Summon Controller"] = {
98644,
},
["The Sanctuary Must Not Fall: Summon Rhyolith"] = {
98645,
},
["Ping Demon Creator"] = {
98647,
},
["Periodic Ping"] = {
98648,
},
["Helen's Test Spell 2"] = {
98656,
},
["Boss Emote Arygos 03"] = {
98661,
},
["Druiden zusammenflicken"] = {
98662,
},
["Boss Emote Arygos 04"] = {
98663,
},
["Boss Emote Arygos 05"] = {
98664,
},
["Boss Emote Arygos 06"] = {
98665,
},
["Injured Druid of the Talon Credit"] = {
98666,
},
["Boss Emote Arygos 07"] = {
98667,
},
["Boss Emote Arygos 08"] = {
98668,
},
["Boss Emote Arygos 09"] = {
98669,
},
["Boss Emote Arygos 10"] = {
98670,
},
["Boss Emote Arygos 11"] = {
98671,
},
["Boss Emote Arygos 12"] = {
98672,
},
["Hufe von Malorne"] = {
98673,
98674,
},
["The Sanctuary Must Not Fall: Summon Camera"] = {
98677,
},
["Fire Hawk Egg Retrieved"] = {
98680,
},
["Zwitschernde Kiste"] = {
98681,
},
["Summon Storm Crow Rescue Vehicle"] = {
98693,
},
["Boss Emote Kalecgos 04"] = {
98694,
},
["Boss Emote Kalecgos 05"] = {
98695,
},
["Boss Emote Kalecgos 06"] = {
98696,
},
["Boss Emote Kalecgos 07"] = {
98697,
},
["Boss Emote Kalecgos 08"] = {
98698,
},
["Forcecast Summon Storm Crow Rescue"] = {
98699,
},
["Reverse Cast Generic Invisible Beam (DEMON CREATOR)"] = {
98700,
},
["Eingesprungener Biss"] = {
98701,
},
["Sulfurasschmettern"] = {
98703,
98706,
98708,
98710,
98713,
414864,
452156,
458248,
458249,
458743,
},
["Camera Beam Target"] = {
98704,
},
["Interrupt (PBTable)"] = {
98715,
},
["Beruhigtes Seepferdchen"] = {
98718,
},
["Player Summon Moonbeams"] = {
98720,
},
["Summon Small Moonbeam 01"] = {
98721,
},
["Moonbeam Visual (small)"] = {
98722,
},
["FlySwimRun Anim"] = {
98723,
},
["Summon Small Moonbeam 02"] = {
98724,
},
["Force Fire Hawk Hatchling"] = {
98725,
},
["Loot Fire Hawk Hatchling Ping"] = {
98726,
},
["Geflügelter Wächter"] = {
98727,
},
["Summon Small Moonbeam 03"] = {
98729,
},
["Summon Small Moonbeam 04"] = {
98730,
},
["Summon Small Moonbeam 05"] = {
98731,
},
["Summon Small Moonbeam 06"] = {
98732,
},
["Summon Small Moonbeam 07"] = {
98735,
},
["Wächterjunges"] = {
98736,
},
["Summon Rise Locale"] = {
98738,
},
["Summon Small Moonbeam 08"] = {
98739,
},
["Locket A: Summon Valstann"] = {
98741,
},
["Locket A: Summon Rajaxx"] = {
98742,
},
["See Quest Invis 29"] = {
98743,
100554,
115446,
128574,
},
["Locket B: Summon Leyara"] = {
98744,
},
["Locket B: Summon Fandral"] = {
98745,
},
["Locket B: Summon Istaria"] = {
98746,
},
["Locket C: Summon Leyara"] = {
98747,
},
["Locket C: Summon Fandral"] = {
98748,
},
["Reverse Cast Ride (First Available)"] = {
98749,
},
["Summon Large Moonbeam 02"] = {
98751,
},
["Locket A: Summon Controller"] = {
98752,
},
["Summon Large Moonbeam 03"] = {
98755,
},
["Trained Fire Hawk Flight Aura"] = {
98756,
101889,
},
["Dressierten Feuerfalken beschwören"] = {
98757,
105002,
},
["Summon Large Moonbeam 04"] = {
98758,
},
["Locket B: Summon Controller"] = {
98759,
},
["Locket C: Summon Controller"] = {
98760,
},
["Moonbeam Visual (Large)"] = {
98763,
},
["Summon Large Moonbeam 05"] = {
98772,
},
["Summon Large Moonbeam 06"] = {
98773,
},
["Summon Large Moonbeam 07"] = {
98774,
},
["Zu Tode gerissen"] = {
98775,
},
["Summon Large Moonbeam 08"] = {
98776,
},
["Summon Large Moonbeam 09"] = {
98777,
},
["Summon Large Moonbeam 10"] = {
98778,
},
["Summon Large Moonbeam 11"] = {
98779,
},
["Summon Large Moonbeam 12"] = {
98780,
},
["Summon Large Moonbeam 13"] = {
98781,
},
["Cancel Fire Hawk Egg Retrieved"] = {
98782,
},
["Summon Large Moonbeam 14"] = {
98783,
},
["Summon Large Moonbeam 15"] = {
98784,
},
["Summon Large Moonbeam 16"] = {
98785,
},
["Summon Large Moonbeam 17"] = {
98786,
},
["Summon Large Moonbeam 18"] = {
98787,
},
["Summon Large Moonbeam 19"] = {
98788,
},
["Summon Large Moonbeam 20"] = {
98789,
},
["Summon Large Moonbeam 21"] = {
98790,
},
["Summon Large Moonbeam 22"] = {
98791,
},
["Summon Large Moonbeam 23"] = {
98792,
},
["Small Threat Towards Windcaller"] = {
98793,
},
["Assassinen der Feuerschuppen beschwören"] = {
98794,
},
["Summon Flamewaker Assassin AICast"] = {
98795,
},
["Summon Flamewaker Assassin AICast Periodic"] = {
98796,
},
["Summon Large Moonbeam 24"] = {
98797,
},
["Summon Small Moonbeam 09"] = {
98798,
},
["Summon Small Moonbeam 10"] = {
98799,
},
["Summon Small Moonbeam 11"] = {
98800,
},
["Summon Small Moonbeam 12"] = {
98801,
},
["Summon Small Moonbeam 13"] = {
98802,
},
["Summon Small Moonbeam 14"] = {
98803,
},
["Summon Small Moonbeam 15"] = {
98804,
},
["Summon Small Moonbeam 16"] = {
98805,
},
["Summon Small Moonbeam 17"] = {
98806,
},
["Summon Small Moonbeam 18"] = {
98807,
},
["Summon Small Moonbeam 19"] = {
98808,
},
["Summon Small Moonbeam 20"] = {
98809,
},
["Summon Small Moonbeam 21"] = {
98810,
},
["Summon Small Moonbeam 22"] = {
98811,
},
["Summon Small Moonbeam 23"] = {
98812,
},
["Summon Small Moonbeam 24"] = {
98813,
},
["Kalecgos Aspect"] = {
98814,
},
["Boss Emote Arygos 13"] = {
98815,
},
["Präzision des Schützen"] = {
98818,
},
["Alignment Completion"] = {
98820,
},
["Locket C: Fandral Transform"] = {
98821,
},
["Tödlicher Bogen"] = {
98822,
},
["Furnace Phase Update"] = {
98825,
},
["Furnace Assault Credit"] = {
98826,
},
["Feuerkrähengestalt"] = {
98827,
},
["Gestalt eines Druiden der Flamme"] = {
98829,
},
["Cancel Skybox"] = {
98830,
},
["Post-Alignment Phase Aura"] = {
98831,
},
["Disciplines Excluded Aura"] = {
98836,
},
["Brennende Füße"] = {
98837,
},
["Feuerelementar binden"] = {
98838,
98999,
99044,
269918,
},
["[DND] Scared"] = {
98841,
},
["Immune CC+Stun+Move"] = {
98844,
},
["Drone Hover"] = {
98845,
},
["Netzschlinge"] = {
98847,
448362,
},
["Angelschwimmer aus Glas"] = {
98849,
},
["Summon Descend Locale"] = {
98850,
99095,
99437,
},
["Doppelgänger"] = {
98852,
98854,
98865,
98866,
168866,
},
["Hate Master's Threat List"] = {
98855,
},
["Kriecher"] = {
98858,
168646,
},
["Base Visual"] = {
98860,
106814,
},
["Rebel Camp Defender - Failed"] = {
98862,
},
["Buschfeuer"] = {
98868,
98879,
98884,
98885,
426285,
426286,
426290,
426305,
428746,
},
["Verbrannter Boden"] = {
98870,
98871,
131096,
212899,
236434,
371504,
371514,
},
["Spinner beschwören"] = {
98872,
},
["Lavawelle"] = {
98873,
98928,
229313,
229327,
229328,
229396,
375492,
375501,
375535,
402822,
403543,
403556,
407961,
410821,
},
["Lava Wave (N)"] = {
98874,
},
["Lava Wave (E)"] = {
98875,
},
["Lava Wave (W)"] = {
98876,
},
["Leutnant beschwören"] = {
98878,
},
["Foothold Credit, See Invis, and Phase Switch"] = {
98890,
},
["Magnetischer Stab"] = {
98891,
},
["Training Dummy Marker"] = {
98892,
},
["Spinnling beschwören"] = {
98893,
98895,
99281,
203499,
217622,
221381,
239946,
260892,
260893,
266141,
},
["Meteoritenregen"] = {
98897,
130848,
130849,
130850,
},
["HMC Dummy Effect Self 2"] = {
98901,
},
["HMC Dummy Effect Self 3"] = {
98902,
},
["HMC Dummy Effect Self 4"] = {
98904,
},
["HMC Dummy Effect Self 5"] = {
98905,
},
["Fah Jarakk Smoke"] = {
98910,
},
["Tochter der Flamme"] = {
98912,
},
["HMC Dummy Effect Current Target 2"] = {
98915,
},
["HMC Dummy Effect Current Target 3"] = {
98916,
},
["HMC Dummy Effect Periodic Aura"] = {
98917,
133347,
133365,
133366,
},
["Magnetische Ladung"] = {
98919,
399709,
399710,
399711,
399712,
399713,
},
["Generic Quest Invisibility Detection 19"] = {
98920,
},
["Band des Bestrafers"] = {
98921,
},
["Flag Druid Tree, Stage 2 Tracking Quest"] = {
98922,
100553,
},
["Valstann aufheben"] = {
98923,
},
["Hände wechseln"] = {
98925,
},
["Valstann töten"] = {
98926,
},
["Invis"] = {
98929,
137106,
137189,
152540,
186932,
},
["Funkenleuchtfeuer"] = {
98934,
99859,
},
["Malfurion Sturmgrimm beschwören"] = {
98935,
},
["HMC Dummy Effect Passenger 1"] = {
98936,
},
["HMC Dummy Effect Passenger 2"] = {
98937,
},
["HMC Dummy Effect Vehicle Hierarchy 1"] = {
98938,
},
["Hallegosa Summon Disc"] = {
98939,
99094,
},
["Generalin Taldris Mondsturz beschwören"] = {
98941,
},
["Cosmetic - Polymorph Impact (visual only - very large)"] = {
98942,
},
["Drachenscheibe beschwören"] = {
98943,
99098,
},
["Player Cast Disc Summon"] = {
98944,
99096,
},
["HMC Dummy Effect Vehicle Hierarchy 2"] = {
98945,
},
["Disc Summon Aura"] = {
98946,
},
["Obsidianstacheleruption"] = {
98947,
98974,
98984,
98986,
},
["Halegosa Transform"] = {
98948,
},
["Spaltender Schlag"] = {
98951,
98952,
98953,
99012,
},
["Blauer Entzug"] = {
98954,
},
["Item - Death Knight T12 Blood 2P Bonus"] = {
98956,
},
["Item - Death Knight T12 Blood 4P Bonus"] = {
98966,
},
["Item - Death Knight T12 DPS 2P Bonus"] = {
98970,
},
["Schwelende Rune"] = {
98971,
99055,
},
["Obsidianverwüstung"] = {
98973,
98979,
},
["Plattform"] = {
98975,
230376,
232537,
},
["Leyara's Sorrow Skybox"] = {
98978,
},
["Lavablitz"] = {
98981,
147060,
188618,
206427,
371618,
383231,
388177,
396925,
397386,
406566,
419388,
422037,
426834,
427037,
427059,
458688,
1228176,
1255883,
1289194,
},
["Invis Pre Visual"] = {
98983,
100153,
},
["Staff Empowerment Beam"] = {
98985,
},
["Obsidianmonstrosität beschwören"] = {
98987,
},
["Forcecast Summon Obsidian Monstrosity"] = {
98988,
},
["Phase Shift: Foothold Completion"] = {
98990,
},
["Foothold Completion Phase Timer"] = {
98991,
},
["Phase Shift: Foothold Completion + Extra"] = {
98992,
},
["Item - Death Knight T12 DPS 4P Bonus"] = {
98996,
},
["Clear Spiderweb Filament"] = {
98997,
},
["Flammende Qual"] = {
99000,
},
["Item - Druid T12 Feral 2P Bonus"] = {
99001,
},
["Tarecgosa Embodiment Beam 00"] = {
99003,
},
["Tarecgosa Embodiment Beam 01"] = {
99006,
},
["Herzensfeuer"] = {
99007,
408399,
408400,
408461,
},
["Tarecgosa Embodiment Beam 02"] = {
99008,
},
["Item - Druid T12 Feral 4P Bonus"] = {
99009,
},
["Tarecgosa Embodiment Beam 03"] = {
99010,
},
["Rauchgranate"] = {
99011,
162334,
311743,
312715,
411614,
411623,
},
["Item - Druid T12 Restoration 2P Bonus"] = {
99013,
},
["Anrufung der Söhne"] = {
99014,
99050,
99051,
99054,
99056,
},
["Item - Druid T12 Restoration 4P Bonus"] = {
99015,
},
["Remove Foot Hold Completion Phase on Demon Creator"] = {
99016,
},
["Bind Fire Elemental Stalker Spell 1"] = {
99018,
},
["Item - Druid T12 Balance 2P Bonus"] = {
99019,
},
["Gwen beschwören"] = {
99022,
},
["Broll beschwören"] = {
99023,
},
["Thassarian beschwören"] = {
99024,
192281,
192282,
192283,
222219,
},
["Tarecgosa's Pulse"] = {
99025,
},
["Keeshan beschwören"] = {
99027,
274917,
},
["Raddreh beschwören"] = {
99028,
},
["Fargo beschwören"] = {
99030,
},
["Start Foothold Completion Event"] = {
99031,
},
["Brower beschwören"] = {
99032,
},
["Tarecgosa's Pulse Aura 00"] = {
99033,
},
["Tarecgosa's Pulse Aura 01"] = {
99034,
},
["Brennender Treant"] = {
99035,
},
["Tarecgosa's Pulse 01"] = {
99036,
},
["Magnetic Rod Sparkle"] = {
99037,
},
["Flamme"] = {
99039,
99042,
99043,
266949,
281978,
430939,
431041,
431089,
431091,
431093,
431100,
431101,
431102,
431109,
431220,
431222,
431224,
431226,
431228,
431230,
431232,
431320,
431340,
431341,
431441,
431477,
432779,
472824,
},
["Magma zum Leben erwecken"] = {
99045,
100406,
100407,
100588,
269917,
},
["Bind Fire Elemental Stalker Spell 2"] = {
99046,
},
["Bind Fire Elemental Stalker Spell 3"] = {
99047,
},
["Schwelende Verwüstung"] = {
99048,
99052,
},
["Item - Druid T12 Balance 4P Bonus"] = {
99049,
},
["Item - Hunter T12 2P Bonus"] = {
99057,
},
["Item - Hunter T12 4P Bonus"] = {
99059,
},
["Item - Mage T12 2P Bonus"] = {
99061,
},
["Item - Mage T12 4P Bonus"] = {
99064,
},
["Malfurion Guardian Aura"] = {
99066,
},
["Item - Paladin T12 Holy 2P Bonus"] = {
99067,
},
["Rune Aura"] = {
99068,
},
["Item - Paladin T12 Holy 4P Bonus"] = {
99070,
},
["Item - Paladin T12 Protection 2P Bonus"] = {
99074,
},
["Rechtschaffene Flammen"] = {
99075,
258917,
273140,
},
["Knisternde Flammen"] = {
99088,
},
["Knisternde Flamme"] = {
99089,
219832,
},
["Flammende Aegis"] = {
99090,
},
["Item - Paladin T12 Protection 4P Bonus"] = {
99091,
},
["Flammen der Getreuen"] = {
99092,
},
["Item - Paladin T12 Retribution 2P Bonus"] = {
99093,
},
["Splitting Blow Disarm"] = {
99102,
},
["Grünen Ballon beschwören"] = {
99104,
},
["Cosmetic Javelin"] = {
99106,
},
["Dunkler Gesang"] = {
99107,
},
["Frostiger Gesang"] = {
99108,
},
["Friedlicher Gesang"] = {
99109,
},
["Grüner Ballon des Waisenkinds"] = {
99110,
},
["Item - Paladin T12 Retribution 4P Bonus"] = {
99116,
},
["Green Balloon Signal to Orphan"] = {
99120,
},
["[DND] 4.1 - ZG Evet - Cat Hunter - Abandon Quest"] = {
99121,
},
["Schwelenede Salve"] = {
99122,
99124,
99141,
},
["Brennender Hinterhalt"] = {
99127,
},
["Item - Priest T12 Healer 2P Bonus"] = {
99134,
},
["Item - Priest T12 Healer 4P Bonus"] = {
99135,
},
["Kauterisierende Flamme"] = {
99136,
99152,
99153,
102129,
166727,
374251,
405068,
405098,
414575,
414576,
414577,
},
["Strafe Bunny"] = {
99140,
},
["Windendes Zwielicht"] = {
99142,
99483,
99502,
},
["Balloon String"] = {
99143,
},
["Zwielichtschlag"] = {
99148,
99393,
294707,
295667,
295738,
295895,
295896,
300657,
300681,
302386,
},
["Item - Priest T12 Shadow 2P Bonus"] = {
99154,
},
["Item - Priest T12 Shadow 4P Bonus"] = {
99157,
},
["Dunkle Flammen"] = {
99158,
},
["Gelben Ballon beschwören"] = {
99159,
},
["Gelber Ballon des Waisenkinds"] = {
99160,
},
["Yellow Balloon Signal to Orphan"] = {
99161,
},
["Hordenballon beschwören"] = {
99162,
},
["Hordenballon des Waisenkinds"] = {
99163,
},
["Horde Balloon Signal to Orphan"] = {
99164,
},
["Allianzballon beschwören"] = {
99165,
},
["Allianzballon des Waisenkinds"] = {
99166,
},
["Alliance Balloon Signal to Orphan"] = {
99167,
},
["Brennende Wunden"] = {
99173,
182115,
182180,
314802,
423376,
},
["Item - Rogue T12 2P Bonus"] = {
99174,
},
["Item - Rogue T12 4P Bonus"] = {
99175,
},
["Konvaleszenz der Winde"] = {
99176,
99177,
99178,
99179,
101854,
},
["Konvaleszenz der Winde beschwören"] = {
99183,
99184,
},
["Burnt Tree Visual"] = {
99185,
},
["Brennende Zukunft"] = {
99186,
},
["Feurige Verwüstung"] = {
99187,
371788,
},
["Meister der Flammen"] = {
99188,
384174,
1217750,
},
["Flammenflut"] = {
99189,
},
["Item - Shaman T12 Restoration 2P Bonus"] = {
99190,
},
["Item - Shaman T12 Restoration 4P Bonus"] = {
99195,
},
["Präsenz von Tarecgosa"] = {
99197,
},
["Ritual der Flamme"] = {
99199,
99208,
208873,
427974,
427984,
443727,
443734,
443775,
443824,
443825,
443901,
},
["Summon Enabler"] = {
99201,
},
["Die Flammen zügeln"] = {
99202,
},
["100% Threat Reduction"] = {
99203,
},
["Item - Shaman T12 Elemental 2P Bonus"] = {
99204,
},
["Item - Shaman T12 Elemental 4P Bonus"] = {
99206,
},
["Item - Shaman T12 Enhancement 2P Bonus"] = {
99209,
},
["Sturmfeuer"] = {
99212,
},
["Item - Shaman T12 Enhancement 4P Bonus"] = {
99213,
},
["Geschmolzener Meteor"] = {
99215,
99274,
99553,
99554,
100055,
100059,
102109,
102110,
105020,
105021,
105022,
105338,
108832,
110278,
261587,
},
["Engulfing Flames Near Visual"] = {
99216,
422191,
},
["Engulfing Flames Middle Visual"] = {
99217,
},
["Engulfing Flames Far Visual"] = {
99218,
},
["Klebriges Gespinst"] = {
99219,
99223,
99230,
99231,
224457,
341750,
372030,
372160,
372680,
378232,
397123,
456212,
456213,
},
["Item - Warlock T12 2P Bonus"] = {
99220,
},
["Feuriger Wichtel"] = {
99221,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["Item - Warlock T12 4P Bonus"] = {
99229,
},
["Item - Warrior T12 DPS 2P Bonus"] = {
99234,
},
["Feuriger Angriff"] = {
99237,
1249530,
},
["Item - Warrior T12 DPS 4P Bonus"] = {
99238,
},
["Item - Warrior T12 Protection 2P Bonus"] = {
99239,
},
["Item - Warrior T12 Protection 4P Bonus"] = {
99242,
},
["Flammenwall"] = {
99243,
123965,
123966,
391614,
404083,
421944,
},
["Druide der Flamme"] = {
99244,
99245,
99246,
427655,
},
["Stealing Credit"] = {
99249,
},
["Flammeneifer"] = {
99252,
},
["Gequält"] = {
99257,
99489,
130131,
212178,
246115,
312502,
339901,
350123,
350649,
353429,
356598,
},
["Splitter der Qual"] = {
99259,
99260,
},
["Welle der Qual"] = {
99261,
1271743,
},
["Lebensflamme"] = {
99263,
1262659,
1263408,
},
["Geschmolzener Brocken"] = {
99265,
99275,
99602,
99603,
175566,
175567,
252731,
252733,
252734,
315978,
315983,
315984,
315985,
332879,
372107,
372108,
372110,
372810,
372811,
372819,
372832,
384472,
384829,
401748,
401753,
401766,
402380,
402429,
402432,
402433,
402434,
402435,
402436,
402438,
402439,
402440,
402441,
402442,
402445,
402446,
402447,
402448,
402449,
1306272,
},
["Meteorriss"] = {
99266,
},
["Lebender Meteor"] = {
99267,
99268,
99269,
99279,
99317,
100277,
100278,
100911,
},
["Entzündliches Gift"] = {
99276,
99278,
99280,
412333,
},
["Despawn Shark"] = {
99285,
},
["Kaltflammenstrahlen"] = {
99286,
},
["Gesegnete Reiskuchen darbieten"] = {
99290,
},
["Wütende Flammen"] = {
99292,
191853,
202919,
388107,
390192,
390197,
394044,
394045,
394073,
428361,
428362,
428363,
428364,
},
["Meteor Impact Additional Missile"] = {
99293,
},
["Seidenraupe füttern"] = {
99294,
},
["Arkane Bindung"] = {
99295,
},
["Entzündlich"] = {
99296,
},
["Alliance Sub Door Teleport"] = {
99299,
},
["Horde Sub Door Teleport"] = {
99300,
},
["Living Meteor Transform"] = {
99301,
},
["Tür zerschmettern"] = {
99302,
313978,
314003,
326288,
326292,
},
["Rippchen darbieten"] = {
99307,
},
["Rippchen kochen"] = {
99309,
},
["Reis stampfen"] = {
99314,
},
["Leichenwurmköder"] = {
99315,
},
["AOE Ping"] = {
99320,
99344,
},
["Thrall's Air Aura"] = {
99324,
101161,
},
["Time for Slime: Create Slime Mold Cover"] = {
99325,
},
["Aufladungen der kauterisierenden Flamme"] = {
99326,
},
["Fire Worm Cosmetic"] = {
99327,
},
["Time for Slime: Create Slime Mold"] = {
99328,
},
["Toxinregen"] = {
99333,
},
["Riesigen Wels filetieren"] = {
99334,
},
["Babayoktopus aufheben"] = {
99339,
},
["Babyoktopus aufheben"] = {
99340,
},
["Kessels Elekk abbrechen"] = {
99341,
},
["Klingen von Baloroc"] = {
99342,
},
["Elemental Bonds (Uldum): Summon Controller"] = {
99345,
},
["Infernoklinge"] = {
99350,
},
["Infernostoß"] = {
99351,
143962,
162322,
174509,
174510,
174511,
269072,
},
["Dezimierende Klinge"] = {
99352,
},
["Dezimierender Stoß"] = {
99353,
309858,
},
["Escargot A Go-Go: Create Snail Cover"] = {
99356,
},
["Escargot A Go-Go: Create Snail"] = {
99357,
},
["Elemental Bonds (Uldum): Power Bar"] = {
99358,
},
["Elemental Bonds (Uldum): Event Trigger Script/Skybox"] = {
99360,
},
["Hungrig"] = {
99361,
134667,
142630,
144747,
146498,
152647,
181878,
280037,
280754,
280824,
310204,
312327,
312328,
332787,
333726,
359958,
360408,
427602,
439599,
1287956,
1307054,
},
["Festgenommen"] = {
99365,
},
["Summon Rise Locale 2"] = {
99366,
},
["Lava Worm Trigger Spell"] = {
99367,
},
["Brandstiftende Seele"] = {
99369,
},
["Elemental Bonds (Uldum): Summon Whirling Vortex"] = {
99377,
},
["Slow Spin"] = {
99380,
},
["General Trigger 1 on Platform"] = {
99382,
},
["Double Cyclone Visual"] = {
99385,
},
["Remove Corpse Worm Bait"] = {
99387,
},
["Imprinted Targeting"] = {
99388,
100358,
},
["Geprägt"] = {
99389,
99390,
100359,
100360,
},
["Essenz der Blauen"] = {
99391,
214653,
},
["Zwielichtwiederherstellung"] = {
99392,
329414,
339545,
339546,
339547,
1266580,
},
["Brennschlag"] = {
99400,
136925,
221308,
229083,
258714,
465028,
467571,
467572,
472178,
1309651,
},
["Eiseruption"] = {
99407,
99408,
270023,
},
["Elemental Bonds (Uldum): Summon Thrall"] = {
99415,
},
["Grom'gol Defender - Failed"] = {
99420,
},
["Flusskrebsfang"] = {
99424,
},
["Crayfish Ride Aura"] = {
99425,
},
["Brandwolke"] = {
99426,
99427,
},
["Den jungen Eisenkiefer ausstellen"] = {
99429,
},
["Squirky füttern"] = {
99431,
},
["Erloschen"] = {
99432,
100399,
100412,
160641,
180159,
},
["Essenz des Gründrachen"] = {
99433,
},
["Fisherman's Hat State"] = {
99434,
},
["Grimnurs Köder"] = {
99435,
},
["Grimnurs Köder abbrechen"] = {
99436,
},
["Blinden Höhlenfisch filetieren"] = {
99438,
},
["Ewige Elementiumhandschützer"] = {
99440,
},
["Stulpen der heiligen Flamme"] = {
99441,
},
["Drachenfeuerhandschuhe"] = {
99443,
},
["Handschuhe der gnadenlosen Flammen"] = {
99445,
},
["Klauen des Bösen"] = {
99446,
},
["Himmlische Handschuhe des Mondes"] = {
99447,
},
["Griffe der veränderten Realität"] = {
99448,
},
["Don Tayos Infernofäustlinge"] = {
99449,
},
["Flusskrebsfang abbrechen"] = {
99451,
99466,
},
["Kriegsstiefel der mächtigen Fürsten"] = {
99452,
},
["Gespiegelte Stiefel"] = {
99453,
},
["Funkengeschmiedete Elementiumstiefel"] = {
99454,
},
["Irdene Schuppensabatons"] = {
99455,
},
["Fußwickel des unterdrückten Feuers"] = {
99456,
},
["Treter des Kunsthandwerks"] = {
99457,
},
["Ätherische Pfadgänger"] = {
99458,
},
["Endlose Traumwandler"] = {
99459,
},
["Stiefel der schwarzen Flamme"] = {
99460,
},
["Lodernde Macht"] = {
99461,
99462,
100532,
100636,
},
["Kochende Besudelung"] = {
99463,
},
["Mauser"] = {
99464,
99465,
99504,
100836,
100839,
},
["[DND] Poisoned Adventurer Sparkles"] = {
99467,
},
["Mod Aura Vision - Quest Zone Specific 1"] = {
99468,
},
["Remove Mod Aura Vision - Quest Zone Specific 1"] = {
99470,
},
["Craving Crayfish: Create Stonebull Crayfish Cover"] = {
99471,
},
["Craving Crayfish: Create Stonebull Crayfish"] = {
99473,
},
["Gnomischen Köder-o-Matik erschaffen"] = {
99474,
},
["4.1 - ZG Event - Abandon Quest 01 [DND]"] = {
99475,
},
["Der Witwenkuss"] = {
99476,
99506,
},
["Rationen anbieten"] = {
99479,
},
["Sleep (Ultra-High Priority)"] = {
99480,
},
["Rückkehrportal"] = {
99481,
99482,
},
["Looping Stand Anim Kit, Variant 3"] = {
99484,
102428,
},
["Looping Stand Anim Kit, Variant 4"] = {
99485,
102427,
},
["Huhn aufheben"] = {
99486,
99487,
},
["Phasenverschiebung des Nexus"] = {
99488,
},
["Bierlieferung"] = {
99491,
},
["Bierlieferung abbrechen"] = {
99492,
},
["Cancel Beer Delivery (targeted)"] = {
99493,
},
["Schattenstrahl"] = {
99494,
173202,
173203,
173205,
173314,
186781,
246540,
320014,
331765,
},
["Glitzern"] = {
99495,
274744,
296259,
354839,
},
["Summon Beam Stalker"] = {
99499,
99501,
},
["Mulgore-Kienapfel öffnen"] = {
99500,
},
["Lavaspiegel anheben"] = {
99503,
},
["Molten Feather Cosmetic"] = {
99507,
},
["Frosch werfen"] = {
99508,
332533,
332537,
346389,
},
["Anwesenheit der Allianz vortäuschen"] = {
99511,
},
["Gewürzbrot aus Mulgore backen"] = {
99512,
},
["[DND] Throw Frog - Credit"] = {
99513,
},
["Mais mahlen"] = {
99514,
},
["Countdown"] = {
99515,
99516,
99517,
99518,
99519,
133933,
322436,
338309,
342689,
342891,
344162,
344163,
344164,
363644,
382003,
394884,
417579,
439894,
468946,
468947,
468948,
468951,
468953,
},
["Perfekte Kartoffeln herauspicken"] = {
99520,
},
["Pikante Gewürze auswählen"] = {
99521,
},
["Frischen Fisch finden"] = {
99522,
},
["Frisches Geflügel finden"] = {
99523,
},
["[DND] Give Frog"] = {
99524,
},
["[DND] Give Decoy Kit"] = {
99525,
},
["Lodernde Macht beschwören"] = {
99528,
},
["Brandwolke beschwören"] = {
99529,
},
["Boshafter Balgumhang"] = {
99535,
},
["Boshafter Pelzumhang"] = {
99536,
},
["Boshaftes Glutseidencape"] = {
99537,
},
["Lavastrahl beschwören"] = {
99538,
},
["Boshafter Saphirring"] = {
99539,
},
["Boshaftes Heliodorband"] = {
99540,
},
["Boshaftes Rubinsiegel"] = {
99541,
},
["Boshafte Saphirhalskette"] = {
99542,
},
["Boshafter Heliodoranhänger"] = {
99543,
},
["Boshafter Rubinhalsreif"] = {
99544,
},
["Blazing Talon Initiate Transform"] = {
99550,
100350,
},
["Lavastrahl"] = {
99552,
},
["Lavastrahlen beschwören"] = {
99555,
},
["Portal der Druiden"] = {
99556,
99664,
},
["In die Feuerlande teleportieren"] = {
99557,
},
["Zwielichtgefängnis"] = {
99561,
},
["Cosmetic Fire Portal"] = {
99564,
},
["Blazing Power Prevention Aura"] = {
99565,
},
["Geschmolzene Eruption"] = {
99572,
99573,
99580,
99581,
99582,
148139,
148147,
200481,
200509,
200591,
207292,
207294,
244160,
244162,
244163,
244169,
270365,
274005,
274012,
306788,
306789,
306794,
306820,
306898,
306899,
306900,
307205,
346209,
346210,
346212,
359051,
373328,
373329,
373330,
373331,
373415,
373416,
374156,
374366,
374367,
375547,
375557,
376326,
376327,
378141,
378828,
403101,
403110,
403112,
406593,
406594,
428971,
428988,
428991,
432277,
},
["Timeless Orb Creation Effect"] = {
99577,
},
["Cenariusjungtier"] = {
99578,
},
["Geschmolzener Blitz"] = {
99579,
},
["Schmelzmasse speien"] = {
99583,
99584,
},
["Flammensamen"] = {
99587,
99588,
99589,
99727,
99728,
99729,
424504,
424505,
424507,
},
["Erlaubnis"] = {
99594,
306614,
306671,
306674,
},
["Alysrazor Anim Replacement Set"] = {
99595,
},
["Brennende Anziehung"] = {
99598,
99599,
99614,
},
["Feuerelementare beschwören"] = {
99600,
99601,
225168,
225170,
225176,
225177,
},
["Alysrazor Run Loop"] = {
99604,
},
["Geschmolzene Salve"] = {
99611,
},
["Reflexion des Mondes"] = {
99619,
},
["Phönixfeder"] = {
99620,
99738,
255891,
},
["Flintlockes Holzhacker"] = {
99621,
99623,
100587,
},
["Flintlocke's Woodchucker (DND)"] = {
99622,
},
["Eichhörnchenobjektiv"] = {
99624,
},
["Timeless Orb Beam"] = {
99627,
101026,
},
["Thrall's Water Aura"] = {
99628,
},
["Tollkühner Sprung"] = {
99629,
99633,
99646,
107526,
130188,
130189,
244884,
244885,
469646,
469773,
472052,
472053,
472054,
472081,
1253270,
1283244,
1283247,
1296448,
},
["Timeless Orb Impact Effect"] = {
99632,
},
["Holy Nova Visual (Base)"] = {
99634,
},
["Elemental Bonds (Vashj'ir): Summon Controller"] = {
99635,
},
["Elemental Bonds (Vashj'ir): Power Bar"] = {
99642,
},
["Timeless Eye Invisibility Detection 15"] = {
99645,
},
["Reaktive Flammen"] = {
99649,
99650,
},
["Gehirnsplitter"] = {
99652,
},
["Meisterhafte Elementiumzauberklinge"] = {
99653,
},
["Lichtgeschmiedeter Elementiumhammer"] = {
99654,
},
["Skalpschneide mit Elementiumklinge"] = {
99655,
},
["Pyriumzauberschutz"] = {
99656,
},
["Unzerstörbarer Wächter"] = {
99657,
},
["Meisterhafte Elementiumtodesklinge"] = {
99658,
},
["Pilzstuhl"] = {
99659,
},
["Ernter des Hexenjägers"] = {
99660,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event A)"] = {
99661,
},
["Teleport to Regrowth from Firelands"] = {
99662,
},
["Hyjalbärenjunges"] = {
99663,
101673,
},
["Elemental Bonds (Vashj'ir): Summon Varian (Event A)"] = {
99665,
},
["Elemental Bonds (Vashj'ir): Generic Swim Anim Overrides"] = {
99666,
},
["Purpurpeitscher"] = {
99668,
},
["Tarecgosas Teleport"] = {
99670,
},
["Fire Hawk Exit Blackout"] = {
99672,
},
["Rückkehrteleport zum Schmelzofen"] = {
99673,
},
["Rückkehr zum Schmelzofen"] = {
99674,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event B)"] = {
99675,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event B)"] = {
99676,
},
["Elemental Bonds (Vashj'ir): Summon Male Orc Kid (Event C)"] = {
99677,
},
["Elemental Bonds (Vashj'ir): Summon Female Orc Kid (Event C)"] = {
99678,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event C)"] = {
99679,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event C)"] = {
99680,
},
["Schicksalshammer"] = {
99681,
470132,
1229317,
},
["Elemental Bonds (Vashj'ir): Summon Doomhammer (Event A)"] = {
99682,
},
["Elemental Bonds (Vashj'ir): Camera Channel"] = {
99683,
},
["Aufwühlende Gezeiten"] = {
99688,
286680,
},
["Aggra retten"] = {
99689,
},
["Essenszeit"] = {
99693,
99694,
161196,
161530,
161531,
161534,
161539,
161540,
161553,
162415,
163166,
163189,
164014,
335105,
347399,
},
["See Kurdran in Kirthaven [Internal Only]"] = {
99696,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event D)"] = {
99697,
},
["Elemental Bonds (Vashj'ir) - Dream State"] = {
99698,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event D)"] = {
99701,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Event D)"] = {
99703,
},
["Kniet vor der Flamme!"] = {
99705,
},
["Ungezügelte Magie"] = {
99709,
99941,
},
["Portal nach Kaltarra"] = {
99710,
},
["Festsetzen"] = {
99716,
},
["Gieriges Jungtier beschwören"] = {
99723,
100363,
},
["Hinspringen"] = {
99724,
99726,
},
["Mylunes Ruf"] = {
99732,
100155,
},
["Blazing Broodmother Cosmetic"] = {
99734,
},
["Firelands Object Channel"] = {
99750,
},
["Ritual der Flammen"] = {
99751,
99759,
316087,
316090,
316092,
},
["Flammen des Feuerfalken"] = {
99752,
99762,
99802,
99804,
},
["Lodernde Verpuffung"] = {
99756,
99757,
},
["Kleiner Weidenmann"] = {
99767,
},
["Boss Emote Tarecgosa 04"] = {
99774,
},
["Bevorstehender Tod"] = {
99781,
},
["Feuriger Vortex"] = {
99793,
99794,
},
["Fandrals Flamme"] = {
99795,
99796,
},
["Camera Switch"] = {
99799,
},
["Player Trophy Initialize"] = {
99805,
99869,
},
["Ping Tarecgosa"] = {
99806,
99874,
},
["Zauberflamme"] = {
99807,
99809,
134234,
134235,
},
["Flammenzangen"] = {
99811,
99812,
100768,
100769,
},
["Klone zerstören"] = {
99815,
},
["Feuriger Tornado"] = {
99816,
99817,
},
["Brennender Regen"] = {
99818,
100154,
149386,
149387,
149389,
149396,
153617,
},
["Magiereflux"] = {
99819,
},
["Mylune's Call - Summon Creature"] = {
99820,
},
["Heiß und fettig!"] = {
99821,
},
["Waden beißen"] = {
99832,
},
["Kristallgefängnisfalle werfen"] = {
99836,
},
["Kristallgefängnisfalleneffekt"] = {
99837,
},
["Feuerbrandfalle werfen"] = {
99839,
},
["Magmariss"] = {
99840,
99841,
99842,
100003,
},
["Lodernde Klauen"] = {
99843,
99844,
},
["Netzschuss"] = {
99847,
172827,
172828,
172832,
172850,
372124,
372129,
385083,
450597,
453110,
453114,
458087,
},
["Cosmetic - Chains (Felbeast)"] = {
99858,
},
["Aus den finsteren Tiefen"] = {
99866,
},
["Lava Fire Ring"] = {
99870,
},
["Destroy Clones"] = {
99873,
},
["Fusionieren"] = {
99875,
140896,
389878,
},
["Aschenweberfaden"] = {
99879,
212685,
},
["Alexstrasza beschwören"] = {
99880,
399759,
},
["Nozdormu beschwören"] = {
99883,
},
["Ferne Flamme"] = {
99899,
},
["Summon Whole Cast And Phase Shift"] = {
99900,
108994,
109918,
},
["Zero Power + Zero Regen"] = {
99905,
118357,
},
["Nehmt es weg!"] = {
99906,
99909,
},
["Purpurkuss"] = {
99910,
99911,
},
["Unzerbrechliche Hülle"] = {
99913,
},
["Baumstammwurf"] = {
99915,
193346,
203689,
400788,
400796,
},
["Elementar entzünden"] = {
99916,
},
["Lohende Flamme"] = {
99917,
99918,
},
["Entfachen"] = {
99919,
},
["Alysrazor Energy Full"] = {
99920,
},
["Funken"] = {
99921,
109368,
223131,
264364,
384738,
407314,
407315,
456311,
1265002,
1265659,
1265660,
1265661,
1265662,
1265663,
1265664,
1265665,
1265666,
1278780,
1291113,
},
["Entfacht"] = {
99922,
202169,
215478,
371875,
372450,
418798,
1214181,
1257343,
1257348,
1257349,
1257350,
1271320,
},
["Blazing Talon Clawshaper Transform"] = {
99923,
},
["Blazing Talon Transform Removal"] = {
99924,
},
["Volle Kraft"] = {
99925,
245759,
},
["Äpfel fischen"] = {
99926,
},
["[DND] Dousing Agent - Quest Credit"] = {
99930,
},
["Bogenschlitzen"] = {
99931,
},
["Wings of Flame Cancel Aura"] = {
99932,
},
["Molten Feather Aura Multi-Cancel"] = {
99933,
},
["Baumstammeinschlag"] = {
99938,
193347,
203688,
},
["Feuerschleuder"] = {
99939,
99942,
},
["Overburn"] = {
99940,
},
["Augenauskratzen"] = {
99945,
99947,
99948,
100129,
},
["Schattentor"] = {
99946,
99953,
300728,
319284,
320706,
320853,
323951,
323952,
328248,
329104,
329106,
330957,
337252,
337254,
340570,
341749,
341796,
341820,
345375,
345376,
346422,
346466,
346479,
346482,
346512,
347023,
362198,
374133,
441569,
441570,
441571,
460213,
460366,
460367,
460368,
460369,
460370,
460377,
461496,
461779,
462305,
462489,
},
["Schattentor beschwören"] = {
99949,
99950,
},
["Cancel Shadow Gate Debuffs"] = {
99954,
},
["Elemental Bonds (Deepholm): Summon Controller"] = {
99955,
},
["Elemental Bonds (Deepholm): Power Bar"] = {
99961,
},
["Cinderweb Egg Hatch"] = {
99967,
},
["Gruselkürbiskostüm"] = {
99976,
},
["Berstling"] = {
99982,
131650,
},
["Elemental Bonds (Deepholm): Summon Thrall (Event D)"] = {
99983,
},
["Leicht angewärmte Zangen"] = {
99984,
99987,
},
["Trampolin"] = {
99985,
},
["Spear Target"] = {
99988,
},
["Flüchtige Explosion"] = {
99990,
195712,
287564,
290043,
334161,
341198,
345680,
1215156,
1215193,
},
["Zuckende Injektion"] = {
99991,
},
["Aschengewebe"] = {
99992,
99994,
100017,
},
["Cinder Web Prevention"] = {
99995,
},
["Smoldering Aura"] = {
99997,
},
["Bodenfeuer"] = {
99998,
100040,
161918,
163422,
},
["Elemental Bonds (Deepholm): Thrall Explosion"] = {
100004,
},
["Spear Visual"] = {
100005,
},
["Elemental Bonds (Deepholm): Thrall Explosion 2"] = {
100006,
},
["Aschenweberspinnlinge beschwören"] = {
100009,
},
["Adoptiert einen Welpen"] = {
100018,
},
["Adoptiert 10 Welpen"] = {
100019,
},
["Mopsiger Biss"] = {
100020,
},
["Alysrazor Berzerk Aura"] = {
100021,
},
["Alysrazor Berzerk Aura 2"] = {
100022,
},
["Imprinted Cancel"] = {
100023,
100362,
},
["Fetch Spear"] = {
100026,
},
["Alysras Klingen"] = {
100029,
100038,
},
["Test Spell"] = {
100037,
162734,
164003,
198406,
199342,
291861,
292994,
317743,
342465,
1219080,
},
["Generic Quest Invisibility Detection 22"] = {
100044,
},
["Boss Emote Tarecgosa Death"] = {
100045,
},
["Feuriges Seidennetz"] = {
100048,
},
["Berstling beschwören"] = {
100053,
100054,
},
["Teleport in die Feuerlande"] = {
100056,
100508,
},
["Netztür"] = {
100062,
},
["Rasende Hingabe"] = {
100064,
},
["Hyjal Bear Cub Bounce Effect"] = {
100067,
},
["Geschmolzener Beschuss"] = {
100069,
100070,
100071,
100072,
100073,
100074,
100075,
121181,
121182,
138651,
150474,
150475,
150682,
166817,
166818,
166820,
166821,
167053,
457503,
457525,
457526,
457562,
},
["Kopfnuss links"] = {
100076,
100090,
},
["Kopfnuss rechts"] = {
100078,
100091,
},
["Kitzeln"] = {
100082,
100092,
},
["Knockback Right"] = {
100084,
},
["Knockback Left"] = {
100085,
},
["Knockback Forward"] = {
100086,
281171,
},
["Knockback Back"] = {
100087,
},
["Generic Dummy Cast"] = {
100088,
},
["Und los!"] = {
100093,
},
["Fyroschlag"] = {
100094,
101223,
},
["Fyroklastischer Beschuss"] = {
100095,
},
["Schwelendes Jungtier beschwören"] = {
100096,
},
["Molten Egg Trash Call"] = {
100097,
100098,
},
["Alysrazor Cosmetic Egg Xplosion"] = {
100099,
},
["Rickets magnetischer Feuerball"] = {
100100,
},
["Von Flammen gequält"] = {
100102,
100247,
},
["Wütendes Schlitzen"] = {
100130,
187342,
202539,
221170,
231824,
},
["Feurige Qual"] = {
100136,
100797,
100799,
100802,
},
["Aggro Demon Creator"] = {
100142,
135995,
},
["Intensive Flamme"] = {
100144,
100150,
},
["Mylune's Call - Summon Butterflies"] = {
100148,
},
["Mylune's Call - Summon Bunnies"] = {
100149,
},
["Mylune's Call - Summon Deer"] = {
100151,
},
["Segen der Steinmutter"] = {
100152,
},
["Loderndes Stampfen"] = {
100156,
205828,
205829,
},
["Geschmolzene Kraft"] = {
100157,
100158,
},
["Tarecgosa Whisper 00"] = {
100159,
},
["Brennende Qual"] = {
100165,
100166,
136071,
136072,
136073,
136074,
326792,
326796,
},
["Elemental Bonds (Deepholm): Summon Therazane Controller"] = {
100168,
},
["Welt in Flammen"] = {
100171,
203280,
422061,
422172,
422185,
422187,
422188,
422189,
422190,
422192,
422193,
422232,
422234,
422242,
422243,
422495,
457441,
457586,
464411,
464412,
464413,
464414,
467394,
},
["Flammenschneise"] = {
100191,
},
["Taurengestalt"] = {
100200,
},
["Kriechendes Inferno beschwören"] = {
100220,
},
["Kriechendes Inferno"] = {
100221,
100222,
100223,
100237,
},
["Creeping Inferno Master Aura"] = {
100224,
},
["Der Pfad der Erde"] = {
100225,
},
["Elemental Bonds (Deepholm): Summon Path of Earth Vehicle"] = {
100226,
},
["Flame Druid Jump"] = {
100228,
},
["Legendary Portal Cosmetic"] = {
100233,
},
["Flame Druid Jump Cat Transform"] = {
100234,
},
["Flame Druid Jump Cat Transform Cancel"] = {
100235,
},
["Zurückverwandeln"] = {
100236,
},
["Verletzlich für Magmafallen"] = {
100238,
},
["Stand Anim w/ No Variants - low priority"] = {
100241,
},
["Gestaltwandel"] = {
100242,
100937,
182519,
},
["Teleport Player to NEXUS LEGENDARY"] = {
100244,
},
["Branch of Nordrassil Boss Cosmetic"] = {
100255,
},
["Feuerstrom"] = {
100262,
100264,
100267,
1265992,
},
["Panzerwirbel"] = {
100263,
100273,
126820,
126821,
139178,
139182,
147427,
147429,
147570,
147571,
147590,
147591,
202291,
202292,
250212,
250213,
394701,
394707,
424744,
424746,
427189,
427190,
454375,
454377,
1291759,
1291777,
1291916,
1291917,
1291918,
1291919,
1296061,
1296062,
1296070,
},
["Schmelzen"] = {
100265,
155223,
155224,
155225,
372538,
451095,
1221530,
1235402,
1269376,
},
["Legendary Dummy Cast"] = {
100266,
},
["Zum Wirbelnden Abgrund teleportieren"] = {
100268,
},
["Gesegneter Verteidiger von Nordrassil"] = {
100274,
100275,
100276,
100298,
100325,
},
["Pumped Up Aura"] = {
100309,
},
["Verwandlung (Malfurion)"] = {
100310,
},
["Verwandlung (Hamuul)"] = {
100311,
},
["Beine untertauchen"] = {
100312,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Opening)"] = {
100313,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius Controller"] = {
100314,
},
["Magischer Magierhut"] = {
100320,
},
["Schicker Zylinder"] = {
100321,
},
["Aufgedreht"] = {
100322,
176853,
},
["Geschmolzenes Fixieren"] = {
100324,
},
["Branch of Nordrassil Win Cosmetic"] = {
100326,
},
["Create Caster Legendary Phase 1"] = {
100327,
},
["Katzenfamiliar"] = {
100330,
},
["Sparkle Hands"] = {
100331,
145496,
},
["Boshaftes Schlachtross"] = {
100332,
},
["Boshafter Kriegswolf"] = {
100333,
},
["Igneous Depths Area Credit"] = {
100334,
},
["Teleport zu Therazanes Thron"] = {
100335,
},
["Interact With Rune 7"] = {
100338,
},
["Interact With Rune 8"] = {
100339,
},
["Activate Spawner"] = {
100341,
},
["Draw Out Firelord"] = {
100342,
100344,
100345,
},
["Frostliches Lied"] = {
100343,
100348,
},
["Beinheilung"] = {
100346,
123495,
123796,
},
["Blessed Defender of Nordrassil Cancel"] = {
100347,
},
["Suppress Immediate Regen"] = {
100364,
},
["Reichhaltige Nahrung"] = {
100365,
100374,
100376,
100379,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion A"] = {
100366,
},
["Reichhaltiges Getränk"] = {
100367,
111841,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion B"] = {
100369,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion C"] = {
100370,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion D"] = {
100371,
},
["Bind Fire Elemental Whirl"] = {
100380,
},
["Mondbrunnen beschwören"] = {
100393,
100612,
100622,
100623,
100637,
100638,
100639,
},
["[DND] Summon Gift"] = {
100396,
},
["[DND] Burning"] = {
100397,
100398,
432508,
434060,
},
["Add Players to Threat List"] = {
100400,
100401,
140744,
},
["Segen des Mondbrunnens"] = {
100403,
},
["[DND] Fireball"] = {
100404,
100405,
},
["Stabilisiert"] = {
100410,
},
["Elemental Bonds (Firelands): Air Beam"] = {
100417,
},
["Elemental Bonds (Firelands): Water Beam"] = {
100419,
},
["Elemental Bonds (Firelands): Earth Beam"] = {
100421,
},
["Elemental Bonds (Firelands): Fire Beam 4"] = {
100422,
},
["Brennende Motivation"] = {
100423,
},
["Elemental Bonds (Firelands): Fire Beam 3"] = {
100428,
},
["Elemental Bonds (Firelands): Fire Beam 2"] = {
100429,
},
["Elemental Bonds (Firelands): Fire Beam 1"] = {
100430,
},
["Flammendes Spalten"] = {
100431,
136475,
147702,
447395,
},
["Elemental Bonds (Firelands): Summon Controller"] = {
100432,
},
["Elemental Bonds (Firelands): Power Bar"] = {
100439,
},
["Wounded Defender Healed Aura"] = {
100444,
},
["Supererhitzt"] = {
100445,
100566,
100593,
100594,
101304,
101377,
143856,
144040,
145347,
163776,
357222,
357223,
1219411,
1219412,
},
["Schlagt mich"] = {
100446,
},
["Elemental Bonds (Firelands): Air Totem Arrow"] = {
100448,
},
["Sulfuras"] = {
100455,
100456,
},
["Disziplinarische Maßnahmen"] = {
100457,
1256562,
1256631,
},
["Aggro Closest"] = {
100462,
},
["Glanzloser Pyropanzerfokus"] = {
100463,
},
["Glanzloser Rhyolithfokus"] = {
100464,
},
["Glanzloser Chitinfokus"] = {
100465,
},
["Glanzloser Glutsteinfokus"] = {
100466,
},
["Elemental Bonds (Firelands): Water Totem Arrow"] = {
100469,
},
["Elemental Bonds (Firelands): Earth Totem Arrow"] = {
100470,
},
["Elemental Bonds (Firelands): Fire Totem Arrow"] = {
100471,
},
["Breadth of Frost Trigger"] = {
100472,
},
["Glanzlosen Rhyolithfokus aufstellen"] = {
100475,
},
["Breadth of Frost Summon"] = {
100476,
},
["Transformation: Aufgeladener Rhyolithfokus"] = {
100477,
},
["Umarmung des Frosts"] = {
100478,
100479,
100503,
100567,
},
["Thrall's Fire Aura"] = {
100480,
},
["Aufgeladener Rhyolithfokus"] = {
100481,
},
["Elemental Bonds (Firelands): Summon Thrall (Air)"] = {
100482,
},
["Elemental Bonds (Firelands): Summon Thrall (Water)"] = {
100485,
},
["Elemental Bonds (Firelands): Summon Thrall (Earth)"] = {
100486,
},
["Elemental Bonds (Firelands): Summon Thrall (Fire)"] = {
100487,
},
["Glanzlosen Glutsteinfokus aufstellen"] = {
100488,
},
["Glanzlosen Chitinfokus aufstellen"] = {
100489,
},
["Malfurions Saat"] = {
100490,
},
["Glanzlosen Pyropanzerfokus aufstellen"] = {
100491,
},
["Elemental Bonds (Firelands): Summon Thrall (Flesh)"] = {
100492,
},
["Pracht der Natur"] = {
100494,
320668,
392288,
},
["Magmaleuchtfeuer"] = {
100495,
},
["Transformation: Aufgeladener Glutsteinfokus"] = {
100496,
},
["Transformation: Aufgeladener Pyropanzerfokus"] = {
100497,
},
["Transformation: Aufgeladener Chitinfokus"] = {
100498,
},
["Aufgeladener Glutsteinfokus"] = {
100499,
},
["Aufgeladener Pyropanzerfokus"] = {
100500,
},
["Aufgeladener Chitinfokus"] = {
100501,
},
["Unheimliche Spinne beschwören"] = {
100504,
100624,
100760,
100788,
},
["Malfurions Gabe"] = {
100507,
},
["Teleport nach Uldum"] = {
100509,
},
["Samen des Wachenden Baumes beschwören"] = {
100510,
},
["Spider Invisibility 1"] = {
100512,
},
["Pyroklasmus"] = {
100515,
156937,
256109,
257234,
269650,
269651,
1231014,
},
["Lavaspucke"] = {
100516,
152183,
152184,
},
["Glutsteinfragment herstellen"] = {
100518,
},
["Pyropanzerfragment herstellen"] = {
100519,
},
["Chitinfragment herstellen"] = {
100520,
},
["Teleport zum Hyjal"] = {
100523,
},
["Sengende Stöße"] = {
100525,
},
["Verbrennungswunde"] = {
100526,
},
["Feuerportal öffnen"] = {
100528,
101067,
101068,
101069,
},
["Fencing the Goods Credit"] = {
100529,
},
["Druiden der Kralle beschwören"] = {
100530,
},
["Himmelsfürsten Omnuron beschwören"] = {
100533,
},
["Thisalee Krähe beschwören"] = {
100534,
158095,
158098,
158218,
},
["Elemental Bonds (Uldum): Summon Aggra's Whirling Vortex"] = {
100539,
},
["Saynna Sturmläufer beschwören"] = {
100540,
},
["Forcecast Summon Wardens"] = {
100547,
},
["Lavawoge"] = {
100549,
148204,
449556,
},
["Flammenopfer"] = {
100557,
100558,
155839,
},
["Elemental Bonds (Firelands): Summon Aggra"] = {
100560,
},
["Schwehlende Wurzeln entfernen"] = {
100561,
},
["Cosmetic NPC Death Effect"] = {
100564,
},
["Fandralverwandlung"] = {
100565,
},
["Besen des Katzenfamiliars"] = {
100568,
368797,
},
["Widerliche Gebräufahne"] = {
100569,
193581,
},
["Alysrazor Start Spell"] = {
100570,
},
["Ahnenzweig beschwören"] = {
100571,
},
["Uralten Beschützer des Hyjal beschwören"] = {
100572,
100573,
100574,
},
["Forlorn Spire Camera Blackout"] = {
100575,
},
["Klein Tarecgosa"] = {
100576,
},
["Shop Around Credit"] = {
100578,
},
["Cosmetic Earthquake"] = {
100582,
},
["Ranzen des königlichen Skribenten"] = {
100583,
},
["Elemental Bonds (Firelands): Thrall Fire Explosion"] = {
100584,
},
["Luxuriöse Edelsteintasche aus Seide"] = {
100585,
},
["Dreifach verstärkte Bergbautasche"] = {
100586,
},
["Elemental Bonds (Firelands): Thrall Fire Wisp Aura"] = {
100589,
},
["Elemental Bonds (Firelands): Thrall Air Wisp Aura"] = {
100590,
},
["Elemental Bonds (Firelands): Thrall Water Wisp Aura"] = {
100591,
},
["Elemental Bonds (Firelands): Thrall Earth Wisp Aura"] = {
100592,
},
["Schutztrank trinken"] = {
100597,
},
["Cripple State"] = {
100600,
},
["Ricket beschwören"] = {
100601,
297553,
},
["Rickets Rakete beschwören"] = {
100602,
},
["Den Wachenden Samen pflanzen"] = {
100603,
},
["Sulfuras mit Macht erfüllen"] = {
100604,
100605,
},
["Empower Sulfuras Visual Missile"] = {
100606,
},
["Rickets Rakete"] = {
100607,
},
["Furnace Fire B"] = {
100608,
},
["Furnace Fire C"] = {
100610,
},
["Spider Invisibility 2"] = {
100617,
},
["See Spider Invisibility 1"] = {
100618,
},
["See Spider Invisibility 2"] = {
100619,
},
["Ballonkind beschwören"] = {
100625,
100670,
},
["Machterfüllter Sulfuras"] = {
100628,
},
["Tenaron Sturmgewalt beschwören"] = {
100629,
},
["Flammen von Sulfuras"] = {
100630,
},
["Spider Trail State"] = {
100632,
},
["Zerschmetternde Flamme"] = {
100641,
100659,
395222,
395224,
395225,
395226,
395227,
395228,
},
["Entrapping Roots Summon"] = {
100644,
},
["Fesselnde Wurzeln"] = {
100645,
100646,
100647,
100653,
},
["Lavalinie"] = {
100650,
},
["Fressattacke"] = {
100655,
100656,
117891,
117892,
140608,
151934,
151935,
162424,
196501,
196524,
220733,
220735,
238140,
240836,
242705,
243454,
243455,
253295,
253804,
253857,
254003,
254016,
254148,
255585,
255593,
255605,
260087,
1307765,
1307768,
},
["Platzende Samenkörner"] = {
100660,
1263876,
},
["Phase Shift: Leyara Confrontation Completion"] = {
100661,
},
["Leyara Confrontation Completion See Invis 28"] = {
100662,
},
["Speer rufen"] = {
100663,
},
["Call the Flock: Call Visual"] = {
100665,
},
["Entfesselte Leere beschwören"] = {
100668,
100789,
101379,
},
["Leerenexplosion"] = {
100669,
100790,
101380,
186914,
206965,
214425,
214426,
214486,
268686,
276301,
312617,
411352,
442605,
443143,
457031,
1236697,
1236869,
1239776,
1245588,
1245935,
1247164,
1252375,
1258979,
1261223,
1280886,
1281340,
1306968,
},
["Ansons Ritual"] = {
100671,
},
["Schreckenslohe"] = {
100673,
100675,
100679,
100691,
100692,
100876,
100941,
1254643,
},
["Haunted Box Turnin"] = {
100674,
},
["See QZS 8"] = {
100676,
},
["Gargoylegestalt"] = {
100677,
},
["Unheimliche Kiste"] = {
100684,
},
["Ruf der Hochgeborenen"] = {
100686,
100862,
100867,
102581,
105766,
},
["Atombetriebener Lochstanzer"] = {
100687,
},
["Welplinggestalt"] = {
100694,
244979,
},
["Dreadflame Control Aura"] = {
100695,
100696,
100823,
100905,
100906,
100965,
100966,
},
["Parasitische Injektion"] = {
100700,
166891,
},
["Aschenweberbrutlinge beschwören"] = {
100701,
},
["Feuerfeld"] = {
100702,
100703,
100704,
101225,
141373,
141393,
301911,
396870,
396911,
415134,
422266,
422305,
422310,
1227363,
1227366,
1297649,
},
["Elemental Bonds (Uldum): Thrall Lightning Explosion"] = {
100705,
},
["Weapon Pickup Credit"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["Fire Hawk Smoke Cosmetic"] = {
100712,
},
["Regenguss"] = {
100713,
100757,
126371,
136881,
137087,
137088,
161112,
200075,
200076,
374145,
374146,
374147,
378411,
378413,
385909,
409386,
429196,
434285,
434288,
434289,
456262,
1229074,
1250268,
},
["Magmakanal"] = {
100728,
100732,
},
["Defensives Zaubern"] = {
100742,
},
["Aura der Unbeugsamkeit"] = {
100743,
100779,
},
["[DND] Summon Target"] = {
100747,
},
["Launch Starting Quest"] = {
100750,
},
["[DND] Despawn Target"] = {
100762,
},
["Verseuchte Pfeile"] = {
100763,
101401,
101547,
101549,
101552,
101567,
101581,
103171,
190351,
190353,
190354,
190364,
208027,
208050,
208054,
208055,
289718,
289720,
289721,
289722,
304523,
330071,
330079,
330082,
330095,
331253,
},
["Empfehlungsschreiben aus Gilneas"] = {
100764,
},
["Bilgewässer Empfehlungsschreiben"] = {
100765,
},
["Deluge Aura Cancel"] = {
100771,
},
["Trophäensammler"] = {
100775,
},
["Grausige Trophäe"] = {
100776,
},
["Magmageysir"] = {
100777,
100820,
100858,
100861,
},
["Lasst die Hunde los!"] = {
100778,
319003,
319007,
},
["Tigerklaue"] = {
100780,
110650,
117840,
120911,
130782,
165132,
203859,
209178,
212151,
242685,
282249,
283768,
331433,
346602,
458588,
1251114,
},
["Elemental Bonds (Firelands): Strip Aggra Vision"] = {
100783,
},
["Blackout-Tritt"] = {
100784,
109080,
110651,
118166,
119071,
127733,
128631,
129112,
129113,
130783,
164394,
165146,
178338,
205523,
212143,
228649,
242688,
261916,
282263,
283770,
317496,
322517,
326474,
458589,
},
["Master Whisper Aura"] = {
100785,
},
["Whisper Timer Aura"] = {
100786,
},
["Edgars Ritual"] = {
100792,
},
["Elemental Bonds (Vow): Summon Controller"] = {
100807,
},
["Reinigender Wind"] = {
100816,
100818,
100819,
},
["Ungestümer Vorstoß"] = {
100821,
},
["Der Schwur"] = {
100825,
},
["Durchhalten"] = {
100843,
},
["Stoisch"] = {
100844,
},
["Zusätzlicher Angriff"] = {
100849,
},
["Summon Stunt Double"] = {
100859,
},
["Elemental Bonds (Firelands): Summon Totem Effect"] = {
100860,
},
["Kalecgos' Brüllen"] = {
100863,
},
["Bindender Stoß"] = {
100864,
},
["Cosmetic Strike"] = {
100870,
100871,
},
["Master Whisper Aura II"] = {
100873,
},
["Whisper Timer Aura II"] = {
100874,
},
["Alignment Completion Aura"] = {
100886,
},
["Living Meteor Damage Reduction"] = {
100904,
},
["Einfrieren"] = {
100907,
135145,
139109,
191044,
231412,
273865,
1214818,
},
["Lebender Meteor ausgelöst"] = {
100910,
},
["Summon Ghoul NE"] = {
100917,
},
["Summon Ghoul NW"] = {
100918,
},
["Summon Ghoul E"] = {
100919,
},
["Summon Ghoul W"] = {
100920,
},
["Summon Ghoul S"] = {
100921,
},
["Sanaths Blitzschlag"] = {
100922,
},
["Summon Ghoul SE"] = {
100923,
},
["Summon Ghoul SW"] = {
100924,
},
["Entfesselter Furor"] = {
100931,
},
["Verzehrt"] = {
100932,
},
["Zul'Aman 4.x Bear Mount Achievement"] = {
100938,
},
["Summon Malfurion (Crow Form)"] = {
100939,
},
["Creepy Crate Attack"] = {
100945,
},
["Creepy Crate Find Target"] = {
100946,
},
["Creepy Crate Passive"] = {
100947,
},
["Creepy Crate Grab"] = {
100948,
},
["Kistengriff"] = {
100949,
100950,
},
["Der 8. Geburtstag von WoW"] = {
100951,
},
["Malfurion Transform Aura"] = {
100953,
},
["Malfurion Transform Cosmetic"] = {
100954,
},
["Verbesserter Blitzschlagschild"] = {
100956,
},
["Crate Grip (Signal to Target)"] = {
100958,
},
["Fässchenpony"] = {
100959,
100960,
},
["[DND] Landing Result! - Kill Credit"] = {
100962,
},
["Creature Chomp"] = {
100963,
},
["Eichel"] = {
100964,
388485,
},
["Nüsschen"] = {
100970,
},
["Nussknacken"] = {
100972,
},
["Nut-Crack Aura"] = {
100973,
},
["Entfesselte Flamme"] = {
100974,
101312,
101313,
101314,
101324,
134611,
134621,
134628,
137991,
139111,
139112,
139138,
139140,
190785,
190786,
254329,
},
["Wellen des Verlangens"] = {
100980,
},
["Brunnen beschwören"] = {
100988,
},
["Herzschmerz"] = {
100993,
},
["Clear Wild Barrage"] = {
101003,
},
["[DND] Target Indicator - Quick Shot"] = {
101010,
},
["Meteor Cosmetic"] = {
101011,
},
["Schnellschuss-Bonus!"] = {
101012,
},
["Verwirbelnder Rauch"] = {
101013,
116362,
},
["Feurige Verwandlung"] = {
101014,
101064,
101065,
},
["Wirbel beschwören"] = {
101020,
},
["Wütender Sturmangriff"] = {
101025,
},
["Meteor Smash Birth"] = {
101028,
},
["Legendary Portal Opening"] = {
101029,
},
["Zustechen"] = {
101031,
190090,
222230,
241237,
271652,
326460,
329016,
339914,
341862,
443510,
469700,
1283368,
},
["Molten Visual"] = {
101032,
},
["Trigger Bridge Cinematic"] = {
101034,
},
["Trigger Bridge Visual 1"] = {
101035,
},
["Trigger Bridge Visual 2"] = {
101036,
},
["Borean Beam Impact"] = {
101037,
},
["Kugel-Stabfusion"] = {
101053,
},
["Interagieren"] = {
101054,
180999,
189245,
210295,
217187,
223975,
233554,
243909,
265713,
266291,
268294,
268714,
268728,
270234,
271444,
274094,
274158,
274486,
274512,
275855,
282066,
282076,
282185,
282402,
283114,
287191,
287484,
293048,
294727,
295016,
296720,
299901,
304602,
304855,
309682,
310211,
318063,
320306,
320472,
324738,
325308,
328047,
329861,
334096,
337586,
340534,
340560,
343797,
346995,
347634,
349843,
363428,
363433,
363435,
363438,
363439,
369455,
382790,
385007,
403481,
415507,
427128,
472730,
1237846,
1266542,
1283769,
1286677,
1286786,
1291362,
1299976,
1302807,
1303512,
1304695,
1306065,
1307221,
1308638,
1308727,
1309172,
1310149,
},
["See Staff"] = {
101055,
},
["Zorn von Tarecgosa"] = {
101056,
101085,
},
["Generic Quest Invisibility 27 (Vehicle)"] = {
101058,
},
["Seated Reading"] = {
101059,
},
["Stab werfen"] = {
101060,
101061,
},
["Meteorische Flammen"] = {
101071,
101072,
},
["Mysteriösen Fremden beschwören"] = {
101074,
},
["Summon Lackey 1"] = {
101075,
},
["Summon Lackey 2"] = {
101076,
},
["Summon Lackey 3"] = {
101077,
},
["Warnende Flammen"] = {
101078,
},
["Die ganzen bösen Jungs beschwören"] = {
101079,
},
["Meteor Smash Birth - Lackey"] = {
101080,
},
["Leyara beschwören"] = {
101081,
},
["Meteor Smash Birth - Leyara"] = {
101084,
101481,
},
["Force Player to Summon All the Bad Guys"] = {
101086,
},
["Immobilisierende Schatten"] = {
101087,
},
["Lavadurchtränkt"] = {
101088,
},
["Emote State - Dance"] = {
101090,
1233951,
},
["Teleport in die Feuerlande deaktiviert"] = {
101094,
},
["Tarecgosa Legendary Aura"] = {
101105,
},
["Verbissene Entschlossenheit"] = {
101111,
},
["Cinderslither Aura"] = {
101112,
},
["Zittrig"] = {
101114,
},
["Aschzungenspeien"] = {
101117,
},
["Ragnaros KC"] = {
101118,
},
["Blitz des Zweifelns"] = {
101119,
},
["Magma speien"] = {
101121,
155050,
155051,
155053,
215754,
358863,
386991,
392283,
396159,
412409,
412410,
412411,
458634,
},
["Fire Druid: Abandon"] = {
101122,
},
["Herz von Ragnaros"] = {
101125,
101126,
101127,
101252,
101253,
101254,
},
["[PH]"] = {
101131,
1252873,
1252878,
1252881,
1253094,
1257684,
1257943,
1282629,
},
["Disarm Player"] = {
101132,
},
["Elemental Bonds (Intro): Summon Thrall (Air)"] = {
101141,
},
["Elemental Bonds (Intro): Summon Thrall (Water)"] = {
101145,
},
["Elemental Bonds (Intro): Summon Thrall (Earth)"] = {
101147,
},
["Elemental Bonds (Intro): Summon Thrall (Fire)"] = {
101148,
},
["Master Whisper Aura FINAL"] = {
101151,
},
["Saat des Zweifels"] = {
101152,
123916,
123944,
126149,
322892,
324001,
335907,
},
["Flame Druid Teleport Away"] = {
101153,
},
["Whisper Timer Aura FINAL"] = {
101154,
},
["Schleier der sprühenden Wasser"] = {
101156,
},
["Cosmetic - Closed State"] = {
101160,
},
["Flammende Runenwaffe"] = {
101162,
},
["General Trigger 221 to Self"] = {
101163,
},
["Aggra Channeling"] = {
101180,
101652,
101654,
101656,
},
["Feuriger Schild"] = {
101183,
},
["Leyaras Medaillon"] = {
101184,
101185,
101186,
},
["Istaria Aura"] = {
101187,
},
["Force Player to Cue Aggra's Line"] = {
101190,
},
["Sieder beschwören"] = {
101194,
393696,
394079,
394113,
},
["Siedende Wut"] = {
101195,
297126,
307128,
320702,
320703,
408835,
},
["See Thrall - Elemental Bonds Kickoff"] = {
101196,
},
["See Aggra - Elemental Bonds Kickoff"] = {
101197,
},
["Fixate Demon Creator"] = {
101199,
130357,
},
["Reset Portal"] = {
101211,
},
["Betäubung + Hass"] = {
101224,
},
["Tothesstoß"] = {
101226,
},
["Tothespanzer"] = {
101227,
101261,
},
["Force Player to Drop Phase"] = {
101232,
108995,
},
["Geschmolzener Wille"] = {
101255,
},
["Force Player to Start Cutscene"] = {
101256,
108996,
},
["Schwinden"] = {
101259,
107550,
113379,
121094,
195993,
195997,
207108,
209360,
214369,
227379,
232896,
233167,
279609,
323438,
323488,
1251061,
1265530,
1286858,
1315300,
},
["Zum Aufbauplatz!"] = {
101260,
103582,
},
["Willkommen auf dem Jahrmarkt!"] = {
101263,
},
["The Sanctuary Must Not Fall: Fail Quest"] = {
101264,
},
["Zwielichtdrache des boshaften Gladiators"] = {
101282,
},
["The Sanctuary Must Not Fall: Malorne Beam"] = {
101284,
},
["[DND] Root for Toy"] = {
101297,
},
["[DND] Darkmoon Dismount Check Aura"] = {
101300,
},
["[DND] Darkmoon Dismount"] = {
101301,
101308,
102169,
102170,
},
["Magmatoxin"] = {
101302,
},
["See Alysra - Before She's Killed"] = {
101311,
},
["Beidhändigkeit (Aktiv)"] = {
101315,
},
["Schleudernder Sturmangriff"] = {
101319,
},
["Lebende Flamme"] = {
101320,
101321,
101322,
101323,
361469,
361500,
361509,
364664,
369398,
370260,
370262,
377277,
383880,
385757,
390389,
399787,
401382,
412551,
418108,
421806,
421820,
421821,
421887,
423904,
424490,
424508,
428500,
428652,
430803,
430806,
430817,
},
["Lebender Feuerblitz"] = {
101325,
},
["Chaotischer Wuchs"] = {
101328,
101329,
296914,
304280,
},
["Sulfurwolke"] = {
101331,
101575,
},
["Frostklingen"] = {
101337,
101338,
101339,
},
["Erstickende Beute"] = {
101340,
},
["Spirit's Vengeance Pet Saver"] = {
101349,
},
["Kühlt ab"] = {
101357,
},
["Flag Quest"] = {
101358,
175287,
175293,
175296,
175299,
175306,
175313,
175344,
175346,
175350,
184971,
187081,
189764,
266317,
267099,
273167,
305258,
},
["Battle Pet Control Frames"] = {
101373,
},
["Erdrosselt"] = {
101385,
},
["Pyroklastischer Sturmangriff"] = {
101395,
},
["Erfrischender Rauch"] = {
101399,
},
["Signal to Despawn Ballon"] = {
101402,
},
["Brennende Raserei"] = {
101405,
422779,
},
["Saurfangs Rache"] = {
101406,
101407,
},
["Anzeige für Feuerfedern"] = {
101410,
},
["Unheiliger Schuss"] = {
101411,
},
["Sengende Netze"] = {
101413,
},
["[dnd] Toss Stink Bomb"] = {
101418,
},
["Detect Quest Invis 4"] = {
101419,
},
["Tahet Imprisoned"] = {
101422,
},
["Prächtiger Kaliri"] = {
101424,
},
["[DND] Voodoo Zombie - XX - Death Proc"] = {
101428,
101429,
},
["Drop Target"] = {
101438,
},
["Meteor Smash Birth - Druid of the Flame"] = {
101480,
},
["Flammen der Aszendenz"] = {
101482,
},
["Feuriger Zustand"] = {
101486,
},
["Webmeister"] = {
101489,
},
["Battle Pet Unlock Engine"] = {
101490,
},
["Toxische Präsenz"] = {
101491,
},
["Spritzendes Wasser beschwören"] = {
101492,
},
["Purpurkugelfisch"] = {
101493,
},
["Alysrazar beschwören"] = {
101494,
},
["Summon Splashing Waters Visual"] = {
101495,
},
["Aura des Tothes"] = {
101497,
},
["Seestern werfen"] = {
101498,
},
["Cosmetic - Splashing Waters"] = {
101499,
},
["Wurfseestern erschaffen"] = {
101500,
},
["Gesundheit teilen"] = {
101502,
101503,
104821,
193241,
193242,
216895,
216896,
216897,
216898,
244098,
244103,
244711,
257743,
337407,
337411,
455359,
455360,
},
["[DND] Apple Bob - Create Apples"] = {
101507,
},
["Kodex von Xerrath"] = {
101508,
},
["Valid Host"] = {
101513,
},
["Geladene Schläge"] = {
101515,
387861,
},
["Magnetischer Feuerball"] = {
101518,
},
["Das Portal schließen"] = {
101526,
374408,
419128,
},
["Wisp Shield"] = {
101529,
},
["Disable Stalker Search"] = {
101540,
},
["Flammenkralle von Alysrazar"] = {
101542,
},
["Fliegender Schlangentritt"] = {
101545,
115057,
118590,
119500,
120816,
123586,
127806,
127807,
131980,
131985,
206799,
229522,
344487,
373231,
397156,
397163,
397678,
397679,
397680,
397681,
397682,
397683,
397684,
397685,
397686,
},
["Wirbelnder Kranichtritt"] = {
101546,
107270,
114687,
116433,
117401,
117402,
118592,
118593,
119018,
119019,
125799,
125800,
127729,
127730,
128632,
129002,
129003,
129697,
130150,
130151,
130767,
130768,
131122,
131168,
131616,
131617,
138710,
138711,
148730,
148731,
162758,
162759,
178342,
207552,
207554,
211382,
212141,
212142,
241546,
282316,
282331,
283772,
283777,
291249,
291532,
322700,
322729,
330901,
330903,
343730,
458578,
458579,
1250997,
1250999,
},
["Finsterer Beistand"] = {
101568,
178819,
222863,
},
["Knockback with Knockdown"] = {
101569,
106061,
},
["Meteor Smash Birth - Prophet of the Flame"] = {
101570,
},
["Schneller Strandschreiter"] = {
101573,
},
["Boss Fire Portal State"] = {
101580,
},
["Enjoying A Cold One"] = {
101582,
},
["Prophet of the Flame Transform 01"] = {
101583,
},
["Balorocverwandlung"] = {
101584,
},
["Trampolin MII"] = {
101586,
},
["Flammenkern"] = {
101588,
101616,
101628,
101927,
101944,
},
["Auflodern"] = {
101589,
203282,
},
["Zeit zurückdrehen"] = {
101590,
101591,
213220,
244632,
404070,
415562,
},
["Temporaler Schnappschuss"] = {
101592,
101593,
},
["Baines Totem"] = {
101594,
},
["Drachenbalgbeinrüstung"] = {
101598,
101599,
},
["Totem werfen"] = {
101601,
101602,
101603,
101613,
101614,
101615,
107837,
160853,
},
["Wamm!"] = {
101604,
102022,
},
["Prophet of the Flame Transform 02"] = {
101605,
},
["Murkablo"] = {
101606,
},
["Magmaw Invis"] = {
101608,
},
["Hau-den-Gnoll!"] = {
101612,
110230,
},
["Legendary Quest Aura"] = {
101617,
},
["Award Reputation - Boss Kill"] = {
101620,
},
["Baine Visuals"] = {
101624,
},
["Metallspalter"] = {
101630,
},
["Geisterklaue"] = {
101631,
131689,
136675,
},
["Harsches Mondlicht"] = {
101632,
},
["Explode Small"] = {
101640,
},
["Tarecgosas Abbild"] = {
101641,
407555,
},
["Transzendenz"] = {
101643,
282016,
282017,
282018,
282023,
282042,
282044,
287563,
292475,
434763,
434767,
434782,
},
["Update Bind Post-Sacrifices"] = {
101644,
},
["Explode Big"] = {
101655,
},
["Arcane Vault Sphere"] = {
101667,
},
["Karawane rufen"] = {
101668,
132286,
},
["Sorge"] = {
101678,
252921,
253022,
},
["Falsch gehauen"] = {
101679,
},
["Unsicherer Stoß"] = {
101680,
122009,
},
["Wirbler beschwören"] = {
101681,
128464,
132670,
},
["Aufkommende Zweifel"] = {
101682,
},
["Trugbild des Verlangens"] = {
101686,
},
["Gewaltigen Fels werfen"] = {
101688,
},
["Enormen Fels werfen"] = {
101689,
},
["Geduld verlieren"] = {
101691,
},
["Nebel der Zeit"] = {
101694,
},
["Ringwurf"] = {
101695,
101696,
101697,
101698,
101699,
101700,
101734,
101736,
101737,
101738,
101807,
102058,
102431,
109765,
181457,
181458,
181467,
200866,
200889,
200892,
226340,
},
["Dunkelmond-Affe"] = {
101733,
},
["Massiver Tiefenheim-Iolith"] = {
101735,
},
["Stürmischer Tiefenheim-Iolith"] = {
101740,
},
["Funkelnder Tiefenheim-Iolith"] = {
101741,
},
["Gediegener Tiefenheim-Iolith"] = {
101742,
},
["Nebliger Elfenperidot"] = {
101743,
},
["Stechender Elfenperidot"] = {
101744,
},
["Blitzender Elfenperidot"] = {
101745,
},
["Elfenperidot des Mentors"] = {
101746,
},
["Energieerfüllter Elfenperidot"] = {
101747,
},
["Meditativer Elfenperidot"] = {
101748,
},
["Ausbalancierter Elfenperidot"] = {
101749,
},
["Lebhafter Elfenperidot"] = {
101750,
},
["Trüber Elfenperidot"] = {
101751,
},
["Strahlender Elfenperidot"] = {
101752,
},
["Zerschmetterter Elfenperidot"] = {
101753,
},
["Geladener Elfenperidot"] = {
101754,
},
["Gezackter Elfenperidot"] = {
101755,
},
["Majestätischer Elfenperidot"] = {
101756,
},
["Kraftvoller Elfenperidot"] = {
101757,
},
["Geschickter Elfenperidot"] = {
101758,
},
["Imposanter Elfenperidot"] = {
101759,
},
["Beständiger Elfenperidot"] = {
101760,
},
["Tödliche Lavakoralle"] = {
101761,
},
["Listige Lavakoralle"] = {
101762,
},
["Machtvolle Lavakoralle"] = {
101763,
},
["Gravierte Lavakoralle"] = {
101764,
},
["Polierte Lavakoralle"] = {
101765,
},
["Resolute Lavakoralle"] = {
101766,
},
["Bruchfeste Lavakoralle"] = {
101767,
},
["Lavakoralle des Champions"] = {
101768,
},
["Gewandte Lavakoralle"] = {
101769,
},
["Tückische Lavakoralle"] = {
101770,
},
["Tollkühne Lavakoralle"] = {
101771,
},
["Wilde Lavakoralle"] = {
101772,
},
["Versierte Lavakoralle"] = {
101773,
},
["Schneidende Lavakoralle"] = {
101774,
},
["Kunstvolle Lavakoralle"] = {
101775,
},
["Ausgezeichnete Lavakoralle"] = {
101776,
},
["Fachkundige Lavakoralle"] = {
101777,
},
["Transparente Lavakoralle"] = {
101778,
},
["Glasige Lavakoralle"] = {
101779,
},
["Eigenwillige Lavakoralle"] = {
101780,
},
["Herrliche Lavakoralle"] = {
101781,
},
["Prunkvolle Lavakoralle"] = {
101782,
},
["Glitzernder Schattenspinell"] = {
101783,
},
["Akkurater Schattenspinell"] = {
101784,
},
["Verschleierter Schattenspinell"] = {
101785,
},
["Fixierender Schattenspinell"] = {
101786,
},
["Geätzter Schattenspinell"] = {
101787,
},
["Geheimnisvoller Schattenspinell"] = {
101788,
},
["Geläuterter Schattenspinell"] = {
101789,
},
["Veränderlicher Schattenspinell"] = {
101790,
},
["Schattenspinell des Wächters"] = {
101791,
},
["Zeitloser Schattenspinell"] = {
101792,
},
["Schattenspinell des Verteidigers"] = {
101793,
},
["Stattlicher Schattenspinell"] = {
101794,
},
["Feingeschliffener Königinnengranat"] = {
101795,
},
["Präziser Königinnengranat"] = {
101796,
},
["Glänzender Königinnengranat"] = {
101797,
},
["Scheinender Königinnengranat"] = {
101798,
},
["Klobiger Königinnengranat"] = {
101799,
},
["Glatte Lichtgemme"] = {
101800,
},
["Fragile Lichtgemme"] = {
101801,
},
["Spiegelnde Lichtgemme"] = {
101802,
},
["Frakturierte Lichtgemme"] = {
101803,
},
["Mystische Lichtgemme"] = {
101804,
},
["Foliant der Entdeckung"] = {
101805,
},
["Ground Slam Cosmetic"] = {
101806,
},
["Ring Toss Gossip"] = {
101808,
},
["Marke ausgeben"] = {
101814,
},
["LAVA!"] = {
101818,
},
["Zwielichtdrache des ruchlosen Gladiators"] = {
101821,
},
["Debuff All Resist"] = {
101822,
},
["Whack! Root"] = {
101829,
},
["Sturmsäule"] = {
101830,
109563,
},
["Fetten Frosch aufsammeln"] = {
101832,
101833,
},
["Geschmolzene Axt"] = {
101834,
101836,
},
["[DND] Whack-a-Gnoll Kill Credit"] = {
101835,
},
["Beschädigten Dampfpanzer reparieren"] = {
101838,
},
["In den Schatten"] = {
101841,
330495,
},
["Monderleuchtet"] = {
101842,
101946,
},
["Hufeisen erschaffen"] = {
101845,
},
["Baby beschlagen"] = {
101847,
},
["Portal Kill"] = {
101856,
},
["Portal Kill Effect"] = {
101857,
},
["Babys alte Hufeisen entfernen"] = {
101858,
},
["Herz schrumpfen"] = {
101860,
101873,
426643,
},
["Exotische Kräuter mahlen"] = {
101863,
},
["Sayges Horoskop niederschreiben"] = {
101868,
},
["Meisterschütze!"] = {
101871,
267022,
},
["Preis des Dunkelmond-Jahrmarkts herstellen"] = {
101874,
},
["Leyaras letztes Lied"] = {
101875,
101876,
},
["Schuß verfehlt"] = {
101877,
},
["Verletzten Schausteller heilen"] = {
101883,
},
["Anachronos Vision Music"] = {
101884,
},
["Monströses Zermalmen"] = {
101885,
101886,
},
["Tarecgosa Intro Music"] = {
101887,
},
["Gesichtstreter"] = {
101888,
},
["Fire Hawk Bombing Run Song"] = {
101890,
},
["Kreischen der Toten"] = {
101891,
192651,
200663,
201686,
224171,
},
["EoE Scene Music"] = {
101892,
},
["Clear Dreadful Aura"] = {
101895,
},
["Foothold Assault Song"] = {
101896,
101897,
},
["Schneesturz"] = {
101907,
219493,
219497,
219520,
387683,
},
["Spukexplosion"] = {
101908,
},
["Seltsamen Schneemann beschwören"] = {
101909,
},
["Seltsamen Schneemann werfen"] = {
101910,
},
["Winterhauchbaum beschwören"] = {
101911,
},
["Throw Winter Veil Tree Targeting"] = {
101912,
},
["Glowing Eyes Stalker Visual"] = {
101913,
},
["Emergency Extraction Music"] = {
101914,
},
["Throw Strange Snowman Targeting"] = {
101915,
},
["Alignment Music 01"] = {
101917,
},
["Spukwurf"] = {
101919,
},
["Hosen des Weltenheilers"] = {
101920,
},
["Beinwickel des Lavabebens"] = {
101921,
},
["Traumwickel des Lichts"] = {
101922,
},
["Armschienen der uneroberten Macht"] = {
101923,
},
["Pyriumbeinplatten des geläuterten Bösen"] = {
101924,
},
["Beinplatten des unaufhaltsamen Zerstörers"] = {
101925,
},
["Grundstein des Mutes"] = {
101928,
},
["Armschienen des Seelenretters"] = {
101929,
},
["Music 02 Aura"] = {
101930,
},
["Armschienen der zerstörerischen Stärke"] = {
101931,
},
["Handgelenkplatten der Titanenwache"] = {
101932,
},
["Gamaschen des Champions der Natur"] = {
101933,
},
["Todesschuppengamaschen"] = {
101934,
},
["Klingenschattengamaschen"] = {
101935,
},
["Gamaschen der zerrissenen Erde"] = {
101936,
},
["Armschienen der fließenden Ruhe"] = {
101937,
},
["Winterhauchbaum werfen"] = {
101938,
},
["Donnernde Todesschuppenhandgelenksschützer"] = {
101939,
},
["Klingenschattenhandgelenksschützer"] = {
101940,
},
["Armschienen des Zielsuchers"] = {
101941,
},
["Throw Strange Snowman Trigger"] = {
101942,
},
["Throw Winter Veil Tree Trigger"] = {
101945,
},
["Alignment Music 03"] = {
101947,
},
["Legend Music 01"] = {
101949,
},
["Generic Camera Channeling Beam - Same Summoner"] = {
101975,
},
["Instabiles Leuchtfeuer"] = {
101980,
},
["Verzerrungsbombe"] = {
101983,
101984,
102516,
102652,
},
["Allianzballon"] = {
101986,
},
["Mondbeerenfizz mixen"] = {
101988,
},
["Hordenballon"] = {
101989,
260462,
},
["Gossip Create Rifle"] = {
101990,
101991,
},
["Dunkelmond-Banner aufstellen"] = {
101992,
},
["Banner des Dunkelmond-Jahrmarkts herstellen"] = {
101993,
},
["Whack! Summon Aura"] = {
101994,
},
["Whack! Summon Gnoll Holder"] = {
101995,
},
["Gnoll Aura - Okay to Hit"] = {
101996,
},
["Dunkelmond-Banner beschwören"] = {
102006,
},
["Molten Barrage Targeting 1"] = {
102023,
},
["Molten Barrage Targeting 2"] = {
102024,
},
["Whack! Summon"] = {
102036,
102043,
102044,
},
["Versengt"] = {
102045,
102056,
102057,
134647,
269943,
318090,
323044,
402052,
402053,
417518,
1262026,
1262045,
1291384,
1301410,
},
["Frösche panieren"] = {
102050,
},
["Dummy 5.0 Talent"] = {
102052,
},
["Knusperfrosch braten"] = {
102053,
},
["Frozen Servitor Spawn Missle"] = {
102059,
},
["Eitriges Speien"] = {
102063,
},
["Ground Slam Primer"] = {
102117,
},
["Magische Flügel abbrechen"] = {
102120,
},
["Eisiges Grab"] = {
102122,
103248,
103251,
103252,
241276,
},
["Boden aufbrechen"] = {
102124,
102127,
},
["Zum Blaudrachenschrein teleportieren"] = {
102126,
104764,
},
["Aufgebrochener Boden"] = {
102128,
102130,
374471,
374854,
1270862,
1306124,
1306125,
},
["Ausbrechende Lava"] = {
102131,
394607,
394614,
394616,
394623,
468574,
468615,
},
["Rüstung zerbrechen"] = {
102132,
},
["Whack-a-Gnoll - Gnoll Spawn"] = {
102136,
},
["Whack-a-Gnoll - Player - action bar removed"] = {
102137,
},
["Mondlanze"] = {
102149,
102150,
102151,
102152,
},
["Geistereisen verhütten"] = {
102165,
},
["Trillium verhütten"] = {
102167,
},
["Zenmeister des Bergbaus"] = {
102168,
},
["Panzer!"] = {
102178,
},
["Herzregen"] = {
102179,
},
["Augen der Göttin"] = {
102181,
102248,
102605,
102606,
102608,
},
["Der durchdringende Blick Elunes"] = {
102182,
102183,
},
["Frozen Servitor Spawn Aura"] = {
102185,
},
["Gefrorenen Diener beschwören"] = {
102187,
},
["Mallet Gossip"] = {
102188,
102189,
},
["Dunkelmond-Dampfpanzer beschwören"] = {
102190,
},
["Gossip for Tonk Controller"] = {
102191,
102192,
},
["Mondblitz"] = {
102193,
171336,
1261700,
1263137,
},
["Phase Shift: Training Master Completion"] = {
102195,
},
["Arkaner Zirkel"] = {
102206,
},
["Lebendige Luft beschwören"] = {
102207,
106299,
},
["Erstickendes Parfüm"] = {
102208,
102233,
},
["Auswerfen!"] = {
102212,
102551,
},
["Blut beschwören"] = {
102213,
102214,
102215,
102217,
209965,
209966,
},
["Zenmeister der Kürschnerei"] = {
102220,
},
["Glitzernden 'Edelstein' erschaffen"] = {
102221,
},
["Death Stun"] = {
102229,
},
["Aggro"] = {
102230,
141183,
240786,
310471,
333432,
},
["Aggro Periodic"] = {
102231,
},
["Aggro Thrall"] = {
102232,
102235,
},
["Al'akir Knockback Fix"] = {
102234,
},
["Taunt Me"] = {
102236,
114915,
},
["Stechende Dornen"] = {
102238,
102239,
415063,
},
["Süßes Schlaflied"] = {
102240,
102245,
102247,
},
["Tränen von Elune"] = {
102241,
102242,
102243,
102244,
102249,
},
["Grow Visual"] = {
102253,
102255,
},
["Schimmernder Stoß"] = {
102257,
248494,
},
["Elunes Glanz"] = {
102258,
102259,
},
["Klinge der Königin"] = {
102260,
248496,
},
["CPR: Power Bar"] = {
102261,
},
["Herzmassage"] = {
102268,
},
["Verwandeln"] = {
102269,
103765,
230866,
235780,
235973,
237766,
239308,
240366,
241537,
260295,
261830,
272925,
285911,
290526,
300136,
307931,
321378,
336479,
350175,
353366,
370519,
394294,
397380,
408593,
408608,
408636,
411467,
419082,
419105,
423359,
424292,
424321,
1254716,
},
["[DND] Player exits Tonk"] = {
102270,
},
["Elektrischer Schock"] = {
102274,
128100,
131642,
136914,
157542,
160187,
240169,
244554,
273296,
275528,
368434,
414010,
414041,
425512,
430234,
430445,
440406,
450902,
450973,
460608,
460609,
1246206,
},
["Tentacle Visual"] = {
102279,
},
["Phasenbestie"] = {
102280,
137452,
},
["Verzauberte Reflexion"] = {
102284,
102288,
102291,
102293,
102294,
},
["Finsterer Dunst"] = {
102286,
102287,
362399,
362400,
},
["HMC Dummy Effect Vehicle 1"] = {
102290,
},
["Spawn Throwing Tentacle"] = {
102296,
},
["Dummy Facing Spell"] = {
102298,
},
["Frozen Servitor Spawn Disable Aura"] = {
102300,
},
["Tentacle Script"] = {
102302,
},
["CPR: Choking Trigger"] = {
102303,
},
["CPR: Choking Effect"] = {
102304,
},
["Marionettenkreuz"] = {
102310,
},
["Marionettenschnur"] = {
102312,
102315,
102318,
102319,
102333,
102345,
},
["Luft"] = {
102313,
102314,
},
["Grausiger Grell"] = {
102317,
},
["Earthen Ring Ride Vehicle"] = {
102322,
},
["Thrall Ride Vehicle"] = {
102323,
},
["Compress: Player Cast"] = {
102324,
},
["Electric Shock: Player Cast"] = {
102330,
},
["Air: Player Cast"] = {
102331,
},
["Diener der Königin"] = {
102334,
207357,
207654,
223039,
},
["Earthen Ring Exit"] = {
102336,
},
["Markiert!"] = {
102341,
264919,
267359,
275295,
303404,
360365,
385190,
},
["Eisenborke"] = {
102342,
159089,
195041,
},
["Schneller Waldschreiter"] = {
102346,
},
["Schneller Frühlingsschreiter"] = {
102349,
},
["Schneller Blumenstrauß"] = {
102350,
},
["Cenarischer Zauberschutz"] = {
102351,
102352,
},
["Sandskarabäus"] = {
102353,
},
["Massenumschlingung"] = {
102359,
424495,
424496,
424497,
424498,
427566,
428695,
429683,
429685,
429686,
},
["Spawn Tentacle Trigger"] = {
102360,
},
["Teufelsblitz"] = {
102361,
115746,
131390,
173506,
199100,
211769,
217439,
224082,
229912,
235191,
235906,
235950,
237578,
239022,
240921,
423587,
1242355,
},
["Rotes Ogermagierkostüm"] = {
102362,
},
["Knusperfrosch erschaffen"] = {
102363,
},
["Segen des bronzenen Drachenschwarms"] = {
102364,
247100,
412830,
455050,
465631,
},
["Sarkophagattrappe"] = {
102365,
},
["Nebelberührtes Leder"] = {
102366,
124627,
},
["Detect Quest Invis 9"] = {
102367,
},
["Detect Quest Invis 10"] = {
102368,
},
["Detect Quest Invis 11"] = {
102369,
},
["Quest Invis 9"] = {
102370,
},
["Quest Invis 10"] = {
102371,
102389,
},
["Obstgartenfeuer"] = {
102372,
},
["Apfelmost speien"] = {
102375,
},
["Temporalwelle"] = {
102381,
177092,
257645,
393031,
395023,
418202,
436345,
436696,
},
["Obstschale"] = {
102386,
102426,
},
["Darkmoon Quest Abandon"] = {
102391,
},
["Mulgore Quest Abandon"] = {
102392,
},
["Carry Keg (TEMP)"] = {
102402,
},
["Force Reaction Sparring Trainees"] = {
102403,
},
["Fass platzieren"] = {
102404,
},
["Parfümflakon"] = {
102408,
},
["Dunkles Mondlicht"] = {
102414,
474658,
},
["Goldene Schale"] = {
102415,
},
["Rolle der Sommerflamme lesen"] = {
102419,
},
["Rolle des Herbstwinds lesen"] = {
102423,
},
["Rolle des Frühlingsschauers lesen"] = {
102424,
},
["Rolle des Silbernebels lesen"] = {
102425,
},
["Force Reaction Jaomin Po"] = {
102429,
},
["Frozen Servitor Spawn Disable Effect"] = {
102443,
},
["Summon Master Li Fei"] = {
102445,
},
["Forcecast Summon Master Li Fei"] = {
102446,
},
["Cave of Scrolls Credit"] = {
102447,
},
["Necktarhauchbauer retten"] = {
102451,
},
["Hammer der Abrechnung"] = {
102453,
102454,
204939,
204940,
},
["Portal Status: Active"] = {
102456,
},
["Portal Status: Shutting Down"] = {
102457,
},
["Ho-zenhäuptling beschwören"] = {
102459,
105290,
},
["Summon Hozu Chief Assistant 1"] = {
102461,
},
["Summon Hozu Chief Assistant 2"] = {
102462,
},
["Kaltflamme"] = {
102465,
},
["Klingen aus Eis"] = {
102467,
102468,
102476,
178420,
178421,
178423,
178424,
},
["Fire Cave Fire Visual"] = {
102471,
},
["Himmlische Führung"] = {
102472,
309627,
324748,
},
["The Art of War Initialize"] = {
102477,
},
["Eis schleudern"] = {
102478,
219803,
},
["Orchard Survivor Guardian"] = {
102481,
},
["Summon Hozu Chief: Controller"] = {
102487,
},
["Weißes Reitkamel"] = {
102488,
},
["Tyrande Achievement Tracker"] = {
102491,
},
["Orchard Survivor Turn-in"] = {
102492,
},
["Spenny beschwören"] = {
102496,
},
["Garrosh beschwören"] = {
102497,
120753,
135783,
135857,
173940,
306773,
},
["Fire Crash"] = {
102499,
},
["Boss Emote - Spenny 01"] = {
102500,
},
["Boss Emote - Spenny 02"] = {
102501,
},
["Boss Emote - Spenny 03"] = {
102503,
},
["Boss Emote - Garrosh 01"] = {
102504,
},
["Boss Emote - Garrosh 02"] = {
102506,
},
["Segen der roten Flamme"] = {
102508,
},
["Segen der blauen Flamme"] = {
102509,
},
["Segen der violetten Flamme"] = {
102510,
},
["Wappenrock der Eroberung erschaffen"] = {
102512,
102513,
},
["Verderbter Hippogryph"] = {
102514,
},
["Fire Crash Phase Shift"] = {
102515,
},
["Die Flammen schüren"] = {
102522,
308026,
308030,
},
["Mishka beschwören"] = {
102523,
107575,
113091,
119566,
119568,
125949,
},
["Boss Emote - Garrosh 03"] = {
102528,
},
["Boss Emote - Nazgrim 01"] = {
102529,
102903,
},
["Stundenglasunterdrückung"] = {
102534,
},
["HMC Dummy Effect Vehicle 2"] = {
102536,
},
["CPR: Kill Credit"] = {
102537,
},
["Tyrande Achievement Fail"] = {
102539,
},
["Demon: Enemy Spotted"] = {
102540,
},
["Track Master Helpful Auras"] = {
102541,
},
["Tyrande Achievement Spell"] = {
102542,
105576,
},
["Inkarnation: Avatar von Ashamane"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Thrall festwurzeln"] = {
102550,
},
["Orange greifen"] = {
102553,
},
["Orange halten"] = {
102554,
102555,
},
["Boss Emote - Nazgrim 02"] = {
102556,
102904,
},
["Summon Ban Attacker"] = {
102557,
},
["Inkarnation: Wächter von Ursoc"] = {
102558,
394786,
},
["Inkarnation: Erwählter der Elune"] = {
102560,
184747,
390414,
394013,
},
["Dämonengriff"] = {
102561,
105720,
},
["Zum Eingang teleportieren"] = {
102564,
213344,
225796,
232294,
232295,
246190,
412024,
},
["Nazgrim Grant Vision 01"] = {
102566,
},
["Ein-Daumen-Schlag"] = {
102568,
113833,
},
["Boss Emote - Nazgrim 03"] = {
102570,
102907,
},
["Clone Master Health"] = {
102571,
},
["Nazgrim Shake Camera"] = {
102575,
},
["Nazgrim Remove See Invis 10"] = {
102577,
},
["Zum Rubindrachenschrein teleportieren"] = {
102579,
247886,
},
["Ketten des Frosts"] = {
102582,
},
["Fiery Explosion Periodic Aura"] = {
102584,
},
["Ban Taunts A Mogu"] = {
102587,
},
["Hand des Frosts"] = {
102593,
288412,
288414,
288416,
288419,
288434,
288569,
288676,
1262769,
1262935,
1262981,
1263249,
1263263,
},
["Quest Invisibility Detection 5"] = {
102594,
},
["Quest Invisibility Detection 15 - CUSTOM"] = {
102596,
},
["Boss Emote - Nazgrim 04"] = {
102597,
},
["Arkanwelle"] = {
102601,
245090,
1239716,
},
["Nazgrim Grant Vision 02"] = {
102611,
},
["Quest Invisibility Detection 12"] = {
102614,
},
["Quest Invisibility Detection 13"] = {
102615,
},
["Quest Invisibility Detection 16"] = {
102616,
},
["Scroll of the Summer Flame Text"] = {
102617,
},
["Scroll of the Autumn Breeze Text"] = {
102618,
},
["Scroll of the Spring Shower Text"] = {
102619,
},
["Scroll of the Silver Mist Text"] = {
102620,
},
["Timer Aura - LOSE See 11"] = {
102621,
},
["Quest Invisibility Detection 17"] = {
102622,
},
["Timer Aura - LOSE See 12"] = {
102623,
},
["Timer Aura - LOSE See 13"] = {
102624,
},
["Quest Invisibility Detection 18"] = {
102625,
},
["Nazgrim Shake Camera SELF"] = {
102628,
},
["Heiliger Wall"] = {
102629,
},
["Segen von Huo"] = {
102630,
},
["Summon Undead Ship 01"] = {
102631,
},
["Geist des Feuers beschwören"] = {
102632,
108984,
128700,
},
["Summon Undead Ship 02"] = {
102633,
},
["Boss Emote - Garrosh 04"] = {
102635,
},
["Boss Emote - Garrosh 05"] = {
102638,
},
["Mod Aura Vision, Holiday 1"] = {
102645,
},
["Perfection: Spell Bar"] = {
102646,
},
["Perfection: Kill Credit"] = {
102650,
},
["Remove Quest Invisibility Detection"] = {
102651,
},
["Boss Emote - Nazgrim 05"] = {
102654,
},
["Boss Emote - Nazgrim 06"] = {
102655,
},
["Sprudelfalle beschwören"] = {
102656,
},
["Pfeil der Zeit"] = {
102658,
102659,
},
["Rosenkranz des Lichts"] = {
102660,
102661,
110008,
203691,
},
["Besudelte Gabe"] = {
102662,
102663,
109908,
},
["Varo'thens Brosche"] = {
102664,
102665,
},
["Schleier der Lügen"] = {
102666,
102667,
},
["Sande des Stundenglases"] = {
102668,
386475,
},
["Mit dem Trainieren aufhören"] = {
102669,
},
["Boss Emote - Fizztrap 01"] = {
102679,
},
["Boss Emote - Fizztrap 02"] = {
102680,
},
["RP 1"] = {
102681,
191255,
},
["Boss Emote - Fizztrap 03"] = {
102682,
},
["Boss Emote - Fizztrap 04"] = {
102683,
},
["RP 2"] = {
102684,
},
["RP 3"] = {
102685,
},
["Player Summon Zeppelin Scene"] = {
102686,
},
["Hainwächter"] = {
102693,
1226140,
},
["Windwollverband"] = {
102697,
},
["Schwerer Windwollverband"] = {
102698,
102699,
},
["Fiery Explosion Periodic Aura 02"] = {
102700,
},
["Boss Emote - Fizztrap 05"] = {
102704,
},
["Boss Emote - Fizztrap 06"] = {
102705,
},
["Boss Emote - Fizztrap 07"] = {
102707,
},
["Nazgrim Grant Vision 03"] = {
102709,
},
["Eisiges Grab entfernt"] = {
102722,
},
["Gefesselt!"] = {
102723,
1288065,
},
["Mal der Stille"] = {
102726,
},
["Summon Ship Vehicle"] = {
102727,
},
["Balance Pole Visual"] = {
102728,
},
["Player Summon Attack Planes"] = {
102729,
},
["Summon Attack Planes"] = {
102730,
},
["Remove Quest Invisibility Detection 20"] = {
102731,
},
["Summon Attack Planes 02"] = {
102733,
},
["Player Summon Attack Planes 02"] = {
102734,
},
["Ship Ping Zeppelins"] = {
102735,
},
["Fiery Explosion Periodic Aura 03"] = {
102736,
},
["Fluch des Schüchternen"] = {
102737,
},
["Despawn Zeppelins"] = {
102739,
},
["Stärke des Mutes"] = {
102740,
102775,
},
["Wendigkeit der Schlange"] = {
102741,
102778,
},
["Meisterschaft der Gewandtheit"] = {
102742,
102776,
},
["Beweglichkeit des Tigers"] = {
102743,
102747,
},
["Tempo des Mungos"] = {
102744,
102745,
102777,
},
["Geist der Weisheit"] = {
102746,
102780,
},
["Intellekt des Weisen"] = {
102748,
102779,
},
["Boss Emote - Garrosh 06"] = {
102753,
},
["Rescue Metzen Credit"] = {
102760,
},
["Boss Emote - Garrosh 07"] = {
102763,
},
["Boss Emote - Fizztrap 08"] = {
102764,
},
["Verspottet"] = {
102768,
282477,
},
["Boss Emote - Nazgrim 07"] = {
102769,
},
["Boss Emote - Garrosh 08"] = {
102770,
},
["Boss Emote - Garrosh 09"] = {
102771,
},
["Crack Shot! - Vehicle Test"] = {
102774,
},
["Gestohlene Süßigkeiten retten"] = {
102781,
},
["Crack Shot! - State Visual"] = {
102789,
},
["Ursols Vortex"] = {
102793,
102794,
118283,
127797,
},
["Todesschwinges Verderbnis"] = {
102797,
},
["Over the Deep Blue Initialize"] = {
102798,
},
["Zeppelin beschwören"] = {
102811,
271907,
271916,
271917,
},
["The Great Banquet: Kill Credit"] = {
102819,
},
["The Great Banquet: Summon High Elder Cloudfall"] = {
102828,
},
["High Elder Guardian Aura"] = {
102834,
},
["Fade to Black INSTANT"] = {
102839,
112885,
129809,
281479,
},
["Zeppelin Jadewald beschwören"] = {
102840,
},
["Summon Camera 02"] = {
102842,
},
["Balance Pole Bell Credit"] = {
102843,
},
["The Great Banquet: Quest Complete"] = {
102844,
},
["Dragon Soul Cosmetic"] = {
102845,
108544,
109731,
},
["The Great Banquet: Knockdown Stone Fist"] = {
102847,
},
["Tentakelschmettern"] = {
102848,
},
["Allianzschiff beschwören"] = {
102850,
},
["Intro Verification Aura"] = {
102851,
},
["Balance Pole Exit Jump"] = {
102854,
},
["Forcecast Balance Pole Exit Jump"] = {
102856,
},
["Leblos quetschen"] = {
102860,
102861,
},
["Teleport Self"] = {
102862,
110056,
110057,
397554,
},
["Update Zone Auras + Boss Whisper"] = {
102863,
},
["Zum Jahrmarkt!"] = {
102864,
},
["Xiao: Faction Change Players"] = {
102876,
},
["Xiao: Faction Reset Players"] = {
102877,
},
["Boiling Cauldron Aura"] = {
102878,
},
["Kochenden Kessel beschwören"] = {
102879,
},
["Boiling Cauldron Threat"] = {
102880,
},
["Kesselseil"] = {
102881,
},
["Vorsichtig Sammeln"] = {
102883,
},
["Boss Emote - Officer 01"] = {
102884,
},
["Rötelblattextrakt sammeln"] = {
102885,
102887,
},
["Boss Emote - Officer 02"] = {
102900,
},
["NPC Juggle Torch Aura"] = {
102905,
},
["Boss Emote - Goblin 01"] = {
102906,
},
["Cauldron Guardian Aura"] = {
102908,
},
["Schleier der Leuchtkraft"] = {
102915,
},
["Teleport Player to Jade Forest"] = {
102917,
},
["Demon Portal Cosmetic"] = {
102918,
},
["Dragon Soul Cosmetic Beam"] = {
102919,
},
["Portal in den Wirbelnden Nether"] = {
102920,
225335,
228648,
},
["Teufelsgeschwindigkeit"] = {
102922,
},
["Schwere Plunderkiste"] = {
102923,
},
["High Elder Aura"] = {
102928,
},
["Player to Crash [TEMP]"] = {
102929,
},
["Teleport Player to Crash Site"] = {
102930,
},
["Vom Tode erwachen"] = {
102931,
105280,
},
["Demon Grip Root"] = {
102937,
},
["Fluch des Froschs"] = {
102938,
109314,
},
["Fluch des Stinktiers"] = {
102939,
},
["Fluch der Schildkröte"] = {
102940,
},
["Fluch des Kranichs"] = {
102941,
},
["Fluch des Krokodils"] = {
102942,
},
["Elder Interaction"] = {
102944,
},
["Shadowcloak Stalker Cosmetic"] = {
102951,
},
["The Rumpus: Summon Combatant"] = {
102952,
},
["In der Krawallgrube"] = {
102953,
},
["Forcecast Transform Crane"] = {
102955,
},
["Forcecast Transform Crocodile"] = {
102956,
},
["Forcecast Transform Fish"] = {
102957,
},
["Forcecast Transform Frog"] = {
102958,
},
["Forcecast Transform Skunk"] = {
102959,
},
["Forcecast Transform Turtle"] = {
102960,
},
["HMC Dummy Effect Demon Creator 1"] = {
102961,
},
["Cancel Transforms"] = {
102962,
},
["The Rumpus: Aura Complete"] = {
102963,
},
["CPR: General Trigger to Mishka"] = {
102964,
},
["Summon Mishka: Text Aura"] = {
102968,
102969,
},
["Kiryn Rescue Script"] = {
102970,
},
["Kiryn beschwören"] = {
102971,
105977,
125794,
131004,
},
["Flag Kiryn Tracking Quest"] = {
102972,
},
["Higher Ground Abandon"] = {
102973,
},
["Clear Kiryn Tracking Quest"] = {
102974,
},
["Suchende Schatten"] = {
102983,
102984,
102985,
},
["Rivett Rescue Script"] = {
102986,
},
["Flag Rivett Tracking Quest"] = {
102987,
},
["Nieti beschwören"] = {
102988,
105978,
106232,
113016,
125820,
131002,
},
["Nietis Sprung"] = {
102991,
},
["The Rumpus: Summon Brute"] = {
102993,
},
["Schattenwandeln"] = {
102994,
103020,
158783,
158785,
158786,
193595,
355675,
1237880,
},
["Schattenbohren"] = {
102995,
102996,
102997,
},
["Reis werfen"] = {
102998,
},
["Clear Rivett Tracking Quest"] = {
102999,
},
["Schattenhülle"] = {
103004,
105915,
110231,
},
["Gorrok Rescue Script"] = {
103007,
},
["Schattenentzug"] = {
103013,
103016,
294119,
295312,
458853,
1264328,
},
["Flag Gorrok Tracking Quest"] = {
103014,
},
["Gorrok beschwören"] = {
103015,
105980,
131003,
},
["Schattenmeuchler"] = {
103018,
131262,
},
["Clear Gorrok Tracking Quest"] = {
103022,
},
["Shokia Rescue Script"] = {
103026,
},
["Flag Shokia Tracking Quest"] = {
103027,
},
["Shokia beschwören"] = {
103028,
105981,
125808,
131005,
},
["Clear Shokia Tracking Quest"] = {
103029,
},
["Forcecast Ride Vehicle"] = {
103031,
107050,
},
["Force Reaction Tushui Monks"] = {
103051,
},
["Generic Quest Invisibility Detection 25"] = {
103059,
},
["Rock Jump A"] = {
103069,
},
["Rock Jump B"] = {
103070,
},
["Forcecast Rock Jump A"] = {
103071,
},
["Forcecast Rock Jump B"] = {
103072,
},
["Instakill Spawn Group"] = {
103073,
},
["Dunkelmond-Schildkröte"] = {
103074,
},
["Dunkelmond-Ballon"] = {
103076,
140218,
},
["Rock Jump C"] = {
103077,
},
["Forcecast Rock Jump C"] = {
103078,
},
["Absorbieren"] = {
103079,
137174,
140564,
180086,
180088,
180089,
181068,
193365,
211453,
217184,
239492,
280636,
290822,
291566,
294032,
294034,
300683,
342342,
342345,
342346,
342347,
368709,
369028,
373154,
373155,
374068,
444458,
458173,
469376,
},
["Left Bag Aura"] = {
103080,
},
["Dunkelmond-Tanzbär"] = {
103081,
},
["Right Bag Aura"] = {
103082,
},
["Elektrizitätsaura"] = {
103105,
},
["Boss Emote - Unstable Solinoid"] = {
103106,
},
["Solinoidformation beschwören"] = {
103107,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["Die Jinyu befreien"] = {
103115,
},
["Den Wassergeist hervorlocken"] = {
103116,
},
["The Great Banquet: Summon Wu's Mug"] = {
103120,
},
["The Great Banquet: Despawn Wu's Mug"] = {
103121,
},
["Den Wassergeist fangen"] = {
103124,
},
["Klumpi"] = {
103125,
},
["Fass füllen"] = {
103126,
184755,
396616,
396698,
396699,
},
["Flying Colors: Quest Complete"] = {
103138,
},
["See Fires Script"] = {
103143,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 15"] = {
103144,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 16"] = {
103145,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 17"] = {
103146,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 18"] = {
103147,
},
["Rechtschaffenes Scheren"] = {
103149,
},
["Rechtschaffene Scherung"] = {
103151,
103161,
},
["Teleport to Playful Spirit Location 1"] = {
103152,
},
["Rötelblattrückstände"] = {
103153,
},
["Teleport to Playful Spirit Location 2"] = {
103154,
},
["Teleport to Playful Spirit Location 3"] = {
103155,
},
["Teleport to Playful Spirit Location 4"] = {
103156,
},
["A Strong Back: Dragging Aura On"] = {
103157,
},
["A Strong Back: Dragging Aura Off"] = {
103158,
},
["Geist des Wassers beschwören"] = {
103163,
103538,
104017,
105891,
108983,
},
["Beschwipst"] = {
103164,
118101,
158559,
1300575,
1303890,
},
["Cancel See Eastern Fire"] = {
103165,
},
["Cancel See Western Fire"] = {
103166,
},
["Cancel See Southern Fire"] = {
103167,
},
["Cancel See Northern Fire"] = {
103168,
},
["Angeleint"] = {
103169,
263330,
333229,
337114,
337727,
347929,
347930,
},
["Rentier des Helfers"] = {
103170,
},
["Rache der Erde"] = {
103173,
103174,
103176,
103177,
103178,
165843,
},
["Sickernde Schatten"] = {
103175,
103182,
194002,
201037,
205014,
205015,
},
["Schwarzes Blut der Erde"] = {
103180,
103785,
103851,
},
["Junges retten"] = {
103181,
},
["Bergpferd"] = {
103195,
},
["Schnelles Bergpferd"] = {
103196,
},
["Improvisierte Sprengladung beschwören"] = {
103205,
},
["An Windfur Companion (Summon)"] = {
103206,
},
["Näherungsgefahr"] = {
103220,
},
["Entjadung"] = {
103224,
},
["Katapultaktivierung"] = {
103231,
122204,
},
["Gefallenen Soldaten beschwören"] = {
103233,
},
["Stechendes Starren"] = {
103236,
},
["The Debriefing 02: Summon Sully Vehicle"] = {
103237,
},
["The Debriefing 02: Teleport In"] = {
103239,
},
["Allianzschiff"] = {
103240,
},
["Absolute Hörigkeit"] = {
103241,
110096,
},
["Proximity Risk - TEST VERSION"] = {
103242,
},
["Spirit of Water Guardian Aura"] = {
103244,
},
["Water Spirit Guardian Aura"] = {
103245,
105890,
},
["Icy Tomb Summon Effect"] = {
103249,
},
["Icy Tomb Summon Trigger"] = {
103250,
},
["Waschbärkäfig zusammensetzen"] = {
103253,
},
["Donnernde Jade"] = {
103254,
},
["Pickup Orc"] = {
103259,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
177502,
232929,
334265,
},
["Sullys Bericht"] = {
103274,
},
["The Debriefing 02: Assemble Raccoon Cage Effect"] = {
103290,
},
["Shadowcloak Threat Clear"] = {
103319,
},
["Balloon Cart Contents"] = {
103320,
},
["Thundering Jade (effect)"] = {
103323,
},
["Stunde des Zwielichts"] = {
103327,
106174,
106370,
106371,
106389,
},
["Generic Quest Invisibility Detection 20"] = {
103339,
},
["Zwielichtscherung"] = {
103362,
103363,
103526,
},
["Drohnenspender aktivieren"] = {
103366,
},
["Bungie Jump 01"] = {
103367,
},
["Summon Bungie Bunny 01"] = {
103368,
},
["Bungie Beam"] = {
103397,
},
["Center AOI"] = {
103399,
},
["Reverse Cast Bungie Beam"] = {
103401,
},
["Naturführer des Dunkelmond-Jahrmarkts ersetzen"] = {
103413,
},
["Shadow Ambusher Stealth Buff"] = {
103420,
},
["Heroischer Verteidiger"] = {
103421,
},
["Rells Bericht"] = {
103422,
},
["The Debriefing 01: Summon Rell Vehicle"] = {
103425,
},
["The Debriefing 01: Teleport In"] = {
103428,
},
["An Windfur Companion Aura"] = {
103429,
},
["The Debriefing 01: Summon Sully"] = {
103430,
},
["The Debriefing 01: Summon Little Yu"] = {
103431,
},
["The Debriefing 01: Despawn Summons"] = {
103432,
},
["Reverse Cast Beam"] = {
103433,
},
["Störende Schatten"] = {
103434,
103948,
},
["Bungie Beam 02"] = {
103436,
},
["The Debriefing 01: Summon Master"] = {
103437,
},
["Summon Bungie BEAM Bunny 01"] = {
103439,
},
["Cancel Beam"] = {
103442,
151134,
},
["Bungie Beam 03"] = {
103443,
},
["The Debriefing 01: Amber's Anim Aura"] = {
103444,
},
["The Debriefing 01: Summon Foe"] = {
103445,
},
["Intakte Vorratskiste beschwören"] = {
103446,
},
["Player Summon Supply Crate"] = {
103447,
},
["Generic Quest Invisibility Detection 21"] = {
103458,
},
["Verjadung"] = {
103475,
104147,
104563,
134216,
},
["Jadestatue untersuchen"] = {
103487,
},
["Resonierender Kristall"] = {
103494,
103545,
103640,
},
["Leere der Apokalypse"] = {
103521,
103571,
103627,
103946,
104002,
105336,
109187,
110780,
},
["Leerendiffusion"] = {
103527,
104031,
106836,
245584,
245585,
249078,
249079,
254615,
254616,
},
["Zielauswahl"] = {
103528,
},
["Shadowcloak Aggro Check, Stealth"] = {
103530,
105469,
},
["The Debriefing 02: Southeastern Credit"] = {
103531,
},
["The Debriefing 02: Southwestern Credit"] = {
103532,
},
["The Debriefing 02: Northern Credit"] = {
103533,
},
["Gefahr"] = {
103534,
250391,
257332,
262032,
280756,
305439,
359761,
},
["Trigger Water Spirit Completion"] = {
103535,
},
["The Debriefing 02: Summon Amber"] = {
103537,
},
["The Debriefing 02: Summon Little Yu"] = {
103539,
},
["The Debriefing 02: Summon Rell"] = {
103540,
},
["Sicher"] = {
103541,
317106,
327341,
327448,
336268,
},
["The Debriefing 02: Summon Master"] = {
103542,
},
["The Debriefing 02: Despawn Summons"] = {
103543,
},
["Dunkelmond-Panzer"] = {
103544,
},
["Dunkelmond-Zeppelin"] = {
103549,
},
["Cleanse Spirit Trigger"] = {
103551,
},
["Admiral Taylor beschwören"] = {
103552,
},
["Cleanse Spirit Target"] = {
103553,
},
["Jadeblitz"] = {
103554,
115986,
116017,
117406,
120869,
126612,
1262334,
},
["Jadeschinden"] = {
103555,
},
["Erstickende Rauchbombe"] = {
103558,
103790,
1266593,
1266595,
},
["Jadeschinden unterbrechen"] = {
103560,
},
["Geringe Klingenbarriere"] = {
103562,
},
["The Debriefing 03: Teleport In"] = {
103563,
},
["The Debriefing 03: Summon Yu Vehicle"] = {
103564,
},
["The Debriefing 03: Summon Sully"] = {
103566,
},
["The Debriefing 03: Summon Amber"] = {
103567,
},
["The Debriefing 03: Summon Rell"] = {
103568,
},
["The Debriefing 03: Summon Master"] = {
103569,
},
["Yus Bericht"] = {
103570,
},
["Test - Fire Nova Aura"] = {
103574,
},
["The Debriefing 03: Sign Credit"] = {
103575,
},
["Torso Kill Credit"] = {
103576,
},
["Burning Puddle"] = {
103577,
},
["Purifying Light Grow"] = {
103579,
},
["The Debriefing 03: Despawn Summons"] = {
103580,
},
["Arm Kill Credit"] = {
103581,
},
["Purifying Light Summon 1"] = {
103584,
},
["Purifying Light Summon 2"] = {
103585,
},
["Purifying Light Summon 3"] = {
103586,
},
["Seepony"] = {
103588,
},
["Frozen Servitor Spawn Missle 2"] = {
103589,
},
["Frozen Servitor Spawn Missle 3"] = {
103590,
},
["Karasshi den Draufgänger beschwören"] = {
103592,
105882,
105899,
113087,
},
["Shoulder Kill Credit"] = {
103593,
},
["Frozen Servitor Spawn Visual"] = {
103595,
},
["Head Kill Credit"] = {
103596,
},
["Purifying Light Targeting"] = {
103600,
},
["Geschlossen!"] = {
103602,
},
["Taylor bezaubern"] = {
103605,
},
["The Debriefing 04: Teleport In"] = {
103608,
},
["The Debriefing 04: Summon Amber Vehicle"] = {
103609,
},
["Summon Scroll Completion Controller"] = {
103610,
},
["The Debriefing 04: Summon Master"] = {
103611,
},
["The Debriefing 04: Despawn Summons"] = {
103615,
},
["Ambers Bericht"] = {
103616,
103823,
103824,
},
["Blood Spurts Periodic"] = {
103617,
},
["Blood Spurt Eyes Visual"] = {
103618,
},
["The Debriefing 04: Summon Sniper Rifle"] = {
103619,
},
["The Debriefing 04: Sniper Rifle Teleport"] = {
103620,
},
["The Debriefing 04: Summon Sully"] = {
103623,
},
["Tiefe Verderbnis"] = {
103628,
105171,
105173,
107975,
107976,
107977,
108220,
109389,
109390,
116319,
117739,
217942,
1256276,
1256278,
},
["The Debriefing 04: Summon Hozen Guard, Idle"] = {
103629,
},
["Abgerichtetes Reitnozeros beschwören"] = {
103633,
},
["Fusionierende Dämpfe"] = {
103635,
103968,
105904,
108233,
108235,
},
["Resonierenden Kristall beschwören"] = {
103639,
},
["Glibberspritzer"] = {
103644,
152423,
152693,
152694,
250684,
327459,
},
["Läuternde Druckwelle"] = {
103648,
103651,
295337,
295338,
295352,
295354,
295357,
295358,
295364,
295366,
299345,
299347,
303765,
323072,
323195,
334053,
389443,
454605,
1247922,
},
["Traumrauch"] = {
103652,
},
["Geläutert"] = {
103653,
103654,
117235,
122840,
142654,
143523,
144452,
146022,
229279,
310362,
412101,
1216088,
1301963,
},
["Summon Lotus Completion Controller"] = {
103659,
},
["Magiestoß"] = {
103669,
109888,
143431,
145563,
},
["[DND] Release Spirit"] = {
103672,
},
["Knockback Self 50 Vertical"] = {
103673,
},
["Welle der Tugend"] = {
103676,
103677,
103678,
103680,
103681,
103683,
103684,
},
["The Debriefing 01: Force Summon Foe"] = {
103685,
},
["Vision Spirit"] = {
103691,
},
["[DND] Wailing Ancestor Transform"] = {
103694,
},
["Meisterhafter Stoß"] = {
103695,
},
["Zwillingsschlag"] = {
103696,
271455,
},
["Jadehexe beschwören"] = {
103701,
},
["The Debriefing 01: Summon Leader"] = {
103702,
},
["The Debriefing 01: Force Summon Leader"] = {
103703,
},
["Blut des Go'rath"] = {
103704,
103932,
109352,
109361,
109365,
},
["[DND] Soul Visual TEMP"] = {
103708,
},
["Shadowbat Cosmetic"] = {
103714,
103756,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Asira Drake Force Asira to Dismount"] = {
103719,
},
["Asira Dismount"] = {
103720,
},
["Pandaren Cub Tree Climb"] = {
103721,
},
["The Debriefing 02: Rell Credit"] = {
103722,
},
["Cosmetic - Hydra Sleep"] = {
103723,
},
["Dunkelmond-Feuerwerk"] = {
103740,
},
["Leeren Zerstörer treten"] = {
103745,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit (Death Cancels)"] = {
103749,
},
["The Debriefing 03: Little Statue Aura"] = {
103752,
},
["The Debriefing 03: Big Statue Aura"] = {
103753,
},
["Zwielichtepiphanie"] = {
103754,
103755,
},
["Einhüllendes Zwielicht"] = {
103762,
},
["Displacement Removal"] = {
103764,
},
["Verderbendes Zwielicht"] = {
103767,
103769,
},
["Corrupting Twilight Targeting"] = {
103768,
},
["Corrupting Twilight Summon 1"] = {
103770,
},
["Corrupting Twilight Summon 2"] = {
103771,
},
["Corrupting Twilight Summon 3"] = {
103772,
},
["Corrupting Twilight Grow"] = {
103773,
},
["Zwielicht"] = {
103774,
103775,
},
["Welle des Zwielichts"] = {
103778,
103780,
103781,
103782,
103783,
103784,
},
["Generic Quest Invisibility Detection 29"] = {
103786,
},
["Control GUID Script Cast Dest (Use Override Points)"] = {
103789,
},
["Shadowcloak Aggro Check, Base"] = {
103793,
},
["The Debriefing 04: Hozen Guard Check"] = {
103794,
},
["The Debriefing 04: Spacer Aura 01"] = {
103811,
},
["The Debriefing 04: Spacer Aura 02"] = {
103812,
},
["Aufsteigendes Feuer"] = {
103813,
103817,
},
["The Debriefing 04: Spacer Aura 03"] = {
103814,
},
["The Debriefing 04: Spacer Aura 04"] = {
103815,
},
["The Debriefing 04: Spacer Aura 05"] = {
103816,
},
["Totem des aufsteigenden Feuers"] = {
103819,
108374,
},
["The Debriefing 04: Force Switch to Seat 1"] = {
103820,
},
["Irdener Vortex"] = {
103821,
104512,
109615,
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["Doppelt hält besser"] = {
103827,
1252882,
},
["Kriegstreiber"] = {
103828,
213427,
237744,
356353,
356356,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 5"] = {
103839,
},
["Auf Sully schießen"] = {
103841,
},
["The Debriefing 04: Sully's Unit Frame"] = {
103843,
},
["The Jade Witch update"] = {
103845,
},
["Rasend"] = {
103846,
251392,
288015,
461978,
1298948,
},
["Große mysteriöse Essenz"] = {
103847,
},
["Geringe mysteriöse Essenz"] = {
103848,
},
["The Debriefing 04: Summon 30 Second Timer"] = {
103849,
},
["Ätherischen Splitter erschaffen"] = {
103850,
},
["The Debriefing 04: Force Hozen Guard Check"] = {
103852,
},
["The Debriefing 04: Summon Hozen Guard, Wander"] = {
103854,
},
["Jadewurf"] = {
103855,
},
["The Debriefing 04: Summon Hozen Guard, Patrol"] = {
103856,
},
["The Debriefing 04: Hozen Guard Check Backup"] = {
103858,
},
["Jadenova"] = {
103859,
},
["The Debriefing 04: Spacer Aura 06"] = {
103865,
},
["The Debriefing 04: Summon Barrel"] = {
103867,
},
["Zum Schwarzen Drachenschrein teleportieren"] = {
103868,
},
["The Debriefing 04: Summon 35 Second Timer"] = {
103871,
},
["Fessel aufschließen"] = {
103878,
103879,
103880,
},
["Zin'Jun beschwören"] = {
103883,
},
["Stab von Pei-Zhi mit Macht erfüllen"] = {
103884,
},
["Stab von Pei-Zhi"] = {
103885,
},
["Ruhe in Frieden"] = {
103897,
},
["The Debriefing 04: Copy Damage Aura"] = {
103898,
},
["The Debriefing 04: Body Aura"] = {
103899,
},
["Ping Zin'Jun 01"] = {
103900,
},
["Ping Zin'Jun 02"] = {
103901,
},
["Ping Zin'Jun 03"] = {
103902,
},
["Ping Zin'Jun 04"] = {
103903,
},
["Strom des Frosts"] = {
103904,
103962,
104050,
104055,
104058,
},
["The Debriefing 04: Summon Hellscream's Vanguard"] = {
103906,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 6"] = {
103907,
},
["Jadehexenkatze beschwören"] = {
103910,
},
["Ping Zin'Jun 05"] = {
103912,
},
["Furcht hervorrufen"] = {
103913,
245231,
},
["Kämpft!"] = {
103920,
},
["Kill Icy Tomb"] = {
103921,
},
["Kampfdauer"] = {
103925,
},
["Festdauer"] = {
103929,
},
["Hoch die Tassen!"] = {
103930,
435560,
435566,
435567,
439517,
452705,
},
["Feiern!"] = {
103931,
444674,
444676,
},
["Wasser der Ewigkeit"] = {
103952,
103954,
},
["Heilendes Wasser"] = {
103956,
405097,
},
["Teufelsklinge"] = {
103966,
183016,
183019,
183210,
183226,
183370,
183641,
183643,
187015,
203557,
204497,
213241,
213243,
232893,
233710,
236167,
240945,
241197,
290286,
290287,
290288,
472802,
1225127,
1225130,
},
["Blut gewähren"] = {
103969,
},
["Teufelsbrand"] = {
103972,
184256,
197748,
217521,
217526,
217530,
218360,
222141,
224688,
231848,
239180,
239642,
241262,
243255,
248500,
248501,
248502,
251993,
},
["Interrupt Ritual Completion"] = {
103975,
},
["Schädelherdplatte"] = {
103977,
103997,
},
["[DND] Spirit Catcher Visual"] = {
103979,
},
["Der wilde Tiger"] = {
103985,
},
["Ox Cart Guardian Aura"] = {
103986,
},
["Abyssische Flammen"] = {
103992,
245208,
},
["The Debriefing 02: Summon Tiger"] = {
103994,
},
["The Debriefing 02: Force Summon Tiger"] = {
103995,
},
["Summon Ox"] = {
103999,
},
["Summon Ox Cart"] = {
104000,
},
["Ox Follow Trigger"] = {
104003,
},
["Ox Despawn Trigger"] = {
104004,
},
["Lichtkegel"] = {
104005,
154114,
154134,
154217,
},
["Stoßen"] = {
104008,
},
["Break Gong Credit"] = {
104012,
},
["Emote Stun"] = {
104015,
},
["Valid Target"] = {
104016,
},
["The Debriefing 02: Summon Raccoon"] = {
104021,
},
["Water Splash Credit"] = {
104023,
},
["Interrupt the Ritual - Summon Pei-Zhi"] = {
104030,
},
["Interrupt the Ritual - Summon Shan Jitong"] = {
104032,
},
["Portal Beam: Green, Connector"] = {
104034,
},
["Portal Beam: Green, Self"] = {
104038,
},
["Mondlaterne"] = {
104047,
},
["Festliche Lampe"] = {
104049,
},
["Target Picker"] = {
104052,
},
["The Debriefing 02: Summon Ambushing Hozen"] = {
104053,
},
["The Debriefing 02: Force Summon Hozen"] = {
104054,
},
["Generic Dummy"] = {
104080,
},
["See Quest Invis 6 (Targeted)"] = {
104087,
},
["Entfesselter stab von Pei-Zhi"] = {
104105,
},
["The Debriefing 03: Summon Socks"] = {
104114,
},
["Feuergeist freilassen"] = {
104115,
},
["Forcecast - Unleashed Staff of Pei-Zhi"] = {
104116,
},
["The Debriefing 03: Summon Widow"] = {
104119,
},
["Monkey Wisdom Text"] = {
104126,
},
["Monkey Wisdom"] = {
104127,
},
["See Quest Invis 2 (Targeted)"] = {
104132,
},
["[DND] Shan Jitong's Ritual Magic"] = {
104149,
},
["The Mission: Forcecast Summon Cannon Bunny"] = {
104157,
},
["[DND] Ritual Magic Beam"] = {
104158,
},
["[DND] Ritual of Spiritbinding Bolt PZ"] = {
104173,
},
["[DND] Ritual of Spiritbinding Bolt Golem"] = {
104175,
},
["[DND] Trigger Ritual Bolt"] = {
104183,
},
["Berauschender Biss"] = {
104195,
},
["REMOVE Quest Invis 3 (Targeted)"] = {
104196,
},
["Dämonenansturm"] = {
104205,
},
["Unit Frame Test"] = {
104212,
},
["Lunarer Schuss"] = {
104214,
104313,
104688,
423924,
},
["Giftprobe liefern"] = {
104215,
},
["Kiryns Ho-zen-Gift"] = {
104236,
},
["Goldkarpfenbrühe"] = {
104237,
},
["Kiryns Gift werfen"] = {
104238,
},
["[DND] Shan Escape"] = {
104241,
},
["Sobering Herb Effect"] = {
104244,
},
["Fischküchlein"] = {
104297,
},
["Gegrilltes Tigersteak"] = {
104298,
},
["Blütenfischfilet"] = {
104299,
},
["Rippchen mit schwarzem Pfeffer und Garnelen"] = {
104300,
},
["Gebratene Karotten"] = {
104301,
},
["Pfannengericht nach Vier-Winde-Art"] = {
104302,
},
["Küstennebelreisnudeln"] = {
104303,
},
["Verwirbelte Nebelsuppe"] = {
104304,
},
["Geschmorte Schildkröte"] = {
104305,
},
["Fischeintopf nach Moguart"] = {
104306,
},
["Garnelenklößchen"] = {
104307,
},
["Feuergeisterlachs"] = {
104308,
},
["Gedämpfte Krabbe à la Surprise"] = {
104309,
},
["Wildgeflügelbraten"] = {
104310,
},
["Zwillingsfischplatte"] = {
104311,
},
["Chun-Tian-Frühlingsrollen"] = {
104312,
},
["Schreckenspirscher rufen"] = {
104316,
193331,
193332,
196273,
196274,
196281,
334727,
364750,
364751,
464874,
464880,
464881,
474397,
474398,
474399,
},
["Wildwichtel"] = {
104317,
215817,
215818,
215819,
279910,
296553,
464894,
1250204,
},
["Psychischer Entzug"] = {
104322,
104323,
207175,
207412,
},
["Verängstigte Winde"] = {
104332,
},
["Frightened Winds Aura"] = {
104333,
},
["+9 alle Werte"] = {
104335,
},
["Rikos Bericht"] = {
104342,
104344,
},
["Kiryns Bericht"] = {
104343,
},
["Shokias Bericht"] = {
104345,
104474,
104475,
},
["Schattenblick"] = {
104347,
109391,
456938,
1216093,
},
["Scouting Report 01: Summon Gorrok Vehicle"] = {
104348,
},
["Scouting Report 01: Summon Riko"] = {
104350,
},
["Scouting Report 01: Summon Shokia"] = {
104351,
},
["Scouting Report 01: Summon Kiryn"] = {
104353,
},
["Scouting Report 01: Teleport In"] = {
104354,
},
["Scouting Report 01: Summon Master"] = {
104355,
},
["Scouting Report 01: Despawn Summons"] = {
104357,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 1)"] = {
104361,
},
["Acid Rain Initialize"] = {
104362,
},
["Summon Vehicle"] = {
104364,
154609,
283563,
},
["Scouting Report 02: Summon Kiryn Vehicle"] = {
104365,
},
["Kalki beschwören"] = {
104366,
},
["Scouting Report 02: Summon Riko"] = {
104367,
},
["Scouting Report 02: Summon Shokia"] = {
104368,
},
["Scouting Report 02: Teleport In"] = {
104369,
},
["Scouting Report 02: Summon Master"] = {
104370,
},
["Scouting Report 02: Despawn Summons"] = {
104371,
},
["Schwarzes Blut von Go'rath"] = {
104377,
104378,
},
["Aura des Feuerbrandes"] = {
104379,
104387,
357289,
357290,
357291,
},
["Zenmeister der Kochkunst"] = {
104382,
125322,
},
["Erhebliches Ausweichen"] = {
104385,
},
["Erstklassige Intelligenz"] = {
104389,
},
["Erstklassige Rüstung"] = {
104392,
},
["Dunkellanze"] = {
104394,
},
["Glorreiche Werte"] = {
104395,
},
["Erhebender Luftzug"] = {
104396,
109064,
},
["Scouting Report 03: Summon Riko Vehicle"] = {
104399,
},
["Schattenwand"] = {
104400,
200181,
241598,
241937,
},
["Überragender kritischer Trefferwert"] = {
104404,
},
["Große Präzision"] = {
104408,
},
["Scouting Report 03: Summon Shokia"] = {
104410,
},
["Acid Rain Ejection Spell"] = {
104411,
},
["Scouting Report 03: Summon Kiryn"] = {
104412,
},
["Scouting Report 03: Teleport In"] = {
104413,
},
["Pandarenpfoten"] = {
104414,
},
["Scouting Report 03: Summon Master"] = {
104415,
},
["Überragendes Tempo"] = {
104417,
},
["Scouting Report 03: Despawn Summons"] = {
104418,
},
["Erstklassige Stärke"] = {
104419,
},
["Überragende Meisterschaft"] = {
104420,
},
["Ausnüchterndes Spritzen"] = {
104422,
},
["Windweise"] = {
104423,
104425,
104509,
104510,
125373,
126014,
},
["Jadegeist"] = {
104427,
104993,
},
["Elemental Force (DND)"] = {
104428,
},
["Elementarkraft"] = {
104430,
116616,
154457,
154458,
},
["Acid Rain INVOLUNTARY Ejection Spell"] = {
104431,
},
["Tanzender Stahl"] = {
104434,
118334,
118335,
120032,
272026,
408975,
408976,
},
["Koloss"] = {
104440,
116631,
},
["Flowing Water (DND)"] = {
104441,
},
["Flussgesang"] = {
104442,
116660,
},
["Scouting Report 03: Summon Jinyu"] = {
104443,
},
["Scouting Report 03: Summon Scout"] = {
104444,
},
["Scouting Report 03: Force Summon Jinyu"] = {
104446,
},
["Scouting Report 03: Force Summon Scout"] = {
104447,
},
["Ji Feuerpfote beschwören"] = {
104450,
105306,
117973,
},
["Scouting Report 04: Summon Shokia Vehicle"] = {
104462,
},
["Stern werfen"] = {
104463,
},
["Throwing Star Impact"] = {
104464,
},
["Fel Entrance"] = {
104468,
},
["Scouting Report 04: Despawn Summons"] = {
104469,
},
["Exploded Fish"] = {
104470,
},
["Scouting Report 04: Sniper Rifle Teleport"] = {
104471,
},
["Scouting Report 04: Summon Kiryn"] = {
104472,
},
["Geschichte anhalten"] = {
104473,
},
["Scouting Report 04: Force Switch to Seat 1"] = {
104476,
},
["Scouting Report 04: Force Switch to Seat 2"] = {
104477,
},
["Entschlüsselungsring aufladen"] = {
104480,
},
["Scouting Report 04: Teleport In"] = {
104481,
},
["Scouting Report 04: Summon Jinyu Guard, Idle"] = {
104484,
},
["Scouting Report 04: Summon Jinyu Guard, Patrol"] = {
104485,
},
["Scouting Report 04: Summon Jinyu Guard, Wander"] = {
104486,
},
["Trigger Ji Air Plateau Departure"] = {
104489,
},
["Forcecast Trigger Ji Air Plateau Departure"] = {
104490,
},
["Jeremy's Dummy Aura"] = {
104494,
},
["Alkoholreiches Wasser"] = {
104495,
},
["Scouting Report 04: Summon Riko"] = {
104505,
},
["Erfrischendes Wasser"] = {
104513,
367177,
},
["Dunkelmond-Pony"] = {
104515,
},
["Sickerndes Licht"] = {
104516,
104528,
},
["Widder aus Khaz Modan"] = {
104517,
},
["Reverse Cast Rope Beam"] = {
104526,
},
["Giftblüte"] = {
104527,
},
["Death Blossom 01"] = {
104529,
},
["Death Blossom 02"] = {
104530,
},
["Death Blossom 03"] = {
104531,
},
["Death Blossom 04"] = {
104532,
},
["Death Blossom 05"] = {
104533,
},
["Death Blossom 06"] = {
104535,
},
["Death Blossom 07"] = {
104536,
},
["Death Blossom 08"] = {
104538,
},
["Lavabeschuss"] = {
104540,
104545,
173480,
173482,
173484,
173489,
176356,
176357,
176358,
176369,
469713,
469716,
},
["Death Blossom Impact"] = {
104541,
},
["Betrunkenen Hirsch abgeben"] = {
104542,
},
["Fokussierter Zorn"] = {
104543,
1266296,
},
["Initialisieren"] = {
104555,
143694,
196755,
217137,
218127,
},
["Ping Bird"] = {
104560,
},
["Windsong (DND)"] = {
104561,
104562,
},
["Give Player Singed Cipher"] = {
104569,
},
["Cosmetic - Skipping Aura"] = {
104570,
},
["Aysa beschwören"] = {
104571,
106636,
114728,
115332,
115334,
115493,
117497,
118499,
120344,
126059,
},
["Play Movie - Deathwing 3"] = {
104574,
},
["Boss Emote - Jes-Tereth 01"] = {
104575,
},
["Boss Emote - Jes-Tereth 02"] = {
104576,
},
["Boss Emote - Varian 01"] = {
104577,
},
["Boss Emote - Varian 02"] = {
104578,
},
["Boss Emote - Varian 03"] = {
104579,
},
["Boss Emote - Varian 04"] = {
104580,
},
["Entschlüsselung"] = {
104581,
},
["Boss Emote - Varian 05"] = {
104582,
},
["Boss Emote - Jes-Tereth 03"] = {
104583,
},
["Boss Emote - Taylor 01"] = {
104584,
},
["Boss Emote - Taylor 02"] = {
104585,
},
["Boss Emote - Taylor 03"] = {
104587,
},
["Boss Emote - Taylor 04"] = {
104588,
},
["Boss Emote - Taylor 05"] = {
104592,
},
["Forcecast Summon Aysa, Wind Chamber"] = {
104593,
},
["Ruf des Geistweisen"] = {
104596,
},
["Sentinel Eloria Credit"] = {
104609,
},
["Lumian Starwhisper Credit"] = {
104610,
},
["Nayeth Frostmoon Credit"] = {
104611,
},
["Trigger Aysa Wind Chamber Middle"] = {
104612,
},
["Finelar Mistwalker Credit"] = {
104613,
},
["Forcecast Trigger Aysa Wind Chamber Middle"] = {
104614,
},
["Trigger Aysa Wind Chamber Rear"] = {
104615,
},
["Forcecast Trigger Aysa Wind Chamber Rear"] = {
104616,
},
["Glückliches Tierchen"] = {
104619,
},
["Roll Control"] = {
104621,
105036,
105740,
105773,
105777,
},
["Create Merchant's Petition"] = {
104629,
},
["Petition des Händlers einsammeln"] = {
104644,
},
["Widow Greenpaw Death Sequence"] = {
104656,
},
["[DND] Absorb Wayward Ancestor Trigger"] = {
104659,
},
["Nachtwind beschwören"] = {
104670,
},
["Dreadlord Debilitator Cosmetic"] = {
104672,
},
["Scouting Report 02: Summon Harmless Raccoon"] = {
104676,
},
["Schwächendes Schinden"] = {
104678,
},
["Scouting Report 02: Force Summon Alliance Soldier"] = {
104679,
},
["Scouting Report 02: Force Summon Raccoon"] = {
104680,
},
["Jade Reversal"] = {
104681,
},
["Noch eine Runde"] = {
104685,
},
["[DND] Wayward Ancestor Transform/Visual"] = {
104689,
},
["Scouting Report 03: Kiryn Transform"] = {
104696,
},
["Mahlstromzerschmettern"] = {
104698,
},
["Shin Kill Credit"] = {
104701,
},
["[DND] Back to Nature"] = {
104702,
},
["Jinyunetz"] = {
104716,
107355,
},
["Scouting Report 03: Summon Soldier"] = {
104719,
},
["Soldatenhelm"] = {
104720,
},
["Scouting Report 04: Summon Soldier"] = {
104721,
},
["Scouting Report 04: Summon Master"] = {
104722,
},
["An Windfur Companion (Initial Summon)"] = {
104723,
},
["Hawk Wing Fire Effect"] = {
104724,
107476,
107477,
117638,
},
["Assassinenausrüstung"] = {
104726,
106283,
136033,
},
["Scouting Report 04: Summon Barrel"] = {
104728,
},
["Friedliche Geisterbestie beschwören"] = {
104732,
},
["Aysa Wind Chamber Guardian Aura"] = {
104734,
},
["Kräuterduft"] = {
104735,
},
["Tobende Geisterbestie beschwören"] = {
104736,
},
["Geisterflasche werfen"] = {
104737,
},
["Spirit Bottle Summon"] = {
104740,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 3"] = {
104741,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 4"] = {
104744,
},
["Dämonische Sicht"] = {
104746,
186631,
},
["Maulwurfmaschine abtauchen lassen"] = {
104747,
},
["Forcecast to Master for Aysa See Invis"] = {
104748,
},
["Captain Rufus Hardwick Credit"] = {
104755,
},
["Seelensplitter"] = {
104756,
104759,
123171,
138556,
224369,
224370,
224372,
245402,
246985,
247054,
281592,
295443,
310681,
357275,
},
["Zum Smaragddrachenschrein teleportieren"] = {
104761,
247889,
},
["Phase Shift: Dragon Fight + Normal"] = {
104762,
},
["The Debriefing 04: Arrow"] = {
104766,
},
["Arcurion Spawn Visual"] = {
104767,
},
["Scouting Report 04: Knock Out Soldier"] = {
104769,
},
["Jian beschwören"] = {
104770,
},
["Collar State"] = {
104771,
},
["Erbarmungslose Entschlossenheit"] = {
104773,
173189,
},
["Self Invis Creature"] = {
104775,
},
["Summon Shadow Bunny"] = {
104782,
104866,
104867,
},
["Varo'thens magische Klinge"] = {
104815,
104816,
104817,
104818,
104819,
},
["Eingebohrte Klinge"] = {
104820,
104823,
109542,
},
["Magiestoß-Lichtbogen"] = {
104822,
105523,
105524,
},
["Ausnüchterndes Feuer"] = {
104838,
},
["Überladenes Feuerwerk"] = {
104855,
},
["[DND] Polymorph Impact Only Visual"] = {
104857,
},
["Boss Emote - Alison Devay 01"] = {
104881,
},
["Shangos Furor"] = {
104888,
},
["Schwarzes Blut des Shu'ma"] = {
104894,
110746,
},
["Übles Gebräu"] = {
104895,
},
["Schattenhaftes Blut des Shu'ma"] = {
104896,
110748,
},
["Purpurnes Blut des Shu'ma"] = {
104897,
110750,
},
["Ätzendes Blut des Shu'ma"] = {
104898,
110743,
},
["Captain Ardan Blastbarrel Credit"] = {
104899,
},
["Kobaltblut des Shu'ma"] = {
104900,
105027,
110747,
},
["Glühendes Blut des Shu'ma"] = {
104901,
108221,
110753,
},
["Explosives Starkbier"] = {
104909,
},
["Blastbarrel Crew Primer"] = {
104910,
},
["Verärgerter Hobgoblin"] = {
104917,
104918,
},
["Pandarenfestmahl"] = {
104924,
104958,
105190,
},
["Verderbende Berührung"] = {
104939,
108101,
203150,
203180,
245746,
245748,
254602,
254604,
},
["First Mate Williams Credit"] = {
104941,
},
["Meditieren"] = {
104946,
104973,
107200,
118697,
119098,
121801,
124416,
125163,
130088,
141923,
204637,
206184,
253768,
253810,
260165,
290724,
309369,
320718,
320728,
320961,
326044,
342964,
342966,
378446,
},
["Meditate - Stun and Invis"] = {
104947,
104974,
114269,
},
["Schnarch..."] = {
104951,
104984,
},
["Dragon Soul Paratrooper Kit"] = {
104953,
105008,
},
["Teuflischer Entzug"] = {
104961,
},
["Rotes Pandalasso"] = {
104962,
},
["Roter Panda gefangen"] = {
104971,
},
["Tentakel beschwören"] = {
104972,
209464,
244770,
245038,
},
["Use Standing"] = {
104975,
114246,
123475,
},
["Drunk Red Panda Credit"] = {
104976,
},
["Kerze beschwören"] = {
104979,
114248,
291342,
},
["Sitzen"] = {
104980,
265579,
268930,
268934,
432644,
457550,
457551,
1282505,
1286438,
},
["Ka Pao beschwören"] = {
104985,
105094,
105667,
105838,
114561,
},
["Summon Mogu Attacker"] = {
104986,
},
["Summon Mogu Attacker Force Cast"] = {
104987,
},
["Wasser im Gesicht"] = {
104988,
105142,
105604,
105719,
},
["Aufwachen"] = {
104992,
105608,
154767,
203829,
210000,
257330,
262040,
292113,
292580,
348916,
},
["Gabe von Sargeras"] = {
104998,
105009,
180106,
233458,
233459,
233460,
233461,
233462,
233463,
233464,
233465,
233466,
233467,
233468,
233469,
},
["Schleim beschwören"] = {
104999,
313024,
336359,
373063,
383069,
384834,
437994,
438000,
},
["Elementar beschwören"] = {
105000,
135279,
158365,
222149,
231053,
231670,
267496,
267535,
287517,
346132,
346134,
347796,
347797,
354554,
354555,
364507,
370332,
455814,
},
["Spawning Controller"] = {
105003,
105535,
105537,
},
["Teufelskristall zerschmettern"] = {
105004,
},
["Lodernder Komet"] = {
105007,
},
["Speak to Shen-zin Su Credit"] = {
105010,
},
["[DND] Cancel Shapeshift and Mounts"] = {
105011,
},
["50% erhöhte Skalierung"] = {
105014,
},
["Die Brücke von der Erde zum Himmel"] = {
105015,
},
["Summon Pei-Zhi Actor (To Bridge Earth and Sky)"] = {
105016,
},
["Summon Apprentice Ji Alerage Companion"] = {
105017,
},
["Fel Crystal Arc"] = {
105018,
},
["Force Cast - To Bridge Earth and Sky Intro"] = {
105019,
},
["See Quest Invis 2 (demon creator)"] = {
105029,
},
["Phase Transition (Fist)"] = {
105032,
},
["Sengendes Blut"] = {
105033,
108218,
},
["[ph] Undead"] = {
105037,
},
["Netherriss"] = {
105041,
140138,
140258,
186953,
189891,
194232,
194235,
194668,
198724,
198726,
198727,
199457,
200304,
219057,
222131,
222153,
232692,
437620,
437839,
437960,
463609,
464259,
1245582,
1245586,
1245591,
1245594,
1245595,
1245596,
1245725,
},
["Fel Crystal Switch Glow"] = {
105046,
},
["Wisdom of the Ages ACCEPT"] = {
105049,
},
["Ping Ka Pao"] = {
105051,
},
["Summon Dust Bunny"] = {
105052,
105650,
194044,
},
["Teufelshund beschwören"] = {
105053,
105054,
148736,
148855,
168023,
170129,
180150,
180213,
224503,
224504,
360610,
},
["Fel Crystal Arc Periodic"] = {
105055,
},
["Ka Pao Smoke Cloud"] = {
105060,
},
["The Mission: Triggered Script"] = {
105062,
124897,
},
["The Mission: Summon Stealth Bomber 1"] = {
105063,
},
["Detect Quest Invis 4 Target"] = {
105064,
},
["Wutentbrannter Hass"] = {
105065,
105067,
105069,
444409,
444410,
444466,
},
["Tan-Chao State"] = {
105071,
},
["Hand von Elune"] = {
105072,
109546,
},
["Fel Crystal Arc Meltdown"] = {
105074,
},
["See Quest Invis 7 (Targeted)"] = {
105076,
},
["Fel Crystal Stalker Destruction"] = {
105079,
},
["Generic Ride Aura Seat 1"] = {
105080,
},
["Köst-Lich"] = {
105086,
},
["Wisdom of the Ages Event Script"] = {
105087,
105660,
},
["Schattenprobe"] = {
105088,
},
["Stun Phase Summon"] = {
105089,
105262,
105664,
114258,
},
["Trigger Spirit of Fire at Temple"] = {
105090,
},
["Feuerbräu"] = {
105091,
},
["Summon Personal Tan-Chao Bunny"] = {
105092,
},
["Teufelsfeuernova"] = {
105093,
189957,
192440,
},
["Player See Incense"] = {
105097,
},
["The Mission: Summon Stealth Seat"] = {
105099,
},
["The Mission: Summon Stealth Bomber 2"] = {
105100,
},
["The Mission: Summon Stealth Bomber 3"] = {
105101,
},
["The Mission: Summon Stealth Bomber 4"] = {
105102,
},
["Incense Smoke"] = {
105104,
},
["Meditation Script SEAT 02"] = {
105111,
105271,
114264,
},
["Meditation Mist"] = {
105112,
105272,
105716,
114266,
},
["Meditation: Power Bar"] = {
105113,
105274,
},
["Entspannen"] = {
105114,
427679,
1298312,
},
["Overseer Moxx Credit"] = {
105116,
},
["Das Tan-Chao öffnen"] = {
105117,
},
["Fel Crystal Stalker Destroyed"] = {
105119,
},
["Tan-Chao Energize"] = {
105120,
},
["Dunkelmond-Junges"] = {
105122,
},
["Zeitschritt"] = {
105123,
105124,
105425,
105426,
},
["Meditation Bar Movement"] = {
105125,
105276,
114424,
},
["Periodic Meditation Check"] = {
105127,
105275,
105672,
114423,
},
["Meditation FAIL"] = {
105128,
105277,
114425,
},
["Inferno!"] = {
105141,
335528,
335532,
335538,
335544,
},
["Spiegel der wahren Sicht"] = {
105147,
},
["Smaragdgrüne Nebel"] = {
105148,
209251,
},
["Ka Pao Strike"] = {
105153,
},
["Night Elf Spy Revealed"] = {
105159,
},
["Player Summon Critters"] = {
105164,
},
["To Bridge Earth and Sky: General Trigger to Tan-Chao"] = {
105165,
},
["Quest Win"] = {
105167,
105317,
105669,
},
["Tan-Chao Flash"] = {
105168,
},
["Uncovered Spy Threat"] = {
105169,
},
["Force Cast Summon Spy"] = {
105170,
},
["[DND] Spooky Vehicle Root"] = {
105172,
},
["Summon Butterfly 01"] = {
105175,
},
["Summon Butterfly 02"] = {
105176,
},
["Summon Butterfly 03"] = {
105178,
},
["Smash Wood"] = {
105179,
},
["Mirror of Truesight - Innocent"] = {
105180,
},
["Mirror of Truesight - Guilty"] = {
105181,
},
["Tan-Chao State Final"] = {
105182,
},
["Summon Squirrel 01"] = {
105183,
},
["Summon Squirrel 02"] = {
105184,
},
["Summon Rabbit 01"] = {
105186,
},
["Summon Rabbit 02"] = {
105187,
},
["Tan-Chao Flash Final"] = {
105188,
},
["Fel Crystal Connector Cosmetic"] = {
105192,
},
["Großes Pandarenfestmahl"] = {
105193,
105194,
},
["Connector Dead"] = {
105201,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Summon Butterfly 04"] = {
105203,
},
["Tropfen"] = {
105204,
127291,
191087,
},
["Zenmeister der Alchemie"] = {
105208,
},
["Ultraxion Cosmetic"] = {
105211,
109414,
},
["Zeit verlangsamen"] = {
105214,
},
["Abyssischer Flammenwerfer"] = {
105218,
},
["Nachtelfspion beschwören"] = {
105220,
},
["Hoch die Tassen"] = {
105222,
},
["Rückstände"] = {
105223,
120938,
122055,
145786,
145790,
248821,
295517,
323551,
323573,
328832,
},
["Night Elf Landing Boat Fire"] = {
105227,
},
["Grüner Ballon"] = {
105228,
},
["Gelber Ballon"] = {
105229,
},
["Migräne"] = {
105234,
},
["Impending Headache"] = {
105235,
},
["To Bridge Earth and Sky: Clear My Mogu Summons"] = {
105236,
},
["To Bridge Earth and Sky: Force Cast Clear Summons"] = {
105237,
},
["Unsterbliche Flamme"] = {
105238,
1243320,
},
["Demon Portal Implosion"] = {
105239,
},
["Blut absorbieren"] = {
105241,
105244,
279036,
},
["One Hand Clapping Initialize"] = {
105242,
},
["Feuerwall beschwören"] = {
105243,
},
["Totem of Seafaring Primer"] = {
105245,
},
["Totem der Navigation aufheben"] = {
105246,
},
["Summon Fel Firewall Cosmetic PH"] = {
105247,
},
["Absorbiertes Blut"] = {
105248,
},
["Summon Fel Firewall Cosmetic Pulse PH"] = {
105250,
},
["To Bridge Earth and Sky: Summon Shan Jitong Actor Outro"] = {
105251,
},
["To Bridge Earth and Sky: Summon Pei-Zhi Actor Outro"] = {
105252,
},
["The Mission: Horde Cannon"] = {
105253,
105257,
105258,
},
["Eisorkan"] = {
105256,
213083,
213085,
213130,
213131,
214191,
230330,
},
["Wässrige Durchtränkung"] = {
105259,
110317,
113836,
},
["Shadow Hunter Urko'jin Credit"] = {
105264,
},
["Eiswelle"] = {
105265,
105314,
111854,
120036,
120037,
},
["[DND] Shan Jitong Transform"] = {
105283,
},
["Gebrochenes Eis"] = {
105289,
396667,
408763,
},
["Häuptlingsstoß"] = {
105291,
},
["Captain Cartheron Credit"] = {
105292,
},
["Rübe katapultieren"] = {
105296,
105511,
105513,
},
["Wassermelone katapultieren"] = {
105301,
105519,
},
["Ho-zenexplosion"] = {
105310,
},
["Kristalline Verbindung"] = {
105311,
105482,
},
["Kristalline Überladung"] = {
105312,
1233917,
},
["The Mission: Summon Crash Seat"] = {
105319,
},
["[DND] Cancel Action Bars on Quest Complete"] = {
105326,
},
["Summon Questgiver Bunny"] = {
105330,
},
["Summon Master Shang Xi"] = {
105333,
106623,
126040,
},
["Portal Pull"] = {
105339,
105386,
105531,
},
["Blitzschlagrute"] = {
105342,
},
["Hunting Channel"] = {
105353,
},
["Viehhüterlasso"] = {
105355,
105402,
},
["Stag Count"] = {
105356,
},
["Emote State Stun (VH Priority, Force Ground Tier)"] = {
105358,
},
["Rüstung durchbrechen"] = {
105363,
105385,
198944,
},
["To Bridge Earth and Sky: Summon Shan Jitong Gate Bunny Outro"] = {
105364,
},
["Gate State"] = {
105365,
},
["Trigger Maelstrom Movie"] = {
105366,
105384,
},
["Elektrischer Leiter"] = {
105367,
105369,
105371,
105377,
},
["Orchideenbeschuss"] = {
105368,
},
["Orchideenschlag"] = {
105370,
},
["Schleife"] = {
105374,
452010,
},
["Hunting Lock on Stalker"] = {
105375,
},
["Darkened Horror State"] = {
105378,
},
["Hunting Cosmetic Pulse"] = {
105379,
},
["Forellen sammeln"] = {
105382,
},
["Orchideenläuterung"] = {
105383,
},
["Drache: Spalten"] = {
105387,
},
["Cosmetic - Polution Aura"] = {
105389,
},
["Darkened Terror State"] = {
105390,
},
["Summon Crash Seat"] = {
105393,
},
["Quest - Teleport: Caverns of Time (LFD Compatible)"] = {
105394,
},
["Looping Ground Suck Animkit"] = {
105395,
},
["Drache: Anspringen"] = {
105398,
},
["Hunting Lock on Fixate"] = {
105399,
},
["Drache: Verschlingen"] = {
105400,
},
["Elektrifiziertes Öl"] = {
105406,
},
["Recently Shocked (DND)"] = {
105412,
},
["Crocolisk Puke"] = {
105414,
},
["The Mission: Summon Rell Nightwind"] = {
105415,
},
["Expelled Hozu Transform"] = {
105417,
},
["Feign Death (Drowned)"] = {
105419,
},
["Farbkombination"] = {
105420,
105435,
105436,
105437,
105439,
105440,
105441,
},
["Mannoroth Finale Animkit"] = {
105422,
},
["Richturteile des Weisen"] = {
105424,
105427,
},
["Strip Aura: Staff of Pei-Zhi (Target)"] = {
105428,
},
["Drache: Krallenhieb"] = {
105429,
},
["Dämon: Betäuben"] = {
105430,
},
["Minispinnen!"] = {
105434,
},
["Glühende Hitze"] = {
105445,
417039,
420950,
420968,
427895,
428358,
428359,
452008,
},
["Falle platzieren"] = {
105447,
189038,
197489,
229498,
257903,
302587,
319980,
},
["Murmeltierloch füllen"] = {
105450,
},
["Hyjal Wisp: Boss Emote 1"] = {
105452,
},
["Hyjal Wisp: Boss Emote 2"] = {
105453,
},
["Hyjal Wisp: Boss Emote 3"] = {
105454,
},
["Hyjal Wisp: Boss Emote 4"] = {
105455,
},
["Murmeltier treten"] = {
105456,
},
["Murmeltier verärgern"] = {
105457,
},
["Marmotic Aura"] = {
105459,
},
["Hunting Summon Circle Cosmetic"] = {
105460,
},
["Hunting Summon Circle Spawn"] = {
105462,
},
["Hunting Summon Circle Trigger"] = {
105463,
},
["Lightning Storm Cosmetic"] = {
105466,
},
["Extrascharfen Tofu katapultieren"] = {
105471,
105503,
105504,
},
["Aura Tall - Blue"] = {
105473,
126271,
135610,
},
["Aura Tall - Red"] = {
105474,
126276,
135608,
},
["Aura Tall - Green"] = {
105475,
126267,
135611,
},
["Aura Tall - Yellow"] = {
105476,
132482,
135603,
135997,
},
["Aura Tall - Purple"] = {
105477,
126272,
135609,
151531,
},
["Aura Tall - Black"] = {
105478,
},
["Sengendes Plasma"] = {
105479,
109379,
},
["Feurige Umklammerung"] = {
105490,
},
["Fel Fireball Aggro"] = {
105491,
},
["Cancel Fel Fireball Aggro"] = {
105492,
},
["Leichte Beute"] = {
105493,
},
["Tracked Lock on Player"] = {
105496,
},
["Windpelzschlag"] = {
105497,
},
["Windpelswirbel beschwören"] = {
105498,
},
["Ausnüchterndes Herdfeuer"] = {
105499,
},
["Meditativer Zustand"] = {
105501,
1241136,
},
["Fräulein Fanny beschwören"] = {
105508,
115583,
},
["Attack Me Peroth'arn"] = {
105509,
},
["Lassoed Red Panda"] = {
105512,
},
["Kiste öffnen"] = {
105518,
134337,
200286,
320060,
332582,
332694,
333078,
333287,
333288,
333289,
333290,
336647,
337030,
337310,
340703,
342081,
376661,
1237592,
1263978,
1283823,
1331623,
},
["Verletzten Matrosen retten"] = {
105520,
129340,
},
["Endlose Raserei"] = {
105521,
},
["Neuen Freund katapultieren"] = {
105522,
},
["Teuflisches Tempo"] = {
105526,
},
["Kobaltblut der Alten Götter"] = {
105527,
105850,
},
["Cosmetic - Polution Aura 2"] = {
105529,
},
["Cosmetic Roar"] = {
105533,
},
["Teufelsfeuerballexplosion"] = {
105538,
},
["Manadiffusion"] = {
105539,
108228,
110742,
},
["Teufelsenergie absorbieren"] = {
105543,
},
["Teufelsverfall"] = {
105544,
},
["Teuflische Verwirrung"] = {
105545,
},
["End Exhausted"] = {
105548,
},
["Blasiges Tentakel beschwören"] = {
105549,
},
["Blistering Tentacle Ride Vehicle"] = {
105550,
},
["Blasige Tentakel beschwören"] = {
105551,
},
["Item - Death Knight T13 Blood 2P Bonus"] = {
105552,
},
["Lotussamen abgeben"] = {
105553,
},
["Heldenhafte Willensstärke"] = {
105554,
106108,
106175,
},
["Back to the Pen: Create Jian"] = {
105557,
},
["Back to the Pen: Create Ling"] = {
105558,
},
["Back to the Pen: Create Smelly"] = {
105559,
},
["Meditativer Alchemistenstein"] = {
105574,
136197,
},
["Köstliches Gebräu"] = {
105583,
127894,
167982,
},
["Unverdächtigen Nebel beschwören"] = {
105584,
},
["Item - Death Knight T13 Blood 4P Bonus"] = {
105587,
},
["Mouthwatering Brew - Stun and Invis"] = {
105589,
},
["Lightning Cosmetic"] = {
105592,
109405,
109406,
},
["Betrunken"] = {
105594,
128800,
251260,
251712,
252300,
258256,
258871,
262613,
275612,
409892,
1216714,
1216719,
1216720,
1259494,
},
["Schlafen"] = {
105595,
107022,
113709,
183195,
191526,
204765,
205606,
207221,
224090,
242090,
246043,
248516,
258336,
274807,
284190,
307464,
326726,
326727,
334990,
350407,
350951,
370501,
389599,
421213,
422429,
427150,
427307,
429729,
429859,
451743,
452305,
452928,
462833,
1223892,
1252549,
1269044,
1270353,
1270851,
1279051,
1279052,
},
["Begin Dream Sequence"] = {
105597,
},
["Lehrensucher Cho beschwören"] = {
105598,
120476,
124222,
124377,
},
["Elementiummeteor"] = {
105599,
106242,
},
["Spawning Pool"] = {
105600,
105601,
105603,
},
["Item - Death Knight T13 DPS 2P Bonus"] = {
105609,
},
["Heilig auflösen raus"] = {
105616,
1252820,
},
["Fläschchen des Alchemisten"] = {
105617,
114786,
},
["Fetischschamane"] = {
105633,
105665,
105666,
},
["Reverse Death (Black Vertex)"] = {
105634,
},
["Rückkehr in die Schattem"] = {
105635,
},
["Verderbte Diener"] = {
105636,
105637,
},
["Item - Death Knight T13 DPS 4P Bonus"] = {
105646,
},
["Meister der Runen"] = {
105647,
229684,
},
["Elementiumblitz"] = {
105651,
},
["Elementiummeteor beschwören"] = {
105658,
},
["Psychisches Schlitzen"] = {
105671,
108922,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Elixier der Mantis"] = {
105681,
114755,
},
["Elixier des verrückten Ho-zen"] = {
105682,
114754,
},
["Elixier der Waffentechnik"] = {
105683,
114756,
},
["Elixier der Stromschnellen"] = {
105684,
114759,
},
["Elixier des Friedens"] = {
105685,
114764,
},
["Elixier der Perfektion"] = {
105686,
114762,
},
["Elixier der Spiegel"] = {
105687,
114763,
},
["Elixier des Mönchs"] = {
105688,
114758,
},
["Fläschchen der Frühlingsblüten"] = {
105689,
114769,
116539,
},
["Theramorestandarte"] = {
105690,
},
["Fläschchen der Sommersonne"] = {
105691,
114771,
},
["Fläschchen der Herbstblätter"] = {
105693,
114772,
},
["Fläschchen der Erde"] = {
105694,
114770,
},
["Fläschchen der Winterkälte"] = {
105696,
114773,
},
["Biss des Shed-Ling"] = {
105697,
114765,
},
["Trank der Berge"] = {
105698,
114753,
},
["Großer Trank des Glücks"] = {
105699,
},
["Trank des Fokus"] = {
105701,
114782,
},
["Trank der Jadeschlange"] = {
105702,
114757,
},
["Verjüngung des Alchemisten"] = {
105704,
114751,
},
["Trank der Mogukraft"] = {
105706,
114760,
},
["Dunkelwassertrank"] = {
105707,
114774,
},
["Inspiriert"] = {
105710,
133461,
133928,
134116,
134454,
134885,
135077,
135414,
135435,
192943,
224693,
235727,
256539,
301972,
343503,
353948,
363204,
},
["Presto Warrior"] = {
105711,
},
["Presto Healer"] = {
105712,
},
["Item - Druid T13 Restoration 2P Bonus (Healing Touch and Rejuv)"] = {
105715,
},
["Item - Druid T13 Balance 4P Bonus (Starsurge)"] = {
105717,
},
["Marching Demon React"] = {
105721,
},
["Item - Druid T13 Balance 2P Bonus (Insect Swarm)"] = {
105722,
},
["Elementiumschlag"] = {
105723,
110628,
110632,
},
["Rocket Radio"] = {
105724,
},
["Item - Druid T13 Feral 2P Bonus (Savage Defense and Blood In The Water)"] = {
105725,
},
["Mini Mana Bomb Visual"] = {
105729,
},
["Item - Hunter T13 2P Bonus (Steady Shot and Cobra Shot)"] = {
105732,
},
["Item - Druid T13 Feral 4P Bonus (Might of Ursoc and Stampede)"] = {
105735,
},
["Ursocs Macht"] = {
105737,
},
["Massenregeneration"] = {
105739,
},
["Lebenskraft des Heiligen"] = {
105742,
},
["Item - Paladin T13 Holy 2P Bonus (Avenging Wrath)"] = {
105743,
},
["Item - Paladin T13 Protection 4P Bonus (Divine Guardian)"] = {
105744,
},
["The Onyx Serpent's Shadow"] = {
105745,
},
["Drache rufen"] = {
105748,
105749,
105750,
105916,
},
["Flügel abtrennen"] = {
105759,
},
["Easy Prey Cosmetic"] = {
105760,
},
["Easy Prey Summon"] = {
105761,
},
["Spiritueller Stimulus"] = {
105763,
},
["Item - Shaman T13 Restoration 2P Bonus (Mana Tide)"] = {
105764,
},
["Item - Paladin T13 Retribution 2P Bonus (Judgment)"] = {
105765,
},
["Rechtschaffene Machterfüllung"] = {
105767,
},
["Item - Druid T13 Restoration 4P Bonus (Rejuvenation)"] = {
105770,
},
["Eingefangenen Waldpirscher beschwören"] = {
105772,
107012,
},
["Kraft"] = {
105775,
},
["Zeitsprung"] = {
105776,
105840,
109236,
385384,
404977,
409464,
},
["Despawn Wracking Pain Area"] = {
105778,
},
["Zorn der Vorfahren"] = {
105779,
},
["Item - Shaman T13 Elemental 2P Bonus (Elemental Mastery)"] = {
105780,
},
["Zusammenziehender Nebel"] = {
105781,
105782,
105783,
106234,
},
["Gestohlene Zeit"] = {
105785,
105791,
246834,
247004,
247006,
247007,
248050,
248051,
248466,
377510,
377511,
406543,
},
["Item - Warlock T13 4P Bonus (Soulburn)"] = {
105787,
},
["Item - Mage T13 2P Bonus (Haste)"] = {
105788,
},
["Nebelschrecken beschwören"] = {
105789,
},
["Item - Mage T13 4P Bonus (Arcane Power, Combustion, and Icy Veins)"] = {
105790,
},
["Zeitzone"] = {
105793,
105799,
105802,
105830,
105831,
106761,
106919,
107055,
107057,
108646,
},
["Schriftrolle werfen"] = {
105794,
},
["Ultraxion Gauntlet Initialize"] = {
105795,
},
["Item - Warrior T13 Arms and Fury 2P Bonus (Inner Rage)"] = {
105797,
},
["Item - Paladin T13 Holy 4P Bonus (Holy Radiance)"] = {
105798,
},
["Item - Paladin T13 Protection 2P Bonus (Judgment)"] = {
105800,
},
["Verzögertes Richturteil"] = {
105801,
},
["Schaf aufgreifen"] = {
105804,
},
["Heiliger Rächer"] = {
105809,
},
["Summon Shang 01"] = {
105810,
},
["Summon Shang 02"] = {
105811,
},
["Item - Shaman T13 Elemental 4P Bonus (Elemental Overload)"] = {
105816,
},
["Item - Paladin T13 Retribution 4P Bonus (Zealotry)"] = {
105820,
},
["Zeitriss"] = {
105821,
147812,
147840,
409045,
},
["See Quest Invisibility 10"] = {
105822,
},
["Nozdormus Präsenz"] = {
105823,
106027,
411076,
411079,
},
["Alexstraszas Präsenz"] = {
105825,
106028,
411069,
411071,
412351,
420291,
},
["Temporales Geschenk"] = {
105826,
},
["Item - Priest T13 Healer 2P Bonus (Power Word: Barrier and Divine Hymn)"] = {
105827,
},
["Summon Mostrasz Vehicle"] = {
105829,
},
["Item - Priest T13 Healer 4P Bonus (Holy Word and Power Word: Shield)"] = {
105832,
},
["Überhitzter Kern"] = {
105834,
106264,
},
["Chen and Li Li: Summon Chen"] = {
105835,
},
["Chen and Li Li: Summon Li Li"] = {
105836,
},
["Chen and Li Li: Abandon"] = {
105837,
},
["Degenerativer Biss"] = {
105841,
105842,
},
["Item - Priest T13 Shadow 2P Bonus (Shadow Word: Death)"] = {
105843,
},
["Item - Priest T13 Shadow 4P Bonus (Shadow Word: Pain)"] = {
105844,
},
["Rüstungsbruch versiegeln"] = {
105847,
105848,
},
["Item - Rogue T13 2P Bonus (Tricks of the Trade)"] = {
105849,
},
["Traumbräu beschwören"] = {
105852,
},
["Zeitschinderei"] = {
105864,
},
["Item - Rogue T13 4P Bonus (Shadow Dance, Adrenaline Rush, and Vendetta)"] = {
105865,
},
["Item - Shaman T13 Enhancement 2P Bonus (Maelstrom Weapon)"] = {
105866,
},
["See Mostrasz in the Vermillion Redoubt"] = {
105867,
},
["Jade werfen"] = {
105868,
115363,
},
["Temporaler Mahlstrom"] = {
105869,
},
["Jade halten"] = {
105871,
},
["Item - Shaman T13 Enhancement 4P Bonus (Feral Spirits)"] = {
105872,
},
["Item - Shaman T13 Enhancement 4P Effect (Feral Spirits)"] = {
105873,
},
["Item - Shaman T13 Restoration 4P Bonus (Spiritwalker's Grace)"] = {
105876,
},
["Zeitwanderer"] = {
105877,
},
["Trigger Spirit of Water at Farm"] = {
105881,
},
["Klein-Lu beschwören"] = {
105883,
},
["Sully beschwören"] = {
105884,
106179,
107543,
113094,
125965,
},
["Rell beschwören"] = {
105885,
119485,
130889,
},
["Despawn All Summons & Update Auras"] = {
105886,
120115,
},
["Item - Warlock T13 2P Bonus (Haste)"] = {
105888,
},
["Earth Spirit Guardian Aura"] = {
105889,
},
["Geist der Erde beschwören"] = {
105892,
108982,
118036,
},
["Trigger Spirit of Earth at Temple"] = {
105893,
},
["Hot Air Balloon Credit"] = {
105895,
},
["Essenz der Träume"] = {
105900,
105996,
106047,
106049,
109342,
109344,
412884,
412885,
412886,
},
["Summon Jinyu Captive Tiger match"] = {
105901,
},
["Ki Ki beschwören"] = {
105902,
},
["Quell der Magie"] = {
105903,
106048,
106050,
109346,
109347,
369459,
372571,
372581,
375783,
408083,
411212,
1289630,
},
["Jinyu Prisoner Rope"] = {
105906,
},
["Item - Warrior T13 Arms and Fury 4P Bonus (Colossus Smash)"] = {
105907,
},
["Item - Warrior T13 Protection 2P Bonus (Revenge)"] = {
105908,
},
["Schild des Furors"] = {
105909,
},
["Item - Warrior T13 Protection 4P Bonus (Shield Wall)"] = {
105911,
},
["Drop Jade"] = {
105912,
},
["Schildfestung"] = {
105914,
},
["Jadebrocken beschwören"] = {
105917,
},
["Drop Jade Cover Cast"] = {
105918,
},
["Jäger der Zeit"] = {
105919,
108687,
},
["Item - Hunter T13 4P Bonus (Arcane Shot)"] = {
105921,
},
["Forcecast Shadowcloak Stalker Cosmetic"] = {
105922,
},
["Shadowcloak Helper"] = {
105923,
},
["Shadowcloak Illidan Stalker Cosmetic"] = {
105924,
},
["Schwindendes Licht"] = {
105925,
105926,
109075,
109200,
129378,
405768,
405790,
},
["Im Zwielicht schwinden"] = {
105927,
},
["Ultraxion Normal Realm Cosmetic Cancel"] = {
105928,
},
["Ultraxion Normal Realm Cosmetic"] = {
105929,
},
["Regeneratives Blut"] = {
105932,
105934,
105937,
105969,
263933,
277247,
277564,
},
["Summon Elder Lusshan-Om"] = {
105938,
},
["Jinyukrieger beschwören"] = {
105940,
},
["Perch"] = {
105944,
},
["Sprung der Shado-Pan"] = {
105946,
105947,
105948,
105949,
105950,
105951,
105952,
105953,
105954,
105955,
105956,
105957,
105958,
105959,
105965,
105966,
106165,
106166,
106167,
106168,
106169,
106170,
115414,
115415,
115416,
},
["Signal Flare Initialize"] = {
105960,
},
["Stab des Wassersprechers"] = {
105961,
105970,
},
["Initial Timer"] = {
105964,
},
["Stab beschwören"] = {
105975,
105976,
120109,
339772,
},
["Leuchtfeuer beschwören"] = {
105982,
},
["Stab schleudern"] = {
105983,
},
["Zeitschleife"] = {
105984,
105992,
413701,
452924,
},
["Zum Wasser sprechen"] = {
105991,
106001,
},
["Wässriger Riss"] = {
105994,
105997,
106000,
},
["See Hozu"] = {
105998,
},
["Goblinangler werfen"] = {
105999,
},
["Cosmetic - Splash"] = {
106003,
107021,
},
["Summon Player"] = {
106004,
},
["Zerrüttung"] = {
106005,
},
["Forcecast Player to Summon Self"] = {
106006,
},
["Flagge beschwören"] = {
106007,
},
["Mostrasz' Vision"] = {
106015,
},
["Mann's Man: Rescue Hao"] = {
106017,
},
["Throw Scroll Impact"] = {
106018,
},
["Kalecgos' Präsenz"] = {
106026,
106029,
},
["Blackout into Ship Cinematic"] = {
106037,
},
["Spruchwirker"] = {
106039,
},
["Spruchwirken"] = {
106040,
106043,
},
["Verbeugung der Shado-Pan"] = {
106045,
106046,
106171,
106211,
106274,
119054,
119060,
119320,
},
["Teleport All - To Gunship"] = {
106051,
},
["Dynamite Aura"] = {
106052,
},
["Teleport Single - To Deathwing's Back"] = {
106054,
},
["Verderbende Wasser"] = {
106055,
179538,
259320,
259751,
276166,
298760,
299271,
464607,
464633,
},
["Fisch beschwören"] = {
106057,
125640,
130498,
},
["Teleport All - To Maelstrom"] = {
106058,
110758,
},
["Ping Splash"] = {
106059,
},
["Player Summon Fish"] = {
106060,
},
["Infiltration von Rabenholdt"] = {
106067,
136227,
},
["Anduin beschwören"] = {
106077,
106176,
113714,
113825,
133981,
133992,
135168,
135298,
238700,
242028,
242160,
431921,
439072,
},
["Letzter Verteidiger von Azeroth"] = {
106080,
106182,
106218,
106224,
106226,
106227,
110327,
129873,
},
["Geist beruhigen"] = {
106084,
},
["Play Movie - Deathwing 2"] = {
106085,
},
["Ping Splash 02"] = {
106086,
},
["Play Movie - Deathwing 1"] = {
106087,
},
["Urahnen beschwören"] = {
106088,
153183,
292404,
},
["Play Movie - Deathwing 4"] = {
106090,
},
["Teleport All - To Wyrmrest Base"] = {
106092,
},
["Teleport All - To Wrymrest Summit"] = {
106093,
},
["Teleport Single - To Eye of Eternity"] = {
106094,
},
["Bergarbeiter retten"] = {
106095,
155270,
},
["Despawn Fish"] = {
106099,
},
["Ling läutern"] = {
106102,
},
["Verderbender Wasserschwall"] = {
106104,
},
["Verderbter Wasserschwall"] = {
106105,
},
["Ling beschwören"] = {
106107,
},
["Zweifel schüren"] = {
106112,
},
["Berührung des Nichts"] = {
106113,
},
["Ling Completion Phase"] = {
106152,
106154,
},
["Forcecast Rescue Injured Sailor"] = {
106155,
},
["Blackout into Ship Cinematic Timer Aura"] = {
106157,
},
["Jade Mine Shale Spider Ping Miners"] = {
106158,
},
["Jade Mine Shale Spider Periodic"] = {
106159,
},
["Clear Phase Aura"] = {
106164,
},
["Launch A Prince's Decision"] = {
106172,
},
["Ren Weißpfote beschwören"] = {
106177,
},
["Lina Weißpfote beschwören"] = {
106178,
},
["Amber beschwören"] = {
106180,
452843,
452844,
},
["Idle"] = {
106187,
},
["Nazgrim ist in der Nähe"] = {
106188,
},
["Shokia Kill Credit"] = {
106189,
},
["Gorrok Kill Credit"] = {
106190,
},
["Kiryn Kill Credit"] = {
106191,
},
["Panda Archer Missle"] = {
106197,
106202,
},
["Höchste Alarmstufe"] = {
106198,
182672,
201875,
213980,
216786,
232234,
246233,
254769,
386603,
1224465,
},
["Blutverderbnis: Tod"] = {
106199,
},
["Blutverderbnis: Erde"] = {
106200,
},
["Blut von Todesschwinge"] = {
106201,
},
["Nazgrim's Axe Swing"] = {
106203,
},
["Kah Kah Kill Credit"] = {
106204,
},
["Summon Cart Driver"] = {
106205,
},
["Forcecast Summon Cart Driver"] = {
106206,
},
["Nazgrim's Axe Chop"] = {
106209,
},
["Cancel Cart Driver See Invis"] = {
106210,
},
["Heikle Angelegenheit"] = {
106212,
109168,
109380,
},
["Blut von Neltharion"] = {
106213,
},
["Shado-pan Gauntlet Cleanup"] = {
106214,
},
["Hydrolanzenspritzer"] = {
106216,
},
["Bernfliegenflügel erschaffen"] = {
106219,
},
["Teleport Back Timing Aura"] = {
106220,
109170,
109383,
},
["Skat Shooting Intro"] = {
106221,
},
["Abandon Nazgrim"] = {
106223,
},
["Nichts"] = {
106228,
151181,
1242492,
1242504,
},
["Spawn Ambusher"] = {
106229,
},
["Spawn Ambusher Aura"] = {
106230,
},
["Verderbten Tropfen beschwören"] = {
106233,
106762,
121517,
123983,
},
["Saurer Regen"] = {
106236,
106544,
134378,
139845,
139847,
139848,
139850,
378443,
378463,
378597,
474168,
474175,
474180,
474184,
474187,
474188,
},
["Rabenholdtpirscher"] = {
106237,
},
["Summon Tail"] = {
106239,
106240,
},
["Nazgrims Grog"] = {
106243,
},
["Alliance Camp Burning Credit"] = {
106245,
},
["Cosmetic - Burning Tent"] = {
106246,
},
["Nazrims Grog überreichen"] = {
106256,
},
["Jade Cart Visual"] = {
106257,
},
["Orange angemalte Rübe werfen"] = {
106263,
106266,
},
["Hydrolanzenimpuls"] = {
106267,
106319,
},
["Event Initialize"] = {
106268,
},
["Rettichverwandlung"] = {
106271,
},
["Max Far Clip Plane"] = {
106272,
},
["Klauenmal"] = {
106273,
},
["Trigger Master Li Fei, Fight Completion"] = {
106275,
},
["Li Li's Day Off: Summon Li Li"] = {
106276,
132102,
},
["Remove Quest Invis Detection 3"] = {
106279,
},
["Summon Fire Central Temple Turn-in Controller"] = {
106282,
},
["Sammelt schlammiges Wasser"] = {
106284,
106318,
},
["Plumpskloho-zen beschwören"] = {
106285,
},
["RC Ride Outhouse 01"] = {
106288,
},
["Ping Hozu 01"] = {
106289,
},
["Ohne Zweifel"] = {
106290,
},
["Ping Hozu 02"] = {
106291,
},
["Schlammiges Wasser verschütten"] = {
106292,
},
["Schlammiges Wasser schöpfen"] = {
106294,
106309,
},
["Ping Hozu 03"] = {
106295,
},
["Ping Hozu 04"] = {
106296,
},
["Flugversuch"] = {
106297,
109169,
109381,
},
["Teleport Back Timing Aura - Fly"] = {
106298,
109171,
109384,
},
["Deathwing Talk"] = {
106300,
},
["Cosmetic - Applaud"] = {
106301,
},
["Deathwing Roar"] = {
106302,
},
["Ping Hozu KILL"] = {
106303,
},
["Ping Hozu 05"] = {
106305,
},
["Mist werfen"] = {
106306,
},
["Jade Mines Arrival Event: Summon Controller / Trigger Cooldown"] = {
106308,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 1"] = {
106311,
},
["Summon Earth Central Temple Turn-in Controller"] = {
106313,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 2"] = {
106316,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 3"] = {
106317,
},
["Jade Mines Arrival Event: Summon Dust Bunny"] = {
106320,
},
["Summon Player Vehicle"] = {
106321,
188041,
},
["Player Enter Vehicle"] = {
106322,
},
["Methanbombe werfen"] = {
106323,
},
["Great Minds Drink Alike: Summon Chen"] = {
106324,
},
["Great Minds Drink Alike: Summon Li Li"] = {
106325,
},
["Wegwaschen"] = {
106329,
106331,
106334,
115575,
131097,
131098,
},
["Tornadoschlag"] = {
106330,
106332,
106345,
106352,
},
["Great Minds Drink Alike: Summon Mudmug"] = {
106336,
},
["Jade Mines Arrival Event: Cooldown"] = {
106341,
},
["Jade Mines Arrival Event: Camera Shake"] = {
106346,
},
["Force Cast - Jade Mines Arrival Event"] = {
106347,
},
["Clawblade Visual Aura"] = {
106353,
},
["Aiyu Visual Aura"] = {
106354,
},
["Chufas Schlachtrüstung"] = {
106356,
},
["Instabile Monstrosität"] = {
106372,
106376,
106377,
106378,
106379,
106380,
106381,
106390,
},
["Wachsende Instabilität"] = {
106373,
},
["Zwielichtinstabilität"] = {
106374,
106375,
109176,
},
["Summon Hozu with Fish 1"] = {
106386,
},
["Fish Event"] = {
106387,
},
["Zwielichteruption"] = {
106388,
},
["Summon Hozu with Fish (forcecast)"] = {
106392,
},
["Maximale Instabilität"] = {
106395,
},
["Summon Hozu with Fish 2"] = {
106405,
},
["Summon Hozu with Fish 3"] = {
106406,
},
["Summon Hozu with Fish 2 (forcecast)"] = {
106407,
},
["Summon Hozu with Fish 3 (forcecast)"] = {
106408,
},
["Conversing with Anduin"] = {
106410,
},
["Summon Rivett EVENT"] = {
106411,
},
["Trigger Conversing with Anduin"] = {
106412,
},
["Feuerblume"] = {
106414,
106547,
106551,
},
["Methane Bomb Triggered Effect"] = {
106416,
},
["Geistgebunden"] = {
106418,
214914,
},
["Handflächenstoß"] = {
106421,
128435,
},
["Zuckende Hand"] = {
106422,
},
["Vibrationen entfesseln"] = {
106423,
},
["Ready Methane Bomb 03"] = {
106424,
},
["Ready Methane Bomb 01"] = {
106426,
},
["Hunderthandstoß"] = {
106427,
106428,
},
["Tornadotritt"] = {
106433,
106434,
182675,
182677,
196085,
196086,
196087,
},
["Sprungtritt"] = {
106439,
110279,
110283,
110646,
110647,
114487,
114488,
118411,
124002,
165567,
196052,
197372,
},
["Presto Caster"] = {
106442,
},
["Presto Rogue"] = {
106443,
},
["Ready Methane Bomb 02"] = {
106445,
},
["Parierhaltung"] = {
106447,
106454,
106844,
},
["Parry Effect"] = {
106455,
},
["Yseras Präsenz"] = {
106456,
106457,
411091,
411103,
},
["Spirit Grasp Summon"] = {
106458,
},
["Spirit Grasp Mimic"] = {
106459,
},
["Spirit Grasp Mimic Effect"] = {
106460,
},
["Wasser rufen"] = {
106462,
106526,
195234,
},
["Die Träumerin"] = {
106463,
},
["In den Traum übergehen"] = {
106464,
206813,
},
["Trigger Cental Statue Fire Change"] = {
106465,
},
["Traum"] = {
106466,
221635,
},
["An Windfur Cat prompt"] = {
106468,
},
["Jinyutaktiker beschwören"] = {
106478,
106529,
106541,
106542,
106543,
},
["Summon Jinyu Aura 01"] = {
106479,
},
["Spirit Grasp Tractor Beam"] = {
106480,
},
["Skat Shoot FAIL"] = {
106481,
},
["Skat Shot"] = {
106483,
},
["Legacy: Summon Chen"] = {
106484,
},
["Legacy: Summon Li Li"] = {
106485,
},
["Legacy: Summon Mudmug"] = {
106486,
},
["Legacy: Summon Clone"] = {
106487,
},
["Ringmanöver"] = {
106488,
106489,
106499,
106500,
123439,
123440,
},
["Legacy: Summon Controller"] = {
106491,
},
["Cosmetic - Throw Knife"] = {
106492,
},
["Summon Jinyu Aura 02"] = {
106495,
},
["Summon Jinyu Aura 03"] = {
106496,
},
["Trigger Cental Brazier Fire Change"] = {
106497,
},
["Dräuende Dunkelheit"] = {
106498,
109231,
262630,
262634,
262637,
277578,
277580,
277581,
1253325,
1253327,
},
["Cosmetic - Combat Attack 1H (Blocked)"] = {
106501,
},
["Cosmetic - Combat Attack Offhand (Blocked)"] = {
106502,
},
["Cosmetic - Combat Special (w Impact)"] = {
106504,
},
["Cosmetic - Combat Attack Offhand (w Impact)"] = {
106505,
},
["Cosmetic - Sit Zzz Breakable"] = {
106507,
},
["Nach mittig links wenden"] = {
106510,
},
["Nach mittig rechts wenden"] = {
106511,
},
["Face Trigger"] = {
106513,
},
["Geistergriff"] = {
106514,
106539,
1302052,
},
["Summon Jinyu Aura 00a"] = {
106515,
},
["Summon Jinyu Aura 00b"] = {
106516,
},
["Summon Jinyu Aura 00c"] = {
106517,
},
["Verderbter Brunnen"] = {
106518,
},
["Brunnen verderben"] = {
106519,
},
["Summon Shokia EVENT"] = {
106520,
},
["Player Summon Jinyu - SHOKIA TARGET"] = {
106528,
},
["Leichnam einsammeln"] = {
106530,
},
["Ping Current Target"] = {
106531,
209670,
},
["Ping Shokia"] = {
106536,
},
["Shokia Initial Targets"] = {
106540,
},
["Aufblähen"] = {
106546,
},
["Rasende Schmerzen"] = {
106548,
},
["Damage"] = {
106550,
},
["Broken Dreams: Teleport In"] = {
106552,
},
["Broken Dreams: Summon Master"] = {
106553,
},
["Broken Dreams: Summon Chen Vehicle"] = {
106554,
},
["Chens Geschichte"] = {
106555,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Failure Timer Aura"] = {
106558,
},
["Sprudelndes Bräu"] = {
106560,
114379,
114380,
114381,
114934,
},
["Ergreifen"] = {
106561,
148031,
148033,
148038,
148090,
149262,
159188,
171062,
255608,
259055,
278103,
278104,
338755,
338757,
361898,
},
["Bigger Fish to Fry: Guardian Aura"] = {
106565,
},
["Ergreifenden Tentakel beschwören"] = {
106566,
},
["I am a Grappling Hook"] = {
106567,
},
["An Windfur Finale (Summon)"] = {
106570,
},
["Forcecast Summon An Windfur"] = {
106572,
},
["Bigger Fish to Fry: Summon Warrior"] = {
106573,
},
["Bigger Fish to Fry: Summon Healer"] = {
106574,
},
["Bigger Fish to Fry: Summon Caster"] = {
106575,
},
["Bigger Fish to Fry: Summon Melee"] = {
106576,
},
["Update Area Triggers"] = {
106584,
133355,
},
["Wall Off PH"] = {
106586,
},
["Beutezeit"] = {
106590,
106592,
106601,
106626,
106933,
106934,
},
["Li Li's Day Off: Summon Chen"] = {
106599,
},
["Spirit Grasp Valid Target Aura"] = {
106602,
},
["Summon Balloon Arrival Controller"] = {
106603,
},
["Forcecast Summon Balloon Arrival Controller"] = {
106604,
},
["Broken Dreams: Summon Gao"] = {
106605,
},
["Blase zerstören"] = {
106612,
411643,
},
["Brew Barrel Ride"] = {
106614,
},
["Gestählter Geist"] = {
106615,
1216153,
},
["Beer Color (Cosmetic, Test)"] = {
106616,
},
["Broken Dreams: Summon Beer Elemental"] = {
106618,
},
["Beer Beam (Cosmetic, Test)"] = {
106619,
},
["Jadestabschutz"] = {
106620,
},
["Planting Stave Credit"] = {
106625,
},
["Broken Dreams: Force Summon Beer Elemental"] = {
106627,
},
["Broken Dreams: Summon Wuk-Wuk"] = {
106628,
},
["Broken Dreams: Force Summon Wuk-Wuk"] = {
106629,
},
["Broken Dreams: Summon Beer-Crazed Verming"] = {
106630,
},
["Broken Dreams: Force Summon Beer-Crazed Verming"] = {
106631,
},
["Geisterquetschen"] = {
106633,
191709,
191710,
},
["Geister befreien"] = {
106637,
},
["Wasserschmieden"] = {
106640,
},
["Wirbelnder Stahl"] = {
106645,
106646,
106699,
106706,
162516,
174017,
174024,
174606,
174611,
450991,
451214,
},
["Rolling Barrel Cosmetic"] = {
106647,
233517,
},
["Bierexplosion"] = {
106648,
106784,
107351,
},
["Ho-zen-Funkler"] = {
106650,
},
["Sha-Rückstände"] = {
106653,
143459,
395828,
395829,
395838,
},
["Hozu Party Hat 1"] = {
106655,
},
["Tragende Winde"] = {
106663,
106664,
106666,
106668,
106669,
106670,
106671,
106672,
106673,
106674,
106675,
106676,
106677,
106678,
113025,
113167,
113168,
113169,
113170,
113171,
},
["Forcecast Fire Turn-in Statue/Brazier Change"] = {
106665,
},
["Trigger Cental Statue Earth Change"] = {
106667,
},
["Corrupt Water Cosmetic"] = {
106679,
},
["Entfesselter Stab"] = {
106680,
},
["Stab rufen"] = {
106681,
},
["Stabrückgabe"] = {
106682,
239935,
},
["Trigger Spirit of Water BEFORE Temple"] = {
106683,
},
["Forcecast Water Spirit Turn-in Trigger"] = {
106684,
},
["Forcecast Earth Turn-in Statue Change"] = {
106686,
},
["Trigger Spirit of Water at Temple"] = {
106688,
},
["Weg der unerschütterlichen Fäuste"] = {
106695,
},
["Unnachgiebige Faust"] = {
106696,
},
["Strike Effect"] = {
106697,
106983,
},
["Verschluckt"] = {
106698,
106793,
},
["Zusammensacken"] = {
106708,
110062,
},
["Ausweichend"] = {
106709,
140759,
},
["Feuerbeschuss"] = {
106723,
429131,
429134,
1287790,
1287791,
1287792,
1287796,
},
["Unbekannt"] = {
106727,
},
["Welkender Wille"] = {
106736,
136822,
},
["Teleportation der Shado-Pan"] = {
106738,
106743,
106749,
106750,
},
["Wellenhieb"] = {
106739,
},
["Spiegelbild der Shado-Pan"] = {
106742,
106747,
106748,
},
["Fass voll verärgerter Geister beschwören"] = {
106751,
},
["Verärgerten Geist beschwören"] = {
106752,
},
["Pandriarch Alerage Defeated"] = {
106753,
},
["Taxi: Dawnblossom to Emperor's Omen"] = {
106758,
},
["General Trigger to Shen-zin Su"] = {
106759,
},
["Dornstab werfen"] = {
106763,
},
["Lotuskorb"] = {
106764,
130956,
},
["Elementiumschrecken beschwören"] = {
106765,
},
["Elementiumschrecken"] = {
106766,
},
["Brew Barrel Periodic Trigger"] = {
106768,
115868,
115907,
233418,
},
["Befreit vom Sha"] = {
106770,
},
["Läuternde Wasser"] = {
106771,
117250,
117268,
117309,
204247,
204248,
333188,
},
["Brew Barrel Cosmetic"] = {
106772,
},
["Ehrenhafter Zweikampf"] = {
106773,
106774,
},
["Durchbohrenden Tentakel beschwören"] = {
106775,
},
["Durchbohrendes Tentakel"] = {
106776,
106777,
},
["Verderbte Wasser"] = {
106778,
115165,
115167,
117217,
117227,
239503,
},
["Carpe Diem: Summon Warrior"] = {
106779,
},
["Carpe Diem: Summon Healer"] = {
106780,
},
["Carpe Diem: Summon Caster"] = {
106781,
},
["Carpe Diem: Summon Melee"] = {
106782,
},
["Carpe Diem: Guardian Aura"] = {
106783,
},
["Fair Far Clip"] = {
106786,
},
["Habanero-durchdrungen"] = {
106787,
},
["Glitzernder Schatz"] = {
106788,
},
["Schrapnell"] = {
106789,
106791,
106794,
106818,
135593,
165951,
176306,
247044,
248238,
342690,
407313,
472712,
472727,
472728,
472751,
472755,
},
["Hoptallus Intro Sound"] = {
106790,
},
["Gauntlet Spell Right"] = {
106792,
},
["Training beenden"] = {
106795,
},
["Unyielding Fists 01: Summon Vehicle"] = {
106796,
},
["Jadeessenz"] = {
106797,
},
["Quest Invis 2"] = {
106809,
},
["Lehrling Yufi"] = {
106810,
},
["[DND] Dragonfly Visual"] = {
106813,
},
["Gauntlet Spell Left"] = {
106815,
},
["Syra Zapfgold"] = {
106816,
},
["Tintenmeister Wei"] = {
106817,
},
["Bubble Shield Aura Canceller"] = {
106819,
128709,
},
["Auflösen"] = {
106824,
106837,
106838,
113819,
137105,
137187,
142522,
143592,
207679,
209267,
218089,
228572,
233280,
233680,
237075,
237134,
248602,
251806,
253647,
255602,
256068,
258626,
261191,
274467,
280002,
280292,
307746,
307771,
312799,
373572,
373574,
373575,
373576,
373577,
373621,
411006,
411007,
440874,
445951,
1230573,
1231037,
1233506,
1233690,
1246992,
1251980,
1266417,
1279148,
1286963,
1292629,
1296386,
1296390,
1296393,
},
["Chi schleudern"] = {
106825,
},
["Rauchklingen"] = {
106826,
106827,
},
["Jadeschlangenstoß"] = {
106841,
398282,
},
["Zauberschutz aktivieren"] = {
106842,
106849,
106850,
},
["Trötenkröte"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Filmrissbräu"] = {
106851,
114930,
},
["Furorfäuste"] = {
106853,
113656,
117418,
119014,
120086,
125958,
125960,
126648,
128634,
128635,
165143,
165144,
178345,
203854,
203856,
207376,
209180,
227381,
232055,
242000,
242003,
282293,
282299,
283773,
283778,
306655,
315940,
315941,
330898,
345714,
458575,
458576,
1251001,
1251115,
},
["Furorfäuste (Schlag)"] = {
106854,
},
["Schlangentritt"] = {
106856,
},
["Sturzbetrunken"] = {
106857,
114370,
173039,
},
["Fermentierung"] = {
106859,
114451,
},
["Jadeschlangentritt"] = {
106864,
},
["Sha-Dorn"] = {
106871,
106877,
117010,
117011,
},
["Desorientierender Schlag"] = {
106872,
172426,
},
["Serpent Dance Trigger"] = {
106878,
},
["Jade Serpent Wave Stalker Periodic"] = {
106879,
},
["Dragon Setup, Shrink"] = {
106881,
110969,
},
["Jade Serpent Dance Trigger"] = {
106882,
},
["Jade Serpent Wave Stalker Search"] = {
106883,
},
["Dragon Setup, Stun"] = {
106884,
},
["Kaiserschwalbenei sammeln"] = {
106890,
},
["Kranichei sammeln"] = {
106892,
},
["Gegner spüren"] = {
106894,
},
["Jadeschlange beschwören"] = {
106895,
108107,
115974,
142685,
},
["Jadeseele"] = {
106909,
},
["Unyielding Fists: Summon Bamboo Stack"] = {
106911,
},
["Unyielding Fists: Summon Wood Stack"] = {
106912,
},
["Unyielding Fists: Summon Stone Stack"] = {
106913,
},
["Bösartiges Gift"] = {
106918,
126475,
139310,
223057,
223062,
267410,
1262707,
1298887,
},
["Regenerieren"] = {
106920,
114419,
143356,
339029,
339049,
361672,
365110,
365227,
},
["Jade Serpent Health"] = {
106924,
},
["Verzehrender Biss"] = {
106925,
183232,
260373,
},
["Shocking Aura"] = {
106926,
},
["Serpent Wave Summon (S)"] = {
106928,
},
["Serpent Wave Summon (E)"] = {
106930,
},
["Serpent Wave Summon (W)"] = {
106931,
},
["Halluzination des Zweifels"] = {
106935,
106936,
106937,
117731,
},
["Schlangenwelle"] = {
106938,
},
["Serpent Wave Visual"] = {
106939,
},
["Trigger Concentration"] = {
106940,
},
["Schatten der Zerstörung"] = {
106942,
106944,
},
["Trigger Aspect Buffs"] = {
106943,
},
["Massiver Chrysokoll"] = {
106947,
},
["Stürmischer Chrysokoll"] = {
106948,
},
["Funkelnder Chrysokoll"] = {
106949,
},
["Gediegener Chrysokoll"] = {
106950,
},
["Nebliger Dioptas"] = {
106953,
},
["Stechender Dioptas"] = {
106954,
},
["Blitzender Dioptas"] = {
106955,
},
["Dioptas des Mentors"] = {
106956,
},
["Glühender Dioptas"] = {
106957,
},
["Meditativer Dioptas"] = {
106958,
},
["Serpent Wave Periodic"] = {
106959,
},
["Ausbalancierter Dioptas"] = {
106960,
},
["Lebhafter Dioptas"] = {
106961,
},
["Trüber Dioptas"] = {
106962,
},
["Update Phase, Only in Central Chamber"] = {
106963,
},
["Trigger Denalan, Moss-Twined Heart Turn-in"] = {
106967,
},
["Trigger Denalan, Glowing Fruit Turn-in"] = {
106968,
},
["Trigger Denalan, Shimmering Frond Turn-in"] = {
106969,
},
["Trigger Denalan, Denalans Earth Turn-in"] = {
106970,
},
["Unyielding Fists: Break Bamboo Stack"] = {
106971,
},
["Static Charge Power Bar"] = {
106974,
},
["Unyielding Fists: Break Wood Stack"] = {
106977,
},
["Unyielding Fists: Break Stone Stack"] = {
106978,
},
["Unyielding Fists 02: Summon Vehicle"] = {
106980,
},
["Unyielding Fists 03: Summon Vehicle"] = {
106981,
},
["Serpent Wave Summon Controller"] = {
106982,
},
["Blitzschlag beschwören"] = {
106984,
107202,
186871,
262983,
309717,
309727,
},
["Unyielding Fists 01: Summon Master"] = {
106985,
},
["Unyielding Fists 02: Summon Master"] = {
106986,
},
["Unyielding Fists 03: Summon Master"] = {
106987,
},
["Quest Launch: This is Zit"] = {
106990,
},
["Elementiummeteor-Transformation"] = {
106991,
110663,
},
["Jade Serpent Wave Trail Summon"] = {
106993,
},
["Jade Serpent Wave Search"] = {
106994,
},
["Jade Serpent Wave Summon Controller"] = {
106995,
},
["Fort Grookin War Prep"] = {
106997,
},
["Jade Serpent Wave Visual"] = {
107002,
},
["See Red Bang: This is Zit"] = {
107005,
},
["Red Bang: This is Zit"] = {
107006,
},
["Kill Credit: The Scryer's Dilemma"] = {
107007,
},
["Cancel Aura - See Red Bang: This is Zit"] = {
107008,
},
["Aspekte angreifen"] = {
107018,
},
["Türwache"] = {
107019,
114809,
114810,
},
["Cosmetic - Throw Goblin Fisher"] = {
107020,
},
["Cosmetic - Exploded Fish"] = {
107023,
},
["Cosmetic - Dynamite Aura"] = {
107025,
},
["Aspekt durchbohren"] = {
107026,
107029,
},
["Ashyo's Vision: Summon Ashyo Actor (Escort)"] = {
107031,
},
["Sha-Verderbnis"] = {
107034,
107052,
111237,
111785,
115086,
117052,
120000,
123947,
124055,
124337,
124429,
125270,
125283,
126348,
126618,
126625,
127731,
127887,
128099,
128220,
131045,
131530,
142872,
142885,
142889,
142891,
142892,
142893,
143579,
143580,
143708,
143869,
143870,
146042,
146049,
397887,
},
["Jadeschlag"] = {
107035,
107048,
},
["Kritischer Kampftreffer"] = {
107043,
},
["Aquatische Illusion"] = {
107044,
},
["Jadeschlangenwelle"] = {
107053,
118540,
},
["Jade Serpent Wave Periodic"] = {
107054,
},
["Schmetterschwanzjunges beschwören lehren"] = {
107066,
},
["Mauer skalieren"] = {
107068,
107069,
107070,
109910,
},
["Lodernder Funke"] = {
107071,
107135,
},
["Epikureer"] = {
107072,
444970,
},
["Gourmand"] = {
107073,
},
["Innerer Friede"] = {
107074,
118526,
128814,
195243,
197073,
338577,
338579,
397768,
},
["Gut gepolstert"] = {
107076,
},
["Zähflüssiger Schleim"] = {
107077,
107078,
107088,
107091,
107092,
107122,
427458,
},
["Bebende Handfläche"] = {
107079,
},
["Umarmung des Zerstörers"] = {
107082,
},
["Hass"] = {
107084,
107085,
118328,
118524,
190830,
190833,
190836,
202862,
382419,
},
["Pantherjunges beschwören lehren"] = {
107086,
},
["Dunst des Hasses"] = {
107087,
107217,
},
["Ballon beschwören lehren - ALLIANZ"] = {
107089,
},
["Ballon beschwören lehren - HORDE"] = {
107090,
},
["Pick a Player"] = {
107097,
},
["Jade Fire Missile"] = {
107098,
},
["Jade Fire Summon"] = {
107103,
},
["Jade Fire Periodic"] = {
107108,
},
["Blumen"] = {
107117,
160083,
},
["Undurchdringlicher Panzer"] = {
107118,
},
["Kill ALL the Mantid Flyers!"] = {
107124,
},
["Faction Override"] = {
107132,
115621,
128361,
160505,
},
["Sha Amalgamation First Transformation"] = {
107134,
},
["Magnethülle"] = {
107140,
},
["Light Wall Active"] = {
107141,
107145,
},
["Send Event to Lorna"] = {
107142,
},
["Lorna Ping for Players"] = {
107143,
},
["Mantissprengstoff"] = {
107144,
},
["Zerbrochener Panzer"] = {
107146,
111742,
442992,
},
["Lorna Assassin"] = {
107147,
},
["Mantismunitionsexplosion"] = {
107153,
107197,
107215,
113654,
113655,
120552,
},
["Magnetische Umhüllung - Überladung"] = {
107174,
},
["Feurige Illusion"] = {
107175,
},
["Sha Fountain Visual"] = {
107184,
},
["Mantismunition"] = {
107188,
},
["Invisible Stacking Move Speed Increase"] = {
107199,
},
["Move Speed Increase"] = {
107201,
},
["Tyraels Streitross"] = {
107203,
},
["Gewürzexplosion"] = {
107205,
},
["Sha Fountain Shrink Cloud"] = {
107206,
},
["Mantismunitionsschlag"] = {
107216,
120551,
},
["Broken Rope Cosmetic (for bug)"] = {
107219,
},
["Rope Cosmetic"] = {
107221,
129157,
132777,
141148,
},
["Sonnenfeuerstrahlen"] = {
107223,
},
["Feuerspuckermantis beschwören"] = {
107266,
107267,
},
["Sha Fountain Summon Add Missile"] = {
107269,
},
["Sha Fountain Cleansed"] = {
107271,
},
["Umhüllende Winde"] = {
107272,
107273,
107274,
107275,
107279,
},
["Engulfing Winds Periodic Trigger"] = {
107278,
},
["Aufladend"] = {
107280,
},
["Energie entziehen"] = {
107283,
111004,
111005,
155873,
155881,
182835,
218224,
228342,
228362,
274095,
293024,
307014,
310016,
371449,
371540,
406981,
1298227,
1303594,
1303596,
1303899,
},
["Bombenlauf"] = {
107284,
107290,
107342,
107343,
116297,
116298,
133676,
133703,
133713,
133714,
},
["Clear Static Charge"] = {
107292,
},
["Bananenleiste"] = {
107297,
},
["Schwarmbewusstsein"] = {
107314,
107324,
308166,
313707,
},
["Verjadet"] = {
107339,
125410,
},
["Protektorat des Schwarms beschwören"] = {
107345,
107346,
},
["Banana Bar Remove"] = {
107347,
},
["Sonne"] = {
107349,
137075,
},
["Bodenrolle"] = {
107350,
},
["Sha Fountain Summon Add"] = {
107353,
},
["Kreischender Schwarm"] = {
107354,
111600,
111611,
111643,
111644,
},
["Aufsteigender Hass"] = {
107356,
107357,
127471,
},
["Jinyu Bomb Practice"] = {
107358,
},
["Jadeenergie"] = {
107384,
111452,
},
["Shoe on Head"] = {
107393,
},
["Ho-zenfallschirm"] = {
107394,
},
["Rollen"] = {
107427,
109131,
109132,
110652,
113512,
127725,
131656,
131956,
131957,
131961,
132015,
132815,
170686,
173400,
173485,
194427,
286427,
286428,
290029,
290035,
301122,
301142,
327007,
361138,
361458,
361459,
388329,
408506,
427026,
436457,
439082,
458584,
458585,
},
["Tritt der aufgehenden Sonne"] = {
107428,
125150,
127734,
130784,
138713,
164390,
165145,
172783,
178341,
185099,
190823,
203858,
242006,
262840,
282285,
282286,
283771,
288152,
458593,
458594,
1296687,
},
["Erdwächter"] = {
107455,
472929,
},
["Sha Amalgamation Second Transformation"] = {
107485,
},
["Sha Amalgamation Third Transformation"] = {
107486,
},
["Zeitteleport"] = {
107493,
471454,
},
["Sha Amalgamation North Missile"] = {
107494,
},
["Cancel See Quest Invis 1"] = {
107498,
},
["<DND> Monk Energy Driver"] = {
107500,
},
["Geschwindigkeit verlieren"] = {
107513,
},
["Geschwindigkeit gewinnen"] = {
107514,
},
["Evacuation Orders: Summon Wei Blacksoil"] = {
107515,
},
["Spektraler Greif"] = {
107516,
},
["Spektraler Windreiter"] = {
107517,
},
["1Marcio's Test Spell [DNL]"] = {
107520,
},
["Evacuation Orders: Summon Yoon"] = {
107524,
132044,
},
["Evacuation Orders: Summon Ying"] = {
107525,
},
["Evacuation Orders: Summon Huizhong"] = {
107527,
},
["Strafende Flammen"] = {
107532,
107536,
},
["Morchok Siege Missile"] = {
107541,
110307,
},
["Nodd beschwören"] = {
107542,
},
["Evacuation Orders: Summon Zhang"] = {
107546,
},
["Mishka Credit"] = {
107548,
},
["Abandon: Against All Odds"] = {
107549,
},
["Den Wyrmruhtempel verteidigen"] = {
107576,
110763,
},
["Attack Wyrmrest"] = {
107577,
110768,
},
["Klingenansturm"] = {
107594,
107595,
124277,
124278,
124283,
124288,
124290,
124291,
124307,
124312,
124317,
124327,
124330,
128239,
149561,
216035,
216036,
256644,
256645,
271877,
271878,
271881,
271896,
377013,
418793,
418794,
418796,
1254460,
1254475,
1254477,
1254478,
1254479,
1254497,
1254498,
},
["Ausbalancierter Alexandrit"] = {
107598,
},
["Glühender Alexandrit"] = {
107599,
},
["Geladener Alexandrit"] = {
107600,
},
["Kraftvoller Alexandrit"] = {
107601,
},
["Gezackter Alexandrit"] = {
107602,
},
["Blitzender Alexandrit"] = {
107604,
},
["Nebliger Alexandrit"] = {
107605,
},
["Geschickter Alexandrit"] = {
107606,
},
["Stechender Alexandrit"] = {
107607,
},
["Imposanter Alexandrit"] = {
107608,
},
["Strahlender Alexandrit"] = {
107609,
},
["Majestätischer Alexandrit"] = {
107610,
},
["Alexandrit des Mentors"] = {
107611,
},
["Zerschmetterter Alexandrit"] = {
107612,
},
["Beständiger Alexandrit"] = {
107613,
},
["Trüber Alexandrit"] = {
107614,
},
["Lebhafter Alexandrit"] = {
107615,
},
["Meditativer Alexandrit"] = {
107616,
},
["Massiver Lapislazuli"] = {
107617,
},
["Alex Good Dragon Soul Beam"] = {
107618,
},
["Gediegener Lapislazuli"] = {
107619,
},
["Funkelnder Lapislazuli"] = {
107620,
},
["Stürmischer Lapislazuli"] = {
107621,
},
["Klobiger Cinnabarit"] = {
107622,
},
["Glänzender Cinnabarit"] = {
107623,
},
["Feingeschliffener Cinnabarit"] = {
107624,
},
["Scheinender Cinnabarit"] = {
107625,
},
["Präziser Cinnabarit"] = {
107626,
},
["Akkurater Charoit"] = {
107627,
},
["Charoit des Verteidigers"] = {
107628,
},
["Geätzter Charoit"] = {
107630,
},
["Glitzernder Charoit"] = {
107631,
},
["Charoit des Wächters"] = {
107632,
},
["Geheimnisvoller Charoit"] = {
107633,
},
["Geläuterter Charoit"] = {
107634,
},
["Fixierender Charoit"] = {
107635,
},
["Veränderlicher Charoit"] = {
107636,
},
["Stattlicher Charoit"] = {
107637,
},
["Zeitloser Charoit"] = {
107638,
},
["Verschleierter Charoit"] = {
107639,
},
["Frakturierter Sonnenstein"] = {
107640,
},
["Mystischer Sonnenstein"] = {
107641,
},
["Spiegelnder Sonnenstein"] = {
107642,
},
["Glatter Sonnenstein"] = {
107643,
},
["Fragiler Sonnenstein"] = {
107644,
},
["Versierter Chiastolith"] = {
107645,
},
["Kunstvoller Chiastolith"] = {
107646,
},
["Chiastolith des Champions"] = {
107647,
},
["Listiger Chiastolith"] = {
107648,
},
["Tödlicher Chiastolith"] = {
107649,
},
["Gewandter Chiastolith"] = {
107650,
},
["Wilder Chiastolith"] = {
107651,
},
["Ausgezeichneter Chiastolith"] = {
107652,
},
["Gravierter Chiastolith"] = {
107653,
},
["Schneidender Chiastolith"] = {
107654,
},
["Transparenter Chiastolith"] = {
107655,
},
["Polierter Chiastolith"] = {
107656,
},
["Machtvoller Chiastolith"] = {
107657,
},
["Tollkühner Chiastolith"] = {
107658,
},
["Resoluter Chiastolith"] = {
107659,
},
["Prunkvoller Chiastolith"] = {
107660,
},
["Fachkundiger Chiastolith"] = {
107661,
},
["Herrlicher Chiastolith"] = {
107662,
},
["Bruchfester Chiastolith"] = {
107663,
},
["Hozu Hanging Bunny: Ride Vehicle"] = {
107664,
},
["Glasiger Chiastolith"] = {
107665,
},
["Tückischer Chiastolith"] = {
107666,
},
["Eigenwilliger Chiastolith"] = {
107667,
},
["Evil Dragon Soul Beam"] = {
107668,
},
["Ashyo's Vision: Summon Yue Actor"] = {
107669,
},
["Hunting Lock on Player"] = {
107670,
},
["Hidden Master: Summon Lin"] = {
107673,
},
["Sleep Emote"] = {
107674,
112925,
},
["Evil Dragon Soul Beam Explosion"] = {
107680,
},
["Teleport Players - Courtyard Portal 1"] = {
107686,
},
["Teleport Players - Courtyard Portal 2"] = {
107687,
},
["Teleport Players - Courtyard Portal 3"] = {
107688,
},
["Teleport Players - Courtyard Boss"] = {
107689,
},
["Teleport Players - Azshara's Palace"] = {
107690,
},
["Teleport Players - Well of Eternity"] = {
107691,
109885,
},
["Akkurater Kunzit"] = {
107693,
},
["Kunzit des Verteidigers"] = {
107694,
},
["Geätzter Kunzit"] = {
107695,
},
["Glitzernder Kunzit"] = {
107696,
},
["Kunzit des Wächters"] = {
107697,
},
["Geheimnisvoller Kunzit"] = {
107698,
},
["Geläuterter Kunzit"] = {
107699,
},
["Fixierender Kunzit"] = {
107700,
},
["Veränderlicher Kunzit"] = {
107701,
},
["Stattlicher Kunzit"] = {
107702,
},
["Zeitloser Kunzit"] = {
107703,
},
["Verschleierter Kunzit"] = {
107704,
},
["Klobiger Rubellit"] = {
107705,
},
["Glänzender Rubellit"] = {
107706,
},
["Feingeschliffener Rubellit"] = {
107707,
},
["Scheinender Rubellit"] = {
107708,
},
["Präziser Rubellit"] = {
107709,
},
["Frakturierter Goldberyll"] = {
107710,
},
["Mystischer Goldberyll"] = {
107711,
},
["Spiegelnder Goldberyll"] = {
107712,
256694,
},
["Glatter Goldberyll"] = {
107713,
},
["Fragiler Goldberyll"] = {
107714,
},
["Versierter Aragonit"] = {
107715,
},
["Kunstvoller Aragonit"] = {
107716,
},
["Aragonit des Champions"] = {
107717,
},
["Listiger Aragonit"] = {
107718,
},
["Tödlicher Aragonit"] = {
107719,
},
["Gewandter Aragonit"] = {
107720,
},
["Wilder Aragonit"] = {
107721,
},
["Ausgezeichneter Aragonit"] = {
107722,
},
["Gravierter Aragonit"] = {
107723,
},
["Schneidender Aragonit"] = {
107724,
},
["Transparenter Aragonit"] = {
107725,
},
["Polierter Aragonit"] = {
107726,
},
["Machtvoller Aragonit"] = {
107727,
},
["Tollkühner Aragonit"] = {
107728,
},
["Resoluter Aragonit"] = {
107729,
},
["Prunkvoller Aragonit"] = {
107730,
},
["Fachkundiger Aragonit"] = {
107731,
},
["Herrlicher Aragonit"] = {
107732,
},
["Bruchfester Aragonit"] = {
107733,
},
["Glasiger Aragonit"] = {
107734,
},
["Tückischer Aragonit"] = {
107735,
},
["Eigenwilliger Aragonit"] = {
107736,
},
["Geladener Dioptas"] = {
107737,
},
["Kraftvoller Dioptas"] = {
107738,
},
["Gezackter Dioptas"] = {
107739,
},
["Geschickter Dioptas"] = {
107740,
},
["Imposanter Dioptas"] = {
107742,
},
["Strahlender Dioptas"] = {
107743,
},
["Majestätischer Dioptas"] = {
107744,
},
["Zerschmetterter Dioptas"] = {
107745,
},
["Beständiger Dioptas"] = {
107746,
},
["Gestohlenes Bier"] = {
107747,
},
["Agiler Bergkristall"] = {
107753,
},
["Strenger Bergkristall"] = {
107754,
},
["Brennender Bergkristall"] = {
107756,
},
["Zerstörerischer Bergkristall"] = {
107757,
},
["Glühender Bergkristall"] = {
107758,
},
["Glimmender Bergkristall"] = {
107759,
},
["Rätselhafter Bergkristall"] = {
107760,
},
["Ewiger Bergkristall"] = {
107762,
},
["Graziler Bergkristall"] = {
107763,
},
["Einsamer Bergkristall"] = {
107764,
},
["Apathischer Bergkristall"] = {
107765,
},
["Mächtiger Bergkristall"] = {
107766,
},
["Widerscheinender Bergkristall"] = {
107767,
},
["Belebender Bergkristall"] = {
107768,
},
["Ashyo's Vision: Summon Ashyo Actor (Vision)"] = {
107771,
},
["Earthen Ring Instakill"] = {
107772,
107773,
},
["Feuerwerk abfeuern"] = {
107781,
107782,
107790,
111312,
130734,
280277,
280278,
336211,
},
["Summon Ox, Cursed Pools -> Farmlands"] = {
107783,
111798,
},
["Summon Ox Cart, Cursed Pools -> Farmlands"] = {
107784,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe"] = {
107786,
},
["Flut"] = {
107791,
107792,
107796,
107797,
393115,
407925,
1293792,
1294778,
1294880,
1294921,
},
["Motorenfeuer"] = {
107799,
1312420,
},
["Durchnässt"] = {
107801,
126002,
130838,
171061,
215887,
228013,
228209,
231770,
240455,
241511,
257607,
257854,
283779,
296693,
298107,
299152,
387359,
1282404,
1307352,
},
["Langsame Sande"] = {
107804,
109842,
109844,
},
["Item - Dragon Soul - Proc - Int Versatile Staff"] = {
107805,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword"] = {
107810,
},
["Verspielte Azurschlange beschwören"] = {
107811,
},
["Tentakel der Alten beschwören"] = {
107818,
109838,
109840,
},
["Beim Thema Wut..."] = {
107821,
109856,
109858,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun"] = {
107822,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm"] = {
107824,
},
["Hier kommt niemand vorbei!"] = {
107825,
},
["Ashyo's Vision: Force Cast - Summon Yue Actor"] = {
107826,
},
["Schlag der Verderbnis"] = {
107831,
109851,
109854,
},
["Item - Dragon Soul - Proc - Int Hit Dagger"] = {
107832,
},
["See Quest Invis 3 (Demon Creator)"] = {
107834,
},
["Läuternde Flammen"] = {
107835,
109847,
109849,
118940,
192563,
192565,
192569,
201408,
227435,
227439,
227440,
227441,
227442,
227443,
227448,
227455,
227456,
227458,
227459,
227460,
227475,
228683,
228686,
346976,
346978,
346983,
368990,
368996,
369022,
387867,
392670,
392673,
412900,
425261,
425262,
455334,
462802,
462811,
472991,
1259471,
1259491,
1305302,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H"] = {
107836,
},
["Ashyo kniet"] = {
107838,
},
["See Ashyo Sitting"] = {
107839,
},
["Lodernder Drache"] = {
107842,
},
["Chat Emote Aura"] = {
107843,
},
["Zwielichtbote"] = {
107844,
},
["Erste Dame der Lebensbinderin"] = {
107845,
},
["Earthen Soldier Energy Drain"] = {
107849,
},
["Rumgrummeln"] = {
107863,
},
["Arkane Auslöschung"] = {
107865,
107867,
234728,
242386,
242394,
245263,
245265,
272927,
272929,
272930,
272931,
1228215,
1228216,
1228217,
1228218,
1232775,
},
["Zwielichtzorn"] = {
107872,
},
["Disziplinierter Zauberwirker"] = {
107877,
},
["Unendliches Mana"] = {
107880,
245264,
},
["Erfrischt"] = {
107882,
176097,
335693,
358430,
},
["Geschwind"] = {
107883,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Face Highest Threat Target"] = {
107897,
},
["Dämonischer Zauberschutz"] = {
107900,
245268,
},
["Glyphe 'Schatten'"] = {
107906,
107907,
},
["Bücherwürmes beschwören"] = {
107909,
},
["Launch Starting Quest, Monk"] = {
107915,
},
["Launch Starting Quest, Mage"] = {
107916,
},
["Launch Starting Quest, Hunter"] = {
107917,
},
["Pans Wunderwachstum"] = {
107918,
},
["Launch Starting Quest, Priest"] = {
107919,
},
["Launch Starting Quest, Rogue"] = {
107920,
},
["Launch Starting Quest, Shaman"] = {
107921,
},
["Launch Starting Quest, Warrior"] = {
107922,
},
["Getreide werfen"] = {
107931,
107933,
},
["Teleport Players - Courtyard Entrance"] = {
107934,
},
["Rücktritt"] = {
107936,
},
["Back Kick Knockback"] = {
107937,
},
["Schwanzhieb"] = {
107938,
265908,
265909,
265910,
415062,
415066,
469090,
469093,
469167,
469168,
469173,
469174,
},
["Karottenatem"] = {
107943,
107944,
112944,
112945,
},
["Agil"] = {
107947,
109714,
109715,
126554,
},
["Ultimative Kraft"] = {
107948,
109791,
109792,
113309,
},
["Titanische Stärke"] = {
107949,
107966,
109746,
109747,
109748,
109750,
},
["Li Li Conversation"] = {
107950,
},
["Flüchtig"] = {
107951,
109778,
109779,
180456,
180603,
181362,
206895,
326823,
},
["Chen's Resolution: Summon Chen"] = {
107954,
},
["Chen's Resolution: Summon Li Li A"] = {
107955,
},
["The Golden Dream: Initialize"] = {
107957,
},
["The Golden Dream: Play Scene"] = {
107958,
},
["Belagerungsbrecher beschwören"] = {
107959,
},
["Item - Dragon Soul Stacking Agility Trinket"] = {
107961,
109718,
109720,
},
["Item - Dragon Soul Stacking Healer Trinket"] = {
107963,
109812,
109814,
},
["The Golden Dream: Outro Transition"] = {
107964,
},
["Item - Dragon Soul Stacking Strength Trinket"] = {
107967,
109749,
109751,
},
["Übernatürliches Ausweichen"] = {
107968,
109780,
109782,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Kampfgeschulter Geist"] = {
107970,
109793,
109795,
},
["Item - Dragon Soul Stacking Caster Trinket"] = {
107971,
109794,
109796,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Dragon Soul Explosion"] = {
107973,
},
["Tiefe Schwermut"] = {
107974,
},
["Teleport Players - Azshara's Overlook"] = {
107979,
},
["Vermälzte Höhlengerste"] = {
107990,
130787,
},
["Limb Emerge Visual"] = {
107991,
},
["Summon Siege Breaker Visual"] = {
107996,
},
["Wirbelnder Schlund"] = {
107997,
107998,
109752,
109753,
109754,
109755,
},
["In letzter Sekunde"] = {
108000,
108002,
109822,
109823,
109825,
109826,
},
["Summon Siege Breaker Periodic"] = {
108009,
},
["Schweres Geschoss"] = {
108010,
426891,
},
["Furor der Bestie"] = {
108011,
109861,
109864,
},
["Summon Cosmetic Siege Breaker Periodic"] = {
108012,
110160,
},
["Summon Cosmetic Siege Breaker"] = {
108013,
110161,
},
["Bestienfuror"] = {
108016,
109860,
109863,
},
["East Temple Arrival: Teleport Player"] = {
108018,
},
["Cosmetic Detonate"] = {
108024,
108054,
108062,
},
["Bollwerk der Drachen"] = {
108035,
},
["Nachladen"] = {
108039,
133496,
141391,
149313,
158343,
160680,
185039,
219929,
259604,
287766,
386921,
387420,
397419,
461796,
464587,
},
["Zerstörerisches Brüllen"] = {
108044,
465881,
},
["Slow Fall B"] = {
108052,
},
["Waffe entfernen"] = {
108055,
108056,
108057,
108058,
108059,
108060,
108061,
},
["Chen's Resolution: Summon Li Li B"] = {
108070,
},
["Chen's Resolution: Summon Mudmug"] = {
108071,
},
["In Fei verwandeln"] = {
108074,
},
["Boss Emote - Jade Serpent 01"] = {
108083,
},
["Boss Emote - Jade Serpent 02"] = {
108084,
},
["Boss Emote - Jade Serpent 03"] = {
108085,
},
["Boss Emote - Jade Serpent 04"] = {
108086,
},
["Boss Emote - Jade Serpent 05"] = {
108087,
},
["Boss Emote - Jade Serpent 06"] = {
108088,
},
["Twilight Portal Beam"] = {
108096,
},
["Summon Rope Climber"] = {
108097,
},
["Summon Rope Rappel"] = {
108098,
},
["Boss Emote - Jade Serpent 07"] = {
108100,
},
["Force Cast Rope Channel"] = {
108104,
},
["Hellgrünen Spinat gießen"] = {
108106,
},
["Riesenkarotten gießen"] = {
108108,
},
["Kohlköpfe gießen"] = {
108109,
},
["Zuckerrüben gießen"] = {
108110,
},
["Riesige Melonen gießen"] = {
108111,
},
["Elefantenknoblauch gießen"] = {
108112,
},
["Rotblattsalat gießen"] = {
108114,
},
["Enchant Weapon - Ninja (TEST VERSION)"] = {
108115,
},
["Gießkanne"] = {
108123,
159431,
282241,
282420,
282423,
291403,
291405,
347910,
1303847,
},
["Fel Decay Heal Aura"] = {
108124,
},
["Sprache: Pandarisch (Neutral)"] = {
108127,
},
["Teufelssog"] = {
108128,
184740,
184835,
186407,
211081,
241339,
242496,
},
["Pflanzen gießen"] = {
108129,
},
["Sprache: Pandarisch (Allianz)"] = {
108130,
},
["Sprache: Pandarisch (Horde)"] = {
108131,
},
["Massive Explosion"] = {
108132,
142438,
163008,
181359,
265920,
1290751,
1290775,
1290777,
},
["Fire Crash Cover"] = {
108149,
},
["Fire Crash Invis"] = {
108150,
},
["Fire Crash Kick"] = {
108152,
},
["Cancel Fire Crash Phase Shift"] = {
108153,
},
["Cosmetic - Stand, 40%"] = {
108155,
},
["Gemeine Ohrfeige"] = {
108156,
},
["Unkraut jäten"] = {
108157,
375390,
375531,
375532,
415165,
415201,
452941,
462611,
1277321,
},
["Weed War: Summon Nasty Weed 1"] = {
108158,
},
["Zauberschutz der Zeit"] = {
108160,
},
["Zauberschutz der Erde"] = {
108161,
},
["Zauberschutz der Magie"] = {
108162,
},
["Zauberschutz des Lebens"] = {
108163,
},
["Zauberschutz der Träume"] = {
108164,
},
["Zwielichtsalve"] = {
108172,
236442,
236516,
},
["Natürliche Besserung"] = {
108174,
},
["Cheer Up, Yi-Mo: Push"] = {
108175,
},
["Weed War: Summon Nasty Weed 2"] = {
108176,
},
["Weed War: Summon Nasty Weed 3"] = {
108177,
},
["Cheer Up, Yi-Mo: Roll Trigger"] = {
108178,
},
["Weed War: Summon Nasty Weed 4"] = {
108179,
},
["Zwielichtunterwerfung"] = {
108183,
},
["Weed War: Summon Ugly Weed 1"] = {
108184,
},
["Weed War: Summon Ugly Weed 2"] = {
108185,
},
["Weed War: Summon Ugly Weed 3"] = {
108186,
},
["Weed War: Summon Ugly Weed 4"] = {
108187,
},
["Weed War: Summon Tiny Weed 1"] = {
108188,
108205,
},
["Weed War: Summon Tiny Weed 2"] = {
108189,
},
["Weed War: Summon Tiny Weed 3"] = {
108191,
},
["Weed War: Summon Tiny Weed 4"] = {
108192,
},
["Todessog"] = {
108196,
116783,
},
["Auf Unkraut treten"] = {
108197,
},
["Blutschattens Griff"] = {
108199,
114869,
146599,
374050,
397268,
397269,
397270,
},
["Entweihter Boden"] = {
108201,
115018,
118009,
201066,
201076,
223122,
345009,
365909,
},
["Teleport Single - To Wyrmrest Base"] = {
108202,
},
["Teleport Visual - Active"] = {
108203,
},
["Zungengriff"] = {
108206,
},
["Anim Replacement - Walk to Whirlwind"] = {
108207,
},
["Trickbetrug"] = {
108208,
115192,
},
["Schattenfokus"] = {
108209,
112942,
187665,
1252226,
},
["Nervenlähmung"] = {
108210,
112947,
},
["Schmutzige Tricks"] = {
108216,
135152,
198652,
198653,
},
["Unkrautkrieg"] = {
108219,
114494,
},
["Teleport Visual - Disabled"] = {
108227,
},
["Jätgasbombe"] = {
108229,
108237,
},
["Summon Facing Check"] = {
108231,
},
["Sha Sky"] = {
108232,
124350,
124355,
135689,
},
["Mit traurigem Panda sprechen"] = {
108234,
},
["Ride Demon Creator - Seat 2"] = {
108236,
},
["Drachenseele aufladen"] = {
108242,
108243,
108471,
108472,
108473,
108833,
108836,
108837,
108838,
},
["Weed War: Summon Gas Bomb"] = {
108244,
},
["Wirbelnder Tritt"] = {
108262,
},
["Teleport Single - To Gunship"] = {
108263,
},
["Data Miner's Delight"] = {
108267,
},
["Blaue Färbung"] = {
108268,
},
["Totem des Steinbollwerks"] = {
108270,
},
["Totem des Windwandelns"] = {
108273,
114896,
},
["Summon Sha Haunt"] = {
108277,
},
["Totem der Heilungsflut"] = {
108280,
127945,
143474,
145558,
146722,
146753,
270497,
343205,
},
["Führung der Ahnen"] = {
108281,
114911,
},
["Echo der Elemente"] = {
108283,
333919,
},
["Beständige Totems"] = {
108284,
},
["Totemischer Rückruf"] = {
108285,
383256,
},
["Totemische Projektion"] = {
108287,
},
["Herz der Wildnis"] = {
108291,
108292,
108293,
108294,
1261867,
1261868,
1261870,
1261872,
},
["Raubtierinstinkt"] = {
108299,
272369,
273887,
372555,
372556,
454625,
1310253,
},
["Phase Normal + Dungeon Encounter 2"] = {
108338,
},
["Finstere Regeneration"] = {
108359,
},
["Mina Mudclaw Guardian Aura"] = {
108399,
},
["Seeing Orange: Summon Mina"] = {
108404,
},
["Dunkler Pakt"] = {
108416,
151327,
200816,
441741,
441744,
441745,
1297684,
1297686,
},
["Lavaburst Trigger"] = {
108437,
},
["Eispfeil"] = {
108443,
110695,
126111,
126113,
126114,
126115,
},
["Karotte werfen"] = {
108444,
286684,
409408,
429970,
},
["Rohseide"] = {
108448,
},
["Teleport Single - To Maelstrom"] = {
108449,
110658,
},
["Verzweiflung"] = {
108450,
114739,
128168,
128169,
132229,
132367,
144728,
145725,
200642,
202863,
202866,
216020,
223100,
270830,
291910,
297548,
297555,
297556,
304634,
307359,
307375,
357144,
365220,
390147,
390157,
1249034,
1249035,
1265323,
1271469,
1297986,
1297992,
1307009,
1307032,
},
["Karotte hart werfen"] = {
108458,
},
["Crushing Leap Visual"] = {
108481,
},
["Wyrmrest Aggro"] = {
108488,
},
["Bronze Yell 1"] = {
108496,
},
["Teleport to PTR Encounter"] = {
108498,
108500,
},
["Grimoire der Dienstbarkeit"] = {
108501,
216187,
},
["Grimoire der Opferung"] = {
108503,
159024,
196099,
196100,
},
["Seidiger Rülpser"] = {
108504,
},
["Bronze Yell 2"] = {
108513,
},
["Bronze Yell 3"] = {
108514,
},
["Bronze Yell 4"] = {
108515,
},
["Jump to Dest"] = {
108516,
},
["Jump to Dest Forcecast"] = {
108517,
},
["Aufgeladene Drachenseele"] = {
108530,
108531,
},
["Wyrmrest Defense Nuke"] = {
108536,
},
["Schattenansturm"] = {
108551,
108555,
272196,
272197,
363353,
389652,
389655,
452988,
},
["Seidenwurmlarve füttern"] = {
108554,
},
["Einbruch der Nacht"] = {
108558,
198400,
198401,
198402,
198408,
198432,
198464,
212464,
213782,
213784,
213785,
213786,
213833,
243502,
248813,
248814,
264571,
339342,
1260279,
},
["Kopf von Trübtrunk"] = {
108564,
},
["Gestohlene Feuerwerkskanone"] = {
108565,
127932,
},
["Sad Panda Town Weather - Light"] = {
108577,
},
["Drachenreiten"] = {
108582,
149852,
149885,
400666,
},
["Force Summoner to Ride Vehicle"] = {
108583,
165986,
183066,
183432,
184069,
213505,
240481,
258827,
302158,
},
["Drachen beschwören"] = {
108584,
108650,
108651,
149175,
149176,
190708,
199559,
212233,
212235,
212603,
212604,
262402,
266200,
267038,
311670,
316728,
319269,
369717,
395564,
395572,
396409,
396479,
397925,
398102,
398103,
398104,
398105,
398109,
400540,
},
["Cross Rocks to Pool of Reflection Credit"] = {
108590,
},
["Verderbender Parasit"] = {
108597,
108601,
108649,
},
["Cosmetic - Fly"] = {
108599,
114243,
},
["Sad Panda Roll Effect"] = {
108607,
},
["Cosmetic - Shadowstep Visual"] = {
108611,
108614,
197976,
},
["Ysera Good Dragon Soul Beam"] = {
108615,
},
["Sori Good Dragon Soul Beam"] = {
108616,
},
["Ox Cart Rope Left"] = {
108627,
108877,
111809,
115269,
120795,
},
["Vehicle Shrink"] = {
108628,
108641,
},
["Cosmetic - Purple Moonbeam"] = {
108642,
},
["Die Reißleine ziehen"] = {
108689,
},
["Ox Cart Rope Right"] = {
108691,
108878,
111810,
115270,
120801,
},
["Ox Cart Hay Bales"] = {
108692,
},
["Balance Pole Visual, Short"] = {
108696,
},
["Balance Pole Exit Me Aura"] = {
108697,
},
["Balance Pole Ejection"] = {
108698,
},
["Schimmernden Lotus ershcaffen"] = {
108700,
},
["Evil Dragon Soul Beam (Deathwing)"] = {
108759,
},
["Halosprung"] = {
108764,
108774,
},
["Time-Twisted Cosmetic Effect"] = {
108780,
},
["Zeitlinienversetzt"] = {
108781,
},
["Summon Stack of Reeds"] = {
108786,
},
["Parasitäres Heimzahlen"] = {
108787,
},
["Ausbruch des schwarzen Blutes"] = {
108794,
108799,
},
["Jojo Headbash, Stack of Reeds Impact"] = {
108798,
},
["Fass zertrümmern"] = {
108800,
108803,
108816,
108817,
284268,
},
["Seidenschild"] = {
108801,
},
["Dummy Nuke Unit String ID"] = {
108802,
},
["Jojo Eisenstirn beschwören"] = {
108808,
108830,
108845,
108857,
},
["Evil Dragon Soul Beam (Old God)"] = {
108809,
},
["Mottenkämpfer befreien"] = {
108811,
},
["Instabile Verderbnis"] = {
108813,
147183,
147198,
147389,
147391,
312595,
429493,
429499,
1302756,
1302757,
1302761,
1314090,
1314091,
1314092,
1314093,
1315798,
},
["Widerliche Seidenbrut beschwören"] = {
108815,
},
["Tränen von Pandaria"] = {
108818,
},
["Gefasst"] = {
108825,
136657,
},
["Evil Dragon Soul Beam Explosion (Old God)"] = {
108826,
},
["Summon Stack of Planks"] = {
108827,
},
["Jojo Headbash, Stack of Planks Impact"] = {
108831,
},
["Eisschollen"] = {
108839,
1246982,
1246984,
},
["Tyrygosa Image Effect"] = {
108841,
},
["Jojo Headbash, Stack of Blocks Impact"] = {
108846,
},
["Summon Stack of Blocks"] = {
108847,
},
["Sleep (Hozu)"] = {
108848,
},
["Taxi - Stair of Destiny to Thrallmar"] = {
108849,
},
["Deathwing Buffet"] = {
108850,
},
["Summon Tiger Stand"] = {
108858,
},
["Mantra werfen"] = {
108863,
},
["Mantra beschwören"] = {
108865,
},
["Donnertritt"] = {
108866,
387748,
},
["Tyrygosa Intro"] = {
108867,
},
["Tanszendenz"] = {
108868,
},
["Froschteich"] = {
108870,
},
["Chen Sturmbräu beschwören"] = {
108871,
109483,
109507,
122969,
122974,
123010,
123066,
203737,
},
["Li Li beschwören"] = {
108872,
109484,
109508,
110414,
198322,
211890,
1257557,
1259854,
1285458,
1285943,
1286038,
},
["Trübtrunk beschwören"] = {
108873,
109485,
109509,
110431,
111635,
111707,
111708,
111710,
111711,
115466,
},
["Ox Cart Invisibility"] = {
108887,
},
["Cancel Ox Cart Invisibility"] = {
108888,
},
["Den schlauen Ashyo beschwören"] = {
108889,
},
["Kang Dornstab beschwören"] = {
108890,
110110,
110111,
111678,
111681,
},
["Ken-Ken beschwören"] = {
108891,
},
["Lin Zartpfote beschwören"] = {
108892,
},
["Pandaren Faction Choice"] = {
108897,
},
["Heal Shen-zin Su Credit"] = {
108898,
},
["Meister Shang Xis Stab"] = {
108900,
126160,
126161,
},
["Letztes Läuten"] = {
108905,
108913,
},
["Generic Guardian Aura"] = {
108907,
132021,
},
["Ohrenbetäubung"] = {
108918,
},
["Todesgrube betreten"] = {
108919,
113212,
113213,
113216,
113219,
113224,
113227,
113228,
},
["Todesgrube verlassen"] = {
108923,
113246,
213414,
},
["Abbild von Tyrygosa beschwören"] = {
108924,
},
["Teleporter Trigger"] = {
108925,
},
["Blackout into Healed Phase"] = {
108926,
},
["Blackout into Healed Phase Timer Aura"] = {
108927,
},
["Teleport Arcurion Dead"] = {
108928,
},
["Teleport Asira Dead"] = {
108929,
},
["Teleport Benedictus"] = {
108930,
},
["Summon Ox, Skyfire Crash > Temple"] = {
108932,
},
["Summon Ox Cart, Skyfire Crash > Temple"] = {
108933,
},
["Falke im Sturzflug"] = {
108935,
108955,
108971,
},
["Fliegender Schattentritt"] = {
108936,
108943,
108944,
},
["Babyelefant nimmt ein Bad"] = {
108937,
108938,
},
["Dunkelmond-Todesgrube"] = {
108941,
},
["Phantom"] = {
108942,
114239,
158823,
158824,
163677,
247369,
247370,
247371,
247372,
247393,
261140,
261204,
329465,
335984,
335986,
},
["Engelsgleiches Bollwerk"] = {
108945,
114214,
114216,
},
["Füße des Zorns"] = {
108957,
108958,
},
["Einbruch mit schwerem Werkzeug"] = {
108969,
},
["Summon Cosmetic Tentacle"] = {
108970,
},
["Modified Gear Level (PTR Only)"] = {
108972,
},
["Geist der Luft beschwören"] = {
108985,
},
["Fahrad beschwören"] = {
108987,
109913,
},
["Mostraz beschwören"] = {
108988,
},
["Summon Controller Bunny"] = {
108989,
208954,
261576,
},
["Furorion beschwören"] = {
108990,
109914,
126714,
140019,
141646,
141745,
141809,
141860,
142122,
142276,
142288,
142652,
147214,
307524,
376347,
376351,
},
["Summon Cutscene Vehicle"] = {
108991,
109916,
110990,
},
["Summon Player Stunt Double"] = {
108993,
109915,
110988,
},
["See Fahrad on Balcony"] = {
109004,
},
["Faceless Reset"] = {
109016,
},
["Kohcrom beschwören"] = {
109017,
},
["See Fahrad in Map Room"] = {
109018,
},
["Seidenbarriere"] = {
109019,
},
["See Wrathion in Map Room"] = {
109020,
},
["Maulbeerdusche"] = {
109058,
},
["Pandaren \"I am a girl\" Bow"] = {
109060,
},
["Temporarily Hide Wrathion"] = {
109065,
},
["Pandarischer Drachling"] = {
109078,
131411,
},
["Nehmt dies!"] = {
109081,
},
["Gerinnendes Blut"] = {
109082,
109087,
109089,
109091,
109102,
340559,
463730,
1302517,
},
["Trunkenes Boxen"] = {
109084,
},
["Fürst von Schmetternichs Todeszielfernrohr"] = {
109085,
109086,
127115,
},
["Klingenschnabel"] = {
109088,
117457,
464817,
},
["Fan the Flames: Throw Wood"] = {
109090,
},
["Verspiegeltes Zielfernrohr"] = {
109092,
109093,
127116,
},
["Pulverfass des Schlossermeisters"] = {
109094,
127124,
},
["Fan the Flames: Blow Air"] = {
109095,
},
["Guardian Killed - Phase Shift/Aura Update/Master Ping"] = {
109096,
},
["In Flammen setzen"] = {
109098,
186655,
},
["Wassergleitjets"] = {
109099,
131459,
},
["Brennt ALLES Feuerwerk ab!"] = {
109103,
109104,
},
["Fan the Flames: Blow Air Big"] = {
109105,
},
["Fan the Flames: Credit"] = {
109107,
},
["Fan the Flames: Blow Air Bigger"] = {
109109,
},
["Zero Mana + Zero Regen + 90 Max"] = {
109121,
},
["Spiegelbilder"] = {
109126,
118220,
183731,
183734,
183740,
183780,
183885,
184268,
187043,
187044,
282046,
282047,
282049,
424198,
424208,
1264095,
},
["Time-Twisted Huntress Anim Replacement Set"] = {
109127,
},
["G91-Landhai"] = {
109130,
124199,
127127,
},
["Affe auf Eurem Rücken!"] = {
109134,
109136,
119451,
},
["Drunk Keg Carry"] = {
109138,
109139,
},
["Huo Anim Replacement"] = {
109140,
},
["Schicksalshafte Wendung"] = {
109142,
123254,
265258,
265259,
390972,
390978,
},
["Trigger Master Shang Xi Final Escort Say"] = {
109143,
},
["Force Trigger Master Shang Xi Final Escort Say"] = {
109144,
},
["Auge von Zazzo"] = {
109156,
109374,
},
["Infiltration von Gilneas"] = {
109157,
136229,
},
["See Zazzo in Gilneas"] = {
109158,
},
["Schttenentzug"] = {
109177,
},
["Despawn Fire Spirit"] = {
109178,
},
["Summon Blackhowl Stalker"] = {
109179,
},
["Die Glocke des tausenfachen Flüsterns"] = {
109181,
},
["Ultraxion Achievement Aura"] = {
109188,
},
["Cancel Zazzo's Auras"] = {
109189,
},
["Auge von Go'rath"] = {
109190,
},
["Klaue von Go'rath"] = {
109191,
},
["Ultraxion HP Nerf"] = {
109192,
},
["Tentakel von Go'rath"] = {
109193,
},
["Ultraxion Achievement Failed"] = {
109194,
},
["Clear Blood"] = {
109195,
},
["Verzehrende Dunkelheit"] = {
109196,
109198,
},
["Tentakelwurf"] = {
109197,
109214,
109233,
109237,
109238,
109240,
109241,
109243,
109258,
},
["Impromptu"] = {
109215,
118922,
441301,
},
["Teleport Back Timing Aura - Victory"] = {
109235,
109385,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Zurück zur Kanone!"] = {
109244,
},
["Schiffsfeuer"] = {
109245,
},
["Präsenz der Drachenseele"] = {
109247,
},
["Bindender Schuss"] = {
109248,
117405,
117526,
117553,
285290,
292451,
},
["Macht der Aspekte"] = {
109251,
109252,
109253,
109254,
109255,
109256,
109257,
},
["Eiserner Falke"] = {
109260,
},
["Archivierung"] = {
109265,
109266,
109270,
109271,
109273,
109274,
109277,
109278,
109279,
109283,
109284,
109285,
109287,
109288,
109289,
109291,
109292,
109293,
},
["Cheer Up, Yi-Mo: Summon Yi-Mo Vehicle"] = {
109267,
},
["Summon Completion Event Bunny"] = {
109275,
109309,
109658,
109676,
},
["Cheer Up, Yi-Mo: Guardian Aura"] = {
109280,
},
["Ultraxion Aura Canceller"] = {
109281,
},
["Transformation: Alurmi"] = {
109297,
},
["Um ein Haar"] = {
109298,
115928,
128405,
136634,
190062,
190067,
190073,
205551,
205552,
205553,
228722,
229076,
298922,
},
["Sad Panda Roll Impact"] = {
109300,
},
["Freudentaumel"] = {
109304,
128594,
282225,
282227,
284341,
284342,
},
["See Zazzo in Karazhan"] = {
109320,
},
["Wasserkanone"] = {
109322,
467568,
467570,
1217725,
1217727,
},
["Hour of Twilight: Launch"] = {
109323,
},
["Despawn Earth and Water"] = {
109324,
},
["Eisflocke"] = {
109325,
},
["Achievement Tracker"] = {
109326,
261954,
261955,
261956,
},
["Sha-Feuer"] = {
109328,
130773,
},
["Blutabsorptionsleiste"] = {
109329,
},
["Cheer Up, Yi-Mo: Completion Ping"] = {
109330,
},
["Cheer Up, Yi-Mo: Completion Effect"] = {
109332,
},
["Frostverderbnis"] = {
109333,
},
["Summon Walking Stick"] = {
109335,
},
["Trigger Walking Stick Blossom"] = {
109336,
},
["Eisflockenaura"] = {
109337,
110316,
},
["Cheer Up, Yi-Mo: Completion Aura"] = {
109338,
},
["Auge des Arkanen"] = {
109366,
},
["Arkankonstrukt beschwören"] = {
109367,
220981,
223651,
},
["Summon Mage Backup"] = {
109370,
},
["Cheer Up, Yi-Mo: Intro Transition"] = {
109375,
},
["Infiltration der Ruinen von Karazhan"] = {
109376,
136230,
},
["Dragon Soul Removal"] = {
109377,
},
["Zazzos Auren abbrechen"] = {
109386,
},
["Zufälligen Gegenstand ausrüsten"] = {
109388,
},
["Ultraxion Intro Cosmetic"] = {
109395,
},
["Schleim spucken"] = {
109396,
110297,
215667,
},
["Ultraxion Intro Cosmetic Lightning"] = {
109397,
109399,
109402,
109403,
109404,
109407,
109408,
109412,
},
["Portale"] = {
109400,
109401,
},
["Eisgewirkte Fesseln"] = {
109423,
},
["Außerhalb der Grenzen!"] = {
109433,
225001,
378838,
378839,
406849,
},
["Die Dinge geschehen"] = {
109438,
109439,
109451,
109452,
109453,
109498,
109499,
109500,
109501,
109502,
109503,
109660,
109661,
109662,
109663,
110946,
110952,
},
["Deck Fire"] = {
109445,
},
["Kriegsschlange beschwören"] = {
109469,
127885,
},
["Deck Fire Spawn"] = {
109470,
},
["Hagara Facing"] = {
109474,
},
["Drachenseele"] = {
109475,
109707,
109726,
467861,
},
["Calm Maelstrom Skybox"] = {
109480,
},
["Voller Bierkarren"] = {
109481,
109493,
109494,
},
["Bierkarren beschwören"] = {
109486,
109510,
},
["Ride Beer Cart"] = {
109495,
},
["Donnerhand"] = {
109497,
},
["Riss des Zweifels"] = {
109504,
},
["Summon Controller"] = {
109506,
111185,
111254,
122988,
123272,
135246,
154454,
162109,
163925,
164040,
},
["Uuk-Uuk beschwören"] = {
109511,
},
["Knocking B: Phase Aura"] = {
109514,
},
["Dialog"] = {
109518,
109519,
109520,
109521,
109522,
109523,
109524,
109644,
109645,
109646,
109647,
109648,
109652,
109653,
109675,
110440,
271405,
271407,
271408,
271413,
271414,
271415,
271417,
271418,
271419,
271420,
271421,
271422,
271423,
271424,
271425,
271426,
271453,
271454,
271458,
271459,
271460,
275133,
278327,
278329,
278330,
278331,
278333,
278335,
278336,
278337,
278339,
278340,
278342,
278348,
278352,
278358,
278360,
278361,
278362,
278363,
334620,
},
["Portal zum Auge der Ewigkeit öffnen"] = {
109527,
},
["Segen von Windpelz"] = {
109536,
},
["Segen der Zapfgolds"] = {
109537,
},
["Segen von Dornstab"] = {
109538,
},
["Blitzschlagbombe"] = {
109541,
},
["Despawn Mammoth Orphan"] = {
109555,
},
["Sturmsäulen"] = {
109557,
},
["An der Tür klopfen"] = {
109559,
},
["Jadefuror"] = {
109643,
},
["Jadefication - ReadyBow"] = {
109651,
},
["Engine Sound"] = {
109654,
},
["Lifebinder Res"] = {
109655,
},
["Despawn Master Shang Xi and Update Auras"] = {
109656,
},
["Kochen"] = {
109659,
113957,
146571,
146576,
240436,
251286,
1231673,
1247077,
1266827,
1300215,
},
["Schwarzheulers Wille"] = {
109664,
},
["Return to the Temple[PH ICON]"] = {
109668,
},
["Hagara Lightning Axes"] = {
109670,
},
["Hagara Frost Axes"] = {
109671,
},
["Spinnensprung"] = {
109677,
},
["Zwielichtbrut"] = {
109684,
},
["Maske des Zweifels"] = {
109705,
148365,
},
["Schwarzheulers Wut"] = {
109706,
},
["Trigger Aspect Yell"] = {
109708,
109727,
},
["Lebensbindung"] = {
109756,
373267,
373268,
373270,
376252,
},
["Cleaning House: Defeated Mudmug, Blackout"] = {
109757,
},
["Cleaning House: Defeated Li Li, Blackout"] = {
109758,
},
["Cleaning House: Defeated Chen, Blackout"] = {
109759,
},
["Cleaning House: Enter Dungeon, Blackout"] = {
109760,
},
["Cheer Up, Yi-Mo: Summon Attacker"] = {
109768,
},
["Portalverderbnis"] = {
109809,
},
["Item - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Item - Dragon Soul - Proc - Str Tank Sword Heroic"] = {
109832,
},
["Teleport Single - To Wyrmrest Summit"] = {
109835,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword LFR"] = {
109839,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword Heroic"] = {
109841,
},
["Item - Dragon Soul - Proc - Int Versatile Staff LFR"] = {
109843,
},
["Trigger Bronze Taxi Event"] = {
109845,
},
["Item - Dragon Soul - Proc - Int Versatile Staff Heroic"] = {
109846,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H LFR"] = {
109848,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H Heroic"] = {
109850,
},
["Item - Dragon Soul - Proc - Int Hit Dagger LFR"] = {
109853,
},
["Item - Dragon Soul - Proc - Int Hit Dagger Heroic"] = {
109855,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun LFR"] = {
109857,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun Heroic"] = {
109859,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm LFR"] = {
109862,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm Heroic"] = {
109865,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe LFR"] = {
109866,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe Heroic"] = {
109873,
},
["Zon'ozz Whisper: Aggro"] = {
109874,
},
["Zon'ozz Whisper: Intro"] = {
109875,
},
["Zon'ozz Whisper: Death"] = {
109876,
},
["Zon'ozz Whisper: Slay"] = {
109877,
},
["Zon'ozz Whisper: Phase"] = {
109878,
},
["Zon'ozz Whisper: Shadows"] = {
109879,
},
["Zon'ozz Whisper: Void"] = {
109880,
},
["Verbessertes Zerlegen"] = {
109882,
109883,
},
["Arkangetränkte Waffe"] = {
109886,
109887,
},
["Arkangetränkte Rüstung"] = {
109892,
109893,
},
["Yor'sahj Whisper: Intro"] = {
109894,
},
["Yor'sahj Whisper: Aggro"] = {
109895,
},
["Yor'sahj Whisper: Death"] = {
109896,
},
["Yor'sahj Whisper: Slay"] = {
109897,
},
["Yor'sahj Whisper: Minions"] = {
109898,
},
["Yor'sahj Whisper: Corruption"] = {
109899,
},
["Mostrasz Speaks While Flying"] = {
109902,
},
["Zwielichtflucht"] = {
109904,
},
["Verringerte Bedrohungserzeugung"] = {
109905,
},
["Zwielichtsaat"] = {
109906,
},
["Arkaner Schild"] = {
109912,
230941,
246001,
249132,
268048,
304788,
352555,
377317,
390625,
1231051,
1231191,
1264674,
1264675,
1270913,
1270914,
},
["Furorions Furor"] = {
109920,
},
["Legendäre Flügel"] = {
109921,
},
["Fahrads wahre Gestalt"] = {
109922,
},
["Fahrads Tod"] = {
109923,
},
["Furorions wahre Gestalt"] = {
109924,
},
["Clean up Cutscene and Drop Phase"] = {
109925,
},
["Force Player to Clean Up Cutscene"] = {
109926,
},
["Schattenschritt-Mörder"] = {
109932,
109938,
},
["Dunkelmond-Feuerwasser"] = {
109933,
185562,
},
["Blick des Assassinen"] = {
109934,
109935,
127662,
},
["Assassin's Sight Cosmetic"] = {
109936,
109937,
},
["Item - Dragon Soul Legendary Daggers"] = {
109939,
109956,
109960,
},
["Säule zerstören"] = {
109940,
},
["Schatten des Zerstörers"] = {
109941,
},
["Immuner NSC"] = {
109942,
},
["Geschmack von Fleisch"] = {
109943,
},
["Kristalline Geode"] = {
109946,
151112,
},
["Elementiumüberzogene Geode"] = {
109947,
},
["Perfekte Geode"] = {
109948,
},
["Furor des Zerstörers"] = {
109949,
109950,
},
["Kadaverwurf"] = {
109952,
},
["Die Schatten erhellen"] = {
109954,
},
["Geisthülle"] = {
109964,
114908,
},
["Lodernde Schatten"] = {
109968,
109969,
109970,
109980,
109981,
109988,
195401,
},
["Drachenseele schleudern"] = {
109971,
110065,
},
["Draußen bleiben!"] = {
109972,
109976,
109977,
110966,
134810,
},
["Winter's Little Helper Unsummon"] = {
109978,
},
["Father Winter's Helper Unsummon"] = {
109979,
},
["Anti-Exploit LOS Check"] = {
109983,
109984,
},
["Brisante Munition"] = {
109985,
109986,
},
["Stabile Munition"] = {
109987,
},
["Schläft im Dienst"] = {
109989,
},
["Launch Quest - The Calculator"] = {
109991,
},
["Schleier"] = {
109992,
110002,
130705,
},
["Meisterhafter Grubenkämpfer"] = {
109993,
109996,
120411,
},
["Grubenkämpfer"] = {
109994,
109995,
173455,
},
["Placeholder"] = {
109997,
109998,
453350,
461147,
461148,
},
["Rosenkranz"] = {
109999,
110000,
},
["I am an Arcane Storage Unit"] = {
110005,
},
["Halthars Verteidigung"] = {
110006,
},
["Finte des Hochschamanen"] = {
110007,
},
["Flamme von Zhus Wacht"] = {
110027,
},
["Seele der Aspekte"] = {
110029,
},
["Experiment 12-B"] = {
110039,
},
["Verderbte Nachtelfenaugen"] = {
110048,
},
["Herz der Aspekte"] = {
110051,
},
["Gilneas Fail Teleport Cover"] = {
110059,
},
["Fire Dragon Soul Aspects"] = {
110067,
},
["Distract Demons Stationary"] = {
110082,
},
["Teleport Players - Courtyard Portal 1 Fixed"] = {
110083,
},
["Teleport Players - Courtyard Portal 2 Fixed"] = {
110084,
},
["Teleport Players - Courtyard Portal 3 Fixed"] = {
110085,
},
["Teleport Players - Courtyard Boss Fixed"] = {
110086,
},
["Teleport Players - Azshara's Palace Fixed"] = {
110087,
},
["Teleport Players - Well of Eternity Fixed"] = {
110088,
},
["Teleport Players - Courtyard Entrance Fixed"] = {
110089,
},
["Teleport Players - Azshara's Overlook Fixed"] = {
110090,
},
["Deck Fire Damage Periodic"] = {
110092,
},
["Gedenkflamme"] = {
110093,
},
["Feuer an Deck"] = {
110095,
},
["Schattenklaue"] = {
110098,
110549,
116128,
128059,
273653,
459210,
1271693,
},
["Schatten des Zweifels"] = {
110099,
443436,
443437,
448560,
448561,
448934,
},
["Distract Demons 2"] = {
110100,
},
["Schlick spucken"] = {
110102,
},
["Trigger Out of Bounds!"] = {
110104,
},
["Seilgriff"] = {
110108,
},
["Spawn Sha Manifestation"] = {
110109,
},
["Dornstabs Präsenz"] = {
110113,
},
["Mirror Image Aura (With Weapons)"] = {
110115,
},
["Kang Dornstab freigeben"] = {
110116,
},
["Sha-Schlag"] = {
110117,
114999,
117009,
122034,
138681,
},
["Sha-Schinden"] = {
110119,
},
["Sha-Nova"] = {
110120,
129886,
145989,
},
["Distract Demon Missile"] = {
110121,
},
["Fällt"] = {
110122,
150875,
},
["Mostrasz Falls Down Stairs"] = {
110124,
},
["Erschütterte Entschlossenheit"] = {
110125,
397927,
397928,
},
["Wasser der Jugend"] = {
110126,
},
["See Wrathion in Combat Ring"] = {
110128,
},
["Zeitreise"] = {
110134,
110135,
110136,
123979,
176111,
228447,
254169,
255152,
262016,
264606,
276824,
276827,
276950,
276954,
277427,
277430,
290245,
290246,
316193,
317785,
317928,
317931,
372329,
387377,
415082,
1213445,
1279798,
1279800,
},
["Mein Leben für dein Leben"] = {
110145,
110148,
},
["Breitseite"] = {
110153,
110157,
142058,
148159,
193356,
219015,
268246,
268260,
278439,
278441,
278443,
279577,
279585,
286409,
286437,
287937,
288067,
288070,
288077,
288078,
288209,
288211,
288212,
288214,
288218,
288220,
288223,
290242,
290881,
1239445,
1239486,
1239488,
},
["Jump Charge Dest"] = {
110159,
194000,
},
["(DND) Tonk Target Tracker (ENEMY VEHICLE)"] = {
110162,
},
["Vom Sha besessen"] = {
110164,
},
["Maske aufsetzen"] = {
110169,
110697,
115092,
155658,
155678,
},
["Seidenes Seil"] = {
110171,
},
["Rotes Jungtier beschwören"] = {
110172,
110573,
},
["Grünes Jungtier beschwören"] = {
110174,
110354,
110459,
110572,
127148,
},
["Blaues Jungtier beschwören"] = {
110175,
110353,
110458,
110571,
127149,
},
["Rutschig"] = {
110182,
126236,
134536,
142753,
},
["Hat ein Fass auf dem Kopf"] = {
110183,
},
["Barrel Off"] = {
110184,
},
["Kleine Blase zerplatzen"] = {
110186,
},
["Winzige Blase"] = {
110187,
},
["Winzige Blasen"] = {
110188,
401322,
},
["Eddys Blase zerplatzen"] = {
110199,
},
["Besitzergreifendes Sha beschwören"] = {
110203,
},
["Lesser Sha Spawn Visual"] = {
110204,
},
["Orphan Demon Cleanup"] = {
110205,
},
["Schwere Klingen"] = {
110211,
},
["Verzehrende Wolke"] = {
110214,
110215,
},
["See Monument in Combat Ring"] = {
110224,
},
["Legendary Replay Phase Aura"] = {
110225,
},
["Ping Roanlark"] = {
110229,
},
["Rotes Schlangenei ersetzen"] = {
110237,
},
["Grünes Schlangenei ersetzen"] = {
110238,
},
["Blaues Schlangenei ersetzen"] = {
110239,
},
["Bananenbeschuss"] = {
110240,
114143,
114144,
114145,
427661,
427662,
427663,
427664,
427665,
},
["Schlangenei ersetzen"] = {
110242,
},
["Demon Marching Sound, Loop"] = {
110249,
},
["Sha-verderbt"] = {
110253,
128906,
144941,
144942,
},
["Gedanken verderben"] = {
110259,
114799,
},
["Attack Me [Do Not Translate]"] = {
110289,
},
["Wort des Sha: Schmerz"] = {
110290,
},
["Wort des Sha: Verderbnis"] = {
110291,
},
["Wort des Sha: Zweifel"] = {
110294,
},
["Noggenfogger Elixir [PH]"] = {
110298,
},
["Dämpfung"] = {
110310,
397766,
},
["Vitalität entziehen"] = {
110312,
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
350339,
1256883,
1256887,
},
["Siphon Vitality (DND)"] = {
110315,
},
["Cheer Up, Yi-Mo: Outro Transition Trigger"] = {
110318,
},
["Wort des Sha: Leiden"] = {
110323,
},
["Shado-pan Vanish"] = {
110324,
110443,
110451,
110454,
115410,
},
["Wort des Sha: Agonie"] = {
110326,
},
["Rauchbomben der Shado-Pan"] = {
110331,
110347,
110348,
},
["Cheer Up, Yi-Mo: Outro Transition Effect"] = {
110333,
},
["Ausbilder Himmelsdorn beschwören"] = {
110338,
111047,
},
["Kraut anpflanzen"] = {
110349,
},
["Blaues Ei beschwören"] = {
110350,
},
["Grünes Ei beschwören"] = {
110351,
},
["Gelbes Ei beschwören"] = {
110352,
},
["Gelbes Jungtier beschwören"] = {
110355,
110460,
127147,
},
["Mysterious Seed (DND)"] = {
110366,
110369,
110370,
110371,
110372,
110373,
},
["Create Green Tea Leaf (DND)"] = {
110374,
},
["Create Rain Poppy (DND)"] = {
110375,
110376,
},
["Explode Ball"] = {
110377,
},
["Zenmeister der Archäologie"] = {
110394,
},
["Manifestation der Verzweiflung beschwören"] = {
110397,
},
["Zenmeister der Schmiedekunst"] = {
110398,
},
["Zenmeister der Verzauberkunst"] = {
110401,
},
["Zenmeister der Ingenieurskunst"] = {
110404,
},
["Zenmeister der Ersten Hilfe"] = {
110408,
},
["Zenmeister des Angelns"] = {
110412,
},
["Zenmeister der Kräuterkunde"] = {
110415,
},
["Zenmeister der Inschriftenkunde"] = {
110418,
},
["Zenmeister der Juwelierskunst"] = {
110421,
},
["Zenmeister der Lederverarbeitung"] = {
110424,
},
["Zenmeister der Schneiderei"] = {
110427,
},
["Barreling Along: Holding 3 Barrels"] = {
110429,
},
["Pass My GUID as Dot Variable"] = {
110432,
},
["Fischadlerfederbürste erschaffen"] = {
110434,
},
["Apply Directly to the Forehead: Mask Kill Credit"] = {
110437,
},
["Apply Directly to the Forehead: Citizen Cured Script Cast"] = {
110438,
},
["Sha Corruption Shrink Cloud"] = {
110441,
},
["Shado-pan Smoke Bomb"] = {
110444,
},
["Cosmetic - Loot Sparkles Med-Large (Mod Aura Vision 1)"] = {
110448,
},
["Barschwanstatmung"] = {
110449,
110450,
},
["General Trigger (Override Points) Demon Creator"] = {
110452,
},
["Apply Directly to the Forehead: Sha Repossess Citizen"] = {
110453,
},
["Jungtier füttern"] = {
110455,
},
["Salzrückenfleisch erschaffen"] = {
110456,
},
["Jungtier beschwören"] = {
110457,
110569,
127146,
266212,
},
["Apply Directly to the Forehead: Mask Visual"] = {
110461,
},
["Nalice Transform [INTERNAL ONLY]"] = {
110464,
},
["Summon Chufa Cannon Target"] = {
110465,
},
["Chufas Rüstungskanone"] = {
110466,
110471,
110475,
},
["Chufas Rüstungssperrfeuer"] = {
110467,
},
["Reduce Parry and Block Chance 100%"] = {
110470,
},
["Zhu's Despair: Summon Epitome of Despair"] = {
110472,
},
["Zhu's Despair: Outro Transition 1"] = {
110473,
},
["Zhu's Despair: Outro Transition 2"] = {
110476,
},
["Bienen beschwören"] = {
110480,
278895,
},
["Dachsprung"] = {
110487,
},
["Dragon Soul Cosmetic (Charged)"] = {
110489,
},
["Fire Channelling"] = {
110494,
},
["Arcane Channelling"] = {
110495,
},
["Summon Hatchling Vehicle"] = {
110511,
},
["Schnappen"] = {
110514,
142996,
161533,
177654,
194469,
201152,
271295,
345669,
},
["Dust Visual"] = {
110518,
},
["Körperliche Rückkehr"] = {
110536,
110537,
110544,
},
["Zhu's Despair: Summon Ken-Ken"] = {
110552,
},
["Bodenbrecher Brojai beschwören"] = {
110553,
},
["[DNT] Force Cast Tried to Fly"] = {
110556,
},
["Ball Toss Shadow"] = {
110560,
},
["Summon Survive Krasarang Ambush"] = {
110561,
},
["Jongleur"] = {
110562,
114718,
114743,
114744,
114745,
465264,
},
["Materia Medica Outro"] = {
110563,
},
["Why So Serious?: Outro"] = {
110564,
},
["Summon Target"] = {
110568,
175957,
},
["Hat den Ball verfehlt!"] = {
110584,
465302,
},
["Shadow Area"] = {
110603,
110622,
},
["Summon Null Target"] = {
110605,
},
["Summon Manifestation of Despair Actor (Why So Serious?)"] = {
110606,
},
["Sad Rain Cloud"] = {
110613,
},
["Why So Serious?: Ken's Freakout"] = {
110616,
},
["Why So Serious?: See Ken's Cower"] = {
110620,
},
["Sentinel Vision"] = {
110623,
},
["Emote"] = {
110644,
131797,
154756,
227374,
465298,
},
["Skurrile Totenkopfmaske"] = {
110648,
},
["Deathwing Buffeted Animkit"] = {
110649,
},
["Sturmbräu Fu"] = {
110653,
},
["Zhu's Despair: Summon Yi-Mo"] = {
110654,
},
["Unknown Evil Cosmetic Test"] = {
110656,
},
["Zhu's Despair: Intro Transition"] = {
110657,
},
["Sad Panda Town Weather - Medium"] = {
110666,
},
["Sad Panda Town Weather - Heavy"] = {
110667,
},
["Rückenwind"] = {
110668,
192063,
249597,
270001,
284573,
308200,
361149,
374149,
374154,
375556,
378105,
391958,
393597,
},
["Wolkenring"] = {
110669,
110678,
110679,
},
["Zhu's Despair: GT to Ken"] = {
110670,
},
["Cloud Ring Visual"] = {
110671,
110672,
110673,
129282,
},
["Cosmetic - Freeze Anim"] = {
110674,
},
["Zhu's Despair: Abandon Cleanup"] = {
110676,
},
["Ping Cloud"] = {
110677,
},
["Summon Serpent Vehicle"] = {
110680,
110732,
110847,
110856,
},
["Grüne Schlange beschwören"] = {
110682,
110734,
110858,
110949,
110978,
111045,
},
["Schlange reiten"] = {
110699,
},
["Zhu's Despair: GT to Yi-Mo"] = {
110703,
},
["Drachen"] = {
110723,
},
["Zhu's Despair: Yi-Mo Cured Credit"] = {
110729,
},
["Blaue Schlange beschwören"] = {
110733,
110857,
110948,
110977,
111044,
},
["Rote Schlange beschwören"] = {
110735,
110979,
111043,
},
["Ausbilderin Windklinge beschwören"] = {
110736,
110875,
110976,
111042,
},
["Rel'ara beschwören"] = {
110737,
},
["Ominöse Präsenz"] = {
110740,
},
["Göttlicher Stern"] = {
110744,
110745,
122121,
122128,
383356,
390845,
390981,
},
["Führungsseil"] = {
110749,
110757,
110759,
},
["Hemet Nesingwary Jr. beschwören"] = {
110751,
},
["Hemet Nesingwary beschwören"] = {
110752,
},
["Forcecast Summon Hemet"] = {
110754,
},
["Reset Parental Mastery"] = {
110756,
},
["Enchant Weapon - Pandamonium (DNT)"] = {
110764,
},
["Wassermelone werfen"] = {
110769,
110973,
118657,
129088,
},
["Wassermelone ins Gesicht!"] = {
110770,
},
["Kürbis im Gesicht!"] = {
110771,
110773,
},
["Jadekürbis werfen"] = {
110772,
},
["Kürbis werfen"] = {
110774,
286661,
286681,
},
["Tödliches Gemüse"] = {
110775,
111268,
},
["Zhu's Despair: Force Cast Summon Epitome of Despair"] = {
110776,
},
["Zhu's Despair: Force Cast GT to Yi-Mo"] = {
110777,
},
["Failed"] = {
110779,
},
["Schuss im Dunklen"] = {
110781,
257505,
257506,
},
["Nozdormu Teleport Spell 1"] = {
110793,
},
["Nozdormu Teleport Spell 2"] = {
110794,
},
["Nozdormu Teleport Spell 3"] = {
110795,
},
["See Quest Invis 8 (Ken-Ken)"] = {
110796,
},
["Zhu's Despair: Force Cast See Ken-Ken Questgiver"] = {
110800,
},
["Got Flag 1"] = {
110815,
},
["Got Flag 2"] = {
110816,
},
["Got Flag 3"] = {
110817,
},
["Got Flag 4"] = {
110818,
},
["Got Flag 5"] = {
110819,
},
["Got Flag 6"] = {
110820,
},
["Got Flag 7"] = {
110821,
},
["Got Flag 8"] = {
110822,
},
["Got Flag 9"] = {
110823,
},
["Got Flag 10"] = {
110824,
},
["Floating Combat Text Bug"] = {
110834,
},
["Die Bestie ist nah"] = {
110845,
},
["Looping Sit Anim Kit (Special, Non-Meditating)"] = {
110846,
},
["Überladene Seele"] = {
110852,
111129,
},
["Gelbe Schlange beschwören"] = {
110859,
110950,
},
["Summon Rider 1"] = {
110860,
},
["Summon Rider 1 Mount"] = {
110861,
},
["Summon Rider 2 Mount"] = {
110862,
},
["Summon Rider 3 Mount"] = {
110863,
},
["Summon Rider 4 Mount"] = {
110864,
},
["Summon Rider 5 Mount"] = {
110865,
},
["Summon Rider 5"] = {
110866,
},
["Summon Rider 4"] = {
110867,
},
["Summon Rider 3"] = {
110868,
},
["Summon Rider 2"] = {
110869,
},
["Platzierung"] = {
110876,
},
["Emote - 'GO'"] = {
110879,
},
["1. Platz"] = {
110880,
},
["2. Platz"] = {
110881,
},
["3. Platz"] = {
110882,
},
["4. Platz"] = {
110883,
},
["5. Platz"] = {
110884,
},
["6. Platz"] = {
110885,
},
["Eastern Fire Aura"] = {
110939,
},
["Summon Eastern Fire Bunny"] = {
110940,
},
["Fiery Aura Small"] = {
110941,
},
["Seele aufladen"] = {
110945,
},
["Hohles Brüllen"] = {
110947,
},
["Track Master Auras"] = {
110951,
},
["Hände der Reinheit"] = {
110953,
110954,
},
["Fanatischer Schlag"] = {
110956,
256138,
},
["Summon Northern Fire Bunny"] = {
110957,
},
["Northern Fire Aura"] = {
110958,
},
["Player Farm - Plots 1-4"] = {
110961,
},
["Player Farm - Summon Tilled Soil"] = {
110962,
},
["Player Farm - Summon Untilled Soil"] = {
110964,
},
["Player Farm - Summon Parched Green Cabbage"] = {
110965,
},
["Player Farm - Summon Growing Green Cabbage"] = {
110967,
},
["Läuterungsflammen"] = {
110968,
116016,
},
["Player Farm - Summon Ripe Green Cabbage"] = {
110970,
},
["Southern Fire Aura"] = {
110971,
},
["Summon Southern Fire Bunny"] = {
110972,
},
["Doza beschwören"] = {
110974,
},
["Dezco beschwören"] = {
110984,
},
["Nala beschwören"] = {
110985,
},
["Leza beschwören"] = {
110986,
},
["Kang beschwören"] = {
110987,
},
["Kriegspfad beschwören"] = {
110999,
},
["Forcecast Summon Warpath"] = {
111000,
111001,
},
["Boden beackern"] = {
111003,
115344,
},
["Siphon Energy"] = {
111006,
},
["Glutnetz spinnen"] = {
111009,
},
["Player Farm - Crop Where Am I?"] = {
111011,
},
["Player Farm - Plot You Are Here"] = {
111016,
},
["Arc Lightning Prevention"] = {
111018,
},
["Player Farm - Summon Plot 1"] = {
111019,
},
["Lezas Stimme beschwören"] = {
111020,
},
["Player Farm - Summon Plot 2"] = {
111021,
},
["Player Farm - Plot 1 Bit A Flag"] = {
111022,
},
["Player Farm - Plot 1 Bit B Flag"] = {
111023,
},
["Player Farm - Plot 1 Mod Bit A Flag"] = {
111025,
},
["Player Farm - Plot 1 Mod Bit B Flag"] = {
111026,
},
["Player Farm - Plot 1 Bit A Clear"] = {
111027,
},
["Player Farm - Plot 1 Bit B Clear"] = {
111028,
},
["Player Farm - Plot 1 Mod Bit A Clear"] = {
111029,
},
["Player Farm - Plot 1 Mod Bit B Clear"] = {
111030,
},
["Player Farm - Tilled"] = {
111034,
},
["Player Farm - Creator Check Heartbeat"] = {
111035,
},
["Älteste Anli beschwören"] = {
111048,
},
["Jenova beschwören"] = {
111049,
},
["Kirschblütenregen"] = {
111083,
},
["Player Farm - Plot 2 Bit A Flag"] = {
111084,
},
["Player Farm - Plot 2 Bit A Clear"] = {
111085,
},
["Player Farm - Plot 2 Bit B Clear"] = {
111086,
},
["Player Farm - Plot 2 Bit B Flag"] = {
111087,
},
["Player Farm - Plot 2 Mod Bit A Flag"] = {
111088,
},
["Player Farm - Plot 2 Mod Bit A Clear"] = {
111089,
},
["Player Farm - Plot 2 Mod Bit B Clear"] = {
111090,
},
["Player Farm - Plot 2 Mod Bit B Flag"] = {
111091,
},
["Blumen beschwören"] = {
111092,
},
["Grünkohl pflanzen"] = {
111102,
},
["Player Farm - Green Cabbage Planted"] = {
111105,
},
["Glutnetzjungtier beschwören"] = {
111106,
},
["Urteilen"] = {
111107,
},
["Rostige Gießkanne"] = {
111108,
251780,
274501,
},
["Gepflegt"] = {
111109,
},
["Player Farm - Plot 1 Daily Bit Flag"] = {
111114,
},
["Player Farm - Plot 1 Daily Bit Clear"] = {
111115,
},
["Player Farm - Plot 2 Daily Bit Flag"] = {
111116,
},
["Player Farm - Plot 2 Daily Bit Clear"] = {
111117,
},
["Grünkohl ernten"] = {
111123,
},
["Player Farm - Harvested"] = {
111126,
},
["Baby Front"] = {
111135,
},
["Muffin Cosmetic"] = {
111148,
},
["Summon Player 1"] = {
111175,
111244,
},
["Summon Player 2"] = {
111176,
111245,
},
["Summon Player 3"] = {
111177,
111246,
},
["Summon Player 4"] = {
111178,
111247,
},
["Summon Player 5"] = {
111179,
111248,
},
["Summon Master 1"] = {
111180,
111249,
},
["Summon Master 2"] = {
111181,
111250,
},
["Summon Master 3"] = {
111182,
111251,
},
["Summon Master 4"] = {
111183,
111252,
},
["Summon Master 5"] = {
111184,
111253,
},
["Summon Camera Vehicle"] = {
111186,
111255,
},
["Portal zum Kun-Lai-Gipfel"] = {
111194,
},
["Gefangenen befreien"] = {
111206,
166213,
166214,
167022,
167023,
170007,
170019,
170021,
170022,
170023,
172630,
172710,
172711,
172712,
172713,
197448,
197449,
211429,
236504,
240591,
241438,
312101,
},
["Anduin Skin Sea Snake"] = {
111214,
},
["Klingen des Lichts"] = {
111215,
111216,
111394,
112955,
193108,
403664,
},
["Drachenspanne"] = {
111217,
},
["Summon Watermelon 1"] = {
111225,
},
["Summon Watermelon 2"] = {
111226,
},
["Summon Watermelon 3"] = {
111227,
},
["Eiswall"] = {
111231,
122443,
122449,
122450,
122451,
122482,
134587,
205161,
250732,
265041,
290445,
290446,
302457,
352278,
353703,
354036,
355623,
397239,
397240,
397241,
},
["Sprite Shrine"] = {
111235,
},
["Wunder Punkt"] = {
111240,
121153,
141556,
141623,
328085,
},
["Foo Dog State"] = {
111241,
},
["Wächter wiederbeleben"] = {
111242,
},
["Phylakterium gefüllt"] = {
111256,
},
["Für Explosion manipulieren"] = {
111260,
},
["Sprengstoff beschwören"] = {
111261,
},
["Ei werfen"] = {
111262,
111273,
141952,
466593,
1266874,
1284661,
},
["Kleines Ei essen"] = {
111265,
},
["Mittelgroßes Ei essen"] = {
111267,
},
["Großes Ei schlagen"] = {
111269,
},
["Tödlicher Kürbis"] = {
111270,
111272,
},
["Punch Trigger"] = {
111274,
},
["Augenbinde"] = {
111276,
142221,
204813,
},
["Tödliche Wassermelone"] = {
111278,
},
["Ei beschwören"] = {
111279,
161003,
242378,
242384,
},
["Vogel beschwören"] = {
111280,
},
["Attack Master"] = {
111302,
},
["Kleines Ei halten"] = {
111313,
},
["Memorial Flame Impact"] = {
111314,
},
["Mittelgroßes Ei halten"] = {
111317,
},
["Schwere Rüstung"] = {
111323,
113959,
235614,
},
["Schildbarriere"] = {
111324,
},
["Dog Charge PH"] = {
111335,
},
["Angebunden"] = {
111353,
111354,
181555,
214139,
261806,
},
["Fanatismus"] = {
111376,
314179,
1237886,
},
["Sha entziehen"] = {
111393,
111395,
111431,
},
["Roll Race Buff"] = {
111396,
},
["Aufopferung"] = {
111398,
},
["Brennender Ansturm"] = {
111400,
137205,
175370,
176092,
176106,
176115,
176117,
176359,
176360,
176386,
176387,
176389,
176391,
178204,
201270,
201276,
201286,
202541,
202542,
202543,
202544,
202545,
233098,
375431,
375436,
375439,
375447,
375449,
375455,
375465,
375486,
455894,
456728,
456729,
456730,
},
["Beruhigt sich"] = {
111406,
},
["Unbeugsame Entschlossenheit"] = {
111418,
},
["Phylakterium füllen"] = {
111441,
},
["Speed Buff"] = {
111445,
},
["Gesandten von Steinpflug wiederbeleben"] = {
111446,
},
["Yoon beschwören"] = {
111466,
111536,
114602,
},
["Eisstufen"] = {
111524,
},
["Summon Western Fire Bunny"] = {
111525,
},
["Western Fire Aura"] = {
111526,
},
["Feuer frei!"] = {
111530,
113932,
},
["Smoke From Fire Wide"] = {
111534,
},
["Mung-Mung beschwören"] = {
111537,
114605,
131310,
},
["Fung beschwören"] = {
111538,
114604,
131321,
},
["Lehmkrall beschwören"] = {
111539,
114603,
},
["Lichtungsglühwürmer ernten"] = {
111543,
},
["Cancel Intro Aura"] = {
111545,
},
["Foliant feuern"] = {
111574,
},
["Hungriger Hund"] = {
111578,
111581,
111582,
111589,
111598,
},
["Sha-Explosion"] = {
111579,
111812,
114340,
129696,
135902,
143423,
143424,
},
["Flammende Läuterung"] = {
111580,
},
["Dunkles Flammenmeer"] = {
111585,
111587,
111609,
111628,
},
["Sha-Brennen"] = {
111588,
},
["Seele zerschmettern"] = {
111594,
111596,
115438,
209980,
209981,
210038,
219811,
219814,
219818,
219819,
219820,
219821,
222797,
222798,
222799,
222802,
321126,
328955,
395035,
395037,
395043,
},
["Oubliette zerschmettern"] = {
111595,
},
["Eiskranz"] = {
111610,
111616,
},
["Loot Pomfruit Ping"] = {
111625,
},
["Force Pomfruit"] = {
111626,
},
["Tinte"] = {
111627,
185163,
195107,
314789,
314790,
},
["Seelenqual"] = {
111631,
111637,
114658,
170176,
321038,
},
["Böser Hund"] = {
111638,
},
["Lodernde Seele"] = {
111642,
235365,
389176,
411008,
422067,
423530,
426898,
},
["Traumtinte"] = {
111645,
},
["Sternenlichttinte"] = {
111646,
},
["Angry Dog 1"] = {
111647,
},
["Angry Dog 2"] = {
111648,
},
["Entfesselte Pein"] = {
111649,
166478,
185008,
344913,
344914,
352013,
},
["Angry Dog 3"] = {
111650,
},
["Swirling Pool Aura"] = {
111651,
},
["The Great Water Hunt: Credit"] = {
111654,
},
["Mudmug Gathering Aura"] = {
111655,
},
["Sabotierten Panzer beschwören"] = {
111657,
},
["Dog Fixate, Apply"] = {
111658,
},
["Dog Fixate, Clear Last"] = {
111659,
},
["Dog Fixate, Clear All"] = {
111660,
},
["Zerkrachen"] = {
111662,
111666,
},
["Tank Pulse"] = {
111663,
111664,
},
["Dog Fixate, Clear End"] = {
111665,
},
["Rammender Kopfstoß"] = {
111668,
111671,
118685,
121468,
130772,
},
["Bücher beschwören"] = {
111669,
141345,
141346,
205136,
},
["Resurrect Requirement"] = {
111672,
},
["Untote kontrollieren"] = {
111673,
},
["Reset Dog"] = {
111674,
},
["Zahnreihenschleicher beschwören"] = {
111675,
},
["The Great Water Hunt: Attack Player"] = {
111676,
},
["Wasserkugel entziehen"] = {
111677,
},
["Wasserbisskriecher beschwören"] = {
111679,
},
["Lichtungszwicker beschwören"] = {
111680,
},
["Vulnerability Visual"] = {
111682,
},
["Wirbelndes Sonnenfeuer"] = {
111683,
111720,
},
["Lilian Recombine Cosmetic"] = {
111687,
},
["Wasserkugelexplosion"] = {
111689,
},
["Läuterungsritual"] = {
111690,
},
["The Great Water Hunt: Holding 2 Barrels"] = {
111692,
},
["The Great Water Hunt: Holding 3 Barrels"] = {
111693,
},
["The Great Water Hunt: Holding 1 Barrel"] = {
111694,
},
["Bowmen Dummy"] = {
111697,
111699,
},
["Erscheinungen"] = {
111698,
112060,
},
["Schwarmbringer beschwören"] = {
111702,
},
["Stake Checker"] = {
111703,
111704,
},
["Schattenhaft"] = {
111705,
120767,
131234,
244816,
278370,
314787,
316646,
464040,
1215813,
1253899,
1268703,
},
["Spirit-Touched Water Effect"] = {
111709,
},
["Summon Adds"] = {
111714,
111740,
131260,
131261,
144489,
156694,
160959,
181301,
182262,
230262,
1249706,
},
["Gebundener Diener"] = {
111715,
231394,
231398,
},
["Bowmen Engulfing Mantid"] = {
111716,
111718,
},
["Nekrotischer Pakt"] = {
111722,
},
["Sonnenfeuerexplosion"] = {
111737,
111853,
},
["Ping Haohan"] = {
111741,
},
["Schattenverbrennung"] = {
111752,
},
["Sangwebers Bezauberung"] = {
111760,
},
["Bowmen Engage"] = {
111763,
111767,
},
["Extract Sha"] = {
111764,
111768,
111806,
111807,
},
["Launch Quest - The Arcanic Oubliette"] = {
111765,
},
["Periodic Trigger P2"] = {
111769,
},
["Cosmetic - Trapped Portal to Darnassus"] = {
111770,
},
["Dämonisches Tor"] = {
111771,
113886,
113890,
113895,
113896,
113899,
113900,
113902,
113904,
113942,
120729,
130935,
138649,
143251,
154934,
159326,
159720,
160035,
160036,
168039,
176726,
176729,
207940,
207944,
210230,
211596,
211751,
233153,
233154,
233249,
233299,
233301,
234298,
236671,
236762,
311699,
361652,
362227,
1214675,
1214730,
1214740,
1216137,
1216138,
1218104,
1218334,
1219353,
1264230,
1264231,
1264264,
1264266,
},
["Schattenklinge"] = {
111773,
111775,
121473,
200647,
200662,
274061,
276729,
277524,
},
["Geistersperrfeuer"] = {
111774,
125621,
125622,
134674,
168621,
168622,
168624,
256869,
256873,
256875,
256879,
329754,
},
["Shadow Shiv Vehicle Aura"] = {
111776,
},
["Fleischexplosion"] = {
111778,
111779,
111780,
130618,
130621,
144378,
151954,
1257908,
1257912,
},
["Gift Turn-In"] = {
111784,
},
["Summon Ox Cart, Two Statues -> Village, Uneventful"] = {
111788,
},
["Liebstes Geschenk geben"] = {
111791,
},
["Essen geben"] = {
111795,
111799,
111815,
111817,
111819,
111821,
111823,
111825,
111904,
111906,
},
["Geschenk geben"] = {
111797,
111802,
111816,
111818,
111822,
111824,
111903,
111905,
1249821,
},
["Unheilige Klinge"] = {
111801,
},
["Kostenloser Ritt"] = {
111803,
},
["Asch beschwören"] = {
111808,
},
["Forcecast Summon Ash"] = {
111811,
},
["Lyalia beschwören"] = {
111814,
111833,
},
["Ehrfürchtig"] = {
111820,
},
["Uraltes Gift"] = {
111826,
139888,
140441,
},
["Delivery Cart Start Trigger"] = {
111827,
},
["Spirit-Touched Water Effect Trial  01"] = {
111829,
},
["Dunkelmond-Karte der Nebel"] = {
111830,
},
["Schildwache des Übergriffs beschwören"] = {
111831,
111832,
},
["Forcecast Summon Incursion Sentinel"] = {
111834,
111835,
},
["Rudelinstinkt"] = {
111837,
111839,
289415,
289416,
},
["Packermitglied"] = {
111838,
},
["Gesund"] = {
111840,
1240647,
},
["Erfrischendes Essen"] = {
111842,
},
["Vaeldrin beschwören"] = {
111843,
112872,
},
["Vaeldrins Gedankensicht"] = {
111844,
},
["Impale Disarm Self"] = {
111846,
},
["Schwert holen"] = {
111847,
},
["Cancel Impale"] = {
111848,
},
["Leben übertragen"] = {
111849,
112853,
},
["Gewittergefängnis"] = {
111850,
117398,
117436,
122874,
244044,
},
["Loot Sparkles (Mod Aura Vision 2)"] = {
111851,
},
["Rostige Klinge"] = {
111855,
222471,
},
["Dunkelmond-Karte erschaffen"] = {
111857,
},
["Dead Sleep (Mushan)"] = {
111858,
},
["Grimoire: Wichtel"] = {
111859,
},
["Tigerkartenset"] = {
111860,
},
["Ochsenkartenset"] = {
111868,
},
["Kranichkartenset"] = {
111876,
},
["Schlangenkartenset"] = {
111884,
},
["Pandaren Spirit Kill Credit"] = {
111893,
},
["Hundefutter"] = {
111894,
113098,
113099,
},
["Grimoire: Leerwandler"] = {
111895,
},
["Grimoire: Sukkubus"] = {
111896,
},
["Grimoire: Teufelsjäger"] = {
111897,
},
["Grimoire: Teufelswache"] = {
111898,
},
["Schmackhaft"] = {
111900,
122913,
},
["Schmackhaftes Locken"] = {
111901,
},
["Beschrifteter Fächer"] = {
111908,
},
["Beschrifteter Jadefächer"] = {
111909,
},
["Beschrifteter roter Fächer"] = {
111910,
},
["Alynnas Bericht"] = {
111914,
},
["Pomerntefeuerwerk"] = {
111915,
},
["Vollgefressen"] = {
111916,
139037,
163871,
214573,
214574,
329032,
424057,
428642,
450047,
450048,
1297945,
},
["Regenmohnstab"] = {
111917,
},
["Beschrifteter Kranichstab"] = {
111918,
},
["Beschrifteter Schlangenstab"] = {
111919,
},
["Geistereisenstab"] = {
111920,
},
["Beschrifteter Tigerstab"] = {
111921,
},
["Blanche's Boomer Brew Power Bar"] = {
112038,
},
["Feuerwerk der Shado-Pan"] = {
112039,
112875,
},
["Brauen"] = {
112040,
122069,
126681,
154331,
208439,
384419,
384438,
384457,
439170,
474005,
1246767,
1249576,
},
["Shado-Pan-Feuerwerkexplosion"] = {
112041,
},
["Bedrohliche Präsenz"] = {
112042,
134477,
},
["Runenschriftrolle der Seelenstärke III"] = {
112045,
},
["Moguhäscher beschwören"] = {
112050,
},
["Forcecast Summon Mogu Reaver"] = {
112051,
},
["Small Aura"] = {
112052,
},
["Medium Aura"] = {
112053,
},
["Large Aura"] = {
112054,
},
["Kugel der Macht"] = {
112055,
116524,
121164,
121175,
121176,
121177,
125344,
125345,
125346,
125347,
127163,
127959,
141681,
383686,
399311,
422684,
},
["Opfer der arkanen Oubliette"] = {
112056,
},
["Cosmetic Soul Rip (Lilian Voss)"] = {
112057,
112058,
},
["Enchant Chest - Mighty Resilience - Test Only"] = {
112059,
},
["Shadowpan Scout Found Credit"] = {
112061,
},
["Camo-vertex (pink-purple)"] = {
112062,
},
["Geist von Lilian Voss beschwören"] = {
112063,
},
["Small Zone Rectangle"] = {
112072,
},
["Medium Zone Rectangle"] = {
112073,
},
["Large Zone Rectangle"] = {
112074,
},
["Sehr hungriger Hund"] = {
112075,
112076,
112077,
112090,
112093,
},
["Cosmetic Soul Rip Beam (Spirit)"] = {
112081,
},
["Shadowpan Scout Speak Ping"] = {
112083,
},
["Sonnenschuss"] = {
112085,
},
["Unsafe Passage: Kill Credit"] = {
112094,
},
["Small Zone Sphere"] = {
112097,
},
["Medium Zone Sphere"] = {
112098,
},
["Large Zone Sphere"] = {
112099,
},
["Glyph Ability"] = {
112104,
},
["Glyphe legen"] = {
112105,
},
["Glyphe 'Falkenschmaus'"] = {
112429,
115943,
},
["Glyphe 'Kochende Wut'"] = {
112430,
115946,
},
["Glyphe 'Knisternder Tigerblitz'"] = {
112462,
125931,
},
["Glyphe 'Ehre'"] = {
112464,
125732,
},
["Glyphe 'Springender Tigertritt'"] = {
112466,
125151,
},
["Glyphe 'Kampfstellung'"] = {
112469,
125872,
},
["Jindujun"] = {
112660,
},
["Falkenschmaus"] = {
112792,
115944,
},
["Kochende Wut"] = {
112793,
115993,
257649,
257650,
278757,
278840,
278841,
283206,
283207,
283208,
377384,
},
["Spektralerscheinung"] = {
112833,
119012,
119030,
119032,
},
["Survival Ring Flame Area"] = {
112834,
},
["Survival Ring Flame Power Bar"] = {
112836,
},
["Sprite Throw Star"] = {
112837,
},
["Kugel des Tals der Macht beschwören"] = {
112839,
},
["Kokon"] = {
112844,
173684,
173696,
173715,
173733,
},
["Summon Cocoon Collision"] = {
112845,
},
["Summon Cocoon"] = {
112846,
},
["Clear Cocoon"] = {
112851,
},
["Vaeldrins Infusion"] = {
112852,
},
["Sharalysiert"] = {
112855,
129572,
},
["Vergifteter Wurfstern"] = {
112856,
},
["Aggressives Gift"] = {
112865,
},
["Leerenfürsten beschwören"] = {
112867,
1254080,
},
["Shivarra beschwören"] = {
112868,
267994,
},
["Beobachter beschwören"] = {
112869,
168138,
},
["Zornwächter beschwören"] = {
112870,
159005,
184351,
202967,
267995,
360609,
},
["Shadowpan Firework Player Trigger"] = {
112876,
},
["Survival Ring Flame Success Credit"] = {
112877,
},
["Futterdieb"] = {
112879,
140741,
},
["Unsafe Passage: Begin"] = {
112881,
},
["Unsafe Passage: Ambush 1"] = {
112886,
},
["Hozu Trap Smoke Cloud"] = {
112895,
},
["Blut abzapfen"] = {
112896,
274787,
292349,
},
["Kampfring"] = {
112897,
292248,
292293,
297014,
442633,
1227534,
1227590,
},
["Battle Ring Attacker Ping"] = {
112898,
292301,
297015,
312205,
},
["Battle Ring Area"] = {
112899,
},
["Unsafe Passage: Summon Ambusher A"] = {
112900,
},
["Unsafe Passage: Summon Ambusher B"] = {
112901,
},
["Unsafe Passage: Riverblade Volley"] = {
112903,
},
["Defeated Knockback"] = {
112905,
292499,
292506,
},
["Forcecast Defeated Knockback"] = {
112906,
},
["On Kill Proc"] = {
112907,
},
["Battle Ring Sanctuary"] = {
112909,
292465,
},
["+10 Siegpunkte!"] = {
112910,
},
["Salve des Hasses"] = {
112911,
},
["+3 Siegpunkte!"] = {
112912,
},
["+4 Siegpunkte!"] = {
112913,
},
["+5 Siegpunkte!"] = {
112914,
},
["Cancel Battle Ring"] = {
112915,
},
["Unsafe Passage: Arrow Visual"] = {
112916,
},
["Schattenpfütze"] = {
112918,
112929,
181079,
181082,
204345,
221212,
221213,
249469,
355137,
},
["Ungerüstet"] = {
112920,
113969,
113970,
116535,
153464,
},
["Abyssal beschwören"] = {
112921,
112922,
140762,
140763,
157214,
157216,
157899,
157904,
159562,
159569,
159603,
159610,
159613,
159617,
159655,
159656,
159657,
159658,
159659,
159660,
159681,
164508,
170046,
171064,
},
["Unsafe Passage: Summon Ambusher C"] = {
112923,
},
["Unsafe Passage: Summon Ambusher D"] = {
112924,
},
["Terrorwache beschwören"] = {
112926,
112927,
157897,
},
["Köpfender Stoß"] = {
112930,
},
["Ring der Bosheit"] = {
112932,
112933,
112969,
131521,
131522,
},
["Bier speien"] = {
112954,
},
["Carrot Breath Summon"] = {
112956,
},
["Unsafe Passage: Summon Refugees"] = {
112959,
},
["Open Keg Cosmetic"] = {
112960,
},
["Zwirbelwind"] = {
112992,
112993,
},
["Auge der Legion"] = {
112994,
172119,
172120,
172133,
},
["Rolle der Weisheit"] = {
112996,
},
["Unsafe Passage: Arrow Visual Until Canceled"] = {
113008,
},
["Nalas Bericht"] = {
113010,
},
["Inschrift"] = {
113011,
},
["Höllenfeuerpfeile"] = {
113017,
},
["Hund füttern"] = {
113019,
},
["Unsafe Passage: Summon Refugee A"] = {
113026,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 000"] = {
113027,
},
["Eimer mit fleischigem Hundefutter auskippen"] = {
113029,
},
["Trigger Nearby Pandaren Spirit"] = {
113031,
},
["Unsafe Passage: Summon Refugee B"] = {
113032,
},
["Unsafe Passage: Summon Refugee C"] = {
113033,
},
["Unsafe Passage: Summon Refugee D"] = {
113034,
},
["Binan Village Intro Event: Summon Yaungol Invader 000"] = {
113035,
},
["Binan Village Intro Event: Kill Refugee 000"] = {
113036,
},
["Binan Village Intro Event: Kill Yaungol Invader 000"] = {
113038,
},
["Binan Village Intro Event: Summon Binan Warrior 000"] = {
113040,
},
["Unsafe Passage: Force Cast Ambush 1"] = {
113042,
},
["Geheime Inschrift der Schlangenperle"] = {
113044,
127022,
},
["Geheime Inschrift der Kranichschwinge"] = {
113045,
127023,
},
["Geheime Inschrift der Tigerklaue"] = {
113046,
127021,
},
["Geheime Inschrift des Tigerzahns"] = {
113047,
127020,
},
["Geheime Inschrift des Ochsenhorns"] = {
113048,
127024,
},
["Unsafe Passage: Koro's Roll"] = {
113053,
},
["Nebelgänger"] = {
113066,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 001"] = {
113070,
},
["Binan Village Intro Event: Summon Yaungol Invader 001"] = {
113071,
},
["Binan Village Intro Event: Summon Binan Warrior 001"] = {
113077,
},
["Binan Village Intro Event: Kill Refugee 001"] = {
113079,
},
["Binan Village Intro Event: Kill Yaungol Invader 001"] = {
113080,
},
["Rell Nachtwind beschwören"] = {
113088,
},
["Force Demon Creator to Script Cast Points 0"] = {
113093,
},
["Aspekt des Dämonenjägers"] = {
113095,
},
["Unsafe Passage: Cancel Ambusher A Aura"] = {
113096,
},
["Unsafe Passage: Cancel Ambusher B Aura"] = {
113097,
},
["Sitz!"] = {
113106,
},
["Schlafender Hund"] = {
113114,
},
["D'uuurps Cosmetic"] = {
113118,
},
["Arkane Oubliette"] = {
113119,
},
["Teufelsdrache"] = {
113120,
},
["Ancestral Brewmaster Cosmetic"] = {
113124,
114955,
},
["Gebräu erschaffen"] = {
113126,
},
["Unsafe Passage: Help Koro Up"] = {
113142,
},
["Generic Red Cat's Mark"] = {
113145,
},
["Unsafe Passage: GT to Koro"] = {
113146,
},
["Winziger Kokon"] = {
113149,
113151,
113152,
113823,
113824,
},
["Unsafe Passage: Ambush 2"] = {
113153,
},
["Unsafe Passage: Force Cast Ambush 2"] = {
113154,
},
["Unsafe Passage: Summon Ambusher E"] = {
113155,
},
["Unsafe Passage: Summon Ambusher F"] = {
113156,
},
["Unsafe Passage: Waylayer Slide Effect"] = {
113157,
},
["Unsafe Passage: Waylayer Slide Trigger"] = {
113158,
},
["Yaungol Slain"] = {
113161,
},
["Call Out Their Leader: Summon Yaungol War Leader"] = {
113165,
},
["Cancel Generic Quest Invisibility Detection 2"] = {
113166,
},
["Unsafe Passage: Cancel Ambusher E Aura"] = {
113172,
},
["Unsafe Passage: Cancel Ambusher F Aura"] = {
113173,
},
["Walking Target"] = {
113174,
},
["Taucherhelm"] = {
113175,
119689,
203260,
262788,
264846,
276114,
1213473,
},
["Unsafe Passage: Koro's Beatdown"] = {
113189,
},
["Unsafe Passage: Summon Scout Actor"] = {
113191,
},
["Cosmetic - Bloodlust (State Only)"] = {
113192,
},
["Jadewolkenschlange"] = {
113199,
},
["Call Out Their Leader: Area Aura"] = {
113243,
},
["Faction Choice Trigger Spell: Alliance"] = {
113244,
},
["Faction Choice Trigger Spell: Horde"] = {
113245,
},
["Cosmetic - Fire"] = {
113258,
130483,
130492,
150436,
},
["Cosmetic - Smoke"] = {
113259,
185867,
329330,
},
["Generic Dummy Aura"] = {
113262,
114350,
119895,
130282,
131054,
135782,
136526,
143824,
288171,
},
["NPC Indicator"] = {
113270,
},
["Explosiver Schmerz"] = {
113280,
113312,
114882,
},
["Fetzen zusammenfügen"] = {
113282,
},
["Dit Da Jow"] = {
113285,
},
["Hit Medicine: Injured Binan Warrior Healing Tracker"] = {
113311,
},
["Intensität"] = {
113315,
113316,
113394,
246163,
246164,
434254,
1264649,
},
["Bewohner des Glasflossendorfes suchen"] = {
113343,
},
["Betrunken ohnmächtig"] = {
113351,
},
["Into the Wilds: Credit and Item"] = {
113352,
},
["Heilender Splitter"] = {
113354,
},
["Irritierende Schote"] = {
113355,
},
["Launch Quest - Regroup"] = {
113358,
},
["Bücherverbrenner"] = {
113364,
113366,
},
["Yak Statuette Cosmetic"] = {
113365,
},
["Permanent Feign Death (Stun) (No Visual)"] = {
113368,
},
["Into the Wilds: I'm A Spear"] = {
113371,
},
["Nach Gegnern suchen"] = {
113384,
1241971,
},
["Portal Effect: Dawnblossom"] = {
113391,
},
["Harsche Lektion"] = {
113395,
113420,
113473,
124003,
315254,
},
["Archery Target Dummy Vehicle Record"] = {
113399,
114877,
},
["Kill Credit - Peiji Alerage"] = {
113431,
},
["Kill Credit - Toya Flamelager"] = {
113432,
},
["Copy Name"] = {
113435,
},
["Heldenhafte Verteidigung"] = {
113436,
125574,
125575,
125576,
},
["Cosmetic - Monk Blackout Kick (State Only)"] = {
113443,
},
["Mit dem Makel des Zorns behaftet"] = {
113468,
},
["Pilzwachstum"] = {
113499,
154560,
154561,
174532,
174533,
174534,
178951,
},
["Zuckender Schmerz"] = {
113501,
454192,
454193,
},
["Ho-zenkrieger beschwören"] = {
113502,
},
["Jadestoß"] = {
113503,
126949,
},
["Windschwert"] = {
113504,
},
["Boss Emote - Emperor 1"] = {
113527,
},
["Boss Emote - Emperor 2"] = {
113528,
},
["Boss Emote - Emperor 3"] = {
113529,
},
["Boss Emote - Emperor 4"] = {
113530,
},
["Keg on Back"] = {
113532,
},
["Forcecast Player to Summon Flag"] = {
113538,
},
["Golden Lotus Banner, On The Ground"] = {
113540,
},
["Lo Flammenbräu beschwören"] = {
113541,
113834,
},
["Golden Lotus Banner, Erect"] = {
113543,
},
["Golden Lotus Banner Interact Ping"] = {
113556,
},
["Refugee Camp Act II: Begin"] = {
113615,
},
["Brennende Bücher"] = {
113616,
113620,
373919,
390521,
},
["Force Cast - Refugee Camp Act II: Begin"] = {
113617,
},
["Refugee Camp Act II: Ping to Begin"] = {
113619,
},
["Malaria-Infektion"] = {
113624,
},
["Cosmetic - Loot Sparkles (2.00)"] = {
113628,
113994,
115909,
450113,
1304234,
},
["Staub aufsammeln"] = {
113635,
113640,
},
["Großer Drachenodem"] = {
113641,
113653,
113657,
114795,
},
["Knochenwirken"] = {
113647,
},
["Blätterdachhuscher"] = {
113649,
},
["Hunter Commander Controller"] = {
113670,
113688,
},
["Getreidesack"] = {
113671,
130197,
},
["Getreidesack fallenlassen"] = {
113681,
},
["Reger Geist"] = {
113682,
},
["Glühmagenpfefferbrand"] = {
113684,
113698,
},
["Phylakterium zerstört"] = {
113685,
},
["Gewobene Knochenwache beschwören"] = {
113686,
113803,
113820,
113821,
},
["Force Cast Free Mothfighter"] = {
113692,
},
["Boss Emote - Meditation Instruction"] = {
113693,
},
["Fixierter Sprung"] = {
113708,
124112,
},
["In Seide gefangen"] = {
113715,
},
["Ho-zen beschwören"] = {
113716,
113717,
113718,
},
["Hilfreiche Feen"] = {
113720,
114887,
},
["Staggering Shot Dummy"] = {
113725,
},
["Illusionswirbel"] = {
113730,
113737,
113774,
113775,
113808,
114048,
115130,
231622,
},
["Das Düsterfieber"] = {
113732,
},
["Geistübergang"] = {
113735,
184293,
184553,
},
["Weißpfotenfaust"] = {
113736,
},
["Weißpfotenbetäubung"] = {
113738,
},
["Force Cast Summon"] = {
113743,
},
["Ren beschwören"] = {
113744,
},
["Force Cast Summon Ren"] = {
113745,
},
["Abandon Aura"] = {
113748,
},
["Wood Sprite Channel"] = {
113749,
},
["Wasservortex"] = {
113762,
123807,
},
["Rosten"] = {
113763,
113765,
296077,
395755,
432098,
},
["Feuersturmtritt"] = {
113764,
113766,
},
["Das Seil verbrennen"] = {
113771,
},
["Mächtige Beschwörung"] = {
113782,
303679,
},
["Schildwurf"] = {
113783,
174401,
174406,
238038,
238152,
238251,
238303,
238304,
293894,
1262503,
1262504,
1262505,
},
["Crocolisk Frag"] = {
113790,
},
["Zielscheibenwurf"] = {
113791,
},
["Crocolisk Transform"] = {
113793,
},
["Segen des Wassers"] = {
113797,
},
["Water Sprite Channel"] = {
113798,
124134,
},
["Natur revitalisieren"] = {
113804,
113805,
123836,
},
["Zornessturm"] = {
113806,
122302,
123862,
123863,
},
["Anti-Exploit Teleport"] = {
113817,
},
["Falkenschlag"] = {
113826,
401292,
401293,
1315111,
1315115,
},
["Syra Zapfgold beschwören"] = {
113835,
},
["Summon Actors"] = {
113837,
},
["Force Cast Summon Actors"] = {
113839,
},
["Force Cast Summon Syra Alerage"] = {
113840,
},
["Cosmetic - Ready Thrown (Upper Body) Anim Kit"] = {
113841,
},
["Makel des Zorns"] = {
113843,
},
["Perfekter Schuss"] = {
113845,
},
["Verzweiflungstat"] = {
113846,
209258,
},
["Nieder mit den Schwachen"] = {
113847,
},
["Finstere Seele: Instabilität"] = {
113858,
},
["Finstere Seele: Elend"] = {
113860,
},
["Trägt Wertsachen"] = {
113863,
113874,
113875,
113876,
},
["Kunzenritualfunken"] = {
113864,
},
["Verbesserter Knochenschild"] = {
113865,
374715,
},
["Blendgranate"] = {
113866,
195636,
219679,
255645,
271741,
465371,
465372,
465375,
465378,
},
["Kunzen Ritual Beam"] = {
113870,
},
["Rotierende Geister"] = {
113871,
113872,
},
["Talent entfernen"] = {
113873,
127649,
127650,
},
["Kunzen Ritual Area"] = {
113877,
},
["Kunzen Ritual Damage"] = {
113879,
},
["Sha Wall Crawler Despawn Aura"] = {
113887,
},
["Unsafe Passage: Arrow Visual Until Canceled (NE)"] = {
113888,
},
["Unsafe Passage: Arrow Visual Until Canceled (TA)"] = {
113889,
},
["Funken treten"] = {
113891,
},
["Taxi: Glassfin Village to Dawnblossom"] = {
113893,
},
["Feuerwerk platzieren"] = {
113897,
},
["0 grüne Aufladungen"] = {
113930,
},
["0 violette Aufladungen"] = {
113931,
},
["Kanone bereitmachen"] = {
113933,
},
["Carrying Treasure Cancel"] = {
113940,
},
["Eintopf erschaffen"] = {
113950,
},
["Gold fallenlassen"] = {
113951,
113954,
113956,
},
["Macht ein Nickerchen"] = {
113955,
},
["Verteidiger der Kranichschwingen inspirieren"] = {
113958,
},
["Crane Temple - Transform to Haunt of Despair"] = {
113960,
},
["Wail of Despair Effect"] = {
113961,
},
["Federhaken"] = {
113967,
},
["Pandarisches Teeservice"] = {
113968,
},
["Pandarisches Brettspiel"] = {
113971,
},
["Zwillingsbierkrüge des Brauvaters Quan Tou Kuo"] = {
113972,
},
["Gehstock des Brauvaters Ren Yun"] = {
113973,
},
["Leeres Fässchen des Brauvaters Xin Wo Yin"] = {
113974,
},
["Verzierter Bronzespiegel"] = {
113975,
},
["Begräbnisfigurine aus Porzellan mit Goldintarsien"] = {
113976,
},
["Medizindöschen"] = {
113977,
},
["Perle von Yu'lon"] = {
113978,
},
["Standarte von Niuzao"] = {
113979,
},
["Schirm von Chi-Ji"] = {
113980,
},
["Speer von Xuen"] = {
113981,
},
["Fesseln der Rebellion"] = {
113982,
},
["Gesprungener Runenstein der Mogu"] = {
113983,
},
["Arm aus Terrakotta"] = {
113984,
},
["Versteinerte Peitsche aus Knochen"] = {
113985,
},
["Insigne des Donnerkönigs"] = {
113986,
},
["Edikte des Donnerkönigs"] = {
113987,
},
["Eisenamulett"] = {
113988,
},
["Brandeisen eines Kriegsherren"] = {
113989,
},
["Mogumünze"] = {
113990,
},
["Verschlissenes Kassenbuch eines Architekten"] = {
113991,
},
["Qilenstatuette"] = {
113992,
130486,
},
["Anatomische Puppe"] = {
113993,
130505,
},
["KLICK MICH!"] = {
113995,
},
["Geheul der Verzweiflung"] = {
113998,
},
["Durchstechender Wurf"] = {
114004,
114017,
114020,
114021,
114086,
114087,
},
["Rüstungshieb"] = {
114011,
},
["Erwartung"] = {
114015,
344994,
},
["Auf die Hörner nehmen"] = {
114016,
114019,
114031,
178948,
187406,
},
["Verhüllender Nebel"] = {
114018,
115834,
115851,
115855,
262176,
264521,
264599,
264888,
275302,
297000,
297001,
297095,
360316,
471143,
},
["Statue werfen"] = {
114022,
},
["Üble Wunde"] = {
114026,
115774,
140274,
334960,
368651,
},
["Houndmaster Controller Aura"] = {
114027,
},
["Qu-Mo-Maske"] = {
114033,
},
["Oubliette-Erschöpfung"] = {
114034,
},
["Houndmaster Controller, Dog Pause"] = {
114036,
},
["Qu-Mo-Maske tragen"] = {
114037,
},
["Exorzismus der Manifestation des Zorns"] = {
114040,
},
["Houndmaster Controller, Transition Pause"] = {
114041,
},
["Houndmaster Controller, Death Pause"] = {
114042,
},
["Aszendenz"] = {
114049,
114050,
114051,
114052,
115396,
147059,
163296,
173160,
191475,
191478,
344548,
386733,
453575,
455394,
457594,
458502,
458503,
458524,
458525,
458573,
463003,
463059,
463095,
467263,
1219480,
1239336,
1252197,
},
["Gummitang"] = {
114054,
114058,
114060,
120013,
},
["Clear Voids"] = {
114055,
},
["Blutige Sauerei"] = {
114056,
114084,
160247,
272554,
315261,
381626,
},
["Soulflame Visual"] = {
114057,
},
["Wundersame Schnelligkeit"] = {
114061,
114062,
},
["Flag Tracking Quest"] = {
114063,
118463,
234985,
267190,
278028,
286719,
300760,
302967,
302968,
302969,
302970,
346867,
371096,
423387,
423883,
425628,
425629,
425630,
425631,
428497,
428498,
428499,
428501,
428502,
428503,
428504,
428505,
428506,
428507,
431951,
432951,
447279,
1215022,
1246760,
1292545,
1294673,
1298241,
1298242,
},
["Clear Tracking Quest"] = {
114064,
129834,
},
["Yak reiten"] = {
114065,
114793,
305782,
},
["Yak waschen"] = {
114067,
},
["Force Cast Wash Yak"] = {
114068,
},
["Post Haste"] = {
114071,
},
["Frischer Kiefernduft"] = {
114072,
},
["Bone Cosmetic"] = {
114076,
114077,
},
["RIESIGE, GROSSE ZÄHNE!"] = {
114078,
114080,
114109,
},
["Erholsame Nebel"] = {
114083,
294020,
},
["Vicious Streak"] = {
114085,
},
["Windpeitsche"] = {
114089,
118339,
147051,
},
["Dunkelmond-Kaninchen"] = {
114090,
},
["Windpeitsche (Schildhand)"] = {
114093,
},
["Yak beschwören"] = {
114096,
306530,
306559,
},
["Seele des Waldes"] = {
114107,
114108,
114113,
158476,
158477,
158478,
168250,
168255,
},
["Entführtes Yak beschwören"] = {
114115,
},
["Cosmetic - Rope (Breath -> LeftHand, Demon Creator)"] = {
114116,
},
["Affentheater"] = {
114117,
114140,
213472,
},
["Quest - Jade Forest (Gauging Our Progress: Shokia Credit)"] = {
114127,
},
["Quest - Jade Forest (Gauging Our Progress: Kiryn Credit)"] = {
114136,
},
["Yakangriff"] = {
114137,
},
["Quest - Jade Forest (Gauging Our Progress: Rivett Credit)"] = {
114138,
},
["Kochender Blutdurst"] = {
114141,
114148,
114155,
},
["Ausbrechende Zornmasse"] = {
114146,
},
["Kraftaufladung"] = {
114147,
225101,
},
["Klatscher"] = {
114149,
},
["Abandon Quest Spell"] = {
114151,
},
["Unbeugsamer Geist"] = {
114154,
1256763,
1256765,
},
["Summon Jombo Exposition"] = {
114156,
},
["Hammer des Lichts"] = {
114158,
114918,
114919,
122773,
135517,
158402,
158411,
158412,
160420,
160426,
215382,
215383,
414966,
427441,
427453,
429826,
1217116,
1235934,
1246643,
},
["Lernen"] = {
114159,
1295508,
},
["Quest - Jade Forest (Gauging Our Progress: Riko Credit)"] = {
114161,
},
["Heiliges Prisma"] = {
114165,
114852,
114862,
114870,
114871,
121551,
121552,
},
["So Much Fury: Pool of Fury 01"] = {
114167,
},
["Herde gesalbter Yaks beschwören"] = {
114169,
114501,
},
["Yakhirte"] = {
114171,
114534,
},
["Lache des Zorns"] = {
114172,
},
["Despawn Anointed Yak Herd"] = {
114173,
},
["Gerinnung"] = {
114176,
1304666,
},
["Meat Graft Death"] = {
114177,
},
["Fleischtransplantat"] = {
114178,
},
["Flesh Horror Suicide"] = {
114179,
},
["So Much Fury: Pool of Anger 04"] = {
114180,
},
["Zusammenschlagen"] = {
114184,
116121,
},
["Scharlachroter Schutz"] = {
114185,
114219,
},
["Ride Vehicle Seat 1"] = {
114186,
},
["Seat 2 Despawn"] = {
114188,
},
["Lilian Voss Intro Beam Left"] = {
114194,
},
["So Much Fury: Cosmetic Beam to Jinyu Consumables"] = {
114195,
},
["Jade tragen"] = {
114196,
},
["Lilian Voss Intro Beam Right"] = {
114199,
},
["Lilian Voss Intro Beam Center"] = {
114200,
},
["Intro Gandling Channel"] = {
114201,
},
["Skelett Beschwören"] = {
114202,
},
["So Much Fury: Cosmetic Shadowbolt to Fury Leviathan"] = {
114204,
},
["Schädelbanner"] = {
114206,
385348,
385377,
},
["Wie der gesalbte Blitz"] = {
114208,
},
["Überwältigender Moschusgeruch"] = {
114209,
},
["Taxi: Serpent's Spine to Statue Top"] = {
114210,
},
["Taxi: Statue Top to Serpent's Spine"] = {
114211,
},
["Aufbäumen"] = {
114215,
},
["Binan Village: Area Trigger A Talk Controller Aura"] = {
114217,
},
["Taxi Spline - Fort Grookin to Ka Pao Rise"] = {
114218,
},
["Binan Village: Area Trigger E Talk Controller Aura"] = {
114220,
},
["Dummy Summon"] = {
114221,
},
["Binan Village: Area Trigger Mayor Talk Controller Aura"] = {
114224,
},
["Intro Ending"] = {
114225,
},
["Lilian Cosmetic"] = {
114231,
},
["Jadelieferung"] = {
114233,
},
["Binan Village: Area Trigger G Talk Controller Aura"] = {
114240,
},
["Binan Village: Area Trigger Apothecary Talk Controller Aura"] = {
114244,
},
["Erbstück platzieren"] = {
114245,
},
["Cosmetic Channel"] = {
114252,
145431,
145479,
147392,
147449,
151839,
164714,
231433,
287547,
337217,
1225822,
1252439,
1252446,
1255201,
1271695,
1271696,
1271697,
},
["Pre-Battle Meditation Initialize"] = {
114253,
},
["Die Stunde ist beendet"] = {
114254,
},
["Kun-Lai Pass: Area Trigger Commander Talk Controller Aura"] = {
114256,
},
["Hund rufen"] = {
114259,
114260,
114390,
124927,
},
["Jinyu Mere: Area Trigger Questgivers Talk Controller Aura"] = {
114261,
},
["Leiche wiederbeleben"] = {
114262,
},
["Boss Hungry Dog"] = {
114265,
},
["Überwältigende Schuld"] = {
114272,
362481,
},
["Shaessenz beschwören"] = {
114273,
},
["Essence of Sha Spawn Effect"] = {
114275,
},
["Essence of Sha Transform"] = {
114276,
},
["So Much Fury: Fury Leviathan Dies"] = {
114277,
},
["Treantgestalt"] = {
114282,
176295,
201171,
},
["Schmerzende Ohren"] = {
114283,
},
["Hopper Anim Replacement Set"] = {
114284,
},
["Schandmaul"] = {
114285,
126195,
130311,
1265813,
1307124,
},
["Blinking Explosion Cosmetic"] = {
114287,
114289,
},
["Munition platzieren"] = {
114288,
},
["Blinking Explosion Fuse"] = {
114290,
},
["Explosives Bräu"] = {
114291,
116027,
441518,
},
["Kampfziege beschwören"] = {
114292,
114294,
},
["Gravity Well Pet Trigger"] = {
114293,
},
["Pure Energie"] = {
114297,
},
["Tesla Arcs"] = {
114298,
114303,
114304,
},
["Cosmetic - Stunned Sleep (Sleep Anim with Stun Head)"] = {
114305,
},
["Sha Haunt Missile Impact"] = {
114306,
},
["Sha-Geschoss"] = {
114307,
128790,
},
["Player Summon Paos"] = {
114315,
},
["Cosmetic - Heal (Kneeling)"] = {
114325,
},
["Spirit Camo"] = {
114326,
},
["Griff der Jade"] = {
114331,
},
["Orakeltafel"] = {
114332,
114348,
},
["Emperor's Omen: Reveal Panel 1"] = {
114334,
},
["Emperor's Omen: Reveal Panel 2"] = {
114335,
},
["Detect Quest Invis 5"] = {
114336,
},
["Detect Quest Invis 6"] = {
114337,
},
["Abgang!"] = {
114342,
114345,
},
["Jade Mines Arrival Event: Dust Explosion Effect"] = {
114343,
},
["Jade Mines Arrival Event: Dust Explosion Trigger"] = {
114344,
},
["Monkey Idol: Explode Idol 001"] = {
114346,
},
["Dont Shrink Me Again"] = {
114347,
},
["Hopling Summoner 1"] = {
114351,
114352,
},
["Hopling Summoner 2"] = {
114353,
114354,
},
["Hopling Summoner 3"] = {
114356,
114357,
},
["Hopling Summoner 4"] = {
114358,
114359,
},
["Hopling Summoner 5"] = {
114360,
114361,
},
["So Much Fury: Pool of Anger 05"] = {
114362,
},
["Hopper Summoner (Explosive)"] = {
114363,
114364,
},
["Hoptallus Keg Scene"] = {
114366,
},
["Hoptallus Screech Sound"] = {
114367,
},
["Summon Pao 01"] = {
114375,
},
["Pa Pao Transform 01"] = {
114383,
},
["Flammengeboren"] = {
114384,
114447,
},
["Kohlensäuresättigung"] = {
114386,
115003,
116162,
116164,
116168,
116170,
},
["Summon Pao 02"] = {
114387,
},
["Summon Pao 03"] = {
114388,
},
["Sha Ping Paos"] = {
114389,
},
["Pao Kills Sha"] = {
114392,
},
["Scouting Report 02: Anduin Credit"] = {
114396,
},
["Brennender Kerzenleuchter"] = {
114399,
},
["Schwarze Kerze"] = {
114400,
114411,
114412,
114473,
},
["Binan Village: Area Trigger Admiral Taylor Talk Controller Aura"] = {
114402,
},
["Leerententakel"] = {
114404,
131037,
131038,
131039,
189421,
245049,
250834,
250846,
250848,
251285,
277595,
277597,
277652,
277654,
277655,
312720,
369063,
453395,
473288,
1250691,
1269866,
1269878,
},
["Binan Village: Area Trigger General Nazgrim Talk Controller Aura"] = {
114405,
},
["Aufsteigende Flamme"] = {
114410,
114435,
428603,
},
["Meditation Beam"] = {
114420,
},
["Pei-Back: GT to Huanying"] = {
114421,
},
["Unkrautfeind"] = {
114429,
},
["Sporen pflanzen"] = {
114430,
},
["Den Hof pflegen"] = {
114431,
114483,
114624,
},
["Pei-Back: Cancel Spiritbound"] = {
114433,
},
["Clear Auras (Subset)"] = {
114436,
},
["Killl Credit"] = {
114437,
},
["Boss Emote - Cinematic"] = {
114438,
},
["Kerze werfen"] = {
114439,
211956,
},
["Pei-Back: GT to Pei-Zhi"] = {
114440,
},
["Geworfenes Dynamit"] = {
114443,
},
["Cosmetic - Smoking Corpse (Chest)"] = {
114444,
},
["Rising Flame Visual 2"] = {
114445,
114446,
},
["Magenverstimmung"] = {
114448,
},
["Tanzende Klingen"] = {
114449,
391683,
391688,
458120,
458125,
},
["Magenverstimmung kurieren"] = {
114450,
},
["Cosmetic - On Fire"] = {
114452,
},
["Summon Ox Cart, Farmlands -> Temple"] = {
114453,
},
["Summon Ox, Farmlands -> Temple"] = {
114454,
},
["Klingenstakkato"] = {
114456,
217221,
217222,
217226,
221866,
221867,
221876,
222543,
222596,
222600,
222604,
222605,
222615,
222670,
222686,
222688,
222690,
257870,
257871,
280293,
280295,
},
["Verdächtige Fußspuren identifiziert"] = {
114457,
},
["Blubberblasen"] = {
114458,
114459,
168922,
},
["Totem des Sturms beschwören"] = {
114462,
127011,
},
["Schaumwall"] = {
114466,
114467,
},
["Schaumig"] = {
114468,
114470,
442117,
442122,
},
["Krabben"] = {
114471,
},
["Klingenbewehrte Bastion"] = {
114472,
114476,
},
["Flackernde Flamme"] = {
114474,
203949,
393308,
},
["Wachshaut"] = {
114479,
},
["Gewinnendes Lächeln"] = {
114480,
},
["Idle Anim Dummy"] = {
114485,
},
["Arbeiten"] = {
114486,
186310,
189193,
255134,
263194,
421496,
421499,
425779,
446029,
453055,
1227346,
1260503,
1278125,
1286545,
1297042,
1303769,
},
["Flying Kick Targeting"] = {
114495,
},
["Kutsche ergreifen"] = {
114496,
},
["Glassfin Village War Prep"] = {
114497,
},
["Tigerbombe: REFLEKTIEREN!"] = {
114498,
},
["Tiger Bomb Interact Summon"] = {
114499,
},
["Weed War II: Training Complete"] = {
114503,
},
["Auf Murmeltier springen"] = {
114505,
},
["Pest Problems: Summon Marmot N"] = {
114507,
},
["Pest Problems: Summon Marmot S"] = {
114508,
},
["Pest Problems: Summon Insects N"] = {
114509,
},
["Pest Problems: Summon Insects S"] = {
114510,
},
["Pest Problems: Get Sprayed"] = {
114511,
},
["[DNT] Quest Complete: A Fizzy Fusion TRACKER"] = {
114513,
},
["Entlaufenen Hund beschwören"] = {
114514,
},
["Der Jutesegen"] = {
114516,
128081,
},
["Ungezieferprobleme"] = {
114517,
114573,
},
["Pest Problems: Summon Marmot Close"] = {
114523,
},
["Pest Problems: Get Sprayed Visual"] = {
114525,
},
["Hammer Cosmetic"] = {
114530,
114531,
114532,
114533,
},
["Räucherwerk für die Reise"] = {
114535,
},
["Grummelessenz"] = {
114536,
},
["[DNT] Quest Complete: Fun for the Little Ones TRACKER"] = {
114539,
},
["Burlap Trail Ambush pull"] = {
114544,
},
["Bierblitz"] = {
114548,
115650,
115651,
115652,
116155,
118104,
147345,
},
["Hopper Summoner (Hammer)"] = {
114553,
114554,
},
["Wachhund beschwören"] = {
114555,
},
["Fegefeuer"] = {
114556,
123982,
235308,
},
["Totemischer Sturm"] = {
114562,
},
["Tank Target Summon Trigger"] = {
114563,
},
["Tank Target Summon"] = {
114564,
},
["Kanone der Dicken Bessa"] = {
114565,
114568,
},
["Totem des Sturms"] = {
114569,
114675,
127010,
210651,
210652,
262396,
262397,
304673,
382765,
},
["Im Visier der Kriegsmaschine"] = {
114570,
},
["Pest Problems: Training Complete"] = {
114575,
},
["Melone werfen"] = {
114576,
114593,
294510,
},
["Melone beschwören"] = {
114577,
},
["Heranstürmen"] = {
114578,
114579,
114589,
},
["Brennende Schriftrolle"] = {
114580,
127401,
127403,
},
["Teleport to Scenario Start"] = {
114583,
},
["Staubiger Fleck"] = {
114584,
},
["Yoons Gift"] = {
114586,
},
["Fungs Drachen"] = {
114587,
},
["Lightning Channel [BACKUP]"] = {
114588,
},
["Melone einsetzen"] = {
114590,
},
["Gauntlet Spell"] = {
114595,
},
["Clear Gauntlet Spell"] = {
114596,
},
["Sha-Kreischen"] = {
114599,
122527,
},
["Meister Shang Xis Opfergabe"] = {
114600,
},
["Final Event Aura"] = {
114606,
},
["Cancel Final Event Aura"] = {
114607,
},
["Move to First Cairn"] = {
114609,
},
["Die Flamme des Meisters"] = {
114610,
},
["Flamme der Meisters erschaffen"] = {
114611,
},
["Jasminräucherwerk"] = {
114612,
},
["The Master's Flame, Cosmetic"] = {
114613,
},
["Silbersalbeiräucherwerk"] = {
114618,
114619,
127769,
127771,
},
["Glassfin Village Training Ping"] = {
114622,
},
["Create Spicemaster Jin Jao's Payment"] = {
114623,
},
["Create Trader Jambeezi's Payment"] = {
114625,
},
["Create Innkeeper Lei Lan's Payment"] = {
114627,
},
["Lolo Lios Bezahlung erschaffen"] = {
114628,
},
["Money Matters: Threatening Stance"] = {
114630,
},
["Farmhand Freedom: Summon Yaungol Overseer"] = {
114631,
},
["Heilräucherwerk"] = {
114632,
},
["Wütend machendes Räucherwerk"] = {
114633,
},
["Sha Can Awe: Summon Anduin Guardian"] = {
114640,
132342,
},
["Aura der Hoffnung"] = {
114644,
1289629,
},
["Geisterhafter Blick"] = {
114646,
114650,
},
["Waldheilmittel"] = {
114648,
},
["Waldheilmittel erhalten"] = {
114649,
},
["Ausbruch der Hoffnung"] = {
114651,
},
["Entlaufene Henne"] = {
114652,
},
["Round 'Em Up: Interaction Spell"] = {
114653,
},
["Watery Illusion Removed"] = {
114655,
},
["Fiery Illusion Removed"] = {
114656,
},
["Gefangenes Yak"] = {
114661,
},
["Blanches Elixier der Erfrischung"] = {
114663,
121951,
122076,
},
["Round 'Em Up: Area Trigger Dummy"] = {
114665,
},
["Verirrte Henne abliefern"] = {
114667,
},
["Huhn einsammeln"] = {
114668,
},
["Liebestollen Gockel untertunken"] = {
114669,
},
["Liebestoller Gockel"] = {
114670,
},
["Wildes Huhn rausschmeißen"] = {
114671,
},
["Wildes Präriehuhn"] = {
114672,
},
["Hühnersprung"] = {
114673,
},
["Storm Totem Passive"] = {
114674,
},
["Verkleidetes Murmeltier bloßstellen"] = {
114676,
},
["Getarntes Murmeltier"] = {
114677,
},
["Chicken Chasing: Create Chicken"] = {
114678,
},
["Taxi Spline - Glassfin Village to Ka Pao Rise"] = {
114679,
},
["Flame Spout Shadow"] = {
114688,
},
["Säurebombe"] = {
114697,
115110,
115455,
115457,
115458,
330496,
448675,
448678,
448679,
448722,
449839,
449848,
451994,
452027,
454000,
},
["Honigblattunruhestifter beschwören"] = {
114698,
},
["New Holy Hand Grenade of the Resistance"] = {
114706,
},
["Cosmetic - Chef's Hat visual for Yaungol"] = {
114707,
},
["Percent Stat Buff"] = {
114708,
},
["Forcecast Summon Amberleaf Troublemaker"] = {
114710,
},
["Stamina Buff"] = {
114713,
},
["Gegrilltes Ebenenfalkenbein"] = {
114714,
},
["Apfelbeerenfusel"] = {
114715,
},
["Angriffskraftstärkung"] = {
114716,
},
["Zaubermachtstärkung"] = {
114717,
},
["Tempostärkung"] = {
114719,
},
["Melee and Ranged Haste Percent"] = {
114720,
},
["Crit Buff"] = {
114721,
160292,
},
["Mastery Buff"] = {
114722,
},
["Vehicle: Hide Self and Passengers (Invis 1)(Broke)"] = {
114723,
},
["Spell Damage % Taken Debuff"] = {
114724,
},
["Reduce Armor 12 % Debuff"] = {
114727,
},
["Damage Taken % Debuff"] = {
114729,
},
["Reduce Damage Dealt Percent Debuff"] = {
114730,
},
["Reduce Cast Speed Percent Debuff"] = {
114732,
},
["Explodierendes Ölfass"] = {
114737,
114890,
123767,
},
["Disable Gift Dailies"] = {
114741,
},
["Braurücken"] = {
114742,
},
["Flamme des Meisters stehlen"] = {
114746,
},
["Wascally Werming: Grab Root Vegetable"] = {
114747,
},
["Chi-Ji Despair Beam Effect"] = {
114748,
},
["Wascally Werming: Eat Root Vegetable"] = {
114749,
},
["Chi-Ji Despair Beams Trigger"] = {
114750,
},
["Meisterlicher Heiltrank"] = {
114752,
},
["Entweihtes Öl"] = {
114761,
127562,
127563,
},
["Transmutieren: Chrysokoll"] = {
114766,
},
["Transmutieren: Dioptas"] = {
114767,
},
["Meisterlicher Manatrank"] = {
114775,
},
["Transmutieren: Aragonit"] = {
114776,
},
["Transmutieren: Kunzit"] = {
114777,
},
["Transmutieren: Goldberyll"] = {
114778,
},
["Trank des Glücks"] = {
114779,
135855,
},
["Transmutieren: Lebendiger Stahl"] = {
114780,
},
["Transmutieren: Bergkristall"] = {
114781,
},
["Transmutieren: Trilliumbarren"] = {
114783,
},
["Transmutieren: Rubellit"] = {
114784,
},
["Tuffi beschwören"] = {
114788,
},
["Zwitschernder Singvogel"] = {
114789,
},
["Heulsusentränen"] = {
114791,
},
["Ho-zen-Heulsuse"] = {
114792,
},
["Pandarenharke"] = {
114796,
},
["Polyformsäure"] = {
114800,
124293,
124294,
124295,
124934,
},
["Luftakrobatentritt"] = {
114805,
},
["Lodernde Fäuste"] = {
114807,
114808,
452134,
452136,
},
["Bläschen sprühen"] = {
114811,
},
["Polyformsäureangriff"] = {
114821,
},
["Shen-zin Su's Turtle Head Emerged"] = {
114825,
},
["Serenade des Singvogels"] = {
114826,
},
["Staubiger Selbstmord"] = {
114827,
},
["Cancel Uniform"] = {
114839,
},
["Round 'Em Up: Flavor Yak Rope Channel"] = {
114840,
255536,
},
["Ruf der Verzweiflung"] = {
114849,
},
["Call of Despair Effect"] = {
114850,
},
["Exploding Shot Ground Impact"] = {
114853,
},
["Call of Despair Target Picker [DNT]"] = {
114856,
},
["Exploding Shot Ground"] = {
114861,
},
["Trank der brutalen Gewalt trinken"] = {
114874,
},
["Treibstoffbehälter"] = {
114875,
},
["Archery Target Dummy Ride Vehicle"] = {
114878,
},
["Falkenreißer"] = {
114881,
},
["Quest Turn-In"] = {
114883,
},
["See Shen-zin Su's Turtle Head Emerged"] = {
114885,
},
["See Shen-zin Su's Turtle Head Emerge"] = {
114888,
},
["Stone Bulwark Totem Passive"] = {
114889,
},
["See Shen-zin Su's Turtle Head Look Left"] = {
114892,
},
["Steinernes Bollwerk"] = {
114893,
164597,
166584,
169732,
395871,
462844,
},
["Daggin bezaubern"] = {
114894,
},
["Launch Quest - Yakity Yak"] = {
114895,
117769,
},
["General Trigger to Shen-zin Su + Talk Anim 0"] = {
114898,
},
["End Honorable Combat"] = {
114901,
},
["Flame Thrower Cosmetic"] = {
114902,
},
["Cosmetic Flames"] = {
114904,
114905,
114910,
160132,
},
["Rennen"] = {
114907,
149669,
265531,
286032,
286061,
286062,
377560,
381455,
381533,
381539,
381540,
382177,
382488,
386383,
387551,
387797,
395101,
395124,
395126,
395127,
395128,
395698,
395701,
395702,
398031,
400188,
400197,
401166,
403199,
405111,
405223,
406264,
406490,
407007,
407012,
407016,
409880,
413676,
414424,
414534,
414881,
414882,
415042,
415043,
415232,
417342,
417349,
418283,
420350,
420353,
426043,
426044,
439335,
466411,
471634,
471914,
473873,
1285129,
1285569,
1285727,
},
["Tempo des Tigers"] = {
114909,
},
["Chow Farmstead: Area Trigger Farmer Chow Talk Controller Aura"] = {
114912,
},
["Zeug zertrümmern"] = {
114914,
},
["Netherorkan"] = {
114923,
114954,
114956,
},
["Serpent's Spine Post Apacolypse"] = {
114926,
},
["Cosmetic Earthquake (10s)"] = {
114928,
},
["Blähbräu"] = {
114929,
},
["Schaumiges Bräu"] = {
114931,
140393,
},
["Hefiges Bräu"] = {
114932,
},
["Schaumiges Bier"] = {
114933,
119418,
},
["Die Jutelösung"] = {
114935,
},
["Heroic Transition"] = {
114936,
120193,
},
["Player Farm - Plot 1 Guardian Aura"] = {
114937,
},
["Player Farm - Plot 2 Guardian Aura"] = {
114938,
},
["Heilungsflut"] = {
114941,
114942,
127942,
127944,
143477,
143478,
145556,
145557,
146725,
146726,
146754,
146755,
270495,
270496,
},
["Freeze Anim (Ready 2H)"] = {
114946,
},
["Freeze Anim (Ready 2HL)"] = {
114947,
},
["Leichenhaufen"] = {
114951,
320857,
321108,
334119,
334182,
335007,
335008,
1287896,
},
["Räucherwerk entzünden"] = {
114957,
442244,
1270474,
1300835,
},
["Freeze Anim (Combat Wound)"] = {
114958,
},
["Freeze Anim (Stun)"] = {
114959,
},
["Räucherwerk: Brennende Jute"] = {
114960,
114961,
},
["Player Farm - Tutorial Quest - Getting the Seeds"] = {
114968,
},
["Belebt"] = {
114969,
202251,
205650,
208870,
},
["A Zandalari Troll?: Soulraiser's Channel"] = {
114970,
},
["Tiger Bomb Target Picker"] = {
114981,
},
["Windböen"] = {
114994,
123633,
124069,
171471,
171475,
171476,
200908,
266015,
417368,
1291181,
1292812,
1292813,
1292814,
},
["Zorn der Natur"] = {
114997,
154058,
168040,
169574,
169575,
176264,
179119,
179120,
182627,
182654,
207674,
215099,
219275,
332350,
332351,
354161,
354163,
364931,
372381,
381655,
420334,
423719,
423862,
423863,
470478,
474150,
1214234,
1244494,
1244503,
1244507,
1244508,
1244560,
1245118,
1245143,
1245149,
1258976,
},
["Fackelbeleuchtung"] = {
114998,
},
["Erdrückenden Hass beschwören"] = {
115002,
},
["Debuff Spam Test"] = {
115005,
},
["Ho-zenwut"] = {
115006,
},
["Chitorpedo"] = {
115008,
118600,
118601,
119085,
119539,
},
["Energiefokussierung"] = {
115009,
115433,
},
["Griff des Hasses"] = {
115010,
},
["Packerpaket aufheben"] = {
115011,
},
["Packer Interact"] = {
115012,
},
["Sumpfkracher"] = {
115013,
},
["Tödliche Sporen"] = {
115016,
116612,
},
["Sumpfgas"] = {
115017,
116560,
128101,
128102,
135494,
135495,
135496,
154612,
154613,
154615,
},
["Aufgeladene Berührung"] = {
115020,
115021,
1236132,
1236161,
1236277,
1241242,
},
["Raigonn reiten"] = {
115022,
115023,
115085,
},
["Makelloses Kranichei"] = {
115027,
},
["Eins Überziehen"] = {
115028,
},
["Öl anzapfen"] = {
115029,
117812,
117814,
},
["Reittiergestalt"] = {
115034,
210053,
},
["Ling-Tings Kräuterreise"] = {
115037,
},
["Golden Verming Caught"] = {
115038,
},
["Erde zerschmettern"] = {
115039,
122142,
122143,
122144,
122145,
122146,
268078,
268079,
268216,
268218,
268219,
272758,
272759,
404780,
404938,
404962,
},
["Ho-zenschlag"] = {
115041,
},
["Mogujia: Area Trigger Bao Jian Talk Controller Aura"] = {
115042,
},
["Kill Credit - Pristine Crane Egg"] = {
115044,
},
["Player Farm - Tutorial Quest - Harvest"] = {
115047,
},
["Player Farm - Tutorial Quest - General Trigger to Yoon"] = {
115049,
},
["Great Wall Boss 3 Add Spawn Periodic Effect"] = {
115051,
},
["Great Wall Boss 3 Add Spawn Periodic Trigger"] = {
115052,
},
["Player Farm - Tutorial Despawn Growing Cabbages"] = {
115053,
},
["Explosiv"] = {
115055,
155612,
158371,
170518,
412651,
412652,
412653,
412662,
469987,
1239166,
1241182,
},
["Hammerbräuschlag"] = {
115058,
115075,
},
["Player Farm - Tutorial Summon Ripe Cabbage"] = {
115061,
},
["Simp-L-WAX-Grünkohl ernten"] = {
115063,
},
["Gesang des Schlammsehers"] = {
115065,
},
["Player Farm - Tutorial Crop Loot - Tutorial Cabbage"] = {
115067,
},
["Spontanverteilung"] = {
115068,
},
["Staffeln"] = {
115069,
124255,
322522,
324393,
},
["A Zandalari Troll?: Ribbon of Souls Fountain"] = {
115071,
},
["Schadensumleitung"] = {
115072,
115129,
122400,
122405,
123367,
322101,
322102,
322104,
344939,
451968,
},
["Brennender Mut"] = {
115079,
},
["Wilde Klaue"] = {
115083,
115355,
126105,
126106,
385824,
},
["Mount Speed Mod: 40% Ground Speed"] = {
115084,
},
["Wütendes Gift"] = {
115087,
},
["Sparkles Visual"] = {
115088,
},
["Player Farm - Criteria Debug - 00 All Untilled Soil"] = {
115089,
},
["Angsterfüllt um sich schlagen"] = {
115093,
},
["Manifestation der Angst beschwören"] = {
115094,
},
["Wasser entziehen"] = {
115097,
124667,
170840,
170849,
394345,
394348,
},
["Chiwelle"] = {
115098,
132463,
132464,
132466,
132467,
173527,
173545,
282354,
282370,
282371,
282372,
282373,
283776,
283958,
283959,
283962,
283965,
450380,
450391,
},
["Blanche's Boomer Brew Power Button"] = {
115101,
},
["Summon Shazboodle Exposition 001"] = {
115102,
},
["Erfahrenen Bergführer beschwören"] = {
115115,
},
["Gefallenen Kreuzfahrer wiederbeleben"] = {
115139,
115140,
},
["Creature Spawner - Flying Mantids"] = {
115141,
115142,
},
["Panda Archer Instakill Flying Mantid"] = {
115146,
128514,
},
["Machterfüllende Geister beschwören"] = {
115147,
},
["Summon Spirits Visual Periodic"] = {
115149,
},
["Summon Spirits Effect"] = {
115150,
154272,
},
["Erneuernder Nebel"] = {
115151,
119607,
119611,
126608,
127735,
144080,
147769,
347561,
387999,
448430,
1238851,
1242480,
},
["Wassertanz"] = {
115152,
115153,
},
["Schadensverzögerung"] = {
115155,
},
["Machterfüllender Geist"] = {
115157,
},
["Wirbelschlitzen"] = {
115160,
115161,
},
["Permanent Feign Death (Drowned Anim Kit + Stun)"] = {
115162,
},
["See Momo at Serpent's Spine"] = {
115171,
},
["Beruhigender Nebel"] = {
115175,
117899,
125759,
129952,
131121,
131572,
132218,
165129,
165510,
172826,
193778,
198533,
209195,
209525,
248887,
260170,
328283,
344239,
1260617,
1268958,
},
["Zenmeditation"] = {
115176,
209153,
328682,
},
["Taxi Spline - Serpent's Spine to VotFW"] = {
115177,
},
["Momo Appears"] = {
115179,
},
["Benebelnde Dämpfe"] = {
115180,
116330,
118022,
336096,
},
["Klauenansturm"] = {
115183,
},
["Furchtsphäre"] = {
115187,
115188,
},
["Vergiftungsschock"] = {
115195,
},
["Force Cast See Momo"] = {
115200,
},
["Monkey Idol Ritual Beam"] = {
115201,
115572,
115699,
},
["Stärkendes Gebräu"] = {
115203,
120954,
122498,
201318,
243435,
292300,
325208,
388917,
458604,
},
["Ho-zen-Schamanen opfern"] = {
115206,
115256,
115257,
},
["Force Cast See Jade Serpent Ride"] = {
115207,
},
["Monkey Idol: Summon Hozen 001"] = {
115208,
},
["Furchtsphären"] = {
115211,
},
["Sehnenschnitt"] = {
115217,
},
["Hydrolance Precast"] = {
115220,
},
["Flüchtling beschwören"] = {
115221,
115223,
115230,
115267,
115285,
},
["Desorientiert"] = {
115226,
167831,
207342,
229600,
242085,
256050,
261435,
339683,
354330,
376392,
382025,
385185,
1243388,
1243389,
},
["Hydrolance Precast Top"] = {
115227,
},
["Sha Trash Visual"] = {
115228,
},
["Hydrolance Precast Bottom"] = {
115229,
},
["Monkey Idol Impact"] = {
115235,
},
["Machterfüllter Zombie"] = {
115239,
115249,
115250,
},
["Void Shield Charge 1"] = {
115241,
},
["Void Shield Charge 2"] = {
115242,
},
["Void Shield Charge 3"] = {
115243,
},
["Player Farm - Despawn Crop"] = {
115244,
},
["Shadow Shield Charge 1"] = {
115245,
},
["Shadow Shield Charge 2"] = {
115246,
},
["Shadow Shield Charge 3"] = {
115247,
},
["Kunchon verderben"] = {
115248,
},
["Monkey Idol: Explode Idol 002"] = {
115251,
},
["Monkey Idol: Explode Idol 003"] = {
115252,
},
["Spawn Visual"] = {
115253,
180976,
202679,
254267,
254273,
349138,
388314,
},
["Ei legen"] = {
115254,
134367,
255505,
340188,
},
["Empower Zombie Transform"] = {
115258,
},
["Eier legen"] = {
115259,
255516,
367469,
367473,
368265,
1276388,
1276389,
1276390,
1313541,
1313542,
},
["Monkey Idol: Summon Hozen 002"] = {
115260,
},
["Monkey Idol: Summon Hozen 003"] = {
115261,
},
["Junge fressen"] = {
115263,
115280,
},
["Spear Fish - Miss"] = {
115264,
},
["Caravan Cart Start Trigger"] = {
115265,
},
["Mesmerisieren"] = {
115268,
1292432,
1292433,
1292434,
1292448,
1292449,
},
["Truhe der vergessenen Seelen"] = {
115272,
},
["Magie ausbrennen"] = {
115276,
173512,
},
["Ox Cart Barrels"] = {
115283,
},
["Energetisierendes Elixier"] = {
115288,
},
["Geisterorkan"] = {
115289,
115290,
115291,
},
["Quirlien"] = {
115292,
},
["Emerge From Snow - Kun Lai"] = {
115293,
},
["Manatee"] = {
115294,
115867,
115869,
173330,
197908,
459636,
},
["Seele vertreiben"] = {
115297,
115299,
115304,
115305,
115548,
},
["Creature - Fire Lotus Incense"] = {
115300,
},
["The Show Must Go On!: Surge Visual"] = {
115301,
},
["Quilen Freeze Standing Anim Kit"] = {
115302,
116412,
118468,
},
["Challenge Accepted: See Invis 15 Aura"] = {
115303,
},
["Eisenhautgebräu"] = {
115308,
322119,
},
["Vertriebene Seele"] = {
115309,
},
["Belebung"] = {
115310,
297850,
356722,
466806,
},
["Statue der Jadeschlange beschwören"] = {
115313,
395487,
},
["Statue des Schwarzen Ochsen beschwören"] = {
115315,
163178,
},
["Despawn All Passengers"] = {
115318,
},
["Wurfstern"] = {
115319,
},
["Wurfsterne"] = {
115320,
125512,
},
["Player Farm - Tutorial Area Aura"] = {
115322,
},
["Schwanzschlag"] = {
115326,
118555,
130781,
131626,
196287,
232297,
275341,
381357,
383722,
1299461,
},
["Player Farm - Tutorial Summon Untilled Soil"] = {
115327,
},
["Player Farm - Tutorial Summon Parched Cabbage"] = {
115329,
},
["Durchlöchern"] = {
115330,
115376,
277673,
277719,
277720,
},
["Player Farm - Tutorial Summon Tilled Soil"] = {
115331,
},
["Player Farm - Tutorial Summon Growing Cabbage"] = {
115333,
},
["Ji beschwören"] = {
115335,
115336,
115494,
117597,
118500,
120749,
},
["Jojo beschwören"] = {
115337,
115338,
115495,
120345,
},
["Ping Jaluu"] = {
115342,
},
["Summon Mandori Gate NPCs"] = {
115343,
},
["Trigger Mandori Gate NPCs"] = {
115345,
},
["Trigger Pei-Wu Gate NPCs"] = {
115346,
},
["Simp-L-WAX-Grünkohl pflanzen"] = {
115347,
},
["Move Speed Decrease"] = {
115348,
115349,
},
["Zorn fixieren"] = {
115350,
},
["Summon Pei-Wu Gate NPCs"] = {
115351,
},
["Aysa Guardian Aura"] = {
115352,
},
["Ji Guardian Aura"] = {
115353,
},
["Jojo Guardian Aura"] = {
115354,
},
["Schabernack treiben"] = {
115358,
},
["Moguattentäter beschwören"] = {
115359,
115384,
},
["Windstoß (Schildhand)"] = {
115360,
},
["In Tents Channeling: Shield Generator"] = {
115367,
},
["Speerfischen"] = {
115369,
205405,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
