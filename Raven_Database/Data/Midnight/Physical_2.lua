local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Swabbing Duty: Mop Stain"] = {
81353,
},
["Hunter's Mark Aura"] = {
81355,
446883,
},
["Swabbing Duty: Credit"] = {
81357,
},
["Lovarius Return Ping"] = {
81359,
},
["Rockcandy Escort Credit"] = {
81360,
},
["Submarine Explosion 00"] = {
81364,
},
["Distraction"] = {
81366,
81369,
82578,
194424,
227513,
255526,
},
["Create Distraction"] = {
81367,
211036,
},
["Ping Carriage"] = {
81368,
},
["Distraction Visual"] = {
81370,
},
["Chloroform"] = {
81371,
81372,
82579,
},
["Phase 21 - HORDE Neptulon Event"] = {
81377,
},
["Jump Strike"] = {
81378,
},
["The Painhammer"] = {
81419,
},
["Jump 1"] = {
81421,
},
["Jump 2"] = {
81422,
405463,
},
["Jump 3"] = {
81423,
405464,
},
["Forcecast Gunship Jump 01"] = {
81424,
},
["Forcecast Gunship Jump 02"] = {
81425,
},
["Detect Stealth"] = {
81426,
},
["Cold Hearted"] = {
288425,
288426,
},
["Summon Surface to Other Surface Transport"] = {
81432,
},
["The Bane of Many a Pirate: Summon Lime Thief"] = {
81443,
},
["Ping Mountaineer"] = {
81446,
},
["Despawn Jorgensen"] = {
81458,
},
["Dust Storm"] = {
107682,
340831,
340832,
412387,
412388,
},
["Generic Quest Invisibility 1 (Break on Combat)"] = {
81464,
},
["Ninja Teleport"] = {
81465,
},
["Ninja Teleport Effect"] = {
81466,
},
["Dead-Eye's Intuition"] = {
81471,
},
["Speed Boost, Improved"] = {
81492,
},
["Slow Speed, Improved"] = {
81494,
},
["Apply Quest Invis Zone 12"] = {
81496,
85089,
},
["Detect: Quest Invis Zone 12"] = {
81497,
85090,
95468,
},
["Our Mortal Enemies: Dead-Eye Area Aura"] = {
81498,
},
["Our Mortal Enemies: Cancel Dead-Eye Area Aura"] = {
81501,
},
["Sludge Relocation Device"] = {
81503,
},
["Sludge Spray"] = {
301760,
},
["Rocket Launched Support Shredder"] = {
81505,
},
["Fire!"] = {
81506,
81541,
277963,
279654,
313286,
434051,
434114,
442363,
442364,
443908,
443909,
},
["Fire! Effect"] = {
81507,
81540,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 2)"] = {
81509,
},
["Ready..."] = {
81513,
},
["Aim..."] = {
81514,
},
["Onyxia Start Fight 1 Periodic"] = {
81516,
},
["Onyxia Start Fight 2 Effect"] = {
81517,
},
["Nazgrim Ice Shatter"] = {
81520,
},
["Ice Shard Shatter 00"] = {
81522,
},
["Ice Shard Shatter 01"] = {
81523,
},
["Ol' Blasty: Credit"] = {
81524,
},
["Erunak's Naga Retrival"] = {
81525,
},
["Periodically Refresh Naga Aura"] = {
81533,
},
["Summon Pack of Rockcandy"] = {
81535,
},
["Blaze Periodic Trigger"] = {
81536,
82136,
82182,
},
["Bloodsail Attack Boat"] = {
81537,
},
["Rockcandy Guardian Aura"] = {
81539,
},
["Used Chloroform"] = {
81544,
},
["Used Distraction"] = {
81545,
},
["Rockcandy Completion Ping"] = {
81546,
},
["Used Camo"] = {
81547,
},
["Mod Aura Vision, Quest Zone-Specific 01"] = {
81548,
91870,
92551,
94623,
},
["Respect for the Fallen: Loot FX - Feero Ironhand"] = {
81550,
},
["Cancel Camouflage"] = {
81554,
},
["Cosmetic - Tree Fire 2 (With Sound)"] = {
81555,
},
["Shadow's Orders"] = {
81557,
81558,
87574,
87583,
},
["Shadow's Orders Stalker Visual"] = {
81559,
},
["Phase 21 to Normal"] = {
81564,
},
["Absorb Shadow Reverse Cast"] = {
81565,
},
["Return to Shore"] = {
81570,
274196,
274494,
},
["Unleashed Shadows"] = {
325594,
},
["Empowered Shadows"] = {
145180,
407088,
},
["Roaring Breath"] = {
81573,
},
["Apply Quest Invis Zone 13"] = {
81580,
85319,
},
["Detect: Quest Invis Zone 13"] = {
81581,
85320,
},
["Nefarian Phase 2 Health Aura"] = {
81582,
},
["Apply Quest Invis Zone 14"] = {
81583,
85368,
},
["Detect: Quest Invis Zone 14"] = {
81584,
85369,
},
["Hurl Bone"] = {
81586,
},
["Render's Valley Camera"] = {
81607,
},
["Stone Trogg Net"] = {
81608,
},
["Naz'jar Camera Bunny Beam"] = {
81610,
},
["Summon Dragonmaw Warrior"] = {
81612,
81647,
},
["Reverse Cast Ride Camera Bunny (Seat 2)"] = {
81616,
84311,
},
["Render's Valley Camera (Ride Aura)"] = {
81619,
},
["Detonation Quest Credit"] = {
81620,
},
["Teleport to Shalewind Canyon"] = {
81621,
},
["Close Escort: Summon Earthen Catapult"] = {
81622,
},
["Making Mutiny: Trigger 1"] = {
81623,
},
["Dragonmaw Warrior"] = {
81624,
},
["Crystal Barrage"] = {
81634,
81637,
81638,
86881,
92012,
216300,
1298267,
},
["Making Mutiny: Trigger 2"] = {
81640,
},
["Neptulon Beam 01"] = {
81641,
},
["Dust Flail"] = {
83856,
134556,
359829,
},
["Dragonmaw Shaman"] = {
81645,
},
["Force Cue: Summon Warrior Male"] = {
81649,
},
["Bristleback"] = {
81653,
},
["Smokey Skybox"] = {
81663,
},
["Dominion Determine Farthest Portal Stalker"] = {
81664,
},
["Summon Dominion Stalker (North)"] = {
81665,
},
["Force Cue: Summon Warrior Female"] = {
81676,
},
["Summon Dragonmaw Shaman"] = {
81684,
81686,
},
["Force Cue: Summon Shaman Male"] = {
81687,
},
["Force Cue: Summon Shaman Female"] = {
81688,
},
["Quillhorn"] = {
81691,
},
["Dragonmaw Warrior Released or Killed"] = {
81692,
},
["Dragonmaw Shaman Released or Killed"] = {
81693,
},
["Brashtide Crew: Transform John"] = {
81696,
},
["Brashtide Crew: Transform Shawn"] = {
81697,
},
["Brashtide Crew: Transform Mary"] = {
81698,
},
["Brashtide Crew: Transform Back to Human"] = {
81699,
},
["Archangel"] = {
84594,
},
["Tanning Solution"] = {
81704,
},
["Tanning Solution Periodic Trigger"] = {
81703,
},
["Scalp Slash"] = {
81705,
},
["Venomous Rage"] = {
81706,
},
["Dominion Portal Beam"] = {
81709,
},
["Fracture"] = {
81710,
81711,
146744,
146899,
146901,
146906,
147200,
147201,
147202,
147203,
163209,
170894,
191435,
193505,
198752,
198891,
225919,
225921,
227202,
263642,
370763,
400381,
427361,
1222337,
1222365,
1241833,
1241837,
1241856,
1241908,
1241940,
1241999,
1242224,
1242257,
},
["Doomsday Messenger Visual"] = {
81712,
81718,
81719,
81721,
81723,
81726,
81727,
81728,
81729,
81731,
81732,
81733,
81734,
81735,
81736,
81737,
81738,
81739,
81740,
81741,
1273363,
1273364,
},
["Reinforced Bio-Optic Killshades"] = {
81714,
},
["Specialized Bio-Optic Killshades"] = {
81715,
},
["Deadly Bio-Optic Killshades"] = {
81716,
},
["Generic Quest Invisibility 14"] = {
81717,
86877,
},
["Energized Bio-Optic Killshades"] = {
81720,
},
["Agile Bio-Optic Killshades"] = {
81722,
},
["Camouflage Bio-Optic Killshades"] = {
81724,
},
["Lightweight Bio-Optic Killshades"] = {
81725,
},
["Generic Quest Invisibility Detection 14"] = {
81742,
},
["Doublerum: Apply Phase Aura with Boom"] = {
81743,
},
["Horde"] = {
81744,
193864,
195838,
244530,
245597,
285861,
},
["Summon Dominion Stalker (East)"] = {
81745,
},
["Summon Dominion Stalker (South)"] = {
81746,
},
["Summon Dominion Stalker (West)"] = {
81747,
},
["Alliance"] = {
81748,
193863,
195843,
227577,
244529,
273398,
285860,
},
["Atonement"] = {
81749,
292010,
331836,
346703,
451513,
},
["Dominion Portal Trigger"] = {
81752,
},
["Worgen Combat Transform FX"] = {
81768,
108142,
},
["Static Sound"] = {
81769,
},
["Thunder Stone"] = {
81770,
},
["Overtime"] = {
81772,
},
["Finale Explosion"] = {
81774,
},
["Corrupted Bite"] = {
102224,
260147,
},
["Trial of the Crypt: Set Argent Dawn Faction To Min Revered"] = {
81778,
},
["Summon Wyvern"] = {
81779,
262172,
262183,
},
["Force Cast Summon Wyvern"] = {
81780,
},
["Damsel's Bad Luck: Summon Boarding Bunny"] = {
81783,
},
["Damsel's Bad Luck: Summon Disembarking Bunny"] = {
81784,
},
["Damsel's Bad Luck: Force Board"] = {
81785,
},
["Damsel's Bad Luck: Force Disembark"] = {
81786,
},
["Damsel's Bad Luck: Rope Visual"] = {
81787,
},
["Damsel's Bad Luck: Force Rope"] = {
81788,
},
["Damsel's Bad Luck: Cancel Rope"] = {
81789,
},
["For Gilneas!"] = {
81790,
},
["Doane Credit"] = {
81791,
},
["Detect: Quest Invis Zone 15"] = {
81794,
85513,
},
["Apply Quest Invis Zone 15"] = {
81795,
85514,
},
["Teleport (LF)"] = {
81796,
},
["Teleport (RF)"] = {
81798,
},
["Teleport (RB)"] = {
81799,
},
["Teleport (LB)"] = {
81800,
},
["Thrashing Charge"] = {
81801,
81816,
81828,
},
["Detect: Quest Invis Zone 16"] = {
81804,
85598,
},
["Apply Quest Invis Zone 16"] = {
81805,
81806,
85599,
},
["Summon Bravo Company Siege Tank"] = {
81808,
},
["Earth Beam"] = {
81810,
},
["Summon Spirit of Farseer Gadra Timer Aura"] = {
81811,
},
["Spirit Vision 3"] = {
81812,
},
["Make Interactible Cone"] = {
81813,
},
["AoBB: Cannon Fire NE 01"] = {
81815,
},
["AoBB: Cannon Fire NE 02"] = {
81818,
},
["AoBB: Cannon Fire NE 03"] = {
81819,
},
["Reverse Cast Ride Camera Bunny (Seat 3)"] = {
81820,
84301,
},
["AoBB: Cannon Fire NW 01"] = {
81821,
},
["AoBB: Cannon Fire NW 02"] = {
81822,
},
["AoBB: Cannon Fire NW 03"] = {
81823,
},
["AoBB: Cannon Fire SW 01"] = {
81825,
},
["AoBB: Cannon Fire SW 02"] = {
81826,
},
["AoBB: Cannon Fire SW 03"] = {
81827,
},
["Corruption: Sickness"] = {
81829,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 08"] = {
81832,
},
["AoBB: Cannon Fire from Cape"] = {
81833,
},
["Face Random Direction"] = {
81834,
1261762,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 10"] = {
81835,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 12"] = {
81837,
},
["Thrashing Charge Teleport"] = {
81838,
81839,
81864,
},
["Seahorn's Cleave"] = {
81850,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 15"] = {
81859,
},
["Alliance Submarine Camera Tracking Beam"] = {
81860,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 17"] = {
81862,
},
["Anim Kit Replacement"] = {
81865,
},
["Horde Submarine Camera Tracking Beam"] = {
81867,
},
["Summon Hippogryph"] = {
81877,
229743,
279480,
285745,
337767,
},
["Kill Credit Blackrock Invader"] = {
81878,
},
["Update Interactions"] = {
94482,
95926,
111845,
125433,
134730,
186527,
187114,
228471,
238589,
239063,
241945,
287223,
319040,
336671,
350386,
448372,
1223915,
1301503,
},
["The Final Voyage of the Brashtide: Summon Wind Rider"] = {
81883,
},
["Final Voyage of the Brashtide: Explosives Impact"] = {
81885,
},
["Throw Handbombs"] = {
81886,
},
["Return to Booty Bay"] = {
81887,
},
["Summon Camera Channel Test Case"] = {
81889,
},
["Final Voyage of the Brashtide: Force AoBB Phase"] = {
81890,
},
["Final Voyage of the Brashtide: Strip AoBB Phase Aura"] = {
81891,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 19"] = {
81892,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 21"] = {
81893,
},
["Final Voyage of the Brashtide: Explosives Effect"] = {
81895,
},
["Wyvern Exit Spell"] = {
81896,
},
["Apply Quest Invis Zone 17"] = {
81897,
},
["Detect: Quest Invis Zone 17"] = {
81898,
},
["Bloodsail's End: Summon Explosion 01"] = {
81909,
},
["Bloodsail's End: Huge Explosion"] = {
81912,
},
["Bloodsail's End: Summon Explosion 02"] = {
81916,
},
["Bloodsail's End: Summon Explosion 03"] = {
81918,
},
["Bloodsail's End: Summon Explosion 04"] = {
81920,
},
["Bloodsail's End: Summon Explosion 05"] = {
81921,
},
["Bloodsail's End: Summon Explosion 06"] = {
81922,
},
["Bloodsail's End: Summon Explosion 07"] = {
81923,
},
["Bloodsail's End: Summon Explosion 08"] = {
81924,
},
["Bloodsail's End: Summon Explosion 09"] = {
81925,
},
["Bloodsail's End: Summon Explosion 10"] = {
81926,
},
["Seat 2"] = {
236859,
},
["Force Cast Seat 2"] = {
81928,
},
["Gnomish X-Ray Scope"] = {
84428,
},
["R19 Threatfinder"] = {
84408,
},
["Safety Catch Removal Kit"] = {
84410,
},
["Personal World Destroyer"] = {
84412,
},
["Heaven's Fury"] = {
81939,
81940,
81941,
},
["Voodoo Move"] = {
81944,
},
["Stunning Pounce"] = {
81949,
81957,
},
["Summon Personal Guardian (Friendly)"] = {
81950,
},
["Reverse Cast Ride - Seat 2"] = {
81951,
},
["Summon Darkblaze"] = {
81953,
82097,
},
["Showdown Phase Shift"] = {
81955,
},
["Cosmetic - Panic Arms"] = {
81959,
},
["Bloodsail's End: Summon Explosion Self"] = {
81963,
},
["Free Wil'hai: Shrunken Tentacle Horror - Constrict Cover"] = {
81965,
},
["Rope 1"] = {
81974,
},
["Bloodsail's End: Stun Self"] = {
81981,
},
["Bloodsail's End: Spacer Aura"] = {
81986,
},
["Bloodsail's End: Teleport"] = {
81991,
},
["Rope 2"] = {
81992,
},
["Summon Personal Guardian (Keeshan)"] = {
82002,
82091,
},
["Summon Personal Guardian (Messner)"] = {
82004,
82090,
},
["Summon Personal Guardian (Jorgensen)"] = {
82005,
82089,
},
["Summon Personal Guardian (Danforth)"] = {
82007,
82088,
},
["Summon Personal Guardian (Krakauer)"] = {
82008,
82087,
},
["Showdown"] = {
82010,
82086,
},
["High Class"] = {
82020,
},
["Player Summon Naga HORDE"] = {
82021,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 01"] = {
82022,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 02"] = {
82023,
},
["Taking Care of Business: Sassy's Incentive"] = {
82025,
},
["Bloodsail's End: Summon Yell"] = {
82026,
},
["Close Escort: Summon Needlerock Pummeller"] = {
82027,
},
["Voodoo Juju"] = {
82028,
},
["Spinebuster"] = {
82036,
82040,
},
["Something that Burns: Summon Magmatooth"] = {
82043,
},
["Earthen Catapult"] = {
82046,
82261,
},
["Mor'ghor Slam"] = {
82048,
82049,
82050,
},
["Bloodsail's End: Summon Wind Rider"] = {
82051,
},
["Target Warning"] = {
82052,
},
["Bloodsail's End: Sleeping"] = {
82054,
},
["Summon Oliver Harris"] = {
82055,
},
["Summon Jitters"] = {
82056,
},
["Summon Guillotine"] = {
82057,
},
["Harris's Ampule"] = {
294343,
},
["Apply Quest Invis Zone 18"] = {
82059,
},
["Detect: Quest Invis Zone 18"] = {
82060,
},
["Bravo Company Broadcast"] = {
82065,
},
["Call Darkblaze"] = {
82066,
},
["Darkblaze Transform"] = {
82067,
},
["Darkblaze"] = {
82069,
},
["Stitches Attacks - Fire Skybox"] = {
82071,
},
["Darkblaze Defeated"] = {
82077,
},
["Clear Darkblaze Aura"] = {
82092,
},
["Summon Periscope Vehicle"] = {
82093,
},
["Trigger to Keeshan"] = {
82095,
},
["Darkblaze Kill Credit"] = {
82096,
},
["Mount Darkblaze"] = {
82098,
},
["Apply Quest Invis Zone 19"] = {
82099,
},
["Detect: Quest Invis Zone 19"] = {
82100,
},
["Earth Shake"] = {
82102,
259721,
304196,
304199,
304201,
},
["Sub Camera Beam"] = {
82103,
},
["Shandris' Mark"] = {
82108,
},
["Moonbeam"] = {
145312,
},
["Shadra Taunt Aura"] = {
82121,
},
["Taunt Pulse"] = {
82122,
},
["Corruption: Malformation"] = {
82125,
82167,
},
["Call for Help"] = {
82137,
158590,
173233,
218535,
249306,
299784,
299903,
330039,
338471,
342378,
1227400,
1318983,
},
["Summon Earthcaller Torunscar"] = {
82138,
},
["Therazane Ping 000"] = {
82141,
},
["Therazane Ping 000, Master"] = {
82142,
},
["Therazane Ping 001"] = {
82143,
},
["Therazane Ping 001, Master"] = {
82144,
},
["Therazane Ping 002"] = {
82145,
},
["Therazane Ping 002, Master"] = {
82146,
},
["Therazane Ping 003"] = {
82147,
},
["Therazane Ping 003, Master"] = {
82148,
},
["Therazane Ping 004"] = {
82149,
},
["Therazane Ping 004, Master"] = {
82150,
},
["Therazane Ping 005"] = {
82152,
},
["Therazane Ping 005, Master"] = {
82153,
},
["Therazane Ping 006"] = {
82154,
},
["Therazane Ping 006, Master"] = {
82155,
},
["Therazane Ping 007"] = {
82156,
},
["Therazane Ping 007, Master"] = {
82157,
},
["Therazane Ping 008"] = {
82159,
},
["Therazane Ping 008, Master"] = {
82160,
},
["Therazane Ping 009"] = {
82161,
},
["Therazane Ping 009, Master"] = {
82162,
},
["Therazane Ping 010"] = {
82164,
},
["Therazane Ping 010, Master"] = {
82165,
},
["Anchored"] = {
82166,
262924,
262925,
262930,
269509,
269649,
274885,
336153,
336154,
},
["Corruption: Absolute"] = {
82193,
},
["Elune's Response"] = {
82171,
},
["Elune's Response Effect"] = {
82172,
},
["De-Weaponized Mechanical Companion"] = {
84413,
},
["Spinal Healing Injector"] = {
82184,
82200,
},
["Z50 Mana Gulper"] = {
82186,
},
["Summon Beetle"] = {
82188,
82190,
},
["Soothing Incense Cloud"] = {
82198,
82199,
},
["Wail of Darkness"] = {
82195,
82197,
82203,
},
["Rending Swoop"] = {
82202,
391308,
},
["Stone Dragon Attack Me Ping"] = {
82208,
},
["Soothing Incense Threat Transfer Reaction"] = {
82211,
},
["Spared From Madness: Summon Berrin"] = {
82212,
},
["Spared From Madness: Summon Junis"] = {
82213,
},
["Spared From Madness: Summon Osborn"] = {
82214,
},
["Stone Drake Ping Master"] = {
82222,
},
["Teleport to Rebel Camp"] = {
82223,
},
["Ogreblade Smash"] = {
82228,
82247,
},
["Naz'jar vs. Sub 00"] = {
82229,
},
["Force Player to Summon Guillotine"] = {
82231,
},
["Generic Quest Invisibility 1 Cancel (CURRENT TARGET)"] = {
82232,
},
["A Lashtail Hatchling: Approach Basilisk Meat"] = {
82233,
},
["Force Player to Summon Oliver Harris"] = {
82234,
},
["Force Player to Summon Jitters"] = {
82236,
},
["Update Phase Shift"] = {
134715,
1216840,
1285945,
1299477,
},
["Chapter III Phase Shift Aura"] = {
82239,
},
["Camera Transform - Vashj'ir - Naz'jar vs Submarine"] = {
82251,
},
["Choking Jitters"] = {
82262,
},
["Duskwood - Choked By Sven"] = {
82266,
},
["Strip See Quest Invis 1"] = {
82270,
},
["Summon Zaela Finale and Update Invis"] = {
82273,
},
["Summon Krogg Finale"] = {
82274,
},
["Generic - Dummy to Demon Creator"] = {
82279,
},
["Update Phase Shift and Summon NPCs"] = {
82283,
},
["Elemental Stasis"] = {
82285,
},
["Cry For The Moon - Regain Quest Invis Detection"] = {
82286,
},
["Cooled"] = {
82287,
141371,
},
["Raven Hill Questgiver Vision (Quest 01)"] = {
82288,
},
["Raven Hill Questgiver Vision (Quest 02)"] = {
82289,
},
["Player Cues Garrosh 01"] = {
82290,
},
["Player Cues Garrosh 02"] = {
82291,
},
["Force Garrosh Cue 01"] = {
82292,
},
["Cry For The Moon Quest Invis - Accept Cancel"] = {
82293,
},
["Fire Catapult"] = {
124017,
},
["Flying Drake Death"] = {
82295,
},
["Force Garrosh Cue 02"] = {
82296,
},
["Fester Blood"] = {
82337,
},
["Alliance Sub Camera Bunny Beam"] = {
82302,
},
["Reverse Cast Ride - Seat 2 - Generic"] = {
82315,
},
["A Lashtail Hatchling: Approach Buried Fetish (A)"] = {
82323,
},
["A Lashtail Hatchling: Create Fetish (A)"] = {
82324,
},
["Cue Dragonmaw Minions to Despawn"] = {
82325,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (A)"] = {
82328,
},
["Teleport (Earth)"] = {
82329,
},
["Teleport (Air)"] = {
82330,
},
["Teleport (Fire)"] = {
82331,
},
["Teleport (Water)"] = {
82332,
},
["Festered Blood"] = {
82333,
},
["Orc Carrying Stone Block"] = {
82334,
},
["Bloodlord Mandokir: Summon Mandokir Running (A)"] = {
82340,
},
["Generic Quest Invisibility 4"] = {
82343,
},
["Merge Health"] = {
82344,
},
["Shadow Siphon"] = {
82354,
82355,
136319,
136987,
138312,
138313,
},
["Corruption of the Old God Visual"] = {
82356,
},
["Happiness"] = {
82357,
},
["Generic Quest Invisibility 6"] = {
82358,
},
["Deactivated"] = {
82360,
245357,
267367,
274503,
305671,
326926,
332673,
462043,
1216492,
1236921,
1236978,
1294737,
},
["Underwater Breathing"] = {
82367,
},
["Muddy"] = {
82383,
},
["Post-Sub Drown Effect"] = {
82398,
},
["See Raptor: Teleport Out A"] = {
82399,
},
["Transfer to Neptulon Event - Alliance"] = {
82400,
},
["See Raptor: Teleport Out H"] = {
82401,
},
["Magnetized!"] = {
82403,
},
["See Raptor: Teleport Out Master"] = {
82404,
},
["Reversed Shield"] = {
82406,
},
["Painful Shock"] = {
82407,
},
["Debilitating Beam"] = {
324744,
346257,
},
["Darkened Creations"] = {
82433,
},
["Flying Drake Death, Ground"] = {
82418,
},
["Post-Sub Drown Effect (Alliance)"] = {
82440,
},
["Teleport Alliance Camera Vehicle 01"] = {
82449,
},
["Dragonmaw Portal to Orgrimmar"] = {
82450,
},
["Transform Eye Tentacle"] = {
82451,
},
["Therazane Audience Credit"] = {
82453,
},
["Portal to Orgrimmar Visual"] = {
82454,
},
["Summon Riverboat"] = {
82457,
},
["Sprout No More: Ground Eruption then Despawn Aura"] = {
82458,
},
["Dragonmaw Port Celebration"] = {
82472,
},
["Dragonmaw Portal Visibility"] = {
82477,
},
["Above My Pay Grade: Taxi Flight"] = {
82501,
},
["Explorers' League Digsite: Taxi Flight"] = {
82504,
},
["Fifty Lashings"] = {
82506,
},
["Cho's Blast"] = {
82518,
86028,
},
["Five Lashings"] = {
82522,
},
["Fury of Cho'gall"] = {
82524,
86027,
},
["Cosmetic - Earth Channel (Omni w/World effects)"] = {
82526,
},
["Submarine Bubbles Sideways"] = {
82527,
},
["Petrifying Blast"] = {
82528,
82534,
},
["Face Random Player"] = {
82530,
82532,
136393,
140764,
140772,
141064,
1304503,
},
["Enveloping Darkness"] = {
287876,
},
["Sprout No More: Summon War Guardian"] = {
82535,
},
["War Guardian"] = {
82537,
},
["OLD_Kill Command"] = {
82538,
},
["Twilight Impunity"] = {
82548,
},
["Summon Zoltrik + Drake"] = {
82553,
},
["Boulder Aura"] = {
82555,
82556,
},
["Camera Channel Beam"] = {
82557,
106506,
},
["Canyon Ettin Spawn Spell"] = {
82558,
},
["Canyon Ettin Despawns"] = {
82561,
},
["Slow Down"] = {
82562,
126159,
333108,
333109,
372704,
372705,
432415,
},
["Carve Meat"] = {
442615,
1226037,
},
["Lift Boulder Ride"] = {
82566,
},
["Generic Guardian Aura, Trigger 98"] = {
82568,
},
["Make Pet Wait"] = {
82569,
},
["Make Pet Follow"] = {
82570,
},
["Cosmetic - Shaman Rocks"] = {
82571,
},
["Twilight Snare North"] = {
82572,
},
["Twilight Snare West"] = {
82573,
},
["Twilight Snare South"] = {
82574,
},
["Twilight Snare East"] = {
82575,
},
["Twilight Snare Beam"] = {
82576,
},
["Reverse Cast Ride Camera Bunny (Seat 4)"] = {
82581,
84318,
},
["Kraken Camera Bunny Beam"] = {
82583,
},
["Summon Stone Drake Vehicle"] = {
82586,
90287,
},
["Choking Smoke Bombs"] = {
82589,
},
["Forcecast Summon Drakes"] = {
82590,
},
["Cancel Bravo Company Field Kit"] = {
82591,
82592,
},
["Bad Attitude"] = {
82604,
},
["High Priest Venoxis: Summon Balloon (H)"] = {
82605,
},
["High Priest Venoxis: Summon Plane (A)"] = {
82606,
},
["High Priest Venoxis: Teleport Out A"] = {
82607,
},
["Quilboar Rush"] = {
82610,
},
["Orc Carrying Hay Bail"] = {
82612,
},
["Bailing Hay"] = {
82614,
},
["Focused Strike"] = {
82615,
245331,
265371,
472047,
},
["Focused Strikes"] = {
82616,
124982,
124983,
255628,
255632,
384760,
},
["Portal to Dragonmaw Visual"] = {
82620,
},
["Orgrimmar Portal to Dragonmaw"] = {
82621,
},
["Rescue the Stonefather... and Flint: Left Hand Chains"] = {
82623,
},
["Rescue the Stonefather... and Flint: Right Hand Chains"] = {
82624,
},
["Grounded Plasma Shield"] = {
82626,
84427,
},
["Forcecast Despawn Trigger"] = {
82628,
},
["Tower Attack Bonus"] = {
82629,
},
["Consume Blood of the Old God"] = {
82630,
82634,
82659,
},
["Flaming Leap"] = {
82635,
},
["Sauranok is Visible"] = {
82638,
},
["Elementium Dragonling"] = {
84418,
},
["Be Raptor: Freeze Hatchling"] = {
82646,
},
["Weather - Heavy Rain"] = {
82651,
},
["Ride Vehicle (Force Owner to Ride, No Restrictions)"] = {
82653,
88197,
213174,
},
["Burning Blood"] = {
143781,
353236,
390213,
},
["Flame Imbued"] = {
413977,
},
["Bladed Shield Spike"] = {
82671,
},
["Teleport With Error"] = {
1220498,
},
["Teleport (DND)"] = {
82677,
82678,
82679,
82680,
82681,
94962,
95063,
95064,
95065,
95066,
95067,
95068,
95069,
95070,
95071,
95072,
95073,
95074,
95075,
95076,
95077,
95078,
95079,
95080,
95081,
95082,
95083,
95084,
95085,
95086,
95087,
95088,
95089,
95090,
95091,
95092,
95093,
95094,
95095,
95096,
95097,
95098,
95099,
95100,
95101,
95102,
95103,
95104,
95105,
95106,
95107,
95108,
95109,
95110,
95111,
95112,
95113,
95114,
95115,
95116,
95117,
95118,
95119,
95120,
95121,
95122,
95123,
95124,
95125,
95126,
95127,
95128,
95129,
95130,
95131,
95132,
95133,
95134,
95135,
95136,
95137,
95138,
95139,
95140,
95141,
95142,
95143,
95144,
95145,
95146,
95147,
95148,
95149,
95150,
95151,
95152,
95153,
95154,
95155,
95156,
95157,
95158,
95159,
95160,
95161,
95162,
147465,
147467,
147468,
147469,
147470,
147471,
147472,
147473,
147475,
210765,
210767,
210771,
210775,
210776,
210778,
210782,
210785,
210793,
},
["Ring of Frost"] = {
258406,
},
["Water Bomb"] = {
405555,
405619,
},
["Detonating Land Mine"] = {
82702,
},
["Pull of the Tides"] = {
82703,
},
["Snap and Toss"] = {
82704,
},
["Pip's Mixture"] = {
82705,
91106,
},
["Fast Asleep"] = {
82706,
169668,
},
["Placeholder's Teleport Start"] = {
82709,
128799,
301011,
301062,
},
["Ooze Cap"] = {
82710,
},
["Flee into the Shadows"] = {
82715,
},
["Spawn Waterlings"] = {
82718,
},
["Spawn Waterling"] = {
82719,
},
["Reverse Cast Ride Vehicle (HC) on Demon Creator"] = {
82721,
203470,
},
["Eye of the Storm"] = {
82724,
89107,
200911,
203955,
211127,
381708,
420610,
1323050,
},
["Twilight Strafe Master"] = {
82727,
},
["Glaciate"] = {
388316,
388381,
391804,
1247798,
},
["Hydro Lance"] = {
125988,
},
["Vicious Leeches"] = {
82754,
},
["Summon Vicious Leeches"] = {
82757,
},
["Mixture of Harnessed Rage"] = {
82759,
},
["Leviathan Jump"] = {
82761,
},
["Flight Start Trigger"] = {
82770,
},
["Deepholm - Stormstone Visual"] = {
82771,
82780,
},
["Frozen"] = {
125234,
129091,
129092,
129148,
150464,
150465,
150466,
151107,
165266,
196314,
200354,
222538,
236666,
245530,
283375,
305781,
353116,
374005,
374118,
374886,
374986,
375659,
384390,
400554,
440579,
1244439,
1271762,
1271763,
},
["Flight Start Yell Trigger"] = {
82773,
},
["Illustrious Grand Master Engineer"] = {
82775,
},
["Jump Drakes!"] = {
82776,
93808,
},
["Reverse Cast Ride Vehicle, Seat 2"] = {
82778,
106617,
319954,
},
["Recover the Fallen: Loot FX"] = {
82781,
},
["Naz'jar's Beam 01"] = {
82787,
},
["Mouth Tunnel"] = {
82790,
},
["Call Crocolisk"] = {
82791,
},
["Call Falcon"] = {
82792,
},
["Scytheclaw"] = {
82796,
},
["Leaping Bite"] = {
82797,
98701,
248471,
},
["Foreman's Pickaxe"] = {
82801,
},
["Lashing Flurry"] = {
82802,
82803,
207658,
207659,
415568,
415570,
},
["Anduin Wrynn Quest Invis"] = {
82804,
},
["Murloc Pheromone Mass Trigger"] = {
82805,
},
["Escorting the Prince"] = {
82806,
},
["Resplendence"] = {
82807,
},
["Anduin in Throne Room"] = {
82809,
},
["Wild Spore"] = {
82810,
},
["Wind-devil Escort Credit"] = {
82814,
},
["Face Away From Current Target"] = {
82818,
},
["Face Away From Me"] = {
82819,
},
["Invisibility Field"] = {
84424,
},
["Summon Anduin [Throne Room]"] = {
82823,
},
["Recover the Fallen: Summon Laughing Sister's Corpse"] = {
82824,
},
["Force Player to Update Auras"] = {
82826,
103068,
},
["Crushing Bash"] = {
82830,
},
["Dust Explosion State"] = {
82831,
},
["Toxicology"] = {
82832,
82833,
},
["Sand Vortex (Double w/ Offset)"] = {
82835,
},
["Vulnerable"] = {
82840,
118676,
179512,
229495,
238247,
250137,
286004,
286186,
307197,
373702,
373705,
1253045,
1289510,
1292190,
},
["Rock Bash"] = {
82841,
},
["Uldum Lightning Storm Cloud (Large)"] = {
82843,
},
["The Axe of Earthly Sundering: Axe Return"] = {
82845,
},
["Cosmetic - Target Impact Emote - Point (Animation Only)"] = {
82849,
},
["One With the Ground: Summon Ground Vehicle"] = {
82852,
},
["One With the Ground"] = {
82853,
},
["Field Disruption"] = {
82854,
},
["Dazzling"] = {
82855,
},
["Inferno Leap"] = {
82856,
87645,
87650,
},
["Inferno Rush"] = {
82859,
},
["Summon Stickbone Berserker"] = {
82861,
},
["One With the Ground: Ground Vehicle Burrow Aura"] = {
82863,
},
["Impaling Slam Protection"] = {
82864,
},
["Air Elemental Transform"] = {
82865,
},
["Revenant Birth"] = {
82866,
85981,
},
["Twilight Snare"] = {
82869,
},
["Summon Anduin's Gryphon"] = {
82870,
},
["Summon Stickbone Berserker: Missile"] = {
82875,
},
["Chimaeron Melee Attacks"] = {
82879,
},
["Shadowflame State"] = {
82880,
},
["Break"] = {
82881,
1262624,
},
["Godfrey's Glasses"] = {
82888,
},
["Mortality"] = {
82890,
82934,
},
["Summon Vashj'ir Whirlpool Vehicle"] = {
82891,
},
["Update Bind to Greymane Manor"] = {
82892,
},
["Update Zone Auras - AoE"] = {
82896,
},
["Teleport Under Whirlpool"] = {
82903,
},
["Chimaeron Abilities"] = {
82904,
},
["Summon Vashj'ir Whirlpool Vehicle Trigger"] = {
82905,
},
["Festering Blood"] = {
82914,
},
["Respect for the Fallen: Loot FX - Delgren the Purifier"] = {
82917,
},
["Bombardment"] = {
82921,
106885,
119512,
119798,
147088,
147122,
147131,
147132,
147133,
147138,
147139,
147140,
156640,
156641,
156657,
156659,
156660,
156821,
171876,
180282,
180359,
184281,
197786,
197787,
229283,
229286,
229287,
229288,
229290,
229291,
235077,
240230,
249667,
251624,
262521,
284724,
284726,
327789,
355167,
355173,
356200,
378880,
386875,
405804,
412251,
430222,
430228,
1288342,
1288348,
1296949,
1296951,
},
["Ever So Lonely: Rope Channel"] = {
82922,
},
["Living Bomb Explosion"] = {
82923,
},
["Twin Peaks Instakill"] = {
82927,
135352,
135354,
},
["A Little Oomph: Cauldron Explosion"] = {
82933,
},
["A Little Oomph: Cauldron Projectile"] = {
82936,
},
["Piracy"] = {
82942,
},
["Cosmetic Ice Block"] = {
82950,
},
["AoBB: Drunken Singing Worgen Pirate"] = {
82951,
},
["Springs"] = {
82952,
},
["Ozumat Ink"] = {
82953,
},
["Summon Fathom-Stalker Azjentus"] = {
82956,
},
["Sira'kess Ping 000"] = {
82957,
},
["Sira'kess Ping 000 (Master)"] = {
82958,
},
["The Wolf - Player Switches Seats"] = {
82959,
},
["Ulthok Intro Jump"] = {
82960,
},
["Has Candy"] = {
82961,
82962,
82966,
},
["Durak Trigger"] = {
82963,
},
["Lady Naz'jar Ping 000"] = {
82964,
},
["Lady Naz'jar Ping 000 (Master)"] = {
82965,
},
["Lady Naz'jar Ping 001"] = {
82967,
},
["Lady Naz'jar Ping 001 (Master)"] = {
82968,
},
["Durak's Transform"] = {
82969,
},
["Has Candy - Can I Has Some?"] = {
82970,
},
["Electric Blast"] = {
289153,
},
["Window Breaks"] = {
82974,
},
["Summon Zin'jatar Fathom-Stalker"] = {
82975,
},
["Summon Idra'kess Slaver"] = {
82976,
},
["Summon Sira'kess Tide Priestess"] = {
82977,
},
["Cosmetic - Alpha State 25%"] = {
82978,
110277,
110533,
},
["Generic Quest Invisibility, Magic"] = {
82979,
},
["Submarine Ambient"] = {
82983,
},
["Northern Tunnel Exlusion Aura"] = {
82990,
},
["Northwest Terrace Exlusion Aura"] = {
82991,
},
["Liam Camera"] = {
82993,
},
["Forcecast Liam Camera"] = {
82994,
},
["Summon Rescue Balloon, Horde"] = {
82995,
},
["Forcecast Summon Rescue Balloon, Horde"] = {
82997,
},
["Sambino's Air Supply Rope"] = {
82998,
},
["See Quest Invis 14"] = {
82999,
83365,
84035,
84501,
86876,
89153,
91947,
98352,
98549,
105157,
106475,
119306,
124264,
},
["Defending the Rift Kill Credit"] = {
83000,
},
["Anticipation of War"] = {
83020,
83022,
},
["Shapeshift Check"] = {
83023,
},
["Naz'jar vs. Sub 01"] = {
83024,
},
["Surveyor Dies"] = {
83025,
},
["Camera Transform - Vashj'ir - Naz'jar vs HORDE Sub"] = {
83026,
},
["Teleport HORDE Camera Vehicle"] = {
83028,
},
["Horde Sub Camera Bunny Beam"] = {
83029,
},
["Horde Sub Camera Bunny Beam 01"] = {
83030,
},
["Post-Sub Drown Effect (HORDE)"] = {
83031,
},
["Transfer to Neptulon Event - HORDE"] = {
83032,
},
["Phase 20 - Neptulon Event - Alliance"] = {
83033,
},
["AOE Summon Player Camera HORDE"] = {
83034,
},
["Summon Camera Bunny - HORDE"] = {
83035,
},
["Naz'jar Camera Bunny Beam H"] = {
83036,
},
["Kraken Camera Bunny Beam HORDE"] = {
83037,
},
["Naz'jar's Beam HORDE 00"] = {
83038,
},
["Naz'jar's Beam 01 HORDE"] = {
83041,
},
["Quest Invisibility Detection 6"] = {
83042,
102612,
},
["Invisibility Detection 8"] = {
83043,
},
["AOE See Quest Invis 8"] = {
83044,
},
["AOE See Quest Invis 6"] = {
83045,
},
["Cloud Burst"] = {
83048,
83790,
124065,
420131,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Force Cast"] = {
83052,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Periodic"] = {
83053,
},
["Cosmetic Frost Effect"] = {
83056,
},
["Cosmetic Frost Cloud Effect"] = {
83065,
},
["Baby Back"] = {
83072,
109810,
404278,
},
["Player Bails Cue"] = {
83075,
96614,
96746,
115558,
},
["I Ain't Sayin'...: Corn Aura"] = {
83076,
},
["I Ain't Sayin'...: Apple Aura"] = {
83079,
},
["Generic Quest Invisibility 15"] = {
83080,
},
["See Quest Invis 15"] = {
83081,
83671,
84712,
86879,
89184,
91948,
98361,
98550,
105158,
106493,
119307,
124265,
},
["Summon Zombies"] = {
83086,
},
["Moonfire Spam"] = {
83091,
},
["Earth Burrow"] = {
83095,
118646,
164276,
194175,
202142,
281397,
361396,
460183,
},
["Lightning Rod"] = {
105342,
105343,
109180,
116569,
156498,
156501,
156505,
156509,
156733,
168391,
168466,
197209,
211499,
311249,
356703,
359032,
372142,
372839,
374875,
386178,
386179,
396289,
1249381,
},
["Cancel Mod Aura Vision"] = {
83102,
85559,
131366,
},
["Latent Disease: Summon Plague Tangle"] = {
83105,
},
["The Endless Flow: Kill Credit"] = {
83109,
},
["Tol'vir Land Mine Visual"] = {
83110,
},
["Land Mine Player Search Trigger"] = {
83111,
},
["Land Mine Player Search Effect"] = {
83112,
},
["Irresistible Pool Pony: Summon Naga Hatchling 03"] = {
83115,
},
["Irresistible Pool Pony: Summon Naga Hatchling 04"] = {
83116,
},
["I am a Twilight Portal"] = {
83117,
},
["Ozumat Ride Aura"] = {
83119,
},
["Ozumat Globe Impact"] = {
83120,
},
["Summon Andorhal Deathguard"] = {
83121,
},
["Ozumat Globe Impact Periodic"] = {
83126,
},
["Summon Andorhal Defender"] = {
83135,
},
["Opengut Cleave"] = {
83136,
83939,
},
["Mod Speed 100%"] = {
83141,
1310383,
},
["Irresistible Pool Pony: Loot FX"] = {
83142,
},
["Forsaken Trooper Master Script"] = {
83149,
83997,
84139,
84140,
},
["Forsaken Trooper (Male, Human 01)"] = {
83150,
},
["Forsaken Trooper (Female, Human 01)"] = {
83152,
},
["Forsaken Trooper (Male, Human 02)"] = {
83163,
},
["Forsaken Trooper (Male, Human 03)"] = {
83164,
},
["Forsaken Trooper (Male, Human 04)"] = {
83165,
},
["Forsaken Trooper (Female, Human 02)"] = {
83166,
},
["Forsaken Trooper (Female, Human 03)"] = {
83167,
},
["Forsaken Trooper (Female, Human 04)"] = {
83168,
},
["Tempest Storm"] = {
83170,
83406,
83414,
84512,
84616,
},
["Find Whitetail Fox"] = {
83172,
},
["Raise Forsaken"] = {
83173,
83993,
84143,
84197,
85197,
85411,
85950,
274625,
},
["Find Whitetail Fox Aura"] = {
83174,
},
["Cower"] = {
177958,
262090,
265543,
292042,
310175,
330722,
365210,
460523,
1223432,
},
["Who Needs Cauldrons: Drum Placed"] = {
83230,
},
["Felstone Field - Green Radiation (Very Large)"] = {
83234,
},
["Hurl"] = {
83235,
83236,
156162,
183466,
183536,
184057,
184297,
190342,
190414,
190415,
190428,
241192,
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
["Cosmetic - Purple Vertex State"] = {
83237,
},
["White Black Hole"] = {
83238,
},
["Charge to window"] = {
83240,
83653,
},
["Jump to ground"] = {
83241,
83652,
162742,
},
["Call Pet 2"] = {
83242,
321186,
},
["Call Pet 3"] = {
83243,
},
["Call Pet 4"] = {
83244,
},
["Call Pet 5"] = {
83245,
},
["See Quest Invis 11"] = {
83304,
83937,
84890,
84907,
85356,
85753,
85806,
85967,
86836,
87007,
87425,
87692,
89700,
90845,
91868,
97466,
98510,
102400,
106472,
109100,
117501,
124261,
127678,
129211,
131438,
151381,
},
["Generic Quest Invisibility 11"] = {
83305,
},
["See Quest Invis 12"] = {
83322,
83938,
85797,
86837,
87428,
97523,
98512,
102521,
106473,
124262,
127679,
},
["Generic Quest Invisibility 12"] = {
83323,
},
["Hard Impact"] = {
83339,
},
["Summon Murloc Add Periodic"] = {
83357,
83416,
},
["Summon Murloc Add Effect"] = {
83358,
},
["Summon Murloc Add Trigger"] = {
83360,
},
["Fire Totem"] = {
83361,
},
["Deepholm - Intro Camera"] = {
83362,
},
["Generic Dummy Channel"] = {
83363,
},
["See Quest Invis 13"] = {
83364,
84019,
85818,
86875,
91898,
98344,
98513,
105156,
106474,
119305,
124263,
127680,
},
["Throw Visual"] = {
83371,
},
["Earth Totem"] = {
83373,
},
["Water Totem"] = {
83374,
},
["Air Totem"] = {
83375,
},
["Seat 3"] = {
236860,
},
["Force Cast Seat 3"] = {
83377,
},
["Seat 4"] = {
236861,
},
["Force Cast Seat 4"] = {
83380,
},
["Steam Vent"] = {
92399,
92401,
147865,
153160,
222092,
437107,
1286890,
1286892,
1286893,
1286894,
1294231,
1294232,
},
["Welcome to Silverpine Credit"] = {
83384,
},
["Forcecast Intro Camera"] = {
83390,
},
["Maruut Conversation Credit"] = {
83407,
},
["I Ain't Sayin': Summon Thrashing Pumpkin"] = {
83409,
},
["I Ain't Sayin': Summon Pome Wraith"] = {
83410,
},
["I Ain't Sayin': Summon Corn Stalker"] = {
83411,
},
["Force Flying"] = {
83412,
},
["Dark Ranger Velonara Shadow Channel Cathedral gjc"] = {
83413,
},
["Bind Will"] = {
83432,
84246,
},
["Summon Lt Add Effect"] = {
83435,
},
["Summon Lt Add Periodic"] = {
83436,
},
["Summon Lt Add Trigger"] = {
83437,
},
["Summon Caster Add Periodic"] = {
83440,
},
["Summon Caster Add Trigger"] = {
83441,
},
["Summon Caster Add Effect"] = {
83442,
},
["Free Dragon"] = {
83447,
83589,
83590,
83591,
},
["Aquatic Form (Visual)"] = {
83448,
},
["Force Player to Summon Anduin"] = {
83451,
},
["Escorting Zen'Kiki"] = {
83456,
83819,
},
["No Mana Cost, Mana Regen"] = {
83458,
},
["Magical Chains"] = {
83464,
83467,
84238,
86802,
86803,
86805,
},
["Shockwave Summon Search"] = {
83466,
},
["Elemental Spawn Effecct"] = {
83469,
},
["Arcane Missiles Trainer"] = {
83470,
},
["Eject Passengers 3-8"] = {
83477,
},
["Water Explosion (Down)"] = {
83479,
},
["Stormcaller Ping"] = {
83483,
},
["The Worst Druid: Wildlife Kill"] = {
83484,
},
["Zen'Kiki Guardian Aura"] = {
83485,
},
["Sharpbeak Taxi - Camp to Jintha'Alor - Force Cast"] = {
83486,
},
["Chain"] = {
83487,
90106,
122071,
144171,
152686,
154200,
154201,
155751,
155753,
159528,
159531,
169946,
175770,
175774,
178670,
179847,
182257,
182383,
191992,
192104,
202024,
202025,
211409,
234022,
234023,
237616,
255821,
255822,
321096,
337588,
347160,
347637,
1311852,
1311853,
1311854,
},
["Termination"] = {
83489,
83490,
},
["Call Winds"] = {
83491,
},
["Blessing of Al'Akir"] = {
83493,
},
["Taxi: Aerie Peak to Stormfeather Outpost"] = {
83496,
},
["Swirling Winds"] = {
167203,
328576,
359592,
},
["Eternal Flame"] = {
83503,
},
["Blight of Ozumat"] = {
83506,
83525,
83585,
83607,
83672,
},
["Unnatural Power"] = {
83507,
299150,
299151,
},
["No Mana Cost"] = {
83511,
},
["Heal Me!"] = {
83514,
83517,
84281,
},
["Doomweed Haze"] = {
83523,
},
["Summon Blight of Ozumat"] = {
83524,
83606,
},
["[DND] Falling"] = {
83569,
},
["Blight Concoction"] = {
83573,
},
["Grilling"] = {
83577,
},
["Grounded"] = {
83581,
116610,
139252,
194899,
204719,
},
["Summon Forsaken Bat"] = {
83584,
},
["Insane Rambling"] = {
83586,
},
["Question Slave"] = {
83588,
},
["Shadowstride"] = {
83599,
87543,
},
["Forsaken Bat Aura"] = {
83600,
},
["Time Dilation"] = {
83601,
233296,
233297,
233298,
361029,
393828,
},
["Stone Touch"] = {
83603,
},
["Summon Hearthglen Mustang"] = {
83604,
},
["Whinny"] = {
83605,
},
["Atrophic Poison"] = {
83609,
381637,
},
["Human Carrying a Barrel"] = {
83610,
},
["Nether Blindness"] = {
83611,
},
["Cyclone Winds"] = {
83612,
84092,
},
["Human Carrying a Plank"] = {
83615,
},
["Spider Slay"] = {
83621,
},
["Bloodbath"] = {
83639,
83640,
90394,
90395,
90923,
90925,
113344,
186727,
186728,
335096,
461288,
},
["Spider Slay Kill Credit"] = {
83642,
},
["Slippery Suds"] = {
274516,
},
["Throw Land Mines Target Trigger"] = {
83646,
},
["Summon Kite Add Effect"] = {
83647,
},
["Summon Kite Add Trigger"] = {
83648,
},
["Summon Kite Add Periodic"] = {
83649,
},
["Raging Smash"] = {
83650,
},
["Kite Add Spawn Speed"] = {
83651,
},
["Hammer Fist"] = {
83654,
83655,
141104,
},
["Summon Burning Spirits"] = {
83656,
},
["Summon Temple Finale Camera"] = {
83659,
},
["Koristrasza's Breath"] = {
83664,
},
["Coldbringer Check"] = {
83674,
},
["Cue Anduin Interrogation"] = {
83679,
},
["Set Health (Random 75-100%)"] = {
83680,
},
["Frenzied Assault"] = {
83693,
107120,
107121,
125900,
125902,
134983,
146527,
146531,
146535,
146536,
236720,
236725,
279051,
279052,
279056,
279061,
340056,
391140,
},
["Prelude to Flamelash"] = {
83694,
},
["Temple Finale Camera Timer"] = {
83696,
},
["Phase Shift: Temple Completion"] = {
83700,
},
["Summon Berserkers"] = {
83701,
},
["Cosmetic - Uldum Statue Anim Kit"] = {
83702,
87617,
87640,
},
["Above Water"] = {
83704,
},
["Scorching Breath"] = {
294480,
405708,
},
["Anduin Interrogation"] = {
83708,
},
["Earth Crack"] = {
84175,
153600,
153632,
153636,
153637,
},
["Plague Bomb"] = {
83716,
267648,
},
["Cosmetic - Fire Beam State Base"] = {
83740,
},
["Cosmetic - Frost Beam State Base"] = {
83741,
},
["Cosmetic - Lightning Beam State Base"] = {
83742,
},
["Cosmetic - Twilight Fire Beam State Base"] = {
83743,
},
["Water Ward"] = {
83745,
},
["Air Ward"] = {
83746,
},
["Shrinkshroom"] = {
83747,
},
["Summon Deathstalker Yorick"] = {
83751,
},
["Summon Crowley"] = {
83752,
84055,
85877,
187008,
187011,
187020,
},
["Summon Bloodfang"] = {
83753,
84054,
85878,
90209,
},
["Despawn All Summons"] = {
83754,
83770,
83840,
83935,
84011,
84065,
84066,
84173,
84174,
84940,
85080,
85165,
85166,
85520,
85865,
88763,
88794,
89294,
89982,
90127,
90131,
90204,
90414,
90749,
91357,
91392,
91606,
94430,
97583,
110766,
129857,
168608,
362926,
},
["Cancel Summon"] = {
83755,
247973,
247974,
247975,
247976,
247977,
},
["Summon Hiding Spot"] = {
83756,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Waterbolt"] = {
83757,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Firebolt"] = {
83758,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Airbolt"] = {
83759,
},
["Spider Slay Aura"] = {
83761,
},
["Summon Crowley/Bloodfang Master"] = {
83762,
},
["Armoire Camera"] = {
83763,
83764,
84103,
84111,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Earthbolt"] = {
83765,
},
["Bear Form (Visual)"] = {
83766,
},
["Armore Camera"] = {
83768,
83769,
84104,
84112,
},
["Hearthglen Mustang"] = {
83771,
},
["Conversation Trigger 01"] = {
83773,
83774,
83782,
84076,
},
["Conversation Trigger 02"] = {
83775,
83777,
83955,
84077,
85602,
},
["Conversation Trigger 03"] = {
83779,
83787,
85604,
},
["Reverse Cast Ride Vehicle"] = {
83781,
83904,
84109,
84470,
84898,
91945,
119963,
183933,
192549,
198177,
211703,
255427,
255428,
258344,
289028,
292278,
296886,
304226,
305113,
465246,
},
["Conversation Trigger 04"] = {
83784,
85202,
85606,
},
["Kill Credit Yorick"] = {
83786,
},
["Hide in Armoire"] = {
83788,
},
["Stamp On Mushroom"] = {
83789,
},
["Armoire Invis"] = {
83793,
},
["Fungal Craze"] = {
83796,
},
["Kirtonos Spit"] = {
83797,
},
["Earthbolt"] = {
83799,
},
["Gargoyle Spit Aura"] = {
83800,
},
["Poolstool"] = {
83803,
},
["Shuffletruffle"] = {
83805,
},
["Cosmetic - Air Channel"] = {
83809,
},
["Cosmetic - Water Channel"] = {
83810,
237594,
279908,
},
["Cosmetic - Fire Channel"] = {
83811,
},
["Captive Plaguebear Freed"] = {
83813,
},
["Crushing Earth"] = {
240653,
240688,
409258,
},
["Skitterweb Web"] = {
83826,
83827,
},
["Cow Innards Visible"] = {
83828,
},
["Drunken Seadog"] = {
83829,
83831,
83832,
},
["Cosmetic Wildhammer Fog"] = {
83830,
},
["Summon Orc Crate"] = {
83835,
},
["Summon Twilight Striker"] = {
83836,
},
["Pick Up Orc Crate"] = {
83837,
83838,
},
["Orc Sea Pup"] = {
83839,
},
["Kill Credit Sea Dog Crate"] = {
83843,
},
["End Ambush"] = {
83846,
},
["North Tide's Fire"] = {
83859,
},
["Stone Spike"] = {
83861,
170925,
170926,
170927,
170928,
343060,
343063,
343067,
},
["Sea Pup Trigger"] = {
83865,
},
["Idle 1.25 sec - Explode"] = {
83880,
83881,
},
["Sick"] = {
83885,
89491,
255503,
},
["Twilight Gate Complete"] = {
83886,
},
["Elemental Gate Complete"] = {
83887,
},
["Mulgore - Coldridge Valley - Judgment Credit Periodic"] = {
83888,
},
["Idle 1.50 sec - Explode"] = {
83890,
83891,
},
["Idle 1.75 sec - Explode"] = {
83892,
83893,
},
["Idle 2 sec - Explode"] = {
83894,
83895,
},
["Consumption Effect"] = {
83900,
},
["Barrel Bash"] = {
83901,
},
["Clear Tidal Surge"] = {
83909,
},
["Cancel Consumption Ride"] = {
83911,
},
["Entering Aura"] = {
83912,
},
["Leaving Aura"] = {
83913,
},
["Eavesdropping Credit"] = {
83916,
},
["Shuriken Toss"] = {
83918,
114014,
193411,
193412,
},
["Free Webbed Victim"] = {
83919,
83921,
83927,
},
["Throw Bananas"] = {
83920,
},
["Summon Squawky Jr."] = {
83932,
},
["Reinforce"] = {
83942,
83943,
},
["Hasty Hearth"] = {
83944,
},
["The Quick and the Dead"] = {
83950,
84559,
},
["Guild Mail"] = {
83951,
},
["For Great Justice"] = {
83953,
118483,
},
["Mobile Banking"] = {
83958,
},
["Honorable Mention"] = {
83959,
83960,
},
["Agatha Broadcast"] = {
83978,
},
["Bond of the Val'kyr"] = {
83979,
84204,
},
["Summon Skystrider"] = {
83980,
},
["Summon Agatha"] = {
83982,
85152,
85870,
91768,
},
["Skystrider Exhaust Flames"] = {
83984,
},
["Blight Spray"] = {
88945,
89441,
96365,
192614,
248956,
255226,
261748,
268652,
282163,
282781,
283878,
284989,
286400,
},
["Clear Spirit Power"] = {
83987,
},
["Notify Agatha"] = {
83990,
},
["Diagonal Slide"] = {
83991,
},
["Summon Ebon Gargoyle"] = {
83994,
},
["Diagonal Slide Effect"] = {
83995,
},
["Summon FTM 01"] = {
83998,
},
["Summon FTM 02"] = {
83999,
},
["Summon FTM 03"] = {
84000,
},
["Summon FTM 04"] = {
84001,
},
["Summon FTF 01"] = {
84002,
},
["Summon FTF 02"] = {
84003,
},
["Summon FTF 03"] = {
84004,
},
["Summon FTF 04"] = {
84005,
},
["Elementium Grapple Line Break"] = {
84008,
},
["Doomhowl"] = {
84012,
84992,
},
["Summon Enthralled Val'kyr"] = {
84016,
84149,
84198,
},
["Flight of the Val'kyr"] = {
84017,
84691,
84692,
84693,
84695,
85073,
85074,
1252190,
1252191,
1252517,
1252527,
},
["Air Shield"] = {
84018,
},
["Generic Quest Invisibility 13"] = {
84020,
},
["Close Escort: Earthen Catapult Arm"] = {
84023,
},
["Close Escort: Earthen Catapult Trunk 01"] = {
84024,
},
["Close Escort: Earthen Catapult Trunk 02"] = {
84025,
},
["Close Escort: Earthen Catapult Wheel"] = {
84026,
},
["Close Escort: Earthen Catapult Beam 01"] = {
84027,
},
["Close Escort: Earthen Catapult Beam 02"] = {
84028,
},
["Rise! Summon Effect"] = {
84029,
},
["Spinal Pierce"] = {
84031,
96099,
},
["Samuelson Unmasked"] = {
84033,
},
["Update Zone Auras and Phase Shift (Demon Creator)"] = {
84034,
1289720,
},
["Smelt Obsidium"] = {
84038,
},
["Diamant Ping 000"] = {
84040,
},
["Diamant Ping 000, Master"] = {
84041,
},
["Diamant Ping 001"] = {
84042,
},
["Diamant Ping 001, Master"] = {
84043,
},
["Diamant Ping 002"] = {
84044,
},
["Diamant Ping 002, Master"] = {
84045,
},
["Diamant Ping 003"] = {
84046,
},
["Diamant Ping 003, Master"] = {
84047,
},
["Diamant Ping 004"] = {
84048,
},
["Diamant Ping 004, Master"] = {
84049,
},
["Diamant Ping 005"] = {
84050,
},
["Diamant Ping 005, Master"] = {
84051,
},
["Summon Fenris Actors"] = {
84053,
},
["Summon Phin Odelic"] = {
84056,
},
["Summon Bartolo Ginsetti"] = {
84057,
},
["Summon Loremaster Dibbs"] = {
84058,
},
["Summon Magistrate Henry Maleb"] = {
84059,
},
["Summon Caretaker Smithers"] = {
84060,
},
["Summon Sophia"] = {
84061,
},
["Emote State - Applause / Cheer"] = {
84062,
},
["Cosmetic - State Dead (Animation Kit)"] = {
84063,
359824,
364075,
},
["Stone Spike Explosion"] = {
84064,
},
["Summon Fenris Camera"] = {
84068,
},
["Summon Therazane"] = {
84069,
},
["Emote State - Shout / Cheer"] = {
84070,
},
["Emote State - Exclaim / No"] = {
84072,
},
["Deepholm Intro Teleport"] = {
84073,
},
["Summon Chest Visual"] = {
84074,
},
["General Trigger 08"] = {
84078,
},
["General Trigger 09"] = {
84079,
},
["Throw Knife"] = {
84088,
103597,
419460,
1222072,
1222086,
},
["Seat 02"] = {
84090,
84091,
90791,
90792,
91658,
91659,
},
["Forcecast Teleport"] = {
84093,
},
["Blood of the Worgen"] = {
84094,
84095,
84096,
84097,
84098,
84099,
},
["Headhunter Spears"] = {
84100,
},
["Deepholm Intro Taxi"] = {
84101,
},
["General Trigger 10"] = {
84102,
84107,
},
["Slimesplosion Blob"] = {
84105,
},
["Ozumat Channel Backwards"] = {
84110,
},
["Force Cast Fenris Camera"] = {
84113,
},
["General Trigger 11"] = {
84114,
253555,
263800,
281053,
},
["Crystal Absorb Channel"] = {
84115,
},
["Set Therazane Faction Neutral"] = {
84116,
},
["See Quest Invis 16"] = {
84117,
87015,
89340,
91970,
98415,
98539,
105160,
106494,
124266,
},
["Sit Ground / Sit Loop / Ground Up on fade"] = {
84119,
},
["Cosmetic - Strike Impact (Visual Only - Base - no sound)"] = {
84121,
},
["Call Scorpid"] = {
84126,
89424,
},
["Summon Lordaeron Actors"] = {
84127,
},
["Summon Sylvanas + Horse"] = {
84128,
},
["Summon FT Felstone 01"] = {
84129,
},
["Summon FT Felstone 02"] = {
84130,
},
["Summon FT Felstone 03"] = {
84131,
},
["Summon FT Andorhal 01"] = {
84132,
},
["Summon FT Andorhal 02"] = {
84133,
},
["Summon FT Andorhal 03"] = {
84134,
},
["Summon FT Andorhal 04"] = {
84135,
},
["Projectile Goods"] = {
84136,
84138,
84141,
84142,
84144,
},
["Notify Val'kyr"] = {
84145,
84195,
},
["Razor Edge"] = {
84146,
},
["Wailing Siren"] = {
84152,
},
["Petrified Delicacies Complete Trigger"] = {
84153,
},
["Call to Arms"] = {
84155,
160051,
161332,
161334,
161337,
161340,
161341,
161363,
161364,
161368,
161369,
161370,
161371,
161676,
161677,
161678,
161679,
161904,
161929,
161930,
161931,
164978,
166291,
166331,
173678,
174884,
174888,
176427,
176429,
176455,
176456,
188735,
258372,
283662,
338387,
339625,
339626,
339637,
339646,
345917,
348123,
395266,
395268,
397251,
},
["Cancel Pebble Summon Aura"] = {
84156,
},
["Fallen Drake"] = {
84160,
},
["Energy Capture"] = {
84163,
},
["Summon Forsaken Warhorse"] = {
84164,
},
["Ride Sylvanas Horse"] = {
84166,
},
["Depleted Totem Credit"] = {
84170,
},
["Forsaken Trooper"] = {
84177,
},
["Petrified Gloom Bat Cover"] = {
84178,
},
["General Trigger 01"] = {
84179,
84194,
270887,
287761,
},
["Kill Me"] = {
84180,
84181,
244898,
},
["Lordaeron Complete"] = {
84185,
},
["Stand Anim w/ No Variants"] = {
84188,
110851,
},
["Lordaeron Area Aura"] = {
84189,
},
["Despawn Enthralled Val'kyr Guardian"] = {
84191,
},
["Dreadguard Salute"] = {
84199,
84200,
},
["The Reckoning: Summon Sylvanas"] = {
84208,
},
["The Reckoning: Summon Koltira"] = {
84209,
},
["Glyph of Deflection"] = {
84210,
},
["The Reckoning: Summon Camera"] = {
84211,
},
["The Reckoning: Channel Target Sylvanas"] = {
84214,
},
["Naga Worship"] = {
84216,
},
["Twilight Sermon Completion Credit"] = {
84217,
},
["The Reckoning: Summon Portal"] = {
84218,
},
["The Reckoning: Channel Target Koltira"] = {
84219,
},
["The Reckoning: Channel Target Portal"] = {
84221,
},
["Vehicle - Switch to Seat 1"] = {
84223,
281427,
},
["Vehicle - Switch to Seat 2"] = {
84224,
},
["Vehicle - Switch to Seat 3"] = {
84225,
},
["Vehicle - Switch to Seat 4"] = {
84226,
},
["Feral Spirit Link"] = {
84230,
84231,
84236,
84237,
},
["The Reckoning: Chain 01"] = {
84239,
},
["Summon Crocolisk"] = {
84242,
105309,
},
["Stealthed"] = {
84244,
342366,
343019,
},
["The Reckoning: Force Phase"] = {
84252,
},
["The Reckoning: Master Script"] = {
84255,
},
["Skull Crush"] = {
84256,
277112,
},
["The Reckoning: Cancel Phase and Teleport"] = {
84257,
},
["The Reckoning: Summon Your Doppelganger"] = {
84258,
},
["Crawling Claw"] = {
92137,
},
["Powder Keg"] = {
84265,
196318,
205237,
205291,
},
["Summon Horse"] = {
84267,
},
["Summon Lady Humps"] = {
84268,
86753,
},
["Reverse Cast Ride - CUSTOM"] = {
84273,
},
["Dust Explosion State Small"] = {
84277,
},
["Summon Harrison"] = {
84278,
87673,
89360,
90384,
90727,
91527,
92855,
94010,
94051,
94249,
94276,
94576,
},
["Summon Chest 00"] = {
84279,
},
["Summon Chest 01"] = {
84280,
},
["Summon Brazier Bunny"] = {
84284,
},
["Summon Cloned Image"] = {
84285,
85911,
86266,
86782,
87668,
90717,
94055,
94141,
},
["Reverse Cast Mirror Image"] = {
84287,
85913,
86271,
86783,
87669,
90745,
91429,
93995,
97281,
97650,
98066,
98580,
111233,
153034,
287844,
310783,
},
["Release Ebon Gargoyle Credit"] = {
84289,
},
["A Different Approach: Bunny to Zen'Kiki"] = {
84290,
},
["Summon Pygmy"] = {
84291,
},
["Phase Timer"] = {
84292,
},
["Phase Quest 1 and Transform"] = {
84293,
},
["Ping All Summons 01"] = {
84295,
},
["Daze Self"] = {
84296,
87691,
},
["Lit Fuse"] = {
84299,
137481,
465559,
1218010,
},
["Fuse Mod Aura Vision"] = {
84300,
},
["Ping All Summons 02"] = {
84302,
},
["Ping Harrison 00"] = {
84303,
},
["Reverse Cast - Ping Harrison"] = {
84304,
},
["Dark Resurrection"] = {
84307,
332830,
333031,
},
["The Good People of Hearthglen: Vant Credit"] = {
84312,
},
["The Good People of Hearthglen: Mendelev Credit"] = {
84313,
},
["Summon Chests"] = {
84314,
},
["The Good People of Hearthglen: Bree Credit"] = {
84315,
},
["The Good People of Hearthglen: Alphus Credit"] = {
84316,
},
["Player Spawn Nuke"] = {
84320,
},
["Summon Nuke Bunny"] = {
84322,
},
["Play Alarm Sound"] = {
84326,
},
["Burning Sacrifice"] = {
84327,
},
["Player Spawn Chests Vehicle"] = {
84328,
},
["Chests Invisible Beam"] = {
84329,
},
["Summon Chests Vehicle"] = {
84330,
},
["Metamorphosis Visual"] = {
84332,
},
["Summon Dreadmaul"] = {
84333,
},
["Teleport Camera"] = {
84334,
84830,
86952,
89322,
89351,
90802,
91427,
93475,
93944,
93948,
94018,
94056,
94190,
94250,
95489,
97399,
98080,
246109,
},
["Reverse Cast Ride Camera Bunny (Seat 5)"] = {
84335,
},
["Eject Demon Creator"] = {
84337,
},
["Teleport Player"] = {
84338,
89349,
90093,
90341,
90496,
90812,
91747,
91820,
92101,
94546,
94670,
94689,
95222,
95856,
97003,
97410,
97629,
97665,
97714,
97932,
97937,
98063,
98156,
98823,
102784,
102835,
104421,
104548,
105056,
106009,
110360,
110535,
110778,
110998,
113741,
114601,
116373,
116602,
117759,
125382,
129944,
129947,
137541,
139936,
140740,
141311,
170303,
170392,
217765,
236016,
246089,
272114,
290972,
305326,
305597,
316718,
319082,
347277,
347295,
},
["Camera Bunny Eject"] = {
84339,
},
["Volatile Seaforium Blastpack"] = {
84409,
},
["Eject Self"] = {
84341,
},
["Holographic Projector"] = {
84349,
},
["Annoying Buzz"] = {
84350,
},
["Goblin Barbecue"] = {
84351,
84352,
84429,
},
["Very Satisfied"] = {
84354,
},
["Stone Visual"] = {
84355,
},
["Create Portal (Blue Portal)"] = {
84358,
},
["Blue Portal"] = {
84359,
},
["Ride Stormbeak"] = {
84362,
},
["Without Captain or Crew Completion"] = {
84363,
},
["Camera 1"] = {
84364,
},
["Camera 2"] = {
84365,
},
["Teleport - Baradin Hold"] = {
84367,
},
["Arcane Shackles"] = {
84368,
210603,
},
["Summon Gold Pile"] = {
84369,
},
["Zeppy Cosmetic"] = {
84371,
},
["Summon Drum & Flames"] = {
84373,
},
["Water Explosion"] = {
84376,
100598,
226848,
268989,
385293,
464509,
},
["Uther's Blessing: Area Aura"] = {
84377,
},
["Uther's Blessing"] = {
84378,
187359,
},
["Collect Forsaken Insignia"] = {
84379,
},
["Teleport - Slagworks"] = {
84380,
},
["Teleport - Warden's Vigil"] = {
84381,
},
["Teleport - Ironclad Garrison"] = {
84382,
},
["Teleport - East Spire"] = {
84383,
},
["Teleport - South Spire"] = {
84384,
},
["Teleport - West Spire"] = {
84385,
},
["Ophelia's Halo"] = {
84388,
},
["Tawn Winterbluff Credit"] = {
84397,
},
["Stormcaller Mylra Credit"] = {
84398,
},
["Hargoth Dimblaze Credit"] = {
84399,
},
["Ophelia's Transform"] = {
84400,
},
["Skull Shoulders"] = {
84401,
},
["Handful of Obsidium Bolts"] = {
84403,
},
["Authentic Jr. Engineer Goggles"] = {
84406,
},
["High-Powered Bolt Gun"] = {
84411,
},
["Lure Master Tackle Box"] = {
84415,
},
["Elementium Toolbox"] = {
84416,
},
["Volatile Thunderstick"] = {
84417,
},
["Finely-Tuned Throat Needler"] = {
84420,
},
["Loot-a-Rang"] = {
84421,
},
["Cardboard Assassin"] = {
94548,
},
["Heat-Treated Spinning Lure"] = {
84430,
},
["Overpowered Chicken Splitter"] = {
84431,
},
["Kickback 5000"] = {
84432,
},
["Launch Quest"] = {
84437,
85968,
86592,
87965,
93079,
93217,
96356,
97334,
97335,
97336,
101618,
102470,
102796,
103090,
105423,
106467,
111622,
112086,
118019,
118577,
124050,
128267,
129199,
129202,
129207,
129209,
129214,
130044,
130057,
130058,
130059,
130064,
130072,
130565,
130566,
130567,
130568,
130570,
130572,
130578,
130582,
131745,
131749,
175328,
175354,
175363,
176352,
180189,
180190,
180191,
180194,
180201,
180206,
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
275292,
278113,
279850,
279851,
281532,
284076,
285147,
285241,
285242,
285244,
285249,
285251,
285782,
310656,
321200,
321201,
325496,
326143,
337925,
349792,
444445,
},
["Face Rip"] = {
84440,
89217,
},
["Bloody Explosion (Green) (World)"] = {
84444,
},
["Crystalline Barrier"] = {
84445,
},
["Searing Breath"] = {
369799,
371017,
402048,
402049,
407393,
412556,
417312,
},
["Summon Provincial Minuteman 1 (Pet)"] = {
84452,
},
["General Trigger 1 on Rocks"] = {
84453,
},
["Summon Provincial Minuteman 2"] = {
84456,
},
["Summon Provincial Minuteman 3"] = {
84457,
},
["Summon Provincial Minuteman 4"] = {
84458,
},
["Detect Sparkle Aura"] = {
84459,
},
["Combat Training"] = {
84460,
343235,
},
["Sparkle Aura"] = {
84461,
89097,
93096,
},
["Earth Commune"] = {
84462,
},
["Portal to the Maelstrom"] = {
84463,
84464,
},
["Toss Bomb"] = {
84467,
84468,
273204,
275557,
},
["General Trigger 2 to Current Target"] = {
84471,
},
["Escort Harrison Initialize"] = {
84473,
},
["Summon Harrison 00"] = {
84475,
},
["Harrison Escort Periodic"] = {
84476,
},
["Harrison Aura"] = {
84477,
},
["Harrison Ping Self Applied"] = {
84478,
},
["Harrison Ping Self Removed"] = {
84479,
},
["Farmers' Militia"] = {
84480,
},
["Generic Quest Invisibility Detection 10"] = {
84481,
96718,
},
["Summon Provincial Minuteman 1 (Guardian)"] = {
84482,
},
["The Depravity of the Forsaken: Summon Camera"] = {
84483,
},
["The Depravity of the Forsaken: Summon Aradne"] = {
84484,
},
["Crystalline Surge"] = {
84493,
},
["General Trigger 4 to Current Target"] = {
84494,
},
["The Depravity of the Forsaken: Summon Val'kyr 2"] = {
84503,
},
["Mortally Wounded"] = {
84511,
93469,
130855,
183989,
247540,
},
["Teleport to Deepholm"] = {
84513,
84515,
},
["Barrel of Explosive Ale"] = {
84516,
84517,
},
["Thunder Crash"] = {
188644,
},
["[DND] Immune"] = {
84523,
},
["The Depravity of the Forsaken: Force Phase"] = {
84525,
},
["Ale Frenzy"] = {
84528,
},
["Generic Camera Channeling Beam"] = {
84530,
88168,
},
["Cosmetic Net"] = {
84531,
84536,
112838,
160214,
},
["The Depravity of the Forsaken: Aradne Lightning"] = {
84532,
},
["Zealotry"] = {
84535,
269262,
270596,
284459,
},
["Static Cling"] = {
171094,
171098,
211062,
390286,
390335,
390338,
390437,
390438,
396004,
412610,
412611,
412612,
415214,
},
["Ride Orc Demolisher"] = {
84549,
84569,
},
["Depletion"] = {
84550,
146360,
},
["Lying Wounded 1"] = {
84557,
},
["Lying Wounded 2"] = {
84558,
},
["Blood in the Water"] = {
84563,
128014,
153237,
153248,
175378,
175379,
216263,
270547,
276431,
276433,
279893,
279895,
297927,
297942,
358443,
358459,
358460,
358461,
},
["Blade Barrier"] = {
84567,
103419,
149661,
149664,
149696,
},
["Abandon Demolisher"] = {
84573,
},
["Jet Stream"] = {
84576,
84577,
84578,
84610,
89771,
90675,
90676,
390949,
390956,
390995,
391000,
391001,
405103,
462817,
462820,
465949,
},
["Deflecting Winds"] = {
84589,
},
["Storm Surge"] = {
84596,
88055,
88056,
275336,
},
["Rocked"] = {
141200,
141201,
397705,
},
["Twister"] = {
131682,
131683,
131693,
154663,
},
["Summon Harrison 01"] = {
84600,
},
["Harrison Throw Staff"] = {
84602,
},
["Defender Control Bonus"] = {
84606,
},
["Bastion of Defense"] = {
84608,
199128,
},
["Summon Staff Bunny"] = {
84624,
},
["On To Something Quest Complete"] = {
84625,
},
["Staff Impact"] = {
84639,
},
["Sleet Storm"] = {
1286763,
1286769,
1286949,
1287414,
},
["Wind Chill"] = {
449731,
},
["Vehicle Timer Aura"] = {
84648,
},
["Norsala Interact Credit"] = {
84649,
},
["Transform Staff"] = {
84656,
},
["Feralas Sentinel"] = {
84657,
},
["Freewind Brave"] = {
84658,
},
["Moonbeam Visual"] = {
84660,
96433,
98717,
128281,
193218,
240200,
240977,
},
["Generic Quest Invisibility 16"] = {
84667,
},
["Phase Shift 1"] = {
84676,
},
["Staff Camera Beam"] = {
84681,
},
["Reverse Cast Ride S2"] = {
84686,
},
["Player Cast Beam"] = {
84688,
},
["Short Circuit Visual"] = {
84689,
93530,
94659,
},
["Short Circuit Visual 01"] = {
84690,
},
["[DND] Create Item - Sapta (H)"] = {
84694,
},
["[DND] Create Item - Sapta (A)"] = {
84696,
},
["[DND] Create Item - Totem (H)"] = {
84697,
},
["[DND] Create Item - Totem (A)"] = {
84698,
},
["Teleport to Therazane's Throne"] = {
84699,
100335,
},
["Teleport to Temple of Earth"] = {
84700,
},
["Lightning Impact"] = {
84701,
},
["Blue Glow"] = {
84702,
},
["Staff to Watcher Beam"] = {
84703,
},
["See Quest Invis 17"] = {
84704,
90941,
91971,
94680,
98218,
105161,
109067,
124267,
},
["See Quest Invis 18"] = {
84707,
87236,
89216,
94477,
98071,
105162,
124268,
175590,
},
["Presence of Cenarius"] = {
86464,
},
["Beach Head Control"] = {
84719,
84720,
},
["Blue Glow Base"] = {
84744,
},
["Staff to Watcher Beam Backup"] = {
84750,
},
["Fossilized Raptor"] = {
90619,
},
["Fossilized Hatchling"] = {
89693,
},
["Quest Invisibility 10"] = {
84753,
348617,
},
["Quest Invisibility 15"] = {
84755,
},
["Quest Invisibility 5"] = {
84756,
88195,
},
["Quest Invisibility 20"] = {
84757,
},
["Invisibility Detection Quest 5"] = {
84758,
89521,
89531,
89559,
91416,
},
["Invisibility Detection Quest 10"] = {
84759,
},
["Invisibility Detection Quest 20"] = {
84760,
},
["Invisibility Detection Quest 1"] = {
84761,
},
["Beam Test"] = {
84764,
},
["Invisibility Detection Quest 10 PLAYER"] = {
84771,
},
["Invisibility Detection Quest 5 PLAYER"] = {
84772,
},
["Timer Aura - Invis Detect 10"] = {
84773,
},
["Invisibility Detection Quest 15 PLAYER"] = {
84774,
},
["Timer Aura - Invis Detect 20"] = {
84775,
},
["Invisibility Detection Quest 20 PLAYER"] = {
84777,
},
["Timer Aura - Cancel See Invis 5 and 10"] = {
84778,
},
["Reverse Cast Ride S3 (DEMON CREATOR)"] = {
84779,
101334,
},
["Camera to Statue Beam"] = {
84781,
85333,
},
["Timer Aura - Add See Invis 15"] = {
84787,
},
["Fleshburner Cosmetic Fire Aura"] = {
84788,
},
["Fleshburner Cosmetic Fire Start"] = {
84789,
},
["Forsaken Communication Device"] = {
84793,
},
["Dwarven Drinking Cup 2"] = {
84796,
},
["Augh"] = {
84805,
84808,
84809,
},
["Orc Blade"] = {
84818,
},
["Female Dwarf Carrying a Twilight Barrel"] = {
84823,
},
["Sound FX 00"] = {
84826,
},
["Shield Mastery"] = {
84827,
169688,
},
["Dismantle"] = {
84832,
207777,
386488,
386490,
390515,
},
["Blade Strike"] = {
84834,
},
["Incoming Artillery"] = {
84841,
},
["Soul Blade"] = {
84849,
},
["Artillery Barrage"] = {
108040,
108041,
175840,
175856,
175858,
175859,
175860,
175861,
175862,
175863,
175870,
175874,
177852,
177864,
177877,
177878,
177879,
177880,
177881,
177882,
177900,
246110,
467424,
467426,
467427,
},
["Tentacle Ground Burst Effects"] = {
84860,
},
["Tentacle of Isorath Transform"] = {
84861,
},
["Start Quest: Master Sergeant Zaren"] = {
84870,
},
["Generic Quest Invisibility 1 (Vehicle)"] = {
84877,
},
["Haywire"] = {
139324,
246185,
246897,
246965,
254391,
296080,
301491,
303540,
463331,
466093,
467542,
472990,
1216193,
1217752,
1217756,
},
["Gilneas Camera 01"] = {
84882,
84884,
},
["Gilneas Camera 02"] = {
84885,
},
["Generic Quest Invisibility 9"] = {
84886,
},
["See Quest Invis 9"] = {
84889,
84894,
94050,
98115,
99040,
102398,
108842,
108879,
114608,
131437,
},
["Earthen Wing Flight Aura (ADD AREA RESTRICT)"] = {
84895,
},
["Summon Fiona's Caravan"] = {
84897,
85066,
85393,
},
["Putrefy"] = {
84900,
1244030,
1255821,
1270475,
},
["Traveling Party"] = {
84901,
},
["Summon Tarenar Sunstrike"] = {
84902,
85217,
85402,
85405,
},
["The Rattle of Bones: Summon Arikara"] = {
84903,
},
["The Writ of History: Summon Arikara"] = {
84905,
},
["The Drums of War: Summon Arikara"] = {
84906,
},
["Generic Quest Invisibility 2 (Vehicle)"] = {
84908,
},
["Joseph's Hunting Blade"] = {
84910,
},
["Lava Seed"] = {
84913,
},
["Liquid Ice"] = {
84914,
},
["Seat 03"] = {
84920,
84921,
90794,
90795,
91660,
91661,
},
["Seat 01"] = {
84926,
84927,
},
["Quest Credit: What Tomorrow Brings"] = {
84929,
},
["Teleport to Telescope"] = {
84930,
},
["Summon Gilneas Camera"] = {
84936,
},
["Summon Arthura"] = {
84941,
85154,
85869,
},
["Arthura/Belmont Broadcast"] = {
84942,
},
["Gilneas Summon Master Aura"] = {
84943,
},
["Summon Belmont"] = {
84944,
85079,
},
["Gravity Crush"] = {
84948,
314054,
315576,
},
["Invoking the Serpent: The Rattle of Bones"] = {
84949,
},
["Invoking the Serpent: The Writ of History"] = {
84953,
},
["Invoking the Serpent: The Drums of War"] = {
84954,
},
["See Quest Invis 19"] = {
84955,
94478,
94683,
98070,
108694,
124269,
},
["Generic Quest Invisibility 19"] = {
84957,
},
["Tranquilized"] = {
84958,
286380,
465184,
},
["Amidst Death, Life: Flower Aura"] = {
84961,
},
["Inquisition"] = {
200439,
202527,
204239,
207028,
219697,
},
["Slipstream"] = {
84965,
84978,
84980,
84988,
84989,
85016,
85017,
85021,
85063,
85394,
85395,
85396,
85397,
87713,
87740,
89498,
89499,
89500,
89501,
95911,
95912,
207065,
207067,
207090,
207095,
207119,
207146,
212034,
212058,
214244,
255809,
301180,
301190,
301428,
305085,
309840,
309841,
309842,
315626,
315637,
322893,
1254359,
1285779,
},
["Overcharge Effect"] = {
84972,
},
["Deploy Siege Mode"] = {
84974,
},
["General Trigger 01 => Belmont"] = {
84975,
},
["Tower Range Finder"] = {
84979,
},
["No Weapons for You!: Weapon Rack Fire"] = {
84981,
},
["Creator See Invis"] = {
84984,
},
["Cosmetic - Chains (Base -> Left Hand)"] = {
84990,
},
["Cosmetic - Chains (Base -> Right Hand)"] = {
84991,
},
["Rayne Transform"] = {
84995,
},
["Wolfsbane Oil"] = {
85003,
},
["Surge of Conquest"] = {
182072,
},
["Initialize Event"] = {
85012,
},
["Surge of Dominance"] = {
85013,
85027,
92218,
99719,
99742,
102435,
105137,
126705,
182057,
182067,
182070,
190027,
},
["Surge of Victory"] = {
85014,
182071,
},
["Summon Harrison 02"] = {
85018,
},
["Summon Watcher 00"] = {
85019,
},
["Godfrey Quest Credit"] = {
85036,
},
["Update Godfrey Interactions"] = {
85037,
},
["Teleport to Vashj'ir"] = {
221694,
},
["Grand Crusader"] = {
85043,
85416,
},
["Thunderbrew's Hard Ale Grow"] = {
85070,
},
["Generic Quest Invisibility 3 (Vehicle)"] = {
85076,
},
["Leave Siege Mode"] = {
85078,
},
["General Trigger 02"] = {
85081,
},
["Quest Credit: The Great Escape"] = {
85091,
},
["Update Player Auras"] = {
85092,
},
["Honor and Strength: Summon Rogues"] = {
85093,
},
["Honor and Strength: Summon Rogue SW"] = {
85094,
},
["Honor and Strength: Summon Rogue SE"] = {
85095,
},
["Generic Quest Invisibility 7"] = {
85096,
},
["See Quest Invis 7"] = {
85097,
90431,
91950,
92033,
94704,
97747,
98542,
102396,
102875,
105307,
105396,
118028,
127437,
},
["Creator Summon Debris"] = {
85116,
},
["Thrown Visual"] = {
85118,
},
["Siege Cannon"] = {
85122,
85123,
85125,
85167,
183699,
224969,
235536,
235542,
260164,
263277,
},
["Summon Watcher Mount Bunny MAIN"] = {
85142,
},
["Summon Neferset Infantry 1"] = {
85148,
},
["Summon Forsaken Front Actors"] = {
85149,
},
["Summon Cromush"] = {
85151,
85868,
90407,
90408,
},
["Summon Daschla"] = {
85153,
85871,
},
["Summon Walden"] = {
85155,
85518,
85926,
},
["Summon Godfrey"] = {
85156,
85517,
85925,
},
["Summon Ashbury"] = {
85157,
85519,
},
["Summon Neferset Infantry 2"] = {
85162,
},
["Summon Neferset Infantry 3"] = {
85163,
},
["Summon Forsaken Front Camera"] = {
85164,
},
["Summon Neferset Watcher 1"] = {
85168,
},
["Summon Neferset Watcher 2"] = {
85169,
},
["Nahom Battle Master"] = {
85171,
},
["Cosmetic - Cauldron Explosion (AOE)"] = {
85172,
},
["Cosmetic - BIG Cauldron Explosion (AOE)"] = {
85173,
},
["Godfrey Kill Credit"] = {
85177,
},
["Summon Ramkahen Infantry 1"] = {
85180,
},
["Ping Ramkahen Infantry"] = {
85187,
},
["Move Ramkahen Infantry"] = {
85188,
85212,
},
["Orc Carrying Red Dragon Egg"] = {
85193,
},
["False Start"] = {
85194,
363282,
},
["Orc Shouldering Red Dragon Egg"] = {
85196,
},
["Godfrey Transform"] = {
85198,
},
["Ashbury Transform"] = {
85200,
},
["Walden Transform"] = {
85201,
},
["Target Demon Creator"] = {
85203,
},
["Forcecast Nahom Battle Master"] = {
85204,
},
["Cancel 85149"] = {
85206,
},
["Summon Nahom Battle Camera"] = {
85208,
},
["Quest Invis 12"] = {
85213,
},
["Summon Axebite Grunt"] = {
85214,
},
["Despawn Same Creator"] = {
85215,
},
["Summon Gidwin Goldbraids"] = {
85218,
85404,
96564,
},
["Summon Ramkahen Archers 1"] = {
85224,
},
["Ping Light Bunny"] = {
85225,
},
["Move Ramkahen Archers"] = {
85226,
},
["Sun's Radiance"] = {
85227,
90113,
92728,
131695,
},
["Human Carrying Red Dragon Egg"] = {
85229,
},
["Human Shouldering Red Dragon Egg"] = {
85230,
},
["Dwarf Carrying Red Dragon Egg"] = {
85231,
},
["Blink Impact"] = {
85237,
},
["Dust Explosion"] = {
85238,
94026,
120296,
165427,
283759,
},
["Summon Dust Bunny 00"] = {
85239,
},
["Pygmy"] = {
85246,
},
["Magic Burst Impact"] = {
85249,
134651,
},
["Templar's Verdict"] = {
138169,
404427,
},
["Lucan's Enchantment"] = {
85262,
},
["Summon Argent Warden NW"] = {
85263,
},
["Summon Argent Warden NE"] = {
85264,
},
["Summon Argent Warden SE"] = {
85265,
},
["Summon Argent Warden SW"] = {
85266,
},
["Catch Fall"] = {
85268,
85269,
85274,
85275,
85282,
89517,
89522,
89524,
89525,
89526,
214109,
214110,
255634,
255635,
255636,
255637,
391049,
},
["Summon Lirastrasza"] = {
85270,
},
["Lirastrasza High Elf Transform"] = {
85271,
},
["Portal Cosmetic Beam"] = {
85273,
97703,
},
["Portal Beam Periodic Effect Summon"] = {
85276,
},
["Two-Fisted Skull Bash"] = {
85279,
},
["Two-fisted Skull Bash"] = {
85280,
},
["Lurk Resurrect"] = {
85281,
},
["Transport Phase Aura"] = {
85287,
},
["Raging Blow"] = {
85288,
85384,
96103,
316452,
316453,
},
["Pooled Blood Puddle Visual"] = {
85290,
102254,
},
["Lurk Search"] = {
85291,
85294,
86456,
86493,
413555,
413557,
413565,
},
["Vermillion Sentinel Grab State"] = {
85292,
},
["Drake Swoop"] = {
85293,
},
["Summon Vermillion Sentinel"] = {
85295,
},
["Summon Ride Bunny - Foot"] = {
85296,
},
["Load Screen Phase Aura"] = {
85297,
},
["Ping Foot Seat"] = {
85298,
},
["Reverse Cast Ride Seat 1"] = {
85299,
192114,
280937,
280938,
280963,
280964,
280965,
280966,
280967,
280968,
280969,
280970,
280971,
280972,
280973,
280974,
280975,
280976,
280977,
280978,
280979,
281699,
328162,
330655,
438460,
438461,
438462,
438463,
438464,
438465,
438466,
438467,
438468,
438469,
438470,
1303444,
},
["Summon Ride Bunny - Calf"] = {
85300,
},
["Ping Calf Seat"] = {
85301,
},
["Summon Ride Bunny - Hand"] = {
85302,
},
["Ping Hand Seat"] = {
85303,
},
["Summon Ride Bunny - Arm"] = {
85304,
},
["Ping Arm Seat"] = {
85305,
},
["Summon Ride Bunny - Neck"] = {
85306,
},
["Ping Neck Seat"] = {
85307,
},
["Watcher Ping Head Seat"] = {
85309,
},
["Ping Head Seat"] = {
85310,
},
["Summon Ride Bunny - Head"] = {
85312,
},
["Ping Jump Seat"] = {
85313,
},
["Generic Quest Invisibility 4 (Vehicle)"] = {
85314,
},
["Portal to Dalaran Crater"] = {
85317,
},
["Portal to the Sepulcher"] = {
85318,
},
["Summon Jump Seat"] = {
85321,
},
["Summon Portal"] = {
85322,
162408,
189995,
199495,
199952,
203523,
217643,
298360,
323840,
323857,
421526,
421579,
1287924,
},
["Forcecast Summon Lirastrasza"] = {
85324,
},
["Ping Watcher Mount"] = {
85326,
},
["Disabling Impact"] = {
85328,
},
["Camera to Harrison Beam"] = {
85329,
},
["Creator Summon Camera"] = {
85331,
},
["Lirastrasza Credit"] = {
85332,
},
["Summon Vex'tul"] = {
85334,
},
["Vex'tul Death"] = {
85337,
},
["Summon Chest Target"] = {
85338,
},
["Draconic Mending"] = {
85340,
85343,
85344,
85345,
294204,
294210,
300294,
363986,
376247,
},
["Ping Dust Bunnies"] = {
85341,
},
["Cosmetic - Alpha State 0% - Allow While Dead"] = {
85342,
},
["Summon Dust Bunny 01"] = {
85346,
},
["Ping Watcher Rider"] = {
85347,
},
["Summon Dust Bunny 02"] = {
85348,
},
["Gravely Wounded"] = {
85352,
148491,
204237,
208093,
210985,
211699,
1251027,
},
["Vermillion Mender Credit"] = {
85353,
},
["Puffer Breath"] = {
85354,
},
["Ping Finale Actors"] = {
85357,
},
["Transport Phase Bunny Spell"] = {
85358,
},
["Worgen Druid Form"] = {
85359,
},
["Portal to the Ambermill"] = {
85360,
},
["Transdimensional Shift"] = {
85361,
},
["Fury of Al'akir"] = {
85365,
85367,
},
["Blowdart Anim Replacement"] = {
85370,
},
["Rescue Survivor"] = {
85372,
},
["Dimensional Beam"] = {
85373,
},
["Skeleton Spawn Effect"] = {
85374,
},
["Summon Lightning"] = {
85375,
109062,
},
["Kill Credit: TD Warfare Chapter III"] = {
85376,
},
["Sand Burst"] = {
85377,
85843,
},
["Summon Thordun"] = {
85378,
},
["Kill Credit for Wildhammer Escort"] = {
85382,
},
["Update Player Phase/Auras"] = {
85398,
85954,
89457,
94634,
134209,
150096,
152542,
153431,
221842,
387852,
1218007,
1228505,
},
["Generic Quest Invisibility 5 (Vehicle)"] = {
85399,
},
["Dimensional Collapse"] = {
85400,
},
["Consuming Flame"] = {
421316,
},
["Detect: Quest Invis Zone 20 (Ambermill Shield)"] = {
85406,
},
["Ogres & Ettins: Cosmetic Throw Boulder - South"] = {
85407,
},
["Gravely Wounded Sleep State"] = {
85408,
},
["Ambermill Mage Transform"] = {
85409,
},
["Archmage Altaeric Transform"] = {
85410,
},
["Pooled Blood"] = {
85412,
85470,
85476,
},
["Pooled Blood Grow Visual"] = {
85413,
85414,
},
["See Thordun in the Shores"] = {
85426,
},
["See Thordun in Highbank"] = {
85427,
},
["Pooled Blood Transform"] = {
85430,
},
["Duskwing's Flare Visual"] = {
85432,
},
["Landro's Loot Box"] = {
85435,
},
["Wicked Blade"] = {
85436,
115024,
333376,
333387,
344230,
},
["Summon Flower, Red"] = {
85439,
},
["Summon Flower, Red Stemmed"] = {
85440,
},
["Summon Flower, Blurple"] = {
85441,
},
["Summon Flower, Blurple Stemmed"] = {
85442,
},
["Summon Flower, Green"] = {
85443,
},
["Summon Flower, Green Stemmed"] = {
85444,
},
["Narianna's Enchantment"] = {
85447,
},
["Detonation Master"] = {
85450,
},
["Death Walk"] = {
85451,
},
["Stray Land Mine - Summon Explosion Bunny"] = {
85452,
},
["Scourge Siege Engineer Information"] = {
85453,
},
["Ogres & Ettins: Cosmetic Throw Boulder - North"] = {
85465,
},
["Hand Cast Visual"] = {
85469,
85475,
},
["Laser Beam Force Reset"] = {
85472,
},
["[DND] Hide Text"] = {
85474,
},
["Congealed Blood"] = {
85477,
258525,
},
["Call in the Artillery: Cannonball - South"] = {
85485,
},
["Call in the Artillery: Cannonball - Southwest"] = {
85486,
},
["Call in the Artillery: Cannonball - Northeast"] = {
85489,
},
["Force Vermillion Egg"] = {
85491,
},
["Call in the Artillery: Cannonball - North"] = {
85493,
},
["Speed of Light"] = {
1227878,
},
["Uldum Mercenary Kit"] = {
85500,
},
["Vermillion Strafe Master"] = {
85507,
},
["Battlefront Broadcast"] = {
85515,
},
["Battlefront Summon Master Aura"] = {
85516,
},
["Vile Aegis"] = {
85521,
},
["Land Mine Periodic"] = {
85523,
},
["Might of the Forsaken"] = {
280844,
416272,
},
["Shape Portal"] = {
85528,
},
["Portal to Stormwind Visual"] = {
85530,
},
["See Portal in Highbank"] = {
85533,
},
["Vicious Blow"] = {
85534,
186692,
248353,
},
["Smothering Overgrowth"] = {
85535,
},
["Stormwind Portal to Highbank"] = {
85545,
},
["Highbank Portal to Stormwind"] = {
85546,
},
["Mod Aura Vision - Scout's Journal"] = {
85548,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 1)"] = {
85549,
112882,
116228,
},
["Reanimate Corpsebeast"] = {
85550,
},
["SI:7 Drop: Summon Wildhammer Gryphon"] = {
85552,
},
["The Baron's Cannon - Parachute Periodic"] = {
85557,
},
["The Baron's Cannon - Force Cast Fall Aura"] = {
85558,
},
["Loot Sparkles (Mod Aura Vision 1)"] = {
85560,
},
["Portal to Highbank Visual"] = {
85561,
},
["Summon Baron's Cannon Bunny"] = {
85565,
},
["Chilling Winds"] = {
326787,
326795,
},
["Quest Credit: Of No Consequence"] = {
85580,
},
["Of No Consequence Dummy"] = {
85581,
},
["Steamwheedle Blast-Chute"] = {
85582,
},
["Lightwell's Glow"] = {
85591,
},
["Light Barrage"] = {
85593,
258051,
258052,
258055,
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
["Holy Overload"] = {
85594,
},
["Light Barrage Visual"] = {
85601,
},
["Force Trigger"] = {
85603,
85605,
85607,
85744,
},
["Fiona's Lucky Charm"] = {
85612,
},
["Gidwin's Weapon Oil"] = {
85613,
},
["Tarenar's Talisman"] = {
85614,
},
["Pamela's Doll"] = {
85615,
},
["Vex'tul's Armbands"] = {
85616,
},
["Argus' Journal"] = {
85617,
},
["Rimblat's Stone"] = {
85618,
},
["Beezil's Cog"] = {
85619,
},
["Quest Invis 7"] = {
85629,
},
["Slower Tentacle Stand"] = {
85630,
85632,
85633,
},
["Kor'kron Drop: Summon Crushblow Wind Rider"] = {
85631,
},
["Companion Periodic Heal"] = {
85642,
},
["Shadowed Spear"] = {
85644,
},
["GFR: Summon Gidwin Goldbraids"] = {
85649,
},
["GFR: Summon Baroness Anastari"] = {
85650,
},
["GFR: Summon Tarenar Sunstrike"] = {
85651,
},
["GFR: Summon Fiona"] = {
85652,
},
["GFR: Summon Rimblat Earthshatter"] = {
85653,
},
["Azil Visual"] = {
85654,
},
["GFR: Summon Argus Highbeacon"] = {
85655,
},
["GFR: Summon Vex'tul (Live)"] = {
85656,
},
["GFR: Summon Lord Raymond George"] = {
85657,
},
["GFR: Summon Vex'tul (Dead)"] = {
85658,
},
["GFR: Summon Pamela Redpath"] = {
85659,
},
["GFR: Summon Camera"] = {
85663,
},
["Move the Mountain: Hidden Explosives Detonated"] = {
85665,
},
["Guardian Taunt"] = {
85667,
},
["Roundhouse Kick"] = {
85668,
115156,
121250,
128304,
128305,
138708,
165553,
182680,
},
["Agro Protectors Script"] = {
85670,
},
["Tower Range Finder Periodic"] = {
85671,
},
["Agro Protectors"] = {
85672,
},
["Summon Dempsey"] = {
85678,
},
["GFR: Summon Doppelganger"] = {
85680,
},
["Boot Toss"] = {
85681,
},
["GFR: Mirror Image Aura"] = {
85682,
},
["GFR: Script Effect Player Cast Mirror Image"] = {
85683,
},
["Stand Anim Variation 0 Only"] = {
85684,
},
["Agro Protectors Aura"] = {
85688,
},
["Fox's Cunning"] = {
85690,
},
["Commune With Spirits"] = {
140251,
},
["Move the Mountain: Summon Skullcrusher the Mountain"] = {
85698,
},
["Dragonmaw Strike"] = {
85700,
146704,
146747,
},
["Move the Mountain: Purple Cloud"] = {
85701,
},
["Cancel Sapphire Sight"] = {
85703,
},
["Choking Sands Visual"] = {
85704,
},
["Holy Power!"] = {
85705,
},
["Firebloom"] = {
166489,
166490,
166560,
166562,
166567,
166572,
},
["Skyfall"] = {
85719,
87850,
124084,
189634,
},
["Popping Corn"] = {
85723,
85724,
85729,
},
["Unarmed Smash"] = {
85732,
},
["Pumpkin Smash"] = {
85735,
},
["Conversation Trigger 06"] = {
85743,
},
["Crowley Subdued and Captured"] = {
85750,
},
["Summon Enraged Trogg"] = {
85754,
},
["Winds Distance Checker"] = {
85763,
},
["Plague Bomb Mist"] = {
85764,
},
["TAD Tractor Beam"] = {
85771,
},
["Ride TAD"] = {
85772,
},
["Force Cast Ride TAD"] = {
85775,
},
["Summon Mortar Bunny"] = {
85778,
},
["Cosmetic - Alpha State 50% (Allow While Dead)"] = {
85779,
},
["Runescroll of Fortitude II"] = {
85785,
},
["Corrupted Soul"] = {
85790,
155229,
184700,
},
["Rage of the Darkcloud"] = {
85791,
},
["Soul Shatter"] = {
318349,
1317491,
1317564,
},
["Create Scout's Journal"] = {
85796,
},
["Create Broken Spectacles"] = {
85798,
},
["DPS Caster Crit Damage Bonus"] = {
85801,
},
["Selfless Healer"] = {
85804,
216777,
469434,
},
["Cancel Summon Tarenar Sunstrike"] = {
85807,
},
["Generic Quest Invisibility 6 (Vehicle)"] = {
85809,
},
["See Quest Invis 20"] = {
85810,
87867,
89215,
89949,
91953,
98304,
99354,
107027,
108695,
152426,
},
["Chieftan's Call"] = {
85812,
85814,
85815,
},
["Generic Quest Invisibility 20"] = {
85813,
},
["GFR: Summon Beezil Linkspanner"] = {
85833,
},
["Ancestral Fortitude"] = {
85838,
85856,
},
["ForBEARance"] = {
85847,
},
["Companion Chat Spell"] = {
85848,
},
["Pamela's Doll - Summon"] = {
85849,
},
["Void Soul"] = {
85850,
85852,
140521,
140522,
},
["Chain Visual 2"] = {
85861,
},
["Mortar Being Fired"] = {
85862,
},
["Summon Slyvanas"] = {
85864,
},
["Silverpine Finale Master Summon Script"] = {
85872,
85955,
},
["Flow of Gratitude"] = {
85873,
},
["Summon Wyrmbane"] = {
85879,
},
["Silverpine Finale Master Summon Script (Bad Guys)"] = {
85880,
},
["AICast Bad Guy Summon"] = {
85881,
},
["Powder Keg Mod Aura Vision"] = {
85884,
},
["Summon Watcher 01"] = {
85885,
},
["Deathblade Shredder - Missile Launcher Visual"] = {
85886,
},
["Summon Watcher Mount Bunny 01"] = {
85887,
},
["Argent Flare Visual"] = {
85888,
},
["Argent Flare"] = {
85889,
},
["Ping Watcher Mount 01"] = {
85890,
},
["Camera to Statue Beam 01"] = {
85893,
},
["Summon Watcher 02"] = {
85895,
},
["Summon Watcher Mount Bunny 02"] = {
85896,
},
["Summon Salvage Expert"] = {
85897,
},
["Summon Highbank Skirmisher"] = {
85899,
},
["Up to the Citadel: Summon SI:7 Squad Commander"] = {
85902,
},
["Up to the Citadel: Summon SI:7 Agent"] = {
85903,
},
["Ping Finale Actors 01"] = {
85905,
},
["Summon Watcher 03"] = {
85907,
},
["Summon Watcher Mount Bunny 03"] = {
85908,
},
["Repairs"] = {
85910,
},
["Summon Deathblade Shredder"] = {
85914,
},
["Up to the Citadel: Summon Kor'kron Squad Commander"] = {
85916,
},
["Up to the Citadel: Summon Kor'kron Assassin"] = {
85917,
},
["Defending a Shredder"] = {
85921,
},
["Pre-Tipping Aura"] = {
85923,
},
["Silverpine Finale Master Summon Script (Godfrey+)"] = {
85924,
},
["Summon Asbhury"] = {
85927,
},
["AICast Godfrey+ Summon"] = {
85928,
},
["Transform Creator"] = {
85929,
},
["Summon Falling Rocks 00"] = {
85930,
},
["Sylvanas Trigger 01"] = {
85931,
},
["Reverse Cast Summon Rocks"] = {
85932,
},
["Summon Rocks Script"] = {
85933,
},
["Shield of the Val'kyr"] = {
85934,
},
["Summon Falling Rocks 01"] = {
85935,
},
["Summon Falling Rocks 02"] = {
85936,
},
["Summon Dust Bunny 03"] = {
85937,
},
["Summon Dust Bunny 04"] = {
85938,
},
["Summon Dust Bunny 05"] = {
85939,
},
["Summon Dust Bunny 06"] = {
85940,
},
["Summon Dust Bunny 07"] = {
85941,
},
["Summon Dust Bunny 08"] = {
85942,
},
["Summon Dust Bunny 09"] = {
85943,
},
["See Invis 10"] = {
85945,
152674,
},
["Creator Cast See Invis"] = {
85947,
},
["Festering Strike"] = {
85948,
295871,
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
["Fetid Absorption"] = {
86002,
},
["Unresponsive"] = {
86003,
86022,
},
["Blackfallow Ink"] = {
86004,
},
["Inferno Ink"] = {
86005,
},
["Illustrious Grand Master Scribe"] = {
86009,
},
["Twilight Meteorite"] = {
88518,
},
["Up to the Citadel: Cho'gall's Backhand"] = {
86032,
},
["Hand of Gul'dan"] = {
206844,
1250273,
},
["Unleash Earth"] = {
99708,
},
["Deep Breath"] = {
86059,
125030,
386509,
405814,
406098,
406227,
406247,
408570,
408576,
409026,
409675,
413074,
459479,
},
["Cancel See Invis 11"] = {
86060,
},
["Up to the Citadel: Summon Cho'gall - Horde"] = {
86062,
},
["Flamethrower Backpack"] = {
86066,
158495,
},
["Decontaminate Stage 1"] = {
86075,
},
["Ravenous Slash"] = {
86076,
},
["Generic Bravo Company Tech"] = {
86078,
},
["Ground Slash"] = {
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
["High-Powered Shot"] = {
86090,
},
["Nethermancy"] = {
86091,
},
["Leather Specialization"] = {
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
["Mail Specialization"] = {
86099,
86100,
86108,
86538,
366524,
},
["Plate Specialization"] = {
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
["Open"] = {
86131,
86306,
151824,
232354,
232397,
235647,
238601,
256838,
257387,
289932,
291165,
312418,
317780,
324813,
352932,
356634,
358867,
449502,
1216653,
1219095,
1219488,
},
["Close"] = {
86135,
86312,
257388,
289933,
291164,
324814,
352977,
},
["Greymane Combat Transform FX"] = {
86141,
},
["Spin"] = {
86142,
213331,
},
["Shake"] = {
86145,
444659,
444841,
454765,
1254354,
1254378,
},
["A Fiery Reunion: Initiate Goldmine Channel at Magmatooth"] = {
86201,
},
["Soothing Breeze"] = {
374426,
},
["Twilight Extinction"] = {
86227,
},
["Stalking"] = {
86237,
206676,
285632,
417023,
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
["Orbs of the Stars"] = {
86263,
},
["Maximus Shoot"] = {
86265,
87021,
},
["Cyclone Shield"] = {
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
["Storm's Edge"] = {
86310,
413156,
},
["Liam Camera Channel"] = {
86285,
},
["Slash Crate"] = {
86286,
},
["Collapsing Twilight Portal"] = {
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
["Unstable Twilight"] = {
86301,
86302,
103766,
},
["Gather Strength"] = {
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
["Hold On Tight!"] = {
86332,
},
["Unbinding: Enslaved Inferno On Death"] = {
86333,
},
["Inferno's Invocation"] = {
86334,
},
["Unbinding: Enslaved Tempest On Death"] = {
86335,
},
["Tempest's Blessing"] = {
86336,
},
["Unbinding: Enslaved Waterspout On Death"] = {
86337,
},
["Waterspout's Favor"] = {
86338,
},
["Summon Tempest"] = {
86340,
413150,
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
["Seahorse Mount Instruction"] = {
86358,
},
["Dragonmaw Banner"] = {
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
["Sweeping Whirlwind"] = {
86374,
},
["Swiftsteel Inscription"] = {
86375,
},
["Wildhammer Banner"] = {
86376,
86393,
},
["Dazzling Destruction"] = {
86379,
86386,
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
["Presence of Hakkar"] = {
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
["Lionsmane Inscription"] = {
86401,
},
["Inscription of the Earth Prince"] = {
86402,
},
["Felfire Inscription"] = {
86403,
},
["Opalescent Prison"] = {
86407,
},
["Bubble Explosion"] = {
86411,
86413,
},
["Leper Gnome Zombie Anim"] = {
86414,
},
["Twilight Protection Buff"] = {
86415,
},
["Cayden Ambush Quest Credit"] = {
86417,
},
["Summon Fusion Core"] = {
86418,
},
["Fusion Core"] = {
86419,
86427,
},
["Fusion Core Aura"] = {
86420,
},
["Gnaws to Bait Beam Ping"] = {
86423,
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
["Bloody Explosion LARGE"] = {
86438,
},
["Wind Storm"] = {
86453,
86455,
403706,
},
["Mount Speed Mod: Standard Ground Mount"] = {
86457,
307623,
},
["Mount Speed Mod: Epic Ground Mount"] = {
86458,
307622,
},
["Mount Speed Mod: Standard Flying Mount"] = {
86459,
307621,
},
["Mount Speed Mod: Epic Flying Mount"] = {
86460,
307620,
},
["Mount Speed Mod: Legendary Flying Mount"] = {
86461,
307619,
},
["Launch Shark Weak Aura"] = {
86462,
},
["Launch Shark Weak"] = {
86463,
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
["Fabulous Flames"] = {
86495,
86503,
86506,
},
["Mount Speed Mod: Walking Speed Ground Mount"] = {
86496,
86518,
},
["Water of Life"] = {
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
261944,
265932,
307906,
311099,
364242,
376877,
419373,
424043,
441851,
453346,
1288334,
},
["Gnaws Stun Player"] = {
86517,
},
["Invisible Beam - track channel target"] = {
86520,
},
["Ride Gnaws II"] = {
86521,
},
["Gnaws Death Sentence"] = {
86523,
},
["Loot Coilshell Sifter Ping"] = {
86527,
},
["Inflated Air Balloon"] = {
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
["Theldurin's Fist"] = {
86561,
},
["TDDC 1: Knockback Elemental"] = {
86563,
},
["TDDC 1: Destroy Rock Heap"] = {
86564,
},
["Teleport to Moonglade"] = {
86565,
86587,
224881,
},
["Modified Earth Elemental"] = {
86566,
},
["Cancel Spirit Vision"] = {
86567,
},
["Background Aura"] = {
86568,
86576,
},
["Tiny Teeth!"] = {
86569,
86593,
},
["Shale Flurry"] = {
86570,
86571,
},
["Shake off Crocs"] = {
86573,
},
["Ride Aura"] = {
86577,
430214,
},
["Basket of Crocs"] = {
86578,
},
["Wooden Raft"] = {
86579,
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
["Burn Dragonmaw Body"] = {
86601,
},
["Vicious Slice"] = {
86604,
87337,
1223111,
},
["Rumbling Rush"] = {
86606,
},
["Engulfing Magic"] = {
86607,
},
["Mysterious Fortune Card"] = {
86609,
},
["Crystalline Kick"] = {
86610,
},
["TDDC 1: Skybox Effect"] = {
86612,
},
["Darkmoon Card of Destruction"] = {
86615,
},
["Book of Blood"] = {
86616,
},
["Emerald Rain"] = {
86617,
},
["Maddening Call"] = {
86620,
1223112,
},
["TDDC 1: Theldurin Transform"] = {
86621,
},
["Mr. Goldmine's Wild Ride: Summon Mine Cart"] = {
86625,
},
["TDDC 1: Summon Deathwing"] = {
86628,
},
["Lord Rottington's Pressed Wisp Book"] = {
86640,
},
["Dungeoneering Guide"] = {
86641,
},
["Divine Companion"] = {
86642,
},
["Battle Tome"] = {
86643,
},
["Origami Beetle"] = {
89187,
},
["Key to the Planes"] = {
86648,
},
["Runed Staff"] = {
86649,
},
["Rosethorn Staff"] = {
86652,
},
["Silver Inlaid Staff"] = {
86653,
},
["Forged Documents"] = {
86654,
89244,
},
["SOTS Summon"] = {
86658,
},
["Guardian of Ancient Kings"] = {
175548,
},
["Halthar Sends His Mount Away"] = {
86671,
},
["TDDC 3: Summon Martek's Hog"] = {
86675,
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
["The Baron's Cannon - Parachute Periodic (South to Baba's)"] = {
86686,
},
["The Baron's Cannon - Force Cast Fall Aura (South To Baba's)"] = {
86687,
},
["Power Sweep"] = {
86709,
},
["Twilight Strike"] = {
86713,
},
["TDDC 2: Channel to Deathwing"] = {
86714,
},
["Supremacy of the Storm"] = {
413191,
},
["TDDC 2: Weather"] = {
86723,
},
["Wildly Stabbing"] = {
86726,
86727,
},
["Soul Tear"] = {
190753,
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
["Flayer Flurry"] = {
86733,
86734,
},
["Initiate Goldmine"] = {
86735,
},
["Deep Bruise"] = {
86738,
},
["Mr. Goldmine's Wild Ride: Resummon Initiate Goldmine QG"] = {
86739,
},
["Dirty Blow"] = {
86740,
},
["Mr. Goldmine's Wild Ride: Mine Cart Sound 02"] = {
86742,
},
["Chain Hook"] = {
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
154666,
286221,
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
["Inspect Waiting Citizen"] = {
86762,
87143,
},
["Summon Stormwind Guard"] = {
86764,
},
["Mercurial Absorption"] = {
86766,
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
["Quicksilver Corruption"] = {
86790,
},
["Cosmetic - Nature Beam State Base"] = {
86794,
},
["Wild Energy"] = {
136738,
232020,
232021,
},
["Wild Energy Passive"] = {
86801,
},
["Magnetic Attraction"] = {
86804,
},
["Ride Horde Hauler"] = {
86807,
},
["Igniting"] = {
86809,
123729,
284805,
284808,
284810,
396954,
},
["Mercury Rain"] = {
86810,
86811,
},
["Player Transform"] = {
86813,
},
["Bash Head"] = {
86814,
215535,
},
["Ping Camera 00"] = {
86815,
},
["Giant's Bane"] = {
86816,
},
["Mad Dash"] = {
86820,
161088,
161089,
161090,
161102,
162160,
169225,
175726,
},
["Talk (With UseStanding impact)"] = {
86823,
},
["[DND] Cloned Cultist - 01 - Summon"] = {
86828,
},
["Sober"] = {
86829,
},
["[DND] Cloned Cultist - 02 - Visual Appearance"] = {
86831,
},
["Devouring Flames"] = {
86832,
86833,
90944,
90945,
},
["Experimental Burrow"] = {
86842,
},
["Ping All Actors 00"] = {
86843,
},
["Shadow Eruption"] = {
317782,
457446,
},
["Master Ping All Actors"] = {
86848,
},
["Cosmetic Green Cloud"] = {
86853,
},
["Collecting"] = {
86855,
143394,
149927,
162411,
170102,
170122,
170161,
173973,
173984,
173987,
173991,
174001,
180123,
188951,
197697,
200098,
214766,
220364,
221238,
221250,
233060,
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
272616,
279588,
279674,
279680,
280378,
280859,
282183,
282616,
284400,
290581,
291920,
292180,
295877,
296433,
298960,
301108,
301658,
311162,
311583,
311674,
312942,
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
346449,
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
362113,
362297,
365763,
366819,
368483,
368486,
368487,
371684,
374373,
374608,
375858,
387540,
388727,
389150,
389899,
391134,
394442,
396468,
399000,
399001,
399015,
400125,
406306,
407417,
407741,
408064,
409086,
410726,
410809,
411785,
419824,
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
461493,
462691,
464304,
464709,
465893,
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
1226259,
1231449,
1231508,
1233199,
1239073,
1242423,
1243468,
1245140,
1246454,
1246641,
1246710,
1246719,
1246789,
1250180,
1256061,
1258229,
1258359,
1258366,
1259445,
1265473,
1265477,
1265506,
1265508,
1270167,
1270168,
1275597,
1275599,
1275624,
1275627,
1275661,
1276333,
1277248,
1277858,
1279395,
1282377,
1283568,
1283683,
1283698,
1286607,
1286668,
1286671,
1289501,
1290282,
1294043,
1294625,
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
1310407,
1310788,
1310823,
1311631,
1312747,
1313453,
1314198,
1317829,
1318729,
},
["Pewter Drinking Cup"] = {
86857,
},
["Ceramic Funeral Urn"] = {
86864,
},
["Worn Hunting Knife"] = {
86865,
},
["Bone Gaming Dice"] = {
86866,
},
["Torment of the Sundered Earth"] = {
86867,
},
["Summon Beak"] = {
86868,
},
["Beak Guardian Aura"] = {
86869,
},
["Hork"] = {
86878,
},
["Inscribe Jewelcrafting Design"] = {
86887,
},
["Inscribe Leatherworking Pattern"] = {
86889,
},
["Inscribe Enchanting Design"] = {
86891,
},
["[DND] Arrested Cultist Credit"] = {
86897,
},
["Inscription of Shattered Crystal"] = {
86906,
},
["[DND] Arrest Cultist Credit Aura"] = {
86910,
},
["Take Off Anim Kit"] = {
86915,
92569,
},
["[DND] Arrested Cultist Delivery Credit"] = {
86924,
},
["Arcanum of the Earthern Ring"] = {
86931,
},
["Arcanum of Hyjal"] = {
86932,
},
["Arcanum of the Highlands"] = {
86933,
},
["Arcanum of Ramkahen"] = {
86934,
},
["Under Arrest"] = {
86938,
87177,
99365,
},
["Place Cultist Candle"] = {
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
["Learning by Example"] = {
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
["Terrain Expert"] = {
86972,
},
["Permitted Flight Area"] = {
86973,
},
["Dragonsbane"] = {
86975,
},
["Fire and Water"] = {
86976,
},
["Kneecapper"] = {
86977,
},
["Invisible Beam TEST"] = {
86979,
},
["Deadly Drive"] = {
86980,
},
["Mechanical Aptitude"] = {
86982,
},
["28 Chapters Later"] = {
86983,
},
["Tol'vir Stoneform"] = {
86985,
},
["Donnelly Ping"] = {
86987,
},
["Living Forever"] = {
86988,
},
["Teleport Lady Humps"] = {
86990,
},
["The Great Hunt"] = {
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
},
["Blam Turret"] = {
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
["Power Burst"] = {
353245,
353291,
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
["Ice Storm"] = {
87053,
87055,
87103,
87406,
87408,
87469,
87472,
88239,
190201,
1294028,
},
["Disrupt Ritual: Dwarven District"] = {
87054,
},
["Disrupt Ritual: Cathedral Square"] = {
87056,
},
["Disrupt Ritual: The Park"] = {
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
["Summon Pygmy 06"] = {
87078,
},
["Summon Pygmy 07"] = {
87079,
},
["Summon Spiderling"] = {
87082,
98893,
99281,
203499,
217622,
221381,
239946,
260892,
260893,
266141,
},
["Summon Spiderlings"] = {
87084,
155215,
227307,
257498,
339540,
394918,
394920,
},
["Fusion Speed"] = {
87094,
},
["Netted"] = {
87097,
134111,
278820,
294329,
296135,
397022,
},
["Might of Lordaeron"] = {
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
["Disrupt Ritual: The Drag"] = {
87144,
},
["Disrupt Ritual: Valley of Honor"] = {
87145,
},
["Disrupt Ritual: West Gate"] = {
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
["Long Arm of the Law"] = {
87172,
205279,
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
["Sin and Punishment"] = {
131556,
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
["Alliance Banner"] = {
87214,
134107,
178686,
178691,
178692,
178693,
1246074,
},
["Lean Left!"] = {
87217,
},
["Return to Blam: Summon Viable Egg"] = {
87218,
},
["Lean Right!"] = {
87219,
},
["Fiery Resolve"] = {
425653,
},
["Throw Witchalok Blade"] = {
87222,
},
["Overseer Idra'kess: Nespirah Abscess"] = {
87227,
},
["Fiery Barrier"] = {
87231,
},
["Beam Clash"] = {
87234,
},
["Generic Quest Invisibility 18"] = {
87237,
},
["Zero Power"] = {
87239,
123476,
},
["Arcane Expulsion"] = {
1249133,
},
["Douse Fire"] = {
87269,
313232,
313464,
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
256136,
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
87270,
},
["Player Water Bucket Check"] = {
87271,
},
["Give Player Water Bucket"] = {
87272,
},
["Olaf's Mighty Shout"] = {
87274,
87283,
},
["Olaf's Shield Wall"] = {
87275,
87282,
},
["Baelog's Valhalla Shot"] = {
87276,
87281,
},
["Baelog's Warcry"] = {
87280,
},
["Eric's Charge"] = {
87278,
},
["Eric's Pocket Potion"] = {
87279,
87284,
},
["Stonard Attack - Skybox"] = {
87292,
},
["Play Sound: Rock Loop"] = {
87297,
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
["Veil of Shimmering Sand"] = {
87322,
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
["Blow Dart"] = {
87341,
193258,
270302,
270510,
272693,
272704,
277409,
1253745,
},
["Harrison Cast Sound Calf Seat EXIT 02"] = {
87343,
},
["Harrison Calf Seat ROPE Sound"] = {
87345,
},
["Poisonous Mushroom"] = {
426670,
426690,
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
["Ethereal Form"] = {
87354,
208258,
236067,
},
["Skullcrusher the Mountain: Summon Skullcrusher the Mountain"] = {
87357,
},
["Skullcrusher the Mountain: Summon Cho'gall"] = {
87358,
},
["Tomb-Stalker's Strike"] = {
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
["Curse of the Tombs"] = {
87382,
},
["Viking Helmet"] = {
87391,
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
["Adventurer's Rush"] = {
87402,
},
["Collapsing Star"] = {
87405,
136800,
227161,
227236,
311985,
353632,
1223174,
1223183,
1223186,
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
1233093,
1233098,
1233165,
1233175,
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
["Lumber"] = {
87443,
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
["Princess' Ribbon"] = {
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
["A Chill Runs Up Your Spine"] = {
87569,
294293,
},
["Shadow's Orders Periodic Trigger"] = {
87576,
},
["Flame's Orders Periodic Trigger"] = {
87581,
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
["Jurrix's Fiery Blast"] = {
87612,
},
["Jurrix's Time Warp"] = {
87611,
},
["Shadowstride Reversecast"] = {
87600,
},
["Summon Shadowstride Bunny"] = {
87605,
},
["Gargal's Mighty Shout"] = {
87606,
87614,
},
["Gargal's Shield Wall"] = {
87607,
87613,
},
["Amakkar's Kidney Shot"] = {
87608,
},
["Amakkar's Pocket Potion"] = {
87609,
87610,
},
["Titanic Guardian Fireball"] = {
87620,
},
["Squall Line"] = {
87621,
87652,
87855,
87860,
88779,
88781,
91104,
91110,
91115,
91129,
95757,
},
["Gripping Shadows"] = {
87624,
221208,
221217,
249465,
249466,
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
["Fortune Cookie"] = {
87628,
},
["Bloodlust State"] = {
87631,
},
["Concussive Blast"] = {
87632,
212127,
273388,
336875,
367975,
1297860,
},
["Concussive Blast Search Periodic"] = {
87633,
},
["Remember the Light - Reapply Quest Invis"] = {
87639,
},
["Broiled Dragon Feast"] = {
87763,
},
["Seafood Magnifique Feast"] = {
87806,
},
["Satisfied"] = {
1276012,
},
["Ex-KEF: Guardian Aura - Horde"] = {
87651,
},
["Twilight Carapace"] = {
87654,
},
["Twilight Infusion"] = {
87655,
95564,
},
["Decrepit Ruin"] = {
87656,
},
["Burning Adrenaline Rush"] = {
87657,
},
["Near-Fatal Fall"] = {
87658,
},
["Burning Gaze"] = {
87661,
87662,
87663,
87665,
89001,
89002,
89013,
89208,
194312,
209268,
209282,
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
["Sweeping Attack"] = {
87680,
88102,
88105,
},
["Summon Unconscious Trooper"] = {
87681,
},
["Summon Bomber"] = {
87682,
185760,
186131,
186139,
311398,
319344,
},
["Dragon's Vengeance"] = {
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
["Teleport to Itharius"] = {
87712,
},
["[DND] Summon Mossflayer Abducter"] = {
87714,
87715,
95995,
},
["Storm Totem"] = {
114569,
127010,
},
["Summon Officer"] = {
87730,
},
["Summon Sea Troops"] = {
87731,
},
["Transform Player"] = {
87734,
1292909,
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
["Shrink the World"] = {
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
["Blazing Eruption"] = {
375059,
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
["Wind Burst"] = {
189766,
275877,
370138,
392424,
427045,
},
["Sure Strike"] = {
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
["Search Cloud"] = {
87777,
},
["Summon Turret"] = {
87781,
351290,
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
["Invisibility Speed"] = {
87833,
},
["Running Wild"] = {
87840,
94098,
223350,
262421,
},
["Wild Leap"] = {
87844,
87846,
140080,
140081,
140082,
278976,
278988,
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
["Death State Visual"] = {
87862,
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
["Gale Wind"] = {
422998,
},
["Generic Quest Invisibility 21"] = {
87871,
},
["Generic Quest Invisibility 22"] = {
87872,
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
["TDDC 3: Martek Boss Whisper Empty"] = {
87911,
},
["TDDC 3: Punch Deathwing"] = {
87912,
},
["Goblin Barbecue Feast"] = {
87916,
},
["Petrify Skin"] = {
87917,
},
["Tremors"] = {
87932,
125176,
265349,
315761,
390554,
},
["Ambassador Kill Credit"] = {
87924,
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
["Rocket Ride to Badlands"] = {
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
["Feeding the Brood"] = {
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
["Creeper Egg"] = {
87978,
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
["Blackened Surprise"] = {
88006,
},
["Silversnap Swim Tonic"] = {
88008,
88416,
},
["Darkbrew Lager"] = {
88015,
},
["Shroud of Gold"] = {
88023,
},
["Storm Shield"] = {
88027,
93059,
411742,
438597,
438598,
},
["Stolen Silversnap Ice"] = {
88038,
},
["Attack Me Ping"] = {
88051,
},
["Attack Me Aura"] = {
88052,
116459,
},
["Illustrious Grand Master Cook"] = {
88054,
},
["Rising Winds"] = {
88057,
88058,
195263,
},
["Mantaur"] = {
88059,
88062,
88069,
88070,
},
["Gale Strike"] = {
88061,
},
["Empower Elemental"] = {
372665,
408678,
409188,
425867,
},
["Create Uniform"] = {
88068,
},
["Whipping Winds"] = {
88081,
},
["Summon Possessed Mullan Gryphon"] = {
88083,
},
["Bombs Away"] = {
88094,
102209,
102210,
102211,
153802,
153805,
155913,
155917,
287277,
1231792,
},
["Carrying Timbermaw Cub"] = {
88095,
},
["Miss Me Aura"] = {
88103,
},
["Miss Me Ping"] = {
88104,
},
["Twilight Lightning Bolt"] = {
88106,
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
["Whirling Blades"] = {
88133,
88136,
90396,
90397,
90960,
90962,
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
["Twilight Essence"] = {
89284,
},
["Forgotten Hills Summons"] = {
88149,
},
["Spider Bite"] = {
88151,
97370,
154447,
},
["Summon Lunk"] = {
88152,
88166,
88212,
88291,
88292,
88450,
96601,
},
["Tummy Venom"] = {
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
["Cloudburst"] = {
100751,
100756,
100758,
100759,
138856,
},
["Faction Override -> Horde"] = {
88172,
},
["Faction Override -> Alliance"] = {
88174,
},
["Asphyxiate"] = {
93422,
93424,
108194,
221562,
285266,
457934,
457937,
457959,
457975,
},
["Teleport from Cutscene"] = {
88179,
89484,
93065,
},
["Stone Gryphon"] = {
88180,
},
["Silver Neck Torc"] = {
88181,
},
["Lethargic Poison"] = {
88184,
},
["Brutal Strikes"] = {
88192,
276710,
302209,
302211,
453788,
453790,
453792,
},
["Captured"] = {
88200,
239823,
269824,
273341,
283602,
299731,
300960,
316734,
340104,
356130,
387561,
398902,
405602,
445773,
473831,
1260230,
1260243,
},
["Plant Cover"] = {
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
["Crimson Flames"] = {
88231,
},
["Carrying the Eye of Twilight"] = {
88237,
},
["Ping Slacker"] = {
88240,
},
["Boss Landing Ping"] = {
88245,
},
["Boss Landing Rider Ping"] = {
88246,
},
["Coming of the Windterror"] = {
88247,
},
["Force Cast Ping Slacker"] = {
88249,
},
["Cho'gall Glares"] = {
88252,
},
["Night Dragon Deftness"] = {
88257,
},
["Summon Possessed Firebeard Gryphon"] = {
88258,
},
["Zandalari Voodoo Doll"] = {
88262,
},
["Summon Bomb"] = {
88265,
302488,
},
["Throw Bomb Targetting"] = {
88268,
},
["Water Bucket Quest Aura"] = {
88269,
},
["Force Player to Ride Oaf"] = {
88278,
},
["Cosmetic - Chains (Base -> Right Hand, Thinner)"] = {
88283,
},
["Cosmetic - Chains (Base -> Left Hand, Thinner)"] = {
88284,
},
["Oaf Grab Targetting"] = {
88289,
},
["Acid Rain"] = {
134378,
139845,
139847,
139848,
378443,
378463,
474168,
474175,
474184,
474187,
474188,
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
["Oaf Smash"] = {
88300,
},
["Gauntlent Started Event 02"] = {
88302,
},
["Summon Warlock Guide"] = {
88303,
},
["Guild Chest"] = {
88304,
88306,
},
["Cranky Little Dwarfs: Suffocating"] = {
88305,
},
["Twisting Winds"] = {
414574,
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
["Holding Loot"] = {
88320,
117990,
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
["Enchanted Imp Sack"] = {
88330,
},
["Make Gar'gol Ogres Friendly"] = {
88334,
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
218595,
},
["Loot"] = {
88343,
151222,
173847,
178479,
190347,
205910,
213302,
255610,
256162,
256164,
316606,
316611,
344794,
362657,
363759,
366755,
366775,
390903,
390905,
390906,
390991,
425085,
443866,
459628,
467471,
467472,
467473,
467474,
467475,
467476,
467477,
467478,
467479,
1261772,
},
["Portal: Tol Barad"] = {
333312,
},
["Summon Priest Guide"] = {
88347,
},
["Off-line"] = {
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
["Hauling Timber"] = {
88361,
},
["Master Ping Ve'vah 02"] = {
88364,
},
["Ping Ve'vah 02"] = {
88365,
},
["Fel Barrier"] = {
88366,
157297,
184053,
185249,
202955,
202971,
234222,
235424,
1250238,
1250240,
},
["Duel Aura Check"] = {
88368,
192124,
},
["Hold Thrown"] = {
88373,
236750,
},
["Attack Thrown"] = {
88374,
448514,
},
["Lethality Analyzer"] = {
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
},
["Create Silversnap Swim Tonic"] = {
88417,
},
["Log Smash"] = {
88421,
220955,
},
["Bees! BEES!"] = {
88425,
},
["Splash Bees"] = {
88426,
},
["Summon Nespirah Fluid"] = {
88429,
},
["Immune Response"] = {
88431,
},
["Scraps"] = {
88440,
88441,
88442,
},
["Scrap Master Summon"] = {
88443,
},
["Baiting"] = {
355131,
355181,
},
["Lunk's Infectious Dance"] = {
88451,
88586,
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
["Phase Leash"] = {
88465,
},
["Imp Explosion"] = {
88468,
},
["Quest Giver"] = {
88476,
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
["Reaper Strike"] = {
88490,
91723,
},
["Dragonmaw Straggler Attack Ping"] = {
88494,
},
["Harvest"] = {
88495,
88497,
88501,
275196,
275197,
278063,
328994,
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
["Ready to Harvest"] = {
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
["Harvest Sweep"] = {
88521,
},
["Safety Restrictions Off-line"] = {
88522,
},
["Summon Ramkahen Traitor 03"] = {
88523,
},
["Forcecast Summon Lost City Intro Betrayal Camera"] = {
88525,
},
["Free the Prideling"] = {
88527,
},
["Twilight Sermon Screen Effect"] = {
88528,
},
["Free the Pridelings: Summon Highperch Prideling"] = {
88532,
},
["Yetimus Jump"] = {
88533,
},
["Yetimus Smash"] = {
88535,
},
["Heavy Hands"] = {
88537,
352766,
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
358793,
358795,
},
["Lost City - Transform Channel"] = {
88561,
},
["Summon Johnny Awesome"] = {
88562,
96611,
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
["Repulsive Kick"] = {
88605,
},
["Mounting a Guardian"] = {
88606,
},
["Belch"] = {
88607,
95002,
272239,
282071,
306803,
459016,
},
["Floating Death"] = {
88613,
},
["Plague Explosion"] = {
88614,
287732,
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
["Baron's Cannon - Safe Fall"] = {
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
210319,
211130,
309993,
310594,
},
["Operation: Stir the Cauldron: Plane Boss Whisper"] = {
88645,
},
["Remember the Light - Drop Player from Invis"] = {
88647,
},
["Sit Throne"] = {
88648,
},
["Dragonmaw Gate Invis Switch/Credit"] = {
88652,
},
["Summon Turret SCRIPT"] = {
88659,
88892,
},
["Ruumbo's Silly Dance"] = {
88665,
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
["Machine Gun Impact"] = {
88698,
},
["Drink Red Bottle"] = {
88699,
},
["Drink Blue Bottle"] = {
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
["Herbouflage"] = {
88715,
},
["Herbalism Transform Extra Effect"] = {
88717,
},
["Slime State"] = {
88729,
},
["Patch Action Record Switch"] = {
88730,
},
["Thirst for Blood"] = {
88736,
88737,
104753,
104754,
220533,
1295741,
1295743,
},
["Break Them Out: Summon Twilight Jailer"] = {
88738,
},
["Wild Mushroom"] = {
324846,
},
["Fog"] = {
88755,
88768,
88783,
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
["I Shot Web"] = {
88760,
},
["Hungry Mine Creeper"] = {
88762,
},
["Specimen Collected"] = {
88769,
},
["Winna Slime Room State"] = {
88770,
},
["Twilight Immolate"] = {
95390,
},
["Winna's Slime Drips"] = {
88774,
},
["Teleport to The Vortex Pinnacle"] = {
88775,
88776,
},
["Lieutenant: Rifle Ready"] = {
88777,
},
["Lieutenant: Rifle Unready"] = {
88778,
},
["Demon Chain"] = {
201237,
201242,
201266,
226150,
226174,
226183,
226198,
226200,
},
["In Chains"] = {
88791,
88795,
94956,
265458,
285764,
},
["Captured Hillsbrad Human"] = {
88793,
88799,
88800,
88801,
88802,
88803,
88804,
88805,
88807,
},
["See Zaela in Gullet"] = {
88798,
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
["Assassination"] = {
88812,
201345,
223582,
226392,
436867,
436870,
436963,
436971,
440650,
442573,
},
["Hallowed Ground"] = {
152951,
171496,
174184,
178266,
196429,
216868,
236198,
},
["Trigger Action"] = {
88815,
88816,
},
["Sound Bar"] = {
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
["Go For the Throat"] = {
88836,
104750,
},
["The Elder Crone: Invisibility & Anim Kit"] = {
88837,
},
["Go For the Throat Targeting"] = {
88838,
104751,
},
["Cauterizing Strike"] = {
88844,
},
["Storm Charge"] = {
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
["Systems Failure"] = {
88853,
},
["Lightning Slurp"] = {
88856,
},
["The Elder Crone: Controller Disabled"] = {
88857,
},
["Pincer Pierce"] = {
88859,
336315,
},
["Reroute Power"] = {
88861,
},
["Viper's Call"] = {
88862,
88864,
},
["Relentless Storm"] = {
88866,
89104,
201643,
201652,
201848,
398536,
},
["Anesthetics"] = {
88867,
},
["Illustrious Grand Master Fishing"] = {
88869,
},
["Summon Siege Tank"] = {
88870,
},
["Summon Siege Tank Turret"] = {
88871,
},
["Feud"] = {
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
["Call Scorpion"] = {
88879,
},
["The Elder Crone: Chain - Left"] = {
88880,
},
["The Elder Crone: Chain - Right"] = {
88881,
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
["Dense Embersilk Bandage"] = {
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
["Fetish of Hir'eek"] = {
88907,
},
["Lizard Foot Charm"] = {
88908,
},
["Wooden Whistle"] = {
88909,
},
["Belt Buckle with Anvilmar Crest"] = {
88910,
},
["Crude Twilight Disguise"] = {
88911,
},
["Portal to Wildheart Point"] = {
88912,
},
["Summon Portal to Wildheart Point"] = {
88913,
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
["Black Trilobite"] = {
88929,
},
["Beautiful Preserved Fern"] = {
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
["Consuming Darkness"] = {
308061,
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
["Fel Firestorm"] = {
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
176574,
},
["The Doomstone: Doomstone Visual"] = {
88978,
},
["Carrying Light of Souls Aura"] = {
88980,
},
["Spirit Realm"] = {
88981,
235621,
239003,
1266238,
},
["Light of Souls Target Spell"] = {
88982,
},
["Purifying Light"] = {
103565,
103578,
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
["Highborne Pyxis"] = {
89009,
},
["Inlaid Ivory Comb"] = {
89012,
},
["Scandalous Silk Nightgown"] = {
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
["Summon Guild Cauldron - Alliance"] = {
89051,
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
["Forcecast Uldum Intro MANTAUR Master"] = {
89080,
},
["Lost City Intro MANTAUR Master"] = {
89081,
},
["MANTAUR Custom Ride"] = {
89082,
},
["Volcano"] = {
176144,
192520,
192622,
248598,
248601,
251935,
},
["Shovel"] = {
244389,
266066,
277868,
316688,
316712,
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
["Assassination Explosion"] = {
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
["Back to Base"] = {
89128,
288238,
},
["Journeyman Archaeology"] = {
89129,
},
["Solar Fire"] = {
89131,
90919,
1258218,
1258219,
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
["Demonic Rebirth: Cooldown"] = {
89140,
},
["Player Eject Self"] = {
89141,
},
["Head Asplode"] = {
89142,
},
["Generic Camera Channel"] = {
89143,
},
["Summon Sludge Fields Camera"] = {
89144,
},
["Teleport to Sludge Fields Lab"] = {
89148,
},
["Sludge Field Camera"] = {
89149,
},
["Sindweller Blindfold"] = {
89152,
},
["No One Here Gets Out Alive Credit"] = {
89154,
},
["Aegis of Energy"] = {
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
["Footbomb Uniform"] = {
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
["Stealing"] = {
89185,
262501,
262504,
347785,
347787,
1217117,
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
276683,
436179,
},
["Electric Charge"] = {
89202,
288511,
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
["Rallying Winds"] = {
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
["All that Rises: Hallazeal's Anim Kit"] = {
89227,
},
["Summon Fireborn Destroyer"] = {
89242,
},
["Ripsnarl's Fog Aura"] = {
89247,
},
["Cookie's Cauldron"] = {
89250,
},
["Cookie's Cauldron Spawn Visual"] = {
89251,
},
["Blackrock Orc Disguise"] = {
89253,
89254,
},
["Firegut Ogre Disguise"] = {
89255,
89256,
},
["Goblin Mercenary Disguise"] = {
89257,
89258,
},
["Smolderthorn Troll Disguise"] = {
89259,
89260,
},
["Throw Food"] = {
89263,
89264,
89266,
89269,
89736,
89737,
89738,
89739,
90555,
90556,
90557,
90559,
90560,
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
90602,
90603,
90604,
90605,
90606,
90680,
90682,
90683,
90684,
121725,
121726,
121727,
121728,
121729,
348575,
386061,
420253,
420274,
},
["Satiated"] = {
99359,
176850,
390872,
427010,
427437,
1235079,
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
["Recruit Laborer"] = {
89278,
},
["Stalk Prey"] = {
89281,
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
["Salhet"] = {
89298,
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
["Camera to Beam Beam"] = {
89316,
},
["Imprisoned!"] = {
89318,
404192,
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
["Vine Grip"] = {
89332,
89333,
89334,
1221105,
1221154,
1221156,
1306206,
1306214,
1311017,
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
["Who's that?"] = {
89339,
},
["Well-Honed"] = {
89352,
},
["Battle-Ready"] = {
89353,
},
["Arcane Amplifier"] = {
140024,
140034,
140055,
140057,
140058,
},
["Perfectly Tuned"] = {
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
["Training"] = {
89361,
136941,
140667,
140700,
140702,
258859,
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
["Scroll of Intellect IX"] = {
89368,
},
["Scroll of Strength IX"] = {
89369,
},
["Scroll of Agility IX"] = {
89370,
},
["Scroll of Versatility IX"] = {
89371,
},
["Scroll of Stamina IX"] = {
89372,
},
["Scroll of Protection IX"] = {
89373,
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
280297,
},
["Lost City Intro Betrayal"] = {
89400,
},
["Fill Vial"] = {
401102,
401110,
401242,
401243,
401313,
401314,
401440,
401441,
},
["Teleport to Twilight Highlands"] = {
89412,
294068,
300131,
302182,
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
["Wrack"] = {
249126,
358497,
1283029,
},
["Send General Trigger 5 => Lydon"] = {
89422,
89423,
},
["Send General Trigger 1 => Lydon/Johnny"] = {
89426,
89427,
},
["Relentless Storm Initial Vehicle Visual"] = {
89428,
},
["Mallet!"] = {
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
["SMASH!"] = {
89450,
175011,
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
["Thrall Post Death Ping"] = {
89473,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
89476,
1284961,
},
["Guild Battle Standard"] = {
89481,
90216,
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
["Devastating Earthblow"] = {
89497,
},
["Overheated"] = {
89502,
156103,
156106,
156859,
425372,
425382,
},
["Salhet's Charge"] = {
89516,
},
["Goblin Mini Hotrod"] = {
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
["Sea Cyclone"] = {
89529,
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
["Molten Barrier"] = {
89542,
372074,
382791,
383660,
397383,
409243,
},
["Rich Soil"] = {
89545,
},
["Vine Drink"] = {
89546,
},
["Seedling Grows to Sapling"] = {
89552,
},
["Shadowlance"] = {
89555,
},
["Lightning Clouds"] = {
89564,
89565,
89567,
89569,
89575,
89577,
89583,
89584,
89592,
89628,
95783,
},
["Leaping Face Rip"] = {
89566,
},
["Disciplined"] = {
89568,
},
["Charged Shot"] = {
89571,
89574,
262522,
262593,
289820,
289843,
289844,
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
["Summon Salhet's Lion Controller"] = {
89585,
},
["Bathed in Light"] = {
89590,
},
["Unmask Effect"] = {
89594,
},
["Unmask"] = {
89596,
},
["Fierce Roar"] = {
89599,
89600,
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
172647,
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
["Summon Rainbow"] = {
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
["Call of Water"] = {
89629,
},
["Big Daddy"] = {
95707,
},
["Periodic Flame Aura"] = {
89643,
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
["Ogrish Motivation"] = {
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
["Fel Portal"] = {
89664,
200599,
},
["Forcecast Summon Salhet Lion Camera"] = {
89665,
},
["Armadillo Pup"] = {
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
["Cloak Clasp with Antlers"] = {
89696,
},
["Wind Tunnel"] = {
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
},
["Jade Asp with Ruby Eyes"] = {
89701,
},
["Anti-Magic Zone (Cosmetic, Green, Giant)"] = {
89703,
},
["Lit Candle"] = {
363426,
},
["Worgen Ambush"] = {
89707,
89708,
201478,
201479,
201480,
201481,
201482,
201483,
201484,
},
["Salhet's Miss Aura"] = {
89709,
},
["Feathered Gold Earring"] = {
89711,
},
["Leaping Rake"] = {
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
["Moltenfist's Jeweled Goblet"] = {
89717,
},
["Expert Archaeology"] = {
89723,
},
["Artisan Archaeology"] = {
89724,
},
["Master Archaeology"] = {
89725,
},
["Grand Master Archaeology"] = {
89726,
},
["Illustrious Grand Master Archaeology"] = {
89727,
},
["Throw Food Targeting - Rotten Corn"] = {
89740,
},
["Wizardry"] = {
89744,
},
["Mysticism"] = {
89745,
},
["Felstorm"] = {
89751,
89753,
183879,
184006,
184279,
184280,
200949,
211917,
211933,
385111,
1264106,
},
["Iso'roth Maw Credit"] = {
89754,
},
["Teleport to Ruins of Constellas"] = {
89755,
},
["Depleted"] = {
89756,
233626,
287863,
289019,
324378,
324448,
325953,
353259,
366855,
366856,
408324,
1288858,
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
["Tol Barad Victory"] = {
89789,
89791,
94665,
94763,
99337,
99338,
},
["I'm an Oil Balloon"] = {
89790,
},
["Tol Barad Defeat"] = {
89793,
},
["Tol Barad Tower Defended"] = {
89794,
},
["Tol Barad Tower Damaged"] = {
89795,
},
["Tol Barad Tower Destroyed"] = {
89796,
},
["Master Adventurer Award"] = {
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
["Flame Arrows"] = {
89803,
92715,
92721,
146763,
147438,
147552,
},
["Explosive Arrows"] = {
89805,
89816,
},
["Ping Ramkahen Archers - Shoot"] = {
89806,
},
["I'm an Oil Gusher!"] = {
89807,
},
["Singe Magic"] = {
119905,
137178,
1276623,
},
["Cancel Thrall Quest Ready Aura"] = {
89810,
},
["Extreme Prowling"] = {
89812,
},
["Romo's Death Grip Effect"] = {
89819,
},
["Romo's Death Grip Jump Charge"] = {
89820,
},
["Summon Earthen Ring Gryphon Exit"] = {
89823,
},
["Helcular's Ire"] = {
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
["Oiled Up"] = {
89829,
},
["Slap Panicking Worker"] = {
89830,
},
["Flame Geyser"] = {
89833,
177320,
},
["Cosmetic - Flame Patch 1.0 (WhileDead)"] = {
89834,
},
["Power Drain"] = {
89840,
309607,
317740,
1214022,
1215376,
1215382,
1215541,
},
["Power Gain"] = {
89841,
89898,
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
["Drink Tray"] = {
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
["Eerie Smolderthorn Idol"] = {
89890,
},
["Cinnabar Bijou"] = {
89891,
},
["Coin from Eldre'Thalas"] = {
89893,
},
["Shattered Glaive"] = {
89894,
},
["Twisted Ammonite Shell"] = {
89895,
},
["Green Dragon Ring"] = {
89896,
},
["Power Gain Periodic"] = {
89897,
},
["Judgments of the Just"] = {
89899,
},
["Grolvitar Hides"] = {
89903,
},
["Viper Strike"] = {
89904,
},
["Judgments of the Bold"] = {
198798,
},
["Elemental Gate State"] = {
89907,
},
["Goblin Cocktail"] = {
89908,
},
["Item - Priest T11 Healer 2P Bonus"] = {
89910,
},
["Item - Priest T11 Healer 4P Bonus"] = {
89911,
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
["Thwomp"] = {
89918,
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
["Munch"] = {
89924,
142445,
142446,
372502,
392007,
1270771,
},
["Item - Hunter T11 4P Bonus"] = {
89925,
96411,
},
["Rumbling Rockling"] = {
89929,
},
["Swirling Stormling"] = {
89930,
},
["Whirling Waveling"] = {
89931,
},
["Rupture Line"] = {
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
["Ward of the Worldbreaker"] = {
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
["Clear Glyph"] = {
89964,
90647,
111621,
},
["Two Tents Completion"] = {
89965,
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
["Summon Baleflame"] = {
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
["Ogre - Owie Tummy Cosmetic"] = {
90043,
},
["Indomitable"] = {
126533,
202095,
316643,
431863,
},
["Renegade Strength"] = {
90047,
91009,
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
["Summon Soul Engine"] = {
90086,
},
["Soul Engine"] = {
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
["Axe to the Head"] = {
90098,
},
["Watch"] = {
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
["Absorb Essence"] = {
1262529,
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
["Capture Wisp"] = {
90112,
240125,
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
127457,
409706,
409846,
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
["Bloom"] = {
236129,
413545,
418227,
423710,
423714,
426692,
429860,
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
["Strength of the Panther"] = {
90166,
},
["Mauler Mash"] = {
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
["Master Riding"] = {
90265,
90266,
},
["Flight Master's License"] = {
90267,
90269,
},
["Rustberg Gull"] = {
90270,
},
["Send General Trigger 3"] = {
90276,
90277,
150191,
},
["Flight, Quest Invis"] = {
90281,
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
["Item - Warrior T11 DPS 2P Bonus"] = {
90293,
},
["Rage of the Ages"] = {
90294,
236983,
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
["Radiant"] = {
414308,
414309,
1226805,
1226806,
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
["Phase Push Aura"] = {
90330,
},
["Phase Qualifying Aura"] = {
90331,
},
["Magmatic Fault"] = {
90333,
90334,
},
["Grinch Sled"] = {
90336,
},
["Harden Carapace"] = {
90339,
438706,
},
["Put Them to Rest - Completion Event"] = {
90340,
},
["Delete Plans"] = {
90343,
},
["Lunar Crystal"] = {
90344,
},
["Share Health"] = {
90345,
90346,
94676,
101502,
101503,
103057,
103058,
104821,
109547,
109548,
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
275785,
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
["Lava River"] = {
90373,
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
415963,
},
["Quest Complete 28400"] = {
90379,
},
["Falling Dust B"] = {
90380,
},
["Bad Datas Initialize"] = {
90383,
},
["Ping Harrison"] = {
90386,
},
["Bad Datas Abandon"] = {
90388,
},
["Blood Channeling"] = {
90389,
180561,
243129,
255549,
256524,
259353,
274496,
430554,
},
["Lunar Heart"] = {
90393,
},
["Master Summon Tho'kesh"] = {
90400,
},
["Summon Tho'kesh"] = {
90402,
},
["Shut Down"] = {
90405,
291076,
330428,
330429,
330433,
},
["Activate Pools"] = {
90409,
},
["Notched Sword of Tunadil the Redeemer"] = {
90410,
},
["Bodacious Door Knocker"] = {
90411,
},
["Boot Heel with Scrollwork"] = {
90412,
},
["Golden Chamber Pot"] = {
90413,
},
["Winged Helm of Corehammer"] = {
90415,
},
["Eject Passenger All"] = {
90416,
},
["Volcanic Skybox"] = {
90418,
},
["Ironstar's Petrified Shield"] = {
90419,
},
["Skull-Shaped Planter"] = {
90420,
},
["Bracelet of Jade and Coins"] = {
90421,
},
["Colossal Cleave"] = {
90422,
},
["Gahz'rilla Figurine"] = {
90423,
},
["Glubtok Transition Invisibility"] = {
90424,
},
["Carried by Cromush"] = {
90427,
},
["Atal'ai Scepter"] = {
90429,
},
["Devilsaur Tooth"] = {
90432,
},
["Insect in Amber"] = {
90433,
},
["Lunar Strike"] = {
90434,
282486,
282488,
282489,
282491,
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
262337,
356686,
387535,
},
["Kaldorei Amphora"] = {
90451,
},
["Ancient Shark Jaws"] = {
90452,
},
["Hairpin of Silver and Malachite"] = {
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
["Delicate Music Box"] = {
90458,
},
["Item - Death Knight T11 DPS 4P Bonus"] = {
90459,
},
["Item - Rogue T11 2P Bonus"] = {
90460,
},
["Highborne Soul Mirror"] = {
90464,
},
["Deadly Scheme"] = {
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
["Druid and Priest Statue Set"] = {
90493,
},
["Item - Shaman T11 Restoration 2P Bonus"] = {
90494,
},
["Surging Tides"] = {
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
["Dented Shield of Horuz Killcrow"] = {
90504,
},
["Item - Shaman T11 Elemental 4P Bonus"] = {
90505,
},
["Scorched Staff of Shadow Priest Anund"] = {
90506,
},
["Death Eater"] = {
90507,
},
["Burning Steppes Guardian Aura (H)"] = {
90508,
},
["Scepter of Charlga Razorflank"] = {
90509,
},
["Mithril Chain of Angerforge"] = {
90518,
},
["Skull Staff of Shadowforge"] = {
90519,
},
["Clockwork Gnome"] = {
90521,
},
["Water Shell"] = {
103686,
124428,
},
["Oafguard"] = {
90546,
},
["Chalice of the Mountain Kings"] = {
90553,
},
["Tooth with Gold Filling"] = {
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
["Drakkari Sacrificial Knife"] = {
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
["Zin'rokh, Destroyer of Worlds"] = {
90608,
},
["String of Small Pink Pearls"] = {
90609,
},
["Chest of Tiny Glass Animals"] = {
90610,
},
["Cracked Crystal Vial"] = {
90611,
},
["Scepter of Xavius"] = {
90612,
},
["Kaldorei Wind Chimes"] = {
90614,
},
["Fourth and Goal: Character Earthquake"] = {
90615,
},
["Queen Azshara's Dressing Gown"] = {
90616,
},
["Feathered Raptor Arm"] = {
90617,
},
["Vicious Ancient Fish"] = {
90618,
},
["Enormous Gyreworm State"] = {
90620,
},
["Tiny Bronze Scorpion"] = {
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
["Fox Kit"] = {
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
["Too Close Knockback"] = {
90658,
},
["Heavy Blow"] = {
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
["Duskingdawn's Blessing"] = {
90685,
},
["Throw Food Targeting - Murloc"] = {
90681,
},
["Fawnplode"] = {
90686,
},
["Baradin's Wardens Battle Standard"] = {
90718,
},
["Hellscream's Reach Battle Standard"] = {
90725,
},
["Launch Arcane Sphere"] = {
90701,
},
["Summon Tarren Mill Camera"] = {
90713,
},
["Tarren Mill Camera"] = {
90714,
},
["Maul of Stone Guard Mur'og"] = {
90720,
},
["Gray Candle Stub"] = {
90728,
},
["Rusted Steak Knife"] = {
90730,
},
["Scepter of Nekros Skullcrusher"] = {
90732,
},
["Vortex Blackout"] = {
90733,
},
["Fierce Wolf Figurine"] = {
90734,
},
["Field of Restoration"] = {
90736,
},
["Vortex Teleport"] = {
90740,
},
["Fire Patch"] = {
90743,
90751,
90752,
100702,
100703,
101225,
141373,
},
["Cancel Vortex Water Splash"] = {
90748,
},
["Cleanse Corruption"] = {
90757,
267768,
1295157,
},
["Burning Blades"] = {
90759,
241970,
406163,
452408,
},
["Ride Confiscated Artillery"] = {
90763,
},
["Hovering Anim State"] = {
90766,
},
["Digestive Corrosion"] = {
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
["Flaming Shield"] = {
90819,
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
["Fiendish Whip"] = {
90831,
},
["Tile of Glazed Clay"] = {
90832,
},
["Skull Drinking Cup"] = {
90833,
},
["Headdress of the First Shaman"] = {
90843,
172459,
},
["Prismatic"] = {
90847,
243775,
252905,
},
["Anklet with Golden Bells"] = {
90853,
},
["Visionary"] = {
90854,
},
["Carved Harp of Exotic Wood"] = {
90860,
},
["Strange Silver Paperweight"] = {
90861,
},
["Scepter of the Nathrezim"] = {
90864,
},
["Call of the Banshee"] = {
90871,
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
["Witching Hour"] = {
90885,
90887,
},
["Item - Proc Haste Rating"] = {
95763,
},
["Kiss of Death"] = {
90895,
105582,
},
["Tendrils of Darkness"] = {
90896,
90898,
},
["Gaze of the Banshee"] = {
90903,
},
["Steaming"] = {
90911,
406124,
},
["Quest Credit: Hargoth"] = {
90922,
},
["Quest Credit: Jalara"] = {
90926,
},
["World-Queller"] = {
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
["Ogre Mage Diving Helmet(s)"] = {
90948,
},
["Dead Winds"] = {
90953,
90985,
},
["Baroque Sword Scabbard"] = {
90968,
},
["Cancel Invisibility Detection"] = {
90969,
},
["Spirit Absorb"] = {
90971,
},
["Fine Crystal Candelabra"] = {
90974,
},
["Dignified Portrait"] = {
90975,
},
["Summon Spiritspeaker"] = {
90977,
},
["Arrival of the Naaru"] = {
90983,
},
["The Last Relic of Argus"] = {
90984,
},
["Plated Elekk Goad"] = {
90987,
},
["Intricate Treasure Chest Key"] = {
90988,
},
["Hymn of Power"] = {
90989,
90992,
},
["Crescendo of Suffering"] = {
90996,
91002,
},
["Nifflevar Bearded Axe"] = {
90997,
},
["Dire Magic"] = {
91007,
92318,
},
["Scramseax"] = {
91008,
},
["Flint Striker"] = {
91012,
},
["Timeroot"] = {
91013,
},
["Fanged Cloak Pin"] = {
91014,
},
["Soul Power"] = {
195147,
1315556,
},
["Find Weakness"] = {
91021,
91023,
165515,
316219,
316220,
1264521,
},
["Combat Check Aura"] = {
91022,
},
["Revelation"] = {
91024,
92320,
},
["Heart's Revelation"] = {
91027,
92325,
},
["Battle Magic"] = {
91047,
},
["Designate Target"] = {
91055,
166573,
166947,
},
["Bloody Explosion - Hands"] = {
91061,
},
["Slashing Claws"] = {
91064,
454922,
},
["Frantic Leap"] = {
91077,
200618,
263142,
263143,
357828,
},
["Stomach Acid"] = {
91078,
},
["Thorned Necklace"] = {
91084,
},
["Proto-Drake Skeleton"] = {
91089,
},
["Update Phase Shift (Current Target)"] = {
91098,
},
["Rotting Bile"] = {
167533,
167534,
},
["Churning Stomach Acid"] = {
91100,
},
["Digestive Burst"] = {
91105,
},
["Artillery Impact"] = {
91108,
},
["Cosmetic - Xplosion"] = {
91117,
148006,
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
["Imprint of a Kraken Tentacle"] = {
91132,
},
["Spidery Sundial"] = {
91133,
},
["Leviathan's Wisdom"] = {
429221,
},
["Cleansing Tears"] = {
91138,
91139,
},
["Anthem"] = {
91141,
},
["Flowing Anthem"] = {
91143,
},
["Infantryman Suicide"] = {
91146,
},
["Blessing of Isiset"] = {
91147,
91149,
},
["Restricted Enable Flying Mounts"] = {
91151,
},
["Self Stun Forever - Cower Emote"] = {
91166,
},
["Scepter of Nezar'Azret"] = {
91170,
},
["Teleport to Yeti Cave"] = {
91178,
},
["Blaze of the Heavens"] = {
91179,
91180,
91181,
91185,
91189,
91195,
95248,
},
["Yeti Ambush"] = {
91183,
},
["Grounded Soul"] = {
91184,
92332,
},
["Infested Ruby Ring"] = {
91188,
},
["Yeti Knockdown"] = {
91190,
},
["Gruesome Heart Box"] = {
91191,
},
["Pattern of Light"] = {
91192,
},
["Cosmetic - Stealth Anims"] = {
91194,
},
["Six-Clawed Cornice"] = {
91197,
},
["Veteran's Wisdom"] = {
91198,
},
["Yeti Cave - Teleport Timer Aura"] = {
91204,
},
["Ewer of Jormungar Blood"] = {
91209,
},
["Vizier's Scrawled Streamer"] = {
91211,
},
["Blessing of the Old God"] = {
91214,
},
["Puzzle Box of Yogg-Saron"] = {
91215,
},
["Silver Kris of Korl"] = {
91219,
},
["Warmaul of Burningeye"] = {
91221,
},
["Shaken"] = {
128055,
},
["Spiked Gauntlets of Anvilrage"] = {
91223,
},
["Word of Empress Zoe"] = {
91224,
},
["Scepter of Bronzebeard"] = {
91225,
},
["The Innkeeper's Daughter"] = {
91226,
94727,
255210,
},
["Staff of Sorcerer-Thane Thaurissan"] = {
91227,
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
["Detonate Traps"] = {
91263,
},
["Summon Earthen Ring Gryphon"] = {
91271,
},
["Transition Restricted Enable Flying Mounts"] = {
91276,
},
["Burning Soul"] = {
274289,
280012,
352572,
},
["Firegut Chili"] = {
91279,
},
["Escorting a Wildhammer Courier"] = {
91281,
91282,
},
["Wintergrasp - Active Enable Flying Mounts"] = {
91285,
},
["Summon Whelps"] = {
91297,
93679,
296120,
},
["Cosmetic - Sit (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
91298,
},
["Conversion"] = {
294956,
295029,
},
["Mystic Egg"] = {
91305,
91306,
91310,
91311,
},
["Uneasy Feeling"] = {
91315,
},
["Entering Battleground"] = {
91318,
309649,
},
["Inner Eye"] = {
91320,
92329,
},
["Shadow Vortex"] = {
119927,
119928,
150146,
218419,
},
["Summon Drek'thar/Crew"] = {
91332,
},
["Heavy Lifting"] = {
410257,
},
["Dietary Enhancement"] = {
91338,
},
["Aid of the Frostwolf Camera"] = {
91354,
},
["Fatality"] = {
91355,
383703,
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
91814,
},
["Stop"] = {
91362,
248417,
248457,
322712,
404746,
459315,
1233982,
},
["Heartened"] = {
91363,
91364,
},
["Summon Phaoris"] = {
91367,
91630,
},
["Eye of Doom"] = {
91368,
91370,
},
["Summon Nadun"] = {
91372,
},
["Wheel"] = {
91373,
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
["SI:7 Operative Transform"] = {
91395,
91396,
},
["Water!"] = {
91399,
},
["Offer Water"] = {
256172,
},
["Cloak"] = {
91410,
165848,
165849,
246748,
246753,
},
["Decapitation"] = {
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
["Teleport Harrison"] = {
91534,
91570,
},
["Fire From the Sky Initialize"] = {
91549,
},
["Keys to the Hot Rod"] = {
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
["Shredder Round"] = {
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
["Refuel"] = {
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
["Course Map"] = {
91605,
},
["Summon Stormpike Apocalypse"] = {
91608,
},
["Stormpike Apocalypse Camera"] = {
91609,
},
["Zakahn's Serpents"] = {
91614,
},
["Altered Beast"] = {
91615,
},
["Arcane Barrage (Impact)"] = {
91618,
1265053,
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
410712,
410715,
414452,
455590,
457566,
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
["Plant Sunflower"] = {
91646,
},
["Plant Spitter"] = {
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
152433,
180725,
185663,
188629,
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
["Unstable Strength"] = {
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
["Create Botanist's Vehicle"] = {
91683,
},
["Trapped Upside Down"] = {
91684,
},
["Flintlocke Cannon Flying Effect"] = {
91685,
},
["Gain Solar Power"] = {
91687,
94068,
},
["Create Sun Power"] = {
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
["Guide Freezing Goblin"] = {
91698,
},
["Plant Rocknut"] = {
91704,
},
["Summon Envoy"] = {
91708,
},
["Forcecast Summon Envoy"] = {
91709,
},
["Plant Strangler Vine"] = {
91710,
},
["Flintlocke Cannon Trigger 2"] = {
91725,
},
["Reaper Charge"] = {
91726,
},
["Pressurized Strike"] = {
91727,
},
["Forcecast Cannon Prep"] = {
91729,
},
["Obsidian Alloy"] = {
91731,
},
["On Fire!"] = {
124521,
405677,
},
["Explosive Suicide"] = {
91738,
234741,
243257,
258148,
1217195,
},
["Create Zombie"] = {
91739,
},
["Create Goal Stalker"] = {
91740,
},
["Soul Shadow"] = {
91744,
},
["Coffer of Promise Completion Event"] = {
91746,
91882,
},
["Sun Juice Cheat"] = {
91750,
},
["Sight of the First Shaman"] = {
91751,
},
["Last Relic"] = {
91753,
},
["Whisper"] = {
170992,
170993,
180980,
180981,
216716,
216717,
},
["Tyrande's Favorite Doll"] = {
91757,
},
["Signal Flare Camo"] = {
91758,
105945,
},
["Bones of Transformation"] = {
91761,
},
["Carcanet of the Hundred Magi"] = {
91762,
},
["Accept Spells"] = {
91763,
313494,
},
["See Invis 11"] = {
91764,
},
["See Invis 12"] = {
91765,
},
["Silver Scroll Case"] = {
91766,
},
["See Invis 13"] = {
91767,
},
["Umbra Crescent"] = {
91769,
},
["Signal Flare 01"] = {
91770,
},
["Wisp Form"] = {
241849,
241980,
242111,
242112,
267275,
267448,
},
["Wisp Amulet"] = {
91773,
},
["Signal Flare 01 Kill Credit"] = {
91774,
},
["Castle of Sand"] = {
91775,
},
["Tirisfal Guardian Aura"] = {
91777,
},
["Cat Statue with Emerald Eyes"] = {
91779,
},
["Soapstone Scarab Necklace"] = {
91780,
},
["Signal Flare 02"] = {
91781,
},
["Tiny Oasis Mosaic"] = {
91782,
},
["Signal Flare 03"] = {
91783,
},
["Signal Flare 02 Kill Credit"] = {
91784,
},
["Engraved Scimitar Hilt"] = {
91785,
},
["Strangle Target"] = {
91786,
},
["Canopic Jar"] = {
91790,
},
["Sketch of a Desert Palace"] = {
91792,
},
["Pipe of Franclorn Forgewright"] = {
91793,
},
["Signal Flare 03 Kill Credit"] = {
91794,
},
["Monstrous Blow"] = {
91797,
},
["Shambling Rush"] = {
91802,
91807,
264951,
264952,
264956,
319266,
},
["Abandon Spell"] = {
91808,
254127,
262803,
279105,
},
["Slayer"] = {
91810,
},
["Impetuous"] = {
91813,
100803,
},
["Rageheart"] = {
91816,
92345,
},
["Three if by Air Completion Event"] = {
91818,
},
["Race Against Death"] = {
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
["Thrill of Victory"] = {
296757,
1240173,
},
["Fixate Targeting"] = {
91831,
97487,
165008,
},
["Raw Fury"] = {
91832,
},
["Create Ghoul"] = {
91834,
},
["Putrid Bulwark"] = {
91837,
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
["Grip of Death"] = {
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
["Scythe of Disruption"] = {
91856,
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
["Death Do Us Part"] = {
91969,
},
["Summon Ramkahen Legionnaires"] = {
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
["Teleport to Highbank"] = {
91984,
},
["Create Spitter Target"] = {
91988,
},
["Condensation"] = {
92013,
92017,
92021,
1300642,
},
["Condense"] = {
92016,
92020,
92029,
},
["Remove Condense Aura"] = {
92015,
92019,
92030,
},
["Vanishing Powder"] = {
92026,
},
["Instakill Other"] = {
92032,
126810,
147153,
223636,
1287274,
},
["Generic Quest Invisibility 7 (Vehicle)"] = {
92034,
},
["Vapor Animus"] = {
92038,
},
["Fixate OnHit Passive"] = {
92039,
92040,
92041,
},
["Quest Invisibility Detection 11"] = {
92046,
102613,
105098,
105674,
},
["Shadow Conductor"] = {
92053,
},
["Herald of Doom"] = {
92052,
92087,
144201,
},
["Gear Detected!"] = {
92055,
},
["Summon Cenarius Event Camera"] = {
92064,
},
["Final Key"] = {
92069,
92091,
},
["Item - Proc Agility"] = {
150233,
},
["Nimble"] = {
116710,
},
["Gravity Core"] = {
92075,
},
["Firing Squad Completion Event"] = {
92082,
},
["Plague Gas"] = {
262252,
},
["Grace"] = {
92085,
92089,
},
["Lifebinder Foci - Off"] = {
92092,
},
["Eye of Vengeance"] = {
92094,
92096,
},
["River of Death"] = {
92104,
},
["Heedless Carnage"] = {
92108,
},
["Lifebinder Foci - Red"] = {
92109,
},
["Nefarious Conductor Linked"] = {
92110,
},
["Lifebinder Foci - Twilight"] = {
92115,
},
["Ignition"] = {
92118,
92119,
92121,
92128,
92129,
92131,
246261,
256927,
256931,
256932,
256963,
256973,
256978,
257076,
1254756,
},
["Enigma"] = {
219247,
219335,
1224854,
},
["Nefarious Plot"] = {
92124,
92349,
},
["Twisted"] = {
92126,
92351,
300310,
},
["Summon Ysera"] = {
92130,
99881,
189243,
189792,
189795,
189994,
},
["Circle of Life Preparation"] = {
92132,
},
["Summon Jarod"] = {
92133,
184520,
187210,
},
["Summon Presence of Cenarius"] = {
92136,
},
["Summon Goldrinn"] = {
92138,
},
["Staff of Ammunae"] = {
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
["Pendant of the Scarab Storm"] = {
92145,
},
["Alexstrasza Humanoid Transform"] = {
92147,
},
["Scepter of Azj'Aqir"] = {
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
["Cancel Phase - Zone-Specific 02"] = {
92156,
},
["Plant Pumpkin Bomb"] = {
92157,
},
["Restore All Mana"] = {
92158,
},
["Pip's Mole Machine Ride"] = {
92160,
92161,
92247,
},
["Scimitar of the Sirocco"] = {
92163,
},
["Hardened Shell"] = {
92166,
128406,
144203,
210282,
240315,
256069,
265169,
330500,
366202,
389258,
389271,
423323,
},
["Save Current HP"] = {
92167,
},
["Ring of the Boy Emperor"] = {
92168,
},
["Nightmare Flames"] = {
92169,
},
["Set Saved HP"] = {
92170,
},
["Carcinized Adaptation"] = {
92174,
},
["Calen Humanoid Transform"] = {
92178,
},
["Lead Plating"] = {
92179,
92184,
},
["Apply Quest Invis Zone 25"] = {
92181,
},
["Detect: Quest Invis Zone 25"] = {
92183,
},
["Blademaster"] = {
133969,
202628,
202631,
202633,
},
["Force Ride to Blackrock"] = {
92204,
},
["Duelist"] = {
92205,
92208,
141153,
141751,
},
["Icicle Targeting"] = {
92210,
},
["Create Aberration"] = {
92228,
},
["Cosmetic - Yellow Arrow (Mod Aura Vision 1)"] = {
92230,
},
["Tectonic Shift"] = {
92233,
},
["Turn of the Worm"] = {
92235,
92355,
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
["Life's Call"] = {
92249,
},
["Crystal Storm"] = {
92251,
92265,
92301,
92305,
92306,
},
["Strength 90"] = {
92252,
},
["Strength 70"] = {
92253,
},
["Increased Resilience 400"] = {
92254,
},
["Agility 90"] = {
92257,
},
["Agiilty 70"] = {
92258,
},
["Pip's All-Purpose Diving Helm"] = {
92263,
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
356469,
},
["Deathwing Appears"] = {
92313,
},
["Worshipping Linked"] = {
92314,
},
["Emergency Pool Pony"] = {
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
["Summon the Captain"] = {
92338,
},
["Get Strangler Seeds"] = {
92339,
},
["Create Random Strangler Vine"] = {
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
["Protecting Alexstrasza"] = {
92367,
},
["Summon Brann"] = {
92368,
268376,
268377,
285073,
},
["The Heart of the Matter Accept"] = {
92369,
},
["Orc Carrying Horde Crate"] = {
92372,
},
["Life Beam"] = {
92374,
},
["Cyclone Effect"] = {
92377,
},
["Ride Magma Vehicle"] = {
92378,
92379,
},
["+5k Baradin's Wardens"] = {
92385,
},
["-5k Baradin's Wardens"] = {
92386,
},
["Curing Ivveron"] = {
92388,
},
["Cosmetic - Loot Sparkles (3.00)"] = {
92406,
},
["Tarindrella's Nature Teleport"] = {
92420,
},
["Molten Magma"] = {
92424,
},
["Get Freezya Seeds"] = {
92434,
},
["Create Random Freezya Sack"] = {
92435,
},
["Magma Trap Throw To Location"] = {
92438,
},
["Plant Freezya"] = {
92440,
},
["Cenarius Entrance Dummy"] = {
92444,
},
["Forcecast Magma Trap Throw"] = {
92489,
},
["Death Beam"] = {
92515,
134223,
134233,
136172,
136173,
282702,
},
["Sonar Pulse Trigger"] = {
92519,
},
["Ysera Transform"] = {
92540,
374106,
374110,
374113,
374114,
},
["Sonar Bomb"] = {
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
208474,
212515,
212521,
},
["Poisoned"] = {
92564,
167407,
244526,
246086,
252936,
254137,
264783,
336564,
403252,
408072,
410714,
439903,
440327,
446849,
1218002,
},
["Cancel Iverron Mod Aura Vision"] = {
92570,
},
["Cannon Dead Fire State"] = {
92574,
},
["Quest - Break Icicle"] = {
92577,
},
["Portal to Andorhal"] = {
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
["Recaptured Mana"] = {
92596,
},
["Nightmare's End"] = {
92603,
},
["Adrenaline"] = {
92604,
93822,
97238,
185997,
235667,
262200,
},
["Create Abomination"] = {
92606,
},
["Destroy Shield"] = {
92607,
138903,
},
["Choking"] = {
92608,
135442,
297806,
298037,
370021,
370610,
400226,
410814,
},
["Cancel Nightmare Elixir"] = {
92609,
},
["Cauldron of Battle"] = {
92612,
92635,
92645,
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
["Backslash"] = {
92619,
159796,
206867,
},
["Backslash Targeting"] = {
92620,
},
["Deadly Blades"] = {
92622,
},
["Life Savings: Last Chance Yacht Boarding Mortar - Cover"] = {
92629,
},
["Last Chance Yacht Boarding Mortar"] = {
92633,
},
["Big Cauldron of Battle"] = {
92652,
92654,
},
["Player Summon Gyrocopter Aura"] = {
92675,
93052,
},
["Explorer"] = {
92682,
},
["Pestered!"] = {
92685,
},
["Full Ride Credit"] = {
92686,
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
["Dispersion Sprint"] = {
92711,
},
["Tentacle One"] = {
92718,
},
["Tentacle Two"] = {
92719,
},
["Create Warden Stillwater"] = {
92767,
},
["Summon Alabster Crystal"] = {
92791,
},
["Shadow Fog"] = {
92792,
102054,
126433,
},
["Krazz Cannon"] = {
92793,
},
["Soul Swap"] = {
312084,
312087,
312088,
347655,
},
["Claw Flurry"] = {
92796,
97776,
97777,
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
["Survey Mastery"] = {
92806,
92807,
92808,
92809,
92810,
92811,
92812,
},
["Create Battery"] = {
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
["Drink Black Bottle"] = {
92828,
},
["Throw Black Bottle"] = {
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
["Spying"] = {
92857,
1262722,
},
["Place Obelisk"] = {
92862,
93023,
93024,
93030,
},
["Obelisk"] = {
92871,
},
["Crazy Goggles"] = {
92906,
},
["Ping Brann"] = {
92911,
},
["Finishing Strike"] = {
92918,
},
["Summon Vermillion Vanguard"] = {
92932,
},
["Vicious Slash"] = {
92933,
152043,
169783,
306694,
306695,
306697,
1232216,
},
["Fierce Punch"] = {
92935,
},
["Pebble Escort Credit"] = {
92936,
},
["Callousness"] = {
92937,
},
["Rapier Pierce"] = {
92945,
},
["Mutagen"] = {
176469,
178095,
178109,
},
["Ping Brann 02"] = {
92992,
},
["Health Trigger"] = {
93006,
},
["Twilight Rift"] = {
93010,
1251033,
1251034,
1253652,
1272387,
1272395,
1272413,
1272421,
1272424,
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
187031,
239316,
239317,
248859,
248860,
286090,
286114,
297567,
306216,
306219,
320320,
320321,
},
["Summon Twilight Sentry"] = {
93029,
93034,
93035,
},
["Plague Breath"] = {
315077,
},
["Turn into Invisible Camera"] = {
93066,
},
["Get Our Boys Back Dummy"] = {
93072,
},
["Waters of Elune"] = {
93073,
},
["Might of the Earthen"] = {
93074,
},
["Whisper of the Djinn"] = {
93075,
},
["Tol'vir Secrets"] = {
93076,
},
["Map of the Architects"] = {
93077,
},
["Vengeance of the Wildhammer"] = {
93078,
},
["Dark Iron Contingency Plan"] = {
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
["Tunnel to Shadowforge City"] = {
93084,
93087,
},
["Tunnel to The Domicile"] = {
93085,
93088,
},
["Tunnel to Entrance"] = {
93086,
93089,
},
["Tied to a Chair"] = {
93090,
},
["Renewed Life"] = {
93097,
345497,
},
["Gain Fertilizer"] = {
93100,
},
["Fertilizer"] = {
328965,
434586,
},
["Create Fertilizer"] = {
93102,
},
["Twilight Documents"] = {
93167,
},
["Cosmetic - Stun Permanent (Freeze Anim - other)"] = {
93199,
110550,
},
["Light's Embrace"] = {
239646,
247237,
},
["Tilt at Windmills"] = {
93224,
},
["Dying Breath"] = {
270723,
277944,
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
["Camel Smash"] = {
93249,
93252,
},
["Create Obelisk"] = {
93253,
},
["Completion Event - Alliance"] = {
93268,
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
["Fire Shell"] = {
93276,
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
130962,
131468,
131592,
221766,
444252,
454392,
},
["Completion Event - Horde"] = {
93302,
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
["Entomb"] = {
93327,
218142,
267702,
267707,
271555,
271556,
271569,
},
["Bear Roar"] = {
93330,
},
["Eclipse"] = {
93333,
434645,
442395,
463606,
463607,
464258,
1237691,
1239669,
1244607,
1244861,
1245079,
1251008,
1251015,
},
["Icy Shroud"] = {
93335,
388858,
},
["Ward of Combustion"] = {
93336,
},
["Swagger Walk"] = {
93338,
},
["Zuni Lvl 1 Trigger Aura"] = {
93342,
},
["After-Market Burners"] = {
93346,
},
["Open Tesseract Effect"] = {
93361,
},
["Tesseract Arc"] = {
93369,
},
["Blackout Timing Aura"] = {
93374,
},
["Control Demon"] = {
93375,
93376,
},
["Twilight Rupture"] = {
93378,
},
["Teleport to New Twilight Highlands Start"] = {
93390,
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
1222981,
1222983,
},
["Paragon of Virtue"] = {
93417,
93418,
},
["Update Zone Auras"] = {
118854,
245418,
259321,
269632,
306576,
309742,
309743,
344330,
407339,
},
["Umbranse Arc"] = {
93427,
},
["Umbranse State"] = {
93429,
},
["Burrow Attack"] = {
361873,
},
["Dwarven Baby Socks"] = {
93440,
},
["Necklace with Elune Pendant"] = {
93441,
},
["Shard of Petrified Wood"] = {
93442,
},
["Strange Velvet Worm"] = {
93443,
},
["Fine Bloodscalp Dinnerware"] = {
93444,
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
["Landro's Lil' XT"] = {
93461,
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
["Stay of Execution"] = {
254222,
},
["Cosmetic - Shoot"] = {
93474,
168050,
},
["Anti-Personnel Cannon"] = {
93478,
},
["Poison Vial"] = {
169174,
169175,
177932,
},
["Swallow"] = {
93489,
},
["Wake"] = {
93494,
93495,
301152,
},
["Cosmetic - Throw Axe"] = {
93496,
},
["Bubble Charge"] = {
93498,
},
["Seascape"] = {
93504,
},
["Eoin's Keg"] = {
93503,
},
["Pistol Barrage"] = {
96343,
96344,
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
["Crimson Crusher"] = {
93524,
},
["Crystal Toss"] = {
93525,
93526,
193128,
408541,
408542,
408550,
},
["Crimson Quake"] = {
93528,
93529,
},
["Ruby Charge"] = {
93531,
},
["Shale Cutter"] = {
93540,
},
["Shale Shield"] = {
93541,
},
["Ice Rupture"] = {
93548,
93549,
},
["Fury of the Twilight Flight"] = {
93554,
},
["Forcecast Cannon Camera"] = {
93555,
},
["Stone Mantle"] = {
94965,
},
["Conjure Mystery Toxin"] = {
93562,
93563,
93695,
},
["Mechanism Explosion"] = {
93569,
},
["Toxic Catalyst"] = {
93594,
},
["Summon Frost Instruction Bunny"] = {
93577,
},
["Sands of Time"] = {
93579,
105215,
225720,
229333,
229457,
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
},
["Punting Season: Turtled Anim Kit"] = {
93588,
},
["Punting Season: Summon Punted Turtle"] = {
93591,
},
["Dillogeddon"] = {
93595,
93596,
},
["Drop Turtle"] = {
93593,
},
["Spiked Charge"] = {
93598,
},
["Rollup"] = {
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
["Punt Turtle"] = {
93604,
},
["Massive Shockwave"] = {
93610,
93760,
148810,
148815,
314191,
314193,
340134,
},
["Black Breath"] = {
94633,
},
["Mesmerizing Gaze"] = {
93620,
94663,
94664,
94682,
},
["Wedding Hymn"] = {
93653,
93715,
},
["Fully Coagulated!"] = {
93660,
},
["Two Tents Completion Event"] = {
93684,
},
["Malefic Strike"] = {
93685,
},
["Shield of the Perfidious"] = {
93693,
196187,
},
["Generic Quest Invisibility 29 (Vehicle)"] = {
93696,
},
["Summon Bloodthirsty Ghouls"] = {
93707,
93709,
93714,
93727,
},
["Wracking Pain"] = {
101258,
265148,
273045,
329183,
},
["Shredder Round, NPC"] = {
93724,
},
["Teleport to Blasted Lands"] = {
93726,
93733,
},
["Heaving Stomp"] = {
93738,
},
["Mr. Grubbs"] = {
93748,
},
["Venison Jerky"] = {
93741,
},
["Runescroll of Might"] = {
93743,
},
["Mr. Grubbs' Jump"] = {
93746,
},
["Explosive Sheep State"] = {
93751,
},
["Boulder Smash"] = {
93752,
93754,
96834,
107596,
107597,
107629,
148780,
149411,
149420,
176228,
357697,
},
["Skyclaw"] = {
93756,
},
["Harness Camel"] = {
93759,
},
["Fist of Cho'Gall"] = {
93764,
},
["Invocation of Frost"] = {
93781,
},
["Conjure Imbued Mug"] = {
93785,
},
["Invocation of Air"] = {
93788,
},
["Invocation of Earth"] = {
93792,
},
["Imbued Mug"] = {
93793,
},
["Invocation of Shadow"] = {
93798,
},
["Play Dragonmaw Drums"] = {
93800,
},
["Blow Wildhammer Horn"] = {
93801,
},
["Dismounting Swoop"] = {
93802,
},
["Stone Dragon Dismount Me Ping"] = {
93803,
},
["Stone Drake Dismount Me Ping Aura"] = {
93804,
},
["Calamity"] = {
143491,
361682,
361688,
365071,
372290,
372299,
412822,
412823,
412824,
412825,
412826,
412827,
},
["Bubbles"] = {
168922,
411145,
411168,
411169,
421484,
439954,
452485,
463209,
463233,
},
["Blessing of Cho'gall"] = {
93835,
},
["Squash Mushrooms"] = {
93839,
},
["Stomp Mushrooms"] = {
93840,
},
["Laugh at Mushrooms"] = {
93842,
},
["Mock Mushrooms"] = {
93845,
},
["Cry at Mushrooms"] = {
93846,
},
["Flee Mushrooms"] = {
93847,
},
["Attack Mushrooms"] = {
93848,
},
["Jump on Mushrooms"] = {
93849,
},
["Explode Mushrooms"] = {
93850,
},
["Mash Mushrooms"] = {
93851,
},
["Summon Spirit of Odo the Blindwatcher"] = {
93858,
93860,
1217426,
1217444,
},
["Update Zone Auras and Phase Shift"] = {
93862,
105318,
108387,
120004,
129394,
193815,
225956,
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
93897,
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
187686,
277226,
},
["Spectral Rush"] = {
93914,
},
["Summon Spirit of Razorclaw the Butcher"] = {
93922,
93923,
},
["Summon Spirit of Rethilgore"] = {
93926,
93929,
1217425,
1217443,
},
["Spectral Ravaging"] = {
93928,
93930,
},
["Draught of War"] = {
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
["Root Self"] = {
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
["Sunlight"] = {
93968,
},
["Lawnmower Startup Sound (DND)"] = {
93969,
},
["Sunflower (DND)"] = {
93971,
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
["Skull Bash"] = {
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
307024,
405237,
},
["Dragon Transform Aura"] = {
94008,
94094,
},
["Rest"] = {
103959,
427525,
427560,
430202,
},
["Summon Harrison Swing Vehicle"] = {
94023,
},
["Reverse Cast Ride Seat 1 (CURRENT TARGET)"] = {
94024,
212965,
325860,
},
["Highlight (DND)"] = {
94025,
},
["Beehive State"] = {
94029,
},
["Summon Schnottz Knockback Vehicle"] = {
94031,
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
["Throw Schnottz's Gun"] = {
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
189909,
426710,
428753,
441137,
441185,
442054,
1255243,
},
["Reverse Cast Ride S4 (DEMON CREATOR)"] = {
94065,
98816,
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
["Flask of Flowing Water"] = {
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
["Player Summon Scene 01"] = {
94202,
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
["Cancel Wedding Auras"] = {
94216,
},
["Twilight Skies: Main Squadron Loop Sound"] = {
94217,
},
["Grit's Flamethrower Backpack"] = {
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
["Twilight Skies: Dragon Attack Sound"] = {
94290,
},
["Teleport Actor"] = {
94291,
},
["Twilight Skies: Deathwing Aggro Sound"] = {
94292,
},
["Altered Form"] = {
94293,
97709,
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
["Wild Camel Master Script"] = {
94429,
},
["Captured Wild Camel"] = {
94431,
94432,
94435,
94436,
94437,
94438,
},
["Schnottz to Skeleton Transform"] = {
94433,
},
["Brann Transform"] = {
94434,
},
["Update Phase Shift (Current Target) and Zone Aura (Demon Creator)"] = {
94440,
},
["Twilight Speech Linked Aura [INTERNAL]"] = {
94441,
},
["Gunship Portal"] = {
94442,
},
["Arrival of the Naaru - summon naaru"] = {
94443,
},
["Arrival of the Naaru - summon visual"] = {
94444,
},
["Summon Warlord Krogg"] = {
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
["Summon Mathias Shaw"] = {
94461,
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
["Fire Bolt"] = {
430005,
1226133,
1226134,
1226135,
1290419,
},
["Dead Tentacle"] = {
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
["Blessing of Cho\"Gall"] = {
94491,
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
97405,
97661,
97928,
98154,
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
["Plasma Misfire!"] = {
94549,
},
["Holy Light Targeting"] = {
94556,
},
["CLICK ME"] = {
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
["Electrostatic Condenser"] = {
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
258753,
331507,
331508,
1224866,
1231907,
},
["Summon Young Stone Drake"] = {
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
["Summon Fire"] = {
94655,
154731,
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
["Despawn Expedition Event [INTERNAL]"] = {
94684,
},
["Camel Tow Completion"] = {
94685,
},
["Waters of Farseeing"] = {
94687,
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
["Dream of Destruction"] = {
94743,
},
["Spiritmend"] = {
94744,
317796,
327571,
346172,
},
["Deathsilk"] = {
94745,
},
["Power Torrent (DND)"] = {
94746,
},
["Hurricane (DND)"] = {
94747,
},
["Electrified Ether"] = {
94748,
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
["Transform: Camel Dust Pile"] = {
94799,
},
["Dusty Suicide"] = {
94824,
114827,
},
["Firelord's Draught"] = {
94825,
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
["Baradin Hold Closure Warning"] = {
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
211625,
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
["Summon Hive'Ashi Tender"] = {
95036,
},
["Romo's Generic Summon Trigger (Radius 0050)"] = {
95037,
},
["Sight Beyond Sight"] = {
110896,
110897,
201626,
238468,
311928,
319629,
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
["Disabled Throne of the Four Winds Teleport"] = {
95200,
},
["Disabled Bastion of Twilight Teleport"] = {
95201,
},
["Disabled Blackwing Descent Teleport"] = {
95202,
},
["Egg Breaks"] = {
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
["Cooldown: Creature Special 1 (5s)"] = {
95323,
143813,
290733,
},
["Head Explodes"] = {
95328,
},
["Thick Layer of Rust"] = {
95330,
},
["Therazane Base"] = {
95366,
},
["Cenarion Hold - Blackout"] = {
95378,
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
["Reverse Cast Ride S7 (DEMON CREATOR)"] = {
95395,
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
["Periscope"] = {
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
["Gunshot"] = {
95522,
188164,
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
["Achievement Check - Fungalophobia"] = {
95540,
},
["Achievement Check Clear - Fungalophobia"] = {
95541,
},
["Vengeance of VanCleef"] = {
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
["Column of Light"] = {
95660,
},
["Drink All Bottles"] = {
95662,
},
["Unstable Mix"] = {
130154,
},
["Mount Speed Mod: Advanced Swimming Mount"] = {
95664,
},
["Clear Invis Detection"] = {
95670,
},
["The Dark Brand"] = {
95671,
},
["The Big Wave"] = {
95672,
},
["See Invis"] = {
95676,
},
["Bind to Stagecoach Crash Site [INTERNAL]"] = {
95679,
},
["Attack Animation DW [INTERNAL ONLY][Loud]"] = {
95691,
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
["Gnomish Gravity Well"] = {
95705,
},
["Coffer of Promise Initialize - from gossip"] = {
95708,
},
["Mending (DND)"] = {
95709,
},
["X-Ray Targeting"] = {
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
["Bladestorm Off-Hand"] = {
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
["Eclipse Energy"] = {
95746,
},
["Player Summon Camera"] = {
95747,
},
["Battlecamera Threat [INTERNAL]"] = {
95748,
},
["Despawn All Summons LAB [INTERNAL]"] = {
95752,
},
["Forcecast Despawn All Summons LAB [INTERNAL]"] = {
95753,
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
["Agony and Torment"] = {
95762,
},
["Teleport to Mast Room"] = {
95770,
},
["Teleport to Foundry"] = {
95771,
},
["Teleport to Ship"] = {
95772,
234580,
251381,
},
["Artillery Setup Aura"] = {
95785,
},
["Moonkin Hatchling"] = {
243333,
243348,
244869,
247428,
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
["Corrupted Cho'gall"] = {
95821,
},
["Lava Visual (DND)"] = {
95824,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - WITH WATER BREATHING"] = {
95829,
},
["Cancel Water Breathing"] = {
95831,
95835,
},
["Vashj'ir Vehicle Water Breathing Aura"] = {
95833,
},
["Worgen Enabler Cheat [INTERNAl]"] = {
95834,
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
["Teleport Player HORDE"] = {
95857,
},
["Update Auras"] = {
95863,
140428,
},
["Cadaver Collage Hover"] = {
95868,
},
["Lightning in a Bottle"] = {
261636,
261642,
272697,
272698,
277659,
277661,
},
["Item - Proc Crit Rating - hw"] = {
95873,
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
103052,
},
["Create Bluescale Sigil"] = {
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
["Claw Strike"] = {
95948,
},
["Pickup Wintersaber Cub"] = {
95954,
97178,
},
["Pickup Winterspring Cub"] = {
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
["Cancel Flight Aura with Parachute"] = {
95965,
},
["Recently Enraged"] = {
95966,
},
["Unburdened"] = {
95987,
},
["Reverence for the Flame"] = {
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
["Prepare for Launch"] = {
96003,
},
["Teleport to Undercity"] = {
96005,
100027,
},
["Teleport to Stormwind"] = {
96006,
100028,
133568,
135384,
192757,
208514,
298252,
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
["Clean Up Burrow"] = {
96013,
},
["Despawn Burrow"] = {
96015,
},
["Return Home"] = {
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
["Hallow's End Summon"] = {
96020,
100042,
},
["Snowball Impact Visual (Large)"] = {
96023,
},
["Force Cast Horde Embers Buff"] = {
96025,
},
["Rabbit Quest Query"] = {
96031,
},
["Washing"] = {
96040,
1247051,
1284084,
},
["Wintersaber Toy - Signal to Cub"] = {
96060,
},
["Dismount Taxi Poof (Cosmetic)"] = {
96086,
},
["Fed"] = {
382496,
},
["Dreadmage Pyroblast"] = {
96088,
},
["Incinerate Wickerman"] = {
96090,
},
["Decree of the Dark Lady"] = {
96092,
96165,
},
["Wintersaber Toy State"] = {
96093,
},
["Look for Children - Make them Run"] = {
96094,
},
["Look for Children"] = {
96095,
},
["Carrying Wintersaber Toy"] = {
96096,
},
["Siphon Oil"] = {
96106,
},
["Wintersaber Cub Daily Counter"] = {
96110,
},
["Force Cast Clear Aura and Growth Credit"] = {
96111,
},
["Cackle"] = {
96116,
},
["[DND] Toss Stink Bomb Credit"] = {
96117,
},
["Gather Coconuts"] = {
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
["Deploy Lifesaving Device"] = {
96132,
},
["Samuelson Killed"] = {
96126,
},
["Wrynn and Tonic"] = {
96145,
},
["Garrosh Ice"] = {
96146,
},
["Undercover Waiter"] = {
96147,
},
["Wyrmrest Guardian: Instant Kill Flame Breath"] = {
96150,
},
["Twilight Spy Information"] = {
96151,
},
["Accuse Guest"] = {
96153,
},
["Angry Stun"] = {
96154,
},
["Pet Saver"] = {
96159,
},
["Greymane's Resolve"] = {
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
["Imprisoned Trigger [INTERNAL]"] = {
96180,
},
["Faerie Circle Base"] = {
96181,
},
["Gift of the Heart"] = {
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
["Deadwind Web"] = {
96198,
96199,
},
["Whisper to my Controller"] = {
96200,
},
["Swabbing Duty: Credit (Cheating)"] = {
96202,
},
["Garrosh's Autograph"] = {
96205,
},
["Emote State - ReclinedMount"] = {
96214,
},
["Force Reaction Gelkis (SELF)"] = {
96225,
},
["Start Quest: Good News... Bad News"] = {
96232,
},
["Pet Beetle"] = {
96233,
},
["Pet Dog"] = {
96234,
},
["Pet Fox"] = {
96235,
},
["Pet Monkey"] = {
96236,
},
["Pet Shale Spider"] = {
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
["Arcanum of Vicious Intellect"] = {
96245,
},
["Arcanum of Vicious Agility"] = {
96246,
},
["Arcanum of Vicious Strength"] = {
96247,
},
["Twilight Totem Despawn"] = {
96248,
},
["Volatile Alchemist Stone"] = {
96252,
},
["Quicksilver Alchemist Stone"] = {
96253,
},
["Vibrant Alchemist Stone"] = {
96254,
},
["Summon Skyfall Nova"] = {
96260,
},
["Charge Root"] = {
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
["Seedling Pod"] = {
96278,
},
["Vanessa Cosmetic Bomb State"] = {
96280,
},
["Zero Mana Regen"] = {
96301,
},
["See Buzzer Sparkles"] = {
96302,
},
["Child of Tortolla"] = {
96303,
97984,
},
["Summon Lucky Bucket Boat"] = {
96315,
},
["Zanzil's Resurrection Elixir"] = {
96316,
96319,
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
["Lucky Bucket Trigger 01"] = {
96327,
},
["Hyjal Portal Aura"] = {
96353,
},
["[DND] Quest Credit - Wickerman"] = {
96355,
},
["War Games"] = {
96357,
},
["Create Egg of Hakkar"] = {
96358,
},
["Create Scroll of Hakkar"] = {
96359,
},
["Summon Firebeak Vehicle"] = {
96360,
},
["Archaeology Crate"] = {
96362,
},
["Steamy"] = {
96372,
},
["Portal Effect: Gnomeregan"] = {
96380,
},
["Brain of Iso'rath Kill Credit"] = {
96428,
},
["Broken Tooth"] = {
96432,
},
["Thermal Jump"] = {
96441,
96443,
98132,
98506,
98574,
98832,
101848,
101852,
},
["Dark Slumber"] = {
96446,
},
["Wave of Agony"] = {
96457,
96459,
96461,
96532,
346831,
},
["Thermal Pocket"] = {
96463,
},
["Summon Sludge Beast"] = {
96474,
},
["Muddy Tracks Identified"] = {
96479,
},
["Bloodlord's Aura"] = {
96480,
},
["Spirit's Vengeance"] = {
96493,
96494,
},
["Fire Portal Visual"] = {
96495,
},
["Presence of Malorne"] = {
96498,
101376,
},
["Punting Season: Child of Tortolla On Interact"] = {
96504,
},
["Ride Rental Chopper"] = {
96505,
},
["Winds Pre-effect Warning"] = {
96508,
},
["Supply Bag"] = {
96510,
447392,
},
["Angry Little Acorn"] = {
96514,
},
["Nozzlepot's Teleport"] = {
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
["Summon Silver Bullet X-831"] = {
96526,
},
["Cosmetic - Entangling Roots Visual (Large, Instant)"] = {
96527,
},
["Shrine of Bethekk"] = {
96528,
},
["Thermal Pocket Visual State"] = {
96529,
},
["Primal Awakening"] = {
96530,
96892,
1250701,
},
["Rage of the Ancients"] = {
96531,
96896,
},
["Snake Eyes"] = {
96533,
141967,
275858,
275863,
},
["Venom Totem"] = {
96534,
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
["Call a Pack Kodo 3"] = {
96548,
},
["Summon Kodo Part 3"] = {
96566,
},
["Gaping Wound"] = {
96569,
96570,
97355,
97357,
},
["Pet Sit or Sleep"] = {
96573,
},
["Summon Fleet Master Seahorn"] = {
96584,
},
["Summon Maximillian of Northshire"] = {
96585,
},
["Summon Linken"] = {
96586,
},
["Summon Tony Two-Tusk"] = {
96587,
},
["Summon High Warlord Cromush"] = {
96588,
},
["Summon Deathguard Darnell"] = {
96589,
},
["4.1 - ZG Event Phase - Bwemba"] = {
96591,
},
["Vengeful Smash"] = {
96593,
},
["Summon Zen'Kiki"] = {
96595,
},
["Summon Paletress"] = {
96596,
},
["Summon Norsala"] = {
96597,
},
["Summon Mrgl-Mrgl"] = {
96598,
},
["Summon Mog'dorg"] = {
96599,
},
["Summon Nat Pagle"] = {
96600,
202775,
},
["Remove Dodge/Parry"] = {
96602,
},
["Summon Vanira"] = {
96603,
},
["Summon Tarenar"] = {
96604,
},
["Summon The Leaper"] = {
96606,
},
["Summon Theldurin"] = {
96607,
},
["Summon Goldmine"] = {
96608,
},
["Summon Gurgthock"] = {
96610,
},
["Summon Slinky"] = {
96612,
},
["Westfall Tour Credit"] = {
96615,
},
["Transform Removal Primer"] = {
96617,
},
["Summon Choluna"] = {
96622,
157942,
170413,
},
["Summon Hemet"] = {
96623,
},
["Summon Xylem"] = {
96624,
},
["Summon Vargoth"] = {
96625,
},
["Summon Lan'dalock"] = {
96626,
},
["Summon Chromie"] = {
96627,
},
["Summon Calder"] = {
96628,
202264,
202548,
},
["Summon Hobart"] = {
96629,
},
["Venoxis Ult Cosmetic Missile"] = {
96634,
},
["Seek"] = {
96643,
},
["Burning Blade Ambush"] = {
96655,
96656,
96692,
},
["Force Cast Summon Burning Blade"] = {
96659,
},
["Summon and Mount Whirlwind"] = {
96663,
},
["Steal Mor'shan Caravan Cart"] = {
96664,
},
["Sand Vortex w/Whirlwind Anim"] = {
96665,
},
["Kidnap Balgor Whipshank"] = {
96677,
96701,
},
["Venomous Effusion"] = {
96678,
136644,
},
["Spirit World"] = {
144145,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis"] = {
96695,
},
["Lightning Rush"] = {
418592,
447982,
},
["Slime Attack!"] = {
96706,
},
["Air to Ground Lightning Visual"] = {
96708,
96709,
},
["Summon Ohgan"] = {
96717,
},
["Undo Burning Blade Net"] = {
96719,
},
["Slime Attack State"] = {
96720,
},
["Ohgan's Orders"] = {
96721,
96722,
},
["End Slime Attack"] = {
96726,
},
["Ohgan Heart Visual"] = {
96727,
},
["Wildfire"] = {
171026,
171031,
240431,
260564,
260566,
288795,
288800,
288803,
380182,
383489,
383490,
383492,
383493,
412875,
412876,
412879,
414678,
414679,
414686,
414693,
414695,
421883,
430958,
1254828,
},
["Permanent Feign Death (Stun)"] = {
96733,
108806,
135781,
},
["Stop Guardians from Attacking"] = {
96734,
},
["Generic Quest Invisibility Detection 11"] = {
96737,
105362,
},
["Devastating Slam"] = {
96739,
96740,
96743,
96760,
96761,
97385,
156018,
156046,
156088,
156089,
224664,
279848,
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
["Call a Pack Kodo 4"] = {
96750,
},
["4.1 - ZG Event Phase - Cat Hunter"] = {
96751,
},
["Guise of the Venom Priestess"] = {
96759,
},
["Signal to Honor Guard"] = {
96763,
},
["Place Flowers"] = {
96765,
},
["Signal Advisor Belgrum"] = {
96770,
},
["4.1 - ZG Event - Nessingwary - Big Cat Knockdown"] = {
96773,
},
["4.1 - ZG Event - Nessingwary - Big Cat Root"] = {
96775,
},
["Bloodletting"] = {
119561,
124341,
138693,
143280,
143282,
143283,
143284,
143287,
143288,
143289,
143318,
143319,
143320,
143321,
163586,
165699,
255299,
274977,
292348,
323020,
323043,
341440,
344941,
372474,
383154,
1301217,
1301224,
1301232,
1301662,
1301663,
1307526,
1307529,
1307530,
},
["Signal to Malfurion Stormrage"] = {
96787,
},
["Mor'shan Delivery Credit"] = {
96788,
},
["Throw Poison"] = {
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
["Signal to Malfurion Stormrage 2"] = {
96805,
},
["Malfurion Gives You Wings!"] = {
96807,
},
["Tiki Torch Visual"] = {
96994,
},
["Spirit's Vengeance Cancel"] = {
96821,
},
["Generic Quest Invisibility Detection 12"] = {
96823,
},
["Mysterious Growth"] = {
1296484,
},
["Rolling Boulders"] = {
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
["Exploding Boulder"] = {
96836,
},
["Rolling Boulders Search Effect"] = {
96839,
},
["Rocket Trail"] = {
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
["Toy Cart Contents"] = {
96850,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle - Force"] = {
96852,
},
["[DND] Launch Quest"] = {
96862,
},
["Summon Dragon Kite"] = {
96863,
96866,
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
["Focused Fire"] = {
96872,
96873,
96884,
96886,
187110,
195638,
277469,
277470,
279636,
279637,
},
["Remove See Quest Invis 10"] = {
96878,
149131,
},
["Weight of a Feather"] = {
96881,
},
["Tiki Eyes"] = {
96885,
},
["Squad Heal"] = {
96900,
96901,
96904,
96905,
},
["Delicious Fish"] = {
96894,
96895,
},
["Delicious Meat"] = {
96897,
},
["4.1 - ZG Event - Nessingwary - Summon Dirt Mound"] = {
96906,
},
["Venomtip"] = {
96912,
},
["Searing Shadows"] = {
150615,
},
["Zanzili Fire"] = {
96914,
},
["4.1 - ZG Event - Nessingwary - Create Direhammer's Boots"] = {
96915,
},
["Eyes of Occu'thar"] = {
96931,
96932,
97004,
97005,
},
["Wrath of Nemesis"] = {
96922,
},
["Titanic Power"] = {
96923,
211740,
214938,
},
["Summon Burning Blade Flyer"] = {
96925,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara (Gossip)"] = {
96926,
},
["Blessing of the Shaper"] = {
96927,
96928,
96929,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara"] = {
96933,
},
["Sunder Rift"] = {
96959,
96970,
},
["Antlers of Malorne"] = {
96960,
},
["Spiral Barrage"] = {
96961,
},
["The Power of Malorne: Summon Stag"] = {
96965,
},
["The Power of Malorne: Stag Light Visual"] = {
96969,
},
["Broken Ground Animkit"] = {
96974,
},
["Matrix Restabilized"] = {
96977,
96978,
96979,
97139,
97140,
97141,
116591,
},
["Muddy Tracks Sparkle"] = {
96982,
},
["4.1 - ZG Event - RC/GG - Summon Bloodlord Mandokir"] = {
96983,
98003,
98477,
98478,
},
["Mesmerized"] = {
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
["Stay Withdrawn"] = {
96993,
},
["Eye of Occu'thar Visual"] = {
96995,
},
["Rebel Camp Defender"] = {
96998,
96999,
97011,
97828,
97904,
97917,
98023,
98466,
},
["Beckon of Anachronos"] = {
97006,
},
["Mark of the Firelord"] = {
450325,
},
["Shadowy Suicide"] = {
97013,
243260,
346847,
},
["Gub Fishing"] = {
97014,
},
["Cosmetic - Rope (Base -> Right Hand)"] = {
97015,
},
["Big Bad Voodoo"] = {
255775,
},
["Valid Host"] = {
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
101513,
},
["Hakkar's Chains"] = {
97022,
97091,
},
["Sunder Rift Visual"] = {
97031,
},
["Sunder Rift Periodic Visual Effect"] = {
97036,
},
["Gnome Male Mask"] = {
228689,
},
["Temperament"] = {
97064,
98958,
},
["Shatter Artifact"] = {
97065,
},
["Seeping Venom"] = {
99130,
},
["Cursed Portal"] = {
97081,
},
["Anachronos Vision Initialize"] = {
97090,
},
["Scary Tiki Mask"] = {
97095,
100315,
},
["Orc Male Mask"] = {
228687,
},
["Venom Totem Beam Center"] = {
97098,
},
["Ruby Rides Vehicle"] = {
97101,
},
["Ruby's Treat"] = {
97102,
},
["Worgen Female Mask"] = {
470377,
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
["Big Scary Pumpkin Mask"] = {
97133,
},
["Scary Witch Hat"] = {
97134,
},
["Children's Costume Aura"] = {
97135,
},
["Scary Pumpkin Mask"] = {
97144,
},
["Clean Up Stink Bomb Quest Credit"] = {
97157,
},
["Fire Revenant Spawn"] = {
97168,
},
["Powder Keg TEST"] = {
97175,
},
["Green Gas"] = {
97180,
},
["Spiderweb Filament"] = {
97182,
97196,
98148,
98149,
98153,
98623,
100535,
},
["hotfixmejjs5"] = {
97200,
},
["Fiery Web Spin"] = {
212057,
},
["Silver Bullet X-831 Rocket Loop Sound"] = {
97203,
},
["Impact Explosion"] = {
97206,
},
["Hovering Animation"] = {
97207,
},
["Hakkar Breaks Free"] = {
97209,
},
["Grimfeather Kill Credit"] = {
97214,
},
["Magma Flow"] = {
97225,
97230,
374485,
374500,
374505,
392438,
394338,
394349,
394359,
},
["Ride Rocketway"] = {
97227,
},
["Call the Flock"] = {
97240,
100841,
100846,
100847,
135585,
135588,
135589,
135591,
},
["Quill of the Bird-Queen"] = {
100893,
},
["Call the Flock: Summon Goldwing Hawk"] = {
97242,
},
["Call the Flock: Fly"] = {
97249,
},
["Soul Shield"] = {
157017,
231388,
232761,
},
["Summon Anachronos"] = {
97251,
},
["Summon Time Watcher"] = {
97257,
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
["Concussive Stomp"] = {
223206,
},
["Shade Visual"] = {
97285,
},
["Otherworldly Presence"] = {
97291,
},
["Initialization Timer Aura"] = {
97292,
},
["[DND] Voodoo Zombie - XX"] = {
97296,
},
["Summon Twisted Spirit"] = {
97302,
},
["Lava Spit"] = {
119434,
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
["Summon Amani Kidnapper"] = {
97316,
},
["Plucked"] = {
97318,
177132,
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
["Lesser Priest Mask"] = {
97332,
},
["Intense Winds"] = {
97344,
},
["Consuming Winds"] = {
97346,
},
["Orcish Orphan in Control"] = {
97353,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Force Cast"] = {
97365,
},
["Summon Consuming Winds"] = {
97366,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Gossip Trigger"] = {
97367,
},
["Spider Attack"] = {
97369,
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
["Signal to Ambassador Sunsorrow"] = {
97384,
},
["Hitch Horse"] = {
97390,
},
["Use Hitching Post"] = {
97401,
},
["Hitching Post Horse"] = {
97402,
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
["Brittle Barrier"] = {
97417,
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
["Summon Greedy Kobold"] = {
97423,
},
["Kilnara Hover"] = {
97428,
97459,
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
["Super Short Ejection Delay"] = {
97504,
},
["[DND] 4.1 - ZG Event - Flight"] = {
97506,
98026,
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
["Nalorakk Abilities"] = {
97531,
},
["Cinderweb Cocoon Damage"] = {
97532,
},
["Boss Emote Anachronos 07"] = {
97533,
},
["Ping Azeroth"] = {
97534,
},
["Lava Shower"] = {
97551,
280443,
393333,
},
["Summon Azeroth Bunny"] = {
97542,
},
["Azeroth Burning"] = {
97546,
},
["Summon Azeroth Burning"] = {
97548,
},
["Talk/Say"] = {
97553,
},
["Use Fool's Gold"] = {
97554,
},
["Fool's Gold"] = {
473857,
473883,
},
["Summon Shadow Warden"] = {
100541,
100542,
100543,
100544,
},
["Boss Emote Anachronos 08"] = {
97563,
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
["Kobold Candle Flame"] = {
97571,
276422,
},
["Lava Burster Base"] = {
97572,
},
["Class Specific Boss Emote"] = {
97573,
},
["360 Defensive Abilities"] = {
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
["4.1 - ZG Event - Bravo Company Tech"] = {
97582,
},
["Bwemba Broadcast"] = {
97585,
},
["Warden's Chains"] = {
97607,
97991,
},
["Holding Nozdormu's Staff"] = {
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
["Spirit Warrior's Gaze"] = {
97597,
},
["Halo"] = {
97598,
},
["Alpha Self"] = {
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
["Summon Pyrachnis"] = {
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
["Blood Worms"] = {
97627,
97628,
},
["[DND] 4.1 - ZG Evet - Cat Hunter Spawn Check"] = {
97632,
},
["Summon Tarecgosa"] = {
97633,
98201,
99808,
99871,
100013,
},
["Sweeping Winds"] = {
97647,
97648,
97824,
97826,
309418,
},
["Boss Emote Tarecgosa 00"] = {
97655,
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
["Burned"] = {
97664,
156404,
},
["Completion Aura"] = {
97669,
},
["Conclusion Timer Aura"] = {
97677,
},
["Flame Cat Form"] = {
97678,
},
["Flame Scorpion Form"] = {
97679,
},
["Force Cast Summon Orphan (A)"] = {
97680,
},
["Force Cast Summon Orphan (H)"] = {
97683,
},
["Summon Amani Lynx"] = {
97686,
},
["Periodic Ping Aura"] = {
97695,
},
["Ring Out Achievement"] = {
97696,
97697,
},
["Volcano Smoke"] = {
97699,
},
["Rage of Ragnaros"] = {
97701,
97903,
101107,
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
190186,
},
["Flashback Screen Effect"] = {
97715,
},
["Summon Arygos"] = {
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
["Flame Protection Rune"] = {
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
["Summon Unbound Flamerager"] = {
97733,
},
["Summon Unbound Flamerager Aura"] = {
97734,
},
["Unstable Core"] = {
360452,
360453,
362214,
362216,
1230601,
1231244,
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
["Spiritual Guidance"] = {
97749,
1250818,
1293772,
},
["Solar Empowerment"] = {
97752,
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
["Molten Splash"] = {
97775,
},
["Flare Gun"] = {
97795,
97796,
98311,
230270,
230344,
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
["Solar Core Explosion"] = {
97820,
},
["Void-Touched"] = {
97821,
177303,
277754,
281184,
299171,
426298,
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
["Central Flame Protection Shield"] = {
97885,
},
["Protecting Elderlimb"] = {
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
["Summon Fireborn Destruction"] = {
97935,
},
["[DND] Bwemba Root"] = {
97936,
},
["Deathwing Transform"] = {
97939,
401539,
},
["Arygos Transform"] = {
97940,
},
["4.1 - ZG Event - Bwemba Says - Location [DND]"] = {
97946,
},
["4.1 - ZG Event - Bwemba Says - Location (Bunny)[DND]"] = {
97947,
},
["Return Flag"] = {
97952,
},
["Entangling Net"] = {
97955,
97961,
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
101851,
},
["Thermal Vent"] = {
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
462679,
},
["The Sanctuary Must Not Fall: Summon Malorne"] = {
97976,
},
["Enable Tower Assault Unit Frame"] = {
97982,
},
["Tectonic Plating"] = {
97987,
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
["Ancestral Call"] = {
98000,
274738,
302904,
303075,
},
["Flame Spout"] = {
120320,
120321,
330753,
},
["Grom'gol Defender"] = {
98004,
98005,
98009,
98011,
98012,
98013,
98022,
98470,
},
["Sigil of Flame"] = {
204513,
204596,
208710,
228973,
320794,
389787,
389810,
430644,
430645,
430646,
430647,
430648,
},
["Spirit Link"] = {
110548,
144226,
144227,
150771,
151293,
151294,
242479,
398337,
},
["See Kalecgos"] = {
98029,
},
["Forlorn Spire Assault Credit"] = {
98041,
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
["Emergency Extraction Initialize"] = {
98061,
},
["Smoldering Roots"] = {
98064,
98078,
100643,
100658,
},
["Ping 01"] = {
98074,
},
["Fire Druid: Summon Hyjal Protector"] = {
98082,
},
["Boss Emote Kalecgos 01"] = {
98086,
98689,
},
["Temp Portal to Hyjal"] = {
98092,
},
["Summon Portal 00 (MAIN)"] = {
98105,
},
["Summon Portal 01"] = {
98113,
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
["Summon Fragment of Rhyolith"] = {
98135,
},
["Twilight Beam"] = {
434145,
},
["Boss Emote Kalecgos 02"] = {
98140,
98690,
},
["Supplicant Channel"] = {
98141,
},
["[DND] 4.1 - ZG Event - Bwemba Float Aura"] = {
98145,
},
["Summon Rock Elementals"] = {
98146,
},
["Summon Wisp"] = {
98151,
153013,
153029,
282627,
282628,
282631,
284643,
284658,
},
["Emergency Extraction Triggered Script"] = {
98152,
},
["Magma Trap"] = {
98159,
98171,
98172,
98179,
282038,
284373,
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
["Kalecgos Beam Impact"] = {
98173,
},
["Arcane Barrage Visual"] = {
98174,
},
["Create Rat Cover"] = {
98177,
},
["Create Rat"] = {
98178,
},
["Throw Rat"] = {
128806,
148092,
411630,
411814,
},
["Summon Lava Burster"] = {
98182,
},
["Summon Firekin"] = {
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
["Summon Bomb Bunny"] = {
98209,
},
["Purple Lightning Periodic"] = {
98215,
},
["Rat Lands"] = {
98216,
},
["Summon Bomb LIGHTNING Bunny"] = {
98225,
},
["Balance Bar"] = {
98226,
},
["Toss Offhand Weapon Aside"] = {
98227,
},
["Bomb Pulse Visual"] = {
98230,
},
["Bomb Pulse"] = {
98231,
},
["Head Explode"] = {
98233,
98235,
},
["Taunt Nearest Attacker"] = {
98234,
},
["Rat Lure"] = {
98238,
},
["Blood Frenzy"] = {
98239,
143440,
143442,
144067,
156093,
156094,
156100,
160227,
198388,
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
269093,
277592,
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
["Shadow Explosion"] = {
98240,
118756,
184234,
208257,
273086,
},
["Pounce Rat"] = {
98241,
},
["Rat Munch"] = {
98242,
},
["Smothering Grasp: Ride Vehicle"] = {
98243,
},
["Smothering Grasp"] = {
98244,
98246,
},
["Legendary Concentration"] = {
98245,
},
["Smothering Submerge"] = {
98248,
},
["Volcano Base"] = {
98250,
},
["Ride Vehicle (Bypass Immunities)"] = {
98251,
},
["Epic Concentration"] = {
98252,
},
["Rare Concentration"] = {
98253,
},
["Uncommon Concentration"] = {
98254,
},
["Boss Emote Kalecgos 03"] = {
98257,
98692,
},
["Lava Tube"] = {
98265,
},
["Summon Tarecgosa Deathbed"] = {
98267,
},
["Burning Hunger"] = {
98268,
98283,
98284,
99200,
196432,
},
["Tarecgosa's Attack"] = {
98273,
},
["Force Worgen Altered Form"] = {
98274,
},
["Bomb Explosion Pulse"] = {
98278,
},
["Amani Power"] = {
98279,
98308,
},
["Call o' da Raptor"] = {
98280,
98281,
},
["Tiny Rend"] = {
98282,
},
["Tiny Dash"] = {
98292,
},
["Summon Subterranean Magma Worm"] = {
98294,
},
["Bubbling"] = {
98296,
300407,
420507,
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
["Head Explode: Bloody Meat"] = {
98328,
},
["Molten Seed"] = {
98333,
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
["Wild Barrage"] = {
98369,
98370,
98371,
100995,
100996,
},
["Summon Bunny Force Cast"] = {
98373,
},
["Scorpion Form"] = {
98379,
},
["Orphan's Ice Cream"] = {
98381,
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
["Volcano Eruption"] = {
98400,
98402,
},
["Acorn Growth"] = {
98403,
},
["Elemental Ice Cream 1"] = {
98404,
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
["Dragon Essence"] = {
98437,
},
["[DND] Generate Threat"] = {
98442,
},
["Haunted War Drum"] = {
98556,
},
["Burning Orbs"] = {
98451,
98565,
},
["Volcanic Fire"] = {
98462,
},
["Burning Speed"] = {
98473,
99414,
},
["Leaping Flames"] = {
98476,
101165,
369939,
403834,
404308,
404363,
404367,
404368,
},
["Leashed"] = {
98479,
103169,
111353,
111354,
261806,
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
["Heated Volcano"] = {
98493,
},
["Meteor Explosion"] = {
98508,
98529,
98817,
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
["Molten Inferno"] = {
151675,
151680,
151701,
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
["Collapsing Rock"] = {
98524,
},
["Meteor Warning"] = {
98525,
},
["Capture Point Flag Visual - Horde Controlled"] = {
98527,
},
["Extinct Turtle Shell"] = {
98533,
},
["Meteor Burn"] = {
98534,
99071,
99073,
99083,
99133,
99146,
99566,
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
["Use Haunted War Drum"] = {
98547,
},
["Summon Spark of Rhyolith"] = {
98553,
},
["Capture Point Flag Visual - Neutral"] = {
98554,
},
["Capture Point Flag - Neutral State"] = {
98555,
},
["Summon Armor Fragment"] = {
98558,
},
["Ancient Amber"] = {
98560,
},
["Alignment Initialize"] = {
98563,
},
["Generic Quest Invisibility Detection 18"] = {
98564,
},
["Vrykyl Drinking Horn"] = {
98569,
},
["Pterrordax Hatchling"] = {
98576,
98577,
98582,
262800,
262819,
265945,
},
["Voodoo Figurine"] = {
98588,
},
["Summon Anren"] = {
98590,
},
["Elemental Backwards Death"] = {
98591,
},
["Infernal Rage"] = {
98596,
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
["Protecting Thisalee"] = {
98613,
},
["Protecting Tholo and Anren"] = {
98614,
},
["Mark Location"] = {
98616,
},
["Web Fling"] = {
98618,
},
["Wings of Flame"] = {
98619,
98624,
98630,
170819,
170820,
221844,
},
["Feather Explosion"] = {
98629,
},
["Burd Sticker Impact"] = {
98633,
},
["Summon Tarecgosa Disc"] = {
98634,
},
["Carry Fire Hawk Egg Cancel"] = {
98637,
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
260521,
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
["Patch Up Druid"] = {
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
["The Sanctuary Must Not Fall: Summon Camera"] = {
98677,
},
["Fire Hawk Egg Retrieved"] = {
98680,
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
["Sulfuras Smash"] = {
98713,
458249,
},
["Camera Beam Target"] = {
98704,
},
["Interrupt (PBTable)"] = {
98715,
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
["Summon Trained Fire Hawk"] = {
98757,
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
["Mauled to Death"] = {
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
["Summon Flamewaker Assassin"] = {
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
["Marksman's Aim"] = {
98818,
},
["Alignment Completion"] = {
98820,
},
["Locket C: Fandral Transform"] = {
98821,
},
["Deadly Bow"] = {
98822,
},
["Furnace Phase Update"] = {
98825,
},
["Furnace Assault Credit"] = {
98826,
},
["Fire Crow Form"] = {
98827,
},
["Druid of the Flame Form"] = {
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
["Burning Feet"] = {
98837,
},
["Bind Fire Elemental"] = {
98838,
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
["Web Sling"] = {
98847,
448362,
},
["Summon Descend Locale"] = {
98850,
99095,
99437,
},
["Doppelganger"] = {
98852,
98854,
98865,
98866,
},
["Hate Master's Threat List"] = {
98855,
},
["Creeper"] = {
98858,
},
["Base Visual"] = {
98860,
106814,
},
["Rebel Camp Defender - Failed"] = {
98862,
},
["Brushfire"] = {
98868,
98879,
98884,
428746,
},
["Scorched Ground"] = {
98871,
131096,
212899,
371504,
},
["Summon Spinner"] = {
98872,
},
["Lava Wave"] = {
229313,
229327,
229328,
375492,
375501,
402822,
},
["Summon Lieutenant"] = {
98878,
},
["Foothold Credit, See Invis, and Phase Switch"] = {
98890,
},
["Training Dummy Marker"] = {
98892,
},
["Meteor Rain"] = {
98897,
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
["Daughter of Flame"] = {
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
["Magnetic Charge"] = {
98919,
399712,
},
["Generic Quest Invisibility Detection 19"] = {
98920,
},
["Flag Druid Tree, Stage 2 Tracking Quest"] = {
98922,
100553,
},
["Pick Up Valstann"] = {
98923,
},
["Switch Hands"] = {
98925,
},
["Kill Valstann"] = {
98926,
},
["Invis"] = {
98929,
137106,
137189,
152540,
186932,
248603,
328120,
1236599,
},
["Summon Malfurion Stormrage"] = {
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
["Summon General Taldris Moonfall"] = {
98941,
},
["Cosmetic - Polymorph Impact (visual only - very large)"] = {
98942,
},
["Summon Dragon Disc"] = {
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
["Obsidian Spike Eruption"] = {
98947,
98974,
98984,
98986,
},
["Halegosa Transform"] = {
98948,
},
["Splitting Blow"] = {
99012,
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
["Smoldering Rune"] = {
98971,
},
["Obsidian Devastation"] = {
98973,
98979,
},
["Platform"] = {
98975,
230376,
232537,
},
["Leyara's Sorrow Skybox"] = {
98978,
},
["Invis Pre Visual"] = {
98983,
100153,
},
["Summon Obsidian Monstrosity"] = {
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
["Item - Druid T12 Feral 2P Bonus"] = {
99001,
},
["Wings"] = {
99004,
99005,
292875,
315502,
320816,
320818,
362973,
},
["Heartfire"] = {
99007,
},
["Item - Druid T12 Feral 4P Bonus"] = {
99009,
},
["Smokescreen"] = {
99011,
311743,
312715,
411614,
411623,
441640,
445872,
},
["Item - Druid T12 Restoration 2P Bonus"] = {
99013,
},
["Invoke Sons"] = {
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
["Summon Gwen"] = {
99022,
},
["Summon Broll"] = {
99023,
},
["Summon Thassarian"] = {
99024,
192281,
192282,
192283,
222219,
},
["Tarecgosa's Pulse"] = {
99025,
},
["Summon Keeshan"] = {
99027,
274917,
},
["Summon Cogspin"] = {
99028,
},
["Summon Fargo"] = {
99030,
},
["Start Foothold Completion Event"] = {
99031,
},
["Summon Brower"] = {
99032,
},
["Tarecgosa's Pulse Aura 00"] = {
99033,
},
["Tarecgosa's Pulse Aura 01"] = {
99034,
},
["Burning Treant"] = {
99035,
},
["Tarecgosa's Pulse 01"] = {
99036,
},
["Magnetic Rod Sparkle"] = {
99037,
},
["Flame"] = {
99039,
99042,
99043,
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
472824,
},
["Animate Magma"] = {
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
["Smoldering Devastation"] = {
99048,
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
["Fires of Heaven"] = {
99069,
},
["Item - Paladin T12 Holy 4P Bonus"] = {
99070,
},
["Item - Paladin T12 Protection 2P Bonus"] = {
99074,
},
["Righteous Flames"] = {
273140,
},
["Flaming Aegis"] = {
99090,
},
["Item - Paladin T12 Protection 4P Bonus"] = {
99091,
},
["Item - Paladin T12 Retribution 2P Bonus"] = {
99093,
},
["Cosmetic Javelin"] = {
99106,
},
["Orphan's Green Balloon"] = {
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
["Smoldering Strafe"] = {
99122,
99141,
},
["Burning Ambush"] = {
99127,
},
["Divine Fire"] = {
99131,
99132,
},
["Item - Priest T12 Healer 2P Bonus"] = {
99134,
},
["Item - Priest T12 Healer 4P Bonus"] = {
99135,
},
["Cauterizing Flame"] = {
414575,
414576,
414577,
},
["Strafe Bunny"] = {
99140,
},
["Twisting Twilight"] = {
99142,
},
["Balloon String"] = {
99143,
},
["Item - Priest T12 Shadow 2P Bonus"] = {
99154,
},
["Item - Priest T12 Shadow 4P Bonus"] = {
99157,
},
["Dark Flames"] = {
99158,
},
["Orphan's Yellow Balloon"] = {
99160,
},
["Yellow Balloon Signal to Orphan"] = {
99161,
},
["Summon Horde Balloon"] = {
99162,
},
["Orphan's Horde Balloon"] = {
99163,
},
["Horde Balloon Signal to Orphan"] = {
99164,
},
["Summon Alliance Balloon"] = {
99165,
},
["Orphan's Alliance Balloon"] = {
99166,
},
["Alliance Balloon Signal to Orphan"] = {
99167,
},
["Burning Wounds"] = {
182180,
423376,
},
["Item - Rogue T12 2P Bonus"] = {
99174,
},
["Item - Rogue T12 4P Bonus"] = {
99175,
},
["Convalescence of Winds"] = {
99176,
99177,
99178,
99179,
101854,
},
["Summon Convalescence of Winds"] = {
99183,
99184,
},
["Burnt Tree Visual"] = {
99185,
},
["Future on Fire"] = {
99186,
},
["Fiery Devastation"] = {
99187,
},
["Master of Flames"] = {
99188,
},
["Flametide"] = {
99189,
},
["Item - Shaman T12 Restoration 2P Bonus"] = {
99190,
},
["Item - Shaman T12 Restoration 4P Bonus"] = {
99195,
},
["Presence of Tarecgosa"] = {
99197,
},
["Summon Enabler"] = {
99201,
},
["Taming the Flames"] = {
99202,
},
["100% Threat Reduction"] = {
99203,
282723,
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
["Stormfire"] = {
99212,
},
["Item - Shaman T12 Enhancement 4P Bonus"] = {
99213,
},
["Molten Meteor"] = {
99215,
99274,
99553,
99554,
100055,
100059,
102109,
102110,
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
["Item - Warlock T12 2P Bonus"] = {
99220,
},
["Fiery Imp"] = {
99221,
},
["Item - Warlock T12 4P Bonus"] = {
99229,
},
["Item - Warrior T12 DPS 2P Bonus"] = {
99234,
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
["Druid of the Flames"] = {
99244,
},
["Stealing Credit"] = {
99249,
},
["Blaze of Glory"] = {
146038,
153926,
385528,
459453,
459469,
459472,
459475,
459586,
466040,
466042,
467230,
474193,
1219245,
1248723,
},
["Tormented"] = {
99257,
99489,
212178,
312502,
350123,
356598,
},
["Shards of Torment"] = {
99259,
},
["Vital Flame"] = {
1262659,
},
["Molten Boulder"] = {
99265,
99275,
252731,
252733,
252734,
315978,
315983,
315984,
315985,
332879,
372108,
372110,
384829,
},
["Meteor Crack"] = {
99266,
},
["Volatile Poison"] = {
99280,
},
["Despawn Shark"] = {
99285,
},
["Offer Blessed Rice Cakes"] = {
99290,
},
["Ragefire"] = {
99292,
388107,
390192,
428361,
428362,
428363,
428364,
},
["Meteor Impact Additional Missile"] = {
99293,
},
["Combustible"] = {
99296,
},
["Alliance Sub Door Teleport"] = {
99299,
},
["Horde Sub Door Teleport"] = {
99300,
},
["Pound Rice"] = {
99314,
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
["Fire Worm Cosmetic"] = {
99327,
},
["Time for Slime: Create Slime Mold"] = {
99328,
},
["Pickup Baby Octopus"] = {
99339,
99340,
},
["Cancel Kessel's Elekk"] = {
99341,
},
["Blades of Baloroc"] = {
99342,
},
["Elemental Bonds (Uldum): Summon Controller"] = {
99345,
},
["Inferno Blade"] = {
99350,
},
["Inferno Strike"] = {
162322,
174510,
},
["Decimation Blade"] = {
99352,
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
["Hungry"] = {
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
359958,
360408,
427602,
439599,
1287956,
1307054,
},
["Tantrum"] = {
99362,
103953,
103955,
155221,
155520,
195388,
195392,
195394,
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
["Summon Rise Locale 2"] = {
99366,
},
["Lava Worm Trigger Spell"] = {
99367,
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
["Imprinted"] = {
99389,
99390,
100359,
100360,
},
["Essence of the Blue"] = {
99391,
},
["Twilight Restoration"] = {
329414,
1266580,
},
["Elemental Bonds (Uldum): Summon Thrall"] = {
99415,
},
["Crayfish Catch"] = {
99424,
},
["Crayfish Ride Aura"] = {
99425,
},
["Incendiary Cloud"] = {
99426,
},
["Burnout"] = {
298571,
299085,
1271177,
},
["Fisherman's Hat State"] = {
99434,
},
["Cancel Grimnur's Bait"] = {
99436,
},
["Cancel Crayfish Catch"] = {
99451,
99466,
},
["Blazing Power"] = {
99462,
100532,
100636,
},
["Molting"] = {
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
["4.1 - ZG Event - Abandon Quest 01 [DND]"] = {
99475,
},
["Sleep (Ultra-High Priority)"] = {
99480,
},
["Return Portal"] = {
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
["Pickup Chicken"] = {
99486,
99487,
},
["Nexus Phase Shift"] = {
99488,
},
["Frost Beam"] = {
170520,
191555,
232279,
},
["Beer Delivery"] = {
99491,
},
["Cancel Beer Delivery"] = {
99492,
},
["Cancel Beer Delivery (targeted)"] = {
99493,
},
["Shadow Beam"] = {
173202,
186781,
246540,
320014,
331765,
},
["Sparkle"] = {
99495,
},
["Summon Beam Stalker"] = {
99499,
99501,
220654,
},
["Molten Feather Cosmetic"] = {
99507,
},
["Throw Frog"] = {
332533,
332537,
346389,
},
["[DND] Throw Frog - Credit"] = {
99513,
},
["Grind Corn"] = {
99514,
},
["Countdown"] = {
99515,
99516,
99517,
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
["Pick Perfect Potatoes"] = {
99520,
},
["Select Savory Spices"] = {
99521,
},
["Find Fresh Fish"] = {
99522,
},
["Find Fresh Fowl"] = {
99523,
},
["[DND] Give Frog"] = {
99524,
},
["[DND] Give Decoy Kit"] = {
99525,
},
["Blazing Power Summon"] = {
99528,
},
["Incindiary Cloud Summon"] = {
99529,
},
["Vicious Hide Cloak"] = {
99535,
},
["Vicious Fur Cloak"] = {
99536,
},
["Vicious Embersilk Cape"] = {
99537,
},
["Summon Lava Jet"] = {
99538,
},
["Vicious Sapphire Ring"] = {
99539,
},
["Vicious Amberjewel Band"] = {
99540,
},
["Vicious Ruby Signet"] = {
99541,
},
["Vicious Sapphire Necklace"] = {
99542,
},
["Vicious Amberjewel Pendant"] = {
99543,
},
["Vicious Ruby Choker"] = {
99544,
},
["Blazing Talon Initiate Transform"] = {
99550,
100350,
},
["Summon Lava Jets"] = {
99555,
},
["Meteoric Impact"] = {
99558,
},
["Cosmetic Fire Portal"] = {
99564,
},
["Blazing Power Prevention Aura"] = {
99565,
},
["Molten Eruption"] = {
99572,
99581,
148147,
200509,
207292,
306789,
306898,
306899,
346209,
346210,
374366,
374367,
403101,
403110,
406593,
406594,
432277,
},
["Timeless Orb Creation Effect"] = {
99577,
},
["Flame Seed"] = {
99587,
99588,
424504,
},
["Permission"] = {
99594,
},
["Alysrazor Anim Replacement Set"] = {
99595,
},
["Summon Fire Elementals"] = {
99601,
225168,
225170,
225176,
225177,
},
["Alysrazor Run Loop"] = {
99604,
},
["Phoenix Down"] = {
99620,
99738,
},
["Flintlocke's Woodchucker"] = {
99621,
},
["Flintlocke's Woodchucker (DND)"] = {
99622,
},
["Squirrel Sights"] = {
99624,
},
["Timeless Orb Beam"] = {
99627,
101026,
},
["Thrall's Water Aura"] = {
99628,
},
["Reckless Leap"] = {
99629,
99633,
107526,
130188,
130189,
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
["Elemental Bonds (Vashj'ir): Summon Controller"] = {
99635,
},
["Elemental Bonds (Vashj'ir): Power Bar"] = {
99642,
},
["Timeless Eye Invisibility Detection 15"] = {
99645,
},
["Reactive Flames"] = {
99649,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event A)"] = {
99661,
},
["Teleport to Regrowth from Firelands"] = {
99662,
},
["Hyjal Bear Cub"] = {
101673,
},
["Elemental Bonds (Vashj'ir): Summon Varian (Event A)"] = {
99665,
},
["Elemental Bonds (Vashj'ir): Generic Swim Anim Overrides"] = {
99666,
},
["Tarecgosa Teleport"] = {
99670,
},
["Fire Hawk Exit Blackout"] = {
99672,
},
["Return Teleport to The Furnace"] = {
99673,
},
["Return to the Furnace"] = {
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
["Doomhammer"] = {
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
["Roiling Tides"] = {
99688,
},
["Rescue Aggra"] = {
99689,
},
["Dinner Time"] = {
99693,
99694,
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
["Portal to Coldarra"] = {
99710,
},
["Sessile"] = {
99716,
237939,
},
["Summon Voracious Hatchling"] = {
99723,
100363,
},
["Jump-to"] = {
99724,
99726,
},
["Flame Seeds"] = {
99727,
99728,
},
["Blazing Broodmother Cosmetic"] = {
99734,
},
["Firelands Object Channel"] = {
99750,
},
["Ritual of Flames"] = {
99751,
99759,
},
["Flames of the Firehawk"] = {
99802,
99804,
},
["Blazing Buffet"] = {
99756,
},
["Boss Emote Tarecgosa 04"] = {
99774,
},
["Fiery Vortex"] = {
99793,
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
["Spellflame"] = {
99809,
134234,
},
["Flame Pincers"] = {
99812,
100768,
},
["Destroy Clones"] = {
99815,
99873,
},
["Fiery Tornado"] = {
99817,
},
["Mylune's Call - Summon Creature"] = {
99820,
},
["Limb Rip"] = {
99832,
},
["Throw Crystal Prison Trap"] = {
99836,
},
["Throw Immolation Trap"] = {
99839,
},
["Magma Rupture"] = {
99841,
},
["Blazing Claw"] = {
99843,
99844,
},
["Cosmetic - Chains (Felbeast)"] = {
99858,
},
["Lava Fire Ring"] = {
99870,
},
["Fuse"] = {
99875,
140896,
228795,
228820,
228821,
1264332,
1264335,
},
["Cinderweb Filament"] = {
99879,
},
["Summon Alexstrasza"] = {
99880,
399759,
},
["Summon Nozdormu"] = {
99883,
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
["Get It Off!"] = {
99906,
99909,
},
["Crimson Kiss"] = {
99911,
},
["Caber Toss"] = {
400796,
},
["Blazing Flame"] = {
99918,
},
["Alysrazor Energy Full"] = {
99920,
},
["Blazing Talon Clawshaper Transform"] = {
99923,
},
["Blazing Talon Transform Removal"] = {
99924,
},
["Bobbing for Apples"] = {
99926,
},
["[DND] Dousing Agent - Quest Credit"] = {
99930,
},
["Wings of Flame Cancel Aura"] = {
99932,
},
["Molten Feather Aura Multi-Cancel"] = {
99933,
},
["Jagged Tear"] = {
99936,
99937,
280569,
},
["Caber Impact"] = {
99938,
193347,
203688,
},
["Ground Break"] = {
99944,
},
["Face Rage"] = {
99945,
99947,
99948,
100129,
},
["Shadow Gate"] = {
99946,
},
["Summon Shadow Gate"] = {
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
["Elemental Bonds (Deepholm): Summon Thrall (Event D)"] = {
99983,
},
["Slightly Warm Pincers"] = {
99984,
},
["Spear Target"] = {
99988,
},
["Volatile Burst"] = {
290043,
1215156,
},
["Fiery Blood"] = {
137976,
},
["Cinder Web Prevention"] = {
99995,
},
["Smoldering Aura"] = {
99997,
464532,
},
["Elemental Bonds (Deepholm): Thrall Explosion"] = {
100004,
},
["Elemental Bonds (Deepholm): Thrall Explosion 2"] = {
100006,
},
["Summon Cinderweb Spiderlings"] = {
100009,
},
["Adopt A Puppy"] = {
100018,
},
["Adopt 10 Puppies"] = {
100019,
},
["Perky Bite"] = {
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
["Alysra's Razor"] = {
100029,
100038,
},
["Test Spell"] = {
162734,
164003,
198406,
291861,
292994,
317743,
342465,
},
["Generic Quest Invisibility Detection 22"] = {
100044,
},
["Boss Emote Tarecgosa Death"] = {
100045,
},
["Summon Baneling"] = {
100054,
},
["Frenzied Devotion"] = {
100064,
},
["Molten Barrage"] = {
121182,
150474,
150475,
457503,
457525,
457562,
},
["Left-Side Smack"] = {
100076,
100090,
},
["Right-Side Smack"] = {
100078,
100091,
},
["Head Bonk"] = {
100080,
100089,
},
["Tickle"] = {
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
462804,
},
["Generic Dummy Cast"] = {
100088,
},
["Summon Smouldering Hatchling"] = {
100096,
},
["Molten Egg Trash Call"] = {
100097,
100098,
},
["Alysrazor Cosmetic Egg Xplosion"] = {
100099,
},
["Tormented by Flame"] = {
100102,
},
["Furious Slash"] = {
100130,
187342,
202539,
},
["Fiery Torment"] = {
100797,
100799,
},
["Aggro Demon Creator"] = {
100142,
135995,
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
["Blessing of the Stonemother"] = {
100152,
},
["Blazing Stomp"] = {
205829,
},
["Tarecgosa Whisper 00"] = {
100159,
},
["Burning Torment"] = {
326796,
},
["Wary"] = {
100167,
172662,
172705,
193448,
354061,
},
["Elemental Bonds (Deepholm): Summon Therazane Controller"] = {
100168,
},
["World In Flames"] = {
100171,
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
422495,
},
["Summon Creeping Inferno"] = {
100220,
},
["Creeping Inferno"] = {
100221,
100223,
100237,
},
["Creeping Inferno Master Aura"] = {
100224,
},
["Path of Earth"] = {
100225,
},
["Elemental Bonds (Deepholm): Summon Path of Earth Vehicle"] = {
100226,
},
["Legendary Portal Cosmetic"] = {
100233,
},
["Stand Anim w/ No Variants - low priority"] = {
100241,
},
["Shapeshift"] = {
182519,
},
["Teleport Player to NEXUS LEGENDARY"] = {
100244,
},
["Branch of Nordrassil Boss Cosmetic"] = {
100255,
},
["Fire Torrent"] = {
1265992,
},
["Shell Spin"] = {
100263,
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
["Melt"] = {
155224,
155225,
1235402,
1269376,
},
["Legendary Dummy Cast"] = {
100266,
},
["Teleport to Abyssal Breach"] = {
100268,
},
["Transform (Malfurion)"] = {
100310,
},
["Transform (Hamuul)"] = {
100311,
},
["Legs Submerge"] = {
100312,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Opening)"] = {
100313,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius Controller"] = {
100314,
},
["Magical Mage Hat"] = {
100320,
},
["Fancy Top Hat"] = {
100321,
},
["Pumped Up"] = {
155665,
},
["Molten Fixation"] = {
100324,
},
["Branch of Nordrassil Win Cosmetic"] = {
100326,
},
["Create Caster Legendary Phase 1"] = {
100327,
},
["Sparkle Hands"] = {
100331,
145496,
},
["Igneous Depths Area Credit"] = {
100334,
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
["Festive Song"] = {
100348,
},
["Legs Heal"] = {
100346,
},
["Blessed Defender of Nordrassil Cancel"] = {
100347,
},
["Suppress Immediate Regen"] = {
100364,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion A"] = {
100366,
},
["Bountiful Drink"] = {
100367,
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
["Summon Moonwell"] = {
100393,
100622,
100623,
100638,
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
["[DND] Fireball"] = {
100404,
100405,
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
["Burning Motivation"] = {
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
["Elemental Bonds (Firelands): Summon Controller"] = {
100432,
},
["Elemental Bonds (Firelands): Power Bar"] = {
100439,
},
["Wounded Defender Healed Aura"] = {
100444,
},
["Superheated"] = {
100445,
100566,
100593,
101377,
163776,
357223,
1219411,
},
["Elemental Bonds (Firelands): Air Totem Arrow"] = {
100448,
},
["Sulfuras"] = {
100456,
},
["Disciplinary Action"] = {
100457,
1256562,
1256631,
},
["Aggro Closest"] = {
100462,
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
["Breadth of Frost Summon"] = {
100476,
},
["Transform: Charged Rhyolite Focus"] = {
100477,
},
["Breadth of Frost"] = {
100478,
},
["Thrall's Fire Aura"] = {
100480,
},
["Charged Rhyolite Focus"] = {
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
["Elemental Bonds (Firelands): Summon Thrall (Flesh)"] = {
100492,
},
["Nature's Splendor"] = {
392288,
},
["Transform: Charged Emberstone Focus"] = {
100496,
},
["Transform: Charged Pyreshell Focus"] = {
100497,
},
["Transform: Charged Chitinous Focus"] = {
100498,
},
["Charged Emberstone Focus"] = {
100499,
},
["Charged Pyreshell Focus"] = {
100500,
},
["Charged Chitinous Focus"] = {
100501,
},
["Summon Eerie Spider"] = {
100504,
100624,
100760,
100788,
},
["Teleport to Firelands"] = {
100508,
},
["Teleport to Uldum"] = {
100509,
},
["Spider Invisibility 1"] = {
100512,
},
["Create Emberstone Fragment"] = {
100518,
},
["Create Pyreshell Fragment"] = {
100519,
},
["Create Chitinous Fragment"] = {
100520,
},
["Teleport to Hyjal"] = {
100523,
243908,
},
["Searing Strikes"] = {
100525,
},
["Blistering Wound"] = {
100526,
},
["Furious"] = {
100527,
103846,
288015,
358265,
1266326,
},
["Fencing the Goods Credit"] = {
100529,
},
["Summon Druid of the Talon"] = {
100530,
},
["Summon Skylord Omnuron"] = {
100533,
},
["Summon Thisalee Crow"] = {
100534,
158095,
158098,
158218,
},
["Elemental Bonds (Uldum): Summon Aggra's Whirling Vortex"] = {
100539,
},
["Summon Saynna Stormrunner"] = {
100540,
},
["Summon Wardens"] = {
100545,
},
["Forcecast Summon Wardens"] = {
100547,
},
["Elemental Bonds (Firelands): Summon Aggra"] = {
100560,
},
["Remove Smouldering Roots"] = {
100561,
},
["Fandral Transform"] = {
100565,
},
["Feline Familar's Broom"] = {
100568,
368797,
},
["Bilious Brew Breath"] = {
100569,
193581,
},
["Alysrazor Start Spell"] = {
100570,
},
["Summon Elderlimb"] = {
100571,
},
["Summon Ancient Hyjal Protector"] = {
100572,
100573,
100574,
},
["Forlorn Spire Camera Blackout"] = {
100575,
},
["Shop Around Credit"] = {
100578,
},
["Cosmetic Earthquake"] = {
100582,
},
["Elemental Bonds (Firelands): Thrall Fire Explosion"] = {
100584,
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
["Drink Protection Potion"] = {
100597,
},
["Cripple State"] = {
100600,
},
["Summon Ricket"] = {
100601,
297553,
},
["Summon Ricket's Rocket"] = {
100602,
},
["Empower Sulfuras"] = {
100605,
},
["Empower Sulfuras Visual Missile"] = {
100606,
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
["Summon Balloon Child"] = {
100625,
100670,
},
["Summon Tenaron Stormgrip"] = {
100629,
},
["Spider Trail State"] = {
100632,
},
["Entrapping Roots Summon"] = {
100644,
},
["Enrapping Roots"] = {
100645,
},
["Entrapping Roots"] = {
100647,
},
["Lava Line"] = {
100650,
},
["Feeding Frenzy"] = {
100655,
100656,
117891,
117892,
140608,
151934,
151935,
162418,
162424,
166627,
196501,
196524,
220733,
220735,
240836,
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
458920,
467137,
},
["Seed Burst"] = {
1263876,
},
["Phase Shift: Leyara Confrontation Completion"] = {
100661,
},
["Leyara Confrontation Completion See Invis 28"] = {
100662,
},
["Call the Flock: Call Visual"] = {
100665,
},
["Summon Unleashed Void"] = {
100668,
100789,
101379,
},
["Void Explosion"] = {
100669,
100790,
101380,
268686,
411352,
442605,
443143,
457031,
1245588,
1252375,
1258979,
1306968,
},
["Anson's Ritual"] = {
100671,
},
["Dreadflame"] = {
100673,
100679,
},
["Haunted Box Turnin"] = {
100674,
},
["See QZS 8"] = {
100676,
},
["Gargoyle Form"] = {
100677,
},
["Calling of the Highborne"] = {
100686,
100862,
100867,
102581,
},
["Whelpling Form"] = {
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
["Parasitic Injection"] = {
166891,
},
["Summon Cinderweb Broodlings"] = {
100701,
},
["Elemental Bonds (Uldum): Thrall Lightning Explosion"] = {
100705,
},
["Fire Hawk Smoke Cosmetic"] = {
100712,
},
["Deluge"] = {
136881,
137087,
200076,
378413,
},
["Magma Conduit"] = {
100728,
},
["Aura of Indomitability"] = {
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
["Blighted Arrows"] = {
101401,
101547,
101549,
101552,
101581,
},
["Deluge Aura Cancel"] = {
100771,
},
["Magma Geyser"] = {
100820,
},
["Release The Hounds!"] = {
100778,
},
["Tiger Palm"] = {
100780,
110650,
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
["Blackout Kick"] = {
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
["Whisper Timer Aura"] = {
100786,
},
["Edgar's Ritual"] = {
100792,
},
["Elemental Bonds (Vow): Summon Controller"] = {
100807,
},
["Impetuous Strike"] = {
100821,
},
["The Vow"] = {
100825,
},
["Endure"] = {
100843,
},
["Stoic"] = {
100844,
},
["Opportune Strike"] = {
100849,
},
["Summon Stunt Double"] = {
100859,
},
["Elemental Bonds (Firelands): Summon Totem Effect"] = {
100860,
},
["Kalecgos Roar"] = {
100863,
},
["Binding Strike"] = {
100864,
},
["Cosmetic Strike"] = {
100870,
100871,
},
["Whisper Timer Aura II"] = {
100874,
},
["Alignment Completion Aura"] = {
100886,
},
["Summon Ghoul N"] = {
100894,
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
["Sanath's Lightning"] = {
100922,
},
["Summon Ghoul SE"] = {
100923,
},
["Summon Ghoul SW"] = {
100924,
},
["Unleashed Fury"] = {
190642,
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
["Crate Grip"] = {
100949,
100950,
},
["Malfurion Transform Aura"] = {
100953,
},
["Malfurion Transform Cosmetic"] = {
100954,
},
["Improved Lightning Shield"] = {
100956,
},
["Crate Grip (Signal to Target)"] = {
100958,
},
["Keg Pony"] = {
100960,
},
["[DND] Landing Result! - Kill Credit"] = {
100962,
},
["Creature Chomp"] = {
100963,
},
["Acorn"] = {
100964,
388485,
},
["Nut-Crack"] = {
100972,
},
["Nut-Crack Aura"] = {
100973,
},
["Unleashed Flame"] = {
101313,
101314,
101324,
134621,
137991,
139111,
139112,
139140,
190785,
190786,
},
["Summon Fountain"] = {
100988,
},
["Clear Wild Barrage"] = {
101003,
},
["[DND] Target Indicator - Quick Shot"] = {
101010,
},
["Quick Shot Bonus!"] = {
101012,
},
["Fiery Transformation"] = {
101014,
101064,
101065,
},
["Legendary Portal Opening"] = {
101029,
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
["Orb Staff Fusion"] = {
101053,
},
["Interacting"] = {
101054,
180999,
189245,
293048,
385007,
403481,
1286677,
},
["See Staff"] = {
101055,
},
["Generic Quest Invisibility 27 (Vehicle)"] = {
101058,
},
["Flamefury"] = {
101070,
},
["Meteoric Flames"] = {
101071,
101072,
},
["Summon Mysterious Stranger"] = {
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
["Summon All the Bad Guys"] = {
101079,
},
["Summon Leyara"] = {
101081,
},
["Force Player to Summon All the Bad Guys"] = {
101086,
},
["Immobilizing Shadows"] = {
101087,
101116,
},
["Emote State - Dance"] = {
101090,
1224581,
1224641,
1224662,
1224668,
1224670,
1224671,
1224881,
1224915,
1231908,
1233023,
1233951,
},
["Disabled Firelands Teleport"] = {
101094,
},
["Tarecgosa Legendary Aura"] = {
101105,
},
["Dogged Determination"] = {
101111,
},
["Cinderslither Aura"] = {
101112,
},
["Jittery"] = {
101114,
},
["Ashtongue Belch"] = {
101117,
},
["Ragnaros KC"] = {
101118,
},
["Magmaspray Belch"] = {
101121,
},
["Fire Druid: Abandon"] = {
101122,
},
["Heart of Ragnaros"] = {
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
["Whisper Timer Aura FINAL"] = {
101154,
},
["Veil of Splashing Waters"] = {
101156,
},
["Cosmetic - Closed State"] = {
101160,
},
["Flaming Rune Weapon"] = {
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
["Leyara's Locket"] = {
101185,
101186,
},
["Istaria Aura"] = {
101187,
},
["Force Player to Cue Aggra's Line"] = {
101190,
},
["Seething Rage"] = {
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
391004,
444706,
},
["Reset Portal"] = {
101211,
},
["Stun + Hate"] = {
101224,
},
["Deth Metal"] = {
101227,
101261,
},
["Force Player to Drop Phase"] = {
101232,
108995,
},
["Molten Will"] = {
101255,
},
["Force Player to Start Cutscene"] = {
101256,
108996,
},
["Dwindle"] = {
101259,
},
["To the Staging Area!"] = {
101260,
103582,
},
["Welcome to the Faire!"] = {
101263,
},
["The Sanctuary Must Not Fall: Fail Quest"] = {
101264,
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
["See Alysra - Before She's Killed"] = {
101311,
},
["Dual Wield (Active)"] = {
101315,
},
["Bouncing Charge"] = {
101319,
},
["Chaotic Growth"] = {
171002,
171006,
},
["Frost Blades"] = {
101338,
101339,
},
["Suffocating Prey"] = {
101340,
},
["Spirit's Vengeance Pet Saver"] = {
101349,
},
["Cooling Down"] = {
101357,
101512,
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
250307,
251520,
266317,
267099,
268254,
273167,
275710,
305258,
431130,
1248019,
},
["Battle Pet Control Frames"] = {
101373,
},
["Strangled"] = {
101385,
},
["Pyroclastic Charge"] = {
101395,
},
["Signal to Despawn Balloon"] = {
101402,
},
["Burning Frenzy"] = {
101405,
},
["Saurfang's Revenge"] = {
101406,
101407,
},
["Molten Feather Bar"] = {
101410,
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
["[DND] Voodoo Zombie - XX - Death Proc"] = {
101428,
101429,
},
["Drop Target"] = {
101438,
427732,
},
["Flames of Ascendency"] = {
101482,
},
["Web Master"] = {
101489,
},
["Battle Pet Unlock Engine"] = {
101490,
},
["Toxic Presence"] = {
101491,
},
["Summon Alysrazor"] = {
101494,
},
["Summon Splashing Waters Visual"] = {
101495,
},
["Aura of Deth'spair"] = {
101497,
},
["Cosmetic - Splashing Waters"] = {
101499,
},
["[DND] Apple Bob - Create Apples"] = {
101507,
},
["The Codex of Xerrath"] = {
101508,
},
["Magnetic Fireball"] = {
101518,
},
["Closing the Portal"] = {
101526,
419128,
},
["Wisp Shield"] = {
101529,
},
["Disable Stalker Search"] = {
101540,
},
["Flying Serpent Kick"] = {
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
397156,
397163,
397678,
397679,
397681,
397682,
397684,
397685,
},
["Spinning Crane Kick"] = {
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
["Dark Succor"] = {
101568,
178819,
222863,
},
["Knockback with Knockdown"] = {
101569,
106061,
},
["Bounce"] = {
101571,
141140,
141141,
230672,
255463,
271614,
271629,
275458,
308118,
367666,
368648,
432581,
432582,
432600,
1218610,
1257924,
1258409,
1269907,
1269913,
1269947,
1297849,
1299854,
1299855,
},
["Enjoying A Cold One"] = {
392894,
},
["Prophet of the Flame Transform 01"] = {
101583,
},
["Baleroc Transform"] = {
101584,
},
["Flare Up"] = {
203282,
},
["Rewind Time"] = {
101590,
404070,
415562,
},
["Temporal Snapshot"] = {
101593,
},
["Baine's Totem"] = {
101594,
},
["Throw Totem"] = {
101601,
101602,
101603,
101613,
101614,
101615,
107837,
160853,
},
["Whack!"] = {
101604,
102022,
},
["Prophet of the Flame Transform 02"] = {
101605,
},
["Magmaw Invis"] = {
101608,
},
["Whack-a-Gnoll!"] = {
110230,
},
["Legendary Quest Aura"] = {
101617,
},
["Baine Visuals"] = {
101624,
254729,
},
["Metal Cleaver"] = {
101630,
},
["Spirit Claw"] = {
101631,
136675,
},
["Explode Small"] = {
101640,
},
["Transcendence"] = {
282016,
282017,
282018,
282023,
282042,
282044,
287563,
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
["Calling the Caravan"] = {
101668,
132286,
},
["Worry"] = {
101678,
},
["Wrong Whack"] = {
101679,
},
["Uncertain Strike"] = {
101680,
122009,
},
["Summon Twister"] = {
101681,
128464,
132670,
},
["Casting Doubt"] = {
101682,
},
["Figments of Longing"] = {
101686,
},
["Throw Huge Rock"] = {
101688,
},
["Throw Enormous Rock"] = {
101689,
},
["Losing Patience"] = {
101691,
},
["Ring Toss"] = {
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
102431,
109765,
181457,
181458,
181467,
200889,
200892,
226340,
},
["Ground Slam Cosmetic"] = {
101806,
},
["Ring Toss Gossip"] = {
101808,
},
["Spend Token"] = {
101814,
},
["LAVA!"] = {
101818,
},
["Debuff All Resist"] = {
101822,
},
["Whack! Root"] = {
101829,
},
["Aspect Phase Spell"] = {
101830,
},
["Pickup Plump Frog"] = {
101832,
101833,
},
["Molten Axe"] = {
101834,
},
["[DND] Whack-a-Gnoll Kill Credit"] = {
101835,
},
["Dragon Breath"] = {
101837,
190752,
191773,
},
["In Shadow"] = {
101841,
},
["Moonlit"] = {
101842,
101946,
},
["Portal Kill"] = {
101856,
},
["Portal Kill Effect"] = {
101857,
},
["Remove Baby's Old Shoes"] = {
101858,
},
["Shrink Heart"] = {
101873,
},
["Crack Shot!"] = {
101871,
254048,
267022,
},
["Leyara's Final Song"] = {
101875,
101876,
},
["Shoot Miss"] = {
101877,
},
["Anachronos Vision Music"] = {
101884,
},
["Abominable Crush"] = {
101885,
101886,
},
["Tarecgosa Intro Music"] = {
101887,
},
["Face Kick"] = {
101888,
158665,
199645,
},
["Fire Hawk Bombing Run Song"] = {
101890,
},
["Wail of the Dead"] = {
101891,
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
["Snow Crash"] = {
219493,
219497,
219520,
},
["Summon Strange Snowman"] = {
101909,
},
["Throw Strange Snowman"] = {
101910,
},
["Summon Winter Veil Tree"] = {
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
["Geist Toss"] = {
101919,
},
["Music 02 Aura"] = {
101930,
},
["Throw Winter Veil Tree"] = {
101938,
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
["Distortion Bomb"] = {
101983,
102516,
102652,
},
["Horde Balloon"] = {
260462,
},
["Gossip Create Rifle"] = {
101990,
101991,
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
["Summon Darkmoon Banner"] = {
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
["Scorched"] = {
102056,
269943,
318090,
417518,
1262045,
1291384,
1301410,
},
["Dummy 5.0 Talent"] = {
102052,
},
["Frozen Servitor Spawn Missle"] = {
102059,
},
["Ground Slam Primer"] = {
102117,
},
["Cancel Magic Wings"] = {
102120,
},
["Icy Tomb"] = {
103248,
103252,
},
["Break Armor"] = {
102132,
},
["Whack-a-Gnoll - Gnoll Spawn"] = {
102136,
},
["Whack-a-Gnoll - Player - action bar removed"] = {
102137,
},
["Sear Flesh"] = {
126301,
},
["Smelt Ghost Iron"] = {
102165,
},
["Smelt Trillium"] = {
102167,
},
["Zen Master Miner"] = {
102168,
},
["Tonk!"] = {
102178,
},
["Eyes of the Goddess"] = {
102248,
102608,
},
["Frozen Servitor Spawn Aura"] = {
102185,
},
["Summon Frozen Servitor"] = {
102187,
},
["Mallet Gossip"] = {
102188,
102189,
},
["Summon Darkmoon Tonk"] = {
102190,
},
["Gossip for Tonk Controller"] = {
102191,
102192,
},
["Phase Shift: Training Master Completion"] = {
102195,
},
["Icy Boulder"] = {
102480,
105432,
107848,
},
["Arcane Circle"] = {
102206,
},
["Summon Living Air"] = {
102207,
},
["Choking Perfume"] = {
102208,
},
["Summon Blood"] = {
102213,
102214,
102215,
102217,
},
["Zen Master Skinner"] = {
102220,
},
["Searching"] = {
102222,
102223,
102225,
179341,
179343,
179787,
208755,
208765,
215011,
259487,
263249,
285910,
289700,
301946,
309513,
324243,
326881,
327700,
343348,
349924,
383419,
398208,
442126,
1213822,
1225738,
1242632,
1268691,
1290260,
1290360,
},
["Death Stun"] = {
102229,
},
["Aggro"] = {
102230,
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
["Piercing Thorns"] = {
415063,
},
["Sweet Lullaby"] = {
102240,
102245,
102247,
},
["Tears of Elune"] = {
102249,
},
["Grow Visual"] = {
102253,
102255,
},
["CPR: Power Bar"] = {
102261,
},
["Compress"] = {
102268,
},
["[DND] Player exits Tonk"] = {
102270,
},
["Electric Shock"] = {
102274,
425512,
},
["Tentacle Visual"] = {
102279,
},
["Displacer Beast"] = {
137452,
},
["Enchanted Reflection"] = {
102284,
102288,
102291,
102293,
102294,
},
["Dark Haze"] = {
102287,
362400,
},
["HMC Dummy Effect Vehicle 1"] = {
102290,
},
["Dancing"] = {
102295,
147696,
243089,
305757,
307537,
357452,
454570,
},
["Spawn Throwing Tentacle"] = {
102296,
},
["Dummy Facing Spell"] = {
102298,
},
["Growing"] = {
102299,
128174,
132726,
153937,
295437,
295645,
307265,
341755,
352546,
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
["Puppet Cross"] = {
102310,
},
["Puppet String"] = {
102312,
102315,
102318,
102319,
102333,
102345,
},
["Air"] = {
102313,
102314,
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
["Servant of the Queen"] = {
102334,
207357,
207654,
223039,
},
["Earthen Ring Exit"] = {
102336,
},
["Marked!"] = {
102341,
},
["Mass Entanglement"] = {
424496,
},
["Spawn Tentacle Trigger"] = {
102360,
},
["Create Crunchy Frog"] = {
102363,
},
["Blessing of the Bronze Dragonflight"] = {
247100,
},
["Mist-Touched Leather"] = {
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
["Orchard Fire"] = {
102372,
},
["Temporal Blast"] = {
436345,
},
["Fruit Bowl"] = {
102386,
102426,
134299,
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
["Place Keg"] = {
102404,
},
["Perfume Bottle"] = {
102408,
},
["Gold Bowl"] = {
102415,
},
["Read Scroll of the Summer Flame"] = {
102419,
},
["Read Scroll of the Autumn Breeze"] = {
102423,
},
["Read Scroll of the Spring Shower"] = {
102424,
},
["Read Scroll of the Silver Mist"] = {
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
["Save Nectarbreeze Farmer"] = {
102451,
},
["Hammer of Reckoning"] = {
102453,
102454,
},
["Portal Status: Active"] = {
102456,
},
["Portal Status: Shutting Down"] = {
102457,
},
["Summon Hozu Chief"] = {
102459,
},
["Summon Hozu Chief Assistant 1"] = {
102461,
},
["Summon Hozu Chief Assistant 2"] = {
102462,
},
["Blades of Ice"] = {
102467,
102476,
},
["The Art of War Initialize"] = {
102477,
},
["Orchard Survivor Guardian"] = {
102481,
},
["Summon Hozu Chief: Controller"] = {
102487,
},
["Tyrande Achievement Tracker"] = {
102491,
},
["Orchard Survivor Turn-in"] = {
102492,
},
["Summon Spenny"] = {
102496,
},
["Summon Garrosh"] = {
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
["Blessing of the Red Flame"] = {
102508,
},
["Blessing of the Blue Flame"] = {
102509,
},
["Blessing of the Purple Flame"] = {
102510,
},
["Create Tabard of Conquest"] = {
102512,
102513,
},
["Fire Crash Phase Shift"] = {
102515,
},
["Summon Mishka"] = {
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
["Hourglass Suppression"] = {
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
},
["Incarnation: Avatar of Ashamane"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Root Thrall"] = {
102550,
},
["Grab Orange"] = {
102553,
},
["Holding Orange"] = {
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
["Incarnation: Guardian of Ursoc"] = {
102558,
394786,
},
["Incarnation: Chosen of Elune"] = {
102560,
184747,
390414,
},
["Teleport to Entrance"] = {
225796,
232295,
246190,
},
["Nazgrim Grant Vision 01"] = {
102566,
},
["One-Inch Punch"] = {
102568,
113833,
},
["Infinite Breath"] = {
216134,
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
["Teleport to Ruby Dragonshrine"] = {
247886,
},
["Fiery Explosion Periodic Aura"] = {
102584,
},
["Ban Taunts A Mogu"] = {
102587,
},
["Hand of Frost"] = {
288414,
288676,
1262935,
1262981,
1263249,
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
["Blessing of Huo"] = {
102630,
},
["Summon Undead Ship 01"] = {
102631,
},
["Summon Spirit of Fire"] = {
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
["Summon Fizztrap"] = {
102656,
},
["Arrow of Time"] = {
102659,
},
["Rosary of Light"] = {
102660,
},
["Foul Gift"] = {
102662,
},
["Varo'then's Brooch"] = {
102664,
},
["Veil of Lies"] = {
102667,
},
["Sands of the Hourglass"] = {
102668,
386475,
},
["Stop Training"] = {
102669,
106795,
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
["Windwool Bandage"] = {
102697,
},
["Heavy Windwool Bandage"] = {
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
["Bound!"] = {
102723,
1288065,
},
["Unbind"] = {
102724,
},
["Mark of Silence"] = {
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
["Curse of the Coy"] = {
102737,
},
["Despawn Zeppelins"] = {
102739,
},
["Strength of Courage"] = {
102740,
},
["Agility of the Tiger"] = {
102747,
},
["Spirit of Wisdom"] = {
102746,
},
["Intellect of the Sage"] = {
102748,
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
["Taunted"] = {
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
["Recover Stolen Treats"] = {
102781,
},
["Crack Shot! - State Visual"] = {
102789,
},
["Over the Deep Blue Initialize"] = {
102798,
},
["Summon Zeppelin"] = {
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
["Summon Zeppelin Jade Forest"] = {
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
["Summon Alliance Ship"] = {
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
["Squeeze Lifeless"] = {
102861,
},
["Update Zone Auras + Boss Whisper"] = {
102863,
},
["To the Faire!"] = {
102864,
},
["Throw Orange"] = {
102865,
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
["Summon Boiling Cauldron"] = {
102879,
},
["Boiling Cauldron Threat"] = {
102880,
},
["Cauldron Rope"] = {
102881,
},
["Carefully Collecting"] = {
102883,
},
["Boss Emote - Officer 01"] = {
102884,
},
["Collect Blushleaf Extract"] = {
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
["Fire Breathing"] = {
102910,
102911,
},
["Shroud of Luminosity"] = {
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
["Portal to the Twisting Nether"] = {
102920,
},
["Fel Speed"] = {
102922,
},
["Heavy Junkbox"] = {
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
["Curse of the Frog"] = {
102938,
109314,
},
["Curse of the Skunk"] = {
102939,
},
["Curse of the Turtle"] = {
102940,
},
["Curse of the Crane"] = {
102941,
},
["Curse of the Crocodile"] = {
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
["Summon Kiryn"] = {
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
["Seeking Shadows"] = {
102983,
},
["Rivett Rescue Script"] = {
102986,
},
["Flag Rivett Tracking Quest"] = {
102987,
},
["Summon Rivett"] = {
102988,
105978,
106232,
113016,
125820,
131002,
},
["Rivett's Jump"] = {
102991,
},
["The Rumpus: Summon Brute"] = {
102993,
},
["Shadow Walk"] = {
102994,
103020,
158783,
158785,
158786,
193595,
355675,
},
["Throw Rice"] = {
102998,
},
["Clear Rivett Tracking Quest"] = {
102999,
},
["Staggering Blow"] = {
103000,
166779,
396019,
1259631,
},
["Shadowcloak"] = {
103004,
105915,
110231,
},
["Gorrok Rescue Script"] = {
103007,
},
["Flag Gorrok Tracking Quest"] = {
103014,
},
["Summon Gorrok"] = {
103015,
105980,
131003,
},
["Shadow Ambusher"] = {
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
["Summon Shokia"] = {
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
["Rock Jump C"] = {
103077,
},
["Forcecast Rock Jump C"] = {
103078,
},
["Absorb"] = {
103079,
137174,
140564,
180086,
180088,
180089,
211453,
300683,
444458,
458173,
},
["Left Bag Aura"] = {
103080,
},
["Right Bag Aura"] = {
103082,
},
["Electricity Aura"] = {
103105,
},
["Boss Emote - Unstable Solinoid"] = {
103106,
},
["Summon Solinoid Cluster"] = {
103107,
},
["Free the Jinyu"] = {
103115,
},
["The Great Banquet: Summon Wu's Mug"] = {
103120,
},
["The Great Banquet: Despawn Wu's Mug"] = {
103121,
},
["Catch the Water Spirit"] = {
103124,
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
["Teleport to Playful Spirit Location 1"] = {
103152,
},
["Blushleaf Residue"] = {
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
["Summon Spirit of Water"] = {
103163,
103538,
104017,
105891,
108983,
},
["Tipsy"] = {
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
["Helper's Reindeer"] = {
103170,
},
["Earth's Vengeance"] = {
103173,
103174,
103176,
103177,
103178,
},
["Seeping Shadows"] = {
103175,
103182,
205015,
},
["Black Blood of the Earth"] = {
103180,
103851,
},
["Save Cub"] = {
103181,
},
["An Windfur Companion (Summon)"] = {
103206,
},
["Proximity Risk"] = {
103220,
},
["De-Jadefication"] = {
103224,
},
["Catapult Activation"] = {
103231,
122204,
},
["Summon Fallen Soldier"] = {
103233,
},
["The Debriefing 02: Summon Sully Vehicle"] = {
103237,
},
["The Debriefing 02: Teleport In"] = {
103239,
},
["Alliance Ship"] = {
103240,
},
["Total Obedience"] = {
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
["Assemble Raccoon Cage"] = {
103253,
},
["Thundering Jade"] = {
103254,
},
["Pickup Orc"] = {
103259,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
177502,
232929,
334265,
},
["Sully's Report"] = {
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
["Hour of Twilight"] = {
106370,
},
["Generic Quest Invisibility Detection 20"] = {
103339,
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
["Replace Darkmoon Adventurer's Guide"] = {
103413,
},
["Shadow Ambusher Stealth Buff"] = {
103420,
},
["Heroic Defender"] = {
103421,
},
["Rell's Report"] = {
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
["Summon Intact Supply Crate"] = {
103446,
},
["Player Summon Supply Crate"] = {
103447,
},
["Generic Quest Invisibility Detection 21"] = {
103458,
},
["Jadefication"] = {
103475,
104147,
104563,
134216,
},
["Examine Jade Statue"] = {
103487,
},
["Resonating Crystal"] = {
103494,
103640,
},
["Void of the Unmaking"] = {
103571,
103627,
103946,
105336,
109187,
110780,
},
["Void Diffusion"] = {
245584,
254616,
},
["Target Selection"] = {
103528,
},
["Shadowcloak Aggro Check, Stealth"] = {
103530,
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
["Danger"] = {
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
["Safe"] = {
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
["Cleanse Spirit Trigger"] = {
103551,
},
["Summon Admiral Taylor"] = {
103552,
},
["Cleanse Spirit Target"] = {
103553,
},
["Interrupt Jade Flay"] = {
103560,
},
["Lesser Blade Barrier"] = {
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
["Yu's Report"] = {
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
["Frozen Servitor Spawn Missle 2"] = {
103589,
},
["Frozen Servitor Spawn Missle 3"] = {
103590,
},
["Summon Bold Karasshi"] = {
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
["Closed!"] = {
103602,
},
["Charm Taylor"] = {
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
["Amber's Report"] = {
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
["Deep Corruption"] = {
107975,
107976,
107977,
217942,
1256276,
1256278,
},
["The Debriefing 04: Summon Hozen Guard, Idle"] = {
103629,
},
["Summon Trained Riding Rhino"] = {
103633,
},
["Fusing Vapors"] = {
103635,
103968,
108233,
108235,
},
["Summon Resonating Crystal"] = {
103639,
},
["Goo Splash"] = {
103644,
151052,
151079,
152423,
152693,
152694,
250684,
},
["Purifying Blast"] = {
295337,
295352,
295354,
295357,
295358,
295364,
295366,
299345,
299347,
323072,
334053,
},
["Dream Smoke"] = {
103652,
},
["Purified"] = {
103654,
117235,
122840,
142654,
143523,
144452,
146022,
229279,
},
["Summon Lotus Completion Controller"] = {
103659,
},
["[DND] Release Spirit"] = {
103672,
},
["Knockback Self 50 Vertical"] = {
103673,
},
["Wave of Virtue"] = {
103676,
103677,
103678,
103680,
103681,
},
["Wave of Virtue Grow"] = {
103683,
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
["Masterful Strike"] = {
103695,
},
["Twin Strike"] = {
103696,
271455,
},
["Jade Witch Summon"] = {
103701,
},
["The Debriefing 01: Summon Leader"] = {
103702,
},
["The Debriefing 01: Force Summon Leader"] = {
103703,
},
["Blood of Go'rath"] = {
103704,
103932,
109365,
},
["[DND] Soul Visual TEMP"] = {
103708,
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
["Kick Vacant Destroyer"] = {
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
["Corrupting Twilight"] = {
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
["Twilight"] = {
103774,
},
["Wave of Twilight"] = {
103778,
103780,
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
["The Debriefing 04: Spacer Aura 03"] = {
103814,
},
["The Debriefing 04: Spacer Aura 04"] = {
103815,
},
["The Debriefing 04: Spacer Aura 05"] = {
103816,
},
["The Debriefing 04: Force Switch to Seat 1"] = {
103820,
},
["Earthen Vortex"] = {
103821,
104512,
109615,
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["Double Time"] = {
103827,
350517,
358974,
},
["Warbringer"] = {
103828,
213427,
237744,
340718,
356353,
356356,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 5"] = {
103839,
},
["Shooting Sully"] = {
103841,
},
["The Debriefing 04: Sully's Unit Frame"] = {
103843,
},
["The Jade Witch update"] = {
103845,
},
["Greater Mysterious Essence"] = {
103847,
},
["Lesser Mysterious Essence"] = {
103848,
},
["The Debriefing 04: Summon 30 Second Timer"] = {
103849,
},
["The Debriefing 04: Force Hozen Guard Check"] = {
103852,
},
["The Debriefing 04: Summon Hozen Guard, Wander"] = {
103854,
},
["Jade Toss"] = {
103855,
},
["The Debriefing 04: Summon Hozen Guard, Patrol"] = {
103856,
},
["The Debriefing 04: Hozen Guard Check Backup"] = {
103858,
},
["Nova of Jade"] = {
103859,
},
["The Debriefing 04: Spacer Aura 06"] = {
103865,
},
["The Debriefing 04: Summon Barrel"] = {
103867,
},
["The Debriefing 04: Summon 35 Second Timer"] = {
103871,
},
["Summon Zin'Jun"] = {
103883,
},
["Empower Staff of Pei-Zhi"] = {
103884,
},
["Staff of Pei-Zhi"] = {
103885,
},
["Rest in Peace"] = {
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
["The Debriefing 04: Summon Hellscream's Vanguard"] = {
103906,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 6"] = {
103907,
},
["Summon Jade Witch Cat"] = {
103910,
},
["Ping Zin'Jun 05"] = {
103912,
},
["Fight Me!"] = {
103920,
400385,
426561,
},
["Kill Icy Tomb"] = {
103921,
},
["Fight Duration"] = {
103925,
},
["Celebration Duration"] = {
103929,
},
["Celebration Drinking!"] = {
103930,
},
["Celebrate!"] = {
103931,
444674,
444676,
},
["Healing Waters"] = {
103956,
178661,
},
["Felblade"] = {
203557,
204497,
213241,
232893,
233710,
236167,
290286,
290287,
472802,
1225127,
},
["Bestow Blood"] = {
103969,
},
["Interrupt Ritual Completion"] = {
103975,
},
["Cranial Cooktop"] = {
103997,
},
["[DND] Spirit Catcher Visual"] = {
103979,
},
["Stance of the Fierce Tiger"] = {
103985,
},
["Ox Cart Guardian Aura"] = {
103986,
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
["Light Scope"] = {
104005,
},
["Push"] = {
104008,
359132,
362166,
1309457,
},
["Break Gong Credit"] = {
104012,
},
["Emote Stun"] = {
104015,
},
["Valid Target"] = {
104016,
198294,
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
["Unleashed Staff of Pei-Zhi"] = {
104105,
},
["The Debriefing 03: Summon Socks"] = {
104114,
},
["Release Fire Spirit"] = {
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
["[DND] Trigger Ritual Bolt"] = {
104183,
},
["Inebriating Bite"] = {
104195,
},
["REMOVE Quest Invis 3 (Targeted)"] = {
104196,
},
["Demon Rush"] = {
104205,
},
["Unit Frame Test"] = {
104212,
},
["Providing a Toxin Sample"] = {
104215,
},
["Kiryn's Hozu Poison"] = {
104236,
},
["Golden Carp Consomme"] = {
104237,
},
["[DND] Shan Escape"] = {
104241,
},
["Fish Cake"] = {
104297,
},
["Call Dreadstalkers"] = {
474397,
474398,
474399,
},
["Wild Imp"] = {
215817,
215818,
215819,
1250204,
},
["Eject All Your Passengers"] = {
104321,
104325,
104327,
104328,
104329,
104331,
},
["Psychic Drain"] = {
104323,
207412,
},
["+9 All Stats"] = {
104335,
},
["Riko's Report"] = {
104342,
104344,
},
["Kiryn's Report"] = {
104343,
},
["Shokia's Report"] = {
104345,
104474,
104475,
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
207456,
207506,
207574,
207575,
209635,
267258,
267453,
283563,
332712,
339160,
345064,
1250260,
1250261,
1253883,
1286171,
1286186,
1286421,
1286426,
1290930,
1290932,
},
["Scouting Report 02: Summon Kiryn Vehicle"] = {
104365,
},
["Summon Chalky"] = {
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
["Aura of Immolation"] = {
357290,
357291,
},
["Zen Master Cook"] = {
104382,
125322,
},
["Uplifting Draft"] = {
104396,
109064,
},
["Scouting Report 03: Summon Riko Vehicle"] = {
104399,
},
["Wall of Shadow"] = {
104400,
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
["Scouting Report 03: Summon Master"] = {
104415,
},
["Scouting Report 03: Despawn Summons"] = {
104418,
},
["Sobering Splash"] = {
104422,
},
["Windsong"] = {
125373,
126014,
},
["Elemental Force (DND)"] = {
104428,
},
["Elemental Force"] = {
154457,
},
["Acid Rain INVOLUNTARY Ejection Spell"] = {
104431,
},
["Dancing Steel"] = {
408975,
408976,
},
["Flowing Water (DND)"] = {
104441,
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
["Summon Ji Firepaw"] = {
104450,
105306,
117973,
},
["Scouting Report 04: Summon Shokia Vehicle"] = {
104462,
},
["Throw Star"] = {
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
["Stop Story"] = {
104473,
},
["Scouting Report 04: Force Switch to Seat 1"] = {
104476,
},
["Scouting Report 04: Force Switch to Seat 2"] = {
104477,
},
["Charge Decoder Ring"] = {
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
["Alcoholic Waters"] = {
104495,
},
["Scouting Report 04: Summon Riko"] = {
104505,
},
["Refreshing Water"] = {
104513,
367177,
},
["Darkmoon Pony"] = {
104515,
},
["Seeping Light"] = {
104516,
},
["Khaz Modan Ram"] = {
104517,
},
["Reverse Cast Rope Beam"] = {
104526,
},
["Poison Blossom"] = {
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
["Death Blossom 09"] = {
104539,
},
["Lava Barrage"] = {
104540,
104545,
},
["Death Blossom Impact"] = {
104541,
},
["Deliver Drunk Stag"] = {
104542,
},
["Initialize"] = {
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
["Summon Aysa"] = {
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
["Decrypting"] = {
123542,
123545,
123602,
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
["Happy Critter"] = {
104619,
354102,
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
["Collect Merchant's Petition"] = {
104644,
},
["Widow Greenpaw Death Sequence"] = {
104656,
},
["[DND] Absorb Wayward Ancestor Trigger"] = {
104659,
},
["Summon Nightwind"] = {
104670,
},
["Dreadlord Debilitator Cosmetic"] = {
104672,
},
["Scouting Report 02: Summon Harmless Raccoon"] = {
104676,
},
["Scouting Report 02: Force Summon Alliance Soldier"] = {
104679,
},
["Scouting Report 02: Force Summon Raccoon"] = {
104680,
},
["Another Round"] = {
104685,
},
["[DND] Wayward Ancestor Transform/Visual"] = {
104689,
},
["Scouting Report 03: Kiryn Transform"] = {
104696,
},
["Maelstrom Shatter"] = {
104698,
},
["Shin Kill Credit"] = {
104701,
},
["[DND] Back to Nature"] = {
104702,
},
["Jinyu Net"] = {
104716,
107355,
},
["Scouting Report 03: Summon Soldier"] = {
104719,
},
["Soldier's Helmet"] = {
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
["Assassin's Gear"] = {
104726,
106283,
136033,
},
["Scouting Report 04: Summon Barrel"] = {
104728,
},
["Summon Peaceful Spirit Beast"] = {
104732,
},
["Aysa Wind Chamber Guardian Aura"] = {
104734,
},
["Herbal Infusion"] = {
104735,
},
["Summon Raging Beast Spirit"] = {
104736,
},
["Shooting"] = {
104739,
259174,
386192,
414549,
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
["Demonic Sight"] = {
104746,
186631,
},
["Submerge Mole Machine"] = {
104747,
},
["Forcecast to Master for Aysa See Invis"] = {
104748,
},
["Captain Rufus Hardwick Credit"] = {
104755,
},
["Soul Shard"] = {
357275,
},
["Teleport to Emerald Dragonshrine"] = {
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
["Summon Jian Companion"] = {
104770,
},
["Collar State"] = {
104771,
},
["Self Invis Creature"] = {
104775,
},
["Summon Shadow Bunny"] = {
104782,
104866,
104867,
},
["Varo'then's Magical Blade"] = {
104815,
104816,
104817,
104818,
104819,
},
["Embedded Blade"] = {
104820,
104823,
109542,
},
["Sobering Fire"] = {
104838,
},
["Launch Fireworks"] = {
104856,
469308,
},
["[DND] Polymorph Impact Only Visual"] = {
104857,
},
["Boss Emote - Alison Devay 01"] = {
104881,
},
["Black Blood of Shu'ma"] = {
104894,
110746,
},
["Shadowed Blood of Shu'ma"] = {
104896,
110748,
},
["Crimson Blood of Shu'ma"] = {
104897,
110750,
},
["Acidic Blood of Shu'ma"] = {
104898,
110743,
},
["Captain Ardan Blastbarrel Credit"] = {
104899,
},
["Cobalt Blood of Shu'ma"] = {
104900,
105027,
110747,
},
["Glowing Blood of Shu'ma"] = {
104901,
108221,
110753,
},
["Blastbarrel Crew Primer"] = {
104910,
},
["Angry Hobgoblin"] = {
104917,
104918,
},
["Pandaren Banquet"] = {
104924,
},
["Corrupting Touch"] = {
104939,
108101,
203180,
245746,
254604,
},
["First Mate Williams Credit"] = {
104941,
},
["Meditate"] = {
104946,
107200,
118697,
119098,
121801,
124416,
125163,
141923,
260165,
290724,
378446,
},
["Meditate - Stun and Invis"] = {
104947,
104974,
114269,
},
["Sleep Zzz"] = {
104951,
104984,
},
["Dragon Soul Paratrooper Kit"] = {
104953,
105008,
},
["Summon Stealth Bomber 1"] = {
104960,
},
["Summon Stealth Bomber 2"] = {
104966,
},
["Summon Stealth Bomber 3"] = {
104969,
},
["Summon Stealth Bomber 4"] = {
104970,
},
["Red Panda Lassoed"] = {
104971,
},
["Use Standing"] = {
104975,
114246,
123475,
},
["Drunk Red Panda Credit"] = {
104976,
},
["Kneeling"] = {
104978,
105591,
114247,
197227,
259299,
316094,
},
["Summon Candle"] = {
104979,
114248,
291342,
},
["Sit"] = {
104980,
139814,
149278,
149279,
1282505,
},
["Summon Ka Pao"] = {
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
["Water in the Face"] = {
104988,
105142,
105604,
105719,
},
["Wake up"] = {
104992,
105608,
},
["Gift of Sargeras"] = {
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
["Summon Slime"] = {
104999,
105537,
313024,
336359,
373063,
383069,
},
["Summon Elemental"] = {
105000,
135279,
158365,
222149,
267496,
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
["Summon Hot Air Balloon"] = {
105002,
},
["Spawning Controller"] = {
105003,
},
["Shatter Fel Crystal"] = {
105004,
},
["Speak to Shen-zin Su Credit"] = {
105010,
},
["[DND] Cancel Shapeshift and Mounts"] = {
105011,
},
["50% Increased Scale"] = {
105014,
},
["To Bridge Earth and Sky"] = {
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
["[ph] Undead"] = {
105037,
},
["Nether Tear"] = {
105041,
140138,
140258,
186953,
},
["Summon Stealth Seat"] = {
105042,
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
["Summon Felhound"] = {
105053,
105054,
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
["Seething Hate"] = {
105065,
},
["Tan-Chao State"] = {
105071,
},
["Hand of Elune"] = {
105072,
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
368971,
},
["Wisdom of the Ages Event Script"] = {
105087,
105660,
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
["Summon Personal Tan-Chao Bunny"] = {
105092,
},
["Fel Fire Nova"] = {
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
["Relax"] = {
105114,
},
["Overseer Moxx Credit"] = {
105116,
},
["Opening the Tan-Chao"] = {
105117,
},
["Fel Crystal Stalker Destroyed"] = {
105119,
},
["Tan-Chao Energize"] = {
105120,
},
["Step Through Time"] = {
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
335532,
335544,
},
["Emerald Mists"] = {
209251,
},
["Ka Pao Strike"] = {
105153,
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
["Connector Dead"] = {
105201,
},
["Summon Butterfly 04"] = {
105203,
},
["Drip"] = {
105204,
},
["Zen Master Alchemist"] = {
105208,
},
["Ultraxion Cosmetic"] = {
105211,
109414,
},
["Time Slow"] = {
105214,
},
["Abyssal Flamethrower"] = {
105218,
},
["Summon Night Elf Spy"] = {
105220,
},
["Imbibe"] = {
1283164,
1284663,
1284669,
1284670,
1284671,
1292137,
1292138,
1292143,
1292197,
1292201,
1292208,
1293172,
1308956,
},
["Residue"] = {
105223,
122055,
145786,
248821,
295517,
},
["Night Elf Landing Boat Fire"] = {
105227,
},
["Pounding Headache"] = {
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
["Demon Portal Implosion"] = {
105239,
},
["Absorb Blood"] = {
105244,
279036,
},
["One Hand Clapping Initialize"] = {
105242,
},
["Summon Fire Wall"] = {
105243,
},
["Totem of Seafaring Primer"] = {
105245,
},
["Pickup Totem of Seafaring"] = {
105246,
},
["Summon Fel Firewall Cosmetic PH"] = {
105247,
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
["Frozen Tempest"] = {
1297738,
1297739,
1297740,
1312759,
1312760,
},
["Shadow Hunter Urko'jin Credit"] = {
105264,
},
["Ice Wave"] = {
105265,
111854,
},
["[DND] Shan Jitong Transform"] = {
105283,
},
["Summon Hozu Chieftain"] = {
105290,
},
["Cheiftain Strike"] = {
105291,
},
["Captain Cartheron Credit"] = {
105292,
},
["Launch Turnip"] = {
105296,
105511,
105513,
},
["Launch Watermelon"] = {
105301,
105519,
},
["Ji Yuan Guardian Aura"] = {
105305,
},
["Hozu Explosion"] = {
105310,
},
["Crystalline Tether"] = {
105311,
105482,
},
["Crystalline Overload"] = {
105312,
},
["The Mission: Summon Crash Seat"] = {
105319,
},
["[DND] Cancel Action Bars on Quest Complete"] = {
105326,
},
["Master Shang Xi Guardian Aura"] = {
105329,
},
["Summon Questgiver Bunny"] = {
105330,
},
["Unearth"] = {
105332,
176047,
432262,
},
["Summon Master Shang Xi"] = {
105333,
106623,
126040,
},
["Portal Pull"] = {
105334,
105339,
105386,
105531,
},
["Shadows"] = {
151152,
173497,
305026,
},
["Hunting Channel"] = {
105353,
},
["Stag Count"] = {
105356,
},
["Emote State Stun (VH Priority, Force Ground Tier)"] = {
105358,
},
["Breach Armor"] = {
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
["Plate Fly Off Left"] = {
105366,
},
["Lightning Conduit"] = {
105367,
105371,
105377,
275389,
275391,
318065,
},
["Orchid Barrage"] = {
105368,
},
["Eject Bomber 1 Passengers"] = {
105372,
},
["Loop"] = {
105374,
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
["Collect Trout"] = {
105382,
},
["Plate Fly Off Right"] = {
105384,
},
["Dragon Cleave"] = {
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
["Looping Ground Suck Animkit"] = {
105395,
},
["Dragon Pounce"] = {
105398,
},
["Hunting Lock on Fixate"] = {
105399,
},
["Dragon Devour"] = {
105400,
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
["Color Combination"] = {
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
["Judgments of the Wise"] = {
105424,
105427,
},
["Strip Aura: Staff of Pei-Zhi (Target)"] = {
105428,
},
["Dragon Rake"] = {
105429,
},
["Demon Stun"] = {
105430,
},
["Hatchlings!"] = {
105434,
},
["Enfeebled"] = {
105442,
},
["Blistering Heat"] = {
417039,
420968,
},
["Place Trap"] = {
302587,
319980,
},
["Filling Marmot Hole"] = {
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
["Kick Marmot"] = {
105456,
},
["Anger Marmot"] = {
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
["Fel Fireball Aggro"] = {
105469,
105491,
},
["Launch Extra-Spicy Tofu"] = {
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
["Searing Plasma"] = {
105479,
109379,
},
["Cancel Fel Fireball Aggro"] = {
105492,
},
["Easy Prey"] = {
105493,
},
["Tracked Lock on Player"] = {
105496,
},
["Summon Windfur Cyclone"] = {
105498,
},
["Sobering Hearth"] = {
105499,
},
["Zen State"] = {
1241136,
},
["Summon Miss Fanny"] = {
105508,
115583,
},
["Attack Me Peroth'arn"] = {
105509,
},
["Grasping Tendrils"] = {
105510,
161559,
315175,
330897,
1282887,
},
["Lassoed Red Panda"] = {
105512,
},
["Rescue Injured Sailor"] = {
105520,
129340,
},
["Endless Frenzy"] = {
105521,
},
["Launch New Friend"] = {
105522,
},
["Fel Quickening"] = {
105526,
},
["Blue Coloring"] = {
105527,
108268,
},
["Cosmetic - Polution Aura 2"] = {
105529,
},
["Cosmetic Roar"] = {
105533,
},
["Fel Fireball Explode"] = {
105538,
},
["Camouflage End"] = {
105541,
},
["Absorb Fel Energy"] = {
105543,
},
["Fel Addled"] = {
105545,
},
["End Exhausted"] = {
105548,
},
["Spawn Blistering Tentacle"] = {
105549,
},
["Blistering Tentacle Ride Vehicle"] = {
105550,
},
["Spawn Blistering Tentacles"] = {
105551,
},
["Item - Death Knight T13 Blood 2P Bonus"] = {
105552,
},
["Heroic Will"] = {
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
["Zen Alchemist Stone"] = {
136197,
},
["Mannoroth Achievement Spell"] = {
105576,
},
["Mouthwatering Brew"] = {
105583,
127894,
},
["Summon Inconspicuous Mist"] = {
105584,
},
["Item - Death Knight T13 Blood 4P Bonus"] = {
105587,
},
["Vampiric Brood"] = {
105588,
},
["Mouthwatering Brew - Stun and Invis"] = {
105589,
},
["Lightning Cosmetic"] = {
105592,
109405,
109406,
},
["Drunk"] = {
105594,
128800,
174714,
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
["Begin Dream Sequence"] = {
105597,
},
["Summon Lorewalker Cho"] = {
105598,
120476,
124222,
124377,
},
["Elementium Meteor"] = {
105599,
106242,
},
["Spawning Pool"] = {
105600,
105601,
105603,
424522,
424523,
1258343,
1258384,
1258393,
1258396,
},
["Item - Death Knight T13 DPS 2P Bonus"] = {
105609,
},
["Holy Dissolve Out"] = {
105616,
241547,
245626,
1244042,
1252820,
1283589,
},
["Alchemist's Flask"] = {
114786,
},
["Fetish Shaman"] = {
105666,
},
["Reverse Death (Black Vertex)"] = {
105634,
},
["Return to the Shadows"] = {
105635,
},
["Corrupted Minions"] = {
105636,
105637,
},
["Item - Death Knight T13 DPS 4P Bonus"] = {
105646,
},
["Runic Mastery"] = {
105647,
229684,
},
["Elementium Meteor Summon"] = {
105658,
},
["Mantid Elixir"] = {
114755,
},
["Mad Hozen Elixir"] = {
114754,
},
["Elixir of Weaponry"] = {
114756,
},
["Elixir of the Rapids"] = {
114759,
},
["Elixir of Peace"] = {
114764,
},
["Elixir of Perfection"] = {
114762,
},
["Elixir of Mirrors"] = {
114763,
},
["Monk's Elixir"] = {
114758,
},
["Flask of Spring Blossoms"] = {
114769,
116539,
},
["Flask of the Warm Sun"] = {
114771,
},
["Flask of Falling Leaves"] = {
114772,
},
["Flask of the Earth"] = {
114770,
},
["Flask of Winter's Bite"] = {
114773,
},
["Virmen's Bite"] = {
114765,
},
["Potion of the Mountains"] = {
114753,
},
["Greater Potion of Luck"] = {
105699,
},
["Potion of Focus"] = {
114782,
},
["Potion of the Jade Serpent"] = {
114757,
},
["Alchemist's Rejuvenation"] = {
114751,
},
["Potion of Mogu Power"] = {
114760,
},
["Darkwater Potion"] = {
114774,
},
["Inspired"] = {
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
["Elementium Blast"] = {
110628,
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
["Might of Ursoc"] = {
105737,
},
["Mass Regeneration"] = {
105739,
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
["Call Drake"] = {
105748,
105749,
105750,
105916,
},
["Easy Prey Cosmetic"] = {
105760,
},
["Easy Prey Summon"] = {
105761,
},
["Item - Shaman T13 Restoration 2P Bonus (Mana Tide)"] = {
105764,
},
["Item - Paladin T13 Retribution 2P Bonus (Judgment)"] = {
105765,
},
["Calling of the Highborne Visual"] = {
105766,
},
["Item - Druid T13 Restoration 4P Bonus (Rejuvenation)"] = {
105770,
},
["Summon Enthralled Forest Prowler"] = {
105772,
107012,
},
["Despawn Wracking Pain Area"] = {
105778,
},
["Item - Shaman T13 Elemental 2P Bonus (Elemental Mastery)"] = {
105780,
},
["Gathering Mist"] = {
105781,
105782,
105783,
106234,
},
["Stolen Time"] = {
105785,
105791,
247004,
248050,
248051,
248466,
},
["Item - Warlock T13 4P Bonus (Soulburn)"] = {
105787,
},
["Item - Mage T13 2P Bonus (Haste)"] = {
105788,
},
["Summon Mist Horror"] = {
105789,
},
["Item - Mage T13 4P Bonus (Arcane Power, Combustion, and Icy Veins)"] = {
105790,
},
["Time Zone"] = {
105793,
105799,
105802,
105831,
106761,
106919,
107055,
107057,
},
["Throw Scroll"] = {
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
["Grab Sheep"] = {
105804,
},
["Holy Avenger"] = {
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
["See Quest Invisibility 10"] = {
105822,
},
["Nozdormu's Presence"] = {
105823,
106027,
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
["Chen and Li Li: Summon Chen"] = {
105835,
},
["Chen and Li Li: Summon Li Li"] = {
105836,
},
["Chen and Li Li: Abandon"] = {
105837,
},
["Degenerative Bite"] = {
105842,
},
["Item - Priest T13 Shadow 2P Bonus (Shadow Word: Death)"] = {
105843,
},
["Item - Priest T13 Shadow 4P Bonus (Shadow Word: Pain)"] = {
105844,
},
["Seal Armor Breach"] = {
105847,
105848,
},
["Item - Rogue T13 2P Bonus (Tricks of the Trade)"] = {
105849,
},
["Purple Coloring"] = {
105850,
},
["Summon Dream Brew"] = {
105852,
},
["Whirl of Blades"] = {
105855,
105857,
168981,
168982,
168983,
168984,
461817,
461819,
1275176,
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
["Throw Jade"] = {
105868,
},
["Holding Jade"] = {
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
["Trigger Spirit of Water at Farm"] = {
105881,
},
["Summon Little Lu"] = {
105883,
},
["Summon Sully"] = {
105884,
106179,
107543,
113094,
125965,
},
["Summon Rell"] = {
105885,
119485,
130889,
},
["Despawn All Summons & Update Auras"] = {
105886,
120115,
246352,
},
["Item - Warlock T13 2P Bonus (Haste)"] = {
105888,
},
["Earth Spirit Guardian Aura"] = {
105889,
},
["Summon Spirit of Earth"] = {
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
["Essence of Dreams"] = {
412884,
412885,
},
["Summon Jinyu Captive Tiger match"] = {
105901,
},
["Summon Ki Ki"] = {
105902,
},
["Completely Fused"] = {
105904,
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
["Item - Warrior T13 Protection 4P Bonus (Shield Wall)"] = {
105911,
},
["Drop Jade"] = {
105912,
},
["Shield Fortress"] = {
105914,
},
["Summon Jade Chunk"] = {
105917,
},
["Drop Jade Cover Cast"] = {
105918,
},
["Chronohunter"] = {
105919,
108687,
},
["Item - Hunter T13 4P Bonus (Arcane Shot)"] = {
105921,
},
["Forcecast Shadowcloak Stalker Cosmetic"] = {
105922,
},
["Shadowcloak Illidan Helper"] = {
105923,
},
["Shadowcloak Illidan Stalker Cosmetic"] = {
105924,
},
["Fading Light"] = {
129378,
405768,
},
["Regenerative Blood"] = {
105932,
105934,
105937,
105969,
277564,
},
["Summon Elder Lusshan-Om"] = {
105938,
},
["Summon Jinyu Warrior"] = {
105940,
},
["Perch"] = {
105944,
190279,
279916,
},
["Shado-pan Jump"] = {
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
},
["Waterspeaker's Staff"] = {
105961,
105970,
},
["Initial Timer"] = {
105964,
},
["See Mostrasz in Ravenholdt Cave"] = {
105968,
},
["Summon Staff"] = {
105975,
105976,
120109,
339772,
},
["Summon Flare"] = {
105982,
},
["Fling Staff"] = {
105983,
},
["Speak to the Water"] = {
105991,
106001,
},
["Watery Rift"] = {
105994,
105997,
106000,
},
["See Hozu"] = {
105998,
},
["Cosmetic - Splash"] = {
106003,
107021,
},
["Forcecast Player to Summon Self"] = {
106006,
},
["Summon Flag"] = {
106007,
},
["Mostrasz's Vision"] = {
106015,
},
["Mann's Man: Rescue Hao"] = {
106017,
},
["Throw Scroll Impact"] = {
106018,
},
["Create Jadecrest Basilisk Meat"] = {
106020,
},
["Blackout into Ship Cinematic"] = {
106037,
},
["Shado-pan Bow"] = {
106045,
106171,
106274,
119320,
},
["Dynamite Aura"] = {
106052,
},
["Corrupting Waters"] = {
106055,
179538,
259320,
259751,
276166,
298760,
299271,
464633,
},
["Summon Fish"] = {
106057,
125640,
130498,
},
["Ping Splash"] = {
106059,
},
["Player Summon Fish"] = {
106060,
},
["Infiltrating Ravenholdt"] = {
106067,
136227,
},
["Summon Anduin"] = {
106176,
113714,
135298,
238700,
242028,
242160,
431921,
439072,
},
["Last Defender of Azeroth"] = {
106080,
106182,
106218,
106224,
106226,
106227,
110327,
129873,
},
["Soothe Spirit"] = {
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
["Summon Ancestor"] = {
106088,
292404,
},
["Play Movie - Deathwing 4"] = {
106090,
},
["Rescue Miner"] = {
106095,
155270,
},
["Hydrolance"] = {
106097,
106098,
106241,
106250,
396904,
},
["Despawn Fish"] = {
106099,
},
["Mist"] = {
106100,
126429,
126430,
},
["Purify Ling"] = {
106102,
},
["Summon Ling"] = {
106107,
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
["Summon Ren Whitepaw"] = {
106177,
},
["Summon Lina Whitepaw"] = {
106178,
},
["Summon Amber"] = {
106180,
452843,
452844,
},
["Nazgrim is near"] = {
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
["High Alert"] = {
106198,
182672,
201875,
213980,
216786,
246233,
254769,
386603,
},
["Blood Corruption: Death"] = {
106199,
},
["Blood Corruption: Earth"] = {
106200,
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
["A Close Call"] = {
106212,
109168,
109380,
},
["Blood of Neltharion"] = {
106213,
},
["Shado-pan Gauntlet Cleanup"] = {
106214,
},
["Create Amberfly Wing"] = {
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
["Spawn Ambusher"] = {
106229,
},
["Spawn Ambusher Aura"] = {
106230,
},
["Summon Corrupt Droplet"] = {
106233,
106762,
121517,
123983,
},
["Eroding Rain"] = {
106236,
},
["Summon Ravenholdt Stalker"] = {
106237,
},
["Summon Tail"] = {
106239,
106240,
},
["Alliance Camp Burning Credit"] = {
106245,
},
["Cosmetic - Burning Tent"] = {
106246,
},
["Give Nazgrim's Grog"] = {
106256,
},
["Jade Cart Visual"] = {
106257,
},
["Throw Orange-Painted Turnip"] = {
106266,
},
["Event Initialize"] = {
106268,
},
["Turnip Transform"] = {
106271,
},
["Max Far Clip Plane"] = {
106272,
},
["Claw Mark"] = {
106273,
},
["Trigger Master Li Fei, Fight Completion"] = {
106275,
},
["Li Li's Day Off: Summon Li Li"] = {
132102,
},
["Remove Quest Invis Detection 3"] = {
106279,
},
["Summon Fire Central Temple Turn-in Controller"] = {
106282,
},
["Gathering Muddy Water"] = {
106284,
},
["Summon Outhouse Hozu"] = {
106285,
},
["RC Ride Outhouse 01"] = {
106288,
},
["Ping Hozu 01"] = {
106289,
},
["Draw Doubt"] = {
106290,
},
["Ping Hozu 02"] = {
106291,
},
["Spill Muddy Water"] = {
106292,
},
["Gather Muddy Water"] = {
106294,
106309,
},
["Ping Hozu 03"] = {
106295,
},
["Ping Hozu 04"] = {
106296,
},
["Tried to Fly"] = {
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
["Thow Poop"] = {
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
["Throw Methane Bomb"] = {
106323,
},
["Great Minds Drink Alike: Summon Chen"] = {
106324,
},
["Great Minds Drink Alike: Summon Li Li"] = {
106325,
},
["Wash Away"] = {
106329,
106331,
115575,
220437,
227790,
289550,
289551,
289553,
},
["Tornado Slam"] = {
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
["Chufa's Battle Armor"] = {
106356,
},
["Unstable Monstrosity"] = {
106381,
106390,
},
["Growing Instability"] = {
106373,
},
["Twilight Instability"] = {
106374,
109176,
},
["Summon Hozu with Fish 1"] = {
106386,
},
["Fish Event"] = {
106387,
344098,
},
["Summon Hozu with Fish (forcecast)"] = {
106392,
},
["Maximum Instability"] = {
106395,
},
["Twilight Onslaught"] = {
107586,
107588,
107927,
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
["Ball of Fire"] = {
106532,
106533,
106534,
106535,
106721,
113760,
164764,
164766,
},
["Fire Flower"] = {
106547,
106551,
},
["Methane Bomb Triggered Effect"] = {
106416,
},
["Spiritbound"] = {
106418,
214914,
},
["Palm Strike"] = {
106421,
128435,
},
["Quivering Palm"] = {
106422,
},
["Unleash Vibrations"] = {
106423,
},
["Ready Methane Bomb 03"] = {
106424,
},
["Ready Methane Bomb 01"] = {
106426,
},
["Hundred Hand Strike"] = {
106428,
},
["Tornado Kick"] = {
106433,
106434,
182675,
182677,
196085,
196086,
196087,
},
["Flying Kick"] = {
106439,
110279,
110283,
110646,
110647,
114487,
118411,
124002,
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
["Parry Stance"] = {
106447,
106454,
},
["Parry Effect"] = {
106455,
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
["Call Water"] = {
106462,
106526,
},
["Trigger Cental Statue Fire Change"] = {
106465,
},
["Dream"] = {
221635,
},
["An Windfur Cat prompt"] = {
106468,
},
["Summon Jinyu Tactician"] = {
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
["Grappling Maneuver"] = {
106488,
106499,
106500,
123439,
123440,
},
["Grappling Manuever"] = {
106489,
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
["Looming Darkness"] = {
1253325,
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
["Face Left"] = {
106509,
},
["Face Mid-Left"] = {
106510,
},
["Face Mid-Right"] = {
106511,
},
["Face Right"] = {
106512,
},
["Face Trigger"] = {
106513,
},
["Spirit Grasp"] = {
106514,
106539,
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
["Corrupted Fountain"] = {
106518,
},
["Corrupt Fountain"] = {
106519,
},
["Summon Shokia EVENT"] = {
106520,
},
["Counter Attack"] = {
106522,
401296,
},
["Player Summon Jinyu - SHOKIA TARGET"] = {
106528,
},
["Reclaim Body"] = {
106530,
},
["Ping Current Target"] = {
106531,
209670,
221755,
243891,
},
["Ping Shokia"] = {
106536,
},
["Shokia Initial Targets"] = {
106540,
},
["Bloat"] = {
106546,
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
["Chen's Story"] = {
106555,
},
["Failure Timer Aura"] = {
106558,
},
["Gushing Brew"] = {
114379,
114380,
114381,
},
["Grapple"] = {
145329,
148031,
148033,
148038,
148090,
149262,
159188,
171062,
249274,
249721,
249812,
249813,
251627,
253677,
253678,
253686,
253687,
255323,
255324,
255325,
255326,
278401,
321037,
},
["Bigger Fish to Fry: Guardian Aura"] = {
106565,
},
["Summon Grapple Cord"] = {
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
["Prey Time"] = {
106590,
106592,
106601,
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
["Brew Barrel Ride"] = {
106614,
},
["Tempered Spirit"] = {
106615,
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
["Jade Staff Protection"] = {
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
["Spirit Crush"] = {
191709,
191710,
},
["Free Spirits"] = {
106637,
},
["Water Forging"] = {
106640,
},
["Whirling Steel"] = {
106645,
106646,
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
["Brew Explosion"] = {
106648,
106784,
107351,
233415,
233416,
},
["Hozu Sparkler"] = {
106650,
},
["Going Bananas"] = {
106651,
115978,
125361,
125362,
125363,
},
["Sha Residue"] = {
395838,
},
["Hozu Party Hat 1"] = {
106655,
},
["Carrying Winds"] = {
106663,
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
["Release Staff"] = {
106680,
},
["Call Staff"] = {
106681,
},
["Staff Return"] = {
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
["Way of the Unyielding Fists"] = {
106695,
},
["Unyielding Fist"] = {
106696,
},
["Strike Effect"] = {
106697,
106983,
},
["Swallowed"] = {
106698,
106793,
},
["Slump"] = {
106708,
110062,
},
["Evasive"] = {
106709,
140759,
272471,
},
["Barrrage of Fire"] = {
106723,
},
["Unknown"] = {
106727,
},
["Wither Will"] = {
400511,
},
["Shado-pan Teleport"] = {
106738,
106743,
106749,
106750,
},
["Wave Bash"] = {
106739,
},
["Shado-pan Mirror Image"] = {
106742,
106747,
106748,
},
["Summon Keg of Angry Spirits"] = {
106751,
},
["Summon Angry Spirit"] = {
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
["Throw Bramblestaff"] = {
106763,
},
["Lotus Basket"] = {
106764,
130956,
},
["Summon Elementium Terror"] = {
106765,
},
["Elementium Terror"] = {
106766,
},
["Brew Barrel Periodic Trigger"] = {
106768,
115868,
115907,
233418,
},
["Barrel Explosion"] = {
106769,
107016,
114953,
115875,
122191,
123937,
207536,
233414,
233417,
},
["Released from Sha"] = {
106770,
},
["Cleansing Waters"] = {
106771,
117250,
117268,
117283,
117309,
},
["Brew Barrel Cosmetic"] = {
106772,
},
["Honorable Combat"] = {
106773,
106774,
},
["Summon Impaling Tentacle"] = {
106775,
},
["Impaling Tentacle"] = {
106776,
106777,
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
["Glinting Treasure"] = {
106788,
},
["Shrapnel"] = {
106789,
106791,
106794,
106818,
135593,
248238,
342690,
407313,
472712,
472727,
472728,
472751,
},
["Hoptallus Intro Sound"] = {
106790,
},
["Unyielding Fists 01: Summon Vehicle"] = {
106796,
},
["Jade Essence"] = {
106797,
},
["Quest Invis 2"] = {
106809,
},
["Apprentice Yufi"] = {
106810,
},
["[DND] Dragonfly Visual"] = {
106813,
},
["Syra Alerage"] = {
106816,
},
["Inkmaster Wei"] = {
106817,
},
["Bubble Shield Aura Canceller"] = {
106819,
128709,
},
["Dispersing"] = {
106824,
106837,
106838,
247073,
312799,
440874,
445951,
},
["Smoke Blades"] = {
106826,
106827,
},
["Jade Serpent Strike"] = {
398282,
},
["Activate Ward"] = {
106842,
106849,
106850,
},
["Blackout Brew"] = {
114930,
},
["Blackout Drunk"] = {
106857,
173039,
},
["Ferment"] = {
114451,
},
["Serpent Dance Trigger"] = {
106878,
},
["Dragon Setup, Shrink"] = {
106881,
110969,
},
["Jade Serpent Dance Trigger"] = {
106882,
},
["Dragon Setup, Stun"] = {
106884,
},
["Gather Tern Egg"] = {
106890,
},
["Gather Crane Egg"] = {
106892,
},
["Sense Enemies"] = {
106894,
},
["Summon Jade Serpent"] = {
106895,
108107,
115974,
142685,
},
["Jade Soul"] = {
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
["Noxious Venom"] = {
106918,
223062,
},
["Regenerate"] = {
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
["Consuming Bite"] = {
183232,
},
["Shocking Aura"] = {
106926,
},
["Figment of Doubt"] = {
106935,
117731,
},
["Serpent Wave Visual"] = {
106939,
},
["Rigid River's Heart"] = {
106947,
},
["Stormy River's Heart"] = {
106948,
},
["Sparkling River's Heart"] = {
106949,
},
["Solid River's Heart"] = {
106950,
},
["Misty Wild Jade"] = {
106953,
},
["Piercing Wild Jade"] = {
106954,
},
["Lightning Wild Jade"] = {
106955,
},
["Sensei's Wild Jade"] = {
106956,
},
["Effulgent Wild Jade"] = {
106957,
},
["Zen Wild Jade"] = {
106958,
},
["Serpent Wave Periodic"] = {
106959,
},
["Balanced Wild Jade"] = {
106960,
},
["Vivid Wild Jade"] = {
106961,
},
["Turbid Wild Jade"] = {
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
["Elementium Meteor Transform"] = {
106991,
110663,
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
["Doorguard"] = {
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
["Impale Aspect"] = {
107026,
107029,
},
["Ashyo's Vision: Summon Ashyo Actor (Escort)"] = {
107031,
},
["Sha Corruption"] = {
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
126348,
126618,
127731,
128220,
131530,
142872,
142885,
142889,
142891,
142892,
142893,
143708,
143869,
143870,
146042,
146049,
397887,
},
["Combat Critical"] = {
107043,
},
["Jade Fire"] = {
107045,
},
["Impaling Strike"] = {
107047,
121479,
},
["Jade Serpent Wave"] = {
119508,
},
["Jade Serpent Wave Periodic"] = {
107054,
},
["Teach Summon Lashtail Hatchling"] = {
107066,
},
["Scale Wall"] = {
107068,
107069,
107070,
109910,
},
["Epicurean"] = {
107072,
444970,
},
["Gourmand"] = {
107073,
},
["Inner Peace"] = {
107074,
118526,
128814,
195243,
197073,
338577,
338579,
397768,
},
["Bouncy"] = {
107076,
},
["Viscous Fluid"] = {
107077,
107078,
107088,
107091,
107092,
107122,
},
["Quaking Palm"] = {
107079,
},
["Hatred"] = {
107084,
107085,
118328,
118524,
190830,
190833,
382419,
},
["Teach Summon Panther Cub"] = {
107086,
},
["Haze of Hate"] = {
107087,
107217,
},
["Teach Summon Balloon - ALLIANCE"] = {
107089,
},
["Teach Summon Balloon - HORDE"] = {
107090,
},
["Jade Fire Missile"] = {
107098,
},
["Jade Fire Periodic"] = {
107108,
},
["Flowers"] = {
107117,
160083,
},
["Impervious Carapace"] = {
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
211021,
223228,
337140,
387019,
},
["Sha Amalgamation First Transformation"] = {
107134,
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
["Mantid Explosives"] = {
107144,
},
["Broken Carapace"] = {
107146,
111742,
442992,
},
["Lorna Assassin"] = {
107147,
},
["Mantid Munition Explosion"] = {
107153,
107197,
113654,
113655,
},
["Magnetic Shroud Overload"] = {
107174,
},
["Sha Fountain Visual"] = {
107184,
},
["Plant Explosives"] = {
107187,
205799,
},
["Mantid Munitions"] = {
107188,
},
["Invisible Stacking Move Speed Increase"] = {
107199,
},
["Move Speed Increase"] = {
107201,
},
["Sha Fountain Shrink Cloud"] = {
107206,
},
["Mantid Munitions Blast"] = {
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
["Summon Spitfire Mantid"] = {
107266,
107267,
},
["Sha Fountain Summon Add Missile"] = {
107269,
},
["Sha Fountain Cleansed"] = {
107271,
},
["Engulfing Winds"] = {
107272,
107273,
107274,
},
["Engulfing Winds Periodic Trigger"] = {
107278,
},
["Siphon Energy"] = {
107283,
111004,
111005,
111006,
155873,
155881,
228362,
},
["Strafing Run"] = {
107284,
107290,
107342,
107343,
116298,
133676,
133703,
238127,
260287,
},
["Clear Static Charge"] = {
107292,
},
["Banana Bar"] = {
107297,
},
["Hive Mind"] = {
107314,
107324,
},
["Jadefied"] = {
125410,
},
["Summon Hive Protectorate"] = {
107345,
107346,
},
["Banana Bar Remove"] = {
107347,
},
["Sun"] = {
107349,
137075,
},
["Floor Scroll"] = {
107350,
},
["Sha Fountain Summon Add"] = {
107353,
},
["Screeching Swarm"] = {
107354,
111611,
111643,
},
["Rising Hate"] = {
127471,
},
["Jinyu Bomb Practice"] = {
107358,
},
["Jade Energy"] = {
111452,
},
["Shoe on Head"] = {
107393,
},
["Hozu Parachute"] = {
107394,
},
["Roll"] = {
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
271823,
286427,
286428,
290029,
290035,
301122,
301142,
327007,
361458,
361459,
458584,
458585,
},
["Rising Sun Kick"] = {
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
},
["Earth-Warder"] = {
107455,
},
["Sha Amalgamation Second Transformation"] = {
107485,
},
["Sha Amalgamation Third Transformation"] = {
107486,
},
["Time Teleport"] = {
107493,
471454,
},
["Sha Amalgamation North Missile"] = {
107494,
},
["Cancel See Quest Invis 1"] = {
107498,
},
["Losing Speed"] = {
107513,
},
["Gaining Speed"] = {
107514,
},
["Evacuation Orders: Summon Wei Blacksoil"] = {
107515,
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
["Punishing Flames"] = {
107532,
},
["Morchok Siege Missile"] = {
107541,
110307,
},
["Summon Nodd"] = {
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
["Fading"] = {
107550,
279609,
1265530,
1286858,
},
["Defend Wyrmrest"] = {
107576,
110763,
},
["Attack Wyrmrest"] = {
107577,
110768,
},
["Blade Rush"] = {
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
["Balanced Alexandrite"] = {
107598,
},
["Effulgent Alexandrite"] = {
107599,
},
["Energized Alexandrite"] = {
107600,
},
["Forceful Alexandrite"] = {
107601,
},
["Jagged Alexandrite"] = {
107602,
},
["Lightning Alexandrite"] = {
107604,
},
["Misty Alexandrite"] = {
107605,
},
["Nimble Alexandrite"] = {
107606,
},
["Piercing Alexandrite"] = {
107607,
},
["Puissant Alexandrite"] = {
107608,
},
["Radiant Alexandrite"] = {
107609,
},
["Regal Alexandrite"] = {
107610,
},
["Sensei's Alexandrite"] = {
107611,
},
["Shattered Alexandrite"] = {
107612,
},
["Steady Alexandrite"] = {
107613,
},
["Turbid Alexandrite"] = {
107614,
},
["Vivid Alexandrite"] = {
107615,
},
["Zen Alexandrite"] = {
107616,
},
["Rigid Lapis Lazuli"] = {
107617,
},
["Alex Good Dragon Soul Beam"] = {
107618,
},
["Solid Lapis Lazuli"] = {
107619,
},
["Sparkling Lapis Lazuli"] = {
107620,
},
["Stormy Lapis Lazuli"] = {
107621,
},
["Bold Pandarian Garnet"] = {
107622,
},
["Brilliant Pandarian Garnet"] = {
107623,
},
["Delicate Pandarian Garnet"] = {
107624,
},
["Flashing Pandarian Garnet"] = {
107625,
},
["Precise Pandarian Garnet"] = {
107626,
},
["Accurate Roguestone"] = {
107627,
},
["Defender's Roguestone"] = {
107628,
},
["Etched Roguestone"] = {
107630,
},
["Glinting Roguestone"] = {
107631,
},
["Guardian's Roguestone"] = {
107632,
},
["Mysterious Roguestone"] = {
107633,
},
["Purified Roguestone"] = {
107634,
},
["Retaliating Roguestone"] = {
107635,
},
["Shifting Roguestone"] = {
107636,
},
["Sovereign Roguestone"] = {
107637,
},
["Timeless Roguestone"] = {
107638,
},
["Veiled Roguestone"] = {
107639,
},
["Fractured Sunstone"] = {
107640,
},
["Mystic Sunstone"] = {
107641,
},
["Quick Sunstone"] = {
107642,
},
["Smooth Sunstone"] = {
107643,
},
["Subtle Sunstone"] = {
107644,
},
["Adept Tiger Opal"] = {
107645,
},
["Artful Tiger Opal"] = {
107646,
},
["Champion's Tiger Opal"] = {
107647,
},
["Crafty Tiger Opal"] = {
107648,
},
["Deadly Tiger Opal"] = {
107649,
},
["Deft Tiger Opal"] = {
107650,
},
["Fierce Tiger Opal"] = {
107651,
},
["Fine Tiger Opal"] = {
107652,
},
["Inscribed Tiger Opal"] = {
107653,
},
["Keen Tiger Opal"] = {
107654,
},
["Lucent Tiger Opal"] = {
107655,
},
["Polished Tiger Opal"] = {
107656,
},
["Potent Tiger Opal"] = {
107657,
},
["Reckless Tiger Opal"] = {
107658,
},
["Resolute Tiger Opal"] = {
107659,
},
["Resplendent Tiger Opal"] = {
107660,
},
["Skillful Tiger Opal"] = {
107661,
},
["Splendid Tiger Opal"] = {
107662,
},
["Stalwart Tiger Opal"] = {
107663,
},
["Hozu Hanging Bunny: Ride Vehicle"] = {
107664,
},
["Tenuous Tiger Opal"] = {
107665,
},
["Wicked Tiger Opal"] = {
107666,
},
["Willful Tiger Opal"] = {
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
["Accurate Imperial Amethyst"] = {
107693,
},
["Defender's Imperial Amethyst"] = {
107694,
},
["Etched Imperial Amethyst"] = {
107695,
},
["Glinting Imperial Amethyst"] = {
107696,
},
["Guardian's Imperial Amethyst"] = {
107697,
},
["Mysterious Imperial Amethyst"] = {
107698,
},
["Purified Imperial Amethyst"] = {
107699,
},
["Retaliating Imperial Amethyst"] = {
107700,
},
["Shifting Imperial Amethyst"] = {
107701,
},
["Sovereign Imperial Amethyst"] = {
107702,
},
["Timeless Imperial Amethyst"] = {
107703,
},
["Veiled Imperial Amethyst"] = {
107704,
},
["Bold Primordial Ruby"] = {
107705,
},
["Brilliant Primordial Ruby"] = {
107706,
},
["Delicate Primordial Ruby"] = {
107707,
},
["Flashing Primordial Ruby"] = {
107708,
},
["Precise Primordial Ruby"] = {
107709,
},
["Fractured Sun's Radiance"] = {
107710,
},
["Mystic Sun's Radiance"] = {
107711,
},
["Quick Sun's Radiance"] = {
107712,
},
["Smooth Sun's Radiance"] = {
107713,
},
["Subtle Sun's Radiance"] = {
107714,
},
["Adept Vermilion Onyx"] = {
107715,
},
["Artful Vermilion Onyx"] = {
107716,
},
["Champion's Vermilion Onyx"] = {
107717,
},
["Crafty Vermilion Onyx"] = {
107718,
},
["Deadly Vermilion Onyx"] = {
107719,
},
["Deft Vermilion Onyx"] = {
107720,
},
["Fierce Vermilion Onyx"] = {
107721,
},
["Fine Vermilion Onyx"] = {
107722,
},
["Inscribed Vermilion Onyx"] = {
107723,
},
["Keen Vermilion Onyx"] = {
107724,
},
["Lucent Vermilion Onyx"] = {
107725,
},
["Polished Vermilion Onyx"] = {
107726,
},
["Potent Vermilion Onyx"] = {
107727,
},
["Reckless Vermilion Onyx"] = {
107728,
},
["Resolute Vermilion Onyx"] = {
107729,
},
["Resplendent Vermilion Onyx"] = {
107730,
},
["Skillful Vermilion Onyx"] = {
107731,
},
["Splendid Vermilion Onyx"] = {
107732,
},
["Stalwart Vermilion Onyx"] = {
107733,
},
["Tenuous Vermilion Onyx"] = {
107734,
},
["Wicked Vermilion Onyx"] = {
107735,
},
["Willful Vermilion Onyx"] = {
107736,
},
["Energized Wild Jade"] = {
107737,
},
["Forceful Wild Jade"] = {
107738,
},
["Jagged Wild Jade"] = {
107739,
},
["Nimble Wild Jade"] = {
107740,
},
["Puissant Wild Jade"] = {
107742,
},
["Radiant Wild Jade"] = {
107743,
},
["Regal Wild Jade"] = {
107744,
},
["Shattered Wild Jade"] = {
107745,
},
["Steady Wild Jade"] = {
107746,
},
["Stolen Brew"] = {
107747,
},
["Evade"] = {
107761,
260135,
402620,
1217201,
1217204,
1217205,
1284461,
1324278,
},
["Ashyo's Vision: Summon Ashyo Actor (Vision)"] = {
107771,
},
["Earthen Ring Instakill"] = {
107773,
},
["Launch Firework"] = {
107781,
107782,
107790,
111312,
130734,
},
["Summon Ox, Cursed Pools -> Farmlands"] = {
107783,
111798,
},
["Summon Ox Cart, Cursed Pools -> Farmlands"] = {
107784,
},
["Shadowblast"] = {
427014,
427017,
},
["Flood"] = {
107796,
1293792,
1294921,
},
["Engine Fire"] = {
107799,
},
["Slowing the Sands"] = {
107804,
109842,
109844,
},
["Summon Playful Azure Serpent"] = {
107811,
},
["Summon Tentacle of the Old Ones"] = {
107818,
109838,
109840,
},
["None Shall Pass!"] = {
107825,
},
["Ashyo's Vision: Force Cast - Summon Yue Actor"] = {
107826,
},
["See Quest Invis 3 (Demon Creator)"] = {
107834,
},
["Ashyo Kneeling"] = {
107838,
},
["See Ashyo Sitting"] = {
107839,
},
["Chat Emote Aura"] = {
107843,
},
["Earthen Soldier Energy Drain"] = {
107849,
},
["Curmudgeon"] = {
107863,
},
["Arcane Annihilation"] = {
107867,
242386,
242394,
245265,
272927,
272929,
},
["Twilight Rage"] = {
107872,
},
["Disciplined Caster"] = {
107877,
},
["Infinite Mana"] = {
107880,
245264,
},
["Light Headed"] = {
107881,
108159,
},
["Refreshed"] = {
107882,
176097,
335693,
358430,
},
["Zippy"] = {
107883,
},
["Face Highest Threat Target"] = {
107897,
},
["Demonic Warding"] = {
107900,
245268,
},
["Shadow"] = {
162670,
199703,
220066,
222875,
226634,
},
["Glyph of Shadow"] = {
107906,
107907,
},
["Summon Bookworms"] = {
107909,
},
["Squash"] = {
107913,
165964,
165965,
166172,
313132,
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
["Grain Toss"] = {
107931,
107933,
},
["Back Kick"] = {
107936,
331747,
331748,
331749,
},
["Back Kick Knockback"] = {
107937,
},
["Tail Thrash"] = {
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
["Carrot Breath"] = {
112944,
112945,
},
["Agile"] = {
126554,
},
["Ultimate Power"] = {
113309,
},
["Titanic Strength"] = {
107966,
109748,
109750,
124976,
},
["Li Li Conversation"] = {
107950,
},
["Elusive"] = {
115997,
373810,
373814,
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
["Summon Siege Breaker"] = {
107959,
},
["Combat Trance"] = {
107960,
109717,
109719,
},
["The Golden Dream: Outro Transition"] = {
107964,
},
["Preternatural Evasion"] = {
107968,
109780,
109782,
},
["Combat Mind"] = {
107970,
109793,
109795,
},
["Dragon Soul Explosion"] = {
107973,
},
["Deep Gloom"] = {
107974,
},
["Malted Cave Barley"] = {
107990,
130787,
},
["Limb Emerge Visual"] = {
107991,
},
["Summon Siege Breaker Visual"] = {
107996,
},
["Whirling Maw"] = {
107997,
109752,
109754,
},
["Summon Siege Breaker Periodic"] = {
108009,
},
["Heavy Slug"] = {
108010,
},
["Fury of the Beast"] = {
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
["Beast Fury"] = {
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
["Dragons' Bulwark"] = {
108035,
},
["Harpoon"] = {
108038,
125245,
147613,
147625,
186260,
190925,
190927,
209035,
212331,
212353,
232977,
232978,
232979,
235913,
271282,
271625,
324485,
324488,
324493,
348486,
361142,
374876,
386460,
468630,
468631,
468632,
468635,
1243587,
1243599,
1243603,
1243638,
1243644,
1243646,
1243711,
1263682,
1266476,
1266483,
1271760,
1271765,
1271775,
},
["Reloading"] = {
108039,
141391,
149313,
158343,
160680,
185039,
259604,
387420,
397419,
},
["Disrupting Roar"] = {
108044,
160838,
160845,
160847,
160848,
160850,
},
["Slow Fall B"] = {
108052,
},
["Remove Weapon"] = {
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
["Water Bright Green Spinach"] = {
108106,
},
["Water Giant Carrots"] = {
108108,
},
["Water Cabbages"] = {
108109,
},
["Water Sugar Beets"] = {
108110,
},
["Water Huge Melons"] = {
108111,
},
["Water Elephant Garlic"] = {
108112,
},
["Water Red-Leaf Lettuce"] = {
108114,
},
["Watering Can"] = {
108123,
159431,
282420,
282423,
291403,
291405,
347910,
1303847,
},
["Colossus Smash"] = {
108126,
164491,
167105,
169587,
191100,
208086,
240184,
316411,
331288,
},
["Language Pandaren Neutral"] = {
108127,
},
["Fel Surge"] = {
184740,
184835,
241339,
},
["Language Pandaren Alliance"] = {
108130,
},
["Language Pandaren Horde"] = {
108131,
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
["Nasty Slap"] = {
108156,
},
["Pick Weed"] = {
108157,
},
["Weed War: Summon Nasty Weed 1"] = {
108158,
},
["Ward of Time"] = {
108160,
},
["Ward of Earth"] = {
108161,
},
["Ward of Magic"] = {
108162,
},
["Ward of Life"] = {
108163,
},
["Ward of Dreams"] = {
108164,
},
["Twilight Volley"] = {
236442,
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
["Step on Weed"] = {
108197,
},
["Gorefiend's Grasp"] = {
114869,
146599,
},
["Desecrated Ground"] = {
201066,
201076,
},
["Teleport Visual - Active"] = {
108203,
},
["Tongue Grip"] = {
108206,
},
["Anim Replacement - Walk to Whirlwind"] = {
108207,
},
["Subterfuge"] = {
108208,
115192,
309003,
},
["Shadow Focus"] = {
108209,
112942,
187665,
1252226,
},
["Nerve Strike"] = {
108210,
112947,
},
["Dirty Tricks"] = {
108216,
},
["Weed War"] = {
108219,
114494,
},
["Teleport Visual - Disabled"] = {
108227,
},
["Weed-B-Gone Gas Bomb"] = {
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
["Talk to Sad Panda"] = {
108234,
},
["Ride Demon Creator - Seat 2"] = {
108236,
},
["Charge Dragon Soul"] = {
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
["Spinning Kick"] = {
108262,
},
["Data Miner's Delight"] = {
108267,
},
["Summon Sha Haunt"] = {
108277,
},
["Healing Tide Totem"] = {
127945,
143474,
145558,
146722,
146753,
270497,
},
["Echo of the Elements"] = {
108283,
333919,
},
["Totemic Persistence"] = {
108284,
},
["Totemic Recall"] = {
383256,
},
["Killer Instinct"] = {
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
["Soul Leech"] = {
108370,
228974,
1311653,
},
["Mina Mudclaw Guardian Aura"] = {
108399,
},
["Seeing Orange: Summon Mina"] = {
108404,
},
["Dark Pact"] = {
108416,
200816,
441741,
},
["Lavaburst"] = {
108436,
172575,
},
["Lavaburst Trigger"] = {
108437,
},
["Throw Carrot"] = {
108444,
409408,
},
["Raw Silk"] = {
108448,
},
["Despair"] = {
108450,
114739,
132229,
132367,
144728,
145725,
291910,
297556,
365220,
390147,
390157,
1265323,
},
["Throw Carrot Hard"] = {
108458,
},
["Crushing Leap Visual"] = {
108481,
},
["Wyrmrest Aggro"] = {
108488,
},
["Charging Up"] = {
108490,
108491,
108492,
108493,
108494,
114578,
114579,
114589,
232309,
361570,
1215100,
},
["Bronze Yell 1"] = {
108496,
},
["Grimoire of Service"] = {
108501,
216187,
},
["Grimoire of Sacrifice"] = {
159024,
},
["Silky Belch"] = {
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
["Charged Dragon Soul"] = {
108530,
108531,
},
["Wyrmrest Defense Nuke"] = {
108536,
},
["Feed Silkworm Larva"] = {
108554,
},
["Mudmug Head"] = {
108564,
},
["Stolen Firework Cannon"] = {
108565,
127932,
},
["Sad Panda Town Weather - Light"] = {
108577,
},
["Ride Drake"] = {
108582,
149852,
149885,
210463,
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
1226787,
},
["Summon Drake"] = {
108584,
108650,
108651,
149175,
149176,
212233,
212235,
262402,
316728,
319269,
},
["Cross Rocks to Pool of Reflection Credit"] = {
108590,
},
["Corrupting Parasite"] = {
108597,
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
["Create Shimmering Lotus"] = {
108700,
},
["Evil Dragon Soul Beam (Deathwing)"] = {
108759,
},
["Halo Jump"] = {
108764,
108774,
},
["Time-Twisted Cosmetic Effect"] = {
108780,
},
["Time-Twisted"] = {
108781,
},
["Summon Stack of Reeds"] = {
108786,
},
["Chuck Barrel"] = {
108793,
108810,
109567,
},
["Jojo Headbash, Stack of Reeds Impact"] = {
108798,
},
["Break Barrel"] = {
108800,
108803,
108816,
284268,
},
["Silkshield"] = {
108801,
},
["Dummy Nuke Unit String ID"] = {
108802,
},
["Summon Jojo Ironbrow"] = {
108808,
108830,
108845,
108857,
},
["Evil Dragon Soul Beam (Old God)"] = {
108809,
},
["Unstable Corruption"] = {
147183,
147389,
147391,
1302757,
1314093,
},
["Summon Vile Silkspawn"] = {
108815,
},
["Breaking Barrel"] = {
108817,
},
["Tears of Pandaria"] = {
108818,
},
["Barreled"] = {
108825,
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
["Ice Floes"] = {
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
["Summon Mantra"] = {
108865,
},
["Thunder Kick"] = {
108866,
387748,
},
["Tyrygosa Intro"] = {
108867,
},
["Transcendance"] = {
108868,
},
["Frog Pool"] = {
108870,
},
["Summon Chen Stormstout"] = {
108871,
109483,
109507,
122969,
122974,
123010,
123066,
203737,
},
["Summon Li Li"] = {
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
["Summon Mudmug"] = {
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
["Summon Clever Ashyo"] = {
108889,
},
["Summon Kang Bramblestaff"] = {
108890,
110110,
110111,
111678,
111681,
},
["Summon Ken-Ken"] = {
108891,
},
["Summon Lin Tenderpaw"] = {
108892,
},
["Pandaren Faction Choice"] = {
108897,
},
["Heal Shen-zin Su Credit"] = {
108898,
},
["Master Shang Xi's Staff"] = {
108900,
126160,
126161,
},
["Final Toll"] = {
108905,
108913,
},
["Generic Guardian Aura"] = {
108907,
132021,
},
["Enter Deathmatch"] = {
108919,
113212,
113213,
113216,
113219,
113224,
113227,
113228,
},
["Exit Deathmatch"] = {
108923,
113246,
213414,
},
["Summon Image of Tyrygosa"] = {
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
["Hawk Diving to Earth"] = {
108935,
108955,
108971,
},
["Flying Shadow Kick"] = {
108936,
108943,
108944,
},
["Baby Elephant Takes a Bath"] = {
108937,
108938,
},
["Darkmoon Deathmatch"] = {
108941,
},
["Phantasm"] = {
108942,
158823,
158824,
247371,
247393,
261140,
261204,
335984,
},
["Angelic Bulwark"] = {
108945,
},
["Feet of Fury"] = {
108957,
108958,
},
["Breaking and Entering"] = {
108969,
},
["Summon Cosmetic Tentacle"] = {
108970,
},
["Modified Gear Level (PTR Only)"] = {
108972,
},
["Alter Time"] = {
347402,
348490,
},
["Summon Spirit of Air"] = {
108985,
},
["Summon Fahrad"] = {
108987,
109913,
},
["Summon Mostrasz"] = {
108988,
},
["Summon Controller Bunny"] = {
108989,
208954,
261576,
},
["Summon Wrathion"] = {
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
["Summon Kohcrom"] = {
109017,
},
["See Fahrad in Map Room"] = {
109018,
},
["Silk Barrage"] = {
109019,
},
["See Wrathion in Map Room"] = {
109020,
},
["Mulberry Shower"] = {
109058,
},
["Pandaren \"I am a girl\" Bow"] = {
109060,
},
["Temporarily Hide Wrathion"] = {
109065,
},
["Pandaren Dragonling"] = {
131411,
},
["Congealing Blood"] = {
109082,
109087,
109089,
109091,
109102,
},
["Drunken Boxing"] = {
109084,
},
["Lord Blastington's Scope of Doom"] = {
109085,
127115,
},
["Razor Beak"] = {
109088,
117457,
464817,
},
["Fan the Flames: Throw Wood"] = {
109090,
},
["Mirror Scope"] = {
109092,
127116,
},
["Locksmith's Powderkeg"] = {
127124,
},
["Fan the Flames: Blow Air"] = {
109095,
},
["Guardian Killed - Phase Shift/Aura Update/Master Ping"] = {
109096,
},
["Set Ablaze"] = {
109098,
},
["Watergliding Jets"] = {
109099,
131459,
},
["Shoot ALL the fireworks!"] = {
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
["Mirror Images"] = {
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
["G91 Landshark"] = {
127127,
},
["Monkey on your back!"] = {
109134,
109136,
},
["Keg Carry"] = {
109137,
},
["Drunk Keg Carry"] = {
109138,
109139,
},
["Huo Anim Replacement"] = {
109140,
},
["Twist of Fate"] = {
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
["Eye of Zazzo"] = {
109156,
109374,
},
["Infiltrating Gilneas City"] = {
109157,
136229,
},
["See Zazzo in Gilneas"] = {
109158,
},
["Shadow Drain"] = {
109177,
},
["Despawn Fire Spirit"] = {
109178,
},
["Summon Blackhowl Stalker"] = {
109179,
},
["The Bell of a Thousand Whispers"] = {
109181,
},
["Ultraxion Achievement Aura"] = {
109188,
},
["Cancel Zazzo's Auras"] = {
109189,
109386,
},
["Eye of Go'rath"] = {
109190,
},
["Claw of Go'rath"] = {
109191,
},
["Ultraxion HP Nerf"] = {
109192,
},
["Flail of Go'rath"] = {
109193,
},
["Ultraxion Achievement Failed"] = {
109194,
},
["Clear Blood"] = {
109195,
},
["Tentacle Toss"] = {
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
["Wild Flail"] = {
109199,
162133,
221298,
226935,
271401,
271492,
317499,
},
["Posthaste"] = {
109215,
118922,
441301,
},
["Teleport Back Timing Aura - Victory"] = {
109235,
109385,
},
["Back to the Cannon!"] = {
109244,
},
["Ship Fire"] = {
109245,
},
["Presence of the Dragon Soul"] = {
109247,
},
["Binding Shot"] = {
117405,
292451,
},
["Power of the Aspects"] = {
109251,
109252,
109253,
109254,
109255,
109256,
109257,
},
["Archival"] = {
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
["Frozen Grasp"] = {
109295,
109305,
109307,
109317,
109318,
336445,
336469,
},
["Transform: Alurmi"] = {
109297,
},
["Narrow Escape"] = {
109298,
115928,
128405,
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
["Exhilaration"] = {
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
["Water Cannon"] = {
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
["Achievement Tracker"] = {
109326,
219163,
261954,
261955,
261956,
},
["Sha Fire"] = {
109328,
130773,
},
["Absorb Blood Bar"] = {
109329,
},
["Cheer Up, Yi-Mo: Completion Ping"] = {
109330,
},
["Cheer Up, Yi-Mo: Completion Effect"] = {
109332,
},
["Summon Walking Stick"] = {
109335,
},
["Trigger Walking Stick Blossom"] = {
109336,
},
["Cheer Up, Yi-Mo: Completion Aura"] = {
109338,
},
["Eye of the Arcane"] = {
109366,
},
["Summon Mage Backup"] = {
109370,
},
["Cheer Up, Yi-Mo: Intro Transition"] = {
109375,
},
["Infiltrating the Ruins of Karazhan"] = {
109376,
136230,
},
["Dragon Soul Removal"] = {
109377,
},
["Random Item Equip"] = {
109388,
},
["Ultraxion Intro Cosmetic"] = {
109395,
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
["Portals"] = {
109400,
109401,
},
["Out of Bounds!"] = {
109433,
225001,
378838,
378839,
406849,
},
["Events Unfold"] = {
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
["Summon War Serpent"] = {
109469,
127885,
},
["Deck Fire Spawn"] = {
109470,
},
["Hagara Facing"] = {
109474,
},
["Dragon Soul"] = {
109475,
109707,
109726,
467861,
},
["Full Beer Cart"] = {
109481,
109493,
109494,
},
["Summon Beer Cart"] = {
109486,
109510,
},
["Chuck Keg"] = {
109488,
109489,
109490,
118273,
},
["Ride Beer Cart"] = {
109495,
},
["Thundering Palm"] = {
109497,
},
["Rift of Doubt"] = {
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
["Summon Ook-Ook"] = {
109511,
},
["Knocking B: Phase Aura"] = {
109514,
},
["Dialogue"] = {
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
},
["Open Eye of Eternity Portal"] = {
109527,
},
["Blessing of Windfur"] = {
109536,
},
["Blessing of Goldendraft"] = {
109537,
},
["Blessing of Bramblestaff"] = {
109538,
},
["Storm Pillar"] = {
109541,
},
["Despawn Mammoth Orphan"] = {
109555,
},
["Storm Pillars"] = {
109557,
},
["Knocking on the Door"] = {
109559,
},
["Jade Fury"] = {
109643,
},
["Jadefication - ReadyBow"] = {
109651,
},
["Lifebinder Res"] = {
109655,
},
["Despawn Master Shang Xi and Update Auras"] = {
109656,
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
["Spider Lunge"] = {
109677,
},
["Twilight Spawn"] = {
109684,
109906,
},
["Blackhowl's Rage"] = {
109706,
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
["Trigger Bronze Taxi Event"] = {
109845,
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
["Improved Dismantle"] = {
109882,
109883,
},
["Arcane Infused Weapon"] = {
109887,
},
["Arcane Infused Armor"] = {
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
["Twilight Escape"] = {
109904,
},
["Reduced Threat Generation"] = {
109905,
},
["Wrathion's Fury"] = {
109920,
},
["Legendary Wings"] = {
109921,
},
["Fahrad's True Form"] = {
109922,
},
["Fahrad's Death"] = {
109923,
},
["Wrathion's True Form"] = {
109924,
},
["Clean up Cutscene and Drop Phase"] = {
109925,
},
["Force Player to Clean Up Cutscene"] = {
109926,
},
["Shadowstep Killer"] = {
109932,
109938,
},
["Assassin's Sight"] = {
109934,
109935,
},
["Item - Dragon Soul Legendary Daggers"] = {
109939,
109956,
109960,
},
["Destroy Pillar"] = {
109940,
},
["Shadows of the Destroyer"] = {
109941,
},
["Immune NPC"] = {
109942,
},
["Taste of Flesh"] = {
109943,
},
["Crystalline Geode"] = {
151112,
},
["Fury of the Destroyer"] = {
109949,
109950,
},
["Blazing Shadows"] = {
109969,
109970,
109980,
109988,
},
["Fire Dragon Soul"] = {
109971,
110065,
},
["Stay Out!"] = {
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
["Volatile Munitions"] = {
109985,
109986,
},
["Stable Munitions"] = {
109987,
},
["Asleep on the Job"] = {
109989,
},
["Launch Quest - The Calculator"] = {
109991,
},
["Veil"] = {
109992,
110002,
130705,
178888,
178892,
},
["Master Pit Fighter"] = {
109993,
120411,
},
["Pit Fighter"] = {
109994,
173455,
},
["Placeholder"] = {
109997,
109998,
453350,
},
["Rosary"] = {
109999,
110000,
},
["I am an Arcane Storage Unit"] = {
110005,
},
["Halthar's Defense"] = {
110006,
},
["High Shaman's Feint"] = {
110007,
},
["Corrupted Night Elf Eyes"] = {
110048,
},
["Gilneas Fail Teleport Cover"] = {
110059,
},
["Distract Demons Stationary"] = {
110082,
},
["Deck Fire Damage Periodic"] = {
110092,
},
["Memorial Flame"] = {
110093,
},
["Sabotaging"] = {
110097,
152744,
153064,
165603,
211643,
246520,
252164,
281102,
442595,
},
["Shadow Claw"] = {
110549,
},
["Shadows of Doubt"] = {
443436,
448560,
},
["Distract Demons 2"] = {
110100,
},
["Trigger Out of Bounds!"] = {
110104,
},
["Rope Grip"] = {
110108,
},
["Spawn Sha Manifestation"] = {
110109,
},
["Presence of Bramblestaff"] = {
110113,
},
["Mirror Image Aura (With Weapons)"] = {
110115,
},
["Dismiss Kang Bramblestaff"] = {
110116,
},
["Sha Nova"] = {
129886,
},
["Distract Demon Missile"] = {
110121,
},
["Falling"] = {
110122,
140936,
150875,
324199,
350544,
357080,
1284473,
},
["Mostrasz Falls Down Stairs"] = {
110124,
},
["Shattered Resolve"] = {
397928,
},
["Water of Youth"] = {
110126,
},
["See Wrathion in Combat Ring"] = {
110128,
},
["Time Travel"] = {
110134,
110135,
110136,
},
["Broadside"] = {
110153,
193356,
219015,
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
288214,
288223,
290242,
1239445,
},
["Jump Charge Dest"] = {
110159,
194000,
268593,
281430,
281431,
285890,
351891,
355946,
355952,
1245709,
},
["(DND) Tonk Target Tracker (ENEMY VEHICLE)"] = {
110162,
},
["Possessed by Sha"] = {
110164,
},
["Summon Red Hatchling"] = {
110172,
110573,
},
["Summon Green Hatchling"] = {
110174,
110354,
110459,
110572,
127148,
},
["Summon Blue Hatchling"] = {
110175,
110353,
110458,
110571,
127149,
},
["Slippery"] = {
110182,
126236,
169593,
169598,
239420,
253709,
253710,
253713,
257833,
257949,
318684,
318689,
338760,
404573,
424269,
},
["Got A Barrel On The Head"] = {
110183,
},
["Barrel Off"] = {
110184,
},
["Pop Tiny Bubble"] = {
110186,
},
["Tiny Bubble"] = {
110187,
},
["Tiny Bubbles"] = {
110188,
401322,
},
["Watery Shield"] = {
110189,
110190,
110198,
},
["Lesser Sha Spawn Visual"] = {
110204,
},
["Orphan Demon Cleanup"] = {
110205,
},
["Throw Banana"] = {
110216,
110217,
110220,
110221,
263700,
271645,
370998,
370999,
371043,
374095,
393945,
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
["Replace Red Serpent Egg"] = {
110237,
},
["Replace Green Serpent Egg"] = {
110238,
},
["Replace Blue Serpent Egg"] = {
110239,
},
["Banana Barrage"] = {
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
["Replace Serpent Egg"] = {
110242,
},
["Demon Marching Sound, Loop"] = {
110249,
},
["Sha Corrupted"] = {
110253,
},
["Corrupt Mind"] = {
110259,
114799,
},
["Attack Me [Do Not Translate]"] = {
110289,
},
["Burp"] = {
110296,
1266509,
},
["Noggenfogger Elixir [PH]"] = {
110298,
},
["Dampening"] = {
110310,
397766,
},
["Siphon Vitality"] = {
1256883,
1256887,
},
["Siphon Vitality (DND)"] = {
110315,
},
["Cheer Up, Yi-Mo: Outro Transition Trigger"] = {
110318,
},
["Shado-pan Vanish"] = {
110324,
110443,
110451,
110454,
},
["Shado-pan Smoke Bombs"] = {
110331,
110347,
110348,
},
["Cheer Up, Yi-Mo: Outro Transition Effect"] = {
110333,
},
["Summon Instructor Skythorn"] = {
110338,
111047,
},
["Grow Herb"] = {
110349,
},
["Summon Blue Egg"] = {
110350,
},
["Summon Green Egg"] = {
110351,
},
["Summon Yellow Egg"] = {
110352,
},
["Summon Yellow Hatchling"] = {
110355,
110460,
127147,
},
["Chuck Meat"] = {
110356,
},
["Mysterious Seed (DND)"] = {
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
["Zen Master Archaeology"] = {
110394,
},
["Summon Manifestation of Despair"] = {
110397,
},
["Zen Master Blacksmith"] = {
110398,
},
["Zen Master Enchanter"] = {
110401,
},
["Zen Master Engineer"] = {
110404,
},
["Zen Master First Aid"] = {
110408,
},
["Zen Master Fishing"] = {
110412,
},
["Zen Master Herbalist"] = {
110415,
},
["Zen Master Scribe"] = {
110418,
},
["Zen Master Jewelcrafter"] = {
110421,
},
["Zen Master Leatherworker"] = {
110424,
},
["Zen Master Tailor"] = {
110427,
},
["Barreling Along: Holding 3 Barrels"] = {
110429,
},
["Pass My GUID as Dot Variable"] = {
110432,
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
["Bassgut Breathing"] = {
110449,
},
["General Trigger (Override Points) Demon Creator"] = {
110452,
},
["Apply Directly to the Forehead: Sha Repossess Citizen"] = {
110453,
},
["Summon Hatchling"] = {
110457,
110569,
127146,
283159,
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
["Summon Bees"] = {
110480,
278895,
},
["Roof Jump"] = {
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
["Snap"] = {
110514,
194469,
201152,
271295,
},
["Dust Visual"] = {
110518,
},
["Corporeal Return"] = {
110536,
110537,
110544,
},
["Zhu's Despair: Summon Ken-Ken"] = {
110552,
},
["Summon Groundbreaker Brojai"] = {
110553,
},
["[DNT] Force Cast Tried to Fly"] = {
110556,
},
["Ball Toss Shadow"] = {
110560,
465281,
},
["Summon Survive Krasarang Ambush"] = {
110561,
},
["Juggler"] = {
110562,
114743,
114744,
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
465286,
},
["Missed the Ball!"] = {
110584,
465302,
},
["Shadow Area"] = {
110603,
110622,
},
["Summon Null Target"] = {
110605,
465307,
},
["Summon Manifestation of Despair Actor (Why So Serious?)"] = {
110606,
},
["Sad Rain Cloud"] = {
110613,
381714,
},
["Why So Serious?: Ken's Freakout"] = {
110616,
},
["Why So Serious?: See Ken's Cower"] = {
110620,
},
["Emote"] = {
110644,
131797,
154756,
227374,
465298,
},
["Deathwing Buffeted Animkit"] = {
110649,
},
["Stormstout Fu"] = {
110653,
},
["Zhu's Despair: Summon Yi-Mo"] = {
110654,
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
["Fleet Winds"] = {
110668,
},
["Cloud Ring"] = {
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
["Summon Green Serpent"] = {
110682,
110734,
110858,
110949,
110978,
111045,
},
["Riding Serpent"] = {
110699,
},
["Zhu's Despair: GT to Yi-Mo"] = {
110703,
},
["Kites"] = {
110723,
},
["Zhu's Despair: Yi-Mo Cured Credit"] = {
110729,
},
["Summon Blue Serpent"] = {
110733,
110857,
110948,
110977,
111044,
},
["Summon Red Serpent"] = {
110735,
110979,
111043,
},
["Summon Instructor Windblade"] = {
110736,
110875,
110976,
111042,
},
["Summon Rel'ara"] = {
110737,
},
["Ominous Presence"] = {
110740,
},
["Guide Rope"] = {
110749,
110757,
110759,
},
["Summon Hemet Nesingwary Jr."] = {
110751,
},
["Summon Hemet Nesingwary"] = {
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
["Throw Watermelon"] = {
110769,
110973,
},
["Watermelon in the Face!"] = {
110770,
},
["Squash in the Face!"] = {
110771,
},
["Throw Squash"] = {
110772,
},
["Pumpkin in the Face!"] = {
110773,
},
["Throw Pumpkin"] = {
110774,
},
["Deadly Veggies"] = {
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
219296,
251312,
261380,
417173,
},
["Shot in the Dark"] = {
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
["The Beast is Near"] = {
110845,
},
["Looping Sit Anim Kit (Special, Non-Meditating)"] = {
110846,
},
["Overcharged Soul"] = {
110852,
},
["Summon Yellow Serpent"] = {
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
["Placement"] = {
110876,
},
["Emote - 'GO'"] = {
110879,
},
["1st Place"] = {
110880,
},
["2nd Place"] = {
110881,
},
["3rd Place"] = {
110882,
},
["4th Place"] = {
110883,
},
["5th Place"] = {
110884,
},
["6th Place"] = {
110885,
},
["Exit Vehicle"] = {
110911,
301149,
325934,
332640,
338564,
344248,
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
["Charging Soul"] = {
110945,
},
["Track Master Auras"] = {
110951,
},
["Fanatical Strike"] = {
110956,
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
["Player Farm - Summon Ripe Green Cabbage"] = {
110970,
},
["Southern Fire Aura"] = {
110971,
},
["Summon Southern Fire Bunny"] = {
110972,
},
["Summon Doza"] = {
110974,
},
["Summon Dezco"] = {
110984,
},
["Summon Nala"] = {
110985,
},
["Summon Leza"] = {
110986,
},
["Summon Kang"] = {
110987,
},
["Summon Warpath"] = {
110999,
},
["Forcecast Summon Warpath"] = {
111000,
111001,
},
["Till Soil"] = {
111003,
115344,
},
["Ashweb Web"] = {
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
["Summon Leza's Voice"] = {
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
["Summon Elder Anli"] = {
111048,
},
["Summon Jenova"] = {
111049,
},
["Cherry Blossom Shower"] = {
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
["Summon Flowers"] = {
111092,
},
["Player Farm - Green Cabbage Planted"] = {
111105,
},
["Summon Ashweb Hatchlings"] = {
111106,
},
["Pass Judgment"] = {
111107,
},
["Rusty Watering Can"] = {
274501,
},
["Tended"] = {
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
["Harvest Green Cabbage"] = {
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
["Free Captive"] = {
111206,
170007,
170019,
170021,
170022,
170023,
172710,
172711,
172712,
172713,
312101,
},
["Frigid Grasp"] = {
111209,
111239,
111856,
279684,
279685,
},
["Anduin Skin Sea Snake"] = {
111214,
},
["Blades of Light"] = {
111215,
111216,
111394,
193108,
403664,
},
["Dragon's Reach"] = {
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
["Ice Wall"] = {
111231,
122443,
122449,
122450,
122451,
122482,
134587,
205161,
265041,
},
["Sprite Shrine"] = {
111235,
},
["Blindside"] = {
111240,
121153,
328085,
},
["Foo Dog State"] = {
111241,
},
["Phylactery Filled"] = {
111256,
},
["Rig to Explode"] = {
111260,
},
["Summon Explosives"] = {
111261,
},
["Throw Egg"] = {
111262,
111273,
141952,
1266874,
},
["Eat Small Egg"] = {
111265,
},
["Eat Medium Egg"] = {
111267,
},
["Punch Large Egg"] = {
111269,
},
["Deadly Squash"] = {
111270,
},
["Deadly Pumpkin"] = {
111272,
},
["Punch Trigger"] = {
111274,
},
["Blindfold"] = {
111276,
142221,
},
["Deadly Watermelon"] = {
111278,
},
["Summon Egg"] = {
111279,
161003,
},
["Summon Bird"] = {
111280,
},
["Attack Master"] = {
111302,
},
["Hold Small Egg"] = {
111313,
},
["Memorial Flame Impact"] = {
111314,
},
["Hold Medium Egg"] = {
111317,
},
["Heavy Armor"] = {
111323,
113959,
235614,
},
["Shield Barrier"] = {
111324,
},
["Dog Charge PH"] = {
111335,
},
["Draw Sha"] = {
111393,
111431,
},
["Roll Race Buff"] = {
111396,
},
["Burning Rush"] = {
137205,
175370,
176092,
176117,
201276,
202541,
202542,
},
["Calming Down"] = {
111406,
},
["Unflinching Resolve"] = {
111418,
},
["Fill Phylactery"] = {
111441,
},
["Speed Buff"] = {
111445,
277757,
},
["Summon Yoon"] = {
111466,
111536,
114602,
},
["Ice Steps"] = {
111524,
},
["Summon Western Fire Bunny"] = {
111525,
},
["Western Fire Aura"] = {
111526,
},
["Smoke From Fire Wide"] = {
111534,
},
["Summon Mung-Mung"] = {
111537,
114605,
131310,
},
["Summon Fung"] = {
111538,
114604,
131321,
},
["Summon Mudclaw"] = {
111539,
114603,
},
["Harvest Glade Glimmer"] = {
111543,
},
["Cancel Intro Aura"] = {
111545,
},
["Death's Grasp"] = {
111573,
},
["Fire Tome"] = {
111574,
},
["Hungry Dog"] = {
111578,
111581,
111582,
111589,
111598,
},
["Sha Explosion"] = {
111579,
111812,
114340,
129696,
135902,
},
["Sha Burning"] = {
111588,
},
["Shatter Soul"] = {
209980,
209981,
210038,
219811,
219814,
219818,
219819,
219820,
219821,
321126,
328955,
395043,
},
["Shatter Oubliette"] = {
111595,
},
["Ice Wrath"] = {
111610,
},
["Loot Pomfruit Ping"] = {
111625,
},
["Force Pomfruit"] = {
111626,
},
["Ink"] = {
111627,
185163,
314789,
},
["Wrack Soul"] = {
111637,
114658,
},
["Conjure Portal"] = {
111633,
114567,
},
["Bad Dog"] = {
111638,
},
["Chained"] = {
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
229367,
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
321309,
324708,
324709,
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
432223,
432231,
432232,
1224585,
},
["Blazing Soul"] = {
411008,
422067,
423530,
},
["Ink of Dreams"] = {
111645,
},
["Starlight Ink"] = {
111646,
},
["Angry Dog 1"] = {
111647,
},
["Angry Dog 2"] = {
111648,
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
["Summon Sabotaged Tank"] = {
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
["Smash!"] = {
111662,
111666,
313972,
333679,
333682,
333687,
433708,
},
["Tank Pulse"] = {
111663,
111664,
},
["Dog Fixate, Clear End"] = {
111665,
},
["Battering Headbutt"] = {
111668,
111671,
118685,
121468,
130772,
},
["Summon Books"] = {
111669,
141345,
141346,
205136,
},
["Resurrect Requirement"] = {
111672,
},
["Summon Toothrow Skulker"] = {
111675,
},
["The Great Water Hunt: Attack Player"] = {
111676,
},
["Siphoning Water Globule"] = {
111677,
},
["Summon Waterbite Creeper"] = {
111679,
},
["Summon Glade Pincher"] = {
111680,
},
["Vulnerability Visual"] = {
111682,
},
["Swirling Sunfire"] = {
111683,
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
["Summon Swarm Bringer"] = {
111702,
},
["Stake Checker"] = {
111703,
111704,
},
["Shadowy"] = {
111705,
244816,
278370,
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
154467,
156694,
160959,
181156,
181301,
182262,
230262,
287161,
287440,
},
["Bound Servant"] = {
111715,
231394,
231398,
},
["Bowmen Engulfing Mantid"] = {
111716,
111718,
},
["Dark Power"] = {
111719,
180054,
180238,
185105,
185106,
187484,
},
["Ping Haohan"] = {
111741,
},
["Call Reinforcements"] = {
111755,
167979,
167980,
192072,
192073,
196563,
},
["Call Reinforcments"] = {
111756,
},
["Songweaver's Charm"] = {
111760,
},
["Bowmen Engage"] = {
111763,
111767,
},
["Extract Sha"] = {
111764,
111806,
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
["Demonic Gateway"] = {
113895,
113896,
113899,
113900,
113904,
113942,
120729,
159326,
159720,
160035,
160036,
207940,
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
361652,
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
["Unbound"] = {
111772,
443938,
},
["Shadow Shiv"] = {
111773,
},
["Spirit Barrage"] = {
125621,
256873,
329754,
},
["Shadow Shiv Vehicle Aura"] = {
111776,
},
["Meat Explosion"] = {
111778,
111779,
111780,
130618,
130620,
130621,
130622,
144378,
151953,
151954,
151957,
},
["Gift Turn-In"] = {
111784,
},
["Summon Ox Cart, Two Statues -> Village, Uneventful"] = {
111788,
},
["Give Favorite Gift"] = {
111791,
},
["Give Food"] = {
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
["Give Gift"] = {
111797,
111802,
111816,
111818,
111822,
111824,
111903,
111905,
},
["Free Ride"] = {
111803,
},
["Summon Ash"] = {
111808,
},
["Forcecast Summon Ash"] = {
111811,
},
["Summon Lyalia"] = {
111814,
111833,
},
["Exalted"] = {
111820,
},
["Delivery Cart Start Trigger"] = {
111827,
},
["Spirit-Touched Water Effect Trial  01"] = {
111829,
},
["Darkmoon Card of Mists"] = {
111830,
},
["Summon Incursion Sentinel"] = {
111831,
111832,
},
["Forcecast Summon Incursion Sentinel"] = {
111834,
111835,
},
["Pack Instincts"] = {
111837,
111839,
},
["Pack Member"] = {
111838,
},
["Healthy"] = {
111840,
1240647,
},
["Refreshing Drink"] = {
111841,
1265140,
},
["Summon Vaeldrin"] = {
111843,
112872,
},
["Vaeldrin's Mind Vision"] = {
111844,
},
["Impale Disarm Self"] = {
111846,
},
["Retrieve Sword"] = {
111847,
},
["Cancel Impale"] = {
111848,
386952,
},
["Transfer Life"] = {
111849,
112853,
},
["Lightning Prison"] = {
244044,
},
["Loot Sparkles (Mod Aura Vision 2)"] = {
111851,
},
["Rusted Blade"] = {
222471,
},
["Darkmoon Card Creation"] = {
111857,
},
["Dead Sleep (Mushan)"] = {
111858,
},
["Pandaren Spirit Kill Credit"] = {
111893,
},
["Dog Food"] = {
111894,
113098,
113099,
},
["Tasty"] = {
111900,
122913,
},
["Tasty Taunt"] = {
111901,
},
["Inscribed Fan"] = {
111908,
},
["Inscribed Jade Fan"] = {
111909,
},
["Inscribed Red Fan"] = {
111910,
},
["Alynna's Report"] = {
111914,
},
["Stuffed"] = {
111916,
214573,
214574,
428642,
1297945,
},
["Rain Poppy Staff"] = {
111917,
},
["Inscribed Crane Staff"] = {
111918,
},
["Inscribed Serpent Staff"] = {
111919,
},
["Ghost Iron Staff"] = {
111920,
},
["Inscribed Tiger Staff"] = {
111921,
},
["Extinguishing"] = {
111961,
280301,
282068,
282188,
313149,
1234587,
},
["Blanche's Boomer Brew Power Bar"] = {
112038,
},
["Shadowpan Firework"] = {
112039,
112875,
},
["Brew"] = {
112040,
1235477,
1236299,
1240540,
1240542,
},
["Threatening Presence"] = {
112042,
134477,
},
["Runescroll of Fortitude III"] = {
112045,
},
["Summon Mogu Reaver"] = {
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
["Orb of Power"] = {
112055,
121164,
121175,
121176,
121177,
125344,
125345,
125346,
125347,
127959,
},
["Arcanic Oubliette Victim"] = {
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
["Summon Lilian Voss' Spirit"] = {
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
["Very Hungry Dog"] = {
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
["Set Glyph"] = {
112105,
124403,
},
["Glyph of Hawk Feast"] = {
112429,
115943,
},
["Glyph of Burning Anger"] = {
112430,
115946,
},
["Glyph of Crackling Tiger Lightning"] = {
112462,
125931,
},
["Glyph of Honor"] = {
112464,
125732,
},
["Glyph of Rising Tiger Kick"] = {
112466,
125151,
},
["Glyph of Fighting Pose"] = {
112469,
125872,
},
["Hawk Feast"] = {
115944,
},
["Burning Anger"] = {
115993,
},
["Spectral Guise"] = {
112833,
},
["Survival Ring Flame Area"] = {
112834,
},
["Survival Ring Flame Power Bar"] = {
112836,
},
["Summon Valley of Power Orb"] = {
112839,
},
["Vaeldrin's Infusion"] = {
112852,
},
["Sha-Struck"] = {
112855,
129572,
},
["Summon Wrathguard"] = {
159005,
184351,
},
["Shadowpan Firework Player Trigger"] = {
112876,
},
["Survival Ring Flame Success Credit"] = {
112877,
},
["Primal Nutriment"] = {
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
["Drain Blood"] = {
112896,
},
["Battle Ring"] = {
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
420519,
442634,
467623,
1227591,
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
292370,
292498,
292505,
},
["On Kill Proc"] = {
112907,
},
["Battle Ring Sanctuary"] = {
112909,
292465,
420518,
},
["+10 Victory Points!"] = {
112910,
},
["+3 Victory Points!"] = {
112912,
},
["+4 Victory Points!"] = {
112913,
},
["+5 Victory Points!"] = {
112914,
},
["Cancel Battle Ring"] = {
112915,
},
["Unsafe Passage: Arrow Visual"] = {
112916,
},
["Unarmored"] = {
112920,
116535,
153464,
},
["Summon Abyssal"] = {
157214,
157216,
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
},
["Unsafe Passage: Summon Ambusher C"] = {
112923,
},
["Unsafe Passage: Summon Ambusher D"] = {
112924,
},
["Summon Terrorguard"] = {
112926,
},
["Decapitating Strike"] = {
112930,
},
["Leave Vehicle"] = {
112953,
213544,
219926,
219951,
219952,
252132,
394722,
1283279,
1304679,
},
["Brew Spew"] = {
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
["Furlwind"] = {
112992,
112993,
},
["Eye of the Legion"] = {
172120,
172133,
},
["Scroll of Wisdom"] = {
112996,
},
["Unsafe Passage: Arrow Visual Until Canceled"] = {
113008,
},
["Nala's Report"] = {
113010,
},
["Give Dog Food Bucket"] = {
113019,
},
["Unsafe Passage: Summon Refugee A"] = {
113026,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 000"] = {
113027,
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
["Secret Serpent Pearl Inscription"] = {
127022,
},
["Secret Crane Wing Inscription"] = {
127023,
},
["Secret Tiger Claw Inscription"] = {
127021,
},
["Secret Tiger Fang Inscription"] = {
127020,
},
["Secret Ox Horn Inscription"] = {
127024,
},
["Unsafe Passage: Koro's Roll"] = {
113053,
},
["Mistwalking"] = {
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
["Summon Rell Nightwind"] = {
113088,
},
["Force Demon Creator to Script Cast Points 0"] = {
113093,
},
["Unsafe Passage: Cancel Ambusher A Aura"] = {
113096,
},
["Unsafe Passage: Cancel Ambusher B Aura"] = {
113097,
},
["Dogs to Location"] = {
113106,
},
["Sleeping Dog"] = {
113114,
},
["D'uuurps Cosmetic"] = {
113118,
},
["Create Brew"] = {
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
["Diminutive Cocoon"] = {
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
["Diving Helmet"] = {
113175,
119689,
203260,
264846,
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
["Hit Medicine: Injured Binan Warrior Healing Tracker"] = {
113311,
},
["Intensity"] = {
113315,
113316,
246163,
246164,
434254,
1264649,
},
["Search Glassfin Villager"] = {
113343,
},
["Passed Out Drunk"] = {
113351,
},
["Into the Wilds: Credit and Item"] = {
113352,
},
["Launch Quest - Regroup"] = {
113358,
},
["Book Burner"] = {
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
["Dissipation"] = {
113379,
121094,
195993,
195997,
},
["Portal Effect: Dawnblossom"] = {
113391,
},
["Harsh Lesson"] = {
113395,
113420,
113473,
124003,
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
["Heroic Defense"] = {
113436,
125574,
125575,
125576,
},
["Cosmetic - Monk Blackout Kick (State Only)"] = {
113443,
},
["Tainted by Anger"] = {
113468,
},
["Mushroom Grow"] = {
113499,
},
["Summon Hozu Warrior"] = {
113502,
},
["Jade Strike"] = {
126949,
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
["Summon Lo Flamelager"] = {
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
["Burning Books"] = {
113616,
373919,
390521,
},
["Force Cast - Refugee Camp Act II: Begin"] = {
113617,
},
["Refugee Camp Act II: Ping to Begin"] = {
113619,
},
["Cosmetic - Loot Sparkles (2.00)"] = {
113628,
113994,
115909,
450113,
1304234,
},
["Pickup Dust"] = {
113635,
113640,
},
["Staggering Shot"] = {
113642,
},
["Boneweaving"] = {
113647,
},
["Canopy Skitterer"] = {
113649,
},
["Hunter Commander Controller"] = {
113670,
113688,
},
["Grain Sack"] = {
113671,
130197,
},
["Drop Grain Sack"] = {
113681,
},
["Cindergut Burn"] = {
113684,
},
["Phylactery Destroyed"] = {
113685,
},
["Summon Woven Boneguard"] = {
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
["Fixated Leap"] = {
113708,
124112,
},
["Trapped in Silk"] = {
113715,
},
["Summon Hozu"] = {
113716,
113717,
113718,
},
["Helpful Faeries"] = {
113720,
114887,
},
["Staggering Shot Dummy"] = {
113725,
},
["Whirl of Illusion"] = {
113730,
113774,
113808,
114048,
115130,
231622,
},
["The Murksweats"] = {
113732,
},
["Spirit Shift"] = {
113735,
},
["Whitepaw Fist"] = {
113736,
},
["Whitepaw Stun"] = {
113738,
},
["Force Cast Summon"] = {
113743,
},
["Summon Ren"] = {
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
["Water Vortex"] = {
113762,
123807,
},
["Rusting"] = {
113763,
113765,
296077,
395755,
432098,
},
["Firestorm Kick"] = {
113764,
},
["Burn the Rope"] = {
113771,
},
["Puff of Smoke"] = {
113777,
234620,
},
["Empowered Summoning"] = {
113782,
303679,
},
["Riot Shield Throw"] = {
113783,
},
["Crocolisk Frag"] = {
113790,
},
["Throw Archery Target"] = {
113791,
},
["Crocolisk Transform"] = {
113793,
},
["Blessing of Water"] = {
113797,
},
["Water Sprite Channel"] = {
113798,
124134,
},
["Revitalize Nature"] = {
113804,
113805,
123836,
},
["Anti-Exploit Teleport"] = {
113817,
},
["Dissipate"] = {
113819,
137105,
137187,
142522,
143592,
248602,
251806,
255602,
256068,
258626,
261191,
280002,
280292,
1279148,
},
["Falcon Punch"] = {
113826,
401292,
401293,
},
["Summon Syra Alerage"] = {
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
["Perfect Shot"] = {
113845,
},
["Last Resort"] = {
113846,
209258,
},
["Slaughter the Weak"] = {
113847,
},
["Carrying Treasure"] = {
113863,
113874,
113875,
113876,
363697,
387070,
387082,
},
["Kunzen Ritual Ember"] = {
113864,
},
["Improved Bone Shield"] = {
113865,
374715,
},
["Flash Bang"] = {
160066,
195636,
},
["Kunzen Ritual Beam"] = {
113870,
},
["Rotating Spirits"] = {
113871,
113872,
},
["Remove Talent"] = {
113873,
127649,
127650,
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
["Kick Ember"] = {
113891,
},
["Taxi: Glassfin Village to Dawnblossom"] = {
113893,
},
["0 Green Charge"] = {
113930,
},
["0 Purple Charge"] = {
113931,
},
["Ready Cannon"] = {
113933,
},
["Carrying Treasure Cancel"] = {
113940,
},
["Create Stew"] = {
113950,
},
["Drop Gold"] = {
113951,
113954,
113956,
},
["Taking a Nap"] = {
113955,
},
["Inspire Crane Wing Defender"] = {
113958,
},
["Crane Temple - Transform to Haunt of Despair"] = {
113960,
},
["Wail of Despair Effect"] = {
113961,
},
["Pandaren Tea Set"] = {
113968,
},
["Pandaren Game Board"] = {
113971,
},
["Twin Stein Set of Brewfather Quan Tou Kuo"] = {
113972,
},
["Walking Cane of Brewfather Ren Yun"] = {
113973,
},
["Empty Keg of Brewfather Xin Wo Yin"] = {
113974,
},
["Carved Bronze Mirror"] = {
113975,
},
["Gold-Inlaid Porcelain Funerary Figurine"] = {
113976,
},
["Apothecary Tins"] = {
113977,
},
["Pearl of Yu'lon"] = {
113978,
},
["Standard of Niuzao"] = {
113979,
},
["Umbrella of Chi-Ji"] = {
113980,
},
["Spear of Xuen"] = {
113981,
},
["Manacles of Rebellion"] = {
113982,
},
["Cracked Mogu Runestone"] = {
113983,
},
["Terracotta Arm"] = {
113984,
},
["Petrified Bone Whip"] = {
113985,
},
["Thunder King Insignia"] = {
113986,
},
["Edicts of the Thunder King"] = {
113987,
},
["Iron Amulet"] = {
113988,
},
["Warlord's Branding Iron"] = {
113989,
},
["Mogu Coin"] = {
113990,
},
["Worn Monument Ledger"] = {
113991,
},
["Quilen Statuette"] = {
113992,
},
["Anatomical Dummy"] = {
113993,
},
["CLICK ME!"] = {
113995,
},
["Bone Spike"] = {
113999,
321654,
321756,
339642,
339647,
339650,
339652,
1305703,
1305705,
1305767,
1305768,
},
["Jolt"] = {
277164,
},
["Piercing Throw"] = {
114004,
114017,
114020,
114021,
114086,
114087,
},
["Deep Bellow"] = {
114006,
},
["Slash Armor"] = {
114011,
},
["Anticipation"] = {
114015,
344994,
},
["Bull Rush"] = {
114016,
114019,
114031,
174460,
178948,
187406,
255654,
255723,
306398,
309655,
309659,
314371,
356457,
356458,
},
["Shroud of Concealment"] = {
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
["Toss Statue"] = {
114022,
},
["Vicious Wound"] = {
114026,
115774,
140274,
334960,
368651,
},
["Houndmaster Controller Aura"] = {
114027,
},
["Oubliette Fatigue"] = {
114034,
},
["Houndmaster Controller, Dog Pause"] = {
114036,
},
["Wearing Qu Mo Mask"] = {
114037,
},
["Exorcising Manifestation of Anger"] = {
114040,
},
["Houndmaster Controller, Transition Pause"] = {
114041,
},
["Houndmaster Controller, Death Pause"] = {
114042,
},
["Clear Voids"] = {
114055,
},
["Bloody Mess"] = {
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
["Flag Tracking Quest"] = {
114063,
118463,
234985,
267190,
278028,
286719,
298959,
299135,
300760,
302637,
302967,
302968,
302969,
302970,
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
["Wash Yak"] = {
114067,
},
["Force Cast Wash Yak"] = {
114068,
},
["Post Haste"] = {
114071,
1285160,
},
["Fresh Pine Scent"] = {
114072,
},
["Bone Cosmetic"] = {
114076,
114077,
},
["HUGE, SHARP TEETH!"] = {
114078,
114080,
114109,
},
["Bone Whirlwind"] = {
114079,
},
["Vicious Streak"] = {
114085,
},
["Windlash"] = {
114089,
},
["Windlash Off-Hand"] = {
114093,
},
["Summon Yak"] = {
114096,
306530,
306559,
},
["Soul of the Forest"] = {
114107,
158476,
158477,
158478,
},
["Summon Hijacked Yak"] = {
114115,
},
["Cosmetic - Rope (Breath -> LeftHand, Demon Creator)"] = {
114116,
},
["Monkey Tantrum"] = {
114117,
114140,
},
["Quest - Jade Forest (Gauging Our Progress: Shokia Credit)"] = {
114127,
},
["Quest - Jade Forest (Gauging Our Progress: Kiryn Credit)"] = {
114136,
},
["Yak Attack"] = {
114137,
},
["Quest - Jade Forest (Gauging Our Progress: Rivett Credit)"] = {
114138,
},
["Boiling Bloodthirst"] = {
114141,
114148,
114155,
},
["Erupting Pool of Anger"] = {
114146,
},
["Power Charge"] = {
114147,
},
["Slap Slap"] = {
114149,
},
["Abandon Quest Spell"] = {
114151,
},
["Unbreakable Spirit"] = {
114154,
1256763,
1256765,
},
["Summon Jombo Exposition"] = {
114156,
},
["Light's Hammer"] = {
122773,
135517,
158402,
158411,
158412,
215382,
215383,
},
["Studying"] = {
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
1243844,
1258394,
1294802,
1294816,
},
["Quest - Jade Forest (Gauging Our Progress: Riko Credit)"] = {
114161,
},
["So Much Fury: Pool of Fury 01"] = {
114167,
},
["Summon Anointed Yak Herd"] = {
114169,
114501,
},
["Yak Herder"] = {
114171,
114534,
},
["Pool of Anger"] = {
114172,
},
["Despawn Anointed Yak Herd"] = {
114173,
},
["Clotting"] = {
114176,
},
["Meat Graft Death"] = {
114177,
},
["Meat Graft"] = {
114178,
},
["Flesh Horror Suicide"] = {
114179,
},
["So Much Fury: Pool of Anger 04"] = {
114180,
},
["Scarlet Protection"] = {
114219,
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
["Carry Jade"] = {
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
["So Much Fury: Cosmetic Shadowbolt to Fury Leviathan"] = {
114204,
},
["Skull Banner"] = {
114206,
385348,
385377,
},
["Taxi: Serpent's Spine to Statue Top"] = {
114210,
},
["Taxi: Statue Top to Serpent's Spine"] = {
114211,
},
["Bucking"] = {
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
["Jade Delivery"] = {
114233,
},
["Binan Village: Area Trigger G Talk Controller Aura"] = {
114240,
},
["Death Blossom"] = {
114241,
114242,
119887,
119888,
119890,
119944,
119945,
215763,
219196,
},
["Binan Village: Area Trigger Apothecary Talk Controller Aura"] = {
114244,
},
["Cosmetic Channel"] = {
114252,
151839,
225782,
231433,
1225822,
1252439,
1252446,
1255201,
1267034,
1271695,
1271696,
1271697,
},
["Pre-Battle Meditation Initialize"] = {
114253,
},
["Class Dismissed"] = {
114254,
},
["Kun-Lai Pass: Area Trigger Commander Talk Controller Aura"] = {
114256,
},
["Call Dog"] = {
114259,
114260,
114390,
},
["Jinyu Mere: Area Trigger Questgivers Talk Controller Aura"] = {
114261,
},
["Reanimate Corpse"] = {
114262,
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
["Boss Hungry Dog"] = {
114265,
},
["Summon Essence of Sha"] = {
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
["Treant Form"] = {
176295,
201171,
},
["Hopper Anim Replacement Set"] = {
114284,
},
["Vile Obscenity"] = {
114285,
},
["Blinking Explosion Cosmetic"] = {
114287,
114289,
},
["Plant Munitions"] = {
114288,
},
["Blinking Explosion Fuse"] = {
114290,
},
["Summon Battle Goat"] = {
114292,
114294,
},
["Gravity Well Pet Trigger"] = {
114293,
},
["Tesla Arcs"] = {
114298,
114303,
114304,
},
["Astral Form"] = {
114302,
},
["Cosmetic - Stunned Sleep (Sleep Anim with Stun Head)"] = {
114305,
},
["Sha Haunt Missile Impact"] = {
114306,
},
["Sha Missile"] = {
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
["Oracle Board"] = {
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
["Wipeout!"] = {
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
["Wasted"] = {
114370,
},
["Summon Pao 01"] = {
114375,
},
["Pa Pao Transform 01"] = {
114383,
},
["Flameborn"] = {
114384,
114447,
},
["Carbonation"] = {
116162,
116164,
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
["Fiery Candlestick"] = {
114399,
},
["Black Candle"] = {
114400,
114412,
114473,
},
["Binan Village: Area Trigger Admiral Taylor Talk Controller Aura"] = {
114402,
},
["Void Tendrils"] = {
131037,
131038,
245049,
369063,
},
["Binan Village: Area Trigger General Nazgrim Talk Controller Aura"] = {
114405,
},
["Rising Flame"] = {
114410,
114435,
},
["Spider Mites"] = {
114418,
},
["Meditation Beam"] = {
114420,
},
["Pei-Back: GT to Huanying"] = {
114421,
},
["Weedkiller"] = {
114427,
},
["Weedwhacker"] = {
114429,
},
["Growing the Farm"] = {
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
["Throw Candle"] = {
114439,
211956,
},
["Pei-Back: GT to Pei-Zhi"] = {
114440,
},
["Hurled Dynamite"] = {
114443,
},
["Cosmetic - Smoking Corpse (Chest)"] = {
114444,
},
["Rising Flame Visual 2"] = {
114445,
114446,
},
["Tummy Trouble"] = {
114448,
},
["Dancing Blades"] = {
114449,
391683,
391688,
458120,
458125,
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
["Blade Barrage"] = {
114456,
217221,
217222,
217226,
221866,
221867,
221876,
222670,
257870,
257871,
280293,
280295,
},
["Suspicious Footprints Identified"] = {
114457,
},
["Fizzy Bubbles"] = {
114458,
114459,
},
["Wall of Suds"] = {
114467,
},
["Sudsy"] = {
114468,
114470,
},
["Crabs"] = {
114471,
},
["Bladed Bastion"] = {
114472,
114476,
},
["Dashing Smile"] = {
114480,
},
["Idle Anim Dummy"] = {
114485,
},
["Working"] = {
114486,
186310,
189193,
263194,
446029,
453055,
1227346,
1278125,
1297042,
},
["Flying Kick Targeting"] = {
114495,
},
["Grab Carriage"] = {
114496,
},
["Glassfin Village War Prep"] = {
114497,
},
["Tiger Bomb Interact Summon"] = {
114499,
},
["Weed War II: Training Complete"] = {
114503,
},
["Jump On Marmot"] = {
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
["Insect Swarmed"] = {
114512,
},
["[DNT] Quest Complete: A Fizzy Fusion TRACKER"] = {
114513,
},
["Summon Lost Dog"] = {
114514,
},
["The Burlap Blessing"] = {
114516,
},
["Pest Problems"] = {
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
["Travel Incense"] = {
114535,
},
["Essence of Grummle"] = {
114536,
},
["[DNT] Quest Complete: Fun for the Little Ones TRACKER"] = {
114539,
},
["Burlap Trail Ambush pull"] = {
114544,
},
["Hopper Summoner (Hammer)"] = {
114553,
114554,
},
["Summon Guard Dog"] = {
114555,
},
["Purgatory"] = {
114556,
123982,
235308,
},
["Totemic Storm"] = {
114562,
},
["Tank Target Summon Trigger"] = {
114563,
},
["Tank Target Summon"] = {
114564,
},
["War Engine's Sights"] = {
114570,
},
["Pest Problems: Training Complete"] = {
114575,
},
["Throw Melon"] = {
114576,
114593,
294510,
},
["Summon Melon"] = {
114577,
},
["Burning Scroll"] = {
114580,
127403,
},
["Teleport to Scenario Start"] = {
114583,
319055,
},
["Dusty Spot"] = {
114584,
},
["Yoon's Poison"] = {
114586,
},
["Fung's Kite"] = {
114587,
},
["Lightning Channel [BACKUP]"] = {
114588,
},
["Use Melon"] = {
114590,
},
["Gauntlet Spell"] = {
114595,
},
["Clear Gauntlet Spell"] = {
114596,
},
["Master Shang Xi's Offering"] = {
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
["Create The Master's Flame"] = {
114611,
},
["The Master's Flame, Cosmetic"] = {
114613,
},
["Silversage Incense"] = {
114618,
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
["Create Lolo Lio's Payment"] = {
114628,
},
["Money Matters: Threatening Stance"] = {
114630,
},
["Farmhand Freedom: Summon Yaungol Overseer"] = {
114631,
},
["Healing Incense"] = {
114632,
167281,
410250,
},
["Enraging Incense"] = {
114633,
},
["Sha Can Awe: Summon Anduin Guardian"] = {
114640,
132342,
},
["Aura of Hope"] = {
114644,
},
["Receive Forest Remedy"] = {
114649,
},
["Burst of Hope"] = {
114651,
},
["Lost Hen"] = {
114652,
},
["Round 'Em Up: Interaction Spell"] = {
114653,
},
["Captured Yak"] = {
114661,
},
["Blanche's Elixir of Replenishment"] = {
121951,
122076,
},
["Round 'Em Up: Area Trigger Dummy"] = {
114665,
},
["Deliver Lost Hen"] = {
114667,
},
["Pick Up Chicken"] = {
114668,
},
["Dunk Amorous Rooster"] = {
114669,
},
["Amorous Rooster"] = {
114670,
},
["Kick Wild Chicken"] = {
114671,
},
["Wild Prairie Chicken"] = {
114672,
},
["Chicken Jump"] = {
114673,
},
["Expose Disguised Marmot"] = {
114676,
},
["Disguised Marmot"] = {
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
["Acid Bomb"] = {
114697,
115110,
115455,
115457,
},
["Summon Amberleaf Troublemaker"] = {
114698,
},
["Cosmetic - Chef's Hat visual for Yaungol"] = {
114707,
},
["Forcecast Summon Amberleaf Troublemaker"] = {
114710,
},
["Stamina Buff"] = {
114713,
},
["Grilled Plainshawk Leg"] = {
114714,
},
["Apple-Berry Hooch"] = {
114715,
},
["Crit Buff"] = {
114721,
160292,
},
["Mastery Buff"] = {
114722,
1245513,
},
["Vehicle: Hide Self and Passengers (Invis 1)(Broke)"] = {
114723,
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
["Disable Gift Dailies"] = {
114741,
},
["Brewback"] = {
114742,
},
["Snatch Master's Flame"] = {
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
["Master Healing Potion"] = {
114752,
},
["Desecrated Oil"] = {
114761,
127562,
},
["Transmute: River's Heart"] = {
114766,
},
["Transmute: Wild Jade"] = {
114767,
},
["Master Mana Potion"] = {
114775,
},
["Transmute: Vermilion Onyx"] = {
114776,
},
["Transmute: Imperial Amethyst"] = {
114777,
},
["Transmute: Sun's Radiance"] = {
114778,
},
["Potion of Luck"] = {
114779,
135855,
},
["Transmute: Living Steel"] = {
114780,
},
["Transmute: Primal Diamond"] = {
114781,
},
["Transmute: Trillium Bar"] = {
114783,
},
["Transmute: Primordial Ruby"] = {
114784,
},
["Summon Tuffi"] = {
114788,
},
["Crybaby Tears"] = {
114791,
},
["Pandaren Rake"] = {
114796,
},
["Polyformic Acid Potion"] = {
114800,
124293,
124294,
124295,
124934,
},
["Aerialist's Kick"] = {
114805,
},
["Blazing Fists"] = {
114807,
},
["Shen-zin Su's Turtle Head Emerged"] = {
114825,
},
["Cancel Uniform"] = {
114839,
},
["Round 'Em Up: Flavor Yak Rope Channel"] = {
114840,
255536,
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
["Potion of Brutish Force"] = {
114874,
},
["Fuel Barrel"] = {
114875,
},
["Archery Target Dummy Ride Vehicle"] = {
114878,
},
["Hawk Rend"] = {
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
["See Shen-zin Su's Turtle Head Look Left"] = {
114892,
},
["Stone Bulwark"] = {
164597,
166584,
169732,
395871,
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
["Running"] = {
114907,
},
["Speed of the Tiger"] = {
114909,
},
["Chow Farmstead: Area Trigger Farmer Chow Talk Controller Aura"] = {
114912,
},
["Breakin' Stuff"] = {
114914,
},
["Serpent's Spine Post Apacolypse"] = {
114926,
},
["Cosmetic Earthquake (10s)"] = {
114928,
},
["Bloating Brew"] = {
114929,
},
["Bubbling Brew"] = {
114931,
},
["Yeasty Brew"] = {
114932,
},
["Sudsy Brew"] = {
114933,
119418,
},
["Fizzy Brew"] = {
114934,
},
["The Burlap Resolve"] = {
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
["Healing Tide"] = {
127942,
143477,
143478,
145556,
145557,
146726,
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
["Pile of Corpses"] = {
114951,
},
["Light Incense"] = {
114957,
1270474,
},
["Freeze Anim (Combat Wound)"] = {
114958,
},
["Freeze Anim (Stun)"] = {
114959,
},
["Player Farm - Tutorial Quest - Getting the Seeds"] = {
114968,
},
["Animated"] = {
114969,
124338,
205650,
208870,
},
["A Zandalari Troll?: Soulraiser's Channel"] = {
114970,
},
["Tiger Bomb Target Picker"] = {
114981,
},
["Gale Winds"] = {
123633,
417368,
},
["Nature's Wrath"] = {
207674,
372381,
470478,
474150,
},
["Summon Gripping Hatred"] = {
115002,
},
["Hozen Rage"] = {
115006,
},
["Chi Torpedo"] = {
115008,
118600,
118601,
119085,
119539,
},
["Focus Energy"] = {
115009,
115433,
},
["Grip of Hate"] = {
115010,
},
["Picking Up Packer Pack"] = {
115011,
},
["Packer Interact"] = {
115012,
},
["Swamp Smash"] = {
115013,
},
["Deadly Spores"] = {
115016,
},
["Swamp Gas"] = {
116560,
135495,
},
["Charged Touch"] = {
115020,
1236132,
1236161,
1236277,
1241242,
},
["Tap Oil"] = {
117812,
117814,
},
["Mount Form"] = {
115034,
},
["Golden Verming Caught"] = {
115038,
},
["Earth Shattering"] = {
115039,
},
["Hozen Strike"] = {
115041,
},
["Mogujia: Area Trigger Bao Jian Talk Controller Aura"] = {
115042,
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
["Gorge"] = {
115054,
115056,
126924,
126925,
134554,
134555,
314488,
443336,
443342,
443361,
443511,
450042,
450532,
1262579,
1262581,
1262637,
1307098,
1307144,
},
["Explosive"] = {
155612,
412653,
469987,
1239166,
},
["Boomer Brew Strike"] = {
115058,
115075,
},
["Player Farm - Tutorial Summon Ripe Cabbage"] = {
115061,
},
["Harvest EZ-Gro Green Cabbage"] = {
115063,
},
["Player Farm - Tutorial Crop Loot - Tutorial Cabbage"] = {
115067,
},
["Insta-Gib"] = {
115068,
},
["Stagger"] = {
115069,
124255,
322522,
},
["A Zandalari Troll?: Ribbon of Souls Fountain"] = {
115071,
},
["Expel Harm"] = {
322102,
322104,
},
["Ferocious Claw"] = {
115083,
},
["Mount Speed Mod: 40% Ground Speed"] = {
115084,
},
["Player Farm - Criteria Debug - 00 All Untilled Soil"] = {
115089,
},
["Lashing Out in Fear"] = {
115093,
},
["Summon Manifestation of Fear"] = {
115094,
},
["Siphon Water"] = {
115097,
124667,
},
["Chi Wave"] = {
450380,
450391,
},
["Blanche's Boomer Brew Power Button"] = {
115101,
},
["Summon Shazboodle Exposition 001"] = {
115102,
},
["Summon Experienced Guide"] = {
115115,
},
["Raise Fallen Crusader"] = {
115139,
},
["Creature Spawner - Flying Mantids"] = {
115141,
115142,
},
["Panda Archer Instakill Flying Mantid"] = {
115146,
128514,
},
["Summon Empowering Spirits"] = {
115147,
},
["Summon Spirits Visual Periodic"] = {
115149,
},
["Summon Spirits Effect"] = {
115150,
154272,
},
["Renewing Mist"] = {
1242480,
},
["Empowering Spirit"] = {
115157,
},
["Spinning Slice"] = {
115160,
115161,
},
["Permanent Feign Death (Drowned Anim Kit + Stun)"] = {
115162,
},
["Corrupted Waters"] = {
115165,
117217,
117227,
239503,
},
["See Momo at Serpent's Spine"] = {
115171,
},
["Soothing Mist"] = {
260170,
344239,
},
["Zen Meditation"] = {
328682,
},
["Taxi Spline - Serpent's Spine to VotFW"] = {
115177,
},
["Momo Appears"] = {
115179,
},
["Dizzying Haze"] = {
115180,
116330,
118022,
},
["Claw Barrage"] = {
115183,
},
["Fear Sphere"] = {
115188,
},
["Force Cast See Momo"] = {
115200,
},
["Monkey Idol Ritual Beam"] = {
115201,
115572,
115699,
},
["Fortifying Brew"] = {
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
["Sacrifice Hozen Shaman"] = {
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
["Fear Spheres"] = {
115211,
},
["Tendon Slice"] = {
115217,
},
["Hydrolance Precast"] = {
115220,
},
["Summon Refugee"] = {
115221,
115223,
115230,
115267,
115285,
},
["Disoriented"] = {
115226,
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
["Empower Zombie"] = {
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
["Corrupt Kunchon"] = {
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
254267,
254273,
349138,
388314,
},
["Lay Egg"] = {
115254,
134367,
255505,
},
["Empower Zombie Transform"] = {
115258,
},
["Lay Eggs"] = {
115259,
255516,
367469,
367473,
368265,
},
["Monkey Idol: Summon Hozen 002"] = {
115260,
},
["Monkey Idol: Summon Hozen 003"] = {
115261,
},
["Consume Young"] = {
115263,
115280,
},
["Spear Fish - Miss"] = {
115264,
},
["Caravan Cart Start Trigger"] = {
115265,
},
["Coffer of Forgotten Souls"] = {
115272,
},
["Ox Cart Barrels"] = {
115283,
},
["Energizing Elixir"] = {
115288,
},
["Swirlies"] = {
115292,
},
["Emerge From Snow - Kun Lai"] = {
115293,
},
["Mana Tea"] = {
115294,
115867,
115869,
173330,
197908,
459636,
},
["Guard"] = {
115295,
128849,
171452,
173343,
263060,
263063,
272880,
1249564,
1298064,
1304368,
1313549,
1319915,
1319916,
1324281,
},
["Evict Soul"] = {
115299,
115304,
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
["Ironskin Brew"] = {
115308,
322119,
},
["Evicted Soul"] = {
115309,
},
["Revival"] = {
356722,
},
["Summon Jade Serpent Statue"] = {
395487,
},
["Summon Black Ox Statue"] = {
115315,
163178,
},
["Despawn All Passengers"] = {
115318,
},
["Throwing Star"] = {
115319,
},
["Throwing Stars"] = {
115320,
125512,
},
["Player Farm - Tutorial Area Aura"] = {
115322,
},
["Tail Slap"] = {
115326,
131626,
},
["Player Farm - Tutorial Summon Untilled Soil"] = {
115327,
},
["Player Farm - Tutorial Summon Parched Cabbage"] = {
115329,
},
["Player Farm - Tutorial Summon Tilled Soil"] = {
115331,
},
["Player Farm - Tutorial Summon Growing Cabbage"] = {
115333,
},
["Summon Ji"] = {
115335,
115336,
115494,
117597,
118500,
120749,
},
["Summon Jojo"] = {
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
["Move Speed Decrease"] = {
115348,
115349,
},
["Fixate Anger"] = {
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
["Feral Claw"] = {
115355,
385824,
},
["Windstrike"] = {
115356,
115357,
1223950,
},
["Mischief"] = {
115358,
},
["Summon Mogu Assassin"] = {
115359,
115384,
},
["Windstrike Off-Hand"] = {
115360,
},
["In Tents Channeling: Shield Generator"] = {
115367,
},
["Quiet Suicide"] = {
115372,
149421,
163832,
167319,
173279,
177623,
186875,
204576,
241441,
241442,
245885,
257510,
257511,
257520,
257521,
257523,
257524,
258045,
258046,
265245,
265246,
283087,
283089,
290407,
291103,
291104,
291259,
291260,
298149,
325159,
328036,
328041,
331371,
339099,
344817,
346363,
349877,
349878,
349897,
352307,
352313,
352314,
361529,
361530,
361637,
362335,
362340,
362923,
363745,
363747,
366579,
373122,
373125,
456524,
1245160,
1245162,
1249819,
1250955,
1256755,
1256758,
1289091,
},
["Player Farm - Criteria Debug - All Tutorial Untilled"] = {
115383,
},
["Tutorial Tended"] = {
115387,
},
["Peck"] = {
115388,
119594,
121908,
134537,
162921,
171186,
222179,
229126,
255975,
256498,
258823,
265347,
316974,
331044,
331046,
340798,
355664,
377344,
392322,
394628,
429803,
1243939,
1244958,
1250996,
1264402,
},
["Darting Carp Death"] = {
115389,
},
["Player Farm - Criteria Debug - All Tutorial Parched"] = {
115390,
},
["Player Farm - Criteria Debug - All Tutorial Growing"] = {
115391,
},
["Summon Mogu Marauder"] = {
115395,
},
["Black Ox Brew"] = {
115399,
},
["Summon Mogu Deathcaller"] = {
115400,
},
["Ji-Lu's Cart Supplies"] = {
115402,
},
["Cancel Necrotic Pact"] = {
115406,
},
["Shadow Curtain"] = {
115407,
},
["Shadow Curtain Stalker Cosmetic"] = {
115409,
},
["Gale Force"] = {
261825,
263776,
263777,
263778,
263779,
376467,
376475,
376755,
376760,
376767,
451580,
1276798,
1289059,
1292460,
1315239,
1327777,
},
["Trigger Hermit Hut NPCs"] = {
115420,
},
["Shan'ze Spirit Apparition"] = {
115423,
115434,
115439,
},
["Summon He Softfoot"] = {
115424,
126846,
127673,
},
["Summon Mandori Door"] = {
115426,
},
["Krastinovian Achievement Spell"] = {
115427,
},
["Focus Energy Aura Canceller"] = {
115429,
},
["Cosmetic - Red Arrow"] = {
115431,
},
["Summon Pei-Wu Door"] = {
115435,
},
["Savage Cleave"] = {
115436,
265019,
},
["Mandori Gate Entrance Credit"] = {
115442,
},
["Pei-Wu Gate Entrance Credit"] = {
115443,
},
["Lilian Voss Achievement Spell"] = {
115444,
},
["Ji-Lu's Cart"] = {
115445,
},
["Release Old Poot Poot"] = {
115452,
116424,
},
["It Does You No Good In The Keg: Holding 8 Kegs"] = {
115454,
},
["It Does You No Good In The Keg: Holding 6 Kegs"] = {
115461,
},
["It Does You No Good In The Keg: Holding 4 Kegs"] = {
115462,
},
["It Does You No Good In The Keg: Holding 2 Kegs"] = {
115463,
},
["Healing Sphere"] = {
224863,
386057,
},
["Summon Ji-Lu's Cart"] = {
115468,
},
["Mount Neverrest Cart Caravan"] = {
115475,
},
["Get Moving"] = {
115479,
123733,
154955,
},
["Malice"] = {
115482,
147229,
},
["Infested!"] = {
115483,
},
["Player Farm - Summon Infested Green Cabbage"] = {
115484,
},
["Wiggling"] = {
115489,
203324,
203325,
},
["Player Farm - Summon Wiggling Green Cabbage"] = {
115490,
},
["Summon Hermit Hut NPCs"] = {
115491,
},
["In Tents Channeling: Jilvici Fire Beam"] = {
115499,
},
["Grab Wiggling Crop"] = {
115503,
203311,
},
["Start Quest"] = {
115508,
234651,
336364,
345901,
},
["Thundering Fist"] = {
455250,
},
["Shan'ze Spirit Trap"] = {
117741,
},
["Release Sherpen"] = {
115512,
},
["Player Farm - Wiggling Demon Ping"] = {
115513,
},
["Summon Ji-Lu's Yaks"] = {
115514,
},
["Prickly Puffer Death"] = {
115516,
},
["Incapacitating Leap"] = {
115517,
115521,
},
["Player Farm - Summon Voracious Virmen"] = {
115518,
},
["Wiggling Effect"] = {
115520,
},
["Frenzied Spirit"] = {
115523,
115524,
115542,
115570,
},
["Wiggling Trigger Aura"] = {
115525,
},
["Summon Ji-Lu's Yak 2"] = {
115526,
},
["Prickly Puffer Flee"] = {
115527,
},
["Spike Chain"] = {
115534,
138142,
},
["Cosmetic - Ball & Chain"] = {
115533,
},
["Summon Mogu Ambusher"] = {
115538,
},
["Pandaren Prisoners: Interaction Spell"] = {
115540,
},
["Yaks Get Moving"] = {
115541,
},
["Unbalancing Strikes"] = {
115545,
},
["Provoke"] = {
115546,
116189,
118635,
173338,
196727,
202517,
204181,
209892,
},
["Quilen Rage"] = {
115561,
},
["Kick the Monkey"] = {
115562,
},
["Player Farm - Wiggling Crop Complete Script Cast"] = {
115563,
},
["Despawn Visual"] = {
115564,
187968,
201956,
},
["Player Farm - Wiggling Crop Complete"] = {
115566,
},
["Monkey Idol: Explode Idol 004"] = {
115567,
},
["Explode Statue Demon Creator Forcecast"] = {
115568,
},
["Player Farm - Crop Appears Poof"] = {
115571,
},
["Summon Shado-Pan Scout"] = {
115577,
},
["Flash of Steel"] = {
115579,
115581,
115582,
115614,
115615,
115616,
115617,
115627,
115629,
268352,
268355,
268356,
268357,
268359,
268373,
268408,
},
["Creature - Snow Visual on Cart"] = {
115584,
},
["Trigger Snow Visual"] = {
115585,
},
["Launch Friend"] = {
115587,
},
["Alluring"] = {
115588,
260160,
},
["Player Farm - Summon Alluring Cabbage"] = {
115589,
},
["Summon Mantid Colossus"] = {
115590,
},
["Guard Alluring Crop"] = {
115591,
},
["Inside the Bug"] = {
115592,
},
["Player Farm - Summon Swooping Plainshawk"] = {
115594,
},
["Player Farm - Alluring Demon Ping"] = {
115595,
},
["Player Farm - Alluring Crop Complete Script Cast"] = {
115596,
},
["Player Farm - Alluring Crop Complete"] = {
115597,
},
["Hit Mogu in the Face"] = {
115600,
},
["Summon Hozen Fighter"] = {
115601,
},
["The Savior of Stoneplow: Bug Death"] = {
115603,
},
["The Savior of Stoneplow: Eye Injury"] = {
115608,
},
["Summon the Other Shazboodle"] = {
115609,
},
["Tidemist Pounce"] = {
115619,
115620,
},
["Claiming Waters"] = {
115622,
},
["Sprain"] = {
115623,
},
["Jin'yu Corpse Cosmetic"] = {
115624,
},
["Weakened Defenses"] = {
115630,
159709,
167179,
418755,
},
["Mastery: Combo Strikes"] = {
115636,
},
["Unstable Energy Cosmetic"] = {
115637,
},
["Salivate"] = {
115639,
441517,
441519,
},
["CSA Area Trigger Dummy Timer Aura, Self"] = {
115644,
118501,
},
["Launch Quest - Silverback Payback"] = {
115653,
},
["Razor Teeth"] = {
115656,
115657,
126922,
170373,
},
["Waving"] = {
115658,
213360,
},
["Barrels of Fun: Explosion Check"] = {
115659,
},
["Spiced Punch"] = {
115660,
},
["Greenstone Shards"] = {
115661,
115662,
115663,
117761,
117762,
},
["Barrels of Fun: Eastern Oil Rig Kill Credit"] = {
115669,
},
["Monkey Idol: Abandon"] = {
115671,
},
["Animal Pillar Weapon"] = {
115672,
},
["Boundless Conviction"] = {
115675,
},
["Dashing Strike"] = {
115676,
115704,
115735,
115736,
115739,
115769,
120789,
120794,
120800,
120807,
120813,
122329,
122519,
122520,
220470,
220471,
261528,
261529,
351567,
433821,
},
["Dragon Punch"] = {
115680,
},
["Barrels of Fun: Oil Gusher"] = {
115683,
},
["Barrels of Fun: Eastern Oil Rig Cosmetic Aura"] = {
115684,
},
["Barrels of Fun: Cosmetic Phasing Area Check"] = {
115685,
},
["Monkey Idol: Abandon 2"] = {
115686,
},
["Barrels of Fun: Southern Oil Rig Cosmetic Aura"] = {
115688,
},
["Barrels of Fun: Western Oil Rig Cosmetic Aura"] = {
115690,
},
["Packing a Packer Pack"] = {
115711,
},
["Rafting"] = {
115716,
115841,
116032,
},
["Rafting Visual, Basic"] = {
115720,
},
["Mogu Tears"] = {
115724,
},
["Player Farm - Summon Plump Green Cabbage"] = {
115726,
},
["Reversal: Lightning Fists"] = {
115730,
118302,
},
["Stunning Fist"] = {
115734,
},
["Summon Packless Packer"] = {
115737,
},
["Spirit of the Spear"] = {
115740,
},
["Spirit of the Shield"] = {
115741,
},
["Spirit of the Staff"] = {
115742,
},
["Spirit of the Fist"] = {
115743,
},
["Drunken Brawl"] = {
115744,
},
["Solid Stone"] = {
115745,
416233,
},
["Stumble"] = {
115747,
215655,
},
["Packless Packer Check"] = {
115749,
},
["Hurricane Kick"] = {
115753,
115754,
},
["Supply Barrage"] = {
115759,
115805,
115806,
116066,
},
["Hozen Pirate Hat"] = {
115762,
},
["Shadow Ambush"] = {
115763,
115765,
325245,
333353,
333442,
333443,
333444,
1272283,
},
["Fellash"] = {
119913,
},
["True Form"] = {
115771,
115791,
115792,
115827,
115828,
115829,
151334,
419661,
},
["Jagged Blades"] = {
115773,
},
["Packless Grummle"] = {
115777,
},
["Rafting Visual, Raccoon"] = {
115779,
},
["Optical Blast"] = {
119911,
173947,
173949,
173954,
174492,
174493,
174494,
174496,
174497,
174498,
},
["Packless Packer pack ping"] = {
115783,
},
["Packless Packer pack ping aura"] = {
115784,
},
["Create Rusty Watering Can"] = {
115785,
},
["Barrels of Fun: Lit Fuse"] = {
115786,
},
["Sherp it Up Credit"] = {
115787,
},
["Trickery"] = {
115788,
115809,
115812,
115813,
115814,
115816,
115825,
115826,
126750,
126751,
126752,
},
["Create Vintage Bug Sprayer"] = {
115794,
},
["Barrels of Fun: Southern Oil Rig Kill Credit"] = {
115795,
},
["Barrels of Fun: Western Oil Rig Kill Credit"] = {
115796,
},
["Mortal Wounds"] = {
115804,
201075,
201091,
213667,
246249,
378782,
410497,
1261062,
},
["Supply Barrage Impact"] = {
115807,
115880,
115883,
},
["Sherpen Packages Ping"] = {
115810,
},
["Nullification Barrier"] = {
156803,
163612,
183126,
183131,
264422,
462846,
462847,
462856,
},
["Cart Control"] = {
115815,
115900,
},
["Summon Mogu Executioner"] = {
115818,
115819,
115820,
115822,
},
["Parched"] = {
115824,
251787,
338137,
},
["Wrathstorm"] = {
115831,
115832,
119915,
159033,
159034,
},
["Rescuing Yombo"] = {
115835,
},
["Matriarch's Prowess"] = {
115838,
},
["Summon Yombo Companion"] = {
115839,
},
["Yombo Rescue Credit"] = {
115845,
},
["Easterly Rest: Area Trigger Shademaster Kiryn Talk Controller Aura"] = {
115847,
},
["Forcecast Yombo Rescue Credit"] = {
115849,
},
["Silverhorn Swiftness"] = {
115850,
},
["Cobalt Petrification"] = {
115852,
115861,
115864,
131268,
},
["Yombo Yak: General Trigger to Yombo 01"] = {
115854,
},
["Pull!"] = {
115857,
389067,
},
["Player Farm - Summon Stubborn Weed"] = {
115858,
},
["Stubborn Periodic Trigger"] = {
115863,
},
["Cosmetic - Sit Chair High (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
115865,
},
["Reanimate"] = {
115870,
155213,
319149,
},
["Summon Kamu"] = {
115872,
},
["Furious Resolve"] = {
115876,
},
["Fully Petrified"] = {
115877,
125091,
210138,
},
["Ravenous Spiderlings"] = {
115878,
115881,
115884,
},
["Stubborn"] = {
115894,
282831,
},
["Killed It With Fire"] = {
115895,
},
["Kill It With Fire"] = {
115896,
},
["Yak Herd Quest Credit"] = {
115897,
},
["Forcecast Yak Herder Credit"] = {
115898,
},
["Summon White Tiger"] = {
115901,
},
["Fury of the White Tiger"] = {
115903,
},
["Cart Cap"] = {
115904,
116488,
116490,
116491,
116492,
430207,
},
["Despawn Area Triggers"] = {
115905,
124044,
138175,
144200,
165609,
170844,
171034,
172595,
276861,
},
["Soil Cleared"] = {
115906,
},
["Shrine Protection"] = {
115908,
117750,
117751,
},
["Shroud of Reversal"] = {
115911,
115972,
},
["Wisdom of the Four Winds"] = {
115916,
},
["Travel Incense: Summon Incense"] = {
115919,
},
["Sha-Infested Yaungol: Sha-Infested"] = {
115920,
},
["Snatch Master's Flame Say Trigger"] = {
115930,
},
["Chomp Chomp Chain"] = {
115938,
},
["Beast Cleave"] = {
115939,
118455,
118459,
268877,
433984,
433998,
},
["Vicious Snarl"] = {
115949,
},
["Prey"] = {
115957,
144285,
144286,
178503,
1225022,
1225026,
1225030,
1225157,
1225160,
1225173,
1225701,
1227885,
1228279,
1228302,
1228315,
1228337,
1228340,
1230918,
1230922,
1231131,
1231134,
1256727,
},
["Stomp Occupied Soil"] = {
115961,
},
["Player Farm - Summon Squatting Virmen"] = {
115963,
},
["Mighty Mojo"] = {
115964,
},
["Protect Young"] = {
115965,
115968,
},
["Player Farm - Occupied Demon Ping"] = {
115966,
},
["Player Farm - Occupied Soil Complete Script Cast"] = {
115967,
},
["Player Farm - Summon Occupied Soil"] = {
115969,
},
["Player Farm - Occupied Soil Complete"] = {
115970,
},
["Protected"] = {
115971,
221484,
262305,
280072,
363582,
462132,
1250023,
},
["Kitten Claws"] = {
115973,
},
["Player Farm - Summon Smothered Cabbage"] = {
115975,
},
["Wrath of the Jade Serpent"] = {
115976,
},
["Overgrown"] = {
115977,
429009,
},
["Player Farm - Summon Encroaching Weed"] = {
115985,
},
["Player Farm - Reverse Cast Summon Encroaching Weed"] = {
115987,
},
["Shattering Roar"] = {
146897,
147204,
175209,
176604,
},
["Player Farm - Smothered Crop Complete"] = {
115991,
},
["Encroaching Weed Pulled"] = {
115992,
},
["Carrot Door"] = {
116005,
},
["Jade Petrification"] = {
116006,
116008,
116009,
131269,
},
["Thunderfist"] = {
238131,
242387,
392985,
393565,
},
["Thunderfist Rage"] = {
116013,
},
["Epicenter"] = {
116018,
142552,
},
["Damage Self 30k"] = {
116020,
},
["Damage Self 100k"] = {
116021,
},
["Damage Self 10k"] = {
116022,
},
["Grummle Threat Nuke"] = {
116028,
},
["Grummle Threat Nuke Aura"] = {
116029,
},
["Grummle Ambusher Threat Nuke"] = {
116030,
},
["Grummle Ambusher Threat Nuke Aura"] = {
116031,
},
["Lullaby"] = {
116034,
},
["Rafting Visual, Bombs & Fishing Barrel"] = {
116035,
},
["Jasper Petrification"] = {
116036,
116038,
116044,
131270,
},
["Player Farm - Summon Wild Green Cabbage"] = {
116037,
},
["Amethyst Petrification"] = {
116057,
116060,
116063,
131255,
},
["Big Monkey Idol Impact"] = {
116072,
},
["Flex"] = {
116073,
306638,
306668,
466525,
},
["Shout"] = {
116075,
148978,
264034,
264035,
388633,
388997,
454697,
454698,
454701,
},
["Summon Rokko"] = {
116083,
},
["Vine Slam"] = {
116084,
},
["Control Visual (Horde)"] = {
116085,
430220,
},
["Control Visual (Alliance)"] = {
116086,
430221,
},
["Yak Incense"] = {
116088,
},
["Summon Black Ox"] = {
116090,
142712,
},
["Strength of the Black Ox"] = {
116091,
443110,
443112,
},
["Afterlife"] = {
116092,
117032,
196707,
322719,
},
["Yak Incense (lit)"] = {
116093,
},
["Disable"] = {
116095,
116706,
203543,
311672,
332145,
343731,
345358,
345360,
345362,
447203,
},
["Ox Charge"] = {
147385,
147386,
},
["Dominance"] = {
116100,
145620,
145632,
328865,
386831,
},
["The Hozen King: Summon Tassle"] = {
116101,
},
["The Hozen King: Summon Yakshoe 02"] = {
116102,
},
["The Hozen King: Summon Rabbitsfoot 01"] = {
116103,
},
["The Hozen King: Summon Exposition Controller"] = {
116104,
},
["The Hozen King: Summon Actors"] = {
116106,
},
["Player Farm - Wild Crop Dominated"] = {
116109,
},
["Player Farm - Wild Crop Complete"] = {
116110,
},
["The Hozen King: Summon Chomp Chomp"] = {
116112,
},
["Goblin Fishing Bomb Impact"] = {
116113,
},
["Occupied"] = {
116114,
276034,
309515,
1282608,
},
["The Hozen King: Chomp Chomp Credit"] = {
116115,
},
["Player Farm - Summon Runty Green Cabbage"] = {
116116,
},
["Runty"] = {
116117,
},
["Runty Crop Jump Proc Trigger"] = {
116118,
},
["Grab Runty Crop"] = {
116119,
},
["Runty Crop Complete"] = {
116120,
},
["Runty Crop Cleanup Aura"] = {
116137,
},
["Holed Up: Cosmetic Phasing Area Check"] = {
116138,
},
["Bloody Rage"] = {
116140,
127953,
127955,
127956,
148295,
242952,
242953,
251937,
263187,
385827,
},
["Runty Crop Complete Script Cast"] = {
116141,
},
["Holed Up: Summon Jin Warmkeg"] = {
116145,
},
["Holed Up: Jin Warmkeg Aura"] = {
116146,
},
["Holed Up: Summon Mayor Firebough"] = {
116147,
},
["Holed Up: Summon Old Lady Fung"] = {
116149,
},
["Holed Up: Summon Sya Zhong"] = {
116151,
},
["Houndmaster Base Vehicle Record"] = {
116152,
},
["Celestial Power"] = {
116153,
},
["Lightning Fists"] = {
116200,
116225,
116283,
116292,
118533,
118570,
},
["Runty Crop Boss Whisper"] = {
116159,
},
["Runty Visual: Cabbage"] = {
116165,
},
["Cross Over"] = {
242866,
245249,
253032,
255441,
255442,
373025,
373026,
373033,
413771,
413772,
},
["Small Dust Puff"] = {
116169,
},
["Dog Reposition 1"] = {
116171,
},
["Summon Spirit Totem"] = {
116173,
116174,
},
["Suds"] = {
116178,
116179,
},
["Summon Child 1"] = {
116190,
116196,
163602,
},
["Summon Child 2"] = {
116191,
116197,
163603,
},
["Toxic Mist"] = {
116193,
116194,
117778,
},
["Summon Child 3"] = {
116201,
163604,
},
["Player Farm - Summon Tangled Green Cabbage"] = {
116215,
},
["Choking Mist"] = {
278823,
},
["CSA Area Trigger Dummy Timer Aura A"] = {
116219,
127973,
131599,
131654,
137519,
194571,
},
["CSA Area Trigger Dummy Timer Aura B"] = {
116220,
127974,
131600,
138041,
},
["CSA Area Trigger Dummy Timer Aura C"] = {
116221,
127975,
138053,
},
["Dog Cleave"] = {
116222,
},
["Gnashing Teeth"] = {
116224,
357938,
},
["Loot Toss"] = {
116226,
},
["Dog Reposition 2"] = {
116229,
},
["Tangled"] = {
116233,
203321,
},
["Tanglevine Beam"] = {
116236,
203320,
},
["Despawn Summons"] = {
116237,
118263,
207301,
208217,
230899,
230978,
239634,
256020,
259334,
267582,
304458,
305417,
321961,
328555,
358286,
1282646,
1288456,
},
["Pulling Tanglevines"] = {
116242,
203318,
},
["Reverse Cast Tanglevine Beam"] = {
116243,
},
["Tangled Crop Complete"] = {
116248,
},
["Wings of Hope"] = {
116252,
116253,
116254,
},
["Hate Spike"] = {
116255,
116256,
},
["Yeast Spawn Cosmetic"] = {
116259,
},
["BLACKSMITHING TEMPLATE"] = {
116266,
},
["Golden Verming Achievement Spell"] = {
116270,
},
["Clinger Achievement Spell"] = {
116271,
},
["Sever Soul"] = {
116274,
337667,
337668,
337670,
337671,
337672,
337673,
337674,
337675,
337676,
},
["Smash! Achievement Spell"] = {
116286,
},
["Finale Completion Phase"] = {
116289,
116290,
135646,
135820,
},
["Anguish"] = {
202443,
202446,
356383,
357230,
},
["Flag Control Visual"] = {
116296,
},
["Hopling Despawner"] = {
116299,
},
["Summon Leven Dawnblade"] = {
116306,
},
["Player Farm - Plots 5-8"] = {
116309,
},
["Player Farm - Summon Plot 3"] = {
116310,
},
["Player Farm - Summon Plot 4"] = {
116311,
},
["Player Farm - Summon Plot 5"] = {
116314,
},
["Player Farm - Summon Plot 6"] = {
116315,
},
["Player Farm - Summon Plot 7"] = {
116316,
},
["Horde Hub Swap Scene"] = {
116317,
},
["Sha's Corruption"] = {
116318,
128240,
},
["Golden Verming Cosmetic"] = {
116320,
},
["Monkey Idol: Statue 1 Destroyed"] = {
116326,
},
["Monkey Idol: Idol Status Check"] = {
116327,
},
["Player Farm - Plot 3 Guardian Aura"] = {
116331,
},
["Player Farm - Plot 4 Guardian Aura"] = {
116332,
},
["Player Farm - Plot 5 Guardian Aura"] = {
116333,
},
["Player Farm - Plot 6 Guardian Aura"] = {
116334,
},
["Player Farm - Plot 7 Guardian Aura"] = {
116336,
},
["Nahassa Injured Anim"] = {
116342,
},
["Feverish Deathbite"] = {
116343,
},
["Player Farm - Plots 9-12"] = {
116347,
},
["Dying"] = {
116348,
208394,
208396,
384640,
436197,
},
["Collect Spear"] = {
116350,
116353,
},
["Master Plow Effect - Untilled Soil"] = {
116358,
},
["Plow Charge Trigger"] = {
116359,
},
["Monkey Idol: Statue 2 Destroyed"] = {
116360,
},
["Monkey Idol: Statue 3 Destroyed"] = {
116361,
},
["Strength of Spirit"] = {
116363,
274762,
274771,
274774,
387276,
},
["Arcane Velocity"] = {
116364,
},
["Boss Emote - PH"] = {
116368,
},
["Summon Scrawny Carp"] = {
116369,
},
["Monkey Idol: Statue 5 Destroyed"] = {
116370,
},
["Hozen Fishing"] = {
116371,
119734,
},
["Carrying a Fish"] = {
116375,
129722,
184091,
},
["Packless Packer Cleanup"] = {
116400,
},
["Trigger Snow Visual (Off)"] = {
116402,
},
["The Show Must Go On!: Fire Rockets"] = {
116407,
},
["Huck Fish"] = {
116408,
},
["Firing"] = {
116413,
189100,
263397,
263701,
279640,
290203,
452681,
452689,
452694,
},
["Forcecast Attack Me"] = {
116419,
},
["Physical Proc Trinket"] = {
116420,
},
["Meditation Timer Bar"] = {
116421,
},
["Trinket Buff 1"] = {
116422,
},
["Hozen Scavenging Idle"] = {
116425,
},
["All Caster Proc Trinket"] = {
116426,
},
["Healer Proc Trinket"] = {
116427,
},
["Spell DPS Proc Trinket"] = {
116428,
},
["Singing Cricket Medallion"] = {
116431,
116432,
117642,
},
["Grove Viper Medallion"] = {
116435,
116436,
117643,
},
["Coral Adder Medallion"] = {
116437,
116438,
117644,
},
["The Show Must Go On!: Cannon A Aura"] = {
116440,
},
["The Show Must Go On!: Cannon A Kill Credit"] = {
116442,
},
["The Show Must Go On!: Reset Cannon Animation"] = {
116443,
},
["The Show Must Go On!: Cannon B Aura"] = {
116444,
},
["The Show Must Go On!: Cannon B Kill Credit"] = {
116445,
},
["The Show Must Go On!: Cannon C Aura"] = {
116446,
},
["The Show Must Go On!: Cannon C Kill Credit"] = {
116447,
},
["Flamelager Medallion"] = {
116448,
116449,
117645,
},
["Amberfly Idol"] = {
116450,
116451,
117646,
},
["Silkbead Emblem"] = {
116452,
116453,
117647,
},
["Mirror Strider Emblem"] = {
116454,
116455,
117648,
},
["Greenpaw Emblem"] = {
116456,
116457,
},
["Shoots of Life"] = {
116460,
116461,
117650,
},
["Misty Jade Idol"] = {
116462,
116463,
117651,
},
["Huck Fish Visual"] = {
116465,
129726,
},
["Holed Up: Goo Flow State Wheat Beer"] = {
116466,
},
["Shado-Pan Retreat: Area Trigger Master Chong Talk Controller Aura"] = {
116469,
},
["Angry Monkey Totem"] = {
116470,
},
["Summon Grummle Yak Herd"] = {
116473,
},
["Riverblade Spike Trap"] = {
116474,
},
["Completed Trial"] = {
116477,
},
["Summon Carts"] = {
116478,
116479,
},
["Make Vehicle"] = {
116480,
160363,
},
["Basket Explosion"] = {
116482,
},
["Golden Banana FX"] = {
116483,
},
["The Golden Banana"] = {
116485,
},
["Ride Player"] = {
116489,
},
["Mysterious Essence"] = {
116497,
},
["Ethereal Shard"] = {
116498,
},
["Sha Crystal"] = {
116499,
},
["Abandon Trial"] = {
116502,
},
["Droppin Bombs"] = {
116503,
},
["Fight For Your Life"] = {
116504,
116506,
},
["Energized Tiles"] = {
116505,
116507,
116509,
116542,
116561,
116579,
},
["Cut Grummle Down"] = {
116511,
},
["Summon Zhi"] = {
116517,
},
["Zhi the Harmonious Aura"] = {
116519,
},
["Summon Golden Lotus Warrior"] = {
116520,
116521,
},
["Power Orb"] = {
116524,
127163,
422684,
},
["Chuck Raft"] = {
116528,
},
["Power Down"] = {
116529,
127260,
127321,
263780,
311403,
1288117,
},
["Kobeyak Brew"] = {
116532,
},
["Shark Jab"] = {
116533,
},
["Half Plate"] = {
116537,
},
["Full Plate"] = {
116540,
},
["Visual: Punch Shark"] = {
116544,
},
["Energy Conduit"] = {
116598,
116604,
116663,
132265,
337724,
},
["Clear the Battlements: Spearthrower Spear Cosmetic"] = {
116547,
},
["Phalanx Wall"] = {
116549,
135339,
},
["Energizing Smash"] = {
116550,
116556,
},
["Move Slide"] = {
116552,
},
["Fire Flak"] = {
116553,
},
["Fire Flak Cannon"] = {
116554,
116555,
},
["Disable Energy Conduit"] = {
116558,
},
["Summon Troll Bomb"] = {
116564,
},
["Lightning Spear"] = {
116570,
116614,
116625,
},
["Blessing of the Water Strider"] = {
116571,
},
["Lightning Weapons"] = {
116580,
},
["Wildfire Spark"] = {
116583,
116586,
116587,
116717,
116784,
116924,
116925,
},
["Old Poot Poot Aura"] = {
116585,
},
["Cosmetic - Hiding Grummle Hat"] = {
116588,
},
["Riding Old Poot Poot"] = {
116589,
},
["Lorewalker Mist"] = {
116590,
},
["Old Poot Poot Aura Ping"] = {
116597,
},
["Retaliate"] = {
116599,
},
["Quick to React"] = {
116600,
},
["Timer Aura to Teleport"] = {
116601,
117755,
},
["Timer Aura to Update"] = {
116603,
},
["Troll Rush"] = {
116608,
120942,
},
["Mountain Climbing"] = {
116609,
},
["See Lorewalker Mist"] = {
116611,
},
["Swirling Mists Visual"] = {
116613,
},
["Croc Tale: Summon Actor A"] = {
116618,
},
["Croc Tale: Summon Actor B"] = {
116619,
},
["Great Wall Boss 3 Big Add Spawn Periodic Effect"] = {
116620,
},
["Great Wall Boss 3 Big Add Spawn Periodic Trigger"] = {
116621,
},
["Croc Tale: Summon Actor C"] = {
116622,
},
["Croc Tale: Transform to Crocolisk"] = {
116623,
},
["Circle of Jade"] = {
116624,
116632,
},
["Croc Tale: Transform to Fish"] = {
116626,
},
["Croc Tale: Transform to Shark"] = {
116627,
},
["Croc Tale: Transform to Hozen"] = {
116628,
},
["Croc Tale: Transform to Pandaren"] = {
116629,
},
["Croc Tale: Summon Controller"] = {
116630,
},
["Bombard"] = {
120199,
120202,
120559,
126824,
126827,
126828,
126829,
126830,
126831,
126837,
148302,
148311,
165855,
165857,
178103,
265918,
265919,
265921,
265922,
265925,
265926,
267447,
275471,
275588,
275591,
275592,
275656,
275657,
275658,
275663,
275664,
275669,
279617,
280631,
285827,
290237,
468131,
468135,
468136,
473714,
},
["Teachings of the Monastery"] = {
116645,
202090,
},
["Shark Ride Grip Aura"] = {
116668,
},
["Vivify"] = {
242694,
},
["Hold Tight"] = {
116671,
269442,
356151,
},
["Shark Buck"] = {
116672,
},
["Energy of Creation"] = {
116673,
177478,
},
["Energy Cascade Targeting"] = {
116674,
},
["Shark Ride Periodic Energize Trigger"] = {
116679,
},
["Shark Grip Periodic Controller Aura"] = {
116682,
},
["Push Daisy"] = {
116683,
},
["Keg Bob-Omb!: Treelauncher Spear Cosmetic"] = {
116687,
},
["Water Spout Burst"] = {
116696,
118030,
},
["Trigger Random Water Spout"] = {
116697,
},
["Presence of Chi-Ji"] = {
116701,
},
["Presence of Chi-Ji Aura"] = {
116702,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 2)"] = {
116703,
},
["Cerulean Gift of the Crane"] = {
116704,
},
["Spear Hand Strike"] = {
116705,
131772,
173320,
209150,
282315,
283774,
},
["Bronze Gift of the Crane"] = {
116707,
},
["Crimson Gift of the Crane"] = {
116708,
},
["Draw Flame"] = {
116711,
},
["Trinket Buff 2"] = {
116718,
},
["Trinket Buff 3"] = {
116719,
},
["Scavenger's Medallion"] = {
116720,
},
["Scavenger's Emblem"] = {
116721,
},
["Scavenger's Medal"] = {
116722,
},
["Scavenger's Insignia"] = {
116723,
},
["Scavenger's Badge"] = {
116724,
},
["Lightning Crash"] = {
123795,
138271,
229471,
242284,
330757,
},
["Fury of the Broketooth"] = {
116738,
},
["Sacrifice Grummle"] = {
116758,
},
["Blackout Kick!"] = {
116768,
},
["Focused Defense"] = {
116778,
},
["USEME"] = {
116780,
},
["Regaining Honor: Zhen's Banner - Player"] = {
116785,
},
["Archimonde Fire"] = {
116787,
},
["Regaining Honor: Summon Zhen's Banner"] = {
116788,
},
["Monkey Ambush"] = {
116792,
},
["Monkey Ambush Summon"] = {
116794,
116795,
116796,
},
["Zandalarian Mount"] = {
116797,
116806,
116807,
116884,
},
["Ride Kher Shan"] = {
116798,
},
["Mark Kafa'goot Deposit"] = {
116799,
},
["AICast: Get Kafa'goot Beans"] = {
116801,
},
["Avatar of Jade"] = {
116802,
},
["Opportunistic Strike"] = {
116808,
116809,
274254,
316322,
1217999,
},
["Summon Water Spout"] = {
116810,
},
["Magnetic Armor"] = {
116815,
117193,
},
["Wildfire Infusion"] = {
116817,
116821,
116927,
116929,
271014,
271615,
},
["Magnetized"] = {
116818,
117195,
386756,
386773,
},
["Ambushed State"] = {
116820,
},
["Regaining Honor: Zhen's Banner - Humongous"] = {
116828,
},
["Focused Energy"] = {
116829,
295246,
295248,
295251,
295252,
299335,
299337,
},
["Grookin'"] = {
116830,
116831,
116832,
},
["Channeling"] = {
116833,
244818,
248445,
250853,
250897,
254735,
269022,
272181,
274632,
333966,
336283,
336309,
336312,
338617,
339283,
339313,
340069,
346804,
346806,
346815,
350817,
359491,
374474,
384952,
443309,
463255,
1285407,
1298321,
1298404,
},
["Devastating Arc"] = {
116835,
117003,
117005,
117006,
124946,
126032,
},
["Tiger's Lust"] = {
116841,
},
["Bananarang"] = {
116845,
125311,
125317,
125321,
},
["Rolling Downhill: Quest Accept"] = {
116846,
},
["Rushing Jade Wind"] = {
148187,
163316,
163317,
451505,
},
["Delivering a Keg Bomb"] = {
116848,
},
["Negative Shark Grip Boss Emote"] = {
116861,
},
["Kafa Rush"] = {
116863,
116958,
1254941,
1277385,
1277388,
},
["Kafa Crash"] = {
116864,
116952,
},
["Kafa-Crazy Effect"] = {
116865,
},
["Kafa-Crazy"] = {
116866,
116953,
},
["Teach Visual (DNT)"] = {
116882,
},
["Change Seat - 1"] = {
116891,
},
["Change Seat - 2"] = {
116894,
},
["Change Seat - 3"] = {
116895,
},
["Change Seat - 4"] = {
116896,
},
["Change Seat - 5"] = {
116897,
},
["Change Seat - 6"] = {
116898,
},
["Change Seat - 7"] = {
116899,
},
["Change Seat - 8"] = {
116900,
},
["Quest - Kun-Lai Summit - Summon Keg Bomb"] = {
116913,
},
["Keg Bomb"] = {
116914,
121010,
121011,
122425,
125279,
},
["Rolling Downhill: Keg Bomb Run -> Walk"] = {
116919,
},
["Reversal: Wildfire Spark"] = {
116922,
118307,
},
["Tiger Bomb"] = {
116923,
117037,
117060,
},
["Keg Bob-Omb!: Keg Bomb Exit Spell"] = {
116928,
},
["Keg Bob-Omb!: Keg Bomb Exit Master"] = {
116930,
},
["Keg Bob-Omb!: Proximity Master"] = {
116933,
},
["Keg Bob-Omb!: Proximity Master Effect"] = {
116934,
},
["Fully Weaponized Mechanical Companion"] = {
116935,
},
["Reversal: Epicenter"] = {
116936,
118300,
},
["Reversal: Arcane Velocity"] = {
116938,
},
["Summon Red Crane"] = {
116941,
142716,
},
["Tiger Master Weapon Aura (Left)"] = {
116944,
},
["Tiger Master Weapon Aura (Right)"] = {
116945,
},
["Keg Bob-Omb!: Shoot Me Master"] = {
116950,
},
["Keg Bob-Omb!: Shoot Me Master Effect"] = {
116951,
},
["Energy Pulse (Positive)"] = {
116954,
},
["Energy Pulse (Negative)"] = {
116955,
},
["Pandaren Alliance Teleport"] = {
116957,
},
["Keg Bob-Omb!: Cosmetic Shoot - Always Miss"] = {
116959,
},
["Tiger Wind Slash"] = {
116960,
116961,
},
["Pandaren Horde Teleport"] = {
116962,
346952,
},
["Zandalarian Big Troll"] = {
116966,
},
["Wings of Safety"] = {
116967,
},
["Arc Left"] = {
116968,
},
["Sundering Bite"] = {
116970,
309801,
},
["Arc Right"] = {
116971,
},
["Arc Center"] = {
116972,
},
["Energy Cascade"] = {
116973,
116975,
116976,
116978,
116991,
117318,
122198,
122199,
},
["Raking Claws"] = {
116974,
309760,
},
["Shattering Stone"] = {
116977,
309802,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Blake Talk Controller Aura"] = {
116979,
},
["Fortify Stone Aura"] = {
116980,
},
["Tiger Bomb Return"] = {
116981,
},
["Protective Frenzy"] = {
116982,
145365,
161182,
175586,
},
["Gate of Winter's Blossom: Area Trigger Tiger Adept Leesa Li Talk Controller Aura"] = {
116983,
},
["Cradle of Chi-Ji: Summon Thelonius"] = {
116984,
},
["Cradle of Chi-Ji: Summon Kuo-Na"] = {
116986,
},
["Cradle of Chi-Ji: Summon Yan"] = {
116987,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Maikee Talk Controller Aura"] = {
116988,
},
["Overloaded"] = {
116989,
117204,
117220,
117228,
167817,
231249,
288251,
308762,
392055,
419254,
},
["Trigger Ji Guardian Exit"] = {
116992,
},
["Avatar of Despair"] = {
117007,
},
["Stand Anim Replacement"] = {
117008,
1217447,
},
["Primal Elementalist"] = {
117013,
},
["Fat Long-Fat"] = {
117015,
},
["Summon Aysa, Cave of Scrolls Intro COVER"] = {
117016,
},
["Challenge Accepted: See Invis 16 Aura"] = {
117017,
},
["Easterly Rest: Area Trigger Rivett Clutchpop Talk Controller Aura"] = {
117029,
},
["Trigger Jump to Front Right"] = {
117033,
},
["Trigger Jump to Front Left"] = {
117034,
},
["Trigger Jump to Back Right"] = {
117035,
},
["Trigger Jump to Back Left"] = {
117036,
},
["Trigger Continuous Water Spouts"] = {
117038,
},
["Easterly Rest: Area Trigger General Nazgrim Talk Controller Aura"] = {
117049,
},
["Water Spout Quest Credit"] = {
117054,
},
["Water Spout Geyser Aura"] = {
117057,
118031,
},
["Cradle of Chi-Ji: Friendly Aura"] = {
117074,
},
["Tiger Wind"] = {
117078,
117079,
117089,
},
["Westerly Rest: Area Trigger Sully Talk Controller Aura"] = {
117082,
},
["Mischievous Dream of the Fool's Cap"] = {
117100,
},
["Westerly Rest: Area Trigger Mishka Talk Controller Aura"] = {
117107,
},
["Westerly Rest: Area Trigger Admiral Taylor Talk Controller Aura"] = {
117117,
},
["Siphoning Shield"] = {
117203,
117209,
117240,
117736,
117740,
117744,
117754,
117763,
117781,
118384,
118523,
121296,
},
["Void Reflexes"] = {
117225,
},
["Tempered Fury"] = {
117275,
},
["Deep Sea Smash"] = {
117287,
},
["Tiger Wind Return"] = {
117298,
},
["Phase Transition (Shield)"] = {
117303,
},
["Combat Roll"] = {
117312,
117314,
117326,
},
["Bloodthirst Heal"] = {
117313,
1283442,
},
["Energy Cascade Summon"] = {
117338,
117339,
122200,
},
["Overwhelming Corruption"] = {
117351,
291233,
},
["Vise Claw"] = {
117372,
129438,
},
["Scuttle!"] = {
117380,
},
["Wallow in Despair"] = {
117385,
},
["Tiger Wind Target Picker"] = {
117391,
},
["Energy Matrix (Negative)"] = {
117393,
},
["Energy Matrix (Positive)"] = {
117394,
},
["A Fair Trade: Summon Kota Kon"] = {
117397,
},
["Summon Deep Sea Aggressor"] = {
117400,
},
["Forcecast Summon Deep Sea Aggressor"] = {
117403,
},
["A Fair Trade: Summon Burrberry"] = {
117404,
},
["Aggresive Leap"] = {
117407,
},
["A Fair Trade: Pick up Burrberry"] = {
117410,
},
["Drug Cookpot"] = {
117426,
},
["Spinning Torch"] = {
117428,
},
["Green Bubbles"] = {
117429,
},
["See Broken Torch"] = {
117432,
},
["Desecration Sputter"] = {
117440,
},
["Deep Sea Rupture"] = {
117456,
117467,
},
["Summon Sumprush Mistlurker"] = {
117458,
},
["Summon Torch"] = {
117461,
174517,
174518,
},
["Loot Torch"] = {
117469,
},
["It's Coming Right At Us!"] = {
117474,
117475,
},
["Liquid Rage"] = {
117476,
456933,
1304364,
},
["Torch Trigger"] = {
117477,
},
["Impeding Thrust"] = {
117485,
},
["Weapon Grab"] = {
117489,
},
["Spearthrower"] = {
117490,
},
["Deep Sea Nightmare Completion, See Invis 10"] = {
117491,
},
["See Invis: Deep Sea Nightmare Completion"] = {
117492,
},
["Aysa Crashed Ship Guardian Aura"] = {
117496,
},
["A Fair Trade: Completion Event"] = {
117498,
},
["Forcecast Summon Aysa, Cinematic Intro"] = {
117499,
},
["Mistlurker Spawn"] = {
117502,
},
["Undying Shadows"] = {
117504,
117506,
117514,
},
["Xiao Li Healing Tracker Proc"] = {
117505,
},
["Xiao Heal Tracker Dummy"] = {
117508,
},
["Touch of Sha"] = {
117510,
},
["Phase Shift: Destroyed Fishing Village Intro State"] = {
117527,
},
["Quest - Kun-Lai Summit - Emergency Care:Award Heal Credit"] = {
117534,
},
["Ancient Evil Quest Abandon"] = {
117535,
},
["Coalescing Shadows"] = {
117539,
},
["Xiao Follower Summon"] = {
117542,
},
["Shrink Stacker"] = {
117550,
117554,
},
["Deep Sea Boss Death Invis/Phase"] = {
117555,
},
["Ride Me"] = {
117559,
117560,
117893,
117894,
369313,
369314,
},
["Gathering Doubt"] = {
117570,
117571,
},
["Ping Beast"] = {
117578,
134928,
},
["Bludgeon"] = {
117586,
259872,
288819,
},
["Golgoss Summon FX"] = {
117593,
},
["Ji Crashed Ship Guardian Aura"] = {
117598,
},
["Forcecast Summon Ji, Cinematic Intro"] = {
117600,
},
["Rage of the Sha"] = {
117609,
},
["Forcecast Cinematic Blackout"] = {
117610,
},
["Binding Shot Visual"] = {
117614,
118306,
},
["Cinematic End Credit/Teleport"] = {
117615,
},
["The Burlap Grind: Begin Ride"] = {
117621,
},
["Leap Smash"] = {
117623,
117632,
},
["Suicide, No Blood, No Logging"] = {
117624,
290671,
},
["Quest - Kun-Lai Summit - Emergency Care:Escort Despawn Force"] = {
117641,
},
["Greenpaw Idol"] = {
117649,
},
["Quest - Kun-Lai Summit - Emergency Care: Despawn Summons"] = {
117662,
},
["Summon Seedlings"] = {
117664,
131110,
},
["Summon Shado-Pan 1"] = {
117670,
},
["Hozen Snack"] = {
117671,
117673,
},
["Hozen Snack - Stun and Trigger"] = {
117672,
},
["Ride Vehicle Seat 2 (Death Cancels)"] = {
117674,
},
["Heavy-Handed"] = {
117675,
117676,
},
["Poison Visual Effect"] = {
117678,
},
["Murksweats"] = {
117682,
},
["Charged Shadows"] = {
117684,
},
["Trigger Ambush Event"] = {
117686,
},
["Summon Mogu Warrior"] = {
117689,
117742,
},
["Sha Mask - Anger"] = {
117691,
},
["Banner"] = {
117692,
255296,
378085,
394130,
394132,
394133,
394290,
394812,
394813,
394815,
421899,
422539,
422540,
422543,
},
["Summon Sho Lien"] = {
117703,
},
["Smoke Bomb!"] = {
117704,
},
["Eat"] = {
117705,
134321,
192410,
192418,
192419,
236747,
248211,
250264,
257823,
258168,
258270,
270392,
280927,
283383,
360693,
392481,
407750,
413736,
1216742,
1217108,
1232891,
},
["Energy Drain"] = {
117707,
},
["Crush Trigger"] = {
117709,
},
["Charge Vortex"] = {
117727,
118965,
118983,
},
["Leader of the Pack"] = {
117738,
117760,
202626,
317110,
},
["Alliance Hub Swap Scene"] = {
117745,
},
["Summon Titan Sparks"] = {
117746,
},
["Nazgrim Chat Timer Aura"] = {
117764,
},
["Taxi Spline - Neverrest Peak -> Valley of Emperors"] = {
117768,
},
["Light Wall Ready"] = {
117770,
117775,
},
["Heavy-Handed (Passive)"] = {
117771,
},
["Draw Shield"] = {
117776,
},
["Give 'em the Horns!"] = {
117779,
},
["Wild Howl"] = {
117780,
},
["The Healing of Shen-zin Su"] = {
117783,
},
["Healing Shen-zin Su's Wound"] = {
117784,
117932,
},
["Taylor Chat Timer Aura"] = {
117785,
},
["Butchering Animal"] = {
117787,
},
["Plant Banner"] = {
117788,
165613,
265924,
375886,
1277189,
},
["Stable Energy"] = {
117789,
},
["Start Turtle Healed Scene"] = {
117790,
},
["Throw Torches A"] = {
117792,
},
["Throw Torches B"] = {
117794,
},
["Throw Torches C"] = {
117796,
},
["Throw Torches D"] = {
117798,
},
["Throw Torches E"] = {
117800,
},
["Throw Torches F"] = {
117802,
},
["Throw Torches"] = {
117805,
},
["Wearing Torches"] = {
117806,
},
["Bastion of Power"] = {
117809,
},
["Super-Desecration"] = {
117811,
},
["Jahesh Knockback"] = {
117813,
},
["Will of the Mistlurkers Effect"] = {
117815,
},
["Will of the Mistlurkers"] = {
117817,
},
["Jahesh's Beam Shield"] = {
117820,
},
["Burning Burlap Incense"] = {
117821,
},
["Throw Brew"] = {
117830,
276213,
1238359,
},
["Stone Form"] = {
117838,
130227,
147374,
319724,
329762,
335888,
1309116,
},
["Tiger Claw"] = {
117840,
},
["Strengthened"] = {
117843,
},
["Savage Bite"] = {
117844,
126062,
168902,
168923,
270591,
},
["Remove Wreckage Ping"] = {
117848,
},
["I Got Hit!"] = {
117853,
},
["Growing Opportunity"] = {
117854,
132422,
},
["Loose Wreckage"] = {
117855,
},
["Summon Possessed Loose Wreckage"] = {
117857,
},
["Ox Target Summon"] = {
117859,
},
["Ox Target Summon Trigger"] = {
117860,
},
["Light Wall"] = {
117865,
},
["Shimmerback Attack"] = {
117867,
117872,
},
["Ox Rush"] = {
117868,
117869,
},
["Touch of the Titans"] = {
117870,
117874,
117875,
117876,
130287,
},
["Unbalanced Strike Periodic Check Forcecast"] = {
117871,
},
["Flying Wreckage"] = {
117873,
},
["Orbiss' Spear"] = {
117879,
},
["Brew Bubble Visual"] = {
117890,
},
["Fish Food"] = {
117897,
117898,
222682,
},
["Blowing Off Steam"] = {
117900,
},
["Gather Steam"] = {
117901,
},
["Gather Steam Aura"] = {
117902,
},
["Ghostly Visual"] = {
117904,
},
["Greater Corrupted Essence"] = {
117905,
118190,
},
["Mastery: Elusive Brawler"] = {
117906,
},
["Mastery: Gust of Mists"] = {
117907,
},
["Flanking Orders"] = {
117910,
},
["Stability Flux"] = {
117911,
},
["Overhand Strike"] = {
117917,
117918,
342570,
357932,
},
["Arcing Energy"] = {
117919,
},
["Massive Attacks"] = {
117920,
},
["Massive Attack"] = {
117921,
},
["Pretty Girl"] = {
117922,
},
["Summon Taran"] = {
117927,
},
["Summon Taoshi"] = {
117929,
119745,
121549,
121675,
121773,
122467,
124158,
125248,
129220,
129221,
138405,
138944,
302853,
},
["Mists' Opportunity: Summon Orbiss"] = {
117937,
},
["Mists' Opportunity: Summon Golgoss"] = {
117938,
},
["Mists' Opportunity: Summon Arconiss"] = {
117939,
},
["Cosmetic - Caster Death"] = {
117940,
},
["Mists' Opportunity: Complete"] = {
117941,
},
["Expelled Corruption"] = {
117943,
370023,
370024,
},
["Cosmetic - Grummlecrate"] = {
117947,
},
["Closed Circuit"] = {
117951,
},
["Fighting Healer Rescued Aura"] = {
117950,
},
["Crackling Jade Lightning"] = {
117959,
123333,
131576,
209181,
},
["Materialize Protector"] = {
117954,
117958,
},
["Disarm Trap"] = {
117956,
},
["Celestial Breath"] = {
199640,
199641,
199656,
214411,
325210,
325213,
},
["Impervious Shield"] = {
117961,
},
["Quest - Start Funeral Event"] = {
117963,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 2"] = {
117965,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 3"] = {
117966,
},
["Quest - Kun-Lai Summit - Spawn Incense"] = {
117968,
},
["Shen-zin Su Pain Shake"] = {
117969,
},
["Quest - Kun-Lai Summit - Spawn Li Po"] = {
117970,
},
["Summon Suna"] = {
117974,
},
["Expel Corruption"] = {
117975,
144479,
144548,
145064,
258190,
},
["Quest - Kun-Lai Summit - Funeral:Escort Despawn Force"] = {
117978,
},
["Quest - Kun-Lai Summit - Funeral: Despawn Summons"] = {
117981,
},
["Ride Like the Wind"] = {
117983,
},
["Cancel Injured Sailor Rescue Aura"] = {
117987,
},
["Throw Loot"] = {
117995,
},
["Dragon Roar"] = {
118000,
163011,
167242,
177477,
189302,
290764,
},
["Control Visual (Neutral)"] = {
118001,
185401,
430178,
},
["Face Assault"] = {
118002,
},
["Banana Toss"] = {
118006,
127412,
127413,
130803,
},
["Summon Cores"] = {
118010,
118011,
118012,
118013,
118014,
118015,
118016,
},
["Abandon Jung Duk"] = {
118017,
},
["Spectre Kill Credit"] = {
118020,
},
["Discharge"] = {
118023,
137166,
137172,
260262,
261714,
283005,
291540,
299986,
314357,
344334,
368956,
},
["Core Checker"] = {
118024,
},
["SpecialUnarmed w/ Gong Song"] = {
118026,
},
["Shu's Water Splash"] = {
118027,
},
["Water Spout Laugh Trigger"] = {
118033,
128576,
},
["Water Spirit Laugh"] = {
118035,
},
["Despawn Water and Earth"] = {
118037,
},
["Die by the Sword"] = {
118038,
236385,
315948,
},
["Terracotta Stone Cosmetic"] = {
118039,
138401,
},
["Terracotta Spawn Visual Spawned"] = {
118042,
},
["Pillage"] = {
118045,
118047,
118049,
131190,
155380,
166787,
254389,
325798,
},
["Pillaged"] = {
118048,
118050,
118856,
},
["Core Controller"] = {
118052,
},
["Chomp Chomp Credit - Event"] = {
118056,
},
["Terracotta Spawn Visual Skybeam Medium"] = {
118060,
},
["Tossing Bananas"] = {
118061,
},
["Permanent Feign Death (Sit High Anim Kit + Stun)"] = {
118062,
},
["Terracotta Spawn Visual Skybeam Small"] = {
118063,
},
["Terracotta Spawn Visual Skybeam Large"] = {
118065,
},
["Angry Monkey!"] = {
118072,
},
["The Doctor Is In"] = {
118076,
},
["Modified Gear Level (5.0 Testing Only)"] = {
118078,
},
["Shadowy Minion Cosmetic Spell"] = {
118086,
138719,
},
["Summon Shadowy Minion Orb"] = {
118087,
},
["Dirt In Your Eyes"] = {
118090,
},
["Pursue Lowests Council"] = {
118095,
},
["Brewhaha"] = {
118099,
},
["Force Reaction Sparring Trainees BACKUP"] = {
118107,
},
["Force Reaction Jaomin Ro BACKUP"] = {
118108,
},
["Force Reaction Tushui Monks BACKUP"] = {
118109,
},
["Minion of Fear Controller"] = {
118110,
},
["Summon Xiao Tu"] = {
118115,
118119,
},
["High Energy"] = {
118118,
},
["Core Charge"] = {
118120,
},
["Rain of Arrows"] = {
118121,
118122,
118138,
118151,
119525,
174632,
174633,
174635,
219287,
219288,
219289,
261572,
269324,
269325,
269334,
269338,
274937,
274939,
306774,
306777,
306779,
330102,
330103,
384476,
384477,
384479,
384866,
432239,
438965,
439559,
440021,
440032,
453258,
453261,
1261577,
1261590,
1261643,
},
["Core Tracking"] = {
118124,
118129,
},
["Snow Lily Incense"] = {
118131,
},
["Minion of Fear Summon"] = {
118134,
},
["Pinned Down"] = {
118135,
118136,
118145,
154960,
210399,
},
["Rain of Arrows Instakill"] = {
118137,
},
["Enraged Mother"] = {
118139,
229904,
},
["Pinch!"] = {
118140,
},
["Pinning Arrow"] = {
118141,
},
["Thick Shell"] = {
118142,
142667,
245638,
265133,
},
["Summon Valley Spirit"] = {
118143,
},
["Summon Grateful Spirit"] = {
118148,
},
["Summon Unsettled Spirit"] = {
118149,
},
["Tomb Spirit Summon"] = {
118150,
},
["Sleight of Hand"] = {
118162,
145211,
341543,
381839,
391983,
397132,
413407,
},
["Robbed Blind"] = {
118163,
},
["Digging"] = {
118164,
130732,
167553,
171372,
171373,
246726,
246857,
254080,
259724,
266072,
296434,
363325,
370464,
374632,
376778,
390753,
433043,
434489,
455805,
1216541,
1240554,
1244389,
1247037,
1273297,
},
["Terracotta Spawn Visual Spawn-In"] = {
118165,
},
["Transform: Invisible Stalker"] = {
118169,
143563,
228474,
271570,
334636,
334651,
336633,
414161,
},
["Cosmetic - Combat Attack Unarmed"] = {
118179,
153797,
},
["Cosmetic - Combat Attack Unarmed Special"] = {
118180,
},
["Cosmetic - Combat Attack Monk Off. Unarmed"] = {
118182,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Off"] = {
118183,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Special"] = {
118184,
},
["Training Target Impact"] = {
118185,
},
["Cosmetic - Combat Special Attack 2H"] = {
118187,
},
["Trigger Phase A1"] = {
118188,
},
["Trigger Phase A"] = {
118189,
},
["Corrupted Essence"] = {
118191,
},
["Cosmetic - Combat Attack 2HL"] = {
118192,
},
["Reversal: Arcane Resonance"] = {
118304,
},
["Reversal: Flaming Spear"] = {
118308,
},
["Essence of Fear"] = {
151137,
},
["Find Mei Kill Credit"] = {
118199,
},
["Find Wu Peng Kill Credit"] = {
118200,
},
["Cosmetic - Combat Attack Offhand (Thrust)"] = {
118201,
},
["Turtle Healed Cinematic Timer Aura"] = {
118202,
},
["Pipe Burst Visual"] = {
118203,
},
["Inactive Visual"] = {
118205,
118861,
118862,
119310,
},
["Activation"] = {
118212,
361212,
},
["Cancel Activation"] = {
118219,
},
["Sha Mask"] = {
118221,
},
["Weapon Throw"] = {
176805,
},
["Harmonious Light"] = {
118226,
405799,
},
["Start Turtle Healed Stun/Phase Update"] = {
118232,
},
["Turtle Healed Phase Timer Aura"] = {
118233,
},
["Mysterious Diffusion"] = {
118237,
},
["Ethereal Shatter"] = {
118238,
},
["Sha Shatter"] = {
118239,
},
["Summon Yalia"] = {
118246,
},
["Troll Scene - Reclaiming Thunder God"] = {
118249,
},
["The Steamer"] = {
125899,
},
["The Mantidote: Mask Visual"] = {
118252,
},
["See Totems"] = {
118254,
},
["Spawn Milkpool"] = {
118255,
},
["Sha Presence"] = {
118258,
},
["Blind Hatred"] = {
118259,
145571,
},
["Bitter Brew Aura"] = {
118262,
},
["Abandon"] = {
118266,
119069,
121971,
229898,
229921,
244753,
247473,
256159,
261941,
263068,
270440,
301903,
305283,
320849,
339678,
344491,
363512,
363513,
363862,
363863,
365525,
365526,
366630,
366637,
367566,
471000,
1241919,
1260278,
1281871,
1293954,
1295829,
},
["Attention Span Loss"] = {
118269,
},
["Espresso Dust"] = {
118270,
},
["The Scent of Espresso"] = {
118272,
118278,
},
["Seeker's Folly Weather - Heavy Snow"] = {
118277,
},
["Primal Fire Elemental"] = {
383421,
},
["Summon Battle Pet"] = {
118301,
},
["Reversal: Arcane Veolcity"] = {
118305,
},
["Radiating Energies"] = {
118310,
118992,
},
["Mogu Shield"] = {
118314,
},
["Quest - North Fissure Kill Credit"] = {
118315,
},
["Quest - East Fissure Kill Credit"] = {
118317,
},
["Quest - South Fissure Kill Credit"] = {
118318,
},
["Inactive Visual Freeze"] = {
118319,
},
["Primal Earth Elemental"] = {
118323,
},
["Harmony"] = {
118329,
118332,
},
["Favorable Winds"] = {
118331,
},
["Dancing Steel (DND)"] = {
118333,
},
["Whisper to the Wind"] = {
118336,
},
["Whipwind"] = {
118339,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker"] = {
118341,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Despawn Summons"] = {
118344,
},
["Way of the Wind"] = {
118346,
},
["Brewmaster Back Keg"] = {
118348,
},
["Harmonious Infusion"] = {
118351,
},
["Snow Boulder to Bounce"] = {
118352,
},
["Swift Ambush"] = {
118353,
118355,
},
["Whisperwind Periodic"] = {
118354,
},
["Snow Boulder Generator Visual"] = {
118356,
},
["Quest - Unsettled Spirit - Kill Credit"] = {
118362,
},
["Snow Boulder to End"] = {
118363,
},
["Quest - Father and Son Reunion - Summon Wu-Peng"] = {
118364,
},
["Energize 1/s"] = {
118365,
},
["Quest - Fall of Shai Hu - Unit Frame"] = {
118366,
},
["Hundred Paw Strike"] = {
118367,
118368,
},
["Slit Throat"] = {
118370,
},
["Swift Strike"] = {
118385,
128238,
141190,
141199,
246121,
246180,
333841,
442914,
442917,
},
["Reversal: Siphoning Shield"] = {
118386,
118464,
118471,
},
["Iron Gut"] = {
118387,
},
["Belly Block"] = {
118388,
},
["Summon Sha Precast"] = {
118392,
118508,
118971,
119005,
},
["Summon Sha"] = {
118393,
118422,
118970,
134439,
},
["Summon Wayward Lamb"] = {
118394,
},
["Out of Bounds -> Jade Forest (Alliance)"] = {
118396,
},
["Out of Bounds -> Jade Forest (Horde)"] = {
118398,
},
["Toss a Boom Boom"] = {
118402,
140891,
},
["The Booming Boogaloo"] = {
118403,
140894,
},
["Consumed by Hatred"] = {
118406,
127470,
128813,
},
["Beaver Yearling"] = {
118413,
},
["Raccoon Kit"] = {
118417,
},
["Tiny Water Strider"] = {
118418,
},
["Otter Pup"] = {
118419,
},
["Seek Tanks"] = {
118423,
},
["Core Beam"] = {
118430,
},
["Enraged Empowerment"] = {
118431,
},
["Hozen Boomstick Back Pack"] = {
118432,
140895,
},
["First Strike"] = {
118434,
330681,
330783,
},
["The Boom Box"] = {
118436,
},
["Cosmetic - Shadow Nova"] = {
118437,
159167,
186854,
},
["Freezing Winds"] = {
118438,
327478,
375654,
},
["Seething Hatred Guardian Aura"] = {
118439,
},
["Urn Breaking Dust Cloud"] = {
118445,
},
["Summon Lha-Po"] = {
118447,
},
["Quest - Kun-Lai Summit - Shai Hu Kill Credit"] = {
118453,
},
["Restart Engine"] = {
118476,
},
["Energize Rod"] = {
118484,
118487,
118492,
118684,
118761,
118904,
},
["Phase Transition (Spear)"] = {
118485,
},
["Phase Transition (Staff)"] = {
118486,
},
["Activating Rod"] = {
118488,
},
["Made-a-Wish"] = {
118496,
},
["Throw Coin"] = {
118497,
177475,
238566,
},
["Coin Sparkle"] = {
118498,
},
["Whirling Bramblestaff"] = {
118502,
},
["Death From Above"] = {
118505,
126743,
126744,
144208,
144210,
147010,
164061,
283019,
311767,
311774,
1216709,
1244098,
},
["Sha Inspiration"] = {
118507,
},
["Staff Slam"] = {
118512,
},
["Petrifying Strike"] = {
118514,
},
["Mogu Ghost Cosmetic"] = {
118516,
134090,
},
["Silk Wrap"] = {
439208,
},
["Kill Credit - Kang Bramblestaff"] = {
118520,
},
["Possessed by Rage"] = {
118521,
118987,
121154,
131901,
},
["Stone Block"] = {
118529,
177626,
196161,
204899,
204905,
313762,
313763,
313765,
},
["Infected Slash"] = {
118532,
},
["Celestial Boss Status Checker"] = {
118534,
118536,
},
["Sha Eruption"] = {
118535,
118537,
118626,
130061,
130062,
130065,
133566,
133570,
135300,
397503,
},
["Shock and Awe"] = {
118538,
118539,
129434,
},
["Disarmed"] = {
118542,
179667,
196892,
204724,
223559,
243158,
409694,
1217979,
1245347,
},
["Summon Hatred Sha"] = {
118543,
},
["Panicked Strike"] = {
118544,
},
["Blessing of the Inkgill Cosmetic"] = {
118545,
},
["Lash Out"] = {
118546,
118547,
193109,
307345,
333431,
1238623,
1250178,
1259830,
},
["Battle Keg"] = {
118550,
131732,
},
["Serpent Wave Summon"] = {
118551,
},
["Flesh to Stone"] = {
118552,
129782,
203685,
300722,
309055,
319602,
},
["Tail Whip"] = {
118555,
130781,
196287,
232297,
275341,
383722,
1299461,
},
["Net Toss"] = {
118558,
122254,
127667,
127668,
204790,
},
["Peace"] = {
118559,
},
["Carrot Toss"] = {
118560,
460618,
},
["The Double Shot"] = {
118561,
},
["Lifestream"] = {
118564,
118566,
},
["General Trigger to Shen-zin Su + Talk Anim 1"] = {
118571,
},
["General Trigger to Shen-zin Su + Turn Head"] = {
118572,
},
["Gnash"] = {
118573,
118576,
266288,
455487,
1328843,
},
["Springing Leap"] = {
118578,
118579,
},
["Release Spirit"] = {
118580,
191316,
192615,
221859,
221860,
232027,
232073,
232074,
232075,
232076,
232077,
234833,
234834,
234836,
234837,
234838,
234839,
234841,
234842,
234843,
234844,
234845,
234846,
234847,
234849,
234850,
234851,
234852,
234854,
234855,
234856,
234857,
234858,
1292788,
},
["Spirit Portal"] = {
118581,
118661,
},
["Stare Down"] = {
118582,
118583,
352535,
},
["Kill Credit - Brewmaster Chani"] = {
118588,
},
["Quest - The Fall of Shai Xu - Summon Shai Hu"] = {
118589,
},
["Water Cosmetic"] = {
118595,
},
["Protection of Zian"] = {
118596,
},
["Boop!"] = {
118597,
},
["Throw Crops"] = {
118602,
},
["Kill Credit - The Streetfighter"] = {
118603,
},
["Mist Incarnation Medallion"] = {
118606,
},
["Bluetip Medallion"] = {
118607,
},
["Badger Medallion"] = {
118608,
},
["Mauler Medallion"] = {
118609,
},
["Glade Singer Medallion"] = {
118610,
},
["Silkspawn Carving"] = {
118611,
},
["Archivist's Emblem"] = {
118612,
},
["Carp Hunter Feather"] = {
118613,
},
["Glade Pincher Feather"] = {
118614,
},
["Jungle Huntress Idol"] = {
118615,
},
["Reanimate Imperial Guard"] = {
118628,
},
["Healiss Oil"] = {
118630,
118631,
},
["Bathed in Rage"] = {
118633,
},
["Clever Ashyo's Healing Sphere"] = {
118639,
118640,
},
["Kill Credit - Ken-Ken"] = {
118641,
},
["Ruthers Aura"] = {
118642,
},
["Ken-Ken Rampage"] = {
118644,
118645,
},
["Grapple Opponent"] = {
118647,
},
["To the Corner!"] = {
118648,
},
["Grappled!"] = {
118649,
},
["Forcecast Body Slam"] = {
118653,
},
["To the Ground!"] = {
118654,
},
["Chuck Watermelon"] = {
118657,
129088,
},
["Throw Pearl Explosion"] = {
118659,
},
["Wiggle Flip"] = {
118663,
},
["Tail Spin"] = {
118665,
},
["Turnip Toss"] = {
118667,
},
["Reset Rods"] = {
118668,
},
["Unleash the Hoard"] = {
118671,
118673,
},
["Phase 1"] = {
118677,
268250,
1227401,
},
["Damage Disciple of Tian"] = {
118678,
},
["Honor Shrine"] = {
118680,
},
["Foreign Object!"] = {
118681,
},
["Putting My Foot Down!"] = {
118682,
},
["Tail Spring"] = {
118686,
},
["The Refreshing Bucket"] = {
118687,
},
["Rake!"] = {
118693,
},
["Purified Water"] = {
118714,
},
["Berserker Barrage"] = {
118715,
118736,
212166,
212179,
},
["Phase 3"] = {
118716,
269803,
1225222,
},
["Pandaren Kite"] = {
247124,
283673,
},
["Frenzied Hop"] = {
118748,
118749,
},
["Faded Forest Medallion"] = {
118750,
},
["Faded Forest Emblem"] = {
118751,
},
["Faded Forest Medal"] = {
118752,
},
["Faded Forest Insignia"] = {
118753,
},
["Faded Forest Badge"] = {
118754,
},
["Ride Caravan"] = {
118767,
},
["Possessed By Rage"] = {
118775,
},
["Skillet Toss"] = {
118781,
},
["Troll Scene - Resurrecting Thunder God"] = {
118786,
},
["Eject Passengers 1-4"] = {
118792,
},
["Delayed Activating Rod"] = {
118794,
119497,
},
["Achievement Complete"] = {
118797,
240382,
},
["Conjured Items"] = {
118812,
},
["Zin Spin"] = {
118823,
118851,
},
["Activate Focus Cosmetic"] = {
118853,
118896,
118898,
},
["Lucky Springtail Foot"] = {
118866,
},
["Maizer Leaf"] = {
118867,
},
["Shadow Fox Tail"] = {
118868,
},
["Mushan Horn"] = {
118869,
},
["Longfang Tooth"] = {
118870,
},
["Silkspawn Wing"] = {
118871,
},
["Plainshawk Feather"] = {
118872,
},
["Lucky \"Rabbit's\" Foot"] = {
118873,
},
["Viseclaw Carapace"] = {
118874,
},
["Tawnyhide Antler"] = {
118875,
},
["Caravan Visual"] = {
118891,
},
["Steal Essence"] = {
167844,
167845,
},
["Caravan Guardian Aura"] = {
118900,
},
["Summon Mushan"] = {
118901,
},
["Rope Left"] = {
118902,
},
["Capacitor Totem"] = {
125720,
135622,
},
["Summon Caravan 2"] = {
118908,
},
["Delay Timer"] = {
118909,
},
["Summon Mushan 2"] = {
118910,
},
["Kill Credit - Clever Ashyo"] = {
118911,
},
["Kill Credit - Master Boom Boom"] = {
118913,
},
["Throw Shuriken"] = {
118914,
121300,
},
["Immolate (Blue) (Only visible to Caster)"] = {
118915,
},
["Hozen Hat"] = {
118916,
},
["Respect"] = {
118918,
279852,
279853,
279858,
279859,
279860,
279861,
279862,
279863,
279864,
279865,
279866,
},
["Phase Shifted"] = {
118921,
},
["Smoke From Fire Slow, Small"] = {
118923,
},
["Kill Credit - The Wrestler"] = {
118928,
},
["Passive Scaling"] = {
118939,
},
["Loremaster Happy Cloud"] = {
118943,
},
["Tablet Kill Credit"] = {
118949,
},
["Died Afraid"] = {
118950,
118951,
},
["Give Peace"] = {
118952,
121297,
},
["The Tongue of Ba-Shon: Summon Lorewalker Cho"] = {
118953,
},
["The Tongue of Ba-Shon: Objective Complete"] = {
118957,
},
["Iron Protector"] = {
118958,
},
["Iron Defense"] = {
118960,
},
["Glintrok Anim Replacement Set"] = {
118967,
},
["Scalp"] = {
118972,
},
["Kill Credit - Master Windfur"] = {
118978,
},
["Steal Mask"] = {
118984,
},
["Add Steal Mask Spell"] = {
118985,
},
["Might Makes Right"] = {
118986,
},
["Reckless Inspiration"] = {
118988,
129262,
},
["Jaw Snap"] = {
118990,
},
["Quest - Kun-Lai Summit - Malevolent Fury Killed"] = {
118991,
},
["Quest - Kun-Lai Summit - Malevolent Fury Leash"] = {
118993,
},
["Saurok Achievement Aura"] = {
118994,
},
["ClearAllStringIDs"] = {
118995,
},
["The Tongue of Ba-Shon: Begin"] = {
118996,
},
["Portal Effect: Hellscream's Hope"] = {
118998,
},
["The Tongue of Ba-Shon: Cho's Meditation"] = {
118999,
},
["Portal Effect: Wayward Landing"] = {
119000,
},
["Activate Sorcerer"] = {
119003,
},
["Fierce Jab"] = {
119004,
},
["Fierce Kick"] = {
119006,
},
["ALCHEMY TEMPLATE"] = {
119009,
},
["Vicious Kick"] = {
119010,
},
["Lei Shen's Tomb - Remains Intact"] = {
119011,
},
["Awesome Potion"] = {
119013,
},
["Seeker's Point: See Quest Invis 5"] = {
119016,
},
["The Tongue of Ba-Shon: Cancel See Cho Aura"] = {
119017,
},
["Trigger Phase B1"] = {
119020,
},
["Gunpowder Cask"] = {
119034,
},
["Cosmetic - Gunpowder Cask Smoke"] = {
119035,
},
["Explode Weapons"] = {
119037,
},
["Flying Mantid Weapon"] = {
119038,
119039,
},
["Explode Eggs"] = {
119043,
},
["Copy Threat List To Target"] = {
119044,
},
["Flag on Corpse"] = {
119045,
},
["Flying Mantid Eggs"] = {
119046,
},
["Fake Stealth Despawn"] = {
119047,
},
["Transcendence Clone Target"] = {
119051,
},
["Transcendence Clone Target Trigger"] = {
119052,
},
["Transcendence Clone Visual"] = {
119053,
},
["Receive Tongue of Ba-Shon"] = {
119056,
},
["Fat Long-Flop"] = {
119057,
},
["Gauntlet Setup"] = {
119058,
},
["Taxi Spline - Valley -> Whispercloud Rise"] = {
119059,
},
["Summon Tai Ho"] = {
119061,
122092,
},
["Taxi Spline - Whispercloud Rise to Zouchin Village"] = {
119066,
},
["Taunt Sha"] = {
119067,
},
["Permanent Feign Death (Stun, Untrackable)"] = {
119073,
133407,
154633,
},
["Hundred Hand Slap"] = {
119074,
119075,
},
["Glintrok Scout Warning Visual"] = {
119076,
},
["Fluid Like Water"] = {
119077,
},
["Volatile Greenstone Brew"] = {
119091,
},
["Standard Protocol Explosion Aura"] = {
119295,
},
["Pandaren Mug"] = {
119296,
},
["Inferno Charge"] = {
119405,
},
["Reckless Roundhouse"] = {
119301,
},
["Fel Meteor"] = {
119302,
199044,
218962,
218966,
},
["Cancel Challenger's Torch"] = {
119304,
},
["Stream of Blades"] = {
119311,
119314,
119315,
119337,
119338,
123126,
123127,
123128,
124320,
124321,
},
["Glintrok Treasure - Goblet"] = {
119341,
},
["Bombs"] = {
167180,
274805,
274816,
},
["Glintrok Treasure - Chest"] = {
119343,
},
["Shado-Pan Spike Trap Open"] = {
119344,
},
["Besiege"] = {
119345,
119346,
119347,
1227330,
1227470,
1237120,
1247194,
},
["Shado-Pan Spike Trap Armed"] = {
119348,
},
["Arm Shado-Pan Spike Trap"] = {
119349,
},
["Glintrok Treasure - Sack"] = {
119350,
},
["Focus Power"] = {
119358,
},
["Activate Warlord"] = {
119375,
},
["Siege Explosive"] = {
119376,
119377,
119380,
119386,
119388,
119393,
},
["Activate Bandit"] = {
119378,
},
["Activate Mad"] = {
119379,
},
["Leg Sweep"] = {
119381,
128787,
164392,
174417,
285270,
292306,
397899,
458605,
},
["Jade Pounce"] = {
119382,
131209,
},
["Slaver Slap"] = {
119389,
},
["Shado-Pan Spike Trap"] = {
119391,
},
["Charging Ox Wave"] = {
119392,
121948,
123687,
125084,
},
["Terror Shards"] = {
119394,
119401,
119402,
},
["Zero Energy + Custom Regen"] = {
119417,
120284,
133958,
},
["Shado-Pan Spike Trap Explosion Forcecast"] = {
119421,
},
["Shado-Pan Spike Trap Object Summon"] = {
119422,
},
["Stealth Mantid Transform"] = {
119423,
},
["Shado-Pan Spike Trap Summon Forcecast"] = {
119429,
},
["Mogu Slave Chain"] = {
119435,
},
["Raise Lava (Splash)"] = {
119436,
},
["Zin'Jun's Blindfold"] = {
119437,
119617,
},
["Kill Credit - Hackiss"] = {
119439,
},
["Kill Credit - Tankiss"] = {
119440,
},
["Zin'Jun's Blindfold APPLY"] = {
119441,
},
["Kill Credit - Healiss"] = {
119442,
},
["Endless Rage"] = {
119586,
119587,
119592,
202296,
280283,
456105,
456106,
456107,
},
["Monkey On Your Back!"] = {
119451,
},
["Heel"] = {
119452,
119453,
},
["Update Stage"] = {
119461,
},
["Battle Pet Training"] = {
119467,
125610,
},
["Bulwark"] = {
119476,
158198,
160523,
160533,
204652,
265010,
265013,
270839,
279410,
373905,
373914,
381649,
395093,
},
["Summon Grayson"] = {
119484,
},
["Energize -1/s"] = {
119490,
},
["Paw Punch"] = {
119496,
},
["Punch You"] = {
119504,
},
["Kick You"] = {
119506,
},
["Pound You"] = {
119510,
119511,
},
["Crushing Attack"] = {
119513,
},
["Crushing Attacks"] = {
119514,
},
["Wheelbarrow Roll"] = {
119517,
119520,
119540,
},
["Wheel Punch"] = {
119526,
},
["CPR: Breathe"] = {
119527,
},
["Sunflare Kick"] = {
119535,
},
["Create Chaos"] = {
119537,
},
["Quest - Kun-Lai Summit - Sha Pool Effect"] = {
119542,
},
["Energize 2/s"] = {
119545,
472515,
},
["Energize -4/s"] = {
119546,
},
["Wounded Crewman Healing Tracker Proc"] = {
119550,
},
["Wounded Crewman Heal Tracker Dummy"] = {
119551,
},
["Ping Zin'Jun's Left Hand"] = {
119562,
},
["Quest - Kun-Lai Summit - Loremaster Staff Bunny Visual"] = {
119563,
},
["Savage Strikes"] = {
119569,
180163,
180170,
190683,
190684,
},
["Despawn Persistent/Area Triggers"] = {
119581,
},
["Purifying Brew"] = {
119582,
},
["Quest - Kun-Lai Summit - Summon Staff Pers. Invis"] = {
119585,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Staff"] = {
119588,
},
["Quest - Kun-Lai Summit - Jinyu Mere Staff Event Dummy"] = {
119591,
},
["Bitter Thoughts"] = {
119601,
119610,
456639,
},
["Shadow on Ground Visual"] = {
119606,
122106,
},
["Sha Extraction"] = {
119613,
120030,
},
["Quest - Kun-Lai Summit - Gorai Event Summon Sha"] = {
119614,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Sha"] = {
119615,
},
["Summon Scout Wei-chin"] = {
119616,
},
["Quest - Kun-Lai Summit - Start Gorai Event"] = {
119621,
},
["Growing Anger"] = {
119622,
119637,
456112,
456113,
},
["Summon Scout Jai-gan"] = {
119623,
},
["Summon Scout Ying"] = {
119624,
},
["Summon Scout Long"] = {
119625,
},
["Ground Runes"] = {
119627,
},
["Reflective Shields"] = {
119630,
119632,
},
["Quest - Kun-Lai Summit - Cancel Mei Stun"] = {
119631,
},
["Cowardace"] = {
119634,
},
["Helping Shu Quest Credit"] = {
119644,
},
["Helping Doshu Quest Credit"] = {
119646,
},
["Summon Shomi"] = {
119648,
129570,
},
["Energy Usage"] = {
119650,
},
["Mana Usage"] = {
119651,
},
["Boom Fuse"] = {
119663,
},
["Take Treasure!"] = {
119664,
},
["Cosmetic - Rope (Base -> Base)"] = {
119666,
},
["Fire Trap"] = {
155623,
},
["Treasure Toss"] = {
119668,
},
["Boom Defuse"] = {
119672,
},
["Boom Defuse Area"] = {
119680,
},
["Ooked in the Dook!"] = {
119681,
},
["Ook the Village!"] = {
119683,
},
["Forcecast Boom Defuse"] = {
119687,
},
["Power Arrow"] = {
119695,
},
["Carrying Explosives"] = {
119698,
121986,
346686,
},
["Power Arrows"] = {
119699,
},
["Blessing of the Inkgill"] = {
119701,
},
["Bomb Armed"] = {
119702,
},
["Summon Mantid Soldier"] = {
119706,
119781,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Trigger Waterspeaker"] = {
119718,
},
["Niuzao's Knockback Aura"] = {
119726,
},
["Niuzao's Knockback"] = {
119727,
},
["Throw Jade On Ground"] = {
119728,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Dummy"] = {
119729,
},
["Abandon \"Make A Fighter Out of Me\" Clean Up"] = {
119730,
},
["Cancel Make Vehicle"] = {
119735,
},
["Cancel Fight For Your Life"] = {
119736,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Summon Sha"] = {
119737,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Force Player Summon Sha"] = {
119738,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Kill Pool"] = {
119739,
},
["Taoshi Guardian Aura"] = {
119744,
129110,
},
["Lift Loose Brick"] = {
119746,
},
["Quest - Kun-Lai Summit - Accept Waterspeaker's Staff"] = {
119753,
},
["Quest - Kun-Lai Summit - Rescue Dissenter"] = {
119777,
},
["AICast Summon Taoshi"] = {
119779,
},
["Summon Healing Sphere"] = {
119796,
},
["Wounded NPC Healing Tracker Proc"] = {
119800,
},
["Wounded NPC Heal Tracker Dummy Aura"] = {
119802,
},
["Serrated Blade"] = {
119840,
120166,
},
["CSA Area Trigger Dummy Timer Aura D"] = {
119844,
127976,
138066,
},
["CSA Area Trigger Dummy Timer Aura E"] = {
119846,
127977,
},
["Drop Weapon"] = {
119847,
119848,
},
["Anim Replacement - Walk to Sprint"] = {
119851,
},
["Throw Away Barrel"] = {
119855,
119857,
120457,
120508,
},
["Slow Bomb Visual"] = {
119863,
},
["Rolling"] = {
119865,
136823,
388329,
408506,
},
["Trigger Taoshi Final Exit"] = {
119868,
},
["Sha of Anger Clear-Out Spell Effect"] = {
119870,
},
["Sha of Anger Clear-Out Spell Main"] = {
119871,
},
["Tempest"] = {
188369,
192234,
199920,
200198,
210822,
272331,
274435,
466931,
466940,
466947,
466950,
1287059,
},
["Trapped: Dusty SleepUp"] = {
119876,
},
["Quest - Kun-Lai Summit - Finish Gorai Event"] = {
119877,
},
["Quest - Kun-Lai Summit - Summon Mei for Event"] = {
119878,
},
["Sha Light Beacon"] = {
119879,
},
["Ghost Iron Key"] = {
119880,
},
["Quest - Kun-Lai Summit - Clean Up Ritual Event"] = {
119882,
},
["Trigger Mantid Bombs"] = {
119883,
},
["Summon Final Xuen"] = {
119889,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker (Area Version)"] = {
119891,
},
["Raise Lava (No Splash)"] = {
119896,
},
["Trogg On Fire"] = {
119897,
},
["Command Demon"] = {
119898,
},
["Cauterize Master"] = {
137179,
159017,
},
["Summon Pet Fish"] = {
119900,
119926,
},
["Taoshi Force Stealth"] = {
119908,
},
["Pet Gently"] = {
119912,
},
["Offer Food"] = {
119916,
256177,
},
["Light Nudge"] = {
119917,
},
["Approach Cautiously"] = {
119918,
},
["Interact With Ruthers"] = {
119919,
},
["Pool of Life"] = {
127957,
128011,
128016,
},
["Mann's Man: Summon Hao Rubble"] = {
119923,
},
["Bubble"] = {
119924,
172702,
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
["Weakness"] = {
119925,
},
["Remove Doubt"] = {
119934,
},
["Quest - Kun-Lai Summit - Shai-Hu Death Ping"] = {
119935,
},
["Jinyu Fishing"] = {
119936,
},
["Sap Puddle"] = {
119939,
120591,
123112,
},
["Sap Residue"] = {
120070,
},
["Momo Appears Cloud"] = {
119947,
},
["Ruthers' Knockback"] = {
119950,
},
["Ruthers' Bite"] = {
119951,
},
["Summon Ruthers"] = {
119953,
},
["Summon Bluesaddle"] = {
119954,
},
["Summon Bag-of-Rocks"] = {
119955,
},
["Dread Spray"] = {
119956,
119958,
120047,
},
["Blessing of the Pearlfin"] = {
119966,
},
["Jade Mines Cave-In"] = {
119967,
},
["Summon Experienced Guide (Gossip)"] = {
119968,
},
["Quest - Father and Son Reunion - Wu-Peng Rescued"] = {
119969,
},
["Quilen Pounce Recovery"] = {
119970,
},
["Jade Mines Cave-In Dustfall"] = {
119972,
},
["Quest - Father and Son Reunion - Award Kill Credit"] = {
119977,
},
["Fire Lotus Incense (Visual)"] = {
119978,
},
["Whirling Dervish"] = {
121251,
121252,
135696,
261508,
261510,
261511,
},
["Jinyu Raft"] = {
119987,
},
["Fishing Pole"] = {
119989,
150189,
225317,
1214875,
},
["Summon Sappling"] = {
119990,
119991,
120071,
},
["Summon Mogu Fleshrender Event"] = {
120012,
},
["Calm Before the Storm"] = {
120014,
},
["Bloody Suicide"] = {
120022,
},
["Seismic Slam"] = {
120024,
142849,
142851,
143586,
162228,
175289,
262054,
263692,
297746,
297747,
308454,
308455,
308463,
407502,
407503,
408543,
},
["Jail Break"] = {
120025,
},
["Quest - Father and Son Reunion - Summon Completion Wu-Peng"] = {
120028,
},
["Jade Spirit (Passive)"] = {
120033,
},
["Quest - Kun-Lai Summit - Gorai to Staff Beam Dummy"] = {
120039,
},
["Fresco Scene"] = {
120049,
120134,
132208,
},
["Lumbering Charge"] = {
120051,
120052,
134526,
134527,
136335,
142587,
142588,
145077,
145079,
145081,
183801,
183802,
183805,
274951,
274952,
274954,
274955,
1232597,
1232600,
1232601,
1232603,
},
["Quest - Kun-Lai Summit - The Ritual - Cleansing Corpse Kill Credit + Phase"] = {
120058,
},
["Eat Trog"] = {
120064,
},
["Musk Cloud"] = {
120067,
120068,
},
["Wrangle Celestial Kitten"] = {
120072,
},
["Quest - Kun-Lai Summit - Corpse Cleansing Dummy"] = {
120073,
},
["Vicious Tear"] = {
120076,
},
["Yak Bash"] = {
120077,
},
["Boss Emote - Emperor 5"] = {
120078,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Despawn Summons"] = {
120085,
},
["Incite Frenzy"] = {
120093,
206725,
},
["Summon Blades"] = {
120094,
},
["Mantid Execution"] = {
120104,
},
["Quest - Kun-Lai Summit - Player Summon Quest Staff"] = {
120105,
},
["Adjules Chow Time"] = {
120113,
},
["Horde Intro Scene"] = {
120114,
},
["Quest - Kun-Lai Summit - Force Player Cleanup Sha"] = {
120116,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pools"] = {
120121,
},
["Weapon Rack"] = {
120122,
201315,
},
["Potion of Brute Strength"] = {
120125,
},
["Unstable Healing Potion"] = {
120126,
},
["What's Mined Is Yours: Completion"] = {
120128,
},
["Mantid Marker Blue"] = {
120130,
},
["Mantid Marker Red"] = {
120133,
},
["Mantid Marker Green"] = {
120135,
},
["Crossbow"] = {
120137,
334920,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pool Visual"] = {
120138,
},
["Summon Crossbows"] = {
120139,
},
["Portal Effect: Dalaran, Ancient"] = {
120144,
228507,
},
["Wounded Defender Despawn Aura"] = {
120150,
},
["What's Mined Is Yours: Ping Foreman"] = {
120153,
},
["Summon Ku-Mo"] = {
120154,
122096,
127968,
},
["Wounded Defender Heal Tracker Dummy Aura"] = {
120156,
},
["What's Mined Is Yours: Mann Love"] = {
120158,
},
["Turned to Stone"] = {
120162,
319611,
1235273,
},
["Sprite Ejected"] = {
120164,
},
["Coin of Blessings"] = {
120171,
},
["Coin of Serendipity"] = {
120172,
},
["Coin of Luck"] = {
120173,
},
["Coin of Good Fortune"] = {
120174,
},
["Luckydo Coin"] = {
120175,
},
["Lorewalker's Mark"] = {
120176,
},
["Lorewalker's Emblem"] = {
120177,
},
["Lorewalker's Sigil"] = {
120178,
},
["Lorewalker's Medallion"] = {
120179,
},
["Lorewalker's Insignia"] = {
120180,
},
["Dragon Cannon"] = {
120205,
120706,
125644,
},
["Pure Light Visual"] = {
120216,
},
["Track Switch Visual (Opened)"] = {
120228,
},
["Track Switch Visual (Closed)"] = {
120229,
},
["Spawn Fodder 01"] = {
120230,
120231,
},
["Spawn Fodder 02"] = {
120233,
120234,
},
["Spawn Fodder 03"] = {
120239,
120240,
},
["Spawn Fodder 04"] = {
120241,
120242,
},
["General Trigger - 30 - Self"] = {
120253,
},
["Mountainscaler Mark"] = {
120254,
},
["Mountainscaler Medal"] = {
120255,
},
["Mountainscaler Emblem"] = {
120256,
},
["Mountainscaler Insignia"] = {
120257,
},
["Mountainscaler Badge"] = {
120258,
},
["Conqueror's Flames"] = {
120266,
},
["Caustic Tar"] = {
120778,
},
["Slowed"] = {
120270,
128358,
206826,
212600,
239448,
},
["Dragon Cannon AICast"] = {
120276,
},
["Jeweled Macaw Aura"] = {
120279,
},
["Jeweled Macaw Aggro"] = {
120280,
},
["Ping Jeweled Macaw"] = {
120281,
},
["Summon Sik'thik Limb"] = {
120282,
},
["Infested"] = {
120283,
170423,
174761,
260477,
310620,
328418,
434500,
452250,
1245672,
1245742,
1271961,
1292236,
1296341,
1296345,
1296346,
},
["Cosmetic Fighting"] = {
120286,
120287,
},
["Dread Expanse"] = {
120289,
},
["Pearlfin Completion"] = {
120290,
},
["Flag Fireworks"] = {
120291,
120294,
120295,
},
["Send Wave"] = {
120293,
},
["Spawn Fodder Master"] = {
120297,
120307,
},
["Bind Spirit"] = {
122024,
122025,
124822,
211967,
228394,
228395,
228470,
255589,
375751,
1263634,
},
["Horrendous Shout"] = {
120304,
120310,
},
["Quest - Kun-Lai Summit - Defense of Shado-Pan Completion Ping (NLC)"] = {
120311,
},
["Test Amber State"] = {
120313,
},
["Emperor's Brand"] = {
120325,
120329,
120330,
120331,
},
["Quest - Arrow Visual"] = {
120326,
},
["Save Cliffhanger 1"] = {
120327,
},
["Save Cliffhanger 2"] = {
120328,
},
["Stormwind Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120346,
},
["Trigger Fire Trap"] = {
120349,
},
["Summon Varian"] = {
120352,
135297,
},
["Alliance Ship Periodic"] = {
120356,
},
["Barrage"] = {
120360,
120361,
150881,
150884,
173273,
188822,
216149,
216150,
216151,
218947,
218959,
264953,
264984,
285053,
285054,
312467,
312468,
312473,
358306,
358308,
358312,
358318,
363350,
363351,
364374,
459796,
1258489,
1258495,
1258499,
1260701,
1299830,
},
["Quest - Kun-Lai Summit - Light Incense Kill Credit"] = {
120362,
},
["Pure Light"] = {
120363,
120366,
454653,
},
["Knockback Trap"] = {
120365,
},
["I'll Take That!"] = {
120368,
},
["Trigger Zuni Whisper"] = {
120370,
},
["Pillar Sweep"] = {
120372,
},
["Trigger Guards to Jump"] = {
120376,
},
["Spirit Assault"] = {
246884,
246889,
},
["Pillar Strike"] = {
120383,
},
["Magnaw Submerge"] = {
120384,
},
["Set Spawn Location"] = {
120385,
},
["Reverse General Trigger 1"] = {
120386,
253614,
258014,
},
["Trigger Guards to Jump 1"] = {
120387,
},
["Seek the Light"] = {
120388,
120392,
120441,
129122,
},
["Trigger Guard 3"] = {
120393,
},
["Eternal Darkness"] = {
120406,
428283,
},
["Trigger Guard 4"] = {
120396,
},
["Sha Possessed"] = {
120398,
},
["Barrel Holder"] = {
120399,
},
["Sprite Holding Volatile Orb, Both Hands Holding"] = {
120401,
},
["Carrying Caustic Tar"] = {
120402,
123032,
},
["Barrel Ride Vehicle, Ready"] = {
120403,
},
["Grab Barrel"] = {
120405,
},
["Full Energy"] = {
120409,
},
["Sprite Holding Volatile Orb"] = {
120412,
},
["Ready Barrel"] = {
120413,
},
["Throw Volatile Orb"] = {
120495,
},
["Reverse General Trigger 3"] = {
120417,
},
["Varian's Phase/Invis Aura"] = {
120418,
},
["Throw Shado-Pan Sword"] = {
120431,
120432,
},
["Clear Ravage"] = {
120439,
},
["Mogu Jump"] = {
120443,
120444,
},
["Drain Barrel"] = {
120447,
120462,
120474,
},
["Looney Toons Smoke Combat"] = {
120452,
},
["Challenge Mode Start - Channel"] = {
120454,
},
["Zero Energy"] = {
120470,
},
["Drain Barrel (Base)"] = {
120473,
},
["Shado-Pan Sword Flavor Aura"] = {
120486,
},
["Sword Whirl"] = {
120487,
120489,
},
["Tantrum Kick"] = {
120488,
},
["Sword Whirl Allowed Aura"] = {
120490,
},
["Taxi: Serpent's Spine to East Temple"] = {
120491,
},
["Performing Last Rites"] = {
120492,
1225869,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals"] = {
120493,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals pt. 2"] = {
120494,
},
["Quest - Kun-Lai Summit - Liu of the Thousand Blows Kill Credit"] = {
120496,
},
["Quest - Kun-Lai Summit - Summon Liu Spirit"] = {
120497,
},
["Quest - Kun-Lai Summit - Force Player to Summon Liu Spirit"] = {
120498,
},
["Summon Raider Mushan"] = {
120500,
},
["Drop Shado-Pan Sword"] = {
120503,
120504,
},
["Kick the Barrel"] = {
120505,
},
["Quest - Kun-Lai Summit - To The Wall! Flight Path"] = {
120506,
},
["Cleansing"] = {
120509,
285240,
304911,
306608,
307733,
307885,
308210,
361487,
406549,
427848,
444171,
1294872,
},
["Forcecast Drain Barrel"] = {
120511,
120513,
},
["Large Blue Aura"] = {
120518,
},
["Quest - Kun-Lai Summit - Shado-Master Zhiyao Kill Credit"] = {
120535,
},
["Quest - Kun-Lai Summit - Summon Zhiyao Spirit"] = {
120536,
},
["Quest - Kun-Lai Summit - Force Player to Summon Zhiyao Spirit"] = {
120537,
},
["Bomb Button"] = {
120538,
},
["Boot 'Em Off the Wall!"] = {
120546,
},
["Defender of the Gate"] = {
120547,
},
["Valley of Power Scenario: Skybox Effect"] = {
120549,
},
["Rising Serpent Fist Effect"] = {
120550,
},
["The Humble Grummle"] = {
120557,
},
["Bombard Protection"] = {
120561,
},
["Transform to Grummle Effect"] = {
120565,
},
["Transform to Grummle"] = {
120566,
},
["Varian Gets Punched Scene"] = {
120568,
},
["Lorewalker Story Actor"] = {
120576,
},
["Storytime: The Humble Grummle"] = {
120580,
},
["Glyph of the Heavens"] = {
120581,
124466,
},
["Forcecast The Humble Grummle"] = {
120582,
},
["Sap Spray"] = {
120586,
},
["Storytime"] = {
120589,
1298009,
1301003,
},
["Pose"] = {
120613,
120650,
120651,
},
["Quest - Kun-Lai Summit - Shiya Boldblade Kill Credit"] = {
120622,
},
["Quest - Kun-Lai Summit - Summon Shiya Spirit"] = {
120623,
},
["Quest - Kun-Lai Summit - Force Player to Summon Shiya Spirit"] = {
120625,
},
["Summon Dreadspinner Wall Crawler"] = {
120627,
},
["Waterspout and Huddle Timing"] = {
120638,
},
["Bronze"] = {
120661,
415564,
443452,
443453,
443520,
1229352,
1229353,
1229354,
},
["Stone"] = {
120663,
138155,
168975,
173540,
173584,
190832,
267336,
267377,
279973,
279976,
},
["Naked and Afraid"] = {
120669,
131852,
131853,
},
["Horde Intro Cannonfire"] = {
120673,
},
["Summon Soul Severer Orb"] = {
120674,
},
["Soul Severer Cosmetic Spell"] = {
120677,
131692,
},
["Dire Beast"] = {
120694,
191184,
459884,
1306960,
},
["Ghost Essence"] = {
120681,
120764,
120805,
120808,
120943,
121109,
121131,
121132,
},
["Horde Intro Cannonfire HITS"] = {
120682,
},
["Crocolisk Sleep"] = {
120683,
},
["Shoot Me Aura"] = {
120685,
},
["Shadow Explosion, Cosmetic"] = {
120686,
},
["Shadow Explosion, Cosmetic (CREATURE)"] = {
120689,
},
["Zouchin Village - Zandalari Attack"] = {
120690,
},
["Fires of Anger"] = {
120698,
},
["Knockback, Area 150"] = {
120702,
},
["Transformation Smoke Visual"] = {
120704,
},
["Horde Intro Alliance Cannonfire"] = {
120705,
},
["Revitalized Spirit"] = {
120717,
},
["Reverse Cast Ride (Allow Aura While Dead)"] = {
120718,
},
["Cosmetic - Eat Raw Meat"] = {
120719,
129363,
},
["Lorewalker Stage Effect - Light Beam: Feralas Blue"] = {
120720,
},
["Dreadspinner Ping"] = {
120737,
},
["Summon Yak - Neverrest Cart - 1"] = {
120739,
},
["Summon Yak - Neverrest Cart - 2"] = {
120740,
},
["Summon Ji-Lu's Cart -> Vehicle"] = {
120741,
},
["Cloud of Anger"] = {
120743,
120824,
142432,
},
["Hate Periodic (DNT)"] = {
120744,
},
["Mantid Army"] = {
120745,
123463,
},
["Orgrimmar Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120750,
},
["Glaive Toss"] = {
120755,
120756,
120761,
121414,
135559,
135582,
136062,
196916,
213831,
273608,
273771,
275316,
275317,
289895,
289896,
424234,
1295035,
1309913,
},
["Frantic Fighter"] = {
120757,
},
["Rising Speed"] = {
120758,
},
["Quest - Kun-Lai Summit - Taxi Path Off Wall"] = {
120762,
},
["Quest - Kun-Lai Summit - Summon Lao-Chen for Transition off Wall"] = {
120763,
},
["Amplification"] = {
120765,
120803,
120804,
120806,
179934,
},
["Incantation of Amber"] = {
120766,
120814,
},
["Launch Quest - The Lorewalkers"] = {
120771,
},
["Caustic Tar Clear Boss Buff"] = {
120772,
},
["Spear Thrust"] = {
120775,
269096,
},
["Little Scamp"] = {
120776,
120777,
},
["Channel Flame"] = {
120784,
},
["Cascade"] = {
120840,
127631,
260886,
277192,
},
["Nope: Dragon Gun Area Flames"] = {
120796,
},
["Quest - Kun-Lai Summit - Keg Bomb Movement Tracker"] = {
120812,
},
["Relentless"] = {
120817,
196029,
240956,
316877,
326597,
391755,
393895,
},
["Fixate Immunity"] = {
120832,
318060,
},
["Summon Lucky Bluestring"] = {
120833,
},
["Totally Bombed"] = {
120841,
},
["Ignite Keg"] = {
120842,
},
["Keg Detonation"] = {
120843,
},
["Incantation of Absinthe"] = {
120848,
120849,
},
["Incantation of Sound"] = {
120850,
120851,
120883,
120884,
},
["Incantation of Wind"] = {
120852,
120853,
},
["Pandaren Arrows 01 Stack"] = {
120856,
},
["Quest - Kun-Lai - Move Player Back to Start Point"] = {
120857,
},
["Frozengore's Knockback"] = {
120859,
},
["Frozengore's Knockback Aura"] = {
120860,
},
["Replace Stand with Dance"] = {
120861,
},
["Replace Stand with Cheer"] = {
120862,
},
["Replace Stand with Rude"] = {
120863,
},
["Replace Stand with Shout"] = {
120864,
},
["Replace Stand with Laugh"] = {
120866,
},
["Replace Stand with Applaud"] = {
120867,
},
["Nope: Pop Sound"] = {
120874,
},
["Nope: Dragon Gun Area Flames Hatchling"] = {
120889,
},
["Spawn Invisibility, 5 sec"] = {
120918,
},
["Spawn Invisibility, 8 sec"] = {
120919,
},
["Spawn Invisibility, 10 sec"] = {
120920,
},
["Spawn Invisibility, 2 sec"] = {
120921,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lao-Chen (Start)"] = {
120922,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Ban"] = {
120923,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Suna"] = {
120924,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lin"] = {
120925,
},
["Saurok MountSelf Anim"] = {
120927,
},
["Cut You!"] = {
120928,
},
["Quest - Generic Quest Ping"] = {
120931,
},
["Quest - Kun-Lai Summit - Summon Barrel Bunny"] = {
120933,
},
["Quest - Kun-Lai Summit - Force Creator to Summon Barrel Bunny"] = {
120934,
},
["Rising Rage"] = {
120935,
421994,
},
["Blackout!"] = {
120936,
},
["Quest - Kun-Lai Summit - Launch Yaungol Oil Barrel"] = {
120937,
},
["Floor Tile"] = {
120941,
},
["Sha"] = {
120944,
},
["Moo Juice"] = {
120945,
},
["Cho Cho Go Go!"] = {
120947,
},
["Slippery Trap"] = {
120950,
},
["Stop Trap"] = {
120951,
},
["Quest - Generic Quest Ping 2"] = {
120952,
},
["Falling Down: Lann's Web"] = {
120953,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup"] = {
120956,
},
["Quest - Kun-Lai Summit - Force Demon Creator Cleanup"] = {
120957,
},
["Makeshift Pandaren Grenade"] = {
120963,
},
["East Temple Smoke Bomb"] = {
120967,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup 2"] = {
120973,
},
["Detect Player"] = {
120979,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Camera"] = {
120988,
},
["Quest - Kun-Lai Summit - Board Camera"] = {
120991,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Camera Vehicle"] = {
120992,
},
["Quest - Kun-Lai Summit - Camera Channel Beam"] = {
120999,
},
["Remove 85% Flag on Mantid"] = {
121001,
},
["Periodic Aura, Remove 85% Flag on Mantid"] = {
121002,
},
["Summon Rampaging Yeti"] = {
121003,
},
["Trigger Rampaging Yeti"] = {
121005,
},
["Kick Keg Bomb"] = {
121009,
},
["Mana Attunement"] = {
121039,
},
["Clear Ghost Essence"] = {
121088,
},
["Quest - Generic Quest Ping 3"] = {
121096,
},
["Decapitating Swipe"] = {
121100,
},
["Quest - Kun-Lai Summit - Launch Finish This!"] = {
121108,
},
["Challenge Mode - 3 Second Warning"] = {
121110,
},
["Encased in Resin"] = {
121116,
121448,
},
["Hellscream's Gift: Teleport Out Blackout"] = {
121123,
},
["Touch of Death Notification"] = {
121125,
1221044,
},
["Touch of Death Notification Driver"] = {
121128,
},
["Set Focus"] = {
121136,
},
["Shoot Focus"] = {
121137,
},
["Force Summon Garrosh"] = {
121139,
},
["Quest - Kun-Lai Summit - Summon Suna for Transition"] = {
121140,
},
["Quest - Kun-Lai Summit - Summon Ban for Ride"] = {
121142,
},
["Quest - Kun-Lai Summit - Board Balloon"] = {
121143,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon"] = {
121144,
},
["Quest - Kun-Lai Summit - Summon Baloon for Ride"] = {
121145,
},
["Quest - Kun-Lai Summit - Board Balloon Seat 3"] = {
121149,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon Seat 3"] = {
121150,
},
["Quest - Kun-Lai Summit - End Baloon Ride"] = {
121151,
},
["Challenge Mode - 2 Second Warning"] = {
121155,
},
["Challenge Mode - 1 Second Warning"] = {
121156,
},
["Challenge Mode - 0 Second GO"] = {
121157,
},
["Challenge Mode - Completed Emote"] = {
121158,
},
["Challenge Mode - Difficulty Aura"] = {
121159,
},
["Despawn"] = {
121169,
150822,
183702,
193254,
208488,
263169,
264891,
272919,
284807,
286159,
287368,
296884,
297519,
298350,
298835,
299845,
299911,
299949,
300132,
307842,
309004,
309672,
310146,
311279,
314840,
314844,
317940,
319645,
322901,
332081,
336091,
337909,
346295,
352403,
354451,
418988,
1310453,
},
["Hurl Shield"] = {
121173,
},
["Summon Gu'jaw"] = {
121178,
},
["Summon Gor'jaw"] = {
121179,
},
["Contemplation"] = {
342175,
},
["Quest - Kun-Lai Summit - Summon Ban Guardian"] = {
121187,
},
["Summon Spawn of Gu'jaw"] = {
121191,
},
["Greater Tiger Fang Inscription"] = {
126997,
},
["Greater Tiger Claw Inscription"] = {
126996,
},
["Greater Ox Horn Inscription"] = {
126994,
},
["Greater Crane Wing Inscription"] = {
126995,
},
["Paragon 5"] = {
121198,
},
["Quest - Kun-Lai Summit - Ban Summons Cleanup"] = {
121199,
},
["Carrying Hay Bale"] = {
121202,
121204,
121206,
121207,
121208,
121209,
},
["Gor'jaw Arrival"] = {
121203,
},
["Quest - Kun-Lai Summit - Summon Ban for Monastery"] = {
121205,
},
["Carrying Picnic Basket"] = {
121210,
121211,
121212,
121213,
121214,
121215,
},
["Carrying Grain Basket"] = {
121216,
121218,
121222,
121225,
121226,
121227,
},
["Yellow Ball Aura"] = {
121217,
},
["Purple Ball Aura"] = {
121219,
},
["Green Ball Aura"] = {
121220,
},
["Orange Ball Aura"] = {
121221,
},
["Hawkmaster with Hawk Aura"] = {
121240,
},
["Into the Mists Scene"] = {
121243,
},
["Spirit of Fury"] = {
121244,
},
["Growing Rage"] = {
121246,
342728,
},
["Into the Mists MASTER"] = {
121248,
},
["Poke You!"] = {
121249,
},
["Keg Smash"] = {
121253,
121255,
123063,
128847,
165148,
172780,
209152,
242686,
317495,
330911,
432228,
432229,
},
["Quest - Kun-Lai Summit - Yaungol Oil Effect"] = {
121258,
},
["Throw Hay Bale"] = {
121264,
},
["Throw Picnic Basket"] = {
121266,
},
["Throw Grain Basket"] = {
121269,
},
["Summon Niuzao Strongarm"] = {
121270,
},
["Spawn Mantid Fliers Aura"] = {
121276,
},
["Quest - Kun-Lai Summit - Ban Quest Ping"] = {
121277,
},
["Power Strikes"] = {
121283,
},
["Grummle Floot"] = {
121294,
140960,
},
["Nurong's Cannon Shot"] = {
121298,
121299,
},
["Mogu Spectre Visual"] = {
121303,
},
["Summon Personal Nurong's Gun Vehicle"] = {
121307,
},
["Nurong's Gun Vehicle Visual Aura"] = {
121321,
},
["Zouchin Village (Cloudy/Light Rain)"] = {
121323,
},
["Furious Blow"] = {
121445,
},
["Quick-Dry Resin"] = {
122063,
},
["Klaxxi Tuning Fork"] = {
121490,
122796,
126377,
},
["Resonating Pulse"] = {
121491,
121492,
121503,
121515,
121516,
121530,
121531,
121539,
121540,
128460,
128461,
},
["Resonating Pulse Despawn"] = {
121493,
},
["ScaryCam"] = {
121529,
},
["Fear of the Dark"] = {
121532,
296800,
},
["Amber Vomit"] = {
121533,
123472,
},
["Ping Random Unburrow Bunny"] = {
121534,
},
["Dark Iron Sniper Rifle"] = {
121535,
},
["See Quest Invis 05 (Paragon 1)"] = {
121537,
},
["Self Submerge Trigger"] = {
121538,
},
["Summon Fei Li"] = {
121542,
},
["Into the Mists TELEPORT TIMER"] = {
121543,
},
["Into the Mists MASTER 02"] = {
121544,
},
["Into the Mists Scene - JF"] = {
121545,
},
["Jade Forest - Unlearned Flight to Cliffside 01"] = {
121553,
},
["Jade Forest - Unlearned Flight to Cliffside 02"] = {
121554,
},
["Jade Forest - Unlearned Flight to Cliffside 03"] = {
121555,
},
["Jade Forest - Unlearned Flight to Cliffside 04"] = {
121556,
},
["Replace Stand with No"] = {
121568,
},
["Replace Stand with Cry"] = {
121569,
},
["Replace Stand with Ready 1H"] = {
121571,
},
["Portal Effect: Wreck of the Sky Shark"] = {
121574,
121606,
},
["Cannon Barrage"] = {
121577,
121605,
121607,
121608,
121609,
121610,
121611,
121613,
127529,
127530,
142058,
148159,
156128,
156129,
168129,
168511,
168515,
168537,
168552,
168820,
168822,
168927,
168929,
169079,
172593,
172594,
173470,
173477,
175118,
175119,
175144,
175145,
176126,
176127,
176128,
176129,
176131,
256369,
256371,
256372,
258850,
259301,
260283,
260341,
274421,
274488,
274490,
280676,
280677,
280678,
281926,
282363,
282377,
282378,
284820,
433047,
1312590,
1312593,
1312594,
},
["Malevolence"] = {
121580,
154439,
154440,
342377,
430014,
474724,
},
["Create Archery Target"] = {
121618,
},
["Galleon Anim Replacement Set"] = {
121619,
},
["Between a Saurok and a Hard Place"] = {
121626,
},
["Forcecast Between a Saurok and a Hard Place"] = {
121627,
},
["Riot Shield Throw Away"] = {
121628,
121629,
},
["Draw Essence"] = {
121631,
121644,
121880,
152325,
152328,
},
["The Klaxxi Council: Begin Taxi"] = {
121637,
},
["Storytime: Between a Saurok and a Hard Place"] = {
121643,
124938,
},
["Forcecast Riot Shield Throw Away"] = {
121649,
},
["Drop All Remaining Archery Targets"] = {
121654,
},
["Grunt Reaction - Ranged"] = {
121724,
},
["Summon Taran Zhu"] = {
121676,
122468,
125252,
129611,
130890,
130891,
130963,
131735,
131758,
141571,
208411,
},
["Cosmetic - Small Dust (Thunder King Tablet)"] = {
121684,
},
["Mount/Morph World Impact Only"] = {
121720,
},
["Hurl Brick"] = {
121762,
},
["To Bridge Earth and Sky: Cancel Aura"] = {
121766,
},
["Fate of the Kor'thik"] = {
121774,
121782,
121784,
},
["Ring Worm Intro Teleport"] = {
121776,
},
["Start Ring Worm Intro Camera"] = {
121780,
},
["Ring Worm Intro Camrea Teleport Timer"] = {
121781,
},
["Ring Worm Intro Guardian Ping and Phase Update"] = {
121785,
},
["Ring Worm Quest Start Guardian Ping"] = {
121786,
},
["Shado-Pan Rope"] = {
121798,
130559,
},
["Fate of the Sra'thik"] = {
121802,
121803,
121804,
},
["RAF Mount III"] = {
121805,
},
["Fate of the Zar'thik"] = {
121807,
121809,
121812,
},
["Combat Wisdom"] = {
121817,
129914,
453327,
453328,
453334,
},
["Shado-Pan Rope Aura"] = {
121831,
},
["Pick up Keg"] = {
121863,
},
["Pick up Mug"] = {
121864,
},
["Gonna Ook Ya!"] = {
121865,
127657,
127659,
},
["Summon Powder Keg"] = {
121868,
},
["Spawn Unga Totem Corpse"] = {
121869,
},
["Throw Powder Keg"] = {
121870,
206200,
},
["Cleaver Toss"] = {
121871,
121872,
121888,
},
["Powder Keg Target State"] = {
121873,
},
["Amber Prison"] = {
121874,
121876,
121881,
121885,
129078,
417736,
417786,
},
["You Got 'Ooked!"] = {
121875,
},
["Hook Landing Effect"] = {
121877,
},
["Unga Jungle Brew Collected"] = {
121878,
130268,
},
["Getting Smashed"] = {
121883,
},
["Chaos Heart"] = {
121884,
},
["Throw Unga Jungle Brew in Cauldron"] = {
121886,
},
["Eye Trigger Ping"] = {
121887,
},
["Powder Keg Targeting"] = {
121889,
},
["Eyes See You"] = {
121890,
},
["Throw Broken Bottle"] = {
121891,
},
["Gettin' Scurvy!"] = {
121893,
},
["Summon Lory"] = {
121894,
},
["Summon Scurvy Orange"] = {
121895,
},
["Summon Birds"] = {
121899,
},
["Summon Scurvy Orange (Player)"] = {
121901,
},
["Cancel Throw Cleaver"] = {
121904,
},
["Orange Grab"] = {
121905,
},
["Keg Collected"] = {
121907,
131760,
},
["Eating the Orange"] = {
121909,
},
["Scurvy"] = {
141962,
},
["Calling the Birds"] = {
121911,
},
["Vitamin C"] = {
121913,
},
["Skull Kick"] = {
121915,
137707,
},
["Geist Transform"] = {
121916,
127534,
},
["Unga Jungle Brew Keg Scaling Aura"] = {
121917,
},
["Summon Zipline"] = {
121919,
121944,
121952,
121956,
186906,
187364,
},
["Glyph of Horn of Winter"] = {
121920,
},
["Eat Banana"] = {
121921,
121925,
1216998,
1217000,
},
["Break Amber: Initiate"] = {
121922,
132572,
},
["Respond to Orange Throw"] = {
121923,
},
["Respond to Orange Pickup"] = {
121924,
},
["Unga Brew Keg Scaling Aura Cover"] = {
121926,
},
["Force Player to Ping Throw"] = {
121927,
},
["Force Player to Ping Pickup"] = {
121928,
},
["Stun Captain Ook"] = {
121929,
},
["Fixate on Orange Carrier"] = {
121930,
},
["Cannon State"] = {
121932,
},
["Babam Keg Aura"] = {
121933,
},
["Unga Jungle Brew"] = {
121934,
},
["Monkey Island Totem"] = {
121936,
},
["Drop Brew"] = {
121938,
122131,
123538,
130262,
217067,
1236302,
},
["Summon Brew"] = {
121939,
130263,
},
["Steal Orange"] = {
121940,
},
["Boss Keg Collected"] = {
121942,
},
["Unga Brew Progress Bar"] = {
121943,
},
["Send Event Cauldron Event Completion"] = {
121945,
},
["Babam Powder Kegs Aura"] = {
121946,
},
["An Apple a Day..."] = {
121947,
},
["Parasitic Growth"] = {
168885,
},
["Frustration"] = {
121950,
1280821,
},
["Brewmaster Bo's Healing"] = {
121953,
},
["Ba-Bam Rocket"] = {
121954,
},
["Brewmaster Bo's Healing Aura"] = {
121955,
},
["Chihozen Binono - Costume"] = {
121959,
},
["Fist Cleave"] = {
121960,
},
["Rocket Barrage Whirlwind"] = {
121962,
},
["Throw Spilled Unga Brew in Cauldron"] = {
121963,
},
["Spawn Pool of Bad Brew"] = {
121964,
},
["Summon Spilled Brew"] = {
121969,
123204,
},
["Throw Keg Explosion"] = {
121972,
},
["Cure Scurvy"] = {
121973,
},
["Splash Brew"] = {
121974,
},
["Keg Breaking"] = {
121975,
},
["Chihozen Binono Keg Aura"] = {
121976,
},
["Despawn Orange"] = {
121977,
},
["Full-Blown Scurvy!"] = {
121978,
},
["Tropical Twister"] = {
121979,
121983,
121985,
},
["Remove Grab Aura"] = {
121980,
},
["Unstable Blast"] = {
121984,
128303,
128322,
128324,
128325,
128326,
},
["Enchant Weapon - Magic Weapon"] = {
121988,
},
["Magic Weapon (DND)"] = {
121992,
},
["Amber Scalpel"] = {
121994,
},
["Molten Amber"] = {
122004,
},
["Enchantment Passive Test"] = {
122008,
},
["Throw Flaming Mug"] = {
122022,
},
["Mantid Wave Controller"] = {
122019,
},
["The Klaxxi Council: Taxi Broadcasts"] = {
122020,
},
["Track Pets"] = {
122026,
1244920,
1244922,
1245325,
1245326,
},
["Set Alternate Power to 0"] = {
122040,
},
["Hozen Pirate Ship Sail"] = {
122060,
},
["Corrosive Resin"] = {
122123,
128425,
128427,
129005,
},
["Bro Grab"] = {
122068,
},
["Brewing"] = {
122069,
126681,
154331,
208439,
384419,
384438,
384457,
439170,
1246767,
1249576,
},
["The Klaxxi Council: Kill Credit"] = {
122070,
},
["Fear of Death"] = {
122078,
296810,
},
["Bomb Runner"] = {
122079,
},
["The Klaxxi Council: Trigger Set 01"] = {
122084,
},
["The Klaxxi Council: Trigger Kil'ruk 01"] = {
122085,
},
["Escort In Progress"] = {
122088,
122089,
},
["Fiery Aura LARGE"] = {
122091,
},
["Bamboozled"] = {
307819,
},
["Cannon Impact"] = {
125456,
270013,
436216,
},
["Summon Batu"] = {
122104,
},
["Chosen of Elune"] = {
122114,
},
["Fear of Heights"] = {
1301304,
1301323,
1301325,
1301327,
1313538,
1321888,
1329772,
},
["Very Bad Yak"] = {
122124,
},
["Throw Keg Visual"] = {
122129,
},
["Free Serpent"] = {
122132,
},
["Summon Ghosts from Urns - Summons"] = {
122137,
},
["Summon Unga Ambusher"] = {
122148,
},
["Quickening"] = {
122149,
215996,
216715,
216831,
216908,
221296,
227380,
231421,
},
["Kil'ruk Misdirection"] = {
122156,
},
["Angel of Death"] = {
122158,
123075,
131767,
141859,
148652,
},
["Bomb's Away!"] = {
122160,
124439,
},
["Reave"] = {
122161,
142228,
142269,
142270,
142272,
148676,
148677,
148681,
449248,
449276,
449277,
449279,
},
["Motherseed Visual Aura"] = {
122162,
},
["Ride Barrel"] = {
122163,
122169,
},
["Levitate Motherseed"] = {
122165,
},
["Reverse Cast Reave"] = {
122166,
},
["Cosmetic - Loot Sparkles - GREEN"] = {
122170,
},
["Rikkitun Chant"] = {
122171,
122957,
128415,
},
["Summon Ancient Haunt"] = {
122172,
},
["Forcecast Summon Ancient Haunt"] = {
122173,
},
["Claiming Remains"] = {
122177,
122187,
122188,
},
["Summon Big Bird"] = {
122178,
},
["Orb of Shadow"] = {
122183,
},
["Summon Barrel Stalker"] = {
122184,
125918,
},
["Health Stalker"] = {
122185,
},
["Portal Effect: Unga Ingoo"] = {
122186,
},
["Bo's Rejuvenating Mist"] = {
122194,
123908,
},
["Kill Credit WEST"] = {
122195,
},
["Kill Credit SOUTHEAST"] = {
122196,
},
["Kill Credit NORTHEAST"] = {
122197,
},
["Sonic Target"] = {
122201,
},
["Quest - Townlong Steppes - Destroy Yak"] = {
122202,
},
["Barrel Targeting"] = {
122205,
122537,
},
["Iron Belly Spirits"] = {
122206,
},
["Jade Blaze"] = {
122208,
122210,
},
["Call on the Wind-Reaver"] = {
122209,
},
["Giant Hui"] = {
122213,
},
["Set Anchor Point"] = {
122219,
},
["Reverse Cast Ride S3 (Seat 1 target)"] = {
122227,
},
["Reverse Cast Ride S4 (Seat 2 Target)"] = {
122228,
},
["Crystallized Pitch"] = {
122246,
},
["Light's Hammer Cosmetic"] = {
122257,
122258,
158407,
158408,
338929,
},
["Cursed Brew"] = {
122260,
},
["PRK Test II"] = {
122261,
},
["Horde Intro Alliance Cannonfire Trails"] = {
122262,
},
["Complete \"Make A Fighter Out of Me\" Clean Up"] = {
122264,
},
["Cancel Aura: Angel of Death Preview"] = {
122265,
},
["Wasteland Relic"] = {
122266,
},
["Wasteland Sigil"] = {
122267,
},
["Wasteland Emblem"] = {
122268,
},
["Wasteland Insignia"] = {
122269,
},
["Wasteland Badge"] = {
122270,
},
["Shomi Kill Credit"] = {
122271,
124304,
124306,
},
["Shomi Quest Giver Record On"] = {
122272,
},
["Dampen Harm"] = {
122278,
123715,
175395,
},
["Healing Elixir"] = {
122280,
427296,
467281,
},
["Hold Barrel"] = {
122297,
155438,
},
["Fei Li Guardian Aura"] = {
122298,
},
["Cancel Impaling Spear"] = {
122299,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts"] = {
122308,
},
["Mark of the Catacombs"] = {
122309,
},
["Sigil of the Catacombs"] = {
122310,
},
["Emblem of the Catacombs"] = {
122311,
},
["Medallion of the Catacombs"] = {
122312,
},
["Symbol of the Catacombs"] = {
122313,
},
["Sigil of Compassion"] = {
122314,
},
["Sigil of Fidelity"] = {
122315,
},
["Sigil of Grace"] = {
122316,
},
["Sigil of Patience"] = {
122317,
},
["Sigil of Devotion"] = {
122318,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 4"] = {
122330,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 3"] = {
122331,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 2"] = {
122332,
},
["Cosmetic - Soul Trap"] = {
122335,
},
["Sonic Ring"] = {
122336,
},
["Thousand Fists"] = {
122337,
},
["Choose Fei Li"] = {
122338,
},
["Choose Snow Blossom"] = {
122339,
},
["Choose Yalia Sagewhisper"] = {
122340,
},
["Scene Timer 01"] = {
122341,
},
["Locate Paragon 4 Quest Credit"] = {
122342,
},
["Cut to Black"] = {
122343,
},
["Has Barrel"] = {
122345,
},
["Barrel Assignment"] = {
122346,
122347,
130294,
},
["Barrels"] = {
122353,
},
["Summon Snow Blossom"] = {
122356,
},
["Summon Yalia Sagewhisper"] = {
122357,
},
["Hozen Pirate Ship Sail Back"] = {
122361,
},
["Clear Barrel Delivery"] = {
122363,
},
["Death Plane"] = {
122364,
140834,
140835,
140836,
140837,
140838,
157359,
415821,
},
["Reshape Life"] = {
122370,
122784,
124136,
},
["Hozenbane"] = {
122373,
},
["Forcecast Hozenbane"] = {
122374,
},
["Barrel Drop"] = {
122376,
},
["Zhu's Despair: Quintessence Repo Yi-Mo"] = {
122384,
},
["Forcecast Barrel Drop"] = {
122385,
},
["Shoot Crossbow"] = {
122391,
165426,
182106,
276657,
377722,
},
["Amber Explosion"] = {
133603,
312246,
312261,
},
["Cowards!"] = {
122399,
},
["Fish Frenzy"] = {
122404,
},
["Rain of Blades"] = {
122406,
122407,
239082,
393270,
393278,
393282,
393289,
},
["Kor'thik Strike"] = {
122409,
123962,
123963,
},
["Throw Mainhand"] = {
122410,
},
["Rik Rik Mad"] = {
122411,
},
["Fling"] = {
122413,
122418,
122420,
185902,
185903,
185966,
185979,
},
["Spewing Brew"] = {
122414,
},
["Spewing Brew (Catch)"] = {
122417,
},
["Kick the Keg"] = {
122419,
},
["Popped Cork"] = {
122436,
},
["Sha Active"] = {
122438,
},
["Attenuation"] = {
386941,
394514,
},
["Quest - Townlong Steppes - Summon Protector Yi"] = {
122441,
},
["Summon Lao-Chin"] = {
122442,
122459,
122463,
125250,
},
["Energy Drain & 50% HP"] = {
122452,
},
["Gold Active"] = {
122453,
124176,
},
["Turtle Stomp"] = {
122462,
122469,
},
["Dematerialize"] = {
122464,
122465,
353361,
353362,
357819,
360560,
1235581,
},
["Touch of Karma"] = {
122470,
125174,
},
["Ping - Player is <= 50% Health"] = {
122471,
},
["Ping - Player is <= 25% Health"] = {
122472,
},
["Generic - Register with Demon Creator as Health Listener"] = {
122476,
},
["Ookie's Keg Aura"] = {
122478,
},
["Snatch Master's Flame Backup Aura Timer"] = {
122483,
},
["Forced Open Edict of Temperance"] = {
122484,
},
["Eat Fish"] = {
122485,
122493,
164468,
168473,
182518,
182520,
210187,
214223,
1307051,
},
["Forced Open Edict of Temperance Aura"] = {
122486,
},
["Aspect of the Hawk"] = {
122487,
},
["Aspect of the Cheetah"] = {
122489,
186257,
186258,
186283,
203233,
263829,
356781,
391082,
391337,
},
["Aspect of the Pack"] = {
122490,
},
["Cosmetic Shadow Channel"] = {
122499,
177757,
},
["Enbiggen"] = {
122500,
},
["Carrot Power"] = {
122501,
},
["Rocket Rice"] = {
122502,
},
["Burning Amber"] = {
122503,
},
["Generic - Unregister with Demon Creator as Health Listener"] = {
122505,
},
["Trigger Lao-Chin Holdout Finished Line"] = {
122508,
},
["Consume Amber"] = {
122516,
123156,
},
["Clear Has Barrel"] = {
122518,
},
["Trigger Lao-Chin Holdout Turn-in Despawn"] = {
122521,
},
["Drain Barrel (Top)"] = {
122522,
},
["Summon Mantid Shooting Gallery Boss Aura"] = {
122525,
},
["Summon Mantid Shooting Gallery Boss"] = {
122526,
},
["Fae Spirit"] = {
122529,
122564,
122567,
123309,
123311,
},
["Rude Wakening: Boss Whisper 1"] = {
122530,
},
["Wakening"] = {
122531,
},
["Flying Boss Kill Credit"] = {
122533,
},
["Rude Wakening: Sonic Pulse"] = {
122536,
},
["Rude Wakening: Malik Rises"] = {
122544,
},
["See Quest Invis 06 (Paragon 2)"] = {
122545,
},
["Quest - Brew Explosion Visual"] = {
122546,
},
["Boss Proximity Aura"] = {
122548,
},
["Brewmoon Festival Teleport"] = {
122549,
},
["Rude Wakening: Trigger Malik 01"] = {
122550,
},
["Cleaning the Shelf"] = {
122553,
},
["The Challenger's Ring: Summon Snow Blossom Actor"] = {
122554,
},
["The Challenger's Ring: Summon Snow Blossom Fighter"] = {
122557,
},
["Generic - Timer Aura"] = {
122558,
},
["See Corpse Aura"] = {
122559,
},
["Invisible Corpse Aura"] = {
122560,
},
["Force Nearby Players to Phase Update"] = {
122561,
},
["Summon Nurong"] = {
122563,
124159,
125249,
129162,
},
["Training Shomi"] = {
122565,
},
["Start Spyglass Camera"] = {
122566,
},
["Spiritguard Helm"] = {
122568,
},
["Spiritguard Shoulders"] = {
122569,
},
["Spiritguard Breastplate"] = {
122570,
},
["Spiritguard Gauntlets"] = {
122571,
},
["Spiritguard Legplates"] = {
122572,
},
["Spiritguard Bracers"] = {
122573,
},
["Spiritguard Boots"] = {
122574,
},
["Spiritguard Belt"] = {
122575,
},
["Ghost-Forged Helm"] = {
122576,
},
["Ghost-Forged Shoulders"] = {
122577,
},
["Ghost-Forged Breastplate"] = {
122578,
},
["Ghost-Forged Gauntlets"] = {
122579,
},
["Ghost-Forged Legplates"] = {
122580,
},
["Ghost-Forged Bracers"] = {
122581,
},
["Ghost-Forged Boots"] = {
122582,
},
["Ghost-Forged Belt"] = {
122583,
},
["Lightsteel Helm"] = {
122584,
},
["Lightsteel Shoulders"] = {
122585,
},
["Lightsteel Breastplate"] = {
122586,
},
["Lightsteel Gauntlets"] = {
122587,
},
["Lightsteel Legplates"] = {
122588,
},
["Lightsteel Bracers"] = {
122589,
},
["Lightsteel Boots"] = {
122590,
},
["Lightsteel Belt"] = {
122591,
},
["Masterwork Lightsteel Helm"] = {
122608,
},
["Masterwork Lightsteel Shoulders"] = {
122609,
},
["Masterwork Lightsteel Breastplate"] = {
122610,
},
["Masterwork Lightsteel Gauntlets"] = {
122611,
},
["Masterwork Lightsteel Legplates"] = {
122612,
},
["Masterwork Lightsteel Bracers"] = {
122613,
},
["Masterwork Lightsteel Boots"] = {
122614,
},
["Masterwork Lightsteel Belt"] = {
122615,
},
["Ghostly Skeleton Key"] = {
122633,
},
["Lightsteel Shield"] = {
122635,
},
["Spiritguard Shield"] = {
122636,
},
["Forgewire Axe"] = {
122637,
},
["Ghost-Forged Blade"] = {
122638,
},
["Phantasmal Hammer"] = {
122639,
},
["Spiritblade Decimator"] = {
122640,
},
["Ghost Shard"] = {
122641,
},
["Villagers Greet You"] = {
122657,
122658,
},
["Cosmetic - Drink In Chair"] = {
122659,
},
["JEWELCRAFTING TEMPLATE"] = {
122660,
},
["Ornate Band"] = {
122661,
},
["Shadowfire Necklace"] = {
122662,
},
["Scrying Roguestone"] = {
122663,
},
["Heart of the Earth"] = {
122664,
},
["Roguestone Shadowband"] = {
122665,
},
["Lord's Signet"] = {
122666,
},
["Lionsfall Ring"] = {
122667,
},
["Band of Blood"] = {
122668,
},
["Reflection of the Sea"] = {
122669,
},
["Golembreaker Amulet"] = {
122670,
},
["Widow Chain"] = {
122671,
},
["Skymage Circle"] = {
122672,
},
["Tiger Opal Pendant"] = {
122673,
},
["Delicate Serpent's Eye"] = {
122674,
},
["Bold Serpent's Eye"] = {
122675,
},
["Brilliant Serpent's Eye"] = {
122676,
},
["Sparkling Serpent's Eye"] = {
122677,
},
["Solid Serpent's Eye"] = {
122678,
},
["Subtle Serpent's Eye"] = {
122679,
},
["Smooth Serpent's Eye"] = {
122680,
},
["Rigid Serpent's Eye"] = {
122681,
},
["Quick Serpent's Eye"] = {
122682,
},
["Precise Serpent's Eye"] = {
122683,
},
["Fractured Serpent's Eye"] = {
122684,
},
["Flashing Serpent's Eye"] = {
122685,
},
["Fearwurm Relic"] = {
122686,
},
["Charm of Ten Songs"] = {
122687,
},
["Braid of Ten Songs"] = {
122688,
},
["Knot of Ten Songs"] = {
122689,
},
["Fearwurm Badge"] = {
122690,
},
["Relic of Kypari Zar"] = {
122691,
},
["Sigil of Kypari Zar"] = {
122692,
},
["Emblem of Kypari Zar"] = {
122693,
},
["Insignia of Kypari Zar"] = {
122694,
},
["Badge of Kypari Zar"] = {
122695,
},
["Grand Expedition Yak"] = {
122729,
},
["Force and Verve"] = {
122718,
314385,
314431,
},
["Portal Effect: Shado-Pan Garrison"] = {
122716,
138816,
138819,
},
["Gathering Shade"] = {
122720,
},
["Gather Shade"] = {
122721,
122722,
122723,
122724,
},
["Emit Shade"] = {
122725,
},
["Portal Effect: Shan'ze Dao"] = {
122727,
},
["A Cry in the Dark: Trigger Set 01"] = {
122728,
},
["Yak Ride"] = {
122730,
},
["Jade Raccoon Despawn"] = {
122733,
},
["Cones Broken"] = {
122737,
},
["The Challenger's Ring: Despawn Summons"] = {
122742,
},
["The Challenger's Ring: Summon Yalia Sagewhisper Fighter"] = {
122746,
},
["Call of the Keening Spirits"] = {
122747,
},
["Ask Mystic Birdhat To Leave"] = {
122750,
},
["Ask Cousin Slowhands to Leave"] = {
122751,
},
["Weak Points"] = {
122757,
123235,
123423,
123424,
123425,
123426,
123427,
123428,
},
["Exhale"] = {
122760,
418269,
418308,
},
["Abandon Challenger's Ring"] = {
122762,
},
["Snow Blossom Guardian Aura"] = {
122765,
},
["Yalia Guardian Aura"] = {
122766,
},
["Dread Shadows"] = {
122767,
},
["Forcecast Ping Fighter"] = {
122772,
},
["Ping Fighter"] = {
122776,
},
["Diffuse Magic"] = {
1243287,
},
["Beam of Amber"] = {
122785,
},
["The Challenger's Ring: Summon Yalia Actor"] = {
122787,
},
["Update Phases and Summon Rocks"] = {
122788,
},
["Bubbling Amber"] = {
122790,
122977,
125719,
128912,
},
["Yi Guardian Aura"] = {
122793,
},
["Amber Knockback"] = {
122798,
},
["Bound With Wood: Create Wood"] = {
122817,
},
["Flitterling Dust"] = {
122823,
122825,
122826,
122833,
},
["Test Vehicle"] = {
147984,
},
["Chao Guardian Aura"] = {
122830,
},
["Slap Flitterling"] = {
122834,
},
["Blasterboot Jump 02"] = {
122836,
},
["Summon Kaz'tik Visual"] = {
122837,
},
["Tempest Slash"] = {
122838,
122839,
122842,
122850,
122854,
125689,
125690,
125692,
472662,
},
["Sha Active Sky"] = {
122841,
},
["Blasterboot Jump 01"] = {
122846,
},
["Blasterboot Visual"] = {
122848,
},
["Dog Growl"] = {
122849,
},
["Raid Warning: I'm Standing In Cleansing Waters"] = {
122851,
},
["Dogs Hate Me"] = {
122856,
},
["Cancel Fixate Aura on Players"] = {
122859,
},
["Golden Lotus Banner"] = {
122863,
},
["Dog Taunt"] = {
122875,
},
["QA Test Disarm"] = {
122876,
},
["QA Test Incapacitate (Mez DR)"] = {
122879,
122880,
},
["Unstable Bolt"] = {
122907,
122938,
},
["QA Test 50% snare"] = {
122885,
},
["QA Test 70% Snare"] = {
122886,
},
["QA Test Interrupt"] = {
122887,
},
["QA Test 25% Heal Reduction"] = {
122889,
},
["QA Test Sprint"] = {
122891,
},
["Skittering Relic"] = {
122896,
},
["Skittering Sigil"] = {
122897,
},
["Skittering Emblem"] = {
122898,
},
["Skittering Insignia"] = {
122899,
},
["Skittering Badge"] = {
122900,
},
["QA Test -100% Energy Regen"] = {
122906,
},
["Houndmaster Dog Chow"] = {
122911,
},
["Shinyseed Visual Aura"] = {
122915,
},
["Houndmaster Braun Eaten"] = {
122916,
},
["Golden Dream Relic"] = {
122917,
},
["Golden Dream Sigil"] = {
122918,
},
["Golden Dream Emblem"] = {
122919,
},
["Golden Dream Insignia"] = {
122920,
},
["Golden Dream Badge"] = {
122921,
},
["Dog Leap Boss"] = {
122927,
122929,
122932,
},
["Pick Flower"] = {
122934,
},
["Keg Delivery Credit"] = {
122935,
},
["Rescue Captive Spirit Ping"] = {
122937,
},
["Levitate Rocks"] = {
122940,
},
["Summon Kaz'tik Precast"] = {
122943,
},
["Iyyokuk's Amber State"] = {
122945,
},
["Summon Unstable Sha"] = {
122946,
122952,
122953,
122954,
},
["Statue Freeze Standing Anim Kit"] = {
122947,
},
["Unseen Strike"] = {
122949,
122982,
122994,
123017,
125242,
},
["Mama Stormstout's Amber State"] = {
122951,
},
["Inciting Roar"] = {
122959,
309675,
},
["Elder Shu Bandage Visual"] = {
122961,
},
["Quest - Townlong Steppes - Summon Chao the Voice"] = {
122971,
},
["Safeguard"] = {
122972,
122973,
223657,
223658,
259121,
335196,
335198,
401467,
424654,
424655,
1251390,
1251393,
1285978,
},
["Celestial Storm"] = {
123013,
138634,
198053,
},
["Summon Embodied Terror"] = {
122995,
122996,
},
["Celestial Corruption"] = {
122997,
},
["Arcane Linguist"] = {
122998,
122999,
1235476,
1257704,
1302361,
},
["Terrorize"] = {
434808,
},
["Han's Amber State"] = {
123015,
},
["Celestial Focus"] = {
123016,
},
["Sonic Divebomb"] = {
123021,
123029,
123057,
123065,
128112,
},
["Summon Tiny Terror"] = {
123026,
123027,
123038,
123508,
},
["Rage of the Shan'ze"] = {
123031,
},
["Dark Sphere"] = {
123034,
123366,
},
["Mantid Barrel Interact"] = {
123035,
},
["Player Throw Barrel"] = {
123039,
},
["Mindbender"] = {
292573,
1280137,
},
["Create Stunned White Petal Carp Item"] = {
123041,
},
["Check Combat"] = {
123042,
123650,
},
["Quest - Townlong Steppes - Summon Lao-Chin"] = {
123046,
},
["Lao-Chin Guardian Aura"] = {
123047,
},
["Summon Han Stormstout"] = {
123048,
},
["Kaz'tik Emerges Ground Effect"] = {
123053,
},
["Summon Stunned Whitepetal Carp"] = {
123056,
},
["Destabilize"] = {
123059,
263902,
334688,
334695,
413070,
},
["Break Free"] = {
146708,
154147,
154152,
168509,
257325,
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
["Rens' Fishing"] = {
123061,
},
["Greenstone Kickstart"] = {
123064,
},
["Celestial Rain"] = {
123067,
125075,
},
["Eat Gazelle: Meat"] = {
123068,
},
["Eat Gazelle: Bone"] = {
123069,
},
["Eat Gazelle"] = {
123070,
},
["Item - Death Knight T14 DPS 2P Bonus"] = {
123077,
},
["Item - Death Knight T14 DPS 4P Bonus"] = {
123078,
},
["Item - Death Knight T14 Blood 2P Bonus"] = {
123079,
},
["Item - Death Knight T14 Blood 4P Bonus"] = {
123080,
},
["Item - Druid T14 Balance 2P Bonus"] = {
123082,
},
["Item - Druid T14 Balance 4P Bonus"] = {
123083,
},
["Item - Druid T14 Feral 2P Bonus"] = {
123084,
},
["Item - Druid T14 Feral 4P Bonus"] = {
123085,
},
["Item - Druid T14 Guardian 2P Bonus"] = {
123086,
},
["Item - Druid T14 Guardian 4P Bonus"] = {
123087,
},
["Item - Druid T14 Restoration 2P Bonus"] = {
123088,
},
["Item - Druid T14 Restoration 4P Bonus"] = {
123089,
},
["Item - Hunter T14 2P Bonus"] = {
123090,
},
["Item - Hunter T14 4P Bonus"] = {
123091,
},
["Sonic Divebomb Visual"] = {
123094,
},
["Taran Zhu Kill - Achievement"] = {
123095,
},
["Master Snowdrift Kill - Achievement"] = {
123096,
},
["Item - Mage T14 2P Bonus"] = {
123097,
},
["Item - Mage T14 4P Bonus"] = {
123101,
},
["Item - Paladin T14 Holy 2P Bonus"] = {
123102,
},
["Item - Paladin T14 Holy 4P Bonus"] = {
123103,
},
["Item - Paladin T14 Protection 2P Bonus"] = {
123104,
},
["Item - Paladin T14 Protection 4P Bonus"] = {
123107,
},
["Item - Paladin T14 Retribution 2P Bonus"] = {
123108,
},
["Item - Paladin T14 Retribution 4P Bonus"] = {
123110,
},
["Item - Priest T14 Healer 2P Bonus"] = {
123111,
},
["Item - Priest T14 Healer 4P Bonus"] = {
123113,
},
["Item - Priest T14 Shadow 2P Bonus"] = {
123114,
},
["Item - Priest T14 Shadow 4P Bonus"] = {
123115,
},
["Item - Rogue T14 2P Bonus"] = {
123116,
},
["Sha Corruption Cosmetic"] = {
123117,
},
["Spray"] = {
141415,
231856,
},
["Item - Rogue T14 4P Bonus"] = {
123122,
},
["Item - Shaman T14 Elemental 2P Bonus"] = {
123123,
},
["Item - Shaman T14 Elemental 4P Bonus"] = {
123124,
},
["Cosmetic Sha Corruption"] = {
123125,
},
["Item - Shaman T14 Enhancement 2P Bonus"] = {
123132,
},
["Item - Shaman T14 Enhancement 4P Bonus"] = {
123133,
},
["Item - Shaman T14 Restoration 2P Bonus"] = {
123134,
},
["Item - Shaman T14 Restoration 4P Bonus"] = {
123135,
},
["Item - Warlock T14 2P Bonus"] = {
123136,
},
["Stealing Brew"] = {
123137,
},
["Item - Warlock T14 4P Bonus"] = {
123141,
},
["Item - Warrior T14 DPS 2P Bonus"] = {
123142,
},
["Summon Stolen Keg"] = {
123143,
},
["Item - Warrior T14 DPS 4P Bonus"] = {
123144,
},
["Item - Warrior T14 Protection 2P Bonus"] = {
123146,
},
["Item - Warrior T14 Protection 4P Bonus"] = {
123147,
},
["Create Dreadbrew"] = {
123148,
},
["Item - Monk T14 Windwalker 2P Bonus"] = {
123149,
},
["Item - Monk T14 Windwalker 4P Bonus"] = {
123150,
},
["Pour Dreadbrew"] = {
123151,
},
["Item - Monk T14 Mistweaver 2P Bonus"] = {
123152,
},
["Item - Monk T14 Mistweaver 4P Bonus"] = {
123153,
},
["Fists of Fury Visual Target"] = {
123154,
},
["Painkiller"] = {
123211,
123688,
127703,
127704,
128202,
},
["Item - Monk T14 Brewmaster 2P Bonus"] = {
123157,
},
["Item - Monk T14 Brewmaster 4P Bonus"] = {
123159,
},
["Cosmetic - Sit Chair Med (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
123161,
},
["Kill Credit - Widow Greenpaw"] = {
123163,
},
["Sprinkle Spirit Dust"] = {
123164,
},
["Summon Lya"] = {
123172,
123186,
},
["Wind Step"] = {
123173,
123175,
123180,
123459,
123460,
123462,
},
["Kill Credit - Pandriarch Windfur"] = {
123174,
},
["Kill Credit - Pandriarch Bramblestaff"] = {
123176,
},
["Kill Credit - Pandriarch Goldendraft"] = {
123178,
},
["Afraid"] = {
123181,
123263,
276948,
389099,
},
["Dashing Strike Protection"] = {
123183,
},
["Dissonance Field"] = {
123184,
123255,
123596,
123627,
124856,
124945,
128353,
},
["Summon Olon"] = {
123187,
},
["Summon Vu"] = {
123188,
},
["Kill Credit 01"] = {
123190,
},
["Kill Credit 02"] = {
123191,
},
["Brewmaster 03 Stage 1 Complete"] = {
123195,
},
["Brewmaster Bo Escorted"] = {
123196,
123201,
},
["Preserved in Amber: Summon Bunny"] = {
123200,
},
["Transform: Kil'ruk the Wind-Reaver"] = {
123202,
},
["Shao-Tien Domination"] = {
123205,
125156,
},
["Shore Crawler"] = {
123212,
},
["Gilnean Raven"] = {
123214,
},
["Mantid Barrel Active"] = {
123215,
},
["Battle Hymn"] = {
123216,
123219,
123223,
},
["Mantid Barrel Inactive"] = {
123218,
},
["Iyyokuk's Mind Control Beam"] = {
123220,
},
["Mantid Stasis Beam"] = {
123228,
},
["Sha Can Awe: Anduin Guardian Controller"] = {
123230,
},
["Grummle Booth A"] = {
123236,
},
["Grummle Booth B"] = {
123240,
},
["Cho's Teapot MASTER"] = {
123246,
},
["Protect"] = {
123493,
123494,
130589,
130590,
130592,
221521,
221524,
221528,
},
["Summon Papa Rikkitun"] = {
123256,
},
["Forked Blade Visual"] = {
123261,
},
["Summon Forked Blade"] = {
123264,
},
["Snow Mound State Visual"] = {
123269,
},
["Incantation of the Rikkitun"] = {
123270,
},
["Mogu Ritual Beam"] = {
123271,
},
["Golden Mogu Statue Opened Aura"] = {
123276,
},
["Smash Golden Statue"] = {
123277,
123283,
123284,
123285,
},
["Golden Mogu Statue Closed Aura"] = {
123281,
},
["Summon Chao for Ring Transition"] = {
123282,
},
["Summon Chao for Fight"] = {
123286,
},
["Golden Mogu Statue Destroyed Aura"] = {
123291,
},
["Cancel Chao Fight Aura"] = {
123294,
},
["Summon Saurok Attacker"] = {
123295,
},
["Summon Mogu Caster Attacker"] = {
123296,
},
["Summon Mogu Melee Attacker"] = {
123297,
},
["Forcecast Summon Saurok Attacker"] = {
123298,
},
["Forcecast Summon Mogu Melee Attacker"] = {
123299,
},
["Forcecast Summon Mogu Caster Attacker"] = {
123300,
},
["Trimming"] = {
123303,
123304,
},
["Tree Being Trimmed"] = {
123305,
},
["Summmon Vehicle"] = {
123306,
},
["Tree Finished"] = {
123307,
},
["See Shapeless Tree"] = {
123308,
},
["See Shaped Tree"] = {
123310,
},
["Stay A While Scene"] = {
123312,
},
["Player Farm - Criteria Debug - All Parched Green Cabbage"] = {
123313,
},
["Force Player to Summon Scene"] = {
123314,
},
["Summon Huntress"] = {
123315,
},
["Player Farm Quest Invisibility 27"] = {
123316,
},
["Ping Cho: Start"] = {
123319,
},
["Ping Cho: Tree Start"] = {
123320,
},
["Ping Cho: Tree Finish"] = {
123321,
},
["Ping Cho: Paint Start"] = {
123322,
},
["Ping Cho: Paint Finish Anduin"] = {
123323,
},
["Ping Cho: Paint Finish Sexy"] = {
123324,
},
["Ping Cho: Paint Finish Abstract"] = {
123325,
},
["Ping Cho: Paint Finish Heroic"] = {
123326,
},
["Ping Cho: Bird Start"] = {
123327,
},
["Ping Cho: Bird Finish"] = {
123328,
},
["Ping Cho: UNUSED"] = {
123329,
},
["Summon Personal Cho"] = {
123331,
132354,
},
["Player Farm - Summon Parched Juicycrunch Carrot"] = {
123335,
},
["Player Farm - Summon Infested Juicycrunch Carrot"] = {
123336,
},
["Player Farm - Summon Wiggling Juicycrunch Carrot"] = {
123338,
},
["Player Farm - Summon Alluring Juicycrunch Carrot"] = {
123339,
},
["Player Farm - Summon Smothered Juicycrunch Carrot"] = {
123340,
},
["Player Farm - Summon Wild Juicycrunch Carrot"] = {
123341,
},
["Summon Lao-Chin for Ring Transition"] = {
123342,
},
["Painting"] = {
123343,
123346,
123925,
123926,
123927,
431586,
431616,
444022,
445631,
445779,
1231753,
1239195,
1257125,
1272819,
},
["Runty Visual: Carrot"] = {
123345,
},
["Player Farm - Summon Runty Juicycrunch Carrot"] = {
123347,
},
["Picture Being Painted 01"] = {
123348,
},
["Player Farm - Summon Tangled Juicycrunch Carrot"] = {
123349,
},
["Player Farm - Summon Growing Juicycrunch Carrot"] = {
123350,
},
["Summon Lao-Chin for Fight"] = {
123351,
},
["Picture Being Painted 02"] = {
123352,
},
["Harvest Juicycrunch Carrot"] = {
123353,
},
["Player Farm - Summon Ripe Juicycrunch Carrot"] = {
123354,
},
["Harvest Plump Green Cabbage"] = {
123355,
},
["Harvest Plump Juicycrunch Carrot"] = {
123356,
},
["Player Farm - Summon Plump Juicycrunch Carrot"] = {
123357,
},
["Player Farm - Summon Bursting Green Cabbage"] = {
123358,
},
["Cancel Aura"] = {
123359,
150192,
150205,
155019,
155020,
155945,
156696,
156872,
156898,
157407,
157434,
157531,
161264,
161286,
161717,
161747,
161757,
166004,
166252,
166390,
180742,
181034,
181108,
184081,
188015,
198610,
200453,
200785,
201235,
201987,
202002,
203992,
205705,
208208,
210806,
213384,
215022,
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
229444,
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
247286,
247404,
248215,
250971,
253858,
254217,
254518,
254740,
254957,
255520,
255959,
255964,
256023,
256169,
259345,
260484,
260558,
265627,
266503,
269923,
272579,
273311,
275035,
275474,
277759,
280397,
280399,
280558,
280603,
281453,
293061,
296353,
299798,
300040,
305013,
307942,
309487,
309489,
311923,
314097,
316589,
317287,
318283,
319907,
320043,
322361,
322524,
325150,
325659,
327680,
329901,
330337,
330993,
332844,
334055,
337950,
338188,
340487,
344212,
344364,
344365,
344515,
344623,
345051,
345587,
345746,
348942,
352333,
352910,
353042,
354110,
355163,
355800,
360348,
367900,
373841,
373844,
382213,
382300,
391253,
396438,
1259611,
},
["Player Farm - Summon Bursting Juicycrunch Carrot"] = {
123360,
},
["Activate General Lien Aura"] = {
123363,
},
["Remove General's Aura"] = {
123365,
},
["Runty Visual: Scallions"] = {
123370,
},
["Painting Finished"] = {
123371,
123922,
123923,
123924,
},
["Player Farm - Summon Alluring Scallions"] = {
123372,
},
["See Painting - Anduin"] = {
123373,
},
["See Cho's Art"] = {
123374,
},
["Harvest Scallions"] = {
123375,
},
["Player Farm - Summon Bursting Scallions"] = {
123376,
},
["Player Farm - Summon Growing Scallions"] = {
123377,
},
["Player Farm - Summon Infested Scallions"] = {
123378,
},
["Player Farm - Summon Parched Scallions"] = {
123379,
},
["Harvest Plump Scallions"] = {
123380,
},
["Player Farm - Summon Plump Scallions"] = {
123381,
},
["Player Farm - Summon Ripe Scallions"] = {
123382,
},
["Player Farm - Summon Runty Scallions"] = {
123383,
},
["Player Farm - Summon Smothered Scallions"] = {
123384,
},
["Player Farm - Summon Tangled Scallions"] = {
123385,
},
["Player Farm - Summon Wiggling Scallions"] = {
123386,
},
["Player Farm - Summon Wild Scallions"] = {
123387,
},
["Quest - Townlong Steppes - Bravo Summon Lao-Chin"] = {
123396,
},
["Quest - Townlong Steppes - Bravo Summon Chao the Voice"] = {
123397,
},
["Quest - Townlong Steppes - Bravo Summon Protector Yi"] = {
123398,
},
["Dismantled Armor"] = {
123417,
},
["Launch Capper Quest"] = {
123418,
128958,
},
["Dismantle Armor"] = {
123419,
},
["Arterial Bleeding"] = {
123422,
},
["Gouge Throat"] = {
123434,
},
["Blurring Slash"] = {
123437,
},
["Get Away!"] = {
123441,
123461,
},
["Runty Visual: Mogu Pumpkin"] = {
123442,
},
["Re-Animate Visual"] = {
123443,
},
["Player Farm - Summon Alluring Mogu Pumpkin"] = {
123444,
},
["Harvest Mogu Pumpkin"] = {
123445,
},
["Player Farm - Summon Bursting Mogu Pumpkin"] = {
123446,
},
["Re-Animate Channel Visual 1"] = {
123447,
},
["Player Farm - Summon Growing Mogu Pumpkin"] = {
123448,
},
["Player Farm - Summon Infested Mogu Pumpkin"] = {
123449,
},
["Player Farm - Summon Parched Mogu Pumpkin"] = {
123450,
},
["Harvest Plump Mogu Pumpkin"] = {
123451,
},
["Player Farm - Summon Plump Mogu Pumpkin"] = {
123452,
},
["Player Farm - Summon Ripe Mogu Pumpkin"] = {
123453,
},
["Player Farm - Summon Runty Mogu Pumpkin"] = {
123454,
},
["Player Farm - Summon Smothered Mogu Pumpkin"] = {
123455,
},
["Test"] = {
134816,
142210,
149025,
155568,
161360,
185404,
187976,
194066,
199479,
199480,
199482,
200030,
202362,
220836,
222594,
226756,
227504,
235830,
236758,
241920,
249913,
250927,
255919,
264927,
269299,
275510,
276648,
277254,
293513,
295015,
295219,
297248,
297250,
297251,
300587,
303927,
307209,
307415,
309861,
311287,
316514,
324310,
344828,
361906,
361907,
361908,
400000,
413223,
416075,
416106,
425698,
427825,
434267,
436653,
436685,
437545,
438951,
452025,
453789,
453795,
453806,
456678,
462293,
469729,
1225971,
1226643,
1232551,
1233431,
1241798,
1256372,
1272354,
1305954,
},
["Player Farm - Summon Wiggling Mogu Pumpkin"] = {
123457,
},
["Player Farm - Summon Wild Mogu Pumpkin"] = {
123458,
},
["Summmon Cho"] = {
123464,
123630,
},
["Break Amber"] = {
123469,
123786,
124106,
127900,
},
["Intensify"] = {
123470,
123471,
132254,
},
["Overwhelming Assault"] = {
123474,
},
["Player Farm - Summon Tangled Mogu Pumpkin"] = {
123478,
},
["Summon Korven the Prime"] = {
123479,
123677,
},
["Spirit Harvest"] = {
123480,
123559,
},
["Summon Mantid Blades"] = {
123482,
},
["Mantid Blades Visual"] = {
123484,
},
["Jawbone Slam"] = {
123490,
},
["Mend Leg"] = {
123495,
123796,
},
["Lightning Shielded"] = {
123496,
},
["Gale Force Winds"] = {
368463,
389600,
389617,
389633,
389962,
389967,
390176,
390182,
390187,
390202,
394066,
395187,
},
["Living Amber"] = {
123501,
},
["Windburst"] = {
204147,
204475,
204477,
223114,
226872,
385098,
},
["Amber Residue"] = {
123503,
123674,
},
["Sonic Discharge"] = {
123504,
123506,
123591,
123592,
123593,
123594,
},
["Gu Cloudstrike Teleport Cosmetic"] = {
123507,
},
["Runty Visual: Red Blossom Leek"] = {
123512,
},
["Player Farm - Summon Alluring Red Blossom Leek"] = {
123513,
},
["Trigger Controlled Pandaren Freedom"] = {
123515,
},
["Harvest Winter Blossom Tree"] = {
123516,
},
["Player Farm - Summon Bursting Red Blossom Leek"] = {
123517,
},
["Player Farm - Summon Growing Red Blossom Leek"] = {
123518,
},
["Controlled Pandaren Freedom Credit"] = {
123519,
},
["Player Farm - Summon Infested Red Blossom Leek"] = {
123520,
},
["Player Farm - Summon Parched Red Blossom Leek"] = {
123521,
},
["Harvest Plump Red Blossom Leek"] = {
123522,
},
["Player Farm - Summon Plump Red Blossom Leek"] = {
123523,
},
["Harvest Red Blossom Leek"] = {
123524,
},
["Player Farm - Summon Ripe Red Blossom Leek"] = {
123525,
},
["Player Farm - Summon Runty Red Blossom Leek"] = {
123526,
},
["Player Farm - Summon Smothered Red Blossom Leek"] = {
123527,
},
["Player Farm - Summon Tangled Red Blossom Leek"] = {
123528,
},
["Player Farm - Summon Wiggling Red Blossom Leek"] = {
123529,
},
["Attune to Kypari Vos"] = {
123531,
},
["Player Farm - Summon Wild Red Blossom Leek"] = {
123532,
},
["Feeding the Beast"] = {
123539,
128185,
},
["Runty Visual: Pink Turnip"] = {
123541,
},
["QA Test -100% Focus Regen"] = {
123543,
},
["Monolith 02 Master"] = {
123544,
},
["Monolith 02 Kill Credit"] = {
123546,
},
["Spirit Spiral Visual"] = {
123547,
},
["Harvest Pink Turnip"] = {
123548,
},
["Harvest Plump Pink Turnip"] = {
123549,
},
["Player Farm - Summon Alluring Pink Turnip"] = {
123550,
},
["Player Farm - Summon Bursting Pink Turnip"] = {
123551,
},
["Player Farm - Summon Growing Pink Turnip"] = {
123552,
},
["Player Farm - Summon Infested Pink Turnip"] = {
123553,
},
["Player Farm - Summon Parched Pink Turnip"] = {
123554,
},
["Player Farm - Summon Plump Pink Turnip"] = {
123555,
},
["Player Farm - Summon Ripe Pink Turnip"] = {
123556,
},
["Player Farm - Summon Runty Pink Turnip"] = {
123557,
},
["Player Farm - Summon Smothered Pink Turnip"] = {
123558,
},
["Player Farm - Summon Tangled Pink Turnip"] = {
123560,
},
["Player Farm - Summon Wiggling Pink Turnip"] = {
123561,
},
["Player Farm - Summon Wild Pink Turnip"] = {
123562,
},
["Floating Vortex Effect"] = {
123563,
},
["Amber Mutation"] = {
123564,
128035,
128043,
},
["Runty Visual: White Turnip"] = {
123569,
},
["Harvest White Turnip"] = {
123570,
},
["Harvest Plump White Turnip"] = {
123571,
},
["Player Farm - Summon Alluring White Turnip"] = {
123572,
},
["Player Farm - Summon Bursting White Turnip"] = {
123573,
},
["Player Farm - Summon Growing White Turnip"] = {
123574,
},
["Player Farm - Summon Infested White Turnip"] = {
123575,
},
["Player Farm - Summon Parched White Turnip"] = {
123576,
},
["Player Farm - Summon Plump White Turnip"] = {
123577,
},
["Player Farm - Summon Ripe White Turnip"] = {
123578,
},
["Player Farm - Summon Runty White Turnip"] = {
123579,
},
["Player Farm - Summon Smothered White Turnip"] = {
123580,
},
["Player Farm - Summon Tangled White Turnip"] = {
123581,
},
["Player Farm - Summon Wiggling White Turnip"] = {
123582,
},
["Player Farm - Summon Wild White Turnip"] = {
123583,
},
["Summon Blue Puzzle Rune"] = {
123587,
},
["Monolith 01 Master"] = {
123589,
},
["Monolith 03 Master"] = {
123590,
},
["Summon Red Puzzle Rune"] = {
123595,
},
["Storm Unleashed"] = {
123597,
123598,
123600,
123616,
123639,
123640,
123643,
123644,
123645,
123805,
123814,
123815,
123820,
124023,
124024,
124025,
124033,
124324,
124785,
130908,
1262713,
1262761,
1262830,
},
["Summon Fung's Kite (Red)"] = {
123601,
},
["Saurok Jump"] = {
123603,
},
["Monolith 02 Stun"] = {
123606,
},
["Return to Halfhill"] = {
123608,
147511,
},
["Re-form"] = {
123609,
},
["Summon Fung's Kite (Blue)"] = {
123611,
},
["Cancel Blue Rune Stack"] = {
123612,
},
["Rune Lock"] = {
123613,
349813,
435211,
435255,
},
["Summon Fung's Kite (Yellow)"] = {
123614,
},
["Cosmetic - Earth Channel Unburrying (Omni w/World effects)"] = {
123615,
287100,
},
["Summon Fung's Kite (Green)"] = {
123617,
},
["Clouded Reflection"] = {
123620,
},
["Zealous Rush"] = {
123622,
123626,
},
["Ping Cho - Monolith 02"] = {
123623,
},
["Clouded Impact"] = {
123625,
},
["Purifying Brew Cosmetic"] = {
123631,
},
["Super Purifying Brew Cosmetic"] = {
123634,
},
["Super Blackout Kick"] = {
123635,
},
["Shuffle Cosmetic"] = {
123636,
},
["Super Guard Cosmetic"] = {
123637,
},
["Despawn Korven"] = {
123641,
},
["Elusive Brew Cosmetic"] = {
123642,
},
["Dampen Harm Cosmetic"] = {
123653,
},
["Traumatic Blow"] = {
123655,
},
["Dizzying Haze Cosmetic"] = {
123656,
},
["Breath of Fire Cosmetic"] = {
123657,
},
["Ox Statue Shield Cosmetic"] = {
123658,
},
["Keg Smash Cosmetic"] = {
123662,
},
["Summon Thunder Cleft Conversation Bunny 1"] = {
123666,
},
["Summon Thunder Cleft Conversation Bunny 2"] = {
123672,
},
["Invisibility Detection 11"] = {
123675,
},
["Invisibility Detection 29"] = {
123678,
},
["Create Ancient Mogu Artifact Item"] = {
123681,
},
["Open Anim, Freeze on Final Frame"] = {
123683,
},
["Demon Creator Update Auras and Phases"] = {
123684,
},
["The Family Staff"] = {
123691,
},
["Plague Leech"] = {
123693,
123694,
},
["Fire War Wagon"] = {
123700,
},
["Cleanup Caustic Tar"] = {
123701,
},
["Sonic Pulse"] = {
123703,
123704,
124673,
143226,
143227,
143228,
143229,
143230,
143231,
143232,
143233,
143234,
143236,
143237,
143238,
143240,
220150,
220152,
220154,
220155,
220157,
300628,
},
["Scary Fog"] = {
123712,
123797,
},
["Desaturate"] = {
123708,
124663,
125650,
129290,
129291,
129292,
164429,
326120,
},
["Mazu's Breath"] = {
123709,
123710,
},
["The Light of Day"] = {
123717,
123816,
131988,
},
["Summon Daggle Bombstrider"] = {
123724,
},
["Script Cast Family Tree Spell"] = {
123732,
},
["Summon Whispercloud's Balloon -> Vehicle"] = {
123734,
},
["Dread Screech"] = {
123735,
},
["Dread Screech Waves"] = {
123743,
},
["Ring Tiger Temple Gong"] = {
123744,
},
["See Orcs"] = {
123749,
},
["See Undead"] = {
123751,
},
["See Tauren"] = {
123752,
},
["See Troll"] = {
123753,
},
["See Blood Elf"] = {
123754,
},
["See Goblin"] = {
123755,
},
["See Pandaren"] = {
123756,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Down)"] = {
123758,
},
["Script See Invis - Race Specific"] = {
123759,
},
["+1 Mana Tea"] = {
123760,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Up)"] = {
123769,
},
["Plant Golden Seed"] = {
123771,
},
["Plant Seed of Harmony"] = {
123772,
},
["Plant Soybean Seed"] = {
123776,
},
["Glyph of the Blazing Trail"] = {
123779,
123781,
},
["Blazing Trail"] = {
231912,
376754,
376756,
},
["Kegs on a Boat"] = {
123783,
},
["Break Amber: Summon Amber"] = {
123785,
124105,
},
["Enter Arena"] = {
123789,
165271,
326132,
},
["Song of the Empress"] = {
123790,
123791,
123793,
127551,
130133,
132236,
218263,
314304,
314305,
},
["Trigger Lightning Trap"] = {
123800,
},
["The Spring Drifter"] = {
123806,
125019,
},
["Sha Energy"] = {
123819,
125296,
145809,
145810,
437544,
},
["Statue Frozen Kneel"] = {
123821,
},
["Statue Frozen Ready2H"] = {
123822,
},
["Statue Frozen Ready2HL"] = {
123823,
},
["Statue Frozen ReadyBow"] = {
123824,
},
["Statue Frozen Sheath"] = {
123825,
},
["Statue Frozen Special 2H, Ver 1"] = {
123826,
},
["Statue Frozen Special 2H, Ver 2"] = {
123827,
},
["FX Test - Missile - Target"] = {
123828,
},
["Damaged Threat Copy"] = {
123834,
123835,
},
["Vizier Death Line State"] = {
123837,
},
["Hatchling Infuser"] = {
123838,
},
["Heart of Fear"] = {
123840,
125639,
130680,
},
["Vizier Death Line 1"] = {
123841,
},
["Warp Hatchling"] = {
123842,
},
["Vizier Death Line 2"] = {
123843,
},
["Vizier Death Line 3"] = {
123844,
},
["Goring Charge"] = {
123849,
123985,
123988,
344922,
344950,
446533,
446535,
446537,
1302645,
1302649,
1302658,
},
["Summon Saltscale Flesheater"] = {
123850,
},
["Crushing Charge"] = {
123851,
159015,
159025,
159027,
160244,
160245,
160246,
163236,
175920,
175924,
262493,
262500,
262506,
299212,
302221,
302223,
302232,
302236,
447128,
447130,
447148,
447172,
447177,
465006,
465011,
},
["Gored"] = {
123852,
124015,
136445,
136761,
255004,
255113,
},
["Cosmetic - On Fire - Silent"] = {
123855,
},
["Cosmetic - Flame Patch - Small"] = {
123859,
},
["Smoke From Fire Fast - Small"] = {
123860,
},
["Digging For Clams"] = {
123864,
},
["Hatchling Hop"] = {
123872,
},
["Burn Ashweb Spider Pods"] = {
123878,
},
["Farm Magic Dust Poof"] = {
123880,
},
["Goat Twitch Trigger"] = {
123887,
},
["Bo's Rejuvenating Mist Check Aura"] = {
123888,
},
["Bo's Rejuvenating Mist Check Aura Ping"] = {
123889,
},
["Plant Spring Blossom Seed"] = {
123893,
},
["Plant Kyparite Seed"] = {
123895,
},
["Summon Shomi (Balloon Ride)"] = {
123896,
},
["Trigger Shomi Ruins Response"] = {
123899,
},
["Sprite Sit"] = {
123906,
},
["Statue Frozen SitGround"] = {
123907,
},
["Achievement Updater"] = {
123910,
123912,
},
["Treant's Rage"] = {
123914,
},
["Seed of Doubt"] = {
322892,
335907,
},
["See Painting - Sexy"] = {
123919,
},
["See Painting - Abstract"] = {
123920,
},
["See Painting - Hero"] = {
123921,
},
["Stone Spin"] = {
123928,
123929,
},
["Summon Cho"] = {
123932,
460936,
465799,
466137,
469064,
473781,
474134,
1215620,
},
["Ill Tempered"] = {
123933,
},
["Barrel Explosion Periodic Trigger"] = {
123935,
},
["Return Banana"] = {
123942,
},
["Blasting Barrel (Kick Me Visual)"] = {
123943,
},
["Feeding"] = {
123945,
204449,
279777,
298707,
302648,
311190,
312451,
312461,
317008,
322350,
382067,
382069,
382072,
382073,
383139,
388568,
398499,
398842,
398862,
398965,
398989,
398990,
468237,
1251083,
1266501,
1271289,
1276291,
},
["Birds Finished"] = {
123946,
},
["Desaturate 100%"] = {
123948,
},
["Throw Bird Seed"] = {
123949,
},
["Shrink Water Globe"] = {
123950,
},
["Spawn Water Globe"] = {
123953,
},
["Flameline"] = {
123960,
},
["Cosmetic - Kneel and Use"] = {
123964,
230497,
281448,
},
["Trailblaze"] = {
123969,
123971,
123975,
123977,
},
["Time Travelling"] = {
123979,
176111,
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
1213445,
},
["Perdition"] = {
123981,
199158,
1248726,
},
["Hozen Faction Set"] = {
123984,
124141,
},
["Chi Burst"] = {
207533,
460485,
460490,
},
["AI Cast Hozen Faction"] = {
123989,
},
["Garalon Cosmetic Intro"] = {
123991,
},
["Wild Cleave"] = {
123997,
123998,
369563,
395753,
},
["Hozen-Slayer"] = {
124001,
124013,
},
["Solid Footing"] = {
124005,
},
["Test - Holy Avenger Cosmetic"] = {
124006,
},
["Tiger Leap"] = {
163162,
},
["Ping Mogu Statue Mount Bunny"] = {
124008,
},
["Tiger Lust"] = {
124009,
},
["Mogu Statue Falling Dust Explosion"] = {
124016,
136700,
},
["Blood Rage"] = {
124019,
134959,
134963,
134974,
135548,
142879,
142890,
175743,
253254,
257797,
259275,
259284,
371727,
},
["Mogu Statue Falling Start"] = {
124020,
136699,
},
["Mogu Statue Dummy Ping"] = {
124021,
},
["Storm Unleashed Ride Me"] = {
124026,
124027,
124258,
},
["Flaming Bolt"] = {
150997,
},
["Rafting Visual, Fishing Barrel"] = {
124035,
},
["Quest - Kun-Lai - Move Player Back to Start Point (halfway)"] = {
124037,
},
["Create Fire Trap Area Trigger"] = {
124042,
},
["Create Lightning Trap Area Trigger"] = {
124043,
},
["Create Cloud Trap Area Trigger"] = {
124045,
},
["Create Arrow Trap Area Trigger"] = {
124046,
},
["Ginseng Tea"] = {
124052,
},
["Jade Witch Brew"] = {
124053,
},
["Mad Brewer's Breakfast"] = {
124054,
},
["Pheromone Cant Be Hit Aura"] = {
124056,
},
["Quest - Start Post-Barrel Yaungol Boss Scene"] = {
124057,
},
["Quest - Start Scene Event on Objective Completion"] = {
124059,
},
["Quest - End Post-Barrel Boss Cutscene"] = {
124063,
},
["Cosmetic - Reading Pandaren Book"] = {
124064,
},
["Catapult Channel"] = {
124067,
},
["Stalwart Defender"] = {
124071,
395182,
},
["Gust"] = {
171180,
259343,
271147,
272456,
278667,
1260682,
1260683,
1260684,
},
["Update Zone Auras and Phase Shift on Tap List"] = {
124074,
},
["DEBUG - Evaluate Condition"] = {
124076,
125338,
},
["Cosmetic - Camera State Visual"] = {
124078,
},
["Dawn's Blossom Conversation Starter 1"] = {
124079,
},
["Zen Pulse"] = {
405441,
446326,
446334,
},
["Dawn's Blossom Conversation Starter 2"] = {
124082,
},
["Catapult Precast"] = {
124083,
},
["Summon Zephyr"] = {
124085,
189018,
189476,
190248,
},
["Summon Curious Cub 1"] = {
124088,
},
["Sha Armor Kit"] = {
124628,
},
["Sticky Resin"] = {
124310,
124706,
124748,
127875,
129150,
130136,
},
["Cosmetic - Pandaren Drink PA Gourd"] = {
124093,
},
["Interested Cubs"] = {
124094,
},
["Quest - Summon Ban's Balloon"] = {
124096,
},
["Test Project"] = {
124102,
},
["Zandalari Behemoth Kill Credit"] = {
124103,
},
["Ping Nazgrim"] = {
124109,
131591,
132358,
132405,
132619,
},
["Ping Nazgrim 02"] = {
124110,
},
["Quest - Kun-Lai Summit - Cancel Baloon Ride"] = {
124111,
},
["See Quest Invisibility 16"] = {
124113,
},
["Lorewalker Cho Tracking Quest Flagged"] = {
124114,
},
["Toughened Leg Armor"] = {
124125,
},
["Sha Can Awe: Despawn Anduin Guardian"] = {
124117,
},
["Sha-Touched Leg Armor"] = {
124124,
},
["Brutal Leg Armor"] = {
124126,
},
["Show Blacksmith Weapon"] = {
124120,
},
["Orb Exhaustion"] = {
124121,
},
["Quest - Kun-Lai Summit - Despawn Balloon"] = {
124122,
},
["Quest - Teleport Player to Vehicle Dest"] = {
124123,
},
["Summon Curious Cub 2"] = {
124130,
},
["Summon Curious Cub 3"] = {
124131,
},
["Summon Curious Cub 4"] = {
124132,
},
["Summon Curious Cub 5"] = {
124133,
},
["Backpack State"] = {
124143,
},
["Test Summon Current Area"] = {
124144,
},
["Emote Shout (No Sheathe)"] = {
124145,
},
["Cosmetic - Snowshoe on Foot"] = {
124148,
},
["Cooking Recipe"] = {
124149,
},
["Feral Vermling"] = {
130800,
},
["Face Bash"] = {
124156,
},
["Summon Tenwu"] = {
124157,
},
["Rogue's Shroud"] = {
124165,
},
["Assassin's Shroud"] = {
124166,
},
["Wu Kao Camouflage"] = {
124167,
},
["Exhausted Villagers Action Trigger"] = {
124168,
},
["Choose Tenwu"] = {
124169,
},
["Choose Taoshi"] = {
124170,
},
["Choose Nurong"] = {
124171,
},
["Will of the Empress"] = {
124173,
},
["Spearthrower Cosmetic"] = {
124177,
},
["Trigger Shomi Ruins Response 01"] = {
124179,
},
["Raging Flurry"] = {
124182,
124183,
124186,
124187,
124192,
368406,
368408,
},
["Summon Golden Lotus Captive, 2HL"] = {
124189,
},
["Summon Supplies"] = {
124191,
279143,
},
["Summon Golden Lotus Captive, Sword/Shield"] = {
124193,
},
["Summon Golden Lotus Captive, Healer"] = {
124194,
},
["Summon Golden Lotus Captive, Archer"] = {
124195,
},
["Despawn Spawned Captive"] = {
124203,
},
["Monkey Monk Hat"] = {
124204,
},
["Return to Klaxxi'vess"] = {
124206,
128697,
128698,
},
["Cosmetic - Rope (Base -> LeftHand, Demon Creator)"] = {
124209,
},
["Pounded Rice Cake"] = {
124223,
},
["Yak Cheese Curds"] = {
124224,
},
["Toasted Fish Jerky"] = {
124225,
},
["Dried Peaches"] = {
124226,
},
["Dried Needle Mushrooms"] = {
124227,
},
["Boiled Silkworm Pupa"] = {
124228,
},
["Red Bean Bun"] = {
124229,
},
["Tangy Yogurt"] = {
124230,
},
["Green Curry Fish"] = {
124231,
},
["Peach Pie"] = {
124232,
},
["Blanched Needle Mushrooms"] = {
124233,
},
["Skewered Peanut Chicken"] = {
124234,
},
["Rippin'"] = {
124236,
},
["Kun-Lai Savior"] = {
124251,
},
["Summon Xaril the Poisoned Mind"] = {
124256,
124435,
},
["Invoke Flame"] = {
124260,
124270,
124286,
},
["Sra'vess Smoke"] = {
124272,
},
["Heavy Stagger"] = {
124273,
},
["Moderate Stagger"] = {
124274,
},
["Light Stagger"] = {
124275,
},
["Summon Toya"] = {
124276,
},
["Sra'vess Smoke, Small"] = {
124279,
},
["Drink Vial"] = {
315780,
315782,
315783,
315784,
315785,
},
["Vicious Strikes"] = {
124292,
124296,
},
["Bellowing Rage"] = {
124297,
128106,
},
["Hui Knuckle"] = {
124303,
},
["Berserking Howl"] = {
124309,
},
["Kargesh Clan Leader"] = {
124311,
},
["Referee Spawn Spell"] = {
124313,
},
["He's Poison Trap Credit"] = {
124314,
},
["Gas Bomb Smoke"] = {
124316,
},
["Taste for Blood"] = {
124318,
124326,
159714,
206333,
340682,
384665,
1285598,
},
["Bounding Leap"] = {
124319,
124322,
124666,
384529,
384531,
384558,
454527,
},
["Teleport to Mogu'Shan Palace"] = {
124325,
124328,
},
["Create Fenlurker Eye"] = {
124329,
},
["Pandaren Fish Trap"] = {
124332,
},
["Place Shado-Pan Explosives"] = {
124340,
124369,
124370,
124371,
124391,
124392,
124393,
124394,
},
["Explode Statue A"] = {
124343,
},
["Summon Amber Pot"] = {
124344,
124364,
},
["Flying Rock Chunk"] = {
124345,
124346,
124358,
124361,
},
["Amber Stream"] = {
124348,
},
["+3 Mining, Skinning, and Herbalism"] = {
124351,
},
["Sap Extractor"] = {
124354,
},
["Ghost Mining"] = {
124357,
124360,
},
["Flying Amber Chunk"] = {
124362,
},
["Dirty"] = {
124368,
464536,
},
["Explode Statue B"] = {
124372,
},
["Explode Statue C"] = {
124373,
},
["Explode Statue D"] = {
124375,
},
["Twirlwind"] = {
124378,
124380,
},
["Summon Elder Hou"] = {
124383,
},
["Summon Elder Chi"] = {
124384,
},
["Anglers Wharf - Saurok Camp - Panda Help AOE"] = {
124385,
},
["Hozen Tiger Summon"] = {
124386,
},
["Thumper"] = {
124387,
},
["Explode Tank A"] = {
124395,
},
["Explode Tank B"] = {
124396,
},
["Explode Tank C"] = {
124397,
},
["Explode Tank D"] = {
124398,
},
["Flying Tank Front"] = {
124399,
124404,
},
["Flying Tank Middle"] = {
124400,
124405,
},
["Flying Tank Rear"] = {
124401,
124406,
},
["Flying Tank Wheel"] = {
124402,
124407,
},
["Enemies At Our Door - Abandon Clean Up"] = {
124410,
},
["Blue Signal Flare"] = {
124411,
},
["Enemies At Our Door - Abandon Clean Up (Summon)"] = {
124413,
},
["Ignore Combat Until Hit by Player or Pet"] = {
124418,
},
["Trigger Shom Whisper"] = {
124419,
},
["Combat Attack Unarmed"] = {
124421,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 1"] = {
124422,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 2"] = {
124423,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 3"] = {
124424,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 4"] = {
124426,
},
["Lushroom Dust"] = {
124427,
},
["Periodic Grookin Ping"] = {
124437,
},
["Ping Grookin"] = {
124438,
},
["Zen Focus"] = {
124487,
124488,
209583,
},
["Restless Pursuit"] = {
124489,
125127,
},
["Stomp Eye of the Empress"] = {
124493,
},
["Eye of Empress Stealth"] = {
124496,
},
["Ping Target"] = {
124498,
193866,
241831,
327211,
330955,
333014,
344492,
359527,
359697,
363153,
444293,
},
["Eye of Empress Pheromone Trail"] = {
124499,
},
["Ping Paratrooper"] = {
124500,
},
["Gift of the Ox"] = {
124502,
124503,
124506,
213458,
213460,
214418,
214420,
219556,
},
["Hawk SitGround"] = {
124504,
},
["Apply Periodic"] = {
124509,
},
["Brazier Fire"] = {
124510,
124512,
124513,
},
["Stamp Out Brazier Fire"] = {
124511,
},
["Torch!"] = {
124514,
},
["Beak Barrage"] = {
124515,
},
["Beak Batter"] = {
124516,
},
["Needle Torpedo"] = {
124517,
124522,
},
["Summon Brazier Fire"] = {
124518,
},
["Pheromone Tracking"] = {
124519,
124688,
},
["Pheromone Tracking Proc Aura"] = {
124520,
},
["Keg!"] = {
124523,
},
["Glowing Gem"] = {
124524,
},
["Summon Stolen Mistfall Keg"] = {
124525,
},
["Secret Defense Mechanism"] = {
124527,
},
["Iron Mantid"] = {
124529,
},
["Captain Jack Summon Hozen"] = {
124530,
},
["Turn Off Blades"] = {
124531,
124534,
124540,
},
["Bladeturning"] = {
124532,
127716,
},
["Destroy Hozen"] = {
124533,
},
["Red Bang: Captain Jack"] = {
124535,
},
["Generic Mod Aura Vision Detection - Quest Zone-Specific 01"] = {
124536,
},
["Activate Mechanism"] = {
124537,
},
["Trigger Shield Throw Away"] = {
124545,
},
["Mark of Skeer"] = {
124555,
},
["Drunken Sleeping Sleep"] = {
124557,
},
["Primal Leg Reinforcements"] = {
124559,
124564,
124567,
},
["Draconic Leg Reinforcements"] = {
124561,
124566,
124569,
},
["Heavy Leg Reinforcements"] = {
124563,
124565,
124568,
},
["Defenses Setup"] = {
124570,
},
["Misthide Helm"] = {
124571,
},
["Misthide Shoulders"] = {
124572,
},
["Misthide Chestguard"] = {
124573,
},
["Misthide Gloves"] = {
124574,
},
["Misthide Leggings"] = {
124575,
},
["Misthide Bracers"] = {
124576,
},
["Misthide Boots"] = {
124577,
},
["Misthide Belt"] = {
124578,
},
["Stormscale Helm"] = {
124579,
},
["Stormscale Shoulders"] = {
124580,
},
["Stormscale Chestguard"] = {
124581,
},
["Stormscale Gloves"] = {
124582,
},
["Stormscale Leggings"] = {
124583,
},
["Stormscale Bracers"] = {
124584,
},
["Stormscale Boots"] = {
124585,
},
["Stormscale Belt"] = {
124586,
},
["Misthide Drape"] = {
124635,
},
["Stormscale Drape"] = {
124636,
},
["Quick Strike Cloak"] = {
124637,
},
["Quest - General Trigger 1 to Farmhand QG"] = {
124646,
},
["Mogu Prison Rune"] = {
124665,
129579,
},
["Rope Beam State"] = {
124676,
},
["Great Wall Bonfire Dummy Flame"] = {
124677,
},
["Hacking Slash"] = {
124678,
276887,
},
["Enveloping Mist"] = {
344240,
},
["Infected"] = {
124689,
124696,
166628,
202167,
266008,
388461,
},
["Way of the Grill"] = {
124693,
124694,
145279,
},
["Setup Krasarang Wild Brew"] = {
124697,
124703,
},
["Summon Amberworm"] = {
124699,
},
["Amber Larva Jump"] = {
124705,
},
["Nyan-Ti's Rainbow"] = {
124709,
},
["Disabling Blades"] = {
124710,
},
["Cancel Pheromone Tracking"] = {
124712,
},
["Activating the Beacon"] = {
124718,
},
["Nyan-Ti's State"] = {
124719,
},
["Quest - Krasarang Wilds - Anglers Fishing - Summon Shark"] = {
124720,
},
["Stealin' Some Honey!"] = {
124735,
},
["Quest - Kun-Lai Summit - Round 'em Up Dummy Aura"] = {
124740,
},
["Burrow Cosmetic"] = {
124752,
},
["Mantid Mine"] = {
124774,
124776,
124780,
124788,
126739,
},
["Krasarang Wild Brew"] = {
124791,
},
["Double Phase Update! What does it mean?!"] = {
124784,
},
["Shadow Detonation"] = {
232512,
232513,
},
["Pinch Limb"] = {
124800,
},
["Mash and Gnash"] = {
124809,
},
["Mass Spell Reflection"] = {
124817,
172497,
},
["Regenerating Resin"] = {
124820,
},
["Destroy Will"] = {
124824,
},
["Brew Strike"] = {
124825,
124828,
124830,
125263,
},
["Kaz'tik Force Cast on Player"] = {
124826,
},
["Staggering Strike"] = {
124829,
},
["Ankle  Bite"] = {
124832,
},
["Claw Attack"] = {
124839,
},
["Enrage Hatchling"] = {
124840,
},
["Summon Coldbite Hatchlings"] = {
124846,
},
["Consuming Terror"] = {
124847,
125459,
},
["By The Sea Abandon Clean Up Master"] = {
124852,
},
["Barrel of Fireworks"] = {
443461,
443475,
443478,
447369,
},
["Corrosive Sting"] = {
384474,
},
["Rain Dance"] = {
290250,
},
["Setup Barrel of Fireworks"] = {
124870,
124871,
124900,
},
["NEW The Mission: Summon Stealth Bomber 1"] = {
124898,
},
["Sha of Fear"] = {
124905,
},
["Shao-Tien Torch"] = {
124906,
},
["Douse Roof Fire"] = {
309357,
},
["Roof Fire"] = {
124908,
126857,
},
["Green Sparkles"] = {
124909,
125143,
148188,
},
["Super Chi Blast"] = {
124910,
124914,
124970,
125267,
},
["Cosmetic - Drink On Ground"] = {
124918,
},
["Lorewalker Stage Effect - Gold Light"] = {
124919,
},
["Summon Coldbite Hatchling"] = {
124920,
124921,
124922,
124923,
124924,
},
["Mortar Team Active Visual"] = {
124925,
},
["Craft Brew"] = {
124926,
},
["Sword Mount Special"] = {
124928,
},
["Grain Added Visual"] = {
124936,
},
["Water Added Visual"] = {
124937,
},
["Snot Added Visual"] = {
124941,
},
["Mortar Team Asleep Visual"] = {
124942,
},
["Mortar Team"] = {
124943,
125280,
},
["Pandaren Brew"] = {
149021,
},
["Vile Spittle"] = {
124951,
},
["Spittle Puddle"] = {
124952,
124953,
},
["Fire Mortar Periodic Trigger"] = {
124957,
},
["Fire Mortar"] = {
124958,
124961,
},
["Crab Trap Visual"] = {
124959,
},
["Summon Spittle Puddle"] = {
124962,
},
["Mortar Blast"] = {
144315,
145407,
146027,
148869,
148871,
148872,
},
["Give Ancient Pandaren Fishing Pole"] = {
124964,
124973,
},
["Quest - Shadow Detonation Targetting"] = {
124965,
},
["Nature's Vigil"] = {
199297,
},
["Steam Visual"] = {
124978,
145209,
},
["Summon Quilen"] = {
124980,
},
["Jade Forest Skybox"] = {
124985,
},
["Place Pulse Wave Emitter"] = {
124992,
125025,
125026,
},
["Rescue Cornerered Villager Ping"] = {
124996,
},
["Summon Enslaved Harvesters"] = {
125002,
},
["Summon Enslaved Harvester"] = {
125003,
125006,
125007,
125008,
125009,
},
["Force Bolt"] = {
233696,
},
["Snapclaw Snack"] = {
125016,
},
["Dog Food: Kill Credit"] = {
125022,
},
["Fatigue"] = {
125024,
224033,
1312505,
},
["Pulse Wave Emitter"] = {
125029,
125284,
},
["Quest - Deep Breath Targetting"] = {
125031,
},
["Shield Bearer"] = {
125037,
125285,
157945,
},
["Defense Location"] = {
125041,
},
["Fetch"] = {
159192,
159193,
159194,
},
["Test - Exorcism Cosmetic"] = {
125057,
},
["Into the Mists CANCEL"] = {
125060,
},
["Serpent Sweep"] = {
125063,
125990,
},
["Summon Kaz'tik the Manipulator"] = {
125064,
},
["Waking Kovok"] = {
125066,
125636,
},
["Perfectly Cooked Instant Noodles"] = {
125067,
},
["Roasted Barley Tea"] = {
125078,
},
["Pearl Milk Tea"] = {
125080,
},
["Net Launcher"] = {
125082,
125086,
},
["Net Launcher Periodic"] = {
125083,
},
["Invading Your Mind"] = {
125088,
},
["Retreat"] = {
125098,
125100,
125119,
191441,
413366,
},
["Cancel Celestial Rain"] = {
125101,
},
["Taxi: East Temple to Grookin' Hill"] = {
125111,
},
["Mistweaver Event"] = {
125112,
},
["Sliced Peaches"] = {
125117,
},
["Mistweaving"] = {
125118,
125272,
167732,
214921,
},
["Wildfowl Ginseng Soup"] = {
125121,
},
["Rice Pudding"] = {
125122,
},
["Quillen Flurry"] = {
125124,
},
["Quest - Shado-Pan Finale - Award Join Battle Credit"] = {
125131,
132765,
},
["Taxi: East Temple to Glassfin Village"] = {
125132,
},
["Give Ancient Pandaren Woodcutter"] = {
125134,
125135,
},
["Summon Muckscale Hunter"] = {
125136,
},
["Set Power to 100%"] = {
125137,
307028,
},
["Summon Muckscale Shaman"] = {
125138,
},
["Summon Muckscale Ripper"] = {
125139,
},
["Summon Muckscale Slayer"] = {
125140,
},
["Banquet of the Grill"] = {
126532,
},
["Stone Guard Bonus"] = {
125144,
},
["Stone Guard Loot"] = {
125145,
},
["Tenwu's Resolve"] = {
125146,
125295,
},
["Pandaren Gem Mining"] = {
125153,
},
["Carrying Grouper"] = {
125157,
},
["Quest - Shado-Pan Finale - Update Zone Auras and Phase Shift to Tap List"] = {
125158,
},
["Dominated Pandaren Freedom Credit"] = {
125159,
},
["Quest - Shado-Pan Finale - Summon Induction Scene Bunny"] = {
125162,
},
["Ancient Pandaren Fishing Lure"] = {
125164,
},
["Zouchin Archer Quiver"] = {
125165,
},
["Paragon Amber State"] = {
125175,
},
["Blessing of the Serpent"] = {
125178,
125261,
137290,
},
["Life Force"] = {
125179,
},
["Summon Villager 1"] = {
125181,
},
["Mighty Cleave"] = {
125182,
146605,
},
["Summon Tumbleweed"] = {
125183,
},
["Summon Villager 2"] = {
125184,
},
["Bonus Roll Test"] = {
125186,
},
["Summon Darkhatched Megabrute"] = {
125187,
},
["Forcecast Summon Megabrute"] = {
125190,
},
["Play Jade Forest Battle Movie"] = {
125191,
},
["Uber Brew"] = {
125194,
125287,
},
["Brewmaster Bo Escort Started"] = {
125205,
},
["Zouchin Village Intro Tracking Quest Flagged"] = {
125208,
},
["Shomi Ruins Tracking"] = {
125210,
},
["I'm a Weak Point"] = {
125211,
},
["Trigger Shomi Beach Response 01"] = {
125213,
},
["Shomi Beach Tracking"] = {
125214,
},
["Trigger Shomi Strand Response 01"] = {
125216,
},
["Shomi Strand Tracking"] = {
125217,
},
["In Cave"] = {
125235,
},
["Terrified Grummle"] = {
125239,
},
["Tear through reality"] = {
125240,
},
["Harpoon Cannon"] = {
125243,
474540,
474548,
474550,
1213161,
1213287,
1213311,
},
["Leviathan Weak Point Hit Confirm Face"] = {
125246,
},
["Scrollbearer's Scroll"] = {
125247,
},
["Summon Ban Bearheart"] = {
125251,
},
["Give Kafa Press"] = {
125264,
125266,
},
["Take the Loot and Run!"] = {
125265,
125772,
139812,
},
["Throw Nets"] = {
125281,
},
["Double-Blade Lunge"] = {
125286,
125288,
},
["Sha Bombing Run Initialize"] = {
125294,
},
["Quicken"] = {
125297,
125298,
},
["Advance"] = {
125304,
125306,
125307,
237849,
238432,
382295,
382296,
426302,
},
["Leviathan Weak Point Hit Confirm Left"] = {
125308,
},
["Leviathan Weak Point Hit Confirm Right"] = {
125309,
},
["Mogu'shan Palace - Spotlight"] = {
125313,
},
["The Mariner's Revenge: Summon Mist-Hopper Jr."] = {
125319,
},
["Fleetwing Ambush"] = {
125323,
125326,
276903,
276904,
},
["Leviathan Weak Point Hit Confirm Rear"] = {
125328,
},
["Yeti Smash"] = {
125330,
125331,
},
["Mantid Stealth Stance"] = {
125336,
},
["Test - Crusader Strike Cosmetic"] = {
125339,
},
["Emergency Exploding Keg"] = {
125341,
125342,
},
["Get Away Stow-away!"] = {
125348,
},
["Rank Bite"] = {
125353,
},
["Student of Pandaren Cooking"] = {
125354,
},
["Student of Pandaren Cooking 2"] = {
125356,
},
["Sticky Saliva"] = {
125357,
},
["Spitballing"] = {
125358,
},
["Path of Yaungol"] = {
125364,
125366,
},
["Toss Filth"] = {
125365,
},
["Recovering"] = {
125367,
125368,
163947,
189687,
248636,
255082,
271237,
278105,
278106,
307315,
328421,
330831,
375864,
423164,
1236722,
1238220,
1238222,
1238223,
1238224,
1238225,
1238226,
1282865,
},
["The Kun-Lai Kicker"] = {
125369,
},
["Kun-Lai Kicked"] = {
125371,
},
["Summon Mishi"] = {
125374,
125747,
125796,
125812,
125821,
125944,
125952,
125966,
129254,
129260,
130259,
130549,
},
["Mishi Voluntary Exit - Blackout"] = {
125378,
},
["Fly and Invis"] = {
125380,
},
["Mishi Voluntary Exit - Master"] = {
125381,
},
["Fire Line"] = {
125391,
125392,
125399,
133606,
133607,
133609,
},
["Qobi's Axe"] = {
125395,
125401,
125412,
125414,
125416,
},
["QUAD Wield Fishing"] = {
125396,
},
["Sha Effects"] = {
125397,
},
["Sha Portal Effects"] = {
125406,
},
["Burrow Charge"] = {
125408,
433677,
433683,
433688,
433689,
433731,
434284,
435095,
439506,
448537,
1237195,
1237199,
},
["Summon Personal Crane 1"] = {
125411,
},
["Band of Valor"] = {
125417,
125419,
125422,
125892,
128973,
},
["Oil Slick"] = {
125418,
125421,
196749,
196750,
196751,
266975,
266976,
266979,
266985,
278087,
278089,
278100,
293723,
459685,
},
["Summon Personal Crane 2"] = {
125420,
},
["Can Trim Tree"] = {
125423,
},
["Give Jade Infused Blade"] = {
125424,
125425,
},
["Amber Emanation"] = {
125426,
},
["Slice Bone"] = {
125431,
125436,
},
["Can Paint Picture"] = {
125434,
},
["Can Feed Birds"] = {
125435,
},
["Cho's Hand Cannon"] = {
125437,
},
["Revive Battle Pets"] = {
125439,
},
["Trigger Elder Chi"] = {
125442,
},
["Trigger Elder Hou"] = {
125443,
},
["Trigger Prisoner"] = {
125445,
},
["Interrogation Tracking"] = {
125447,
},
["Throw Mantid Explosive"] = {
125448,
},
["Spirit Split"] = {
125450,
125615,
125616,
125617,
125618,
},
["Ultimate Corruption"] = {
125451,
},
["Shoot Cannon"] = {
125452,
},
["Catapult Explosive"] = {
125453,
},
["Spirit Fragment"] = {
125454,
184222,
221878,
},
["Reeltime Strategy: Summon Jiao Spawn"] = {
125455,
},
["Reverse Cast Copy Damage with Summons"] = {
125457,
},
["Tug Line"] = {
125460,
131712,
131715,
131718,
},
["Reeltime Strategy: AICast Tug Line 1"] = {
125461,
},
["Blown Portal"] = {
125463,
},
["Reeltime Strategy: General Trigger to Ju Lien"] = {
125465,
},
["Reeltime Strategy"] = {
125466,
},
["Root Self (Permanent)"] = {
125467,
},
["Reeltime Strategy: Objective Complete"] = {
125468,
},
["Lorewalker Cho Aura"] = {
125469,
},
["Eject Teleport  Boss Emote"] = {
125472,
},
["Delay Aura"] = {
125473,
254968,
450414,
},
["Ignitable Oil Bucket"] = {
125475,
},
["Shado-Pan Torch"] = {
125476,
128944,
128996,
},
["Pick Marsh Lily"] = {
125479,
},
["Shield Breaker"] = {
125492,
125506,
},
["Frying Pan Strike"] = {
125494,
},
["Amber Globule"] = {
125498,
125501,
},
["Spin of the Stars"] = {
125504,
},
["Speed of the Jinja"] = {
125509,
125510,
},
["Clear Riot Shield"] = {
125514,
},
["Summon Personal Gong"] = {
125515,
},
["Force Player to Summon Gong"] = {
125516,
},
["TAILORING TEMPLATE"] = {
125519,
},
["Windwool Hood"] = {
125523,
},
["Windwool Shoulders"] = {
125524,
},
["Windwool Tunic"] = {
125525,
},
["Windwool Gloves"] = {
125526,
},
["Windwool Pants"] = {
125527,
},
["Windwool Bracers"] = {
125528,
},
["Windwool Boots"] = {
125529,
},
["Windwool Belt"] = {
125530,
},
["Bolt of Windwool Cloth"] = {
125551,
},
["Pearlescent Spellthread"] = {
125552,
},
["Cerulean Spellthread"] = {
125553,
},
["Imperial Silk"] = {
125557,
},
["Saurok Waterfall"] = {
125563,
},
["Cosmetic - Sleep Zzz - Small Zs"] = {
125567,
189742,
},
["Gathering Amber"] = {
125569,
125573,
},
["Wild Fixation"] = {
125570,
},
["Blast Off"] = {
125572,
287441,
},
["Clear Riot Shield Anims"] = {
125577,
},
["Cyclone Kick"] = {
125579,
125580,
},
["Nimbus"] = {
125581,
131685,
},
["Summon Jade Lightning Strike"] = {
125582,
},
["Circle"] = {
125583,
1286217,
1287263,
1288208,
},
["Way of the Wok"] = {
125584,
125585,
145283,
},
["Way of the Pot"] = {
125586,
125590,
145281,
},
["Way of the Steamer"] = {
125587,
125591,
145282,
},
["Way of the Oven"] = {
125588,
125592,
145280,
},
["Way of the Brew"] = {
125589,
125593,
145278,
},
["Banquet of the Wok"] = {
126541,
},
["Banquet of the Pot"] = {
126542,
},
["Banquet of the Steamer"] = {
126543,
},
["Banquet of the Oven"] = {
126544,
},
["Banquet of the Brew"] = {
126545,
},
["Heavy Rain"] = {
125605,
246795,
},
["Kill Credit - Heal Battle Pets Quest"] = {
125614,
},
["Cart Control Capture Point Unit East"] = {
125620,
430211,
},
["Cosmetic Jade Lightning"] = {
125628,
},
["Sha Corruption Fountain"] = {
125630,
125631,
125651,
125666,
},
["Smoked Blade"] = {
125633,
125657,
},
["Barrel of Fish on Back"] = {
125635,
},
["Waking Kovok Trigger"] = {
125637,
},
["Summon Kovok"] = {
125641,
125922,
},
["Kovok Force Cast Summon"] = {
125642,
},
["The Mariner's Revenge: Phase Aura"] = {
125653,
},
["Surrounding Mist"] = {
125668,
125693,
},
["Emissive Bug Test"] = {
125682,
},
["Mist-Hopper Jr."] = {
125685,
},
["Cart Control Capture Point Unit North"] = {
125695,
},
["Cart Control Capture Point Unit South"] = {
125696,
},
["Player Vehicle Aura"] = {
125697,
},
["Ooksplosions"] = {
125699,
125885,
},
["Small Resin Combine"] = {
125701,
125703,
},
["Large Resin Combine"] = {
125704,
125705,
},
["Corruption Channel"] = {
125706,
125713,
130022,
130023,
279189,
},
["The Mariner's Revenge: Summon Soggy"] = {
125709,
},
["Resin Trap Trigger"] = {
125711,
},
["Summon Large Resin"] = {
125712,
},
["Wind Slash"] = {
125714,
126419,
126426,
131594,
131596,
304167,
385711,
},
["Ping Victim"] = {
125715,
125925,
},
["Force of Corruption"] = {
125718,
},
["Hot Oil Cauldron Torch (and Stun)"] = {
125721,
},
["Underwhelming Assault"] = {
125728,
},
["Delay Update"] = {
125729,
},
["Cancel Amber"] = {
125730,
},
["Playing Dead"] = {
125733,
443622,
},
["Swift Step"] = {
125734,
125741,
125742,
419959,
420084,
420086,
420100,
420113,
},
["Night Terrors"] = {
125736,
125745,
277953,
},
["Nazgrim Kill Credit Strip See Invis"] = {
125737,
},
["Swamp Rodent Surprise"] = {
125738,
125749,
},
["Kovok Tracking"] = {
125743,
},
["The Mariner's Revenge: Boat Exit Spell"] = {
125744,
},
["Force Cast Summon (Vehicle Seat)"] = {
125746,
},
["The Mariner's Revenge: Reverse Cast Ride and Controller Aura"] = {
125751,
},
["Summon Krungko"] = {
125752,
},
["Player Summon Nazgrim and Mishi"] = {
125757,
},
["Overwhelming Fear"] = {
1308669,
},
["test"] = {
125761,
162941,
163001,
1257743,
},
["The Mariner's Revenge: Bow Destroyed"] = {
125776,
},
["The Mariner's Revenge: Port Side Destroyed"] = {
125777,
},
["The Mariner's Revenge: Starboard Side Destroyed"] = {
125778,
},
["The Mariner's Revenge: Stern Destroyed"] = {
125779,
},
["The Mariner's Revenge: Objectives Complete"] = {
125780,
},
["Test - Highlighting Test - Highlighting On"] = {
125788,
},
["Test - Highlighting Test - Highlighting Off"] = {
125789,
},
["Player Summon Kiryn and Mishi"] = {
125793,
},
["Test World FX Aura"] = {
125795,
},
["Heal Battle Pets"] = {
125801,
},
["Amber Trap"] = {
125803,
125826,
127880,
129161,
129191,
},
["Kyrin Kill Credit Strip See Invis"] = {
125804,
},
["Staggering Sound"] = {
125805,
276882,
},
["Player Summon Shokia and Mishi"] = {
125807,
},
["Mostly Unseen Strike"] = {
125809,
125810,
125811,
},
["Shokia Kill Credit Strip See Invis"] = {
125814,
},
["Player Summon Rivett and Mishi"] = {
125815,
},
["Rivett Kill Credit Strip See Invis"] = {
125818,
},
["Experienced Guide Despawn Aura"] = {
125819,
},
["Summon Amber Trap"] = {
125823,
},
["Caustic Spray"] = {
125825,
276890,
},
["Mazu Bust"] = {
125828,
},
["Burning Man"] = {
125844,
125852,
125861,
},
["Hard Worker"] = {
125864,
},
["Toxic Hivebomb"] = {
125908,
},
["High As A Kite"] = {
125868,
},
["Warm and Toasty"] = {
125880,
},
["Zen Flight"] = {
195197,
223445,
},
["Summon Nurong for Ring Transition"] = {
125884,
},
["Sonic Blade"] = {
125886,
125888,
},
["Apprentice Cookbook"] = {
125890,
},
["Summon Nurong for Fight"] = {
125897,
},
["Journeyman Cookbook"] = {
125898,
},
["Cry Havoc"] = {
125907,
238110,
387522,
},
["Summon Barrel of Bitter Brew"] = {
125911,
},
["Ride Barrel of Bitter Brew"] = {
125912,
125913,
},
["Demolisher Shot"] = {
133432,
},
["Bitter Brew Explosion"] = {
125916,
},
["Ka Pao Gong"] = {
125917,
},
["Bitter Brew Barrel Targeting"] = {
125919,
},
["Face Monkey!"] = {
125921,
125926,
},
["Summon Kaz'tik"] = {
125924,
},
["Player Summon Taylor and Mishi"] = {
125928,
},
["Watchful Eye"] = {
125933,
125935,
125936,
225346,
225347,
225348,
225349,
308658,
308660,
1226600,
1256692,
1256705,
1256779,
1257092,
1257356,
1259636,
1271580,
1271608,
1271609,
1271611,
1271612,
1282243,
1286027,
},
["Summon Transition Cho"] = {
125934,
},
["Summon Tenwu for Ring Transition"] = {
125938,
},
["Summon Tenwu for Fight"] = {
125939,
},
["Abandon \"Kovok Training\" Clean Up"] = {
125940,
},
["Sling Sweat"] = {
125943,
},
["Summon Sweat Puddle"] = {
125945,
},
["Taylor Kill Credit Strip See Invis"] = {
125947,
},
["Player Summon Mishka and Mishi"] = {
125948,
},
["Full-Contact Intervene"] = {
125951,
125954,
},
["Mishka Kill Credit Strip See Invis"] = {
125956,
},
["Tankiss Vigilance"] = {
125957,
},
["Chi Fist"] = {
125959,
},
["Overpacked Firework Launcher Ping"] = {
125961,
},
["Player Summon Sully and Mishi"] = {
125963,
},
["Firework Launcher Inactive"] = {
125964,
},
["Sully Kill Credit Strip See Invis"] = {
125968,
},
["Overpacked Firework Launcher Successful Ping"] = {
125969,
},
["AICast Overpacked Firework"] = {
125970,
},
["Floot Toot"] = {
125975,
125976,
125977,
141559,
141563,
141564,
141565,
},
["Kovok's Heartbroken"] = {
125979,
},
["Whirling Flame"] = {
125985,
126004,
1279180,
1279181,
},
["Stunned by Fireworks"] = {
125992,
},
["Somewhere Inside: Interaction Spell"] = {
125993,
},
["Feeding Kovok Credit"] = {
125994,
},
["Soggy"] = {
126002,
},
["Burst Keg"] = {
126010,
126521,
},
["Air Raid"] = {
126011,
126013,
126017,
},
["Doused"] = {
126025,
},
["Sticky Goo"] = {
126026,
265569,
},
["Gorejowl Sword Cosmetic"] = {
126028,
},
["Achievement Verification Aura"] = {
126029,
},
["Protective Shell"] = {
126030,
130728,
133615,
},
["Immolating Flames"] = {
126031,
},
["Broken Shell"] = {
126035,
},
["Brawl"] = {
126037,
383725,
383867,
1217794,
1217801,
},
["Mogu Runes (Horizontal)"] = {
126038,
},
["Rusty Shank"] = {
126042,
127513,
147645,
147694,
},
["Summon Dafeng"] = {
126043,
},
["Sound Effect: Travel Form"] = {
126044,
},
["Gorejowl Jump"] = {
126047,
},
["Manipulator's Wrath"] = {
126049,
},
["Sound Effect: Stag Form"] = {
126056,
},
["Glider's Swiftness"] = {
126066,
},
["Test - Scale Stack Removal"] = {
126067,
},
["Mogu Rune Ward"] = {
126068,
},
["AICast: Socket Klaxxi Resonating Crystal"] = {
126071,
},
["Vicious Maul"] = {
126072,
267637,
458096,
1281543,
},
["Enable Stalker Search"] = {
126073,
},
["Iron Haze"] = {
126076,
126078,
},
["Strong-Headed"] = {
126077,
},
["Summon Chat Bunny"] = {
126081,
146345,
146719,
147627,
197566,
},
["Mogu Power Rune"] = {
126082,
},
["Mogu Blue Rune"] = {
126092,
},
["Mogu Red Rune"] = {
126093,
},
["Glyph of the Val'kyr"] = {
126094,
126696,
},
["Chomp Checker"] = {
126100,
126101,
},
["Animate Quilen"] = {
126102,
},
["Savage Claw"] = {
126105,
126106,
},
["Crushing Pounce"] = {
126107,
126108,
},
["Flag Wodin's Mantid Shanker"] = {
126110,
},
["Glowing Amber Effect"] = {
126116,
},
["Rotten Egg"] = {
126117,
286675,
},
["Corrupted Dissonance Field"] = {
126121,
126122,
},
["Confession"] = {
197708,
},
["Feed Me"] = {
126124,
312325,
},
["Corrupt Dissonance Field"] = {
126125,
130715,
},
["Upchuck"] = {
126126,
},
["Flames of Doubt"] = {
126128,
},
["Bird Perch"] = {
126129,
},
["Bind Lightning"] = {
126136,
},
["Sha Bolt"] = {
143290,
143293,
},
["Growing Doubt"] = {
126147,
},
["Bird Eating"] = {
126146,
},
["Croc Snack"] = {
126148,
126157,
126158,
126178,
},
["Talking Skull: Skull State Visual"] = {
126155,
},
["Summon Faction Choice Lead-in Controller"] = {
126162,
},
["Firework Cosmetic 1"] = {
126169,
267315,
},
["Keg Aura"] = {
126176,
},
["Dominating Strike"] = {
169117,
169119,
},
["Overpowering Strength"] = {
126181,
},
["Mogu Runes (Vertical)"] = {
126183,
},
["Gash"] = {
126184,
126815,
320007,
320019,
320465,
1250379,
},
["Bird Scratching"] = {
126186,
},
["Vice Jaws"] = {
126187,
127620,
},
["Nimbus Shroud"] = {
126188,
},
["Call Enslaved Souls"] = {
126190,
126192,
},
["Dirty Mouth"] = {
126195,
130311,
},
["Skill Step Minimum"] = {
126197,
},
["Skill Step"] = {
126198,
},
["Soulrend"] = {
126199,
126224,
126231,
249921,
},
["Severed Soul"] = {
126200,
229524,
229534,
230951,
230981,
262966,
267196,
267622,
278275,
337687,
367769,
},
["Rend Soul"] = {
126203,
126206,
224542,
238144,
},
["Holding Mousy"] = {
126217,
},
["Summon Mousy"] = {
126219,
},
["Throw Mousy"] = {
126221,
},
["Shrieking Caw"] = {
126223,
287174,
},
["Cooking Cheat"] = {
126225,
},
["Weight of Stone"] = {
126226,
},
["Emote - Attack Unarmed State"] = {
126234,
},
["Crushing Slam"] = {
126235,
127480,
131377,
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
278222,
286763,
288421,
288496,
317231,
329908,
355950,
1312084,
},
["Celestial Experience MASTER"] = {
126238,
},
["Greater Shao-Tien Domination"] = {
126245,
},
["Clear Tracking Quests - A Celestial Experience ABANDON"] = {
126248,
},
["Storytime Over"] = {
126250,
},
["Combat Sound Loop"] = {
126252,
},
["Tear Flesh"] = {
126253,
131108,
223967,
299923,
314531,
386640,
},
["Feral Instincts"] = {
126254,
},
["Quest - Townlong Steppes - Give Stealth Daily Items"] = {
126258,
},
["Unleash Souls"] = {
126263,
126264,
126265,
},
["Impale Flesh"] = {
126269,
},
["Summon Event Bunny 00"] = {
126273,
},
["Forceful Kick"] = {
126277,
},
["Summon Freezing Water Area Trigger"] = {
126280,
},
["Elemental Destruction"] = {
168038,
},
["Goblin Dragon Gun, Mark II"] = {
127128,
},
["Skull Split"] = {
126295,
},
["Test - Townlong Steppes - Give Stealth Daily Items"] = {
126302,
},
["Mantid Wings"] = {
126303,
126315,
126320,
129605,
132272,
132273,
132274,
132441,
142480,
279559,
279630,
279633,
279967,
281330,
},
["Flagquest Xuen Chat"] = {
126306,
},
["The Iron Fist"] = {
126307,
},
["Quest - Townlong Steppes - Shado-Pan Stealth Daily Started"] = {
126314,
},
["Green Mantid Wings"] = {
126316,
},
["Horn Blast"] = {
240288,
},
["Devastating Throw"] = {
126322,
126876,
},
["Smashing Leap"] = {
126323,
126329,
126334,
},
["Mysteriously Tasty Concoction"] = {
126324,
},
["Sha Fight 01 MASTER"] = {
126327,
},
["Voodoo Brew"] = {
126331,
127638,
127639,
},
["Teleport to Combat Spot"] = {
126333,
},
["Sha Birth 01"] = {
126335,
},
["Lotus Strike"] = {
126338,
},
["Expose Vulnerability"] = {
126340,
},
["Talking Skull: Gandling Dead"] = {
126343,
},
["The Hexxer's Touch"] = {
126344,
},
["Summon Spirit of Violence"] = {
126349,
},
["Holding Sword"] = {
126351,
164911,
164912,
},
["Throw Sword"] = {
126352,
199574,
199577,
199578,
},
["Imperion Warcry"] = {
126353,
},
["Crushing Blow"] = {
126356,
127492,
158301,
176727,
176728,
186974,
217238,
232209,
232210,
277273,
306377,
335097,
335098,
335100,
342395,
347221,
396752,
423431,
423432,
430113,
1215563,
1270646,
1299117,
1299144,
},
["Maggot Slurry"] = {
126357,
126361,
126363,
},
["Manacles"] = {
126359,
},
["Thousand Blows"] = {
126366,
126367,
},
["Flagquest Violence Kill"] = {
126368,
},
["Flammable Oil"] = {
126369,
},
["Hidden Strike"] = {
126374,
126376,
},
["Crow Storm"] = {
126399,
},
["Fractional Crystallization"] = {
126380,
},
["Blessing of Shek'zeer"] = {
126381,
},
["Hozen in the Mist"] = {
126382,
},
["Fish Tails"] = {
126383,
},
["Red Granite"] = {
126384,
},
["Dark Heart of the Mogu"] = {
126385,
},
["What is Worth Fighting For"] = {
126386,
},
["Song of the Yaungol"] = {
126387,
},
["Heart of the Mantid Swarm"] = {
126388,
},
["Goblin Glider"] = {
126392,
292427,
391616,
1217107,
1217113,
1217114,
1218606,
},
["TAR Pedestal - Trainer, Monk"] = {
126391,
},
["The Seven Burdens of Shaohao"] = {
126395,
},
["Ballad of Liu Lang"] = {
126396,
},
["Lunging Attack"] = {
126397,
},
["Green Granite"] = {
126401,
},
["Blue Granite"] = {
126405,
},
["Hesik Emerges Ground Effect"] = {
126407,
},
["Forward Thrust"] = {
126408,
144391,
168361,
185732,
222859,
226873,
256529,
259065,
274115,
334751,
336241,
351134,
352154,
352165,
352170,
352176,
352356,
352477,
352478,
352697,
354235,
354321,
393801,
456844,
469825,
1264272,
},
["Sha Fight 02 MASTER"] = {
126409,
},
["Reckless Zeal"] = {
126410,
},
["Sha Birth 02"] = {
126411,
},
["Don't Fall"] = {
126412,
278975,
},
["Summon Spirit of Anger"] = {
126413,
},
["Flaming Paws"] = {
126414,
},
["Fragment"] = {
126417,
126418,
126422,
194344,
194345,
194381,
194847,
225482,
302447,
302448,
302449,
302451,
302461,
302463,
303177,
448610,
},
["Flagquest Anger Kill"] = {
126425,
},
["Flag Tracking for Hisek"] = {
126428,
},
["Corrosive Gas"] = {
126437,
126441,
},
["Flag Tracking for Zarik"] = {
126438,
},
["Summon Kor'ik"] = {
126439,
},
["Dread Wastes - Despawn All Summons & Update Auras"] = {
126446,
},
["Hesik Tracking Cleared"] = {
126447,
},
["Breath of the Black Prince"] = {
126716,
131808,
131809,
136204,
136205,
136206,
},
["Crush Uprising"] = {
126455,
},
["Blingtron 4000"] = {
127129,
},
["Pandaren Uprising"] = {
126460,
},
["Thermal Anvil"] = {
127131,
},
["Summon Hisek (Version 2)"] = {
126464,
},
["Spirit Cage"] = {
126485,
126486,
126510,
},
["Energize Mana"] = {
126467,
},
["Oppress the Weak"] = {
126471,
126479,
},
["Predation"] = {
459932,
},
["See the Truth"] = {
126481,
},
["Flashing Steel"] = {
1276630,
},
["Rope Visual"] = {
126493,
169304,
191279,
191283,
},
["Curruption of War Clean-up"] = {
126505,
},
["Corruption Within Clean Up (Despawn Zarik)"] = {
126506,
},
["Depleted-Kyparium Rocket"] = {
127138,
},
["Geosynchronous World Spinner"] = {
127139,
},
["Kunchong Charge"] = {
126512,
126515,
126517,
126518,
126560,
},
["Poison Drip"] = {
126523,
126529,
126574,
259146,
},
["Sha Fight 03 MASTER"] = {
126530,
},
["Perpetual Leftovers"] = {
126546,
},
["Sha Birth 03"] = {
126548,
},
["Summon Spirit of Hatred"] = {
126549,
126550,
},
["Ride Rope"] = {
126553,
},
["Double Shot"] = {
126556,
126568,
126572,
336963,
},
["Yaungol Charge"] = {
126558,
},
["Reaving Claws"] = {
126561,
127601,
},
["Garrosh Transform"] = {
126562,
},
["Varian Transform"] = {
126564,
},
["Yaungol Wind Chime Cancel"] = {
126565,
},
["Summon Arcane Familiar"] = {
126566,
296255,
},
["Summon Fiery Familiar"] = {
126569,
},
["Summon Icy Familiar"] = {
126570,
},
["Summon Pool of Flame"] = {
126575,
},
["Fire Pot"] = {
126576,
},
["Inner Brilliance"] = {
126577,
},
["Crippling Blow"] = {
126580,
166766,
338637,
338973,
395449,
395458,
395460,
},
["Unwavering Might"] = {
126582,
},
["Sticky Webs"] = {
126584,
436072,
436073,
436075,
},
["Arcane Secrets"] = {
126588,
},
["Item - Heals Proc Int"] = {
146321,
},
["Flagquest Hatred Kill"] = {
126592,
},
["Precision Cleave"] = {
126596,
},
["Traitors Mark"] = {
126598,
},
["Sword Charge"] = {
126601,
},
["Quest - Townlong Steppes - Summon N Shado-Pan Trainee"] = {
126607,
},
["Quest - Townlong Steppes - Summon C Shado-Pan Trainee"] = {
126609,
},
["Jump Away"] = {
126617,
},
["Stormclaw Spin"] = {
126619,
126620,
},
["Combat Prowess"] = {
126623,
},
["Quest - Townlong Steppes - Summon S Shado-Pan Trainee"] = {
126624,
},
["Whirlwind of Anger"] = {
126632,
126633,
},
["Poison-Tipped Fangs"] = {
126634,
},
["Summon Event Bunny 01"] = {
126635,
},
["Summon Event Bunny 02"] = {
126637,
},
["Summon Event Bunny 03"] = {
126638,
},
["Cosmetic Flame"] = {
126645,
},
["War Wagon Burst"] = {
126643,
},
["Untouchable"] = {
126646,
295278,
},
["Unrelenting Attacks"] = {
126649,
},
["Trigger Hisek Farewell"] = {
126651,
},
["Call Swarmers"] = {
126652,
},
["Cosmetic Visual"] = {
126653,
138274,
138275,
154273,
266070,
311345,
435564,
435572,
435583,
1225828,
},
["The Torch of Strength"] = {
126656,
},
["Alacrity"] = {
126657,
193538,
193539,
374267,
},
["Quickened Tongues"] = {
126659,
},
["Warrior Charge Drop Fire Periodic"] = {
126661,
},
["Create Resonating Crystal"] = {
126662,
},
["Venomous Spit"] = {
1250640,
1268707,
1268804,
},
["Summon Wrathion - A"] = {
126670,
135794,
135805,
},
["Summon Wrathion - H"] = {
126671,
135795,
135806,
},
["Summon Correct Scene"] = {
126672,
173154,
},
["Summon Tong"] = {
126673,
135793,
135803,
147322,
},
["Summon Main FX Bunny"] = {
126674,
126715,
},
["Summon Rock FX Bunny"] = {
126676,
},
["Summon Flag - A"] = {
126677,
},
["Summon Flag - H"] = {
126678,
},
["Tong Holding a Tray"] = {
126680,
},
["Tong Holding Wrathion's Cup"] = {
126682,
},
["Wrathion Holds His Drink"] = {
126685,
},
["Globe FX Pre-Explosion"] = {
126686,
},
["Globe FX Spell 02"] = {
126688,
},
["Globe FX Spell Explosion"] = {
126689,
},
["Globe FX Rock Spell 01"] = {
126691,
},
["Globe FX Rock Spell 02"] = {
126692,
},
["Misc Event Spell 01"] = {
126693,
126711,
},
["Teeny Tiny Fel Meteors Visual"] = {
126694,
},
["Kill Credit and Cleanup"] = {
126698,
135792,
135802,
167842,
169319,
169472,
169746,
170199,
170590,
170610,
180336,
186593,
186787,
},
["Enchant Serpent"] = {
126709,
},
["Kill Chat Bunny"] = {
126710,
},
["Quest Complete Trigger"] = {
126712,
135808,
},
["Finale Spell Effects Scene"] = {
126713,
},
["Wrathion's Beam"] = {
126717,
},
["Power Spell FX"] = {
126718,
186630,
},
["Wisdom Spell FX"] = {
126719,
},
["Fear Bolt"] = {
126720,
},
["Spell FX State 01"] = {
126721,
},
["Spell FX State 02"] = {
126722,
},
["Wrathion's Spellcast"] = {
126723,
},
["Speaking with Wrathion"] = {
126724,
},
["Wrathion's Fire Breath"] = {
126725,
},
["Cleanup and Kill Credit"] = {
126726,
},
["Wrathion Transform"] = {
126729,
190882,
372334,
373043,
373342,
373397,
373399,
373400,
},
["Glade Swiftness"] = {
126730,
},
["Saurok Banner"] = {
126732,
},
["Voidform"] = {
185916,
1235796,
},
["Synapse Springs"] = {
126734,
},
["Bolstering Presence"] = {
126735,
},
["Bolstered"] = {
126736,
},
["Detonate All Bombs"] = {
126737,
},
["Guardian Presence"] = {
126740,
},
["Guarded"] = {
126741,
},
["Poison Blast"] = {
126742,
131979,
},
["Glyph of Shadowy Friends"] = {
126800,
},
["Slice"] = {
126747,
131978,
186474,
189263,
277575,
317890,
319686,
337625,
352676,
355558,
357217,
365707,
1239450,
1255461,
1260819,
1279104,
},
["Mark of the Klaxxi"] = {
126749,
},
["Pool of Flame"] = {
126754,
},
["Teleport (DNT)"] = {
126756,
126757,
126758,
126759,
126760,
126761,
126762,
126763,
126764,
126765,
126766,
126767,
126768,
126769,
126770,
126771,
126772,
126773,
126774,
126775,
126776,
126777,
126778,
126779,
126780,
126781,
126782,
126783,
126784,
126785,
169523,
169524,
169525,
169526,
169527,
169528,
169529,
169530,
169531,
169532,
169533,
169534,
169535,
169536,
169537,
169538,
169539,
169540,
169541,
169542,
169543,
169544,
169545,
169546,
169547,
169548,
169549,
169550,
169551,
169552,
169553,
169554,
169555,
169556,
169557,
169558,
169559,
169560,
169561,
169562,
284418,
288148,
288167,
289663,
289673,
289675,
301138,
305891,
312548,
319030,
322082,
342656,
346954,
346956,
351058,
351409,
352737,
354526,
357227,
359330,
359956,
363274,
371237,
404214,
404265,
405938,
467714,
467715,
467721,
467723,
467725,
467731,
468499,
468862,
468928,
472421,
474359,
474484,
474524,
474525,
474633,
474729,
1213243,
1213244,
1213340,
1213341,
1213653,
1213655,
1213789,
1213945,
1213948,
1213987,
1215651,
1215652,
1215654,
1215655,
1215657,
1215658,
1215661,
1215663,
1215664,
1215666,
1215667,
1215669,
1215670,
1215671,
1219303,
1240328,
1240583,
1240899,
1247771,
1255969,
1260875,
1261031,
1261651,
1261809,
1261810,
1285465,
1285984,
1286164,
1286189,
1286192,
1288209,
},
["Lotus Cleave"] = {
126786,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Corpse Spell Focus"] = {
126789,
},
["Sha Spit"] = {
126790,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Soul Target"] = {
126791,
},
["Stone Claw"] = {
126793,
},
["Sra'thik Deflection"] = {
126794,
},
["Unto Dust Thou Shalt Return: Soul Missile"] = {
126795,
},
["The Glow"] = {
126796,
},
["Slicing Strike"] = {
126799,
},
["Unto Dust Thou Shalt Return: Summon Unquenchable"] = {
126802,
},
["Open Kunchong Cage"] = {
126803,
},
["Singing"] = {
126804,
245524,
282952,
332343,
1246327,
},
["Cosmetic - Arcane Blast (No Log - Impact Only)"] = {
126807,
},
["Break Will"] = {
126808,
224507,
337107,
351907,
352492,
352891,
},
["Fading Will"] = {
126809,
},
["Gate Scene"] = {
126811,
},
["Speed Limit Minimum 75%"] = {
126812,
},
["Broken Will"] = {
211020,
235891,
235946,
},
["Dampening Field"] = {
126816,
},
["Statue Frozen Slam Prep"] = {
126817,
139778,
288983,
},
["Deafening Howl"] = {
126818,
214431,
},
["Jade Smash"] = {
126822,
},
["Calling for Air Support"] = {
126823,
},
["Unto Dust Thou Shalt Return: Summon Hand of Providence"] = {
126832,
},
["Create Statue Smash Area Trigger"] = {
126836,
140171,
},
["Send Everything!"] = {
126838,
},
["Klaxxi Resonance"] = {
126841,
},
["Ambergesic"] = {
126842,
276888,
},
["Lotus Dance"] = {
126844,
126847,
},
["Ritual of Purification"] = {
126848,
},
["Bataari Torch"] = {
126860,
126897,
126898,
126899,
},
["Summon Ren Firetongue"] = {
126861,
},
["Orange Achievement"] = {
126863,
},
["Stop Scorched Earth"] = {
126868,
},
["Folded Ghost Iron"] = {
126869,
},
["Speed Boost!"] = {
126870,
},
["Create Speed Boost Area Trigger"] = {
126871,
},
["Suffocate"] = {
147853,
222183,
},
["Pheromone Mine"] = {
126873,
},
["Daring Defuse"] = {
126874,
126878,
},
["Sparkles, etc."] = {
126879,
130213,
},
["Granite Strength"] = {
126880,
},
["Drone Taunt"] = {
126882,
},
["Drone Cleanup"] = {
126884,
},
["Mechanical Pandaren Dragonling"] = {
127135,
},
["Wing-breaker"] = {
126889,
},
["Zen Pilgrimage"] = {
200617,
},
["Zen Pilgrimage/Death Gate/Moonglade Storage Aura I"] = {
126893,
},
["Zen Pilgrimage: Return"] = {
126896,
},
["I Can Have An Icon"] = {
126900,
},
["Mortal Rend"] = {
126901,
},
["Destructive Charge"] = {
126905,
126906,
},
["Swarmguard's Aegis"] = {
126926,
},
["Songbird's Grace"] = {
126927,
},
["Carapace"] = {
126928,
},
["Crane's Song"] = {
126929,
126931,
},
["Amber Volley"] = {
126937,
126938,
126941,
},
["Taran Zhu Challenge Mode Credit"] = {
126942,
},
["Lethal Strikes"] = {
126946,
126947,
310712,
311166,
311167,
311177,
311197,
311198,
},
["Strife+Peril Challenge Mode Credit"] = {
126948,
},
["Trial of the King Challenge Mode Credit"] = {
126952,
},
["Forceful Swing"] = {
126955,
},
["Lorewalker's Lodestone"] = {
126993,
},
["Lorewalker's Map"] = {
126992,
},
["Touch of Nalak'sha"] = {
126958,
},
["Net Ropes"] = {
126964,
},
["Gift of Power"] = {
126967,
126972,
126974,
212718,
},
["Lamplighter Aura"] = {
126968,
126986,
},
["Warden's Fury"] = {
126970,
},
["Liquid Jade"] = {
126975,
},
["Enhanced Reconstruction"] = {
126978,
},
["Incomplete Reconstruction"] = {
126979,
},
["Reconstructing"] = {
126985,
},
["Origami Crane"] = {
126988,
126990,
},
["Origami Frog"] = {
126989,
126991,
},
["Carrying a Festival Lantern"] = {
126998,
126999,
131104,
},
["Launch a Festival Lantern"] = {
127000,
},
["Vortex Visibility"] = {
127005,
},
["Yu'lon Kite"] = {
127007,
},
["Chi-ji Kite"] = {
127009,
},
["Ox Horn Inscription"] = {
127019,
},
["Crane Wing Inscription"] = {
127018,
},
["Tiger Claw Inscription"] = {
127017,
},
["Tiger Fang Inscription"] = {
127016,
},
["Bundle Groceries"] = {
127025,
127026,
127027,
127028,
127029,
127030,
127041,
127047,
127049,
127050,
127061,
127063,
127064,
127065,
127066,
127067,
140087,
},
["Ingredient Bag"] = {
127068,
},
["Open Bag of Pandaren Peach"] = {
127070,
},
["Open Bag of Black Pepper"] = {
127071,
},
["Open Bag of Rice Flour"] = {
127072,
},
["Open Bag of Minced Meat"] = {
127073,
},
["Open Bag of Raw Tiger Steak"] = {
127074,
},
["Open Bag of Mushan Steak"] = {
127075,
},
["Open Bag of Raw Turtle Meat"] = {
127076,
},
["Open Bag of Raw Crab Meat"] = {
127077,
},
["Open Bag of Wildfowl Breast"] = {
127078,
},
["Open Bag of Green Cabbage"] = {
127079,
},
["Open Bag of Juicycrunch Carrot"] = {
127080,
},
["Open Bag of Mogu Pumpkin"] = {
127081,
},
["Open Bag of Scallions"] = {
127082,
},
["Open Bag of Red Blossom Leek"] = {
127083,
},
["Open Bag of Ginseng"] = {
127084,
},
["Open Bag of Witchberries"] = {
127085,
},
["Open Bag of Jade Squash"] = {
127086,
},
["Open Bag of Striped Melon"] = {
127087,
},
["Open Bag of Pink Turnip"] = {
127088,
},
["Open Bag of White Turnip"] = {
127089,
},
["Open Bag of Rice"] = {
127090,
},
["Open Bag of Yak Milk"] = {
127091,
},
["Open Bag of 100 Year Soy Sauce"] = {
127092,
},
["Open Bag of Instant Noodles"] = {
127093,
},
["Open Bag of Jade Lungfish"] = {
127094,
},
["Open Bag of Giant Mantis Shrimp"] = {
127095,
},
["Open Bag of Emperor Salmon"] = {
127096,
},
["Open Bag of Redbelly Mandarin"] = {
127097,
},
["Open Bag of Tiger Gourami"] = {
127098,
},
["Open Bag of Jewel Danio"] = {
127099,
},
["Open Bag of Reef Octopus"] = {
127100,
},
["Open Bag of Krasarang Paddlefish"] = {
127101,
},
["Open Bag of Golden Carp"] = {
127102,
},
["Open Bag of Tender Brisket"] = {
127103,
},
["Open Bag of Sirloin Steak"] = {
127104,
},
["Open Bag of Spinefish"] = {
127105,
},
["Open Bag of Viseclaw Meat"] = {
127106,
},
["Open Bag of Needle Mushrooms"] = {
127107,
},
["Open Bag of Silkworm Pupa"] = {
127108,
},
["Open Bag of Red Beans"] = {
127109,
},
["Open Bag of Farm Egg"] = {
127110,
},
["Ghost Iron Bolts"] = {
127113,
},
["High-Explosive Gunpowder"] = {
127114,
},
["Lightweight Retinal Armor"] = {
127117,
},
["Agile Retinal Armor"] = {
127118,
},
["Camouflage Retinal Armor"] = {
127119,
},
["Deadly Retinal Armor"] = {
127120,
},
["Energized Retinal Armor"] = {
127121,
},
["Specialized Retinal Armor"] = {
127122,
},
["Reinforced Retinal Armor"] = {
127123,
},
["Mist-Piercing Goggles"] = {
127130,
},
["Wormhole Generator: Pandaria"] = {
127132,
},
["Ghost Iron Dragonling"] = {
127134,
},
["Big Game Hunter"] = {
127136,
204308,
},
["Long-Range Trillium Sniper"] = {
127137,
},
["Honorary Brewmaster Keg"] = {
136280,
136281,
136285,
136288,
136290,
136291,
305690,
},
["Catch! Practice"] = {
127152,
},
["Teleport Out Of Pool"] = {
127160,
},
["Ancient Guo-Lai Cache Reputation"] = {
127172,
},
["I has a bomb!"] = {
127175,
127226,
127231,
127232,
127235,
127242,
},
["Crushing Strike"] = {
127189,
158664,
319380,
335308,
355063,
},
["Memory of Mr. Smite"] = {
127196,
127205,
127206,
129571,
},
["Fatal Blow Trigger"] = {
127234,
},
["[PH] Mogu Pain Barrier"] = {
127237,
},
["Kidnapped Puppy Cosmetic"] = {
127238,
127239,
127240,
127241,
},
["Fatal Blow"] = {
127243,
127245,
127246,
},
["Ancient Knowledge"] = {
127250,
221646,
221648,
},
["Lightning Vortex"] = {
127251,
},
["Thunderous Roar"] = {
384318,
397364,
},
["Ancient Ritual"] = {
127263,
334280,
341387,
},
["Pain"] = {
185244,
187724,
350766,
},
["Marked for Execution"] = {
127275,
1263355,
},
["Storm Frenzy"] = {
127283,
},
["Symbiotic Growth"] = {
127284,
},
["Watersight"] = {
196963,
},
["Lorewalker Zap"] = {
127294,
},
["Spawn Flash 1"] = {
127296,
},
["Spawn Flash 2"] = {
127297,
},
["Spawn Flash 3"] = {
127298,
},
["RP Event Spell 04"] = {
127300,
},
["RP Event Spell 05"] = {
127301,
},
["Focus State Cosmetic - Initial Inactive State"] = {
127303,
},
["Focus State Cosmetic - Damaged State"] = {
127304,
},
["Focus State Cosmetic - Activate State"] = {
127305,
},
["Focus State Cosmetic"] = {
127306,
127307,
},
["Pilfered Trinket"] = {
127309,
127312,
127317,
},
["Summon Salyin Warscout"] = {
127311,
},
["Salyin Warcry"] = {
127313,
129867,
129868,
},
["Skymirror Image"] = {
127315,
},
["Nature's Swiftness"] = {
132158,
448898,
},
["Gentle Breeze"] = {
129659,
185227,
},
["Spirit of the Vale"] = {
127319,
},
["Magic Banana"] = {
129618,
129620,
},
["Beach Bum"] = {
130157,
130158,
},
["Summon Helpful Wikky"] = {
130195,
},
["Trigger Scenario Achievement 01"] = {
127327,
},
["Shroud of the Wu Kao"] = {
127330,
},
["Wave of Pain"] = {
127332,
},
["Summon Wave of Pain"] = {
127334,
},
["Sha Burst"] = {
128200,
131584,
},
["Sha Vortex"] = {
146024,
146029,
146034,
149142,
149220,
149221,
},
["Awaken Vestiges of Hatred"] = {
127338,
},
["Safety Net"] = {
127345,
127346,
127347,
127348,
174945,
203801,
203805,
203806,
246002,
246003,
246004,
246321,
255772,
256532,
320568,
321206,
329584,
334613,
343472,
},
["Poison Mists"] = {
127349,
146996,
},
["Master of Puppets"] = {
127351,
127811,
127822,
142701,
},
["Phalanx Defense"] = {
127352,
274834,
},
["Explosive Scroll"] = {
127353,
127371,
127381,
},
["Seek and Destroy"] = {
127356,
127357,
127358,
127359,
127859,
127860,
127861,
262377,
262391,
279825,
463733,
463734,
463738,
471434,
471437,
1215356,
1217689,
1219526,
1219538,
},
["Dread Might"] = {
127360,
},
["Grasping Energy Tendrils"] = {
127364,
127366,
127367,
127369,
129724,
},
["Dread Wisdom"] = {
127365,
},
["Dread Swiftness"] = {
127368,
},
["Raining Blood"] = {
127370,
},
["Unstable Serum"] = {
127372,
127373,
170308,
170320,
},
["Ramp Jump"] = {
127374,
},
["Speed King"] = {
127375,
127376,
},
["Commissioned Painting"] = {
127378,
128924,
},
["Children of the Grave"] = {
127379,
127794,
127795,
131324,
},
["Silent Lucidity"] = {
127382,
},
["Empowering Scroll"] = {
127384,
127392,
},
["Survival Ring Blades Area"] = {
127385,
},
["Survival Ring Blades Power Bar"] = {
127386,
},
["Survival Ring Blades Success Credit"] = {
127387,
},
["Survival Ring Thunder Area"] = {
127388,
},
["Survival Ring Thunder Power Bar"] = {
127389,
},
["Survival Ring Thunder Success Credit"] = {
127390,
},
["Engraved Jade Disk"] = {
127391,
128925,
},
["Twirling Blades"] = {
127393,
127693,
127694,
},
["Bouncer Ball"] = {
127394,
127696,
},
["Broken Mantid Cage"] = {
127402,
},
["Golden Spear"] = {
127404,
},
["Keg Runner Achievement"] = {
127406,
},
["Spill No Evil Achievement"] = {
127407,
},
["Makeshift Explosives"] = {
127408,
264970,
},
["Hurl Fire"] = {
141403,
141405,
},
["Don't Shake the Keg Achievement"] = {
127410,
},
["Party of Six Achievement"] = {
127411,
},
["Door Breach"] = {
127417,
},
["Breach Door"] = {
127418,
},
["Forceful Blow"] = {
127425,
},
["Arrow Trap"] = {
127426,
127473,
127478,
220147,
298295,
298297,
},
["Shin Kick"] = {
127434,
332394,
},
["Stealthy"] = {
127438,
128434,
288022,
},
["Basilisk Tracks"] = {
127439,
127440,
},
["Water Strider Tracks"] = {
127441,
127442,
},
["Fen Strider Tracks"] = {
127443,
127444,
},
["Crane Tracks"] = {
127445,
127446,
},
["Porcupine Tracks"] = {
127448,
127449,
},
["Quilen Tracks"] = {
127451,
127452,
},
["Goat Tracks"] = {
127454,
127455,
},
["Dragon Turtle Tracks"] = {
127458,
127459,
},
["Siberian Tiger Tracks"] = {
127460,
127461,
},
["Incarnadine Ink"] = {
128926,
},
["Whirling Blades of the Chieftan"] = {
127476,
127477,
},
["Armored Front"] = {
127479,
131421,
},
["Inscribed Monument"] = {
127481,
128928,
},
["Command Presence"] = {
127489,
127490,
127491,
},
["Echo of Zor'lok"] = {
127541,
127542,
127543,
127544,
130297,
130298,
136208,
},
["Kyparite Plating"] = {
127500,
},
["Quest - Kun-Lai Summit - Despawn Farmhands"] = {
127501,
132964,
},
["Invisible Man Transform"] = {
127503,
152821,
187027,
195056,
207185,
225199,
284366,
290274,
291066,
445839,
},
["Hozen Knife Fight"] = {
127509,
127510,
},
["Army Transform"] = {
127517,
},
["Banana Boat"] = {
127520,
127523,
},
["Spiked Ghoul Transform"] = {
127525,
},
["Super Zombie Transform"] = {
127526,
},
["Skeleton Transform"] = {
127527,
147157,
},
["Northrend Skeleton Transform"] = {
127528,
},
["Yak Passenger Seat B"] = {
127532,
},
["Fleshbeast Transform"] = {
127533,
},
["Lightning Trap Barker (TEST)"] = {
127537,
},
["Yak Passenger Seat A"] = {
127539,
},
["Shared Fate"] = {
127557,
187859,
387471,
387477,
449704,
1226830,
},
["Slipped!"] = {
127558,
245008,
},
["Bananabearance"] = {
127559,
},
["Frenzied Strikes"] = {
127560,
127561,
140148,
150380,
150382,
},
["Mogu Runes (Pitch Forward 120) DNT"] = {
127566,
},
["Mogu Runes (Pitch Forward 180) DNT"] = {
127567,
},
["Karma"] = {
127572,
},
["Parting Smoke"] = {
127576,
},
["Pet Crane"] = {
127579,
},
["Pet Porcupine"] = {
127580,
},
["Pet Water Strider"] = {
127581,
},
["Pet Quilen"] = {
127582,
},
["Pet Goat"] = {
127583,
},
["Pet Basilisk"] = {
127584,
},
["Sha Suicide"] = {
127585,
},
["Hold the Line"] = {
127586,
127587,
325374,
},
["Disturb Dreadspore Bulb"] = {
127588,
},
["Sha of Anger Skybox"] = {
127589,
127592,
456206,
456207,
},
["Dreadspore Bulb Open"] = {
127593,
},
["Rope Right"] = {
127594,
},
["Freeze Battle Helm"] = {
127602,
},
["Dreadspore Bulb"] = {
127606,
},
["Ward of the Shao-Tien"] = {
127607,
},
["Gear Icon"] = {
127610,
},
["Alive Aura - Refresh (DNT)"] = {
127615,
},
["Dead Aura - Refresh (DNT)"] = {
127616,
},
["Dreadspore Bulb: Summon Sha"] = {
127617,
},
["Crumbling"] = {
127619,
},
["Red Mogu Rune Statue Activation Marker"] = {
127624,
},
["Forcecast See Totems"] = {
127633,
},
["Soul Slaver"] = {
127640,
},
["Shattered Amber Base"] = {
127641,
128831,
},
["Soul Fuse Missile"] = {
127642,
},
["Reversecast Soul Fuse Missile"] = {
127644,
},
["Amber Sickness"] = {
127646,
},
["Timer Delay"] = {
127651,
127656,
},
["Sha Emerge"] = {
127653,
},
["Hatred Delay"] = {
127660,
127661,
},
["Assassin's Gaze"] = {
127662,
},
["Wu Kao Red Smoke"] = {
127664,
},
["Wu Kao Evasive Smoke"] = {
127669,
},
["Forcecast Timer Delay"] = {
127670,
127671,
},
["Cage Capture Blackout Aura"] = {
127675,
128310,
},
["Forcecast Blackout"] = {
127677,
},
["Create Statue Aggro Area Trigger"] = {
127686,
},
["Summon Sha Precast Camera Shake"] = {
127689,
},
["Create Twirling Blade Area Trigger"] = {
127695,
},
["Tanking Proc Trinket"] = {
127697,
},
["Hatred Delayed"] = {
127698,
},
["Frost Visual"] = {
127700,
215533,
},
["Terracotta Army Force Into Arena Spell"] = {
127708,
127712,
},
["Poison Splash"] = {
1225921,
1225955,
1226120,
1247395,
1247396,
1288115,
},
["Watermelon Bomb"] = {
128519,
},
["Cosmetic Lightning Spell"] = {
127732,
},
["Generic - 3 Sec. Dummy Aura (Self)"] = {
127736,
},
["Hex Sphere"] = {
127737,
},
["Cosmetic Breakdown Spell"] = {
127743,
},
["Summon Scorpid"] = {
127745,
127747,
127748,
127749,
127750,
127751,
127752,
127753,
},
["Summon Matriarch Scorpids"] = {
127746,
},
["Broken Console"] = {
127760,
},
["Jump to Boss Fight Position [DNT]"] = {
127761,
},
["Achievement Spell"] = {
127762,
},
["Webbed"] = {
139496,
191989,
200738,
262122,
297857,
303603,
319262,
328314,
433809,
434003,
435420,
438349,
445742,
445744,
445765,
445766,
1252477,
},
["Infinite Energy Spawn"] = {
127764,
},
["Infinite Energy Summon"] = {
127765,
},
["Acclimation"] = {
373926,
},
["Mist Visual"] = {
127774,
},
["Character Procedural Effect Bug"] = {
127775,
},
["Force Cast Target to General Trigger on Summoned Wu-Peng"] = {
127779,
},
["Spawn Flash 3 Periodic"] = {
127781,
},
["Spawn Flash 2 Periodic"] = {
127783,
},
["Spawn Flash 1 Periodic"] = {
127785,
},
["Flamelager's Summer Brew"] = {
127788,
127791,
127844,
128444,
},
["Infinite Energy Transform"] = {
127790,
},
["Orange Painted Turnip"] = {
127792,
},
["Iron Jump"] = {
127798,
},
["Jeremy's Animkit Bug"] = {
127799,
},
["Composting"] = {
127801,
},
["Elegon Spawn Cosmetic"] = {
127808,
},
["Summon Roll Club Vehicle, Great Wall"] = {
127817,
},
["Painted Turnip"] = {
128521,
},
["Equip Puntable Marmot"] = {
127826,
},
["Punt Marmot"] = {
127831,
127832,
127849,
131259,
133300,
},
["Taxidermy"] = {
127833,
},
["Sonic Hook"] = {
127840,
127867,
127869,
},
["Revive Pets - Pet Heal Visual"] = {
127841,
},
["Psycho Mantid: Summon Lann"] = {
127845,
},
["Dread Buff"] = {
127846,
},
["Flamelager Light"] = {
127848,
},
["Hozu Party Hat 2"] = {
127852,
},
["Hozu Party Hat 3"] = {
127853,
},
["Hozu Party Hat 4"] = {
127854,
},
["Explosive Barrel"] = {
146981,
149330,
149338,
156283,
246893,
1232846,
},
["Kickable Keg"] = {
127863,
},
["Flying Kick Dummy"] = {
127866,
},
["Volatile Keg"] = {
127868,
288240,
},
["Shushen's Spittoon"] = {
127871,
},
["Borrowed Time (DND)"] = {
127873,
},
["Squirmy Feeling"] = {
127881,
},
["Classy Marmot"] = {
127888,
},
["Preserved in Amber: Tik Dies"] = {
127892,
},
["Preserved in Amber: Phase Transition"] = {
127893,
},
["Sonic Aura"] = {
127898,
},
["Preserved in Amber: Kil'ruk Waken 01"] = {
127899,
},
["Searing Gaze of the Dook"] = {
127902,
127978,
127979,
127980,
127981,
127982,
127983,
127984,
127985,
127986,
127988,
127989,
127990,
127991,
127993,
128024,
128054,
},
["Focused Gaze"] = {
127903,
127912,
127916,
127921,
127994,
127995,
127996,
127997,
127998,
127999,
128000,
128001,
128002,
128004,
128005,
128007,
128008,
128009,
139340,
139344,
139345,
139347,
139532,
198006,
204996,
321384,
},
["Shattered Amber State"] = {
127904,
},
["Monstrous Underbite"] = {
127905,
},
["Preserved in Amber: Objective Effect"] = {
127906,
},
["Voice of the Empress"] = {
127908,
},
["Crushing Blade"] = {
127909,
},
["Kil'ruk Visual State"] = {
127911,
},
["Critter Explosion: Bone"] = {
127917,
},
["Seeking Father: Summon Ku-Yao"] = {
127918,
},
["Critter Explosion: Meat"] = {
127919,
},
["Critter Explision: Bloody Meat"] = {
127920,
},
["Concussive Wave"] = {
127922,
},
["Skin Flay"] = {
127934,
},
["Tail Strike"] = {
127935,
405971,
},
["Hunter Fireworks Red Streak (DND)"] = {
127936,
},
["Hunter Fireworks Roman Candle (DND)"] = {
127937,
},
["Hunter Fireworks Yellow Rose (DND)"] = {
127951,
},
["Blinding Dust"] = {
353202,
},
["Gekkan Challenge Mode Credit"] = {
127958,
},
["Return to Setting Sun Garrison"] = {
127960,
},
["Hunter Fireworks Blue Dots (DND)"] = {
127961,
},
["Summon Guide Cast"] = {
127964,
},
["Summon Guide Force Cast"] = {
127965,
},
["Learning the Ropes"] = {
127966,
},
["Summon Ku-Yao"] = {
127969,
},
["Mantid Cryochamber State"] = {
127970,
},
["Roll Course Start Blackout Aura"] = {
127971,
},
["Bleeding Bite"] = {
127987,
128013,
},
["Frenzied for Blood"] = {
127992,
128006,
},
["Teleport to Questgiver"] = {
128003,
},
["Got one!"] = {
128010,
},
["Gap Jump"] = {
128019,
},
["Roll Course End Blackout Aura"] = {
128020,
},
["Dread Slash"] = {
128022,
276876,
1257920,
},
["Befouled Waters"] = {
128027,
},
["Summon Dream Brew Bunny"] = {
128029,
},
["Imperial Strike"] = {
128031,
},
["Alliance Hub Swap Cancel"] = {
128037,
},
["Alliance Hub Swap Complete"] = {
128040,
},
["Rapid Strikes"] = {
128046,
128047,
},
["Create Gap Jump Area Trigger"] = {
128048,
},
["Piercing Gaze"] = {
297003,
297057,
300768,
300784,
336497,
},
["Forcecast Mouthwatering Brew"] = {
128060,
},
["Muck and Mire"] = {
128061,
},
["Create Tar Pool Area Trigger"] = {
128062,
},
["Stinging Venom"] = {
257892,
},
["Tar Pool!"] = {
128065,
},
["Stinky"] = {
128066,
},
["Groundbreaker"] = {
128067,
389133,
},
["Preserved in Amber: Kil'ruk Waken 02"] = {
128068,
},
["The Klaxxi Council: Kil'ruk Taxi Ride Aura"] = {
128069,
},
["Dread Bile"] = {
128075,
},
["Spider's Web"] = {
128082,
128084,
},
["Alchemical Proximity Bomb"] = {
128086,
},
["Fierce Nibble"] = {
128087,
},
["Immune AoE"] = {
128095,
},
["Bog Gas"] = {
154612,
154613,
},
["Raise Earth"] = {
128107,
128116,
128117,
128121,
128125,
},
["Bog Lash"] = {
128108,
},
["Amber Beam"] = {
128110,
},
["Head Swipe"] = {
128114,
},
["Mushan Charge"] = {
128118,
128119,
},
["Sonic Tuning"] = {
128120,
},
["Surgical Alterations"] = {
128122,
129027,
},
["Raise Earth Targeting"] = {
128126,
128127,
},
["Slough"] = {
128129,
},
["Sonic Whispers"] = {
128133,
},
["Burst of Air"] = {
153517,
153518,
},
["Kaz'tik Exit Trigger"] = {
128138,
},
["Kaz'tik Exit Force Cast"] = {
128139,
},
["Clear Gate Tracking Quest"] = {
128140,
},
["Lightning Pool Primer Aura"] = {
128147,
},
["Shadow Field"] = {
128148,
},
["Gokk'lok Shell"] = {
128151,
128152,
},
["Klaxxi Councilor State"] = {
128155,
},
["Klaxxi Mind Vision"] = {
128160,
},
["Trigger Shou Gossip"] = {
128161,
},
["Activate Zan'thik Resonating Crystal"] = {
128162,
},
["Carrying Bucket"] = {
128164,
239387,
239397,
272333,
1239523,
},
["Kunchong Trap"] = {
128167,
128172,
},
["Snowball Toss"] = {
128173,
385143,
},
["Hatred Sha Aura"] = {
128175,
},
["Bucket of Meaty Dog Food"] = {
128176,
128179,
},
["Shan'ze Spirit Gem"] = {
128178,
},
["Quest - Knockdown"] = {
128183,
},
["Promises of Gold: Launch"] = {
128186,
},
["Circle Target"] = {
128187,
},
["Nibbler Cosmetic"] = {
128188,
},
["Summon Darter"] = {
128189,
},
["Nurong's Gun Player Visual Aura"] = {
128190,
},
["How Did I Get Here?"] = {
128197,
},
["Brewery Re-Entry Jumpcharge"] = {
128198,
},
["Summon Small Sha"] = {
128204,
134679,
},
["Nephew Bentnail Dialog 1"] = {
128208,
},
["Force Cast 1"] = {
128209,
},
["Triumphant Rush"] = {
128211,
139803,
},
["Sha'd Out"] = {
128212,
},
["Trigger Instruction"] = {
128214,
},
["See Invis: Sha of Hatred Completion"] = {
128221,
},
["Sha of Hatred Invis/Phase"] = {
128223,
},
["Staying Connected Clean-Up"] = {
128226,
},
["Serpent's Heart Firework"] = {
146641,
},
["Grand Celebration Firework"] = {
146642,
},
["Celestial Firework"] = {
146640,
},
["Quest - Dread Wastes - Dreadspore Bulb Script Effect"] = {
128230,
},
["Unstable Energy Idle Cosmetic"] = {
128234,
128235,
},
["[DNT] Periodically Drop Bombs"] = {
128241,
},
["Cosmetic Wheat Brew Spawn"] = {
128242,
},
["Cosmetic Medium Brew Spawn"] = {
128243,
},
["Cosmetic Dark Brew Spawn"] = {
128244,
},
["Brew Finale Wheat Main"] = {
128253,
},
["Brew Finale Wheat Effect"] = {
128254,
},
["Brew Finale Medium Main"] = {
128255,
},
["Brew Finale Medium Effect"] = {
128256,
},
["Brew Finale Dark Main"] = {
128257,
},
["Brew Finale Dark Effect"] = {
128258,
},
["Cosmetic - Channel Omni, Orange"] = {
128263,
},
["Cosmetic - Channel Omni, Blue"] = {
128264,
},
["Cosmetic - Channel Omni, Red"] = {
128265,
},
["Sik'vess Door Opening Aura"] = {
128266,
},
["Terror"] = {
128268,
},
["Dance Party Animkit"] = {
128271,
},
["Tiger Pounce"] = {
128272,
128273,
},
["Cremate"] = {
257200,
268811,
},
["Mutate"] = {
128276,
128284,
143336,
187153,
},
["Cub Pounce"] = {
128277,
},
["[DNT] Explosion"] = {
128280,
411297,
413199,
413439,
414291,
},
["Dread Quickening"] = {
128282,
128803,
},
["Consume Sprite"] = {
128283,
},
["Ice Skating Effect"] = {
128285,
128976,
},
["Wasting Dread"] = {
204731,
},
["Achievement Stone Guard Kill"] = {
128288,
},
["Pandaren Picnic"] = {
128289,
},
["Sha-Empowered Mantid"] = {
128293,
},
["Egg Clutch"] = {
128296,
},
["Jin Warmkeg's Brew"] = {
128298,
128301,
},
["[DNT] Roundhouse Picker"] = {
128306,
},
["Sparkling Water"] = {
128312,
},
["Firework Cosmetic 2"] = {
128313,
267318,
},
["Firework Cosmetic 3"] = {
128314,
267322,
},
["Firework Cosmetic 4"] = {
128315,
},
["Firework Cosmetic 5"] = {
128316,
},
["Firework Cosmetic 6"] = {
128317,
},
["Firework Cosmetic 7"] = {
128318,
},
["Firework Cosmetic 8"] = {
128319,
},
["Feeder 0 Gathered Aura"] = {
128323,
},
["R. P. Walker Interact Credit"] = {
128330,
},
["Feeder 1 Gathered Aura"] = {
128331,
},
["Feeder 2 Gathered Aura"] = {
128332,
},
["Feeder 3 Gathered Aura"] = {
128333,
},
["Feeder 4 Gathered Aura"] = {
128334,
},
["Feeder 5 Gathered Aura"] = {
128335,
},
["Void Energy"] = {
186072,
267255,
267260,
283173,
283174,
283179,
285973,
285980,
285982,
286314,
1233771,
1233813,
1233998,
1234957,
1235498,
1235514,
1236143,
1236147,
1236149,
1238130,
1238150,
1238151,
1239478,
1239495,
1241895,
1241896,
1242124,
1242126,
1253784,
1257097,
1259839,
1259840,
1260263,
1260725,
1261319,
1276169,
1281901,
},
["Yuan Alchemy Explosion"] = {
128345,
},
["Sharpened Tuskarr Spear"] = {
128357,
},
["War Cry"] = {
128360,
201597,
276873,
277203,
314217,
412479,
1299744,
},
["[DNT] Summon Mini Storm"] = {
128362,
},
["Kor'thik Havoc Anims"] = {
128369,
},
["In Her Clutch: Trigger Vor 01"] = {
128370,
},
["In Her Clutch: Trigger Vor 02"] = {
128372,
},
["In Her Clutch: Trigger Vor 03"] = {
128373,
},
["Pagoda Blackout Aura"] = {
128374,
},
["In Her Clutch: Completion Event"] = {
128375,
},
["Sonic Field"] = {
128381,
128384,
128385,
129097,
151431,
151432,
151465,
152748,
},
["Cosmetic - Shadow Summon"] = {
128382,
},
["Vegetron 4000"] = {
128389,
128390,
},
["Sunshiney Day"] = {
128393,
128394,
},
["Wrath of the Empress"] = {
128395,
},
["Theramore Scene Complete"] = {
128397,
},
["Amber Ward"] = {
128398,
},
["Contender's Defense"] = {
128410,
128411,
},
["Trash Advance"] = {
128412,
},
["Display of Fury"] = {
128414,
128416,
},
["Shadow Geyser"] = {
128417,
},
["Backhanded Swipes"] = {
128424,
},
["Horn"] = {
128429,
350658,
},
["In Tents Channeling: Jilvici Fire Channel"] = {
128430,
},
["Round Kick"] = {
128436,
},
["Dry"] = {
128437,
},
["Drop Bomb"] = {
128438,
1223207,
},
["Quest - Hammer in Hand - Cosmetic"] = {
128439,
},
["Piercing Strikes"] = {
128440,
},
["Miniature Monsoon"] = {
128441,
},
["Spitfire"] = {
242580,
},
["Theramore Explosion Scene"] = {
128446,
},
["Deathknell - Monk Intro Trigger"] = {
128447,
},
["Gurthan's Watchdog"] = {
128449,
},
["Gurthan's Watch Ping"] = {
128452,
},
["Beaver Slap"] = {
128459,
},
["Sugar Rush"] = {
128465,
234243,
306795,
306797,
},
["Spitting Seeds"] = {
128466,
128484,
},
["Spit Seed"] = {
128467,
},
["Double Thrust"] = {
128510,
},
["Spiked Bone"] = {
128511,
329365,
},
["Firewall"] = {
128518,
128540,
128541,
128542,
128543,
132662,
132663,
132664,
132665,
132666,
},
["Mothallus' Spinneret"] = {
128524,
},
["Northern Winds"] = {
128527,
128528,
128532,
131742,
},
["Flamelager Keg Despawn"] = {
128530,
},
["Socks Absorb"] = {
128534,
},
["Socks Jump Charge"] = {
128535,
128536,
},
["Cosmetic - Drink Undead Plague Brew"] = {
128537,
},
["Jade Raccoon Despawn Self"] = {
128539,
},
["Achievement Credit"] = {
128545,
163440,
173444,
173445,
173446,
173447,
173451,
176251,
176331,
186386,
208120,
219241,
220169,
220171,
232699,
232700,
261953,
261968,
296413,
298285,
314181,
328803,
392319,
392729,
1223307,
1313428,
1313432,
},
["Summon Kor'ik and Players"] = {
128546,
},
["Garalon Cosmetic Intro Done"] = {
128547,
},
["Instakill Panda Defender 1"] = {
128548,
},
["Garalon Cosmetic Intro Done 2"] = {
128549,
},
["Forceful Throw"] = {
128550,
},
["Summon Adjunct"] = {
128552,
},
["Ambush Event Trigger"] = {
128553,
},
["Mantid Manipulation"] = {
128554,
},
["Massive Crush"] = {
128555,
183001,
346813,
472896,
},
["Extending Our Coverage - Abandon"] = {
128556,
},
["Summon Wingblade 1"] = {
128557,
},
["Summon Wingblade 2"] = {
128558,
},
["Trigger Shek'zeer Wingblades"] = {
128559,
},
["Ambush Clean-Up Despawn"] = {
128561,
},
["Cosmetic - Loot Sparkles (5.00)"] = {
128571,
},
["Gurthan's Watch Aggro"] = {
128572,
},
["Ten Foot Pole"] = {
128575,
},
["Fight Aura"] = {
128577,
},
["Remove Fight Aura Stack"] = {
128578,
},
["Seed of Fear"] = {
128579,
},
["Tiger Thwap!"] = {
128580,
},
["Trigger Kor'ik Despawn"] = {
128581,
},
["Summon Tiger Temple Monk"] = {
128585,
},
["Aysa Congrats Trigger Aura"] = {
128588,
},
["Aysa Congrats Timer"] = {
128589,
},
["Equip the Ten Foot Pole"] = {
128590,
},
["Call Challenger"] = {
128592,
},
["Gurthan's Watch Emote"] = {
128593,
},
["Combat Conditioning"] = {
128595,
},
["Weak Points Cosmetic"] = {
128596,
128599,
128600,
128601,
},
["Aysa Cave of Scrolls Comp Timer Aura"] = {
128598,
},
["Virmen Jump"] = {
128602,
128604,
128605,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Cancel Unit Frame"] = {
128618,
},
["The Savior of Stoneplow: Head Break"] = {
128619,
},
["Violent Reaction"] = {
246724,
403694,
},
["Virmen Roar"] = {
128621,
},
["Harvest Amber"] = {
128623,
},
["Rune of the Sun"] = {
128624,
},
["Rune of the Earth"] = {
128625,
},
["The Savior of Stoneplow: Eat Player"] = {
128626,
},
["The Savior of Stoneplow: Eye Injury State"] = {
128627,
},
["The Savior of Stoneplow: Head Break State"] = {
128628,
},
["Burrow Away"] = {
128629,
128633,
},
["Summon Swarmling"] = {
128636,
128637,
},
["Sealed Plate Transform"] = {
128638,
},
["Has Turnip"] = {
128639,
},
["Tribute of the Sun"] = {
128642,
},
["Tribute of the Earth"] = {
128645,
},
["Defending Cart Aura"] = {
128646,
},
["Corrupt Hatchling"] = {
128647,
},
["Summon Mantid Swarm: Linear"] = {
128649,
},
["Three for Three Complete"] = {
128650,
},
["Taxi to Briny Muck"] = {
128655,
},
["Spider's Web[DNT]"] = {
128659,
},
["Self On Fire"] = {
128667,
},
["Taxi to Lake of Stars"] = {
128671,
},
["Sha Beam"] = {
128676,
},
["[DNT] Mantid Spear"] = {
128677,
},
["Weapon Equip Timed Instruction Aura"] = {
128680,
},
["Looted Supplies"] = {
128699,
},
["Summon Mantid Swarm: Small"] = {
128707,
},
["Abandon The Poisoned Mind"] = {
128710,
},
["Abandon Dark Skies"] = {
128711,
},
["Amber Despawn"] = {
128713,
},
["Gusting Vortex"] = {
393823,
},
["Captor Nuke"] = {
128724,
},
["Throw Panda From Tower"] = {
128726,
128728,
},
["Quest - Kun-Lai Summit - Summon Doshu"] = {
128729,
},
["Quest - Kun-Lai Summit - Summon Li Hai"] = {
128730,
},
["Quest - Kun-Lai Summit - Summon Elder Chi"] = {
128731,
},
["Quest - Kun-Lai Summit - Summon Shu"] = {
128732,
},
["Quest - Kun-Lai Summit - Summon Elder Hou"] = {
128733,
},
["Quest - Kun-Lai Summit - Summon Koa"] = {
128734,
},
["Quest - Kun-Lai Summit - Summon Liu Ze"] = {
128735,
},
["Quest - Kun-Lai Summit - Summon Lorewalker Cho"] = {
128736,
},
["Hisek Quest Giver Record - ON"] = {
128737,
},
["Balance Pole Landing Impact"] = {
128738,
},
["Stand Ready"] = {
128741,
267930,
1262603,
},
["Replace the Fire Lotus Incense"] = {
128743,
},
["Commander Stand Ready"] = {
128744,
},
["Wrath of the Empress Periodic Impact"] = {
128745,
},
["Sha of Doubt Scene"] = {
128746,
},
["Paint it Red!"] = {
128751,
128753,
},
["The Klaxxi Council: Completion Event"] = {
128752,
},
["The Klaxxi Council: Trigger Set 02"] = {
128754,
},
["The Klaxxi Council: Trigger Set 03"] = {
128755,
},
["The Klaxxi Council: Trigger Kil'ruk 02"] = {
128756,
},
["The Klaxxi Council: Trigger Kil'ruk 03"] = {
128757,
},
["The Klaxxi Council: Trigger Vor 01"] = {
128758,
},
["The Klaxxi Council: Trigger Vor 02"] = {
128759,
},
["The Klaxxi Council: Trigger Vor 03"] = {
128760,
},
["Generic Ping"] = {
128761,
209849,
},
["Stoneplow Finale Scene"] = {
128763,
},
["Stoneplow Finale Scene: Leave Cinematic"] = {
128764,
},
["In Her Clutch: Malik Visual State"] = {
128765,
},
["In Her Clutch: Summon Malik"] = {
128767,
},
["Give Manipulator's Talisman"] = {
128769,
128770,
},
["In Her Clutch: Despawn Malik"] = {
128771,
},
["In Her Clutch: Abandon Cleanup"] = {
128772,
},
["Tiger Temple Crowd"] = {
128773,
},
["Status Checker"] = {
128775,
128776,
},
["Spawn Generator A (1)"] = {
128777,
},
["Spawn of Anger"] = {
128778,
},
["Sha Channel"] = {
128779,
},
["Teleport to Bonfire"] = {
128780,
},
["Spawn Generator A (0)"] = {
128781,
},
["Sha Imapct  State"] = {
128782,
},
["In Her Clutch: AICast Waken Malik"] = {
128786,
},
["Intro Visual"] = {
128788,
},
["Mogu Caster Thrown Anim Replacement Set"] = {
128789,
},
["Out of Bounds -> Valley of the Four Winds (Horde)"] = {
128792,
},
["Foxicopter"] = {
128793,
},
["Out of Bounds -> Valley of the Four Winds (Alliance)"] = {
128794,
},
["Trigger Aysa Wind Chamber Rear, Summon"] = {
128801,
},
["Level to 86"] = {
128802,
},
["In Her Clutch: Dread Quickening Visual"] = {
128804,
},
["Rat Selection Aura"] = {
128805,
},
["Mogu Patrol Cosmetic"] = {
128807,
},
["Forcecast Summon Master Shang Xi, Dragon Fight Completion"] = {
128808,
},
["Wounded Pride"] = {
128809,
},
["Berserking Charge"] = {
128810,
},
["The Most Interesting Questgiver In The World"] = {
128811,
},
["Sha Rift Beam"] = {
128812,
},
["AICast Summon Hot Air Balloon"] = {
128815,
},
["Carrying Dread Amber"] = {
128817,
},
["Healing Spheres"] = {
128822,
128825,
128826,
128828,
},
["Teleport to Temple of the Jade Serpent"] = {
128832,
128833,
},
["Strafing Run Visual 2"] = {
128840,
},
["Strafing Run Visual Periodic 1"] = {
128841,
},
["Clash"] = {
128843,
128844,
128845,
128846,
143027,
143028,
143030,
324312,
324382,
324383,
324384,
324385,
328975,
330909,
355919,
361143,
},
["Forcecast Summon Walking Stick, Blossoming"] = {
128850,
},
["Master Shang Spirit Transform"] = {
128851,
},
["Summon Table Adornment"] = {
128856,
},
["Qi'tar Sick Slime"] = {
128858,
},
["Pool of Life Progress Bar"] = {
128864,
},
["Call of Death"] = {
128865,
},
["Qi'tar Sha Corruption"] = {
128866,
},
["Light the Drum"] = {
128873,
},
["A Cry From Darkness: Trigger Qi'tar"] = {
128875,
},
["Ancient Awakening"] = {
128884,
128891,
128900,
128901,
315195,
315202,
},
["Quilen Freeze Sit Anim Kit"] = {
128886,
136704,
},
["Trigger Kovok Summon Visual"] = {
128892,
},
["Razzling"] = {
128893,
},
["Defeated Sha"] = {
128894,
},
["Kovok Summon Visual - Force Cast"] = {
128895,
},
["Aura Multi-Canceller"] = {
128898,
},
["Roast Mutton"] = {
128899,
},
["Mutton Counter"] = {
128902,
},
["Sha-Corrupted"] = {
128906,
144941,
144942,
},
["Sha Hands Cosmetic"] = {
128909,
},
["Sha-Empowered Mantid Swarmborn"] = {
128915,
},
["Summon Restless Leng"] = {
128920,
},
["Pool of Life Credit"] = {
128921,
},
["Portrait of Madam Goya"] = {
128922,
128927,
},
["Activate Quilen Urn Guards"] = {
128923,
},
["Lightning Trap (Create Area Trigger)"] = {
128929,
},
["Ironskin Brew Charge"] = {
128939,
},
["Brewmaster Bo Razzled"] = {
128941,
},
["Cyclonic Inspiration"] = {
128943,
131526,
},
["Test Area Fill Spell (For Terrie)"] = {
128945,
},
["Summon Egbert"] = {
128946,
},
["Celestial Lights"] = {
128948,
165320,
},
["Flame Bearer"] = {
128949,
},
["East Temple Arrival Scene"] = {
128950,
},
["Tormentor's Slash"] = {
128954,
},
["Bloody Explosion Base"] = {
128956,
},
["In a Trail of Smoke"] = {
128959,
},
["Rune of Suffering"] = {
128964,
},
["Ground and Pound"] = {
128963,
128965,
128966,
136901,
},
["Brazier Lit"] = {
128968,
},
["Shado-Pan Tiger"] = {
128971,
},
["[DNT] Green Mist"] = {
128974,
},
["Boss Whisper to Tap List"] = {
128975,
},
["East Temple Arrival: Teleport Delay"] = {
128977,
},
["Sha Spirit"] = {
128980,
},
["[DNT] Fireflies"] = {
128981,
},
["Klaxxi'vess Swarm"] = {
128983,
},
["Blessing of the Celestials"] = {
128984,
128985,
128986,
128987,
},
["Mantid Explosion: Head"] = {
128992,
},
["Mantid Explosion: Leg"] = {
128993,
},
["Mantid Explosion: Pincer"] = {
128994,
},
["Mantid Explosion"] = {
128995,
},
["Reave: Cosmetic Attacks"] = {
129004,
},
["Angel of Death: Heartbeat Ping"] = {
129006,
},
["Sonic Tower Fire"] = {
129008,
},
["Hopping Ghost"] = {
129010,
},
["Virmen Hat"] = {
129015,
},
["Leap of Victory"] = {
129017,
},
["Jade Serpent Scene"] = {
129021,
},
["Ancient Rune of Striking"] = {
129031,
129942,
},
["Has Watermelon"] = {
129026,
},
["Tense Rake"] = {
129030,
167062,
},
["Rake Shake"] = {
129034,
129036,
},
["Summon Tasty Keg"] = {
129047,
},
["Tasty Brew"] = {
129048,
},
["Rescue Serpent"] = {
129049,
},
["Free Webbed Creature ON QUEST"] = {
129063,
},
["Free Webbed Creature NOT ON QUEST"] = {
129065,
},
["Cosmetic Sha Bolt"] = {
129067,
},
["Sha Cosmetic Casting"] = {
129072,
},
["Shuriken Death"] = {
129074,
},
["Arcane Drill"] = {
129079,
412462,
412465,
},
["Beak Stab"] = {
129081,
129083,
},
["The Emperor's Shield"] = {
129085,
},
["Amber Channel"] = {
129086,
},
["Choose a Shado-Pan Companion"] = {
129087,
},
["Taoshi Boss Summon Backup"] = {
129093,
},
["Locust Legs"] = {
129099,
},
["Sha Crystal Missile"] = {
129102,
},
["Locust Leap"] = {
129107,
129108,
},
["Bash Skull"] = {
129111,
},
["[DNT] Blackout Kick Selector"] = {
129114,
},
["Eat Sheep"] = {
129117,
},
["Falling Sheep"] = {
129118,
129123,
},
["Vertex Color Dark Red"] = {
129128,
},
["Sheep Splat"] = {
129129,
},
["Trigger Lao-Chin Holdout Starting Line"] = {
129133,
},
["Fan of Feathers"] = {
129135,
129137,
},
["Trigger Lao-Chin Holdout Finished Line Timer"] = {
129136,
},
["Sha Visual"] = {
129142,
},
["Caw!"] = {
129145,
129146,
},
["Collateral Damage Aura"] = {
129151,
},
["Collateral Damage Credit"] = {
129152,
},
["Flying Boss Health Check"] = {
129158,
},
["Blackguard Protection"] = {
129159,
},
["Whitefeather's Blessing"] = {
129163,
},
["Dusky Pool"] = {
129165,
},
["Sha Energy Low Visual PH"] = {
129185,
},
["Klaxxi Mind Meld Sonic Missile"] = {
129217,
},
["Klaxxi Mind Meld Sonic Missile 02"] = {
129228,
},
["Klaxxi Mind Meld Sonic Missile 03"] = {
129230,
},
["Sweet as Honey: Force Reaction"] = {
129237,
},
["Scorched Earth Random Forcecast"] = {
129245,
},
["Scorched Earth Periodic Aura"] = {
129246,
129248,
},
["Scorched Earth Exclusion Aura"] = {
129247,
},
["Keg of Volatile Ale"] = {
129255,
129256,
},
["Poison Drenched Blades"] = {
129258,
},
["Cosmetic - Amber Bug Zap"] = {
129263,
130192,
},
["State Visual: Mogu Statue 01 Broken Base"] = {
129271,
},
["Jojo Headbash, Reeds Cast"] = {
129272,
},
["Mogu Statue Break: Head Missile"] = {
129273,
},
["Dest Dust Explosion"] = {
129274,
},
["Mogu Statue Break: Shoulder Missile"] = {
129275,
},
["Mogu Statue Break: Arm Missile"] = {
129276,
},
["AICast: Kick Vacant Destroyer"] = {
129278,
},
["Pet Jump Charge"] = {
129279,
},
["Jump Through Hoop"] = {
129280,
129313,
},
["Pet Charge"] = {
129281,
},
["Getting around with the Shado-Pan"] = {
129288,
},
["See Wrathion in Tavern"] = {
129289,
},
["Jojo Headbash, Planks Cast"] = {
129293,
},
["Jojo Headbash, Blocks Cast"] = {
129294,
},
["Mogu Statue Break: Weapon Missile"] = {
129295,
},
["Jojo Headbash, Pillar Cast"] = {
129297,
},
["Kill Credit: Blackguard Stalwart"] = {
129299,
},
["Kill Credit: Omnia Mage"] = {
129300,
},
["Kill Credit: Omnia Mage (frost)"] = {
129301,
},
["Kill Credit: Wu Kao Hawkmaster"] = {
129302,
},
["Kill Credit: Blackguard Battlemaster"] = {
129303,
},
["Jojo Knocked Out State"] = {
129304,
},
["Kill Credit: Omnia Priest"] = {
129305,
},
["Kill Credit: Wu Kao Rogue"] = {
129306,
},
["Thousand Nibbles"] = {
129307,
},
["Kill Credit: Blackguard Brewmaster"] = {
129308,
},
["Kill Credit: Wu Kao Assassin"] = {
129309,
},
["Summon Cloud Ring"] = {
129314,
},
["Orc Carrying Bamboo"] = {
129315,
},
["Heart of Gold"] = {
129324,
},
["Soul Jar Conjure"] = {
129327,
},
["Spiritbind Missile"] = {
129328,
},
["Lightning Visual"] = {
129329,
152476,
},
["Kypari Resonance"] = {
129331,
},
["Delora Yell Exclusion 1"] = {
129332,
},
["Delora Yell Exclusion 2"] = {
129333,
},
["Delora Yell Exclusion 3"] = {
129334,
},
["Delora Yell Exclusion 4"] = {
129335,
},
["AICast Rescue Injured Sailor Based on Gender"] = {
129341,
},
["On a Cloud"] = {
129342,
129600,
},
["Yak Attack Credit"] = {
129344,
},
["Honey"] = {
129349,
},
["[DNT] Kick Players into Play"] = {
129353,
},
["Overcome by Anger"] = {
129356,
},
["Fire in the Yaung-Hole!"] = {
129358,
},
["Fire in the Yaung-Hole! Aura"] = {
129360,
},
["Yaungol Boss Scene"] = {
129361,
},
["Summon Seething Sha Trigger"] = {
129364,
},
["Summon Seething Sha"] = {
129365,
129366,
},
["Lei's Hope"] = {
129368,
},
["Fuse Sound"] = {
129370,
},
["Burning Cannon"] = {
129380,
},
["Kite Creature"] = {
129387,
},
["Klaxxi Head Explode Event"] = {
129388,
},
["Throw Saurok"] = {
129389,
},
["An Urgent Plea: Pick Up Staff"] = {
129390,
},
["Vortex Cleanup"] = {
129391,
},
["Stormcaller Channel"] = {
129393,
},
["Kai Conversation"] = {
129395,
},
["Stormcaller Skybox"] = {
129397,
},
["Klaxxi Head Explode Event Setup"] = {
129398,
},
["Forcecast Klaxxi'va Ik Head Explode"] = {
129400,
},
["Stormcaller Small Lightning Effect"] = {
129401,
},
["Stormcaller Destroyed Aura"] = {
129402,
},
["Stormcaller 1 Credit"] = {
129403,
},
["Stormcaller 2 Credit"] = {
129404,
},
["Stormcaller 3 Credit"] = {
129405,
},
["Stormcaller 4 Credit"] = {
129406,
},
["Stormcaller Destroyed Burst Visual"] = {
129407,
},
["To Bridge Earth and Sky: Abandon Cleanup"] = {
129416,
},
["Dread Resonance"] = {
129419,
},
["Dread Mind Meld Sonic Missile"] = {
129422,
},
["Rage of Elders"] = {
129427,
},
["Seeker's Body Shrine Trigger"] = {
129446,
},
["Pei-Back: Trigger PZ Warn"] = {
129447,
},
["Seeker's Breath Shrine Trigger"] = {
129448,
},
["Lightning Torture"] = {
129450,
129451,
280601,
},
["Seeker's Heart Shrine Trigger"] = {
129452,
},
["Reset Faction Change"] = {
129454,
130099,
},
["Massive Smash"] = {
129457,
267412,
355806,
1230087,
1230089,
1230091,
1242096,
1242822,
1249206,
},
["Mogu Jump Cloud"] = {
129458,
},
["Saurok Net"] = {
129459,
},
["Catch Crab"] = {
129461,
},
["Crane Kick"] = {
129463,
},
["Forest Song"] = {
129464,
},
["Celestial Gate Scene"] = {
129465,
},
["Paddle Raft"] = {
129466,
},
["Kunchong Crush"] = {
129477,
129478,
},
["Rafting Wake (Small)"] = {
129479,
},
["See Tong in Tavern"] = {
129483,
},
["Trigger Cho Instructions"] = {
129484,
},
["Trigger Cho Instructions/Phase Update"] = {
129489,
},
["Tomb of Conquerors - Discovery Credit"] = {
129490,
},
["Cosmetic - Drink Pandaren Mug"] = {
129491,
},
["Prey Pounce"] = {
129496,
},
["Pounced"] = {
129497,
354349,
},
["Fearsome Howl"] = {
129502,
176603,
},
["What Lurks Beneath"] = {
129504,
129510,
},
["Zouchin Invasion"] = {
129506,
},
["Trigger Cho Despawn"] = {
129511,
},
["Player Farm - Plot 8 Guardian Aura"] = {
129514,
},
["Player Farm - Plot 9 Guardian Aura"] = {
129516,
},
["Player Farm - Plot 10 Guardian Aura"] = {
129517,
},
["Player Farm - Plot 11 Guardian Aura"] = {
129518,
},
["Player Farm - Plot 12 Guardian Aura"] = {
129519,
},
["Player Farm - Plot 13 Guardian Aura"] = {
129520,
},
["Player Farm - Plot 14 Guardian Aura"] = {
129521,
},
["Player Farm - Plot 15 Guardian Aura"] = {
129522,
},
["Player Farm - Plot 16 Guardian Aura"] = {
129523,
},
["VO Idle"] = {
129535,
},
["Snap!"] = {
129537,
},
["Gyrocopter Landing FX"] = {
129538,
},
["VO Idle ALLIANCE"] = {
129540,
},
["Player Farm - Summon Plot 8"] = {
129543,
},
["Player Farm - Summon Plot 9"] = {
129544,
},
["Player Farm - Summon Plot 10"] = {
129545,
},
["Player Farm - Summon Plot 11"] = {
129546,
},
["Player Farm - Summon Plot 12"] = {
129547,
},
["Player Farm - Summon Plot 13"] = {
129548,
},
["Player Farm - Summon Plot 14"] = {
129549,
},
["Player Farm - Summon Plot 15"] = {
129550,
},
["Player Farm - Summon Plot 16"] = {
129551,
},
["Portal to Kun-Lai"] = {
129557,
},
["Sha Hands"] = {
129558,
},
["Player Farm - Plots 13-16"] = {
129559,
},
["Taxi Spline - Zouchin -> Isle of Reckoning"] = {
129561,
},
["Cosmetic - Earth Channel (World Effect Only)"] = {
129563,
},
["Fiery Strike"] = {
129564,
},
["Taxi Spline - Isle of Reckoning -> Zouchin"] = {
129565,
},
["Has Head"] = {
129573,
},
["Summon Golden Lotus Defender"] = {
129574,
139730,
},
["Summon Lao Softfoot"] = {
129576,
},
["Sha Channeling"] = {
129580,
129581,
134841,
},
["Ox Cart Cargo 1"] = {
129582,
},
["Ox Cart Lotuses 2"] = {
129583,
},
["Level Up!"] = {
129584,
},
["Cart Cargo Vehicle Record"] = {
129585,
},
["Fireworks Launcher"] = {
129587,
},
["[DNT] Jump to Center"] = {
129588,
},
["Force Target to Summon Taran Zhu"] = {
129599,
},
["Bound with Wood: Withered Husk Interaction Spell"] = {
129604,
},
["Terrifying Blow"] = {
129606,
},
["Dreadspore Bulb Trigger Effect"] = {
129607,
},
["Zasha's Stew - Calm"] = {
129610,
},
["Shao-Tien Bombardment"] = {
129613,
},
["Fish Snack"] = {
129617,
},
["Zasha's Stew - Splash"] = {
129625,
},
["Race Flag 1"] = {
129627,
},
["Has Water Buckets"] = {
129629,
130837,
136008,
},
["Mini Mana Bomb"] = {
129739,
},
["Mighty Chop"] = {
129636,
129859,
},
["Strike from the Heavens"] = {
129638,
129639,
129869,
},
["Race Flag 2"] = {
129640,
},
["Race Flag 3"] = {
129641,
},
["Race Flag 4"] = {
129642,
},
["Race Flag 5"] = {
129644,
},
["Race Flag 6"] = {
129645,
},
["Race Flag 7"] = {
129646,
},
["Race Flag 8"] = {
129647,
},
["Race Flag 9"] = {
129648,
},
["Race Flag 10"] = {
129649,
},
["Carrying Lumber"] = {
129651,
272105,
1232536,
},
["Player Farm - Summon Alluring Enigma Seed"] = {
129660,
},
["Carry Fish"] = {
129661,
204006,
274513,
385849,
438942,
},
["Player Farm - Summon Growing Enigma Seed"] = {
129662,
},
["Player Farm - Summon Infested Enigma Seed"] = {
129663,
},
["Player Farm - Summon Parched Enigma Seed"] = {
129664,
},
["Player Farm - Summon Runty Enigma Seed"] = {
129665,
},
["Player Farm - Summon Smothered Enigma Seed"] = {
129666,
},
["Player Farm - Summon Tangled Enigma Seed"] = {
129667,
},
["Player Farm - Summon Wiggling Enigma Seed"] = {
129668,
},
["Feather Fling"] = {
129669,
},
["Player Farm - Summon Wild Enigma Seed"] = {
129670,
},
["Lorewalker Achievement Reward"] = {
129671,
},
["Harvest Golden Lotus"] = {
129673,
},
["Harvest Fool's Cap"] = {
129674,
},
["Harvest Snow Lily"] = {
129675,
},
["Harvest Silkweed"] = {
129676,
},
["Pandaren Firework Cosmetic 1 Main"] = {
129677,
},
["Enchanted Essence"] = {
129678,
129688,
},
["Pandaren Firework Cosmetic 1"] = {
129679,
},
["Pandaren Firework Cosmetic 2"] = {
129680,
},
["Pandaren Firework Cosmetic 3"] = {
129681,
},
["Pandaren Firework Cosmetic 4"] = {
129682,
},
["Pandaren Firework Cosmetic 5"] = {
129683,
},
["Pandaren Firework Cosmetic 6"] = {
129684,
},
["Pandaren Firework Cosmetic 7"] = {
129685,
},
["Pandaren Firework Cosmetic 8"] = {
129686,
},
["Harvest Green Tea Leaf"] = {
129687,
},
["Player Farm - Summon Golden Lotus"] = {
129689,
},
["Player Farm - Summon Fool's Cap"] = {
129690,
},
["Player Farm - Summon Green Tea Leaf"] = {
129691,
},
["Player Farm - Summon Silkweed"] = {
129692,
},
["Player Farm - Summon Snow Lily"] = {
129693,
},
["Summon Firework Launcher"] = {
131984,
},
["Pandaren Firework Cosmetic 2 Main"] = {
129702,
},
["Pandaren Firework Cosmetic 3 Main"] = {
129703,
},
["Pandaren Firework Cosmetic Main"] = {
129704,
131982,
},
["Harvest Rain Poppy"] = {
129705,
},
["Player Farm - Summon Rain Poppy"] = {
129706,
},
["Pandaren Firework Cosmetic 4 Main"] = {
129707,
},
["Pandaren Firework Cosmetic 5 Main"] = {
129708,
},
["Pandaren Firework Cosmetic 6 Main"] = {
129709,
},
["Pandaren Firework Cosmetic 7 Main"] = {
129710,
},
["Kite Beam"] = {
129725,
194685,
194803,
},
["Lingering Flames"] = {
244477,
244505,
245184,
356472,
356845,
},
["Corrupted Tower Visual"] = {
129728,
},
["Golden Fleece Effect"] = {
129743,
},
["Golden Fleece Effect 2"] = {
129750,
},
["Golden Fleece Effect 3"] = {
129751,
},
["Golden Fleece Effect 4"] = {
129752,
},
["Transform: Male Strongarm Private"] = {
129753,
},
["Blade Guard"] = {
129754,
},
["Stonebound"] = {
129755,
236514,
},
["Ryan's Test Spell"] = {
217827,
},
["Harvest Snakeroot"] = {
129757,
},
["Ryan's Test Spell 2"] = {
129759,
232394,
},
["Player Farm - Summon Alluring Snakeroot"] = {
129760,
},
["Player Farm - Summon Growing Snakeroot"] = {
129761,
},
["Player Farm - Summon Infested Snakeroot"] = {
129762,
},
["Player Farm - Summon Parched Snakeroot"] = {
129763,
},
["Player Farm - Summon Snakeroot"] = {
129764,
},
["Player Farm - Summon Runty Snakeroot"] = {
129765,
},
["Player Farm - Summon Smothered Snakeroot"] = {
129766,
},
["Player Farm - Summon Tangled Snakeroot"] = {
129767,
},
["Player Farm - Summon Wiggling Snakeroot"] = {
129768,
},
["Player Farm - Summon Wild Snakeroot"] = {
129769,
},
["Pandaren Kid Carrying Sack"] = {
129770,
},
["Race Against the Clock"] = {
129772,
},
["Troll Scene - Resurrecting Thunder God - Clean-up"] = {
129774,
},
["Honey Pool"] = {
129775,
129776,
130134,
130135,
},
["Yaungol Boss Scene Cleanup"] = {
129778,
},
["Yaungol Boss Scene Fade Back"] = {
129779,
},
["Inspire Crane Temple Defender"] = {
129783,
129786,
129791,
},
["Statue Ritual Channel, Front Right"] = {
129784,
},
["Statue Ritual Channel, Back Right"] = {
129788,
},
["Statue Ritual Channel, Back Left"] = {
129789,
},
["Statue Ritual Channel, Front Left"] = {
129790,
},
["Statue Ritual Charging Aura"] = {
129792,
},
["Harvest Magebulb"] = {
129796,
},
["Player Farm - Summon Alluring Magebulb"] = {
129797,
},
["Player Farm - Summon Growing Magebulb"] = {
129798,
},
["Player Farm - Summon Infested Magebulb"] = {
129799,
},
["Player Farm - Summon Parched Magebulb"] = {
129800,
},
["Player Farm - Summon Runty Magebulb"] = {
129801,
},
["Player Farm - Summon Smothered Magebulb"] = {
129802,
},
["Player Farm - Summon Magebulb"] = {
129804,
},
["Player Farm - Summon Tangled Magebulb"] = {
129805,
},
["Player Farm - Summon Wiggling Magebulb"] = {
129806,
},
["Player Farm - Summon Wild Magebulb"] = {
129807,
},
["Giant Statue Suicide"] = {
129808,
},
["Alpha Visual for Players in Spirit Realm"] = {
129810,
},
["Spirit Void"] = {
129811,
},
["Hunger"] = {
143358,
213320,
302302,
438490,
439069,
439070,
439333,
},
["Captive Pandaren Spirit Visual State"] = {
129813,
},
["Harvest Windshear Cactus"] = {
129814,
},
["Player Farm - Summon Alluring Windshear Cactus"] = {
129818,
},
["Player Farm - Summon Growing Windshear Cactus"] = {
129819,
},
["Player Farm - Summon Infested Windshear Cactus"] = {
129820,
},
["Player Farm - Summon Parched Windshear Cactus"] = {
129821,
},
["Player Farm - Summon Runty Windshear Cactus"] = {
129822,
},
["Player Farm - Summon Smothered Windshear Cactus"] = {
129823,
},
["Player Farm - Summon Windshear Cactus"] = {
129824,
},
["Player Farm - Summon Tangled Windshear Cactus"] = {
129825,
},
["Player Farm - Summon Wiggling Windshear Cactus"] = {
129826,
},
["Player Farm - Summon Wild Windshear Cactus"] = {
129827,
},
["Stun and Invis Player"] = {
129829,
},
["Scene Complete"] = {
129838,
154695,
},
["Pull Close"] = {
129839,
129840,
129841,
},
["Harvest Raptorleaf"] = {
129843,
},
["Player Farm - Summon Alluring Raptorleaf"] = {
129845,
},
["Player Farm - Summon Growing Raptorleaf"] = {
129846,
},
["Player Farm - Summon Infested Raptorleaf"] = {
129848,
},
["Player Farm - Summon Parched Raptorleaf"] = {
129849,
},
["Player Farm - Summon Runty Raptorleaf"] = {
129850,
},
["Player Farm - Summon Smothered Raptorleaf"] = {
129852,
},
["Player Farm - Summon Raptorleaf"] = {
129853,
},
["Player Farm - Summon Tangled Raptorleaf"] = {
129854,
},
["Player Farm - Summon Wiggling Raptorleaf"] = {
129855,
},
["Player Farm - Summon Wild Raptorleaf"] = {
129856,
},
["Force Burst"] = {
129858,
},
["Break Board"] = {
129865,
129871,
},
["Broken"] = {
129866,
129913,
338452,
357990,
},
["Test Beam"] = {
129870,
134893,
},
["Break Board: Wood"] = {
129872,
},
["Brewrific"] = {
129874,
},
["Summon Big Bao"] = {
129875,
},
["Summon Ningna"] = {
129876,
},
["Summon Qua-Ro"] = {
129878,
},
["Summon Suchi"] = {
129879,
},
["Summon Ace"] = {
129880,
},
["Summon Kovok -> Vehicle"] = {
129882,
},
["Oona Boona"] = {
129884,
},
["Harvest Songbell"] = {
129887,
},
["Captive Spirit Rescued Light Beam (CSA)"] = {
129890,
},
["Player Farm - Summon Alluring Songbell"] = {
129900,
},
["Player Farm - Summon Growing Songbell"] = {
129902,
},
["Player Farm - Summon Infested Songbell"] = {
129903,
},
["Player Farm - Summon Songbell"] = {
129904,
},
["Player Farm - Summon Parched Songbell"] = {
129905,
},
["Player Farm - Summon Runty Songbell"] = {
129906,
},
["Player Farm - Summon Smothered Songbell"] = {
129907,
},
["Player Farm - Summon Tangled Songbell"] = {
129908,
},
["Player Farm - Summon Wiggling Songbell"] = {
129910,
},
["Player Farm - Summon Wild Songbell"] = {
129911,
},
["Break Board: Stone"] = {
129912,
},
["Create Mogu Rune Red Area Trigger"] = {
129920,
},
["Torrent of Despair"] = {
129921,
},
["Sha Transform FX Base"] = {
129925,
130458,
133945,
135634,
},
["Starting Camera"] = {
129931,
},
["Sha Transform FX Right Arm"] = {
129933,
130459,
135490,
},
["Sha Transform FX Left Arm"] = {
129941,
130460,
},
["Sha Transform"] = {
129943,
130461,
135633,
135635,
135636,
135637,
135639,
},
["Rune Trap"] = {
129945,
287412,
},
["Quid Kill Credit"] = {
129949,
},
["Aetha Kill Credit"] = {
129950,
},
["Followthrough"] = {
129953,
141156,
},
["Explosion of Denial"] = {
129957,
129965,
},
["Summon Rat"] = {
129961,
270146,
412374,
412375,
412376,
},
["Sha Transform FX Bubbles"] = {
129967,
130462,
133977,
},
["Emote - '3'"] = {
129968,
},
["Emote - '2'"] = {
129969,
},
["Emote - '1'"] = {
129970,
},
["Thunder King Resurrection 2"] = {
129971,
},
["Ocean Teleport"] = {
129972,
130005,
130006,
130007,
130009,
},
["Dynasty of Steel"] = {
129980,
},
["Harvest Witchberries"] = {
129983,
},
["Harvest Plump Witchberries"] = {
129984,
},
["Ocean Blackout Aura"] = {
129986,
},
["Bladewind"] = {
129987,
139125,
139136,
},
["Threat of Thassarian Cooldown"] = {
129989,
132709,
},
["Might of the Frozen Wastes Cooldown"] = {
129990,
},
["Player Farm - Summon Wild Witchberries"] = {
129991,
},
["Player Farm - Summon Wiggling Witchberries"] = {
129992,
},
["Player Farm - Summon Alluring Witchberries"] = {
129993,
},
["Player Farm - Summon Bursting Witchberries"] = {
129994,
},
["Player Farm - Summon Growing Witchberries"] = {
129995,
},
["Player Farm - Summon Infested Witchberries"] = {
129996,
},
["Player Farm - Summon Parched Witchberries"] = {
129997,
},
["Ocean Teleport NPC Phase"] = {
129998,
},
["Player Farm - Summon Plump Witchberries"] = {
129999,
},
["Player Farm - Summon Ripe Witchberries"] = {
130000,
},
["Player Farm - Summon Runty Witchberries"] = {
130001,
},
["Ocean Teleport NPC Ping"] = {
130002,
},
["Player Farm - Summon Smothered Witchberries"] = {
130003,
},
["Player Farm - Summon Tangled Witchberries"] = {
130004,
},
["Every Day I'm Pand-A-Ren Tracking Aura"] = {
130010,
},
["Harm Spheres"] = {
130014,
130015,
130016,
130017,
130018,
130019,
130020,
},
["Harm Sphere"] = {
130021,
},
["Project Force"] = {
130024,
},
["Harvest Jade Squash"] = {
130025,
},
["Harvest Plump Jade Squash"] = {
130026,
},
["Combo Punch"] = {
130027,
},
["Player Farm - Summon Alluring Jade Squash"] = {
130028,
},
["Player Farm - Summon Bursting Jade Squash"] = {
130029,
},
["Player Farm - Summon Growing Jade Squash"] = {
130030,
},
["Player Farm - Summon Infested Jade Squash"] = {
130031,
},
["Player Farm - Summon Parched Jade Squash"] = {
130032,
},
["Player Farm - Summon Plump Jade Squash"] = {
130033,
},
["Player Farm - Summon Ripe Jade Squash"] = {
130034,
},
["Player Farm - Summon Runty Jade Squash"] = {
130035,
},
["Player Farm - Summon Smothered Jade Squash"] = {
130036,
},
["Player Farm - Summon Tangled Jade Squash"] = {
130037,
},
["Player Farm - Summon Wiggling Jade Squash"] = {
130038,
},
["Player Farm - Summon Wild Jade Squash"] = {
130039,
},
["Combo Kick"] = {
130040,
},
["Yak Wash"] = {
130041,
},
["Harvest Striped Melon"] = {
130042,
},
["Harvest Plump Striped Melon"] = {
130043,
},
["Player Farm - Summon Alluring Striped Melon"] = {
130045,
},
["Player Farm - Summon Bursting Striped Melon"] = {
130046,
},
["Player Farm - Summon Growing Striped Melon"] = {
130047,
},
["Player Farm - Summon Infested Striped Melon"] = {
130048,
},
["Player Farm - Summon Parched Striped Melon"] = {
130049,
},
["Player Farm - Summon Plump Striped Melon"] = {
130050,
},
["Player Farm - Summon Ripe Striped Melon"] = {
130051,
},
["Player Farm - Summon Runty Striped Melon"] = {
130052,
},
["Player Farm - Summon Smothered Striped Melon"] = {
130053,
},
["Player Farm - Summon Tangled Striped Melon"] = {
130054,
},
["Player Farm - Summon Wiggling Striped Melon"] = {
130055,
},
["Player Farm - Summon Wild Striped Melon"] = {
130056,
},
["Terracotta Warrior Despawn"] = {
130068,
},
["Whirlwind of Blades Despawn"] = {
130071,
},
["Stand On Balance Pole"] = {
130074,
130076,
131163,
},
["Thunder King Resurrection 1"] = {
130075,
},
["Stolen Emergency Diving Helmet"] = {
130082,
},
["Fiery Destruction"] = {
418217,
},
["Meditating"] = {
204637,
206184,
253768,
253810,
309369,
320718,
320728,
320961,
326044,
342964,
342966,
347912,
},
["Add Counter"] = {
273990,
},
["Ominous Seedling State"] = {
130093,
},
["Player Farm - Summon Ominous Seedling"] = {
130095,
},
["Monk Jab Override Glyph Clearing"] = {
130097,
},
["Image of Visual State"] = {
130101,
},
["Summon Anji Autumnlight"] = {
130102,
131176,
},
["Flag Quest to See Doors"] = {
130103,
},
["Summon Kun Autumnlight"] = {
130104,
131175,
},
["Summon Sun Tenderheart"] = {
130105,
},
["Tracking Quest Timer Aura"] = {
130106,
},
["Martar Despawn"] = {
130107,
},
["Harvest Terrible Turnip"] = {
130109,
},
["Player Farm - Summon Terrible Turnip"] = {
130110,
},
["Feverbite Despawn"] = {
130113,
},
["Shovel Slam"] = {
130116,
},
["Kidnapped Puppies Despawn"] = {
130118,
},
["Launch Wasps"] = {
130139,
130161,
},
["Harvest Autumn Blossom Tree"] = {
130140,
},
["Player Farm - Summon Autumn Blossom Tree"] = {
130143,
},
["+10 Pandaria Cooking"] = {
130704,
},
["Player Farm - Summon Autumn Blossom Sapling"] = {
130148,
},
["Summon Master Disarm"] = {
130152,
},
["Tranquil Sprout Despawn"] = {
130155,
},
["Luckydo"] = {
130165,
130169,
130182,
140971,
},
["Full Autofire"] = {
130163,
130630,
133705,
},
["Autumn Blossom Sapling Visual"] = {
130164,
},
["Spring Blossom Sapling Visual"] = {
130167,
},
["Harvest Spring Blossom Tree"] = {
130168,
},
["Player Farm - Summon Spring Blossom Sapling"] = {
130171,
},
["Player Farm - Summon Spring Blossom Tree"] = {
130172,
},
["Luckydo Doll"] = {
130173,
},
["Winter Blossom Sapling Visual"] = {
130174,
},
["Player Farm - Summon Winter Blossom Sapling"] = {
130175,
},
["Player Farm - Summon Winter Blossom Tree"] = {
130176,
},
["Rocket Surgery"] = {
130177,
},
["Launch Wasp Martyrs"] = {
130179,
},
["Spritely"] = {
130181,
130184,
},
["Surgeon's Blade"] = {
130185,
},
["Helpful Wikky"] = {
130186,
130194,
},
["Sawblade Slash"] = {
130187,
},
["The Final Power: Area Trigger Jaluu Warning Controller Aura"] = {
130190,
},
["The Final Power: Area Trigger Jaluu Has Wings Talk Controller Aura"] = {
130193,
},
["Helpful Wikky Kill Counter"] = {
130200,
},
["Player Farm - Tool - Cast Sprinkler 1"] = {
130204,
},
["Player Farm - Tool - Cast Sprinkler 2"] = {
130206,
},
["Throw Grain"] = {
130207,
130208,
130209,
130212,
},
["Death Yell"] = {
130214,
},
["Quest Invis Detection"] = {
130215,
},
["Player Farm - Summon Tools"] = {
130217,
},
["Indecipherable Gibberish"] = {
130218,
},
["Knee Smacker"] = {
130219,
130220,
},
["Aspect of the Beast"] = {
130221,
191384,
},
["Player Farm - Tool - Summon Sprinkler 1"] = {
130222,
},
["Player Farm - Tool - Despawn Sprinkler 1"] = {
130223,
},
["Force Summon Master Disarm"] = {
130224,
},
["Player Farm - Tool - Summon Sprinkler 2"] = {
130225,
},
["Player Farm - Tool - Despawn Sprinkler 2"] = {
130226,
},
["Summon Teng Thundermalt"] = {
130229,
},
["Teng Thundermalt Guardian Aura"] = {
130230,
},
["Test - Summon Goober Personal Vis"] = {
130232,
},
["Cannon Explosion Reversecast"] = {
130233,
},
["Pulse Wave Emitter 1"] = {
130235,
},
["Snow Pile Aggro Trigger"] = {
130236,
},
["Cannon Explosion"] = {
274338,
276291,
},
["Pulse Wave Emitter 2"] = {
130240,
},
["Destroy + Destroyed Loop"] = {
130242,
},
["Rikkitun Parade"] = {
130243,
},
["Player Farm - Criteria Debug - 02 All Infested"] = {
130244,
},
["Player Farm - Criteria Debug - 01 All Parched"] = {
130245,
},
["Barrel Explosion Reversecast"] = {
130246,
},
["Shadow Blink"] = {
130249,
449021,
472071,
},
["Leaking Beer"] = {
130251,
130255,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 1"] = {
130252,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 1"] = {
130253,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 2"] = {
130254,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 2"] = {
130256,
},
["Reverse Cast Ride Vehicle (Seat 2 Alliance, Seat 3 Horde)"] = {
130258,
},
["Doubt"] = {
130267,
401492,
1278214,
},
["Summon Master Runaway"] = {
130270,
},
["Monk Quest Invis"] = {
130271,
},
["Summon Master Tod"] = {
130272,
},
["Summon Master Interrupt"] = {
130273,
},
["Summon Master Stun"] = {
130274,
},
["Summon Master Pullem"] = {
130275,
},
["Summon Master Roll"] = {
130276,
},
["Summon Balance Pole"] = {
130278,
},
["Summon Balance Pole Add"] = {
130279,
131471,
},
["Elegon Achievement Pulse"] = {
130284,
},
["Purge All Debuffs"] = {
130286,
},
["Surge of Despair"] = {
130292,
},
["[DNT] Create Noise Cancelling Zone on Zor'lok"] = {
130296,
},
["Chump Thump"] = {
130299,
},
["Whump Thump"] = {
130302,
},
["Despawn All Summons (anglers shark quest)"] = {
130304,
},
["MoP: Horde Intro Movie Start Aura"] = {
130305,
},
["Ankle Bite"] = {
130306,
1217344,
1235245,
},
["Despawn Taylor & Lusshan"] = {
130307,
},
["Dirty Paws"] = {
130308,
},
["Dirtball"] = {
130310,
},
["Empowering Flames"] = {
130388,
},
["The Mission: Teleport Player"] = {
130321,
},
["Crane Keg"] = {
130322,
},
["Summon Skyfire Gyrocopter"] = {
130323,
},
["Song of Harmony"] = {
130325,
},
["Riddle of Steel"] = {
130326,
},
["Call In Airstrike"] = {
275356,
},
["Paint Target"] = {
130374,
130375,
130376,
130377,
},
["Torpedo Rocket"] = {
130396,
131284,
131458,
133728,
133941,
157603,
},
["Void Aura"] = {
130397,
163535,
174857,
427555,
451695,
463270,
},
["Spring Bounce"] = {
130398,
},
["Pick"] = {
130406,
},
["Mystery of the Mists"] = {
130407,
},
["MoP: Horde Intro Movie PLAY"] = {
130409,
},
["Summon Xhu'daggab"] = {
130410,
131868,
},
["Art of War Movie Aura"] = {
130412,
},
["Cosmetic - HoldRifle and Kneel"] = {
130416,
},
["Slash and Thrust"] = {
130417,
},
["Heroic Thrust"] = {
130418,
135818,
273767,
},
["Shield Swipe"] = {
130419,
},
["Pandaren Balloon Exit Movie"] = {
130420,
132212,
},
["Pandaren Balloon Exit Movie Timer Aura"] = {
130422,
132211,
},
["Push Peak of Serenity Quest"] = {
130425,
130426,
130427,
130428,
130429,
130430,
130431,
131473,
},
["Brew Potions"] = {
130435,
},
["Self-Immolate"] = {
130443,
},
["Sully's Flaregun Effect"] = {
130444,
130545,
},
["War Wagon Explode"] = {
130445,
},
["Summon Gyrocopter Turret"] = {
130446,
},
["Gyrocopter Anti-Bob Aura"] = {
130455,
},
["Xhu'daggab's Runes"] = {
130456,
},
["Wild Imp Runes"] = {
130457,
},
["Explosion of Rage"] = {
130464,
130465,
},
["Mighty Swing"] = {
130466,
229608,
251897,
330417,
346346,
},
["Ivory Starling Cosmetic"] = {
130467,
},
["Unruly Bite"] = {
130478,
},
["Projected Slam"] = {
130479,
},
["Trigger Explosions Dummy"] = {
130482,
},
["Quilen Statuette Despawn"] = {
130485,
},
["Shield Thrust"] = {
130488,
},
["Ga'trul's Gaze"] = {
130489,
},
["Cosmetic - Combat Attack Unarmed Variant"] = {
130490,
},
["Cosmetic - Kneel (Force Tier)"] = {
130491,
},
["Artillery Fire"] = {
285669,
442710,
},
["Summon Rogers' Gyrocopter"] = {
130499,
},
["Achievement Passive [DNT]"] = {
130501,
},
["Ship Explosion 1"] = {
130502,
},
["War Wagon Cargo"] = {
130504,
},
["Root with Tinted Freeze"] = {
130508,
},
["Don't Cast On Me"] = {
130509,
},
["War Wagon Barrel Missile"] = {
130511,
},
["War Wagon Drunken Rockets"] = {
130512,
},
["Ship Explosion"] = {
130513,
139560,
205995,
},
["Explosives Firework 3"] = {
130520,
},
["Hack"] = {
130521,
279003,
306389,
319906,
328799,
1222853,
},
["Supplies Explode Effect"] = {
130523,
},
["Random Player Target"] = {
130526,
},
["Leap into the Fray"] = {
130530,
},
["Settin' Stuff On Fire"] = {
130529,
135453,
},
["Sha Pillar Channel"] = {
130531,
},
["Ship Explosion 2"] = {
130532,
},
["Ship Explosion 3"] = {
130533,
},
["Spirit's Swiftness"] = {
130534,
139794,
},
["Create Mogu Rune Green Area Trigger"] = {
130535,
},
["Ship Explosion - Ship 10"] = {
130536,
},
["Ship Explosion - Final"] = {
130537,
},
["Facing Channel Beam"] = {
130538,
},
["Ship Explosion - Ship 11"] = {
130540,
},
["Ship Explosion - Ship 8"] = {
130541,
},
["Ship Explosion - Ship 9"] = {
130542,
},
["Blown Barricade"] = {
130547,
130867,
},
["Wood Explosion"] = {
130548,
130556,
238464,
284489,
},
["Summon Barricade Missile Bunny 1"] = {
130553,
130862,
141299,
},
["Summon Barricade Missile Bunny 2"] = {
130554,
130876,
141300,
},
["Tents on Fire"] = {
130555,
},
["Kypari Pillars Channel"] = {
130557,
},
["Summon Barricade Explode Bunny 1"] = {
130558,
130864,
141302,
},
["Barricade Explosion"] = {
130561,
},
["Rapid Barricade Explosions"] = {
130562,
},
["Carry Ammo"] = {
130563,
},
["Shark Vomit"] = {
130564,
},
["Summoner Distance Despawn"] = {
130569,
},
["Summon Slimy Fish-Getter"] = {
130571,
},
["General Trigger 10 to Spies Leave Actors"] = {
130573,
},
["Force General Trigger 10 to Spies Leave Actors"] = {
130574,
},
["Mantid Summon Visual"] = {
130575,
},
["Mantid Scent Visual"] = {
130576,
},
["Unbearable Stench"] = {
130577,
},
["Summon Barricade Missile Bunny 3"] = {
130579,
130879,
141304,
},
["Summon Barricade Missile Bunny 4"] = {
130580,
130880,
141305,
},
["Summon Barricade Explode Bunny 2"] = {
130581,
130882,
141307,
},
["Summon Slimy Brewstealer"] = {
130591,
},
["Trigger Barricade Missile Bunnies 1-2"] = {
130605,
130863,
141301,
},
["Trigger Barricade Missile Bunnies 3-4"] = {
130606,
130881,
141306,
},
["[DNT] Injured"] = {
130607,
},
["Valor of the Ancients"] = {
130609,
},
["Monk"] = {
130610,
137022,
462088,
},
["Brewmaster Vendor Visual Aura"] = {
130619,
},
["Ga'trul Confronted"] = {
130623,
},
["Greater Demonic Circle: Teleport"] = {
130624,
},
["Ga'trul Teleport"] = {
130625,
},
["The Right Tool For The Job: Summon Ga'trul"] = {
130626,
},
["The Right Tool For The Job: Summon Rell"] = {
130627,
},
["Assault on Garrosh'ar Point"] = {
130628,
130729,
130797,
},
["Sail Knife"] = {
130632,
},
["Zipline Leaves"] = {
130633,
},
["Threaten Brewmaster Bo"] = {
130635,
},
["Encumbered Warning"] = {
130638,
},
["Got A Big'un"] = {
130639,
130640,
},
["Horde Intro Alliance Cannonfire HITS"] = {
130641,
},
["Horde Intro Alliance Cannonfire HITS (VISUAL)"] = {
130642,
},
["The Ook Hook"] = {
130643,
131083,
},
["Dread Spray Marker (Cheng Kang)"] = {
130644,
},
["Dread Spray Marker (Yang Guoshi)"] = {
130645,
},
["Dread Spray Marker (Jinlun Kun)"] = {
130646,
},
["Water Spirit"] = {
224204,
},
["Luck of the Lotus"] = {
130653,
},
["Tense Roguestone"] = {
130655,
},
["Assassin's Roguestone"] = {
130656,
},
["Assassin's Imperial Amethyst"] = {
130657,
},
["Tense Imperial Amethyst"] = {
130658,
},
["Jinyu: Holding 3 Barrels"] = {
130659,
},
["Jinyu: Holding 2 Barrels"] = {
130660,
},
["Jinyu: Holding 1 Barrel"] = {
130661,
},
["Shredder Anti-Air Fire"] = {
130663,
},
["Silk Spin"] = {
130665,
},
["Cleaning House: Jooga Barrel Aura Anim Kit"] = {
130681,
},
["Wrecked Gyrocopter"] = {
130682,
130894,
},
["Wrecked Gyrocopter 2"] = {
130683,
},
["General Trigger 7 to Hisek"] = {
130684,
},
["General Trigger 29 to Hisek"] = {
130685,
},
["Force General Trigger 7 to Kor'ik"] = {
130689,
},
["Force General Trigger 29 to Kor'ik"] = {
130694,
},
["General Trigger 11 to Hisek"] = {
130697,
},
["Portal Effect: Honydew Village"] = {
130698,
},
["Force General Trigger 11 to Hisek"] = {
130699,
},
["Aura of Violence"] = {
130700,
},
["Destructive Influence"] = {
145075,
},
["Portal Effect: Paw'don Village"] = {
130703,
},
["Veiled"] = {
130706,
367512,
367572,
371446,
},
["[DND] Tentacle Pet Movement"] = {
130707,
130708,
130709,
},
["Grillin'"] = {
130713,
},
["Horde Intro Alliance Cannonfire Trails SPECIAL"] = {
130717,
},
["Summon Skyfire Gyrocopter Master, Town South"] = {
130720,
},
["Bloody Mushan Corpse"] = {
130722,
},
["Into the Mists Scene End"] = {
130723,
},
["Saurok Poacher Chop"] = {
130724,
},
["Summon Skyfire Gyrocopter Master, Shredder 1"] = {
130725,
},
["Spyro-Rockets"] = {
130731,
},
["Corrupt Swarmborn"] = {
130744,
},
["Pedestal of Hope: Chi-Ji's Teleport for Ghosts"] = {
130751,
},
["Dome Balrissa: Chi-Ji's Teleport for Ghosts"] = {
130752,
},
["Angkhal Pavilion: Chi-Ji's Teleport for Ghosts"] = {
130753,
},
["Cosmetic Gunship Fires"] = {
130755,
},
["Kunzen Ritual Cosmetic"] = {
130765,
},
["Ram Ewe"] = {
130769,
371244,
},
["The Mariner's Revenge: Jiao Wounded All"] = {
130771,
},
["Fling Rock"] = {
130775,
130777,
},
["Mother Moth Visual"] = {
130776,
},
["My Eye!"] = {
130785,
},
["Gimme Pants!"] = {
130788,
},
["Ping Sully"] = {
130789,
},
["HMC Dummy Effect Periodic Aura A"] = {
130792,
199826,
},
["Summon Skyfire Gyrocopter Master, Town Global"] = {
130794,
},
["Douse Flames"] = {
130795,
130796,
131202,
135567,
278366,
},
["Summon Banana Trap"] = {
130802,
},
["The King's Command Movie Aura"] = {
130804,
},
["MoP: Alliance Intro Movie PLAY"] = {
130805,
},
["Summon Ghosts from Urns - Master"] = {
130806,
},
["Cosmetic - HoldRifle and Kneel and Shoot"] = {
130808,
130809,
168048,
},
["Teleport Prep"] = {
130810,
130832,
},
["Cancel Blackout"] = {
130812,
190790,
},
["Exploding Barrels - Flying"] = {
130813,
},
["Envoy of the Alliance: Summon Mishka"] = {
130814,
},
["The Cost of War: Summon Rell"] = {
130815,
},
["Exploding Boxes - Flying"] = {
130816,
},
["Exploding Bags - Flying"] = {
130817,
},
["You No Take!"] = {
130818,
},
["Stylin' Hat"] = {
130819,
130820,
130822,
},
["Rotten"] = {
130825,
},
["Explosive Flaregun Effect"] = {
130826,
130873,
},
["Summon Skyfire Gyrocopter Master, Ship 1"] = {
130829,
},
["Gross!"] = {
130830,
},
["Rotten Turnip Explode"] = {
130831,
},
["Demonic Teleport"] = {
130833,
130842,
211705,
211706,
221758,
},
["Throw Bucket of Water - Peons"] = {
130835,
},
["Sloshed"] = {
130838,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 25% Health"] = {
130839,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 50% Health"] = {
130841,
},
["Tentacle Pet"] = {
130843,
},
["Carry Lumber"] = {
130846,
131791,
160888,
167958,
172044,
262422,
317350,
},
["Summon Skyfire Gyrocopter Master, Ship 2"] = {
130847,
},
["Rain of Meteors"] = {
130849,
},
["Terribly Wounded"] = {
130852,
},
["Cosmetic - Warm Hands"] = {
130853,
369922,
},
["Critically Wounded"] = {
130854,
307887,
431918,
},
["Explosives Marker"] = {
130856,
},
["Envoy of the Alliance: Ping Teng 01"] = {
130858,
},
["Envoy of the Alliance: Ping Sunke Khang"] = {
130859,
},
["Skyfire Defense Patrols"] = {
130860,
},
["Permanent Feign Death (Stun, Anim Only)"] = {
130865,
316839,
},
["Envoy of the Alliance: Completion Event"] = {
130866,
},
["Envoy of the Alliance: Summon Daniel"] = {
130868,
},
["Envoy of the Alliance: Summon Stanton"] = {
130869,
},
["Envoy of the Alliance: Carrying Marine 01"] = {
130870,
},
["Envoy of the Alliance: Carrying Marine 02"] = {
130872,
},
["Envoy of the Alliance: Carrying Marine 03"] = {
130874,
},
["Set Rogue Rep"] = {
130877,
},
["Summon Skyfire Parachute"] = {
130883,
},
["Summon Barricade Missile Bunny 5"] = {
130884,
},
["Summon Barricade Missile Bunny 6"] = {
130885,
},
["Trigger Barricade Missile Bunnies 5-6"] = {
130886,
},
["Summon Barricade Explode Bunny 3"] = {
130887,
},
["Fel Blast"] = {
181131,
181871,
217523,
217524,
238490,
241689,
241690,
248624,
248626,
},
["Envoy of the Alliance: Ping Stanton"] = {
130901,
},
["Soothing Ice"] = {
130902,
130968,
},
["Envoy of the Alliance: Ping Daniel"] = {
130903,
},
["Envoy of the Alliance: Ping Mishka 01"] = {
130904,
},
["Envoy of the Alliance: Ping Mishka 02"] = {
130905,
},
["Nagging Doubt"] = {
259868,
},
["Envoy of the Alliance: Ping Teng 02"] = {
130907,
},
["Envoy of the Alliance: Ping Sunke Khang 02"] = {
130909,
},
["Rejection"] = {
1270528,
1270529,
},
["Envoy of the Alliance: Clean Up"] = {
130927,
},
["Flutter Flies"] = {
130928,
130930,
130931,
130934,
},
["Pumpkin Submerge"] = {
130929,
130932,
},
["Demolish Demolishers"] = {
130933,
133089,
},
["Gunship Crash Movie"] = {
130937,
},
["Bramble Snatch"] = {
130939,
},
["Wrathion's Spellcast 02"] = {
130942,
},
["Deselect Self"] = {
130949,
},
["Wrathion's Spellcast 03"] = {
130950,
},
["Summon Alliance Gunship"] = {
130951,
},
["Skyfire Parachute"] = {
130952,
185004,
186356,
},
["Ga'trul Phase Shift"] = {
130954,
},
["General Nazgrim Trigger 1"] = {
130959,
},
["Rappelling Rope"] = {
130960,
261721,
},
["Summon Alliance Gunship - Exit"] = {
130961,
},
["Dispel 2"] = {
130967,
},
["Rappelling Rope Aura"] = {
130970,
131992,
261744,
},
["Sha Ground Effect 1"] = {
130974,
},
["Sleeping Virmen"] = {
130979,
130983,
},
["Happy Pig"] = {
130984,
},
["Piggy Eat"] = {
130986,
},
["Sleepy Pig"] = {
130990,
},
["Doren Kill Credit"] = {
130992,
},
["Ping Doren"] = {
130993,
},
["Summon Gunship Turret, Left"] = {
130996,
},
["Summon Gunship Turret, Middle"] = {
130997,
},
["Summon Gunship Turret, Right"] = {
130998,
},
["Summon Nazgrim (MASTER)"] = {
131001,
},
["Summon Zin"] = {
131006,
},
["Konk Phase Shift"] = {
131008,
},
["Spider Egg Cosmetic"] = {
131009,
},
["Sha Tendrils"] = {
131011,
},
["Cut Scene - Naval Finale"] = {
131014,
},
["Gyrocopter Anim Set, MountFlightRun"] = {
131017,
},
["Gyrocopter Anim Set, MountFlightBackwards"] = {
131018,
},
["Gyrocopter Anim Set, CustomSpell01"] = {
131019,
},
["Gyrocopter Anim Set, Takeoff + MountFlightRun"] = {
131020,
},
["Premature"] = {
131021,
},
["Summon Echoweb Hatchling"] = {
131023,
},
["Gyrocopter Anim Set, Ground"] = {
131025,
},
["Sha Barbs"] = {
131031,
},
["Cinder Fangs"] = {
131036,
},
["Permanent Feign Death (Blood Pool and Flies)"] = {
131041,
407677,
},
["Challenge Gong"] = {
131042,
},
["Thundering Slam"] = {
131043,
139379,
},
["Sha Charge"] = {
131044,
},
["Player Farm - Harvest Rep"] = {
131047,
},
["Monk Ring"] = {
131048,
},
["Gongable"] = {
131049,
131050,
},
["Light the Strong Brazier"] = {
131051,
},
["Mark of Korven"] = {
131052,
},
["The Mission Scene - JF"] = {
131057,
},
["The Mission Scene End"] = {
131059,
},
["Create Master Plow"] = {
131060,
},
["Carry Pandaren Cannon State"] = {
131062,
},
["Holding Watering Can"] = {
163424,
},
["Strongarm Punch"] = {
131066,
313795,
339926,
352322,
},
["Shield Rush"] = {
131070,
135519,
135521,
204133,
204141,
},
["Call Airstrike"] = {
131071,
448017,
},
["Feral Spirit Mastery Effect"] = {
131073,
},
["Gyrocopter Attack"] = {
131074,
131075,
},
["Holding Umbrella"] = {
131076,
},
["Spirit Detection"] = {
131082,
},
["Crushing Doubt"] = {
131097,
327474,
336581,
},
["Summon Master Ox"] = {
131102,
},
["Creeping Doubt"] = {
131106,
},
["Shark Bite"] = {
142293,
},
["Keg Slam"] = {
131124,
},
["Brew Bubble"] = {
131127,
131157,
},
["Cosmetic - Parachute Back-Pack"] = {
131129,
},
["Claw Rip"] = {
131130,
400050,
},
["Pet Recovery"] = {
131132,
},
["Chen Carries a Keg"] = {
131144,
},
["Bloody Prey"] = {
131145,
},
["Bloodthirsty"] = {
131147,
135544,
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
445909,
445916,
471186,
1285600,
1320602,
},
["Brew Bubble Summon Trigger"] = {
131148,
},
["Brew Bubble Summon Effect"] = {
131149,
},
["Blood Crazed"] = {
131150,
268604,
},
["Glyph of the Cheetah"] = {
131152,
},
["Poking Stick"] = {
131154,
},
["Brew Bubble Instakill"] = {
131161,
},
["Dread Calling"] = {
131164,
131167,
387392,
},
["Knock on Wood: Force Reaction"] = {
131165,
},
["Dread Strength"] = {
131174,
},
["Sever"] = {
131177,
199652,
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
["Pandaren Scarecrow - Crow"] = {
131178,
},
["Announce Akkokoz Spawn"] = {
131179,
},
["Announce Shoxtik Spawn"] = {
131180,
},
["Announce Terror Spawn"] = {
131181,
},
["Amber Shards"] = {
131182,
131183,
131184,
131185,
131186,
},
["Ship Explosion 4"] = {
131189,
},
["Airship Crash 1"] = {
131192,
},
["Summon Doren's Gyrocopter"] = {
131194,
},
["Create Dented Shovel"] = {
131195,
},
["Summon Malik"] = {
131196,
131427,
},
["Summon Zor'lok"] = {
131197,
},
["Battle Cry"] = {
131198,
369788,
392334,
424419,
426035,
448384,
448399,
1275878,
1295161,
},
["Howl of the Den Mother"] = {
131199,
},
["Jade Blossom Firework"] = {
146649,
},
["Zor'lok's Shout"] = {
131201,
},
["Cosmetic Fire"] = {
131207,
},
["Mournful"] = {
131208,
},
["Autumn Flower Firework"] = {
146651,
},
["Flashing Tinker's Gear"] = {
131211,
},
["Fractured Tinker's Gear"] = {
131212,
},
["Precise Tinker's Gear"] = {
131213,
},
["Quick Tinker's Gear"] = {
131214,
},
["Rigid Tinker's Gear"] = {
131215,
},
["Smooth Tinker's Gear"] = {
131216,
},
["Sparkling Tinker's Gear"] = {
131217,
},
["Subtle Tinker's Gear"] = {
131218,
},
["Runty Visual: Witchberries"] = {
131224,
},
["Runty Visual: Striped Melon"] = {
131227,
},
["Shadowed"] = {
131233,
449682,
461890,
469970,
1257880,
},
["Into the Shadows"] = {
131235,
176522,
183789,
245856,
245864,
245871,
422965,
},
["Summon Kil'ruk"] = {
131236,
},
["Runty Visual: Jade Squash"] = {
131237,
},
["Runty Visual: Enigma Seed"] = {
131238,
},
["Runty Visual: Magebulb"] = {
131239,
},
["Runty Visual: Raptorleaf"] = {
131240,
},
["Runty Visual: Snakeroot"] = {
131242,
},
["Runty Visual: Songbell"] = {
131243,
},
["Runty Visual: Windshear Cactus"] = {
131244,
},
["Jade Blossom Channel"] = {
131254,
},
["Call Workers"] = {
131257,
368528,
368763,
},
["Teleported"] = {
1243416,
},
["Leap from Shadows"] = {
131266,
131271,
131276,
},
["Bug Swarm"] = {
131272,
131273,
131275,
},
["Summon Gina Mudclaw"] = {
131280,
},
["Vote 1 Complete"] = {
131281,
},
["Master Stalker"] = {
131283,
},
["Sonic Eruption"] = {
131287,
131290,
131292,
},
["Gyrocopter Bombing Run Doppleganger"] = {
131291,
},
["Player Farm - Criteria Debug - 03 All Wiggling"] = {
131293,
},
["Player Farm - Criteria Debug - 04 All Alluring"] = {
131294,
},
["Player Farm - Criteria Debug - 05 All Smothered"] = {
131295,
},
["Player Farm - Criteria Debug - 06 All Wild"] = {
131296,
},
["Player Farm - Criteria Debug - 07 All Runty"] = {
131297,
},
["Player Farm - Criteria Debug - 08 All Tangled"] = {
131298,
},
["Player Farm - Criteria Debug - 09 All Bursting"] = {
131299,
},
["Player Farm - Criteria Debug - 10 All Growing"] = {
131300,
},
["Player Farm - Criteria Debug - 11 All Ripe"] = {
131301,
},
["Player Farm - Criteria Debug - 12 All Plump"] = {
131302,
},
["Monk Quest Invis (TEST)"] = {
131304,
},
["Player Farm - Criteria Debug - 00 All Tilled Soil"] = {
131305,
},
["Summon Debug Mob"] = {
131306,
},
["Filled with Doubt"] = {
131308,
131812,
},
["Brew Splash"] = {
131309,
},
["Spilled Brew"] = {
131316,
},
["Empower Blades"] = {
131320,
},
["Vote 3 Complete"] = {
131323,
},
["Dig Up Corpse"] = {
131325,
},
["Caught a Virmen"] = {
131327,
},
["Caught a Plainshawk"] = {
131328,
},
["Caught a Shaghorn"] = {
131330,
},
["Summon Nana Mudclaw"] = {
131332,
},
["Vote 4 Complete"] = {
131334,
},
["Xaril's Fire Potion"] = {
131337,
},
["Scraps of Cloth"] = {
131339,
},
["Priorities - Update Phases/Flag Tracking"] = {
131341,
},
["Priorities - Update Phases/Un-Flag Tracking"] = {
131342,
},
["Xaril's Healing Potion"] = {
131343,
},
["Meet the Mayor Credit"] = {
131345,
},
["Hand of the Manipulator"] = {
131346,
},
["Glide"] = {
131347,
196353,
197130,
197154,
220444,
230255,
257023,
320521,
358731,
358733,
358734,
358735,
358736,
369733,
465733,
471217,
1258009,
1266494,
1267209,
},
["Vote 5 Complete"] = {
131349,
},
["Vote 6 Complete"] = {
131351,
},
["Pandaria Fireworks"] = {
131353,
},
["Airship Crash 2"] = {
131354,
},
["Tanglevine Dust"] = {
131355,
203319,
},
["Summon Kai-Lin"] = {
131357,
},
["Airship Crash 3"] = {
131358,
},
["General Trigger 7 to Gi-Oh"] = {
131362,
},
["Force General Trigger 7 to Gi-Oh"] = {
131363,
},
["Summon Tour Guide"] = {
131365,
},
["Summon Gina"] = {
131373,
},
["Summon Nana"] = {
131374,
},
["Story Time"] = {
131378,
433172,
441492,
441793,
451240,
},
["Nazgrim Sha Effects"] = {
131382,
},
["Aftershock"] = {
131388,
131389,
131393,
157853,
164933,
193167,
193171,
273221,
362025,
369650,
369651,
373500,
395667,
395668,
395669,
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
1310500,
1310501,
1313690,
},
["Swarming Insects"] = {
131394,
251730,
},
["Summon Gi-Oh"] = {
131396,
131426,
},
["Summon Gi-Oh Near Ellie"] = {
131397,
},
["Defensive Pose"] = {
131399,
},
["World Generic Dismount/Cancel Shapeshift (Self)"] = {
131403,
},
["Stubborn Weed Dust"] = {
131405,
},
["Toss Barrel"] = {
131406,
131851,
203574,
1237849,
},
["Force Cast - Toss Barrel"] = {
131413,
},
["Encroaching Weed Buddy Aura"] = {
131416,
},
["Priorities - Gi-Oh Holding 1 Keg"] = {
131417,
},
["Priorities - Gi-Oh Holding 3 Kegs"] = {
131418,
},
["Priorities - Gi-Oh Holding 5 Kegs"] = {
131419,
},
["Priorities - Quest Credit"] = {
131423,
},
["Overhead Chop"] = {
131424,
},
["CKS Area Trigger Dummy Timer Aura, Self"] = {
131425,
131778,
},
["Voress'thalik's Hatred"] = {
131428,
},
["Blade Storm"] = {
131429,
131444,
},
["Priorities - Gi-Oh Holding 2 Kegs"] = {
131433,
},
["Priorities - Gi-Oh Holding 4 Kegs"] = {
131434,
},
["Priorities - Gi-Oh Holding 6 Kegs"] = {
131435,
},
["Ship 1 Explosive Check Stacker"] = {
131439,
},
["Ship 2 Explosive Check Stacker"] = {
131443,
},
["Fel Storm"] = {
181862,
181863,
},
["Abandon \"Priorities\" Clean Up"] = {
131449,
},
["Sampling Nectar"] = {
131450,
},
["The Final Blow: General Trigger to Actors"] = {
131454,
},
["The Final Blow: General Trigger Convo Bunny"] = {
131456,
},
["Priorities - Gi-Oh - Idle Chatter"] = {
131457,
},
["Summon Marsh Lily"] = {
131461,
},
["Holding Archery Target"] = {
131462,
},
["Priorities - Completion Trigger"] = {
131463,
},
["Ghost Iron Shield Spike"] = {
131465,
},
["Ping Honeydew Village Actors"] = {
131466,
},
["Ping Taran Zhu Completion Event"] = {
131470,
},
["Capper Boss Jump"] = {
131472,
},
["Crack the Whip"] = {
183751,
},
["Player Farm - Initial Critiera Setup"] = {
131494,
},
["Pink Bow Cosmetic"] = {
131495,
},
["Delora Lionheart Healing Phase Ping Area Trigger"] = {
131501,
},
["Korga Strongmane Healing Phase Ping Area Trigger"] = {
131502,
},
["Waterspeaking"] = {
131503,
143860,
},
["Fearless Enabler"] = {
131504,
},
["Turtle Rumble"] = {
131505,
},
["Shavasplosion"] = {
131506,
},
["Sting Like a Bee"] = {
131511,
},
["Debug Mine Cart Speed"] = {
131518,
},
["Golden Dream State"] = {
131519,
},
["Ashyo's Vision: Summon Golden Dream Visual Bunny"] = {
131525,
},
["Alliance Insignia Visual"] = {
131527,
},
["Horde Insignia Visual"] = {
131528,
},
["Sha Shooter Spawn [DNT]"] = {
131531,
},
["Window Burst"] = {
131533,
},
["Airship Crash 1b"] = {
131535,
},
["Item - Druid PvP Set Balance 4P Bonus"] = {
131536,
},
["Item - Druid PvP Set Feral 4P Bonus"] = {
131537,
},
["The Golden Dream: Ping Yan 01"] = {
131539,
},
["The Golden Dream: Ping Yan 02"] = {
131540,
},
["The Golden Dream: Ping Yan 03"] = {
131541,
},
["Relentless Grip"] = {
131542,
131547,
136410,
},
["Icy Orb"] = {
131543,
},
["Icy Shards"] = {
380179,
},
["Improved Thunderstorm"] = {
131549,
},
["Summon Icy Orbs"] = {
131550,
},
["Summon Icy Orb"] = {
131551,
131552,
},
["Frostflame Weapon"] = {
131554,
},
["Spiritwalker's Aegis"] = {
131557,
131558,
378077,
378078,
},
["Slap n' Chop"] = {
131560,
131568,
131569,
131571,
},
["Mana Tea Dispel"] = {
131561,
},
["Fist of Fury Range Bonus"] = {
131562,
},
["Tinker's Kit"] = {
131563,
},
["Arcane Intensity"] = {
131564,
},
["Item - Priest PvP Set Discipline/Holy 4P Bonus"] = {
131566,
},
["Summon Kunzen Farm-Raider"] = {
131573,
},
["Nazgrim's Axe"] = {
131579,
},
["Become Tapped by Target (1 dmg) - Current Target"] = {
131586,
},
["Gift of the Deeps"] = {
131587,
},
["Sha Twist[DNT]"] = {
131588,
},
["Sting"] = {
131589,
267545,
316360,
},
["River's Heart"] = {
131593,
},
["[DNT] Sha Transform FX Both Weapons (Until Cancelled)"] = {
131598,
},
["Sha-Induced Frenzy"] = {
131601,
},
["Amber Eruption"] = {
131620,
276930,
},
["Item - Mage PvP Set 2P Bonus"] = {
131618,
},
["Item - Mage PvP Set 4P Bonus"] = {
131619,
},
["Generic Dummy Aura 2"] = {
131621,
134577,
143823,
},
["Summon Doren"] = {
131625,
},
["Sonic Storm"] = {
131630,
},
["Item - Warlock PvP Set 2P Bonus"] = {
131632,
},
["Item - Paladin PvP Set Retribution 2P Bonus"] = {
131633,
},
["Crusade"] = {
384392,
},
["Theramore Scene Prevention Aura"] = {
131636,
},
["A Murder of Crows"] = {
131637,
131894,
131900,
131951,
131952,
213835,
289738,
289739,
459759,
459760,
1232993,
},
["Force General Trigger to Paratroopers"] = {
131645,
},
["Summon Rogers for Rally Speech"] = {
131647,
},
["Doren Phase Shift"] = {
131648,
},
["Nazgrim's Axe - Sheathed"] = {
131651,
},
["Fist Smash"] = {
131652,
136146,
136147,
},
["Playful"] = {
131658,
},
["Vicious Stabbing"] = {
131661,
131662,
},
["Switch Flags"] = {
131663,
},
["Item - Paladin PvP Set Holy 4P Bonus"] = {
131665,
},
["Item - Warrior PvP Set 4P Bonus"] = {
131668,
133277,
},
["Break Dogs Free"] = {
131681,
},
["Primordial Ruby"] = {
131686,
},
["Red"] = {
243755,
261129,
291520,
309971,
466243,
},
["Wild Jade"] = {
131688,
},
["Vermilion Onyx"] = {
131690,
},
["Imperial Amethyst"] = {
131691,
},
["Rune of Shadows"] = {
163143,
453744,
},
["Summon Swallowed Spearscamp"] = {
131709,
},
["Reeltime Strategy: AICast Tug Line 2"] = {
131713,
},
["Reeltime Strategy: AICast Tug Line 3"] = {
131716,
},
["Reeltime Strategy: AICast Tug Line 4"] = {
131719,
},
["Reeltime Strategy: Summon Jiao Tentacle"] = {
131722,
},
["Reeltime Strategy: Summon Master Angler Ju Lien"] = {
131723,
},
["Frog Justice"] = {
131725,
},
["Corrupted Slash"] = {
135728,
},
["Reeltime Strategy: Ju Lien's Catch"] = {
131728,
},
["Reeltime Strategy: Serpent Rod Missile"] = {
131730,
},
["Flail Blindly"] = {
131733,
131734,
},
["Reduced Ironbark Cooldown"] = {
131739,
},
["Reeltime Strategy: Ride Jiao Tentacle"] = {
131741,
},
["Reeltime Strategy: Summon Jiao Spawn 02"] = {
131746,
},
["Reeltime Strategy: Summon Jiao Spawn 03"] = {
131747,
},
["Reeltime Strategy: Summon Jiao Spawn 04"] = {
131748,
},
["Ten Foot Pole Vehicle Visual"] = {
131750,
},
["Psycho Mantid: Summon Tik vs Kree'zot Bunny"] = {
131751,
},
["Psycho Mantid: Ping Kree'zot 01"] = {
131752,
},
["Psycho Mantid: Ping Kree'zot 02"] = {
131753,
},
["Psycho Mantid: Ping Tik 01"] = {
131754,
},
["The Right Tool for the Right Job: General Trigger to Actors"] = {
131756,
},
["Secrets of the Stone"] = {
131759,
},
["Roundhouse"] = {
131761,
255288,
1238360,
},
["Two Handed Strike"] = {
131762,
},
["One Handed Strike"] = {
131763,
},
["Feline Swiftness"] = {
131768,
},
["Bloody Water Cosmetic"] = {
131770,
},
["Just a Banana Tree..."] = {
131775,
},
["Oversized Saurok"] = {
131777,
},
["Teleport Player to Klaxxi'vess"] = {
131779,
},
["Summon Kovok the Destroyer"] = {
131780,
},
["Abandon Test Drive"] = {
131782,
},
["Brewhelm"] = {
278290,
},
["The Mariner's Revenge: Ping Soggy 01"] = {
131789,
},
["The Mariner's Revenge: Ping Soggy 02"] = {
131793,
},
["The Mariner's Revenge: Ping Soggy 03"] = {
131794,
},
["The Mariner's Revenge: Ping Soggy 04"] = {
131795,
},
["The Mariner's Revenge: Ping Soggy 05"] = {
131796,
},
["Water Spout Targeting"] = {
131799,
131802,
},
["The Mariner's Revenge: Summon Jiao Actor"] = {
131805,
},
["Despawn Kovok"] = {
131807,
},
["Harpoon Fever"] = {
131810,
},
["The Mariner's Revenge: Ping Soggy 06 (Completion)"] = {
131811,
},
["Wind Bomb"] = {
131813,
131814,
131835,
131836,
},
["The Mariner's Revenge: Jiao Lightning"] = {
131815,
},
["The Mariner's Revenge: Summon Lightning Bunny"] = {
131816,
},
["The Mariner's Revenge: Summon Lightning Bunny 2"] = {
131817,
},
["The Mariner's Revenge: Abandon Boat"] = {
131818,
},
["The Funky Monkey Brew"] = {
131819,
},
["Carry Keg"] = {
131820,
},
["The Funky Monkey Brew Keg"] = {
131821,
},
["Mazu's Bounty: Summon Ju Lien"] = {
131822,
},
["Mazu's Bounty: Summon Ka'roz"] = {
131823,
},
["Mazu's Bounty: Completion"] = {
131824,
},
["Mazu's Bounty: Summon Ka'roz Amber"] = {
131825,
},
["Ka'roz Visual State"] = {
131826,
},
["Mazu's Bounty: Get off me, insolent crabs!"] = {
131827,
},
["Paragon Chat Reverse Cast"] = {
131839,
},
["Paragon Chat Ping - Kil'ruk and Ka'roz"] = {
131840,
},
["Paragon Chat - Kil'ruk and Ka'roz"] = {
131841,
},
["Impaled by a Spear"] = {
131843,
},
["Impaled by a Sword"] = {
131846,
301093,
},
["War Engine"] = {
131847,
},
["Rowboat Wake"] = {
131850,
},
["Teng Holding 1 Keg"] = {
131855,
},
["Teng Holding 2 Keg"] = {
131856,
},
["Teng Holding 3 Keg"] = {
131857,
},
["Teng Holding 4 Keg"] = {
131858,
},
["Teng Holding 5 Keg"] = {
131859,
},
["Teng Holding 6 Keg"] = {
131860,
},
["Defense Nuke"] = {
131864,
},
["Magnificent Hide"] = {
131865,
},
["Summon Rell's Gyrocopter"] = {
131866,
},
["Orc Carrying Cannonball"] = {
131870,
},
["Paragon Chat: Kil'ruk 01"] = {
131872,
},
["Paragon Chat: Kil'ruk 02"] = {
131873,
},
["Paragon Chat: Ka'roz 01"] = {
131874,
},
["Paragon Chat: GT to Kaz'tik"] = {
131875,
},
["Paragon Chat: GT to Rik'kal"] = {
131876,
},
["Paragon Chat: GT to Skeer"] = {
131877,
},
["Paragon Chat: GT to Xaril"] = {
131878,
},
["Paragon Chat: GT to Hisek"] = {
131879,
},
["Paragon Chat: GT to Korven"] = {
131880,
},
["Paragon Chat: GT to Iyyokuk"] = {
131881,
},
["Sprung a Leak"] = {
131882,
},
["Paragon Chat Ping - Rik'kal and Skeer"] = {
131884,
},
["Paragon Chat - Rik'kal and Skeer"] = {
131885,
},
["Paragon Chat Ping - Xaril and Hisek"] = {
131886,
},
["Paragon Chat Ping - Kaz'tik and Korven"] = {
131887,
},
["Paragon Chat Ping - Rik'kal and Kaz'tik"] = {
131888,
},
["Paragon Chat Ping - Skeer and Iyyokuk"] = {
131889,
},
["Ping Saurok"] = {
131892,
},
["Paragon Chat - Xaril and Hisek"] = {
131893,
},
["Goring Strike"] = {
131895,
},
["Goring Strikes"] = {
131896,
},
["Mean"] = {
131899,
},
["Paragon Chat - Kaz'tik and Korven"] = {
131902,
},
["Kearnen's Sniper Rifle"] = {
131904,
},
["Paragon Chat - Rik'kal and Kaz'tik"] = {
131906,
},
["Smelly"] = {
131909,
328053,
1218064,
},
["Stabby"] = {
131911,
},
["Mean and Angry"] = {
131913,
},
["Stabby and Smelly"] = {
131914,
},
["Angry and Stabby"] = {
131917,
},
["Mean and Smelly"] = {
131918,
},
["Mean, Smelly, Angry, and Stabby"] = {
131920,
},
["Paragon Chat - Skeer and Iyyokuk"] = {
131921,
},
["Chastised"] = {
131924,
},
["[DNT] Shado-pan Jump"] = {
131927,
131937,
131938,
131939,
},
["Valor Points +20"] = {
131933,
},
["Valor Points +10"] = {
131935,
},
["Valor Points +5"] = {
131936,
},
["Waterspeaker Staff Visual"] = {
131943,
},
["Alliance Intro Cannonfire"] = {
131945,
},
["Force Cast - Dummy to Rocks"] = {
131953,
},
["The Dissector Wakens: Summon Rik'kal"] = {
131958,
},
["The Dissector Wakens: Boss Whisper 1"] = {
131959,
},
["Trigger Force Cast - Summon Kaz'tik"] = {
131964,
},
["Force Cast - Summon Kaz'tik"] = {
131965,
},
["Kaz'tik Summon Kovok Trigger"] = {
131967,
},
["Force Cast - Summon Kovok - Feed or Be Eaten"] = {
131969,
},
["Wind's Grace"] = {
131970,
131971,
414619,
414627,
},
["Teleport Player to Ji"] = {
131974,
},
["Teleport Trigger"] = {
131975,
},
["Ally/Horde Argument Trigger Aura"] = {
131983,
},
["Summon Feast Visual"] = {
131989,
},
["Clear Buffs"] = {
131997,
338327,
},
["Dread Thrash"] = {
132000,
132007,
},
["Generic Area Trigger Aura"] = {
132001,
},
["Fiery Explosion w/ Projectile"] = {
132002,
133844,
},
["Self Root"] = {
132014,
},
["Windswept"] = {
288329,
390421,
},
["Become Tapped by Target's Passed GUID (1 dmg) - Current Target"] = {
132033,
},
["General Trigger 3 to Raccoon"] = {
132038,
},
["Force General Trigger 3 to Raccoon"] = {
132039,
},
["Cancel Lordaeron Cutscene"] = {
132043,
},
["Growing Kovok - 5%"] = {
132049,
},
["Growing Kovok - 10%"] = {
132050,
},
["Growing Kovok - 15%"] = {
132051,
},
["Growing Kovok - 20%"] = {
132052,
},
["Growing Kovok - 25%"] = {
132053,
},
["Growing Kovok - 30%"] = {
132054,
},
["Jump to Combat Spot 02"] = {
132055,
},
["Player Farm - Horde Phase Cast"] = {
132056,
},
["Qobi's Axe Aura DNT"] = {
132057,
},
["Player Farm - Horde Phase 0"] = {
132058,
},
["Player Farm - Horde Phase 1"] = {
132059,
},
["Player Farm - Horde Phase 2"] = {
132060,
},
["Kovok Jump Charge"] = {
132062,
},
["Player Farm - Horde Phase 3"] = {
132063,
},
["Player Farm - Horde Phase 4"] = {
132064,
},
["Player Farm - Horde Phase 5"] = {
132065,
},
["Player Farm - Horde Phase 6"] = {
132066,
},
["Player Farm - Horde Phase 7"] = {
132067,
},
["Player Farm - Horde Phase 8"] = {
132068,
},
["Player Farm - Horde Phase 9"] = {
132069,
},
["Player Farm - Horde Phase 10"] = {
132070,
},
["Player Farm - Horde Phase 11"] = {
132071,
},
["Player Farm - Horde Phase 12"] = {
132072,
},
["Player Farm - Horde Phase 13"] = {
132073,
},
["Player Farm - Horde Phase 14"] = {
132074,
},
["Player Farm - Horde Phase 15"] = {
132075,
},
["Player Farm - Alliance Phase 0"] = {
132076,
},
["Player Farm - Alliance Phase 1"] = {
132077,
},
["Player Farm - Alliance Phase 2"] = {
132078,
},
["Player Farm - Alliance Phase 3"] = {
132079,
},
["Player Farm - Alliance Phase 4"] = {
132080,
},
["Player Farm - Alliance Phase 5"] = {
132081,
},
["Player Farm - Alliance Phase 6"] = {
132082,
},
["Player Farm - Alliance Phase 7"] = {
132083,
},
["Player Farm - Alliance Phase 8"] = {
132084,
},
["Player Farm - Alliance Phase 9"] = {
132085,
},
["Player Farm - Alliance Phase 10"] = {
132086,
},
["Player Farm - Alliance Phase 11"] = {
132087,
},
["Player Farm - Alliance Phase 12"] = {
132088,
},
["Player Farm - Alliance Phase 13"] = {
132089,
},
["Player Farm - Alliance Phase 14"] = {
132090,
},
["Player Farm - Alliance Phase 15"] = {
132091,
},
["Player Farm - Alliance Phase Cast"] = {
132092,
},
["Silent Assassin - Tracking Aura"] = {
132097,
},
["Coward's Way Out"] = {
132098,
},
["Silent Assassin - Forcecast Tracking Aura"] = {
132100,
},
["Silent Assassin Credit"] = {
132101,
},
["Shielded"] = {
133249,
298013,
368860,
406304,
433412,
435443,
435584,
1250061,
1312578,
},
["Zone Restriction - Redridge"] = {
132108,
},
["Silent Assassin - Tracking Aura - Credit Ready"] = {
132110,
},
["Recover Book"] = {
132111,
},
["[DNT] Clear .EchoLocation on my creator"] = {
132112,
},
["Adjunct Sha Spawn Visual"] = {
132114,
},
["Silent Assassin"] = {
132115,
},
["Jump to Combat Spot 01"] = {
132121,
},
["Jump to Combat Spot 03"] = {
132122,
},
["The Rumpus: Count Combatants"] = {
132126,
},
["The Debriefing 01: Credit"] = {
132159,
},
["Generic - Despawn Guardian when Aura Removed from Demon Creator"] = {
132160,
},
["Summon Zin'Jun - Area Aura"] = {
132161,
},
["Abandon - Clean Up All Spawns"] = {
132166,
},
["Airship Crash 1c"] = {
132170,
},
["Feng the Accursed Loot"] = {
132171,
},
["Gara'jal the Spiritbinder Loot"] = {
132172,
},
["Spirit Kings Loot"] = {
132173,
},
["Elegon Loot"] = {
132174,
},
["Will of the Emperor Loot"] = {
132175,
},
["Imperial Vizier Zor'lok Loot"] = {
132176,
},
["Blade Lord Tayak Loot"] = {
132177,
},
["Garalon Loot"] = {
132178,
},
["Wind Lord Mel'jarak Loot"] = {
132179,
},
["Amber-Shaper Un'sok Loot"] = {
132180,
},
["Grand Empress Shek'zeer Loot"] = {
132181,
},
["Protectors of the Endless Loot"] = {
132182,
},
["Tsulong Loot"] = {
132183,
},
["Lei Shi Loot"] = {
132184,
},
["Sha of Fear Loot"] = {
132185,
},
["Protectors of the Endless (Elite) Loot"] = {
132186,
},
["Sha of Anger Loot"] = {
132187,
132336,
},
["Galleon Loot"] = {
132188,
132335,
},
["Feng the Accursed Bonus"] = {
132189,
},
["Gara'jal the Spiritbinder Bonus"] = {
132190,
},
["Spirit Kings Bonus"] = {
132191,
},
["Elegon Bonus"] = {
132192,
},
["Will of the Emperor Bonus"] = {
132193,
},
["Imperial Vizier Zor'lok Bonus"] = {
132194,
},
["Blade Lord Tay'ak Bonus"] = {
132195,
},
["Garalon Bonus"] = {
132196,
},
["Wind Lord Mel'jarak Bonus"] = {
132197,
},
["Amber-Shaper Un'sok Bonus"] = {
132198,
},
["Grand Empress Shek'zeer Bonus"] = {
132199,
},
["Protectors of the Endless Bonus"] = {
132200,
},
["Tsulong Bonus"] = {
132201,
},
["Lei Shi Bonus"] = {
132202,
},
["Sha of Fear Bonus"] = {
132203,
},
["Protectors of the Endless (Elite) Bonus"] = {
132204,
},
["Sha of Anger Bonus"] = {
132205,
},
["Galleon Bonus"] = {
132206,
},
["Airship Crash 1e (aura)"] = {
132207,
},
["Visual Effect: Tree of Life"] = {
132213,
},
["Lorewalker Cho riding Cloud Despawn Ping"] = {
132216,
},
["Ping Zouchin Village Actors"] = {
132217,
},
["A Hit!"] = {
132219,
},
["FX_Uni_Zeppelin_Propeller_Blades_Loop"] = {
132221,
},
["FX_AllianceGunship_Idle_Main_Loop"] = {
132223,
},
["FX_Hordegunship_Idle_Loop"] = {
132224,
},
["Destabilized"] = {
132226,
369631,
369632,
1245292,
},
["Smothered"] = {
132230,
1292151,
},
["Kypari Zar Sonar Tower"] = {
132231,
},
["Empyreal Focus Beam"] = {
132234,
},
["Create Viscous Clorophyll"] = {
132251,
},
["Linked Focus"] = {
132257,
132258,
},
["Cancel Scene"] = {
132261,
191991,
200644,
},
["Paragon 09-  Force Cast Summon"] = {
132262,
},
["Obliteration"] = {
187893,
207256,
212497,
231255,
254353,
281238,
281327,
},
["Teleport Alliance"] = {
132290,
},
["Reversal: Shadowburn"] = {
132296,
},
["Reversal: Lightning Lash"] = {
132297,
},
["Reversal: Arcane Shock"] = {
132298,
},
["Dummy Nothing"] = {
132395,
132396,
132398,
},
["Old Age and Treachery: Ping Soggy 01"] = {
132309,
},
["Old Age and Treachery: Ping Soggy 02"] = {
132310,
},
["Old Age and Treachery: Ping Soggy 03"] = {
132311,
},
["Old Age and Treachery: Ping Soggy 04"] = {
132312,
},
["Old Age and Treachery: Ping Soggy 05"] = {
132313,
},
["Old Age and Treachery: Ping Soggy 06"] = {
132314,
},
["Old Age and Treachery: Ping Soggy 07"] = {
132315,
},
["Old Age and Treachery: Ping Soggy 08"] = {
132316,
},
["Old Age And Treachery: Completion Event"] = {
132317,
},
["Old Age and Treachery: Ping Soggy 09"] = {
132318,
},
["Old Age and Treachery: Ping Soggy 10"] = {
132320,
},
["Old Age and Treachery: Soggy Reading"] = {
132325,
},
["Cheer Up Yi-Mo Abandon"] = {
132326,
},
["Cancel Ashyo Invis Aura + Trigger Summon"] = {
132330,
},
["Shadow Hopper"] = {
132332,
},
["Cancel Ashyo Invis Aura + Trigger Summon (Vision)"] = {
132333,
},
["Sha Can Awe - Abandon Clean Up"] = {
132337,
},
["Player Farm - Alluring Crop Reset"] = {
132340,
},
["Player Farm - Alluring Crop Reset Script Cast"] = {
132341,
},
["Player Farm - Wiggling Crop Reset"] = {
132343,
},
["Player Farm - Wiggling Crop Reset Script Cast"] = {
132344,
},
["Increased Intellect 500"] = {
132346,
},
["Increased Strength 500"] = {
132348,
},
["Increased Agility 500"] = {
132349,
},
["FX_JF_SquadronBunny_Flavor"] = {
132350,
},
["Create Scrutiny Replacement"] = {
132351,
},
["Player Farm - Occupied Soil Reset"] = {
132352,
},
["Player Farm - Occupied Soil Reset Script Cast"] = {
132353,
},
["GO_TU_River_Blood_Loop"] = {
132373,
},
["GO_PA_TurtleShrine_01_Spell2_FireLoop"] = {
132376,
},
["GO_PA_TurtleShrine_01_Spell6_EarthLoop"] = {
132377,
},
["GO_PA_TurtleShrine_01_Spell8_AirLoop"] = {
132378,
},
["Cosmetic - Emote Death (Only Seen By Target)"] = {
132381,
},
["Gates of Grim Batol Quest Flagging, Alliance"] = {
132385,
},
["Clear Visit with Lorewalker Cho Quest [INTERNAL ONLY]"] = {
132386,
},
["Cleansing Breath [Do Not Translate]"] = {
132387,
},
["Dream Brew Scene"] = {
132401,
},
["Force Player to Enter Dream Cutscene [INTERNAL ONLY]"] = {
132426,
},
["What's Mined Is Yours: Summon Foreman Mann Actor"] = {
132427,
},
["Kill Credit to Demon Creator"] = {
132447,
132448,
132449,
132450,
155480,
},
["Reverse Cast Ride Seat 3 (DEMON CREATOR)[INTERNAL ONLY]"] = {
132470,
},
["Return Pigskin"] = {
132483,
},
["Summon Transition Cho - Clean Up"] = {
132562,
},
["Return Foot Ball"] = {
132564,
},
["Invoke Niuzao, the Black Ox"] = {
196729,
},
["Silkworm Cocoon"] = {
132579,
},
["Summon Rainbow Target"] = {
132601,
},
["The Dissector Wakens: Rik'kal Guardian Aura"] = {
132611,
},
["Paragon 04 -  Force Cast Summon"] = {
132617,
},
["Portal Effect: Vale of Eternal Blossoms"] = {
132623,
132625,
},
["Teleport In"] = {
132629,
300738,
346256,
1230316,
1278086,
},
["Swarmling Anim Override"] = {
132631,
},
["Teleport Out"] = {
132632,
142193,
245039,
247349,
248640,
257338,
300621,
389272,
1232027,
1248115,
},
["In the Arena (Fight)"] = {
132633,
},
["Queued for Brawl"] = {
132639,
},
["Announcer Control Aura"] = {
132640,
134727,
},
["Reset Forest Hozen to Hated"] = {
132645,
},
["Player Farm - 3am Update"] = {
132654,
},
["Island Shield"] = {
132675,
},
["Crashing Gyrocopter"] = {
132678,
},
["Shield Beam"] = {
132685,
132692,
151699,
241023,
265153,
},
["Fail Achievement"] = {
132688,
139052,
},
["Rotten Fruit"] = {
132689,
},
["Carry Crate"] = {
132693,
145619,
163078,
163941,
163958,
169187,
178039,
178182,
184665,
185340,
193394,
229996,
237691,
244105,
249661,
261745,
262247,
262249,
263903,
263908,
264938,
268463,
268843,
268850,
268945,
275211,
284050,
284903,
287319,
299076,
306707,
308208,
312431,
317395,
319519,
319990,
333495,
453999,
460124,
472744,
1227920,
1237805,
1247899,
1257167,
1303820,
},
["Oil Puddle"] = {
132701,
269401,
},
["Slipping on Oil"] = {
132702,
},
["Summon Congealed Mists"] = {
132703,
},
["Wrath of Ogudei"] = {
132710,
},
["HaT Bot Combo Point Generator"] = {
132713,
},
["HaT Bot Trigger Buff Spell"] = {
132716,
},
["Reverse Cast Growing Aura"] = {
132727,
},
["Summon Oil"] = {
132733,
},
["Oil Toss"] = {
132734,
},
["Healing Orb"] = {
132742,
139249,
354341,
354343,
354344,
1241959,
1241969,
},
["Ancient Rite"] = {
132753,
},
["Darkmoon Hatchling"] = {
132783,
132784,
},
["Blacksmith Anvil"] = {
132772,
132774,
},
["Sharpened Blades"] = {
132775,
272913,
272916,
383341,
},
["Summon Rope Swing"] = {
132776,
132822,
132823,
132949,
132968,
132969,
141133,
142852,
142853,
142854,
142886,
142887,
142888,
},
["Jump Aboard"] = {
132786,
},
["Summon Net Climber"] = {
132787,
},
["Special Mixture"] = {
132790,
},
["Treasure Hunter"] = {
132791,
},
["Cannon Launch"] = {
132811,
132814,
141812,
142450,
142451,
142452,
142464,
},
["Summon Swift Wolf"] = {
132813,
},
["Carry Supplies"] = {
132816,
387871,
},
["Interrupt Passenger 1"] = {
132819,
},
["Rope Swing Smawh"] = {
132824,
},
["Rope Swing Leap"] = {
132825,
},
["Summon Rowboat"] = {
132828,
217902,
284776,
},
["Goblin Drop Pod"] = {
132933,
},
["Goblin Drop Pod Landed"] = {
132934,
},
["Three Quarter Circle Area Trigger"] = {
132937,
},
["Swashbuckling"] = {
132941,
132942,
141438,
},
["Summon Parrot"] = {
132944,
},
["Goblin Drill Boss Aura"] = {
132945,
},
["Sword in Mouth"] = {
132948,
},
["Quiver of Mining Picks"] = {
132954,
},
["Empty"] = {
294152,
325967,
},
["Accuracy Falloff"] = {
132978,
132979,
},
["Shot"] = {
132982,
132983,
183397,
191754,
206097,
},
["Summon Gas Bomb"] = {
132992,
},
["Domination Point Cannons"] = {
132994,
},
["Deploy Troop"] = {
132997,
},
["Sticky Bomb"] = {
191241,
391671,
},
["Goblin Call Down"] = {
133000,
},
["Summon Healing Ward"] = {
133006,
133007,
134595,
134662,
},
["Bomb Pack"] = {
133013,
283884,
},
["Conjure Unstable Mines"] = {
133015,
},
["Unstable Mine"] = {
133016,
133019,
},
["Protected by Unstable Mines"] = {
133018,
},
["Low Hurdle"] = {
133020,
},
["Launch Quest: Ancient's Fall (H)"] = {
133025,
},
["Launch Quest: End of an Elder (H)"] = {
133026,
},
["Launch Quest: Colossal Victory (H)"] = {
133027,
},
["Launch Quest: Ancient's Fall (A)"] = {
133028,
},
["Launch Quest: End of an Elder (A)"] = {
133029,
},
["Launch Quest: Colossal Victory (A)"] = {
133030,
},
["Player Farm - Summon Unstable Portal Shard"] = {
133039,
},
["Portal Shard Visual"] = {
133041,
},
["Stabilize Portal Shard"] = {
133043,
},
["Player Farm - Unstable Portal Shard Reset"] = {
133044,
},
["Saurok Swarm"] = {
133046,
133394,
},
["Summon Stasis Trap"] = {
133047,
},
["Stasis Trap"] = {
133051,
247637,
248224,
362892,
1294835,
1294839,
},
["Colossal Carapace"] = {
133058,
133060,
},
["Burst Fire"] = {
1268661,
},
["Save Horde Supplies"] = {
133061,
},
["Shatter Carapace"] = {
133064,
1318607,
1318613,
1318618,
},
["Shock Field"] = {
133065,
133150,
133159,
},
["Engineer/Sapper Kit"] = {
133067,
},
["Tri-Shot"] = {
133083,
},
["Two-Shot"] = {
133084,
},
["Paint Demolishers"] = {
133086,
},
["Beachhead Demolishers \"Tested\""] = {
133090,
},
["Player Farm - Summon Portal Shard"] = {
133094,
},
["Five-Shot"] = {
133095,
},
["Harvest Portal Shard"] = {
133106,
},
["Create Rock"] = {
133107,
},
["Rock Projectile to Explosion"] = {
133108,
},
["Autocannon"] = {
133111,
133113,
133114,
133116,
133117,
133148,
133149,
133153,
},
["Water Jets"] = {
221706,
},
["Haphazard Health Link"] = {
133124,
133125,
},
["Send Explosion Trigger to Nearby Rocks"] = {
133127,
133894,
},
["Distract-o-matic 9000 - Bone Visual"] = {
133128,
},
["Illusionist"] = {
133129,
},
["Trapped"] = {
133130,
133142,
133151,
181701,
225373,
251722,
272894,
285602,
287203,
287216,
287518,
289182,
307822,
329173,
330635,
332278,
334589,
360444,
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
429498,
453319,
453320,
453321,
453355,
1216466,
},
["Summon Krasari Elder"] = {
133132,
},
["Player Farm - Summon Stable Portal Shard"] = {
133134,
},
["Rain of Bombs"] = {
133135,
435465,
435468,
435469,
435557,
},
["Standby Mode"] = {
133136,
},
["Active"] = {
133137,
334099,
},
["Player Farm - Reverse Cast Summon Rift Stalker"] = {
133138,
},
["Player Farm - Summon Rift Stalker"] = {
133140,
},
["Healing Device Self Destruct"] = {
133141,
},
["Summon Ancient Bloodcrown Crane"] = {
133143,
},
["Distract-O-Matic 9000"] = {
133144,
},
["Distract-O-Matic 9000 Clean Up"] = {
133145,
},
["Full Mana"] = {
133146,
},
["Regeneration Field"] = {
133147,
},
["Summon Colossal Viseclaw"] = {
133152,
},
["Energy Shielding"] = {
133154,
},
["Gnome Slain"] = {
133155,
},
["Emergency Teleport"] = {
133161,
133162,
133264,
304941,
},
["Infiltrate Domination Point"] = {
133163,
},
["Burrow in to Domination Point"] = {
133164,
},
["Activate Device"] = {
133166,
391240,
},
["Burrowing"] = {
133168,
133356,
246863,
248962,
307349,
450155,
1277032,
1277034,
},
["Ultra-Tunneller Mk V"] = {
133170,
},
["Determined Shuffle"] = {
133171,
},
["Wounded Alliance Healing Tracker Proc"] = {
133175,
},
["Trap Crab Event (H)"] = {
133177,
},
["Trap Crab Event (A)"] = {
133180,
},
["Summon Siege-o-Matic 4000"] = {
133185,
},
["Siege-o-Matic 4000"] = {
133186,
},
["Shroud of Eyes"] = {
133192,
},
["Eye of Warding Transform"] = {
133193,
},
["Optic Blast"] = {
133195,
133198,
211776,
211778,
253640,
},
["Summon Epicus Maximus"] = {
133200,
},
["Cancel Shroud of Eyes Visual"] = {
133201,
},
["Pure Rock'n Roll"] = {
133202,
133203,
133204,
133205,
},
["Evil Glare"] = {
133206,
133207,
133208,
133210,
},
["Goblin Rocket Barrage"] = {
133212,
133225,
133226,
133228,
133229,
},
["Energy Beam"] = {
133214,
1216342,
1300375,
},
["Spawn Boss Emote"] = {
133217,
},
["Shroud Down Boss Emote"] = {
133218,
},
["Goblin Land Mines"] = {
133219,
133220,
133221,
133235,
},
["Destructolaser"] = {
133222,
133232,
133233,
133250,
234780,
1259725,
1259780,
},
["Goblin Device"] = {
133227,
},
["Player Farm - Unstable Portal Shard Complete"] = {
133239,
},
["Player Farm - Unstable Portal Shard Complete Script Cast"] = {
133241,
},
["Player Farm - Unstable Portal Shard Reset Script Cast"] = {
133242,
},
["Player Farm - Unstable Demon Ping"] = {
133243,
},
["Uploading Siege Data"] = {
133244,
},
["Configure Siege"] = {
133245,
133257,
133301,
133337,
},
["Call Down"] = {
133246,
133258,
238012,
238422,
238526,
},
["Orgrimmar Portal Shard"] = {
133247,
},
["Stand Variation 1 Loop"] = {
133252,
},
["Collision"] = {
133254,
133255,
234501,
1228292,
1247198,
},
["Hop Back"] = {
133256,
},
["Blue Crush"] = {
133262,
1279412,
},
["Stormwind Portal Shard"] = {
133266,
},
["Mortar Team Fire"] = {
133267,
133358,
133857,
},
["Summon Epicus Hologram"] = {
133269,
},
["Summon Charge Target"] = {
133270,
},
["Thunder Bluff Portal Shard"] = {
133271,
},
["Undercity Portal Shard"] = {
133272,
},
["Silvermoon Portal Shard"] = {
133273,
},
["Ironforge Portal Shard"] = {
133274,
},
["Darnassus Portal Shard"] = {
133275,
},
["Exodar Portal Shard"] = {
133276,
},
["Configure Siege - Clean Up"] = {
133280,
},
["Burrow Prep"] = {
133281,
},
["Mekkatorque Broadcast"] = {
133283,
},
["Burrow Complete"] = {
133284,
},
["Ping Jinyu"] = {
133285,
},
["Flames of Fallen Glory"] = {
133292,
},
["Breath of Fallen Glory"] = {
133290,
133310,
133334,
},
["Volatile Flames"] = {
133294,
133430,
133531,
134740,
},
["Clear Smoke From Queue"] = {
133295,
},
["Frenzied Riddoh"] = {
133296,
},
["Chat Bubble"] = {
133297,
140584,
140722,
140812,
156354,
206770,
211565,
382694,
382695,
383101,
384528,
394090,
394125,
394142,
},
["Shrink-Ray Aftermath"] = {
133306,
},
["Soldier Harness"] = {
133307,
},
["Jinyu Construction Progress"] = {
133311,
},
["Target Beam"] = {
133316,
},
["Periodic Construction Check"] = {
133317,
133850,
134087,
134568,
135262,
},
["Construction Bar Movement"] = {
133318,
133852,
134088,
134569,
135270,
},
["Bomb's Away"] = {
133329,
},
["Knockback Effect"] = {
133331,
},
["Shadowy Blast"] = {
443584,
},
["Summon Ba-bomb"] = {
133340,
133367,
},
["Eminent Kerplosion"] = {
133342,
},
["Vile Shock"] = {
133345,
},
["Terracotta Warden Death"] = {
133353,
},
["Enraging Flames"] = {
133359,
134717,
},
["Stackable Stag"] = {
133370,
136136,
},
["Cancel Tenwu Fight Aura"] = {
133374,
},
["Cancel Nurong Fight Aura"] = {
133375,
},
["Cancel Lao-Chin Fight Aura"] = {
133376,
},
["Power Overwhelming"] = {
133379,
197432,
221655,
221656,
237139,
282914,
329605,
329607,
342359,
351086,
351108,
387279,
422594,
1225802,
},
["Training Bell Pole Exit Exclusion Aura"] = {
133381,
},
["Well Supplied"] = {
133383,
134474,
134802,
134888,
},
["Infusing Power"] = {
133384,
},
["Peasant w/ Wood Flee"] = {
133389,
},
["Fleeing Peasant Wood Summon"] = {
133390,
},
["Woodpile Transform"] = {
133391,
},
["Well Supplied Bunny Report"] = {
133392,
134108,
134625,
},
["Powder Kegs"] = {
133393,
},
["Summon Power Crystals"] = {
133398,
133399,
133639,
133648,
},
["Clear Player Auras"] = {
133401,
},
["Destroy Horde Supplies"] = {
133402,
},
["Burning Supplies"] = {
133403,
},
["Horde Supplies"] = {
133404,
},
["Mechanics Spark"] = {
133405,
},
["Burn Supplies"] = {
263846,
},
["Summon Presence of the Crane"] = {
133409,
},
["Presence of the Crane"] = {
133410,
},
["Summon Presence of the Crab"] = {
133411,
},
["Presence of the Crab"] = {
133412,
},
["Summon Presence of the Tiger"] = {
133413,
},
["Presence of the Tiger"] = {
133414,
},
["Unstable Portal"] = {
133415,
133417,
133514,
133515,
133516,
133517,
207139,
226797,
255802,
255804,
},
["Refresh Purchasable Bonus"] = {
133416,
},
["Escape of Grunt Korkog"] = {
133419,
},
["Teleport to Lion's Landing"] = {
133420,
},
["Teleport to Goblin Camp"] = {
133421,
},
["Teleport to Skyfire"] = {
133422,
},
["Teleport to Domination Point"] = {
133423,
},
["Tar Spray"] = {
133424,
},
["Guardian's Light"] = {
133426,
},
["Enchant Test Finding Instant Procs"] = {
133429,
},
["Well Fed Bunny Report - JINYU"] = {
133431,
},
["Backpack Visual"] = {
133445,
141258,
189107,
219748,
243686,
344606,
},
["Cave Discovery Trigger"] = {
133453,
},
["Water Walking Area Trigger"] = {
133454,
},
["Horde Supremacy"] = {
133455,
},
["Alliance Supremacy"] = {
133456,
},
["Hero of Azeroth"] = {
133460,
},
["Crate Smash"] = {
133462,
},
["Summon Ghost"] = {
133465,
177813,
229050,
},
["Aura Prevention"] = {
133466,
},
["Revenge of the Departed"] = {
133467,
},
["Trade Prince Holoprojector"] = {
133469,
},
["Mogu Rune Powerup"] = {
133471,
},
["Flaming Spear Gun"] = {
133473,
},
["Flame Spear Impact"] = {
133474,
},
["Spawn Corrupted Swarmlings"] = {
133478,
133490,
},
["Transform Paratrooper Boss"] = {
133487,
},
["Banquet"] = {
133493,
},
["Reload Ammunition"] = {
133496,
},
["Jinyu Trap Attack - Boss Emote"] = {
133497,
},
["Dark Protection"] = {
133499,
133500,
263654,
270421,
},
["Transform Paratrooper"] = {
133503,
},
["Explodable Wyvern Plushie"] = {
133504,
},
["Molotoved!"] = {
133507,
},
["Fill Fel Bar"] = {
133509,
},
["Cancel Fel Bar"] = {
133510,
},
["Fel Infusion: Kill Credit"] = {
133511,
},
["Docks Sentry Point Tracker Aura"] = {
133512,
},
["Test Area Trigger"] = {
133518,
},
["Hired Mercenary"] = {
133519,
133520,
133521,
133522,
133523,
133524,
133525,
133718,
133719,
133720,
133721,
133722,
133723,
133724,
},
["Inspired Bunny Report"] = {
133526,
133930,
134117,
135420,
},
["Barracks Floor 2 Sentry Point Tracker Aura"] = {
133528,
},
["Precious Resource: Oil Leak"] = {
133529,
},
["Precious Resource Trigger"] = {
133534,
},
["Place Sentry"] = {
133536,
133543,
133544,
},
["Force Cast Attacker Summon"] = {
133537,
},
["Echoing Battle Shout"] = {
133540,
},
["Swiftblade's Nod"] = {
133541,
},
["Binding Elemental Oath"] = {
133545,
},
["Valor's Edge - Burning"] = {
133546,
},
["The Defiant - Burning"] = {
133547,
},
["Remove Mod Aura Vision"] = {
133549,
135487,
136974,
},
["Radius Marker"] = {
133550,
},
["Sabotage Powder Magazine"] = {
133552,
},
["Boat Targeting Dummy"] = {
133553,
},
["Periodic Boat Targetting Dummy Trigger"] = {
133554,
},
["Detonate Ship"] = {
133555,
},
["Teleport to Shrine of Two Moons"] = {
133560,
},
["Sha Eruption Targeting"] = {
133561,
133562,
},
["Teleport to Shrine of Seven Stars"] = {
133563,
},
["Teleport to Orgrimmar"] = {
133565,
135383,
148032,
148034,
192758,
208517,
473998,
},
["Torch Visual"] = {
133569,
},
["Beach Explosion"] = {
133571,
},
["Fill Fel: Forcecast"] = {
133578,
},
["Warboat Wake"] = {
133583,
},
["Cast Water Walking on Self"] = {
133589,
},
["Domination Point Banquet"] = {
133591,
},
["Gathering Iron"] = {
133599,
},
["Shanked"] = {
133600,
},
["Durumu Debuff 2B"] = {
133602,
},
["Six Barrel Shot"] = {
133604,
},
["Gathering Iron - Force Cast"] = {
133605,
},
["High-Explosive Bomb"] = {
133612,
274042,
283870,
283871,
283899,
},
["Cosmetic - Large Puff Of Smoke"] = {
133616,
},
["Spawn Corrupted Swarmling"] = {
133621,
},
["Trigger Nearby Eggs"] = {
133622,
},
["Anti-Air Sniper Fire"] = {
133623,
},
["Sniper Alerted"] = {
133624,
},
["If Flying, Alert Snipers"] = {
133625,
},
["Runnin' On Empty Trigger Gossip"] = {
133626,
},
["Trigger JINYU Trap: Master"] = {
133637,
},
["Jinyu Trap"] = {
133640,
133641,
133642,
133643,
133644,
133645,
},
["Missile Tracker"] = {
133646,
},
["Dooooooom!"] = {
133649,
133650,
},
["Crate Visual"] = {
133652,
},
["Trigger Driver to Throw Bomb"] = {
133657,
},
["Summon Bubble-Trap Vehicle"] = {
133659,
},
["Blood Pool Transform"] = {
133660,
},
["Blue Rays"] = {
133672,
133675,
134122,
136119,
139126,
},
["Silk Worm Tracks"] = {
133673,
133674,
},
["Self-Destruct!"] = {
133679,
},
["Trap Prevention Aura"] = {
133680,
},
["Hired Guard"] = {
133690,
133691,
133692,
133693,
133745,
133746,
133747,
133748,
134400,
134401,
134402,
134403,
203894,
},
["Summon Ambusher - Precious Resource"] = {
133699,
},
["Summon Ambusher - Runnin' On Empty"] = {
133701,
},
["Summon Mogu Rune"] = {
133706,
},
["Vol'jin Boat Trigger"] = {
133709,
133761,
},
["Flak Fire Impact"] = {
133710,
},
["Flak Fire"] = {
133711,
},
["Light Signal Fire"] = {
133712,
},
["Kill Ambusher"] = {
133715,
},
["Lion's Landing Banquet"] = {
133727,
},
["Infrared Light"] = {
133731,
133734,
134123,
136120,
139128,
},
["Bright Light"] = {
133737,
133740,
134124,
136121,
139129,
260475,
},
["Investigation"] = {
133749,
133750,
272251,
272253,
272254,
},
["Hard Stare"] = {
133765,
},
["Arterial Cut"] = {
133768,
},
["Marker Dummy Aura"] = {
133773,
},
["Disintegration Beam"] = {
133775,
133776,
133778,
136316,
136317,
136318,
1215517,
},
["Lingering Gaze"] = {
133792,
134626,
138467,
194942,
194946,
196460,
196502,
196503,
196504,
201395,
201396,
392193,
},
["Summon Visages"] = {
133797,
},
["Ping Gnomes"] = {
133799,
},
["Heavy Metal"] = {
133800,
134955,
135078,
},
["Death Nova"] = {
318900,
},
["Burn Banner"] = {
133805,
255736,
},
["Mercury Splash"] = {
133810,
},
["Proximity Burst"] = {
133811,
},
["Summon Paratrooper"] = {
133812,
136188,
},
["Summon Serpent Trap"] = {
133814,
},
["Summon Goob Assistant"] = {
133815,
133862,
},
["Quicksilver"] = {
133816,
197479,
197481,
},
["Devastating Smash"] = {
133817,
133819,
133820,
356306,
},
["Toss Lumber"] = {
133818,
},
["Stack 'Em High! - Quest Credit"] = {
133821,
},
["Stack 'Em High - Goob Carrying Lumber - 1"] = {
133824,
},
["Cone"] = {
133827,
133828,
133829,
1213927,
},
["Visage Tracker"] = {
133835,
},
["[DND] Wolf Elite Visual"] = {
133836,
},
["Stack 'Em High - Goob Carrying Lumber - 2"] = {
133842,
},
["Stack 'Em High - Goob Carrying Lumber - 3"] = {
133846,
},
["Stack 'Em High - Goob Carrying Lumber - 4"] = {
133848,
},
["GNOME Construction Progress"] = {
133849,
},
["Stack 'Em High - Goob Carrying Lumber - 5"] = {
133851,
},
["Stack 'Em High - Goob Carrying Lumber - 6"] = {
133853,
},
["Stack 'Em High - Goob Carrying Lumber - 7"] = {
133854,
},
["Stack 'Em High - Goob Carrying Lumber - 8"] = {
133855,
},
["Stack 'Em High - Goob Carrying Lumber - 9"] = {
133856,
},
["Harden Skin Check"] = {
133861,
},
["Abandon \"Stack 'Em High\" Clean Up"] = {
133863,
},
["\"Stack 'Em High\" - Completion Trigger"] = {
133864,
},
["Harden Skin Cancel"] = {
133865,
},
["Well Fed Bunny Report - GNOME"] = {
133866,
},
["Stack 'Em High - Completion Trigger"] = {
133867,
},
["Force Cast - Stack 'Em High - Completion Trigger"] = {
133868,
},
["Stack 'Em High - Completion Trigger to Trixel"] = {
133871,
},
["Force Cast - Stack 'Em High - Completion Trigger to Quickchop"] = {
133872,
},
["Lumber Collection Tracking Complete"] = {
133873,
},
["Well Lubricated"] = {
133876,
135075,
},
["Well Lubricated Bunny Report"] = {
133877,
},
["Collect Snake Oil"] = {
133878,
},
["Dress Vile Rat"] = {
133881,
},
["Gnomish Mechanoblaster"] = {
133882,
133885,
133886,
133934,
133935,
},
["Burning Ship"] = {
133884,
222247,
},
["Protection Field"] = {
303048,
331315,
331322,
331344,
},
["Fires of Fury"] = {
133893,
},
["Work Dust"] = {
133906,
},
["Gadget Transform"] = {
133907,
},
["Gas Bomb Enabler"] = {
133914,
},
["Summon Alliance Supply Drop"] = {
133921,
},
["Bombs!"] = {
277459,
},
["Gnome Trap Attack - Boss Emote"] = {
133924,
},
["Goblin Carrying Lumber"] = {
133927,
},
["Deploy Bomb-bot"] = {
133932,
},
["So Sneaky"] = {
133936,
},
["\"New\" and \"Improved\" Infrared Heat Focals"] = {
133938,
},
["Remove Goggles Aura"] = {
133940,
},
["Trigger GNOME Trap: Master"] = {
133947,
},
["GNOME Trap"] = {
133948,
133949,
133950,
133951,
133952,
133953,
},
["Cackleberried"] = {
133956,
},
["Orc Explosion"] = {
133959,
},
["Short Circuit!"] = {
133961,
},
["Force Cast - Explode the Machine"] = {
133962,
},
["Swap Weapon"] = {
133966,
},
["Inherit Vehicle's Threat List"] = {
133967,
},
["Bomber"] = {
133968,
277255,
},
["Shell Block"] = {
133971,
140054,
},
["Goremaw Spawned - Boss Emote"] = {
133972,
},
["Morian Spawned - Boss Emote"] = {
133973,
},
["Spinning Shell"] = {
133974,
134011,
140443,
},
["Jade Cleave"] = {
133976,
},
["Soldier Area Trigger"] = {
133978,
},
["Blasting Cap"] = {
133979,
},
["Blasting Cap Explosion"] = {
133980,
},
["Cleansing Touch"] = {
133985,
},
["Dyamite Explosion"] = {
133986,
257863,
},
["Undo Sha Transform FX Right Arm"] = {
133987,
},
["Threat to All Players"] = {
133988,
391639,
},
["Undo Sha Transform FX Left Arm"] = {
133995,
},
["You Don't Look So Good..."] = {
133996,
},
["Igniting Cart"] = {
133999,
},
["Varian Interact Spell"] = {
134009,
},
["Summon Dark Spawn"] = {
134014,
},
["Jinyu Trap COMPLETION SPELL"] = {
134015,
},
["Gnome Trap COMPLETION SPELL"] = {
134016,
},
["Pandaren Trap COMPLETION SPELL"] = {
134017,
},
["Night Elf Trap COMPLETION SPELL"] = {
134018,
},
["Dwarf Trap COMPLETION SPELL"] = {
134019,
},
["Human Trap COMPLETION SPELL"] = {
134020,
},
["Aerial Bombardment"] = {
134021,
338695,
338696,
},
["Mortar Controller Aura"] = {
134022,
},
["Sumon Bat"] = {
134027,
},
["Kick Shell"] = {
134031,
134073,
},
["The Might of the Warchief: Gro'tash Kill Credit"] = {
134041,
},
["The Might of the Warchief: Trigger Garrosh - Gro'tash Found"] = {
134042,
},
["The Might of the Warchief: Trigger Garrosh - Grizzle Found"] = {
134043,
},
["Brew Rage"] = {
134045,
},
["Summon Aid of the Tempest"] = {
134047,
},
["The Might of the Warchief: Grizzle Kill Credit"] = {
134049,
},
["Brew Speed"] = {
134050,
},
["Forcecast Ride the Tempest"] = {
134051,
},
["Brew Defense"] = {
134052,
},
["Darnassus Invader"] = {
134053,
},
["The Horde is Family - Abandon"] = {
134054,
134669,
},
["Sunreavers' Portal-Charm"] = {
134055,
},
["Call of the Tempest"] = {
134060,
},
["Ping Dwarves"] = {
134063,
},
["The Might of the Warchief: Summon Garrosh Guardian"] = {
134064,
},
["Hydra Boss Status Checker"] = {
134065,
},
["The Might of the Warchief: Trigger Gro'tash Salute"] = {
134067,
},
["The Might of the Warchief: Trigger Grizzle 01"] = {
134068,
},
["The Might of the Warchief: Trigger Grizzle 02"] = {
134069,
},
["Head Dead"] = {
134072,
134095,
},
["Stealing the Bells Phase"] = {
134074,
},
["Quick Teleport"] = {
134075,
},
["Darnassus Invasion: Credit"] = {
134076,
},
["Acupuncture"] = {
134077,
},
["The Might of the Warchief: Summon Garrosh Guardian Nearby"] = {
134078,
},
["Horde Safety Bubble Phase"] = {
134079,
},
["See Acupuncture"] = {
134081,
},
["Domination Point: Horde Landing Cinematic [UNUSED]"] = {
134082,
},
["Domination Point: Teleport and Phase Update"] = {
134083,
},
["Spirit Binding"] = {
134084,
263141,
},
["Cosmetic - Crystalsong Sparkles (1.25)"] = {
134085,
},
["Dwarf Construction Progress"] = {
134086,
},
["Meet the Scout: Garrosh Lands"] = {
134089,
136170,
},
["Shell Concussion"] = {
134091,
134092,
136431,
},
["Supply Food"] = {
134093,
},
["Solving the Problem"] = {
134096,
},
["Well Fed Bunny Report - DWARF"] = {
134097,
},
["Destroy Meaty Haunch"] = {
134098,
},
["Destroy Battle Rations"] = {
134100,
},
["Supply Wood"] = {
134103,
},
["Destroy Brittle Root"] = {
134105,
},
["Detected Pulse"] = {
134109,
},
["Searching for Intruders"] = {
134110,
},
["Bubble Trap Death Aura"] = {
134114,
},
["Dwarf Trap Attack - Boss Emote"] = {
134115,
},
["Shield Channel Point State"] = {
134121,
},
["Lion's Landing Commission"] = {
134125,
},
["Domination Point Commission"] = {
134126,
},
["Horde Combatant"] = {
134127,
},
["Alliance Combatant"] = {
134128,
},
["Overridden Excavationbot"] = {
134130,
},
["Horde Banners"] = {
134131,
},
["Rodent Crate"] = {
134132,
134137,
},
["Obelisk of Deception"] = {
134133,
134138,
},
["Mind Vision Altar"] = {
134134,
134139,
},
["Overridden Excavationbots"] = {
134135,
134140,
},
["Alliance Banners"] = {
134136,
},
["Airship Teleport"] = {
134152,
},
["Supply Ammunition"] = {
134153,
267561,
},
["Loaded for Bear"] = {
134160,
},
["Destroy Unexploded Cannonball"] = {
134161,
},
["Loaded for Bear Bunny Report"] = {
134162,
},
["Boat Teleport"] = {
134163,
361030,
387780,
},
["Cluster Shot"] = {
134164,
246140,
246148,
246151,
248730,
268081,
268082,
},
["Wild"] = {
134165,
134166,
134167,
134168,
134184,
134185,
134213,
134215,
},
["Disintegration Beam Precast"] = {
134169,
},
["Volley Effect"] = {
134170,
},
["Summon Main Fire Head"] = {
134176,
},
["Summon Main Frost Head"] = {
134177,
},
["Summon Main Poison Head"] = {
134178,
},
["Summon Main Arcane Head"] = {
134179,
},
["Behold! The Metal Brew!"] = {
134180,
},
["Create Sunreaver Mana Mine Area Trigger"] = {
134182,
},
["Sunreaver Mana Mine Poke Trigger"] = {
134183,
},
["Flying Monkey Kick"] = {
134187,
},
["Head Location Reserved"] = {
134189,
},
["Trigger DWARF Trap: Master"] = {
134190,
},
["DWARF Trap"] = {
134191,
134192,
134193,
134194,
134195,
134196,
},
["Head Move"] = {
134197,
},
["Ping Cannon 01"] = {
134198,
},
["Ping Cannon 02"] = {
134199,
},
["Ping Cannon 03"] = {
134200,
},
["Ping Cannon 00"] = {
134201,
},
["Trusted by the Ashtongue"] = {
134206,
},
["Memory of the Reliquary"] = {
134210,
},
["Spawn the Reliquary"] = {
134211,
},
["Deaggro > 60yds"] = {
134218,
153565,
326652,
326653,
},
["Head Front"] = {
134221,
},
["Summon Anduin 1"] = {
134222,
},
["Hopping Gost Summon Visuals"] = {
134226,
},
["Summon Hopping Ghost"] = {
134227,
},
["Kill Credit: Anduin Escort"] = {
134228,
},
["Despawn Spirit Summon Bunnies"] = {
134231,
},
["Blue Beam Precast"] = {
134236,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Meng-do's Fury"] = {
134240,
},
["Gen-li's Insight"] = {
134241,
},
["Champion's Jealousy"] = {
134242,
},
["Wild Teleportation"] = {
134243,
},
["Thundrous Sweep"] = {
134249,
},
["Jump to target"] = {
134253,
140575,
},
["Summon the Metal Brewmaster"] = {
134254,
},
["Slimed"] = {
134255,
1315378,
153413,
228650,
336415,
411117,
445811,
},
["Summon Feed Pool"] = {
134259,
139020,
139285,
139286,
140578,
},
["Feel the Flavor"] = {
134261,
134262,
},
["Keg of Fellowship"] = {
134263,
},
["Test Current Location"] = {
134264,
},
["Hozen Ride Swing"] = {
134275,
},
["Kill Credit: The Monkey King"] = {
134276,
},
["Destroy All Punder"] = {
134278,
},
["Appraisal"] = {
134280,
},
["Fragrant Perfume"] = {
134281,
},
["Cheap Cologne"] = {
134282,
},
["Expensive Ruby"] = {
134283,
},
["Sparkling Sapphire"] = {
134284,
},
["Jade Kitten"] = {
134285,
},
["Ruby Necklace"] = {
134286,
},
["Spellstone Necklace"] = {
134287,
},
["Diamond Ring"] = {
134288,
137372,
},
["Ruby Ring"] = {
134289,
},
["Gold Ring"] = {
134290,
},
["Small Pile of Gold"] = {
134291,
},
["Large Pile of Gold"] = {
134292,
},
["Golden Goblet"] = {
134293,
},
["High Elf Statue"] = {
134294,
},
["Golden Potion"] = {
134295,
},
["Golden Platter"] = {
134296,
},
["Yarn"] = {
134297,
},
["Family Jewels"] = {
134298,
},
["Ornate Portrait"] = {
134300,
},
["Rope Bindings"] = {
134301,
},
["Ancient Orc Shield"] = {
134302,
},
["Runeblade"] = {
134303,
337680,
338469,
},
["Ray of Frost"] = {
134315,
134318,
134319,
134984,
},
["Ping My Summoner"] = {
134317,
},
["Morph"] = {
134322,
173339,
174008,
174009,
290742,
},
["Plunder!"] = {
134323,
},
["Incubated"] = {
134335,
134347,
},
["Open Chest"] = {
320060,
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
["Drop Feathers"] = {
134338,
140016,
},
["Daedalian Wings"] = {
134339,
140014,
},
["Interrupted"] = {
134340,
},
["Icy Ground"] = {
139875,
139877,
385169,
388175,
394783,
395317,
},
["Akama's Trust"] = {
134342,
},
["Acid Glob"] = {
134344,
},
["Spawn - Ride Demon Creator Vehicle"] = {
134348,
},
["Nether Bomb"] = {
134350,
},
["Rockfall"] = {
442092,
442102,
442103,
442116,
442166,
462947,
462948,
462949,
463890,
463892,
463893,
463896,
1219236,
},
["Talon Rake"] = {
134366,
163716,
203800,
251176,
259374,
264681,
270331,
271145,
311109,
317077,
330815,
331045,
331072,
340016,
384366,
1232354,
1264398,
},
["Down Draft"] = {
134370,
199345,
199348,
199351,
214342,
},
["Dwarf Trap Complete - Boss Emote"] = {
134371,
},
["Prime"] = {
134374,
},
["Caw"] = {
134375,
311130,
311131,
311132,
138923,
138926,
152360,
},
["Quills"] = {
134380,
134381,
138052,
138620,
138638,
138639,
138650,
140801,
140934,
158540,
158542,
158564,
158567,
311110,
311112,
311117,
330699,
330702,
},
["Oil Baron"] = {
134382,
},
["Mogu's Command"] = {
134383,
134934,
},
["Snickleblaster"] = {
134384,
},
["Snickleblaster - Summon"] = {
134386,
},
["Horde Exit Plane Teleport"] = {
134388,
},
["Cinder"] = {
134390,
},
["Slime Trail"] = {
134397,
142466,
196238,
363080,
363084,
364004,
399692,
412424,
441855,
441856,
446252,
1246981,
},
["Cinder Trigger"] = {
134406,
134629,
},
["Ray of Frost Trigger"] = {
134407,
134630,
},
["Acid Rain Trigger"] = {
134408,
134631,
},
["Nether Bomb Trigger"] = {
134409,
134632,
},
["Permanent Feign Death (Death Var 1 Anim Kit + Stun)"] = {
134413,
},
["Abrasive Radula"] = {
134414,
},
["Devoured"] = {
134415,
150983,
180018,
236014,
236066,
412422,
1232272,
1234344,
1247180,
1276292,
},
["Jade Shatter"] = {
134416,
},
["Release the Monkey King"] = {
134417,
134418,
},
["Hunter's Mark Green"] = {
134419,
},
["Fight the Jade Warlord"] = {
134420,
},
["Summon Genn Greymane"] = {
134435,
197648,
},
["Summon Farseer Nobundo"] = {
134436,
217895,
},
["Summon Tyrande Whisperwind"] = {
134437,
},
["Summon Jaina Proudmoore"] = {
134438,
},
["Force Cast Summon Farseer Nobundo"] = {
134441,
},
["Force Cast Summon Genn Greymane"] = {
134442,
},
["Force Cast Summon Jaina Proudmoore"] = {
134443,
},
["Force Cast Summon Tyrande Whisperwind"] = {
134444,
},
["Force Cast Summon Sha"] = {
134445,
},
["Larva Spawn"] = {
134446,
},
["Shifting Doom"] = {
134452,
},
["Summon King Varian"] = {
134468,
},
["Force Cast Summon King Varian"] = {
134469,
},
["Luciferase"] = {
134470,
},
["Ping Pandaren"] = {
134471,
},
["Loaded For Bear"] = {
134479,
},
["Abandon Heart Of The Alliance"] = {
134480,
},
["Corpse Spider Spawn"] = {
134481,
},
["Corpse Spider Web Spawn"] = {
134483,
},
["Complete Heart Of The Alliance"] = {
134493,
},
["Head Recently Cast"] = {
134500,
},
["Head Trigger Cast"] = {
134507,
},
["Perfect Aquatic Battle-Stone"] = {
134508,
},
["Sha Stasis"] = {
134511,
},
["Perfect Beast Battle-Stone"] = {
134512,
},
["Sha Spawner"] = {
134513,
},
["Perfect Critter Battle-Stone"] = {
134514,
},
["Perfect Dragonkin Battle-Stone"] = {
134515,
},
["Perfect Elemental Battle-Stone"] = {
134516,
},
["Perfect Flying Battle-Stone"] = {
134517,
},
["Perfect Humanoid Battle-Stone"] = {
134518,
},
["Perfect Magic Battle-Stone"] = {
134519,
},
["Perfect Mechanical Battle-Stone"] = {
134520,
},
["Perfect Undead Battle-Stone"] = {
134521,
},
["Dressed to Kill"] = {
134522,
222256,
},
["Ambient Corpse Spider Spawn"] = {
134523,
},
["Ambient Corpse Anchor Spawn"] = {
134529,
218079,
},
["Web Thread"] = {
134531,
192703,
218072,
218203,
},
["Pure Emotion"] = {
134533,
},
["Rageful Spirit"] = {
134534,
},
["Slippy"] = {
134536,
142753,
229141,
},
["Bomb Marker"] = {
134541,
},
["Hellscream's Warcry"] = {
134542,
},
["Ruins Portal Click"] = {
134550,
},
["Spawn Conversation Stalker"] = {
134553,
134575,
135777,
},
["Party Trigger"] = {
134557,
},
["Blingtron Music"] = {
134558,
134559,
},
["Summon Lor'themar Speech"] = {
134560,
},
["Cancel Lor'themar Speech"] = {
134561,
},
["Sparkrocket Portal Click"] = {
134562,
},
["Brawler's Purse"] = {
134565,
},
["Bulging Brawler's Purse"] = {
134566,
},
["Pandaren Construction Progress"] = {
134567,
},
["Memory of the Summit"] = {
134574,
},
["Icewall Spawn Spell"] = {
134576,
137361,
},
["Lion's Landing Defense Skybox"] = {
134578,
},
["Distance Tracker"] = {
134579,
},
["5.1 Intro Quest - Horde"] = {
134582,
},
["5.1 Intro Quest - Alliance"] = {
134583,
},
["Emotional Barrier"] = {
134584,
},
["Bipsi's Gloves"] = {
134585,
},
["End Ice Wall"] = {
134586,
},
["S.H.A.R.K. Kit"] = {
134590,
},
["Summon Conversation Stalker"] = {
134606,
135907,
146318,
147225,
148024,
149898,
151368,
151960,
151961,
154880,
155765,
163818,
165054,
165063,
169046,
},
["Abandon \"The Path Less Traveled\" Clean Up"] = {
134607,
},
["Enter the Black Temple"] = {
134608,
},
["Fran/Riddoh Slain"] = {
134612,
},
["Cold"] = {
134614,
},
["Warm"] = {
134615,
149880,
},
["Hot"] = {
134616,
400746,
},
["The Fate of Dalaran"] = {
134617,
},
["The Fate of Dalaran - Credit"] = {
134618,
},
["Vehicle Setup"] = {
134620,
},
["Well Fed Bunny Report - PANDAREN"] = {
134622,
},
["Tough Luck"] = {
134624,
},
["Portal Effect: Lion's Landing"] = {
134627,
},
["+10% Battle Pet XP"] = {
134635,
},
["Summon Arcane Anomaly"] = {
134638,
1230132,
},
["Hair of the Dog"] = {
134642,
134701,
},
["Destroy Misplaced Keg"] = {
134643,
},
["Perfect Battle-Stone"] = {
134645,
},
["Burning Cinders"] = {
134756,
134758,
136330,
162476,
162477,
},
["Anomaly Visual"] = {
134649,
},
["Shield Waller"] = {
134650,
},
["Lion's Landing: Teleport and Phase Update"] = {
134652,
},
["Lion's Landing: Cinematic Aura"] = {
134653,
},
["Detected (Sound)"] = {
134654,
},
["Destroy Krasari Iron"] = {
134655,
},
["Scanning"] = {
134656,
210986,
292458,
292472,
304887,
319053,
319090,
411566,
438513,
1243306,
},
["Hair of the Dog Bunny Report"] = {
134657,
},
["Found Enemy"] = {
134659,
},
["Depositing Liquid Fire"] = {
134661,
},
["Collect Liquid Fire"] = {
134663,
},
["Gnawed Upon"] = {
134668,
},
["Cauldron Deposit Check"] = {
134670,
134922,
},
["Create Sentry"] = {
134671,
},
["Summon Sha - Random - Master"] = {
134672,
},
["Summon Large Sha"] = {
134675,
},
["Destroy Liquid Fire"] = {
134676,
},
["Summon Sentry"] = {
134677,
292402,
302473,
339631,
339641,
},
["Supply Metal"] = {
134680,
},
["Depositing Jungle Hops"] = {
134681,
},
["Destroy Jungle Hops"] = {
134682,
},
["Summon Soulbreaker"] = {
134683,
},
["Forcecast Summon Soulbreaker"] = {
134685,
},
["Depositing Spirit-Kissed Water"] = {
134686,
},
["Destroy Spirit-Kissed Water"] = {
134687,
},
["Devastating Blow"] = {
134688,
185509,
204235,
421865,
421867,
},
["Lucid"] = {
134689,
134700,
134746,
},
["Nodded Off"] = {
134690,
134702,
134747,
},
["Ray of Frost Area Trigger"] = {
134692,
},
["Wake Pandaren"] = {
134695,
},
["Wake Pandaren Effect"] = {
134696,
134855,
},
["Milking"] = {
134697,
},
["Create Fresh Yak's Milk"] = {
134698,
},
["Brewing Visual"] = {
134703,
},
["Pandaren Trap ASLEEP - Boss Emote"] = {
134704,
},
["Financial Support: Hero"] = {
134719,
},
["Financial Support: Monster"] = {
134720,
},
["Vested Interest"] = {
134723,
},
["Financier's Recompense"] = {
134724,
134725,
},
["Battle Fatigue"] = {
134732,
206868,
207650,
},
["Kor'kron Disguise"] = {
134733,
134736,
141892,
141893,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Pick Charge Target Summon Dest"] = {
134737,
},
["Earthliving Seed"] = {
134743,
134745,
},
["Earthliving Flourish"] = {
134748,
},
["Zandalari Spell Focus Cosmetic"] = {
134749,
},
["Near Cone Slice"] = {
134751,
196308,
},
["Near Mid Cone Slice"] = {
134752,
196309,
},
["Mid Cone Slice"] = {
134753,
196310,
},
["Far Mid Cone Slice"] = {
134754,
196311,
},
["Eye Sore"] = {
203064,
203065,
203066,
203067,
203068,
203069,
203070,
203071,
203072,
203073,
203074,
203075,
203076,
203077,
203079,
229954,
247332,
247358,
247360,
253703,
},
["Eye Sentry Pattern"] = {
134757,
196303,
},
["Proc Test"] = {
134760,
381462,
},
["Begin Day E Questing"] = {
134764,
},
["Soulbreaker Clean-Up"] = {
134765,
},
["Weapons Available"] = {
134766,
},
["Mortal Throw"] = {
134771,
},
["Begin Day E Questing pt. 2"] = {
134773,
},
["Drain"] = {
134776,
180424,
180445,
180446,
187340,
202706,
202707,
202716,
202717,
222488,
247742,
266173,
267237,
326079,
329085,
339460,
},
["Devastating Thrust"] = {
134777,
},
["Begin Day E Questing pt. 3"] = {
134783,
},
["Izu's Ravens"] = {
134784,
134785,
},
["Cracking Blow"] = {
134788,
147674,
244882,
254317,
},
["Fallen Kin"] = {
134789,
},
["Feathered Fury"] = {
134790,
},
["Orestes Guardian Aura"] = {
134792,
},
["Aenea Guardian Aura"] = {
134793,
},
["Disorienting Shriek"] = {
134795,
},
["Rallying Cry of King Varian Wrynn"] = {
134796,
},
["Banner of King Varian Wrynn"] = {
134797,
},
["A King Among Men: Summon Varian Guardian"] = {
134798,
},
["A King Among Men: Summon Varian Guardian Nearby"] = {
134799,
},
["Electrical Conduit"] = {
134800,
134803,
},
["Begin Day E Questing pt. 4"] = {
134801,
},
["Swarm Mentality"] = {
134805,
},
["Tower Test"] = {
134807,
},
["Radius Marker (and Bomb)"] = {
134809,
},
["Far Cone Slice"] = {
134814,
196312,
},
["A King Among Men: Trigger Varian - Troteman Found"] = {
134817,
136025,
},
["A King Among Men: Trigger Varian - Hilda Found"] = {
134818,
},
["Discharged Energy"] = {
134820,
},
["Knockdown Kick"] = {
134823,
189467,
197251,
214989,
},
["Discharge Visual"] = {
134824,
134825,
134827,
},
["AK Test"] = {
134830,
},
["Iron Fisted"] = {
134833,
134859,
},
["Iron Fisted Bunny Report"] = {
134834,
},
["Swarm Mentality Hidden Periodic Trigger Buff"] = {
134835,
},
["Swarm Mentality Creature Counter Hidden Spell"] = {
134836,
},
["A King Among Men: Troteman Kill Credit"] = {
134837,
},
["A King Among Men: Trigger Troteman 01"] = {
134838,
},
["A King Among Men: Trigger Troteman 02"] = {
134839,
},
["A King Among Men: Hilda Kill Credit"] = {
134840,
},
["A King Among Men: Trigger Hilda 01"] = {
134842,
},
["Energy Drain + Meter Visual"] = {
134843,
},
["A King Among Men: Trigger Hilda 02"] = {
134844,
},
["A King Among Men: Trigger Hilda 03"] = {
134845,
},
["A King Among Men: Trigger Hilda 04"] = {
134846,
},
["Party Mechanimal"] = {
134847,
},
["Strange Energy"] = {
134850,
146427,
165313,
},
["Cloud Mount"] = {
134854,
},
["Zandalari Warcry"] = {
134856,
},
["Kill Credit: Rommath"] = {
134861,
},
["Kill Credit: Aethas"] = {
134862,
},
["Belly Blast"] = {
134864,
134872,
},
["Memory Wine Scene"] = {
134866,
},
["Succumbing to Emotions"] = {
134867,
},
["Memory Wine Scene: Dummy Aura"] = {
134869,
},
["Pacivity"] = {
134875,
},
["Start Surveillance"] = {
134877,
},
["Surveillance"] = {
134879,
},
["Reverse Sha Channeling"] = {
134880,
135844,
},
["Boss Emote - Use Disguise"] = {
134881,
},
["Blast-Brewed"] = {
134884,
},
["Dragon Cannon Fire"] = {
134890,
},
["Trigger PANDAREN Trap: Master"] = {
134899,
},
["PANDAREN Trap"] = {
134901,
134902,
134903,
134904,
134905,
134906,
},
["Leave the Faire!"] = {
134908,
},
["Guard Area Trigger"] = {
134909,
},
["MEATBALL MAD!"] = {
134911,
},
["Summon Belly Mage"] = {
134914,
},
["Brew Pool"] = {
134918,
},
["Quake Stomp"] = {
134920,
},
["Destroy Snake Oil"] = {
134924,
},
["Iron Qon Spear"] = {
134927,
},
["Darkmoon Strider"] = {
134931,
},
["Don't Trigger Again"] = {
134939,
},
["Mr. Bigglesworth Frost Aura"] = {
134940,
},
["Ping Garrosh"] = {
134942,
168783,
},
["Howling Winds"] = {
143929,
143937,
288099,
289861,
289866,
341355,
341459,
341509,
},
["Sha Grasp"] = {
134948,
},
["Shan Kien vs. Player Reverse Sha Channeling"] = {
134949,
},
["Summon Garrosh Hellscream"] = {
134951,
},
["Supply Heavy Metal"] = {
134952,
},
["Heavy Metal Bunny Report"] = {
134957,
},
["Ping Garrosh - Reaction"] = {
134960,
},
["Garrosh Smells You Area Trigger"] = {
134961,
},
["Garrosh Leap"] = {
134968,
},
["Arcane Assistance"] = {
134969,
},
["Cosmetic - Heroic Leap Effect"] = {
134971,
},
["Absolute Certitude"] = {
134976,
135080,
},
["Voice of the Gods Scene: Init"] = {
134978,
},
["Voice of the Gods Scene: Dummy Aura"] = {
134979,
},
["Voice of the Gods Scene"] = {
134980,
},
["Meet the Scout: Varian Lands"] = {
134985,
},
["A King Among Men: Trigger Lynna Salute"] = {
134988,
},
["Meet the Scout: Summon Hilda Actor"] = {
134996,
},
["The Nose Knows"] = {
134997,
},
["Three-Quarters Pie"] = {
134999,
196307,
},
["Ray of Frost Cleanup"] = {
135010,
},
["Ping Nero"] = {
135012,
},
["Jade Warlord Defeated"] = {
135013,
},
["Garrosh Kick"] = {
135020,
},
["Agent Townsley Credit"] = {
135021,
},
["Summon Lor'themar"] = {
135024,
135204,
282535,
282536,
298486,
301779,
301780,
},
["Clear Shan Kien Aura"] = {
135028,
},
["Summon Dog"] = {
135037,
314487,
314496,
},
["Wearing A Rose"] = {
135038,
},
["Handsome Flower"] = {
135040,
},
["Wearing Glasses"] = {
135041,
},
["Wearing A Silly Hat"] = {
135042,
},
["Summon Party Machine"] = {
135043,
},
["Ping \"To Catch A Spy\" Actors - 1"] = {
135044,
},
["Ping \"To Catch A Spy\" Actors - 2"] = {
135045,
},
["Ping \"To Catch A Spy\" Actors - 3"] = {
135046,
},
["Ping \"To Catch A Spy\" Actors - 4"] = {
135047,
},
["Ping \"To Catch A Spy\" Actors - 5"] = {
135048,
},
["Ping \"To Catch A Spy\" Actors - 6"] = {
135049,
},
["See the Monkey King"] = {
135050,
},
["Prisoner Chains"] = {
135051,
},
["The King's Chair"] = {
135054,
},
["The Handle"] = {
135055,
},
["Interdimensional Hop"] = {
135056,
},
["Assemble the Mallet"] = {
135057,
},
["Kick!"] = {
135062,
},
["Take Drink - Mogu Melon twist"] = {
135063,
},
["Take Drink - Rusty Dagger"] = {
135064,
},
["Take Drink - Pink Marmot"] = {
135065,
},
["Create Drink - Pink Marmot"] = {
135066,
},
["Create Drink - Rusty Dagger"] = {
135067,
},
["Create Drink - Mogu Melon Twist"] = {
135068,
},
["Find Connelly - Kill Credit"] = {
135069,
},
["Summon Connelly"] = {
135070,
},
["Alliance Exit Plane Teleport"] = {
135071,
},
["V.I.P. Lounge Invitation"] = {
135072,
},
["The Harmonic Mallet"] = {
135087,
},
["The Harmonic Mallet - Clean-up"] = {
135089,
},
["Thunderstruck"] = {
135091,
135098,
199042,
199045,
213913,
217383,
217384,
255817,
257516,
284149,
1235657,
1242210,
1242356,
1242419,
},
["Ancient Pandaren Blessing"] = {
135094,
},
["Darnassus Dome Edge FX"] = {
135099,
},
["Drain the Weak"] = {
135101,
135102,
135103,
},
["Disarm Self"] = {
135104,
140569,
189017,
197795,
334662,
},
["Flame Bomb"] = {
217113,
},
["Draw Spear"] = {
135111,
},
["Summon Sha from Energized Iron pt. 1"] = {
135113,
},
["Summon Sha from Rock pt. 2"] = {
135117,
},
["Summon Ore from Energized Iron pt. 3"] = {
135122,
},
["Summon Ore from Energized Iron pt. 2"] = {
135123,
},
["Ruby Shards Visual"] = {
135125,
},
["Summon Rommath"] = {
135127,
135128,
135130,
135131,
135192,
135195,
135202,
},
["Mage Hand"] = {
135129,
135173,
135174,
135177,
},
["Bolstered Ego"] = {
135137,
},
["Crashing Thunder"] = {
135143,
135151,
436707,
},
["Dead Zone"] = {
137230,
},
["Playing Dirty"] = {
135152,
},
["Cannonball Spin"] = {
135154,
135160,
},
["Ride Segacedi"] = {
135155,
},
["Stealth Field"] = {
135157,
},
["Anim Replacement - Swim to Fall"] = {
135159,
},
["Divine Bell Completion Phase"] = {
135165,
135167,
135231,
135232,
},
["Sound the Alarm"] = {
135166,
179822,
195349,
262483,
},
["The Divine Bell - Alliance Scene"] = {
135169,
},
["Jaina's Teleport"] = {
135170,
},
["Throw Books"] = {
135171,
},
["Jaina's Teleport Aura"] = {
135172,
},
["Throw Swords"] = {
135178,
},
["Summon Image"] = {
135179,
135180,
135181,
135182,
135183,
135184,
135185,
135186,
135187,
135188,
135189,
135190,
},
["Silver Lightning"] = {
135193,
},
["Teleport to Sewers"] = {
135194,
},
["Summon Aethas"] = {
135196,
135203,
135278,
138102,
139723,
195454,
},
["Dragonhawk"] = {
135197,
1266372,
},
["Summon Halduron"] = {
135205,
136045,
},
["Ping Night Elves"] = {
135210,
},
["Aryna Teleport"] = {
135211,
135221,
},
["Summon Orestes Area Aura"] = {
135215,
},
["Summon Aenea Area Aura"] = {
135216,
},
["Reaver Bombs"] = {
135222,
},
["Summon Shale Shards"] = {
135226,
},
["Adverse Reaction"] = {
135227,
},
["Summon Controller Delay"] = {
135247,
},
["Chief Ingoo Ingoo"] = {
135248,
},
["Coalescing Energies"] = {
135250,
},
["Snapping Bite"] = {
135251,
147568,
147569,
147589,
202293,
250208,
389562,
392733,
},
["Night Elf Construction Progress"] = {
135260,
},
["Fire a Volley"] = {
135269,
161447,
},
["Summon Jaina"] = {
135277,
135295,
135893,
139026,
139027,
139720,
298088,
302560,
302561,
302909,
302911,
356714,
},
["Summon Sunreaver A"] = {
135280,
},
["Summon Sunreaver B"] = {
135281,
},
["Summon Sunreaver C"] = {
135282,
},
["Summon Sunreaver D"] = {
135283,
},
["Summon Sunreaver E"] = {
135284,
},
["Tooth and Claw"] = {
135286,
135288,
135601,
162245,
162246,
391602,
},
["Frost Prison"] = {
178077,
179056,
197644,
},
["Dynamite Visual"] = {
135290,
},
["Well Fed Bunny Report - NIGHT ELF"] = {
135291,
},
["Explosives Plunger"] = {
135292,
},
["Tar Trap"] = {
187698,
187699,
187700,
256678,
256679,
256682,
454591,
454592,
454593,
},
["Sunreaver Citizen Evacuated"] = {
135301,
},
["Intimidate Sunreaver Citizen"] = {
135303,
},
["Harass Sunreaver Citizen"] = {
135304,
},
["Search Fallen Soldier"] = {
135305,
},
["Grafting In"] = {
135306,
},
["Grafted In"] = {
135307,
135441,
},
["Grafted In Bunny Report"] = {
135308,
},
["Burning Stalker"] = {
135311,
},
["Riding Wyvern"] = {
135316,
274103,
306164,
},
["Fill Bucket"] = {
135317,
},
["Fill Bucket Effect"] = {
135319,
},
["Hydrated"] = {
135320,
135437,
1279691,
1280337,
},
["Water Bucket Bunny Report"] = {
135321,
},
["Dirt Mound Deposit Check"] = {
135322,
},
["Fertilize Dirt"] = {
135323,
},
["Slap Sunreaver Citizen"] = {
135324,
},
["Fertile Ground"] = {
135325,
135439,
},
["Fertile Ground Bunny Report - NIGHT ELF"] = {
135326,
},
["Teleport to Silvermoon"] = {
284983,
1297914,
1297915,
},
["HMC Dummy Effect Current Target 5"] = {
135332,
},
["HMC Dummy Effect Current Target 6"] = {
135333,
},
["HMC Dummy Effect Current Target 7"] = {
135334,
},
["HMC Dummy Effect Current Target 8"] = {
135335,
},
["Summon Tak-Tak's Kite B"] = {
135336,
},
["Chomp Chomp Chomp"] = {
135342,
204726,
},
["Bloody Knives"] = {
135343,
},
["Rip it Out!"] = {
135344,
},
["Internal Bleeding"] = {
135345,
270343,
381627,
381628,
},
["Ally's Aid"] = {
135351,
},
["Phalanx Formation"] = {
135356,
},
["Impenetrable Defense"] = {
135360,
},
["Phalanx Formation - Phalanx Wall Area Trigger"] = {
135363,
},
["Summon Tak-Tak's Kite C"] = {
135364,
},
["Summon Tak-Tak's Kite D"] = {
135365,
},
["Summon Tak-Tak's Kite E"] = {
135366,
},
["Summon Tak-Tak's Kite F"] = {
135367,
},
["Summon Tak-Tak's Kite H"] = {
135368,
},
["Summon Tak-Tak's Kite I"] = {
135369,
},
["Summon Tak-Tak's Kite L"] = {
135370,
},
["Mutilation"] = {
135371,
},
["Angry Loser"] = {
135372,
135379,
},
["Whilring Pickaxe"] = {
135374,
},
["Whirling Pickaxe"] = {
135375,
135402,
},
["Summon Fennie's Kite C"] = {
135380,
},
["Rabble Rouse"] = {
135387,
294312,
},
["Summon Fennie's Kite E"] = {
135390,
},
["Summon Fennie's Kite F"] = {
135391,
},
["Summon Fennie's Kite G"] = {
135392,
},
["Summon Fennie's Kite H"] = {
135393,
},
["Summon Fennie's Kite J"] = {
135394,
},
["Summon Fennie's Kite L"] = {
135395,
},
["Bloodthirsty Strike"] = {
135396,
},
["Hozen Brawler Ping"] = {
135398,
},
["Hozen Braler - Engaged"] = {
135399,
},
["Super Marmot"] = {
135401,
},
["Rabble Rousing"] = {
135408,
},
["Ping Loose Soil"] = {
135409,
},
["Night Elf Trap Attack - Boss Emote"] = {
135411,
},
["Arcane Submission Bunny State"] = {
135412,
},
["Arcane Submission"] = {
135413,
135482,
135485,
},
["Chaingun"] = {
135417,
135465,
135466,
135467,
135468,
135470,
},
["Lorewalker Stage Effect - Light Beam: Feralas Green"] = {
135419,
},
["Brutal Charge"] = {
135421,
135427,
198493,
198497,
198803,
221140,
221141,
221143,
273429,
453950,
453951,
453954,
453955,
453958,
1214751,
1214752,
},
["Ping the Jade Warlord"] = {
135423,
},
["Rescue Dragonhawk"] = {
135424,
},
["Aim to Wound"] = {
135426,
},
["Hozen-Fu Effect"] = {
135430,
},
["Hozen-Fu"] = {
135432,
},
["Honor Guard"] = {
135433,
},
["Boot to the Head"] = {
135434,
135865,
},
["Choke 'em Out!"] = {
135443,
},
["Choke 'em Out"] = {
135444,
},
["Throw Rotten Apple"] = {
454496,
454709,
454710,
},
["You Stink!"] = {
135451,
},
["Abandon The Monkey King"] = {
135452,
},
["Charge Main Tank"] = {
135454,
},
["Ringing"] = {
135456,
135822,
260289,
268833,
279725,
308244,
308582,
309575,
316947,
327357,
327358,
327361,
345528,
353440,
1266314,
},
["Update Phases"] = {
135460,
143944,
155164,
190978,
284644,
291217,
295441,
295442,
296611,
301081,
305888,
305889,
306183,
308363,
308985,
308987,
314835,
314836,
320693,
339484,
370256,
},
["Radius Marker (with arrow)"] = {
135464,
135913,
},
["Trigger NIGHT ELF Trap: Master"] = {
135471,
},
["Night Elf Trap"] = {
135474,
135475,
135476,
135477,
135478,
135479,
},
["Necessary Breaks Trigger"] = {
135480,
},
["Summon Anduin 2"] = {
135481,
},
["Necessary Breaks: Oil Leak"] = {
135483,
},
["Rooted"] = {
135484,
203239,
213150,
325933,
430160,
431769,
1213157,
1250253,
},
["Kill Me Awesome"] = {
135488,
},
["Entangliing Root Visual"] = {
135489,
},
["Glaive Impact"] = {
135492,
},
["Twinbraid Kill Credit"] = {
135493,
},
["Bad Breath"] = {
135499,
184464,
200781,
200786,
208504,
208505,
219583,
},
["Periodic Abort Trigger"] = {
135501,
136793,
180212,
},
["Trigger Connelly Farewell"] = {
135505,
},
["Trigger Connelly Greeting"] = {
135506,
},
["Ancient Roots"] = {
135508,
},
["Exploding Crates - Flying"] = {
135512,
},
["oil Geyser"] = {
135514,
},
["Press the Attack!"] = {
135522,
},
["Combat Momentum"] = {
135524,
},
["Quarrypounder Ejector Seat Landing"] = {
135530,
},
["Hot Oil Cauldron Ride Vehicle Aura"] = {
135539,
},
["Ishi Transformation"] = {
135541,
135543,
},
["Broken Shield"] = {
135542,
1294563,
},
["Force Barrier"] = {
135545,
210716,
1213815,
},
["Guided Missile"] = {
135546,
135547,
136348,
136352,
},
["Glaive Slam"] = {
135552,
135554,
135555,
135577,
135578,
135579,
},
["Fire Hose"] = {
135553,
},
["Reforged Marker"] = {
135556,
},
["Skyglaive"] = {
135563,
135564,
135580,
135581,
},
["Graceful Hunter"] = {
135568,
},
["Nimble Hands"] = {
135569,
},
["Rushing Winds"] = {
136592,
136596,
137656,
137711,
376346,
382118,
383871,
384910,
384935,
384940,
384946,
467341,
},
["Summon Wild Treants"] = {
135571,
},
["Portable Wormhole"] = {
135572,
},
["Transform - Cosmetic Visual"] = {
135586,
},
["Grenade"] = {
135592,
273918,
},
["Lightning Bomb"] = {
257663,
257664,
257666,
257667,
265488,
265489,
272301,
273978,
},
["Stage 2 - Boss Emote"] = {
135598,
},
["Undying Secrets"] = {
135607,
},
["Pierre"] = {
135615,
},
["Artillery Shot"] = {
285928,
},
["Charge Momentum"] = {
135617,
},
["Winning Strike"] = {
135619,
},
["Periodic Garrosh Yell"] = {
135627,
},
["Sha Ripple"] = {
135628,
135629,
135630,
136112,
136114,
136115,
},
["Lever-Action Boomstick"] = {
135631,
135632,
},
["Ishi Transforms"] = {
135638,
},
["Undying Vengeance"] = {
135643,
},
["5.1 Finale Scene - Horde"] = {
135648,
},
["Sniper Bullet"] = {
135651,
},
["Sniper's Sights"] = {
135652,
},
["Place Rockets"] = {
135654,
},
["Place Bombs"] = {
135655,
},
["Place Boomsticks"] = {
135656,
},
["Summon Reaver Bombs"] = {
135657,
},
["Summon Boomsticks"] = {
135658,
},
["Summon Rockets"] = {
135659,
},
["Time Expired Keep Working - Boss Emote"] = {
135660,
},
["Manual Labor Boss Emote"] = {
135661,
},
["Progress Rate Boss Emote"] = {
135662,
},
["A King Among Men: Varian Guardian Controller"] = {
135668,
},
["Thrall Guardian Aura"] = {
135669,
},
["Yak Smack"] = {
135675,
},
["Quest - Generic Quest Ping Self"] = {
135677,
},
["Yak Smashin'"] = {
135679,
135686,
},
["Diffusion Chain"] = {
135681,
135990,
135992,
135993,
135994,
},
["Bouncing Bolt"] = {
135683,
136361,
136372,
136391,
136395,
138706,
},
["Summon Sunny"] = {
135687,
},
["Lieutenant Jacobson's Fetching Stick"] = {
135688,
},
["Fetching Stick"] = {
135690,
},
["Plus Five Boss Emote"] = {
135697,
},
["Unleashed Anger"] = {
135698,
145212,
145214,
145216,
},
["Portal Effect: Domination Point"] = {
135702,
},
["Prevention Aura - Laborer's Tool"] = {
135706,
},
["Summon Fetching Stick"] = {
135709,
},
["Ride Vehicle - Lt Ethan Jacobson"] = {
135718,
},
["Ride Vehicle - Sunny"] = {
135720,
},
["Prevention Aura - Battle Rations"] = {
135722,
},
["A King Among Men: Complete"] = {
135723,
},
["Prevention Aura - Brittle Roots"] = {
135725,
},
["Cosmetic - Lightning State"] = {
135727,
},
["Prevention Aura - Jungle Hops"] = {
135730,
},
["Forcecast Summon Conversation Stalker"] = {
135735,
},
["Prevention Aura - Krasari Iron"] = {
135737,
},
["Sha Blaze"] = {
135738,
135750,
135766,
135767,
},
["Blademaster's Charge"] = {
135739,
135749,
},
["Prevention Aura - Liquid Fire"] = {
135741,
},
["Shredding Spin"] = {
135742,
135743,
},
["Prevention Aura - Meaty Haunch"] = {
135745,
},
["Prevention Aura - Misplaced Keg"] = {
135748,
},
["Prevention Aura - Snake Oil"] = {
135752,
},
["Sha Blaze Effect Radius"] = {
135754,
},
["Salvation of the Protector"] = {
135755,
135759,
135760,
135763,
},
["Prevention Aura - Spirit-Kissed Water"] = {
135757,
},
["Summon Conversation Stalker 2"] = {
135758,
},
["Prevention Aura - Unexploded Cannonball"] = {
135762,
},
["Sha Devastation"] = {
135769,
},
["Aura Tall - Yellow [BASE]"] = {
135770,
},
["Sha Zone"] = {
135771,
},
["See Thrall"] = {
135772,
},
["Orestes' Mark"] = {
135774,
},
["Consuming Despair"] = {
135775,
},
["Consuming Fear"] = {
135778,
},
["Infinite Sadness"] = {
135779,
135811,
},
["Infinite Nightmares"] = {
135780,
},
["Bloodhilt Kill Credit"] = {
135785,
},
["Defeat the Metal Brewer"] = {
135786,
},
["Battleground Kill Credit - Mine"] = {
135787,
},
["Battleground Kill Credit - Kotmogu"] = {
135788,
},
["Anduin - Guardian Aura"] = {
135789,
},
["Generic Effects Spell 01"] = {
135790,
135800,
},
["Generic Effects Spell 02"] = {
135791,
135801,
},
["See Tong's Food in Tavern"] = {
135796,
},
["Tong Holding Food"] = {
135797,
},
["Monkey King Statue Spell"] = {
135798,
},
["Alliance Epilogue Scene"] = {
135799,
},
["See Jewel Chest in Tavern"] = {
135804,
136145,
},
["Quest Completion Check"] = {
135812,
136398,
142214,
},
["Lion's Landing: Varian Scene - Summon Varian"] = {
135814,
},
["Launch Quest: The Sacred Mallet (tracking)"] = {
135819,
},
["Kill Credit: The Harmonic Ointment"] = {
135823,
},
["Defense Constructed"] = {
135824,
},
["Kill Credit: The Head"] = {
135825,
},
["Kill Credit: The Handle"] = {
135826,
},
["Rebuilding the Mallet - Clean-up"] = {
135827,
},
["Rebuilding the Mallet"] = {
135828,
},
["Lion's Landing: Varian Scene - Summon Anduin"] = {
135829,
},
["Lion's Landing: Varian Scene - Summon Hilda"] = {
135830,
},
["Bertha's Mortar Barrage"] = {
135832,
135834,
135835,
135836,
135837,
},
["Utter Despair"] = {
135839,
135842,
136067,
},
["Quest - VoEB 5.1 - Sha Pool Effect"] = {
135840,
},
["Inevitabilty"] = {
135843,
},
["Turn On B.E.R.T.H.A."] = {
135845,
},
["Advice Prevention Aura"] = {
135846,
},
["Endless Waves"] = {
135848,
},
["Daytime"] = {
135850,
},
["Forboding"] = {
135853,
},
["Pub Discovery Credit"] = {
135854,
},
["5.1 Finale Scene - Alliance"] = {
135858,
},
["Blade Frenzy Effect"] = {
135863,
},
["Blade Frenzy"] = {
135864,
},
["Blade Sweep"] = {
135867,
},
["Undermined"] = {
135873,
135875,
135876,
},
["Soothing Winds Aroma"] = {
135874,
},
["Soothing Winds Incense"] = {
135877,
},
["Howling Storm Aroma"] = {
135879,
},
["Howling Storm Incense"] = {
135880,
},
["Lit Soothing Winds Incense"] = {
135881,
},
["Lit Howling Storm Incense"] = {
135882,
},
["Condescending Remark"] = {
135883,
},
["Bizmo's Boom Room Teleport Trap Call"] = {
135884,
},
["Uninvited!"] = {
135891,
},
["What Had To Be Done"] = {
135894,
},
["What Had To Be Done - Scene, Clean-up"] = {
135895,
},
["Abandon The Divine Bell"] = {
135896,
},
["Bizmo's Boom Room Teleport Trap"] = {
135898,
},
["Sparkly"] = {
135903,
},
["Domination Point: Garrosh Scene - Summon Garrosh"] = {
135915,
},
["Domination Point: Garrosh Scene - Summon Rak'gor"] = {
135916,
},
["Domination Point: Garrosh Scene - Summon Vol'jin"] = {
135917,
},
["Domination Point: Garrosh Scene - Summon Kor'kron Bodyguard"] = {
135919,
},
["One Last Grasp - Scene"] = {
135923,
},
["One Last Grasp - Scene Clean Up"] = {
135924,
},
["Scenario Breadcrumb - Horde"] = {
135926,
},
["Scenario Breadcrumb - Alliance"] = {
135927,
},
["Penitence"] = {
135928,
135929,
332737,
},
["Unleashed Power"] = {
206477,
229511,
232697,
1226834,
1259196,
},
["Emotional Outburst"] = {
135932,
311537,
},
["A King Among Men: Summon Alliance Flag"] = {
135933,
},
["The Might of the Warchief: Summon Horde Flag"] = {
135934,
},
["Alliance Fire Warning Area Trigger"] = {
135942,
},
["Horde Fire Warning Area Trigger"] = {
135943,
},
["Haters Gonna Hate Trigger"] = {
135947,
},
["Lion's Landing: Cinematic"] = {
135953,
},
["Domination Point: Horde Landing Cinematic"] = {
135954,
135955,
},
["JLR Hotfix 000"] = {
135956,
},
["Ping Bouncers Reject"] = {
135963,
},
["Ping Bouncers Admission"] = {
135964,
},
["[DND] A.C.E. Kit"] = {
135965,
},
["[DND] A.C.E. Jets"] = {
135966,
},
["Charm Nazgrim"] = {
135969,
},
["General Trigger 11 to Valve Bunny"] = {
135988,
},
["General Trigger 12 to Valve Bunny"] = {
135989,
},
["Increased Intellect 550"] = {
136002,
},
["Increased Agility 550"] = {
136003,
},
["Increased Strength 550"] = {
136004,
},
["Trap Randomizer"] = {
136005,
},
["Cosmetic - Putting Out Fires"] = {
136006,
},
["Cosmetic - Putting Out Fires Backpack"] = {
136007,
},
["Growing Fury"] = {
136010,
137502,
},
["Intro Scene"] = {
136027,
137570,
199357,
225150,
228719,
236522,
238486,
240155,
},
["Meter Visual Level 2"] = {
136034,
},
["Meter Visual Level 3"] = {
136035,
},
["Primordial Strike"] = {
136037,
},
["Cancel Intro Scene"] = {
136039,
},
["Create Toad Juice"] = {
136040,
},
["Sargerei Disguise: Cancel"] = {
136041,
},
["Play Scene: Arcane Trail Path"] = {
136043,
},
["Mutagenic Pool"] = {
136049,
},
["The Might of the Warchief: Garrosh Guardian Controller"] = {
136065,
},
["The Might of the Warchief: Complete"] = {
136066,
},
["Hit By Missile"] = {
136076,
},
["Tag Bell Credit"] = {
136077,
},
["Woundripper"] = {
136081,
},
["Deadeye"] = {
174410,
256037,
256038,
256039,
256044,
321460,
},
["Arcane Sight"] = {
180443,
305022,
},
["Scrutiny"] = {
136105,
350238,
350271,
350523,
},
["Red Fog Beast Invisibility"] = {
136116,
},
["Yellow Fog Beast Invisibility"] = {
136117,
},
["Blue Fog Beast Invisibility"] = {
136118,
},
["Alliance Banner Visual"] = {
136126,
},
["Horde Banner Visual"] = {
136127,
},
["Summon Fog Beast - Red"] = {
136128,
},
["Summon Fog Beast - Yellow"] = {
136129,
},
["Summon Fog Beast - Blue"] = {
136130,
},
["Parachute Backpack"] = {
136133,
251403,
},
["Auto Fire"] = {
136139,
136140,
},
["Meet the Scout: Varian Exit Spell"] = {
136142,
},
["Invite to Brawl'gar Arena [DNT]"] = {
136143,
236113,
},
["Invite to Bizmo's Brawlpub [DNT]"] = {
136144,
236112,
},
["Caustic Spike"] = {
136154,
},
["Happiness Cosmetic"] = {
136169,
},
["Amber Armor"] = {
136174,
},
["Mutation"] = {
184894,
},
["Keen Eyesight"] = {
136180,
378004,
},
["Impaired Eyesight"] = {
136181,
},
["Improved Synapses"] = {
136182,
},
["Dulled Synapses"] = {
136183,
},
["Thick Bones"] = {
136184,
},
["Fragile Bones"] = {
136185,
},
["Clear Mind"] = {
136186,
307873,
319507,
337707,
373445,
},
["Clouded Mind"] = {
136187,
307784,
},
["Sand Bolt"] = {
261920,
},
["Trigger Creature Despawn Actions [NO NOT LOCALIZE]"] = {
136191,
},
["Arcing Lightning"] = {
136198,
136199,
136224,
136226,
138434,
138435,
138473,
139106,
303127,
},
["Cancel Aura - Memory of Shadowmoon"] = {
136200,
},
["Cancel Aura - Memory of Blade's Edge"] = {
136201,
},
["Cancel Aura - Memory of Netherstorm"] = {
136202,
},
["Mutate Primordius"] = {
136203,
137060,
},
["Ventral Sacs"] = {
136210,
},
["Wrathion - OCL - Add Prismatic Socket Dummy"] = {
136212,
},
["Landing"] = {
136214,
249569,
286372,
350452,
375670,
400894,
},
["Gas Bladder"] = {
136215,
},
["Acidic Spines"] = {
136218,
},
["Acidic Explosion"] = {
136219,
136856,
},
["Jade Guardian Reset Check"] = {
136223,
},
["Pathogen Glands"] = {
136225,
},
["Volatile Pathogen"] = {
136228,
},
["Whole Room Slice 1"] = {
136232,
},
["Whole Room Slice 2"] = {
136233,
},
["Whole Room Slice 3"] = {
136234,
},
["Whole Room Slice 4"] = {
136235,
},
["Whole Room Slice 5"] = {
136236,
},
["Whole Room Slice 6"] = {
136237,
},
["Whole Room Slice 7"] = {
136238,
},
["Whole Room Slice 8"] = {
136239,
},
["Whole Room Slice 9"] = {
136240,
},
["Whole Room Slice 10"] = {
136241,
},
["Whole Room Slice 11"] = {
136242,
138534,
},
["Whole Room Slice 12"] = {
136243,
138535,
},
["Whole Room Slice 13"] = {
136244,
138536,
},
["Metabolic Boost"] = {
136245,
458915,
},
["Erupting Pustules"] = {
136246,
},
["Durumu Platform Maze"] = {
136251,
136315,
},
["Legendary Events Cleanup Spell [INTERNAL ONLY]"] = {
136262,
},
["Honor Points +250"] = {
136267,
},
["Resplendent Serpent's Eye"] = {
136269,
},
["Lucent Serpent's Eye"] = {
136270,
},
["Willful Serpent's Eye"] = {
136272,
},
["Tense Serpent's Eye"] = {
136273,
},
["Assassin's Serpent's Eye"] = {
136274,
},
["Mysterious Serpent's Eye"] = {
136275,
},
["Call of Tortos"] = {
136294,
},
["Jaina Guardian Aura"] = {
136299,
},
["Jinyu Trap Kill Credit for Achievement"] = {
136300,
},
["Dwarf Trap Kill Credit for Achievement"] = {
136301,
},
["Pandaren Trap Kill Credit for Achievement"] = {
136302,
},
["Gnome Trap Kill Credit for Achievement"] = {
136303,
},
["Night Elf Trap Kill Credit for Achievement"] = {
136304,
},
["Unlit Torch of Strength"] = {
136312,
},
["Relight Torch of Strength"] = {
136313,
},
["Static Shield"] = {
136341,
136342,
},
["Unlock Gate"] = {
136344,
},
["Flaming Head Visuals"] = {
136354,
},
["Flaming Head Periodic"] = {
136369,
},
["Scared Pterodactyl Aura"] = {
136371,
},
["Bouncing Bolt Bounced"] = {
136373,
},
["Forest Hozen Reputation"] = {
136375,
},
["Nalak Bonus"] = {
136381,
},
["Nalak Loot"] = {
136382,
139693,
},
["Summon Flaming Heads"] = {
136387,
},
["Bouncing Bolt Trigger"] = {
136397,
},
["Taradormi's Second Chance"] = {
136399,
},
["Mogu Manipulation"] = {
136401,
},
["Summon Flaming Heads SetFacing"] = {
136402,
},
["Taradormi - Go Back in Time Flag"] = {
136404,
},
["Taradormi - Back to the Future Flag"] = {
136406,
},
["Taradormi - Go Back in Time Teleport"] = {
136407,
},
["Taradormi - Back to the Future Teleport"] = {
136408,
},
["Reverse Cast Attack Me"] = {
136412,
},
["Gara'jal's Soul"] = {
136423,
},
["Kirin Tor Perimeter Ward Area Trigger Aura"] = {
136427,
},
["Kirin Tor Perimeter Ward Player Ping"] = {
136430,
},
["Eyes of the Kirin Tor"] = {
136432,
},
["Charge Kirin Tor Perimeter Ward"] = {
136436,
},
["Kirin Tor Perimeter Ward Despawn Ping"] = {
136440,
},
["Summon Direhorn"] = {
136443,
296977,
300562,
},
["Direhorn Charge"] = {
136444,
136649,
295093,
295094,
},
["Saurok Leap"] = {
136448,
136453,
136454,
136455,
136456,
136457,
136458,
136459,
136460,
},
["Frozen Blood"] = {
136449,
136450,
136451,
136520,
295795,
},
["Skin of the Saurok"] = {
136461,
138496,
},
["Counter Shot"] = {
136473,
142699,
147362,
173892,
240569,
426240,
},
["Fiery Cleave"] = {
447395,
},
["Twisted Spirit Summon"] = {
136481,
},
["Calling the Beast"] = {
136776,
137428,
},
["Twisted Spirit Charge at Summoner"] = {
136485,
},
["Lightning Nova Totem"] = {
136487,
160854,
160864,
},
["Reverse Cast Twisted Spirit Summon"] = {
136488,
},
["Hitch Devilsaur"] = {
136496,
136497,
136499,
136529,
260709,
290895,
},
["Devilsaur Harness"] = {
136503,
},
["Freedom!"] = {
136510,
264137,
},
["Hex of Confusion"] = {
136512,
136513,
},
["Jump to Nest Edge"] = {
136518,
},
["Force Demon Creator to Ride Me"] = {
136522,
149079,
152139,
154279,
155737,
164022,
164023,
167605,
167606,
230341,
248281,
265716,
287276,
288310,
430386,
1287920,
},
["Safety Net Trigger"] = {
136524,
},
["Summon Saurok Slave"] = {
136527,
},
["Potion"] = {
136533,
396981,
},
["Stomp Ihgaluk Roach"] = {
136535,
},
["Ihgaluk Roach Aura"] = {
136536,
},
["Attack Dummy!"] = {
136537,
},
["Carrying Egg"] = {
136540,
298895,
},
["Lieutenant-Inspired"] = {
136542,
},
["Altar Destroyed Burst Visual"] = {
136545,
},
["Fetid Meat Pile Visual"] = {
136547,
},
["Fetish Binding"] = {
136549,
},
["Zandalari Altar Destruction Effect"] = {
136550,
},
["Bind to Fetish"] = {
136551,
},
["Summon Bloodworms"] = {
136552,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 1x"] = {
136553,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 2x"] = {
136554,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 3x"] = {
136555,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 4x"] = {
136556,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 5x"] = {
136557,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 6x"] = {
136558,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 7x"] = {
136559,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 8x"] = {
136560,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 9x"] = {
136561,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 10x"] = {
136562,
},
["Filthy"] = {
136563,
136565,
136571,
142661,
324190,
},
["Zandalari Altar 3 Credit"] = {
136567,
},
["Emit Filth"] = {
136568,
136595,
},
["Frozen Bolt"] = {
136572,
},
["Spirit Spire"] = {
136578,
},
["Soul Shred"] = {
136579,
},
["Soul Beam"] = {
136580,
136924,
192474,
231203,
232216,
232239,
232645,
250751,
},
["Soul Shock"] = {
136581,
},
["Kill Credit: Direhorn vs Devilsaur"] = {
136588,
},
["Call Ripi"] = {
136597,
},
["Elite Quivering Filth"] = {
136598,
},
["Drop Flag"] = {
136601,
},
["Arise"] = {
136602,
},
["Stern Gaze"] = {
136603,
136618,
136619,
},
["Subdue Pterodactyl"] = {
136605,
136631,
},
["Sunreaver Ward"] = {
136608,
},
["Sunreaver Perimeter Ward Player Ping"] = {
136609,
},
["Sunreaver Perimeter Ward Despawn Ping"] = {
136610,
},
["Charge Sunreaver Perimeter Ward"] = {
136611,
},
["Sunreaver Perimeter Ward Area Trigger Aura"] = {
136612,
},
["Wrangle Saur"] = {
136613,
},
["Despawn Corpses"] = {
136624,
},
["Tormented Rage"] = {
136625,
183418,
1300590,
},
["Sunreaver's Cloak"] = {
136626,
136627,
136628,
136629,
136635,
137123,
},
["Darken"] = {
136630,
},
["Give Pterodactyl Participant Quest Credit"] = {
136633,
},
["Loa of Ferocity"] = {
136638,
},
["Loa of Constitution"] = {
136642,
},
["Ihgaluk Alpha"] = {
136643,
},
["Living Poison"] = {
136645,
},
["Venomous Effusion Cosmetic Aura"] = {
136647,
},
["Release Loa"] = {
136648,
},
["Channel to Prisoner"] = {
136650,
},
["Charging Capacitor"] = {
136652,
},
["Rending Charge"] = {
136653,
136654,
164641,
164643,
168186,
168187,
406315,
406317,
406318,
406358,
406362,
406365,
406370,
406372,
406373,
406999,
413076,
},
["Eye Sentry Apprehension"] = {
136655,
},
["Apprehended"] = {
136657,
},
["Soul Rides Vehicle"] = {
136660,
},
["Soul Shock: Reverse"] = {
136661,
},
["Overloaded Capacitor"] = {
136667,
},
["Spiritual Guide"] = {
136671,
},
["Spirit Claws Area Aura"] = {
136672,
},
["Drained Capacitor"] = {
136674,
},
["Spirit Claws"] = {
136676,
},
["Cold-Cock"] = {
136679,
},
["Slashing Strike"] = {
136680,
},
["Cling to Wall"] = {
136684,
},
["Summon Bats"] = {
136685,
136686,
},
["Moon Lotus"] = {
136690,
136714,
136721,
137191,
137192,
452921,
},
["Cancel Mogu Manipulation on Death"] = {
136703,
},
["Summon Grave Rubble"] = {
136705,
},
["Uncontrolled Abomination"] = {
136709,
},
["Summon Risen Ancestors"] = {
136715,
},
["Slumber Spores"] = {
1292223,
},
["Frighten Skyscreamer"] = {
136726,
},
["Ghost Stampede"] = {
136727,
136736,
},
["Cosmetic - Freeze Legs (no anim)"] = {
136732,
140658,
},
["Ghost Dinosaur Stampede"] = {
136734,
136745,
},
["Smash Zandalari Offering"] = {
136735,
},
["Double Swipe"] = {
136739,
136740,
136741,
136770,
138772,
138773,
138774,
143940,
162138,
162139,
162140,
260604,
260605,
260606,
307289,
307291,
307292,
},
["Lightning Shackles - Left Arm"] = {
136746,
},
["Saurok Meat-Chop"] = {
136747,
138398,
},
["Mighty Loa"] = {
136749,
136931,
},
["Shackles - Right Arm"] = {
136750,
},
["Cosmic Barrage"] = {
136768,
137164,
137749,
1263614,
},
["Slashing Talons"] = {
136753,
259597,
265529,
278397,
465829,
},
["Soulsteal"] = {
136757,
136758,
160590,
1297628,
1297629,
},
["Direhorn Charge Impact"] = {
136759,
},
["Citizen Warrior"] = {
136760,
},
["Unstoppable Direhorn"] = {
136762,
},
["Triple Puncture"] = {
136767,
138768,
260610,
},
["Zandalari Potion"] = {
136772,
},
["Jaguar Ferocity"] = {
136775,
},
["Jaguar Speed"] = {
136777,
},
["Jaguar Stalker"] = {
136778,
},
["Star"] = {
136783,
352840,
},
["JZ TEST - Path Area Trigger"] = {
136785,
},
["Call of Thunder"] = {
136789,
334564,
334566,
378241,
421740,
},
["Arcane Emancipation"] = {
136792,
136804,
},
["Dino-Mending"] = {
136797,
},
["Sewer Shark Spawn Spell"] = {
136802,
},
["Alert Battlebeast"] = {
136803,
136805,
},
["Battlebeast Charge"] = {
136809,
},
["Summon Basilisk"] = {
136811,
217612,
},
["Meat Smell"] = {
136816,
136818,
},
["Bestial Cry"] = {
136817,
},
["Swarming Saurid!"] = {
136820,
},
["SPLASH!"] = {
136831,
},
["Pushing"] = {
136833,
302668,
302676,
317354,
345848,
362165,
372998,
373002,
},
["Spear Mouth Visual"] = {
136834,
},
["Jump to Gronn Jump Point"] = {
136835,
},
["Malignant"] = {
136840,
},
["Mighty Crash"] = {
136844,
},
["Lightning Whip"] = {
136845,
136846,
},
["Quicksilver Area Trigger"] = {
136849,
},
["Summon Saurok Add"] = {
136858,
},
["Fortified"] = {
136864,
293709,
1271523,
},
["Reflective Armor Plating"] = {
136865,
},
["Double-Edge Thrash"] = {
136866,
137328,
137330,
139973,
139976,
},
["Violent Gale Winds"] = {
136867,
136869,
136876,
136877,
136879,
},
["Tail Slam"] = {
136870,
},
["Lightning Rod Summon Cosmetic"] = {
136873,
},
["Lightning Rod Transform"] = {
136874,
},
["Summon Lightning Rod"] = {
136875,
},
["Spoils of Pandaria"] = {
136882,
142482,
142560,
142941,
142943,
144838,
145121,
145125,
145997,
146584,
148761,
149038,
149039,
149040,
149041,
149044,
149045,
149050,
149051,
},
["Damage Self 50%"] = {
136890,
},
["Summon Ice Tomb"] = {
136893,
136929,
},
["Quicksilver Coated Blades"] = {
136897,
},
["Create Shockwave - Center"] = {
136900,
},
["Whirling Attack"] = {
136906,
},
["Create Shockwave - Left"] = {
136907,
},
["Create Shockwave - Right"] = {
136908,
},
["Quicksilver Spawn"] = {
136912,
},
["Picking Up A Venom Creeper"] = {
136915,
},
["Pick Target For Ground and Pound"] = {
136916,
},
["Create Shockwave - Leftmost"] = {
136920,
},
["Create Shockwave - Rightmost"] = {
136921,
},
["Clear Tombs"] = {
136927,
},
["Soul Shift"] = {
136930,
},
["Soul Capture"] = {
136945,
},
["Displace"] = {
1266107,
},
["HMC Dummy Effect Demon Creator 2"] = {
136949,
},
["Anima Ring"] = {
136954,
136955,
136956,
136957,
136958,
136959,
136960,
138671,
138672,
138673,
138674,
138675,
138676,
138978,
},
["Beastcaller Throw"] = {
136963,
},
["Thrown Axe"] = {
136964,
},
["Overflowing Cauldron Explosion"] = {
136965,
},
["Exploding Cauldron Bowl"] = {
136966,
},
["Loot Pterodactyl Hatchling Ping"] = {
136968,
},
["Spirit Within"] = {
136972,
},
["See Spirits Within (Mod Aura Vision 1)"] = {
136973,
},
["Sun Fade Out"] = {
136975,
},
["Roar of Freedom"] = {
136976,
},
["Exsanguination"] = {
136978,
136979,
136981,
137689,
137690,
137691,
137692,
137696,
},
["Blood Infusion"] = {
136980,
143294,
151116,
151118,
164669,
164670,
164671,
164672,
164673,
164674,
169500,
202017,
202018,
202020,
1293969,
1298484,
},
["Moon"] = {
136982,
},
["Blood Bolt"] = {
136985,
288962,
1301762,
1301764,
},
["Infusing with Loa"] = {
136988,
},
["Summon Disabled Construct"] = {
136994,
137688,
},
["Summon Buried Construct"] = {
136996,
137672,
},
["Summon Malfunctioning Construct"] = {
136997,
137701,
},
["Summon Distressed Construct"] = {
136998,
137695,
},
["Burning Eye Found"] = {
137002,
},
["Moon Fade Out"] = {
137003,
},
["Death Knight"] = {
137005,
205352,
462062,
},
["Frost Death Knight"] = {
137006,
462063,
1256915,
},
["Unholy Death Knight"] = {
137007,
462064,
1256918,
},
["Blood Death Knight"] = {
137008,
462061,
1256916,
},
["Druid"] = {
137009,
226997,
302329,
462069,
},
["Guardian Druid"] = {
137010,
462071,
1256993,
},
["Feral Druid"] = {
137011,
462070,
1256992,
},
["Restoration Druid"] = {
137012,
462073,
1256995,
},
["Balance Druid"] = {
137013,
462068,
1256996,
},
["Hunter"] = {
137014,
226996,
295682,
462080,
},
["Beast Mastery Hunter"] = {
137015,
462079,
1256939,
},
["Marksmanship Hunter"] = {
137016,
462081,
1256940,
},
["Survival Hunter"] = {
137017,
462082,
1256941,
},
["Mage"] = {
137018,
226995,
462084,
},
["Fire Mage"] = {
137019,
169830,
462085,
1256911,
},
["Frost Mage"] = {
137020,
169831,
462086,
1256913,
1285457,
},
["Arcane Mage"] = {
137021,
169832,
462083,
1256909,
},
["Brewmaster Monk"] = {
137023,
462087,
1256978,
1258153,
},
["Mistweaver Monk"] = {
137024,
428200,
462090,
1258138,
},
["Windwalker Monk"] = {
137025,
462091,
1222923,
1258122,
},
["Paladin"] = {
137026,
205358,
226994,
462092,
},
["Retribution Paladin"] = {
137027,
412314,
462096,
1258011,
},
["Protection Paladin"] = {
137028,
462095,
1256936,
1305063,
},
["Holy Paladin"] = {
137029,
428076,
462093,
1258016,
},
["Priest"] = {
137030,
226993,
462097,
},
["Holy Priest"] = {
137031,
462099,
1238052,
},
["Discipline Priest"] = {
137032,
462098,
1256903,
},
["Shadow Priest"] = {
137033,
462101,
1256905,
},
["Rogue"] = {
137034,
226989,
462103,
472910,
},
["Subtlety Rogue"] = {
137035,
316590,
462105,
1256946,
},
["Outlaw Rogue"] = {
137036,
462104,
1256947,
},
["Assassination Rogue"] = {
137037,
462102,
1256950,
},
["Shaman"] = {
137038,
226987,
462106,
},
["Restoration Shaman"] = {
137039,
462110,
1256945,
},
["Elemental Shaman"] = {
137040,
462107,
1231772,
},
["Enhancement Shaman"] = {
137041,
462108,
1214207,
},
["Warlock"] = {
137042,
157902,
157903,
226977,
462112,
462481,
},
["Affliction Warlock"] = {
137043,
462111,
1256906,
},
["Demonology Warlock"] = {
137044,
462113,
1256907,
},
["Supercharge Conduits"] = {
137073,
137146,
137150,
138032,
139872,
},
["Destruction Warlock"] = {
137046,
462114,
1256908,
},
["Warrior"] = {
137047,
205410,
226978,
299981,
452193,
458015,
458018,
462116,
},
["Protection Warrior"] = {
137048,
462119,
1256935,
1258163,
},
["Arms Warrior"] = {
137049,
299985,
462115,
1256919,
},
["Fury Warrior"] = {
137050,
462117,
1257520,
},
["Primordius Proximity Check"] = {
137051,
137052,
},
["Blind Eye Found"] = {
137053,
},
["Cold Eye Found"] = {
137054,
},
["Destroy Soul Jar"] = {
137063,
},
["Primordius Intro Cosmetic"] = {
137064,
},
["Soul Jar"] = {
137065,
},
["Imbue Life"] = {
137068,
},
["Retrieve Spear"] = {
137070,
137072,
},
["Spear Spin"] = {
137077,
137079,
},
["Arcane Orb - Visual"] = {
137078,
},
["Test Spell 2"] = {
137080,
193646,
},
["Body Heat"] = {
137084,
},
["Mists"] = {
137086,
},
["Pale Eye Found"] = {
137089,
},
["Summon Fog Beast - White [DNT]"] = {
137090,
},
["White Fog Beast Invisibility"] = {
137092,
},
["Restless Spirit"] = {
146317,
467006,
467224,
468414,
1215055,
},
["Pierce the Veil"] = {
341275,
1245483,
},
["Revealed"] = {
137097,
192752,
216744,
332361,
359243,
386150,
413175,
},
["Mod Scale 10%"] = {
137098,
295563,
},
["Bind Water"] = {
137099,
137100,
},
["Shipyard Progression Scenario - Night Skybox"] = {
137101,
},
["Harsh Light"] = {
137103,
137152,
},
["IoTK - Mines/Forge - Itoka Encounter - Ball Lightning - Create Area Trigger (NLC)"] = {
137109,
},
["Lightning Surge Periodic"] = {
137113,
},
["Lightning Attractor"] = {
137114,
},
["Summon Restless Spirit"] = {
137116,
},
["Bloom Moon Lotus"] = {
137118,
},
["Enter Nearby Sarcophagus"] = {
137119,
},
["Launch Star"] = {
137120,
},
["Drain Spirit"] = {
310163,
},
["Cosmetic Black Cloud"] = {
137126,
},
["Summon Draining Spirit"] = {
137127,
},
["Crashing Star"] = {
137130,
139561,
139565,
468978,
},
["Summon Thunderwing"] = {
137136,
140559,
},
["Star State"] = {
137138,
138039,
138140,
},
["Starry Sky"] = {
137141,
137193,
},
["Ring of Thunder"] = {
137142,
},
["Conductive Water"] = {
137145,
137168,
137276,
137277,
137340,
137676,
137694,
137978,
138470,
138568,
138647,
},
["Overloaded Circuits"] = {
137153,
137169,
137170,
137171,
},
["Phase 1 - Rendezvous"] = {
137156,
},
["Phase 2 Credit"] = {
137157,
},
["Phase 3 Credit"] = {
137158,
},
["Scenario Completion Credit"] = {
137159,
139547,
140173,
},
["Thundering Throw"] = {
137161,
137173,
137175,
137180,
137370,
140567,
140580,
140594,
140595,
140597,
140605,
140606,
140612,
},
["Burst of Light"] = {
137165,
197716,
251580,
427603,
1227876,
},
["Blessed Transformation"] = {
137181,
137198,
137199,
},
["Generic - Despawn Persistent Area Auras (100 yards)"] = {
137182,
},
["Sunny Sky"] = {
137183,
},
["Summon Stern Eye"] = {
137185,
},
["Focused Lightning"] = {
137194,
137389,
137399,
137422,
137425,
137429,
137437,
139203,
139206,
139209,
139233,
193617,
215631,
215632,
338322,
},
["Hide Moon Lotus"] = {
137195,
},
["Reappear Moon Lotus"] = {
137196,
},
["Summon Sunreaver Bloodhawk"] = {
137197,
},
["Blessed Loa Spirit"] = {
137200,
137201,
137202,
137287,
},
["Blessed Time Out Visual"] = {
137204,
},
["Fire and Brimstone"] = {
137209,
196408,
351810,
351824,
351833,
},
["Assemble the Statue"] = {
137217,
},
["Ride Flying Pterodactyl"] = {
137218,
},
["Floor Teleport Dummy"] = {
137222,
137234,
},
["Summon Paired Teleport Orb"] = {
137223,
},
["Lightning Ball Transform"] = {
137224,
},
["Carrying the Head"] = {
137225,
},
["Summon Downward Transport Stalker"] = {
137235,
},
["Dino Form"] = {
137237,
138771,
},
["Sleeping Dart"] = {
137238,
},
["Summon Upward Transport Stalker"] = {
137239,
},
["Cracked Shell"] = {
137240,
},
["Charge Wall"] = {
137241,
137242,
137243,
137244,
},
["Create Zandalari Pursuer"] = {
137245,
},
["Clearcasting Trigger"] = {
137248,
},
["Spirit Mask"] = {
137251,
138860,
248675,
},
["Sentry"] = {
137254,
139808,
157609,
232176,
232185,
232398,
271783,
298200,
},
["Force Passengers Back to Thunderwing"] = {
137258,
},
["Drop Charged Moganite"] = {
137259,
},
["Essence of Moganite"] = {
137262,
},
["Give Player Jump on Me Button"] = {
137264,
},
["Periodic Button Tech Applicator"] = {
137265,
},
["Jump to Ship"] = {
137266,
},
["Shadowed Transformation"] = {
137271,
137284,
},
["Create Zandalari Pursuers Wave 2"] = {
137272,
},
["Create Zandalari Pursuers Wave 3"] = {
137273,
},
["Troves of the Thunder King"] = {
137275,
},
["Sarcophagus Effect Dummy"] = {
137278,
},
["General Trigger 5 to Current Target"] = {
137279,
},
["Spell Selector"] = {
137281,
},
["Mark of Taoshi"] = {
137282,
},
["Blessing of the Direhorn"] = {
137291,
},
["Blessing of the Hydra"] = {
137292,
},
["Blessing of the Hawk"] = {
137293,
},
["Headache"] = {
137294,
1251620,
1251623,
},
["Trigger Guardian Tak'u Event"] = {
137295,
},
["Master Buff"] = {
137296,
},
["Deploy Tactical Mana Bomb"] = {
137297,
137487,
137489,
},
["See Tactical Mana Bomb Placement - Boat Locations"] = {
137298,
137515,
},
["Final Sacrifice"] = {
137299,
299890,
304729,
306800,
318234,
322352,
},
["Blessed Gift"] = {
137303,
},
["Golem Event - Fire Beam"] = {
137304,
},
["Golem Event - Earth Beam"] = {
137305,
},
["Golem Event - Water Beam"] = {
137306,
},
["Golem Event - Wind Beam"] = {
137307,
},
["Cancel Daytime"] = {
137308,
},
["Infiltrating Stormsea Landing"] = {
137309,
140639,
140683,
},
["Create Zandalari Pursuer Boss"] = {
137310,
},
["Knock Out"] = {
137311,
139335,
211139,
},
["Ambush Override Aura"] = {
137312,
},
["Dismount Shot"] = {
137314,
137342,
137354,
},
["Ping Boss For Dismount"] = {
137316,
},
["Arcane Force Shield Yellow"] = {
137317,
},
["Mistweaver"] = {
137319,
198920,
223241,
226727,
},
["Spirit Barrier"] = {
137329,
273040,
},
["Beast of Nightmares"] = {
137332,
137375,
},
["Summon Mogu Warrior Spirit"] = {
137333,
},
["Rage of Kros"] = {
137334,
},
["Tactical Mana Bomb Explosion"] = {
137337,
137486,
137488,
},
["Burning Alliance Ships"] = {
137346,
},
["Remove Tak'u's Aura"] = {
137348,
},
["Remove Tak'u's Wind Buff"] = {
137349,
},
["Shadowed Loa Spirit"] = {
137351,
137352,
137353,
137395,
137520,
},
["Remove Tak'u's Fire Buff"] = {
137355,
},
["Remove Tak'u's Earth Buff"] = {
137356,
},
["Remove Tak'u's Water Buff"] = {
137357,
},
["Pickup Items"] = {
137373,
},
["Lightning Field Trigger"] = {
137377,
},
["Face Breath Point"] = {
137379,
},
["Lurker State"] = {
137380,
},
["Combo Breaker"] = {
137384,
262107,
},
["Summon Mogu Warrior Spirit (Beam)"] = {
137386,
},
["Spawn Lurker"] = {
137387,
},
["Awaken Lurkers"] = {
137394,
},
["Darken Lurkers"] = {
137396,
},
["Spirit's Wrath"] = {
1308479,
},
["Shadowed Time Out Visual"] = {
137398,
},
["Light of Day"] = {
137401,
137493,
138803,
138822,
},
["Expose Lurkers"] = {
137406,
140128,
},
["Flames of Passion"] = {
137412,
137415,
},
["Ice Comet"] = {
137739,
140855,
},
["Melted Ice"] = {
137421,
},
["Hail of Arrows"] = {
137424,
137509,
},
["Shadowy Suicide - Visual Only"] = {
137426,
},
["Guardian Tak'u 0% Energy"] = {
137430,
},
["Guardian Tak'u - Regen Energy"] = {
137431,
},
["Control Horridon"] = {
137433,
137442,
137443,
137444,
},
["Face Suen"] = {
137436,
137724,
},
["Icy Shadows"] = {
137439,
137725,
},
["Explosives Delivered"] = {
137441,
},
["Summon Orb of Control"] = {
137445,
137447,
137448,
137449,
},
["Follow Slowing Aura"] = {
137450,
},
["Reverse Cast Follow Slowing Aura"] = {
137451,
},
["Golem Re-Animate Dust Explosion"] = {
137453,
},
["Advance to Step 3"] = {
137454,
},
["Piercing Roar"] = {
137457,
138766,
260344,
393832,
458092,
1281531,
},
["Dire Call"] = {
137458,
},
["Fire of the Serpent"] = {
137578,
},
["Wrath of the Direhorn"] = {
137464,
},
["Waves of the Hydra"] = {
137465,
},
["Gusts of the Hawk"] = {
137466,
137537,
},
["See Tactical Mana Bomb Placement - Crate Locations"] = {
137467,
137513,
},
["See Tactical Mana Bomb Placement - Construct Locations"] = {
137468,
137514,
},
["Wall Explosion Scene Phase"] = {
137469,
},
["Event Dummy Controller"] = {
137470,
},
["Carousel Ride Cheer"] = {
137471,
},
["Lighting Fuse"] = {
137472,
},
["Detonate Bomb"] = {
137473,
},
["Thunderous Innervation"] = {
137476,
137477,
},
["Stand Variation 0 Loop"] = {
137478,
},
["Lightning Fissure"] = {
137479,
137480,
137484,
139464,
140031,
},
["Wall Explosion Scene"] = {
137490,
},
["Hail of Arrows Targetting"] = {
137496,
},
["Cry for food"] = {
137500,
},
["Building a Construct"] = {
137503,
},
["Broken Chain"] = {
137522,
},
["Burning Horde Ships"] = {
137523,
},
["Wall Explosion"] = {
137525,
},
["Incubate"] = {
137526,
},
["Feed Young"] = {
137528,
},
["Tidal Force"] = {
137531,
137715,
137717,
137718,
138689,
220628,
246729,
},
["Dusk"] = {
137532,
137535,
236556,
259349,
},
["Summon Spark of Power"] = {
137538,
},
["Tornado Start-Up"] = {
137540,
},
["Charged Bolt"] = {
162257,
162261,
220569,
220581,
288128,
},
["Charged Bolt Periodic"] = {
137543,
},
["Summon Energized Metal"] = {
137544,
},
["Toss Energized Metal"] = {
137545,
},
["Toss Energized Metal Targetting"] = {
137547,
},
["Wall Exploded: Scenario Credit"] = {
137548,
},
["Crystal Shell"] = {
137552,
137633,
137648,
398391,
},
["Oondasta Bonus"] = {
137554,
},
["Overwhelming Power Visual Effect"] = {
137557,
},
["Charging the Scrying Crystals"] = {
137564,
231646,
},
["Intro Scene Completion"] = {
137571,
},
["Disrupt"] = {
195439,
218903,
},
["Conduit Level"] = {
137581,
137606,
137607,
137611,
139271,
139272,
139273,
},
["DEBUG - Evaluate Modifier Tree"] = {
137583,
},
["Cargo Hauler"] = {
137589,
},
["Haste Trigger"] = {
137592,
},
["Fortitude Trigger"] = {
137594,
},
["Lightning Strike Charges Trigger"] = {
137595,
},
["Capacitance"] = {
266511,
1270724,
},
["Thunder King's Protection"] = {
137598,
},
["Thunder Forge Channel"] = {
137599,
},
["Combat Dummy Count Down"] = {
137600,
},
["Controller Aura"] = {
137601,
},
["Electrocution"] = {
137604,
},
["Electrified Water"] = {
137605,
137608,
137609,
137610,
141086,
141087,
141088,
141089,
141090,
141091,
141092,
141093,
292964,
303471,
1215137,
},
["Treacherous Ground"] = {
137614,
137629,
},
["Legion Invasion POI 1"] = {
137615,
208133,
},
["Ritualist Transform"] = {
137618,
137898,
137899,
137900,
137902,
137903,
137904,
137906,
137944,
137945,
137946,
137947,
137948,
137949,
137951,
137952,
137953,
137954,
137955,
137956,
137957,
137958,
137959,
137960,
},
["Marked for Death"] = {
137619,
140149,
143218,
156096,
168261,
168275,
168347,
173099,
188876,
190529,
190533,
},
["Deactivating"] = {
137622,
163144,
163163,
163346,
243086,
374872,
407415,
1230535,
1249674,
},
["Trigger Guardian Tak'u Event - Instruction"] = {
137624,
},
["Lightning Empowerment Cast"] = {
137625,
},
["Trigger Guardian Tak'u Event - Instruction - Stop"] = {
137628,
},
["Trigger Guardian Tak'u Event - Reset Scout"] = {
137630,
},
["Lightning Empowerment Impact"] = {
137631,
},
["Overload!"] = {
137632,
140973,
140974,
474419,
474430,
474432,
},
["Sewer Entrance/Exit Visual"] = {
137634,
},
["Travel to TK Citadel"] = {
137635,
},
["Travel to Sewer Entrance"] = {
137636,
},
["Storm, Earth, and Fire"] = {
138080,
138081,
138083,
138104,
138121,
138123,
138130,
178452,
178453,
196860,
229852,
229860,
229861,
229862,
411102,
},
["Return Spear"] = {
137651,
137712,
137713,
137714,
},
["Battle Rage"] = {
137653,
186480,
251350,
261175,
277038,
357870,
455869,
456513,
1234585,
1264036,
},
["Embedded Spear"] = {
137658,
},
["Wooden Explosion"] = {
137662,
144381,
144382,
},
["Wood Splinters"] = {
137665,
137667,
},
["Durumu Eye Spawn"] = {
137674,
139077,
},
["[TEST] Burst of Speed"] = {
137681,
137682,
},
["Weakened Defense"] = {
137683,
},
["Launch Spear Targeting"] = {
137684,
243552,
},
["Fire Burst"] = {
281925,
298902,
298903,
299281,
377365,
377366,
377934,
428521,
},
["Ability Controller"] = {
137719,
},
["Trigger Lu'lin"] = {
137720,
},
["Trigger Suen"] = {
137721,
},
["Cancel Submerge"] = {
137726,
},
["Kill Credit: Scout Captain Elsia"] = {
137728,
},
["Axe Blow"] = {
137732,
},
["Light of Day Controller"] = {
137738,
},
["Kill Credit: Scout Captain Daelin"] = {
137741,
},
["Haunted Steel Greaves"] = {
137766,
},
["Haunted Steel Headcover"] = {
137767,
},
["Haunted Steel Treads"] = {
137768,
},
["Haunted Steel Greathelm"] = {
137769,
},
["Haunted Steel Warboots"] = {
137770,
},
["Haunted Steel Headguard"] = {
137771,
},
["Crafted Dreadful Gladiator's Scaled Gauntlets"] = {
137772,
},
["Crafted Dreadful Gladiator's Scaled Helm"] = {
137773,
},
["Crafted Dreadful Gladiator's Scaled Legguards"] = {
137774,
},
["Crafted Dreadful Gladiator's Scaled Shoulders"] = {
137775,
},
["Crafted Dreadful Gladiator's Clasp of Cruelty"] = {
137776,
},
["Crafted Dreadful Gladiator's Clasp of Meditation"] = {
137777,
},
["Crafted Dreadful Gladiator's Greaves of Alacrity"] = {
137778,
},
["Crafted Dreadful Gladiator's Greaves of Meditation"] = {
137779,
},
["Crafted Dreadful Gladiator's Bracers of Prowess"] = {
137780,
},
["Crafted Dreadful Gladiator's Bracers of Meditation"] = {
137781,
},
["Crafted Dreadful Gladiator's Ornamented Chestguard"] = {
137782,
},
["Crafted Dreadful Gladiator's Ornamented Gloves"] = {
137783,
},
["Crafted Dreadful Gladiator's Ornamented Headcover"] = {
137784,
},
["Jump Up To Jump To Nest"] = {
138188,
},
["Crafted Dreadful Gladiator's Ornamented Legplates"] = {
137785,
},
["Crafted Dreadful Gladiator's Ornamented Spaulders"] = {
137786,
},
["Crafted Dreadful Gladiator's Girdle of Accuracy"] = {
137787,
},
["Crafted Dreadful Gladiator's Girdle of Prowess"] = {
137788,
},
["Crafted Dreadful Gladiator's Warboots of Cruelty"] = {
137789,
},
["Crafted Dreadful Gladiator's Warboots of Alacrity"] = {
137790,
},
["Crafted Dreadful Gladiator's Armplates of Proficiency"] = {
137791,
},
["Crafted Dreadful Gladiator's Armplates of Alacrity"] = {
137792,
},
["Crafted Dreadful Gladiator's Plate Chestpiece"] = {
137793,
},
["Crafted Dreadful Gladiator's Plate Gauntlets"] = {
137794,
},
["Crafted Dreadful Gladiator's Plate Helm"] = {
137795,
},
["Crafted Dreadful Gladiator's Plate Legguards"] = {
137796,
},
["Crafted Dreadful Gladiator's Plate Shoulders"] = {
137797,
},
["Crafted Dreadful Gladiator's Dragonhide Gloves"] = {
137809,
},
["Crafted Dreadful Gladiator's Dragonhide Helm"] = {
137810,
},
["Crafted Dreadful Gladiator's Dragonhide Legguards"] = {
137811,
},
["Crafted Dreadful Gladiator's Dragonhide Robes"] = {
137812,
},
["Crafted Dreadful Gladiator's Dragonhide Spaulders"] = {
137813,
},
["Crafted Dreadful Gladiator's Belt of Meditation"] = {
137814,
},
["Crafted Dreadful Gladiator's Leather Footguards of Meditation"] = {
137815,
},
["Crafted Dreadful Gladiator's Bindings of Meditation"] = {
137816,
},
["Crafted Dreadful Gladiator's Kodohide Gloves"] = {
137817,
},
["Crafted Dreadful Gladiator's Kodohide Helm"] = {
137818,
},
["Crafted Dreadful Gladiator's Kodohide Legguards"] = {
137819,
},
["Crafted Dreadful Gladiator's Kodohide Robes"] = {
137820,
},
["Crafted Dreadful Gladiator's Kodohide Spaulders"] = {
137821,
},
["Crafted Dreadful Gladiator's Belt of Cruelty"] = {
137822,
},
["Crafted Dreadful Gladiator's Leather Footguards of Alacrity"] = {
137823,
},
["Crafted Dreadful Gladiator's Bindings of Prowess"] = {
137824,
},
["Crafted Dreadful Gladiator's Wyrmhide Gloves"] = {
137825,
},
["Crafted Dreadful Gladiator's Wyrmhide Helm"] = {
137826,
},
["Crafted Dreadful Gladiator's Wyrmhide Legguards"] = {
137827,
},
["Crafted Dreadful Gladiator's Wyrmhide Robes"] = {
137828,
},
["Crafted Dreadful Gladiator's Wyrmhide Spaulders"] = {
137829,
},
["Crafted Dreadful Gladiator's Waistband of Cruelty"] = {
137830,
},
["Crafted Dreadful Gladiator's Boots of Alacrity"] = {
137831,
},
["Crafted Dreadful Gladiator's Armwraps of Accuracy"] = {
137832,
},
["Crafted Dreadful Gladiator's Ironskin Gloves"] = {
137833,
},
["Crafted Dreadful Gladiator's Ironskin Helm"] = {
137834,
},
["Crafted Dreadful Gladiator's Ironskin Legguards"] = {
137835,
},
["Crafted Dreadful Gladiator's Ironskin Spaulders"] = {
137836,
},
["Crafted Dreadful Gladiator's Ironskin Tunic"] = {
137837,
},
["Crafted Dreadful Gladiator's Copperskin Gloves"] = {
137838,
},
["Crafted Dreadful Gladiator's Copperskin Helm"] = {
137839,
},
["Crafted Dreadful Gladiator's Copperskin Legguards"] = {
137840,
},
["Crafted Dreadful Gladiator's Copperskin Spaulders"] = {
137841,
},
["Crafted Dreadful Gladiator's Copperskin Tunic"] = {
137842,
},
["Crafted Dreadful Gladiator's Waistband of Accuracy"] = {
137843,
},
["Crafted Dreadful Gladiator's Boots of Cruelty"] = {
137844,
},
["Crafted Dreadful Gladiator's Armwraps of Alacrity"] = {
137845,
},
["Crafted Dreadful Gladiator's Leather Tunic"] = {
137846,
},
["Crafted Dreadful Gladiator's Leather Gloves"] = {
137847,
},
["Crafted Dreadful Gladiator's Leather Helm"] = {
137848,
},
["Crafted Dreadful Gladiator's Leather Legguards"] = {
137849,
},
["Crafted Dreadful Gladiator's Leather Spaulders"] = {
137850,
},
["Crafted Dreadful Gladiator's Links of Cruelty"] = {
137851,
},
["Crafted Dreadful Gladiator's Links of Accuracy"] = {
137852,
},
["Crafted Dreadful Gladiator's Sabatons of Cruelty"] = {
137853,
},
["Crafted Dreadful Gladiator's Sabatons of Alacrity"] = {
137854,
},
["Crafted Dreadful Gladiator's Wristguards of Alacrity"] = {
137855,
},
["Crafted Dreadful Gladiator's Wristguards of Accuracy"] = {
137856,
},
["Crafted Dreadful Gladiator's Chain Armor"] = {
137857,
},
["Crafted Dreadful Gladiator's Chain Gauntlets"] = {
137858,
},
["Crafted Dreadful Gladiator's Chain Helm"] = {
137859,
},
["Crafted Dreadful Gladiator's Chain Leggings"] = {
137860,
},
["Crafted Dreadful Gladiator's Chain Spaulders"] = {
137861,
},
["Crafted Dreadful Gladiator's Waistguard of Meditation"] = {
137862,
},
["Crafted Dreadful Gladiator's Mail Footguards of Alacrity"] = {
137863,
},
["Crafted Dreadful Gladiator's Mail Footguards of Meditation"] = {
137864,
},
["Crafted Dreadful Gladiator's Armbands of Prowess"] = {
137865,
},
["Crafted Dreadful Gladiator's Armbands of Meditation"] = {
137866,
},
["Crafted Dreadful Gladiator's Ringmail Armor"] = {
137867,
},
["Crafted Dreadful Gladiator's Ringmail Gauntlets"] = {
137868,
},
["Crafted Dreadful Gladiator's Ringmail Helm"] = {
137869,
},
["Crafted Dreadful Gladiator's Ringmail Leggings"] = {
137870,
},
["Crafted Dreadful Gladiator's Ringmail Spaulders"] = {
137871,
},
["Crafted Dreadful Gladiator's Linked Armor"] = {
137872,
},
["Crafted Dreadful Gladiator's Linked Gauntlets"] = {
137873,
},
["Crafted Dreadful Gladiator's Linked Helm"] = {
137874,
},
["Crafted Dreadful Gladiator's Linked Leggings"] = {
137875,
},
["Crafted Dreadful Gladiator's Linked Spaulders"] = {
137876,
},
["Crafted Dreadful Gladiator's Waistguard of Cruelty"] = {
137877,
},
["Crafted Dreadful Gladiator's Mail Armor"] = {
137878,
},
["Crafted Dreadful Gladiator's Mail Gauntlets"] = {
137879,
},
["Crafted Dreadful Gladiator's Mail Helm"] = {
137880,
},
["Crafted Dreadful Gladiator's Mail Leggings"] = {
137881,
},
["Crafted Dreadful Gladiator's Mail Spaulders"] = {
137882,
},
["Summon Essence of Storms"] = {
137883,
},
["Summon Lightning Elemental"] = {
137885,
145000,
391410,
},
["Blood Beam Cosmetic"] = {
137886,
},
["Complete Quest"] = {
137887,
161822,
161870,
162463,
165885,
165887,
165888,
167134,
198751,
213132,
274764,
274765,
274766,
274767,
274768,
290060,
290061,
290062,
290063,
302885,
323455,
323456,
323457,
453167,
1301639,
1301640,
},
["Jeremy's Test Missile"] = {
137888,
},
["Force Cast Threat"] = {
137890,
},
["Twisted Fate"] = {
137891,
137893,
137943,
137950,
137962,
137963,
137964,
137965,
137967,
137975,
137986,
},
["Crafted Dreadful Gladiator's Cape of Cruelty"] = {
137907,
},
["Crafted Dreadful Gladiator's Cape of Prowess"] = {
137908,
},
["Crafted Dreadful Gladiator's Cord of Cruelty"] = {
137909,
},
["Crafted Dreadful Gladiator's Cord of Accuracy"] = {
137910,
},
["Crafted Dreadful Gladiator's Cord of Meditation"] = {
137911,
},
["Crafted Dreadful Gladiator's Treads of Cruelty"] = {
137912,
},
["Crafted Dreadful Gladiator's Treads of Alacrity"] = {
137913,
},
["Crafted Dreadful Gladiator's Treads of Meditation"] = {
137914,
},
["Crafted Dreadful Gladiator's Cuffs of Accuracy"] = {
137915,
},
["Crafted Dreadful Gladiator's Cuffs of Prowess"] = {
137916,
},
["Crafted Dreadful Gladiator's Cuffs of Meditation"] = {
137917,
},
["Crafted Dreadful Gladiator's Drape of Cruelty"] = {
137918,
},
["Crafted Dreadful Gladiator's Drape of Prowess"] = {
137919,
},
["Crafted Dreadful Gladiator's Drape of Meditation"] = {
137920,
},
["Crafted Dreadful Gladiator's Silk Handguards"] = {
137921,
},
["Crafted Dreadful Gladiator's Silk Cowl"] = {
137922,
},
["Crafted Dreadful Gladiator's Silk Trousers"] = {
137923,
},
["Crafted Dreadful Gladiator's Silk Robe"] = {
137924,
},
["Crafted Dreadful Gladiator's Silk Amice"] = {
137925,
},
["Crafted Dreadful Gladiator's Mooncloth Gloves"] = {
137926,
},
["Crafted Dreadful Gladiator's Mooncloth Helm"] = {
137927,
},
["Crafted Dreadful Gladiator's Mooncloth Leggings"] = {
137928,
},
["Crafted Dreadful Gladiator's Mooncloth Robe"] = {
137929,
},
["Crafted Dreadful Gladiator's Mooncloth Mantle"] = {
137930,
},
["Crafted Dreadful Gladiator's Satin Gloves"] = {
137931,
},
["Crafted Dreadful Gladiator's Satin Hood"] = {
137932,
},
["Crafted Dreadful Gladiator's Satin Leggings"] = {
137933,
},
["Crafted Dreadful Gladiator's Satin Robe"] = {
137934,
},
["Crafted Dreadful Gladiator's Satin Mantle"] = {
137935,
},
["Crafted Dreadful Gladiator's Cloak of Alacrity"] = {
137936,
},
["Crafted Dreadful Gladiator's Cloak of Prowess"] = {
137937,
},
["Crafted Dreadful Gladiator's Felweave Handguards"] = {
137938,
},
["Crafted Dreadful Gladiator's Felweave Cowl"] = {
137939,
},
["Crafted Dreadful Gladiator's Felweave Trousers"] = {
137940,
},
["Crafted Dreadful Gladiator's Felweave Raiment"] = {
137941,
},
["Crafted Dreadful Gladiator's Felweave Amice"] = {
137942,
},
["Bloody Explosion (REALLY HUGE)"] = {
137968,
},
["Concealing Fog"] = {
137973,
288812,
336556,
},
["Toxic Blood"] = {
137980,
169218,
169267,
170759,
},
["Nether Blood"] = {
137981,
},
["Electrically Charged Creature Counter Hidden Spell"] = {
137982,
},
["Electrically Charged Hidden Periodic Trigger Buff"] = {
137983,
},
["Call Thunder"] = {
263600,
263603,
},
["Static Electricity"] = {
137985,
},
["Trigger Ritual Lightning"] = {
137992,
137993,
},
["Focused Blast"] = {
137996,
138000,
181912,
181927,
188043,
237353,
},
["Fluidity"] = {
138002,
},
["Nullify Magic"] = {
1256009,
1256026,
1269637,
1277795,
1277796,
1294516,
1294519,
1294630,
1294631,
},
["Lightning Empowerment"] = {
138016,
222041,
},
["Golem Reset"] = {
138020,
},
["Portal Effect: Isle of the Thunder King"] = {
138022,
138024,
},
["Start Boss Fight"] = {
138031,
},
["Crystal Defense Grid"] = {
138034,
},
["Scarab Swarm"] = {
138036,
138061,
366302,
366303,
},
["Horrific Visage"] = {
216884,
408817,
410294,
},
["Meteor Shower"] = {
138042,
138045,
139248,
165864,
1291769,
1291771,
},
["Vengeful Spirit"] = {
138043,
139003,
245383,
250501,
255482,
},
["Scarab Brooch"] = {
138046,
},
["Tribal Mask"] = {
138047,
},
["Star Map"] = {
138048,
220936,
},
["Spirit Charm"] = {
138049,
},
["Thundering Sigil"] = {
138050,
},
["Zandalari Rare Aura Multicaster"] = {
138051,
},
["Perform Ritual"] = {
138054,
1289911,
1289912,
},
["Investigate"] = {
138055,
138074,
242005,
242370,
242852,
440479,
1268821,
1269199,
1298252,
},
["Blue Shadowy"] = {
138059,
},
["Red Shadowy"] = {
138065,
},
["Scenario Quest: Assault on Zeb'tula"] = {
138068,
},
["Yellow Shadowy"] = {
138069,
},
["Green Shadowy"] = {
138071,
},
["Mantle of the Thunder King"] = {
138073,
},
["Crystal Siphon - Award Item"] = {
138075,
},
["Summon Lor'Themar"] = {
138088,
138097,
139721,
},
["Rune Counter"] = {
138093,
},
["Rune Counter Decrementer"] = {
138094,
},
["Spear Barrage"] = {
138095,
138096,
138098,
154567,
154584,
154648,
},
["Siege Ballista"] = {
138100,
321564,
321565,
325477,
325529,
325558,
325574,
326224,
326230,
327790,
345237,
345238,
345239,
345242,
345243,
345244,
},
["Summon Golem"] = {
138103,
288175,
},
["Ballista Fire - Scene"] = {
138105,
139305,
139393,
139394,
},
["Hundred Spears"] = {
138108,
},
["Invoke Statue"] = {
138112,
139039,
},
["Moonbeam State World"] = {
138114,
},
["Blood Orb Visual"] = {
138116,
},
["Siege Barrier"] = {
138117,
},
["Transfusion"] = {
138118,
138378,
138399,
138908,
138909,
255577,
256958,
260666,
1265574,
1265577,
1280386,
},
["Cosmetic - Blood Beam"] = {
138119,
},
["General Trigger 7 to Aethas"] = {
138124,
},
["Force General Trigger 7 to Aethas"] = {
138125,
},
["Item - Warrior T15 DPS 4P Bonus"] = {
138126,
},
["Abandon \"Life Blood\" Clean-Up"] = {
138128,
},
["Item - Warlock T15 DPS 2P Bonus"] = {
138129,
},
["Item - Warlock T15 DPS 4P Bonus"] = {
138134,
},
["Item - Shaman T15 Enhancement 2P Bonus"] = {
138136,
},
["Dark Sky"] = {
138137,
},
["Brutal Smash"] = {
138138,
176947,
176968,
176989,
176995,
177033,
258135,
258172,
275358,
309882,
315932,
424621,
},
["Item - Shaman T15 Enhancement 4P Bonus"] = {
138141,
},
["Blessing of the Animus"] = {
138143,
138147,
},
["Item - Shaman T15 Elemental 4P Bonus"] = {
138144,
},
["Item - Shaman T15 Elemental 2P Bonus"] = {
138145,
},
["Item - Rogue T15 2P Bonus"] = {
138148,
},
["Summon Mogu Ghost"] = {
138149,
},
["Item - Rogue T15 4P Bonus"] = {
138150,
},
["Item - Priest T15 Shadow 2P Bonus"] = {
138156,
},
["Item - Priest T15 Shadow 4P Bonus"] = {
138158,
},
["Item - Paladin T15 Retribution 2P Bonus"] = {
138159,
},
["Zandalari Boat Decorations"] = {
138160,
},
["Item - Paladin T15 Retribution 4P Bonus"] = {
138164,
},
["Pool of Goo"] = {
138173,
},
["Thunder Trap"] = {
138172,
138179,
},
["Item - Monk T15 Windwalker 2P Bonus"] = {
138177,
},
["Crane Constellation"] = {
138180,
},
["Pick Animal God"] = {
138182,
},
["Spirit Channeling Cosmetic"] = {
138183,
},
["Uninteractible"] = {
138185,
138942,
140561,
181033,
249823,
253280,
253281,
336705,
},
["Invoke Crane Spirit"] = {
138186,
138189,
138207,
},
["Lightning Whirlwind"] = {
138198,
},
["Lightning Storm Visual"] = {
138192,
138193,
138194,
},
["Item - Death Knight T15 Blood 2P Bonus"] = {
138195,
},
["Item - Death Knight T15 Blood 4P Bonus"] = {
138197,
},
["Star 1"] = {
138199,
138200,
},
["Star 2"] = {
138202,
138203,
},
["Star 7"] = {
138204,
138205,
},
["Stardust Beam"] = {
138206,
},
["Survivor's Bag"] = {
138208,
138213,
138243,
},
["Drop Feed Pool"] = {
138209,
},
["Runic Power"] = {
189096,
},
["Item - Druid T15 Guardian 2P Bonus"] = {
138216,
},
["Improved Regeneration"] = {
138217,
},
["Star 3"] = {
138218,
138219,
},
["Star 4"] = {
138220,
138221,
},
["Item - Druid T15 Guardian 4P Bonus"] = {
138222,
},
["Star 5"] = {
138223,
138224,
},
["Star 6"] = {
138226,
138227,
},
["Cosmic Slash"] = {
138229,
138232,
},
["Cancel Phase"] = {
138230,
254354,
},
["Item - Monk T15 Brewmaster 2P Bonus"] = {
138231,
},
["Staggering"] = {
138233,
},
["Item - Monk T15 Brewmaster 4P Bonus"] = {
138236,
},
["Purifier"] = {
138237,
300963,
303838,
},
["Item - Paladin T15 Protection 2P Bonus"] = {
138238,
},
["Shield of Glory"] = {
138242,
},
["Item - Paladin T15 Protection 4P Bonus"] = {
138244,
},
["Despawn Chi-Ji"] = {
138245,
},
["Lightning Charge - Award Item"] = {
138247,
},
["Despawn Niuzao"] = {
138251,
},
["Despawn Xuen"] = {
138252,
},
["Despawn Yu'lon"] = {
138253,
},
["Invoke Ox Spirit"] = {
138254,
138256,
138259,
},
["Dummy Aura - Restrict Event"] = {
138255,
},
["Trigger Thunder King Dias"] = {
138258,
},
["Ox Constellation"] = {
138260,
},
["Tiger Constellation"] = {
138261,
},
["Serpent Constellation"] = {
138262,
},
["Invoke Tiger Spirit"] = {
138263,
138264,
138265,
138656,
138657,
},
["Invoke Serpent Spirit"] = {
138266,
138267,
},
["Invoke Serpent"] = {
138268,
},
["Sunreaver Construct Crate"] = {
138278,
},
["Item - Warrior T15 Protection 2P Bonus"] = {
138280,
},
["Item - Warrior T15 Protection 4P Bonus"] = {
138281,
},
["Cancel Beams"] = {
138283,
},
["Item - Druid T15 Restoration 2P Bonus"] = {
138284,
},
["Item - Druid T15 Restoration 4P Bonus"] = {
138286,
},
["Unstable Anima"] = {
338739,
},
["Item - Monk T15 Mistweaver 4P Bonus"] = {
138289,
},
["Item - Monk T15 Mistweaver 2P Bonus"] = {
138290,
},
["Item - Paladin T15 Holy 2P Bonus"] = {
138291,
},
["Item - Paladin T15 Holy 4P Bonus"] = {
138292,
},
["Item - Priest T15 Healer 2P Bonus"] = {
138293,
},
["Unstable Vita"] = {
306202,
},
["Item - Priest T15 Healer 4P Bonus"] = {
138301,
},
["Item - Shaman T15 Restoration 2P Bonus"] = {
138303,
},
["Item - Shaman T15 Restoration 4P Bonus"] = {
138305,
},
["Energy Sphere"] = {
138310,
140674,
327565,
},
["Crane Rush"] = {
138314,
138318,
144470,
144495,
},
["Item - Monk T15 Windwalker 4P Bonus"] = {
138315,
},
["Item - Mage T15 2P Bonus"] = {
138316,
},
["Materials of Creation"] = {
138321,
},
["Anima Visual"] = {
138322,
},
["Summon Essence of Anima"] = {
138323,
},
["Summon Essence of Vita"] = {
138324,
},
["Absorb Anima"] = {
138325,
341147,
},
["Absorb Vita"] = {
138326,
},
["Draw Anima"] = {
138327,
308627,
337221,
337383,
337387,
337395,
},
["Draw Vita"] = {
138328,
306090,
},
["Bubbling Anima"] = {
138335,
},
["Summon Sanguine Horror"] = {
138338,
},
["Summon Crackling Stalker"] = {
138339,
},
["Crackle"] = {
192637,
199807,
199808,
355579,
428610,
428611,
1235052,
1235058,
},
["Risen Zandalari"] = {
138342,
},
["Item - Death Knight T15 DPS 2P Bonus"] = {
138343,
},
["The Zandalari Prophecy"] = {
138344,
},
["Rumbles of Thunder"] = {
138345,
},
["Gods and Monsters"] = {
138346,
},
["Item - Death Knight T15 DPS 4P Bonus"] = {
138347,
},
["Item - Druid T15 Balance 2P Bonus"] = {
138348,
},
["Item - Druid T15 Balance 4P Bonus"] = {
138350,
},
["Nature's Grace"] = {
450347,
},
["Item - Druid T15 Feral 2P Bonus"] = {
138352,
},
["Saurok Dead Aura"] = {
138353,
},
["No Skipping"] = {
138356,
},
["Item - Druid T15 Feral 4P Bonus"] = {
138357,
},
["Jump to Boss Platform"] = {
138359,
},
["Jump to Boss Platform Area Trigger"] = {
138360,
},
["Summon Thunderhawk"] = {
138363,
},
["Saurok Dead Aura Effect (2)"] = {
138364,
},
["Item - Hunter T15 2P Bonus"] = {
138365,
},
["Item - Hunter T15 4P Bonus"] = {
138367,
},
["Plant Mogu Weapon"] = {
138368,
},
["Item - Mage T15 4P Bonus"] = {
138376,
},
["Attack Unarmed"] = {
138377,
},
["Saurok Dead Aura Mark"] = {
138383,
},
["Anima Capacity: 4"] = {
138384,
},
["Anima Capacity: 8"] = {
138385,
},
["Anima Capacity: 36"] = {
138386,
},
["Anima Capacity: 100"] = {
138387,
},
["Defense Crystal"] = {
138388,
170920,
170923,
181073,
245842,
245844,
},
["Tank Threat Multiplier"] = {
138390,
},
["Alpha Male"] = {
138391,
},
["Red Mantid Wings"] = {
138392,
},
["Blue Mantid Wings"] = {
138393,
},
["Ancestral Guise"] = {
138395,
},
["Critically Damaged"] = {
138400,
138409,
},
["Durumu Platform Maze -aktest"] = {
138402,
},
["Whole Room Slice Whole Slice -aktest"] = {
138403,
},
["Force Player to Jump to Boss Platform"] = {
138406,
},
["Summon Taoshi Aura"] = {
138407,
},
["Stealth Spawn Spell"] = {
138416,
},
["Confidence of Kros"] = {
138422,
},
["Berserker Frenzy"] = {
138427,
138540,
},
["Whole Room Slice Whole Slice -aktest B"] = {
138428,
},
["Whole Room Slice Whole Slice -aktest C"] = {
138429,
},
["Alliance Exalted Event - Lightning Beam"] = {
138431,
},
["Flame Channeling"] = {
138432,
},
["Brute Slam"] = {
138433,
},
["Wearing Quiver"] = {
138441,
},
["Hotfix 138442"] = {
138442,
},
["Bop Barrage"] = {
138444,
138445,
},
["Podling Carry Meat"] = {
138446,
},
["Acceleration Link"] = {
138451,
138452,
138453,
},
["Repulsive"] = {
138454,
138471,
},
["Seesaw"] = {
138455,
139997,
142096,
144323,
144390,
},
["Forge Fire Summon Controller"] = {
138456,
},
["Forge Fire Wave Summon"] = {
138457,
},
["Forge Fire Wave Visual"] = {
138462,
},
["Forge Fire Wave Periodic"] = {
138463,
},
["Forge Fire"] = {
138468,
325694,
325702,
325719,
},
["Strong Will"] = {
138472,
},
["Periodic Stealth Trigger"] = {
138474,
},
["Flurry of Teeth"] = {
138479,
138481,
},
["Crimson Wake"] = {
138480,
138541,
},
["Crimson Wake (Slow)"] = {
138482,
},
["Dark Soul"] = {
138483,
206227,
},
["Crimson Wake (Medium)"] = {
138484,
},
["Sand Channeling"] = {
138488,
},
["Sand Ground"] = {
138495,
},
["Volt Fissure"] = {
138507,
138508,
},
["Internal Maze Test Slice 11 [DNT]"] = {
138520,
},
["Stormbreath"] = {
138573,
139613,
},
["Rare Chest Tracking Quest"] = {
138542,
},
["Rare Boss Tracking Quest"] = {
138543,
},
["Crimson Wake (Fast)"] = {
138544,
},
["Jump Detection"] = {
138546,
138552,
138567,
},
["Start P3"] = {
138547,
177489,
},
["Ball and Chain Visual"] = {
138551,
},
["Soul Shards"] = {
245402,
246985,
295443,
310681,
},
["Burning Embers"] = {
250691,
1243634,
},
["Summon Ball and Chain"] = {
138570,
},
["Splash Aura High"] = {
138581,
},
["Splash Aura Low"] = {
138582,
},
["Quilen Hide Boots"] = {
138589,
},
["Quilen Hide Helm"] = {
138590,
},
["Dreadrunner Sabatons"] = {
138591,
},
["Dreadrunner Helm"] = {
138592,
},
["Spirit Keeper Footguards"] = {
138593,
},
["Spirit Keeper Helm"] = {
138594,
},
["Cloud Serpent Sabatons"] = {
138595,
},
["Cloud Serpent Helm"] = {
138596,
},
["Falling Blossom Treads"] = {
138597,
},
["Falling Blossom Cowl"] = {
138598,
},
["Falling Blossom Sandals"] = {
138599,
},
["Falling Blossom Hood"] = {
138600,
},
["Teleport to Skybag"] = {
138623,
237605,
},
["Celestial Roar"] = {
138624,
},
["Teleport to Brawl'gar Arena"] = {
138625,
},
["Rare Boss War Effort Progress"] = {
138626,
138635,
},
["Capture"] = {
138627,
298558,
312508,
334675,
343564,
},
["Annoyance"] = {
240584,
},
["Astral Defense"] = {
138630,
},
["Sunreaver Champion"] = {
138631,
},
["Deadly Kick"] = {
138632,
},
["Rare Boss War Effort Forcecast"] = {
138633,
},
["Kirin Tor Champion"] = {
138636,
},
["Siphon Anima"] = {
138644,
315394,
317926,
317944,
319620,
319625,
320419,
321114,
321116,
327617,
328195,
329391,
334256,
350074,
351938,
352908,
},
["Xuen's Blessed Alacrity"] = {
138645,
138855,
},
["Resurrect Nalak"] = {
138648,
},
["Launch Riding Quest"] = {
138654,
},
["Charge Impact"] = {
138661,
138847,
},
["Taoshi Jump to Ship"] = {
138663,
},
["Rare Boss Kill Tracker Aura"] = {
138665,
},
["Rare Chest Opened Tracker Aura"] = {
138666,
},
["Divine Circle of Renewal"] = {
138667,
},
["Dark Sunder"] = {
138677,
},
["Despawn Ice Comet"] = {
138679,
},
["Earth Blast"] = {
148105,
},
["Superluminal"] = {
138699,
},
["Acceleration"] = {
138703,
143411,
214128,
1246836,
},
["Gara'jal Spawn"] = {
138705,
},
["Channelcast"] = {
138709,
},
["Whirling Punch"] = {
138717,
},
["Summon Sentry Laser Bunny"] = {
138722,
139807,
157611,
232175,
298202,
401086,
405427,
},
["Summon Constellation"] = {
138723,
},
["Lifeblood"] = {
274418,
274419,
274420,
295117,
295132,
295137,
295166,
298627,
299333,
305694,
386646,
386647,
1264296,
},
["Shadowy Minion Controller Spawn"] = {
138726,
},
["FULL POWER"] = {
138729,
138734,
339318,
339319,
},
["Summon Shadowy Minions"] = {
138730,
},
["Blades"] = {
138737,
},
["Summon Felhunters"] = {
237855,
},
["Summon Doom Lord"] = {
181281,
},
["Blades of Renataki"] = {
138756,
},
["Feathers of Fury"] = {
138759,
},
["Mighty"] = {
138760,
1249169,
},
["Custom - Permanent Feign Death"] = {
138767,
192921,
},
["Trihorn Charge"] = {
138769,
138777,
255002,
255005,
260611,
260612,
},
["Empower Golem"] = {
138780,
286256,
},
["Wushoolay's Lightning"] = {
138786,
},
["Forgemaster's Axe"] = {
138791,
},
["Generic Test Spell (DLA)"] = {
138800,
},
["Summon Avenging Angel"] = {
138808,
},
["Despawn Sentry Laser Bunny"] = {
138809,
139811,
157612,
298244,
},
["Sentry Beam"] = {
138812,
139810,
157549,
157618,
232160,
232180,
232415,
232421,
286703,
298245,
310986,
401089,
1277013,
},
["Fel Flame Breath"] = {
138813,
1216514,
},
["Sky Blast"] = {
138828,
237352,
},
["Demonic Siphon"] = {
138829,
},
["Kirin Tor Sky Ward"] = {
138830,
237350,
},
["Clinging Mist"] = {
138833,
},
["Feed Pool Spawn Spell"] = {
138854,
139284,
},
["Spotted!"] = {
138857,
138954,
139809,
201935,
225488,
241829,
264786,
264798,
271247,
273372,
335900,
335970,
441129,
1258376,
},
["Kill Dohaman"] = {
138859,
},
["Blood of Power"] = {
138864,
},
["Devil's Blood Elixir"] = {
138866,
},
["Black Planar Edge, Reborn"] = {
138878,
},
["Mooncleaver, Reborn"] = {
138879,
},
["Wicked Edge of the Planes, Reborn"] = {
138880,
},
["Bloodmoon, Reborn"] = {
138881,
},
["Deep Thunder, Reborn"] = {
138884,
},
["Dragonmaw, Reborn"] = {
138885,
},
["Dragonstrike, Reborn"] = {
138886,
},
["Stormherald, Reborn"] = {
138887,
},
["Blazeguard, Reborn"] = {
138890,
},
["Lionheart Champion, Reborn"] = {
138891,
},
["Blazefury, Reborn"] = {
138892,
},
["Lionheart Executioner, Reborn"] = {
138893,
},
["Breath of Many Minds"] = {
138898,
},
["Divine Bulwark"] = {
138901,
138902,
394101,
},
["Feed Jumps Down to Hatchling"] = {
138904,
},
["Jump to Target Above Hatchling, Drop"] = {
138907,
},
["Beam to Jump Target (Non-Hatchling)"] = {
138914,
},
["Beam to Jump Target (Hatchling)"] = {
138915,
},
["Cloaked Step"] = {
138916,
},
["Thunder Pterodactyl State"] = {
138917,
},
["Feed Appearance Spell (Alternate Color)"] = {
138918,
},
["Burning Essence"] = {
160211,
},
["Success!"] = {
138930,
287004,
},
["Fail!"] = {
138933,
},
["Star Slam"] = {
138935,
372283,
},
["Summon Staff of Antonidas"] = {
138936,
},
["Summon Constellations"] = {
138940,
},
["Alliance Exalted Event - Lightning Beam - 02"] = {
138943,
},
["Summon Taoshi Maintain Aura"] = {
138945,
},
["Summon Taoshi Area Trigger Aura"] = {
138946,
},
["Float"] = {
297892,
429472,
1230623,
},
["Attacked Player"] = {
138952,
},
["Dark Bite"] = {
138956,
357124,
440266,
},
["Spark of Zandalar"] = {
138958,
},
["Zandalari Warrior"] = {
138960,
},
["Create Wild Thunder Pterrorwing Hatchling Item"] = {
138961,
},
["Perfect Aim"] = {
138963,
},
["Blessing of Zuldazar"] = {
138967,
},
["The Risen Wind"] = {
138973,
},
["Meter Visual Level 2 (45s)"] = {
138974,
},
["Meter Visual Level 3 (45s)"] = {
138975,
},
["Soul Barrier"] = {
187603,
333856,
1265924,
},
["Scenario Quest: The Fall of Shan Bu"] = {
138980,
139371,
},
["Lightning Charged - State"] = {
138981,
},
["Forgemaster's Hammer"] = {
138982,
},
["Forgemaster's Staff"] = {
138983,
},
["Securing A Future - Abandon - Clean-Up"] = {
138984,
},
["Whirling Cyclone"] = {
138986,
198371,
198409,
},
["Crane Rush Temp"] = {
138987,
},
["Lightning - State"] = {
138988,
},
["Forged in Thunder"] = {
138992,
},
["Copy Beam"] = {
139001,
},
["In North Quadrant"] = {
139006,
},
["In East Quadrant"] = {
139007,
},
["In South Quadrant"] = {
139008,
},
["In West Quadrant"] = {
139009,
},
["Crouch"] = {
139014,
},
["Storm-Stave of Antonidas"] = {
139030,
},
["Call Essence"] = {
139040,
},
["Astral Plane"] = {
139041,
139050,
},
["Summon Astral Plane"] = {
139043,
},
["Facing"] = {
139044,
},
["PvE Choice Tracking Quest"] = {
139045,
139047,
},
["PvP Choice Tracking Quest"] = {
139046,
139048,
},
["Launch PvE/PvP Choice"] = {
139049,
139861,
140461,
140462,
140463,
140464,
140465,
140466,
},
["Face Player"] = {
139053,
139359,
140749,
279804,
},
["Failed: Burning Cinders"] = {
139054,
},
["Failed: Frozen Blood"] = {
139055,
},
["Failed: Storm Cloud"] = {
139056,
},
["Failed: Frozen Solid!"] = {
139057,
},
["Failed: Rushing Winds"] = {
139058,
},
["Check: Storm Cloud"] = {
139061,
},
["Check: Frozen Solid!"] = {
139062,
},
["Check: Rushing Winds"] = {
139063,
},
["Check: Frozen Blood"] = {
139064,
},
["Check: Burning Cinders"] = {
139065,
},
["Clear Failures"] = {
139066,
},
["Corrupted Anima"] = {
139071,
},
["Corrupted Vita"] = {
139072,
},
["Ruin"] = {
139073,
142447,
279947,
309852,
350447,
351228,
387103,
},
["Durumu Has Eye Passenger 1"] = {
139079,
},
["Durumu Has Eye Passenger 2"] = {
139080,
},
["Durumu Has Eye Passenger 3"] = {
139081,
},
["Durumu Has Eye Passenger 4"] = {
139082,
},
["Durumu Has Eye Passenger 5"] = {
139083,
},
["Durumu Has Eye Passenger 6"] = {
139084,
},
["Durumu Has Eye Passenger 7"] = {
139085,
},
["Durumu Has Eye Passenger 8"] = {
139086,
},
["Durumu Spawn Spell"] = {
139089,
},
["Summon Nest Guardian"] = {
139090,
},
["Save IDs"] = {
139101,
},
["Mind Daggers"] = {
139108,
},
["Bloody Chomp"] = {
139113,
},
["Thunder's Boon"] = {
139118,
139119,
},
["Leaping Rend"] = {
139122,
139135,
},
["Summon Pterrorwing"] = {
139123,
},
["Astral Endurance"] = {
139127,
},
["Loot Room Key Tracking Quest"] = {
139131,
},
["Wall Scene Completion"] = {
139132,
},
["Mastermind"] = {
391151,
},
["Electrical Storm Pre-Target"] = {
139137,
},
["Orange Fog Beast Invisibility"] = {
139143,
},
["Thunderwing Captured Tracking Quest"] = {
139145,
},
["Purple Fog Beast Invisibility"] = {
139150,
},
["Green Fog Beast Invisibility"] = {
139151,
},
["Found"] = {
139152,
1255850,
},
["Summon Orange Fog Beast"] = {
139154,
},
["Summon Purple Fog Beast"] = {
139155,
},
["Summon Green Fog Beast"] = {
139156,
},
["Standing at Attention"] = {
139164,
},
["Gentle, Yet Firm"] = {
139168,
289547,
},
["Eye of Brutality"] = {
139170,
},
["Frost Spike"] = {
139174,
139181,
283892,
},
["Anduin's Broken Leg"] = {
139175,
},
["Bell Shake"] = {
139179,
},
["Pass"] = {
139183,
289552,
},
["Crystalline Shield"] = {
300620,
},
["Lightning Pole"] = {
139187,
},
["Eternal Banishment"] = {
215976,
},
["The Power of the Storm"] = {
139188,
},
["Air Jump"] = {
139191,
139194,
},
["Reception"] = {
139193,
289549,
},
["5.2 Treasure Room Access"] = {
139199,
},
["Blue Ray Tracking"] = {
139202,
},
["Infrared Tracking"] = {
139204,
},
["Seal of the Loa"] = {
139212,
295973,
},
["Blood Pool"] = {
139219,
146012,
291535,
398919,
},
["Blood Drip"] = {
139221,
139222,
146011,
151039,
151040,
195601,
},
["Dropped"] = {
139224,
149860,
205515,
208774,
210728,
210729,
289548,
},
["Clear Quest (Dominance Offensive I)"] = {
139225,
},
["Light of the Loa"] = {
286235,
},
["Troll Illusion"] = {
139229,
},
["Impenetrable Shield"] = {
139230,
},
["Zandalari Eyeball Cosmetic"] = {
139232,
},
["See Wrathion Upstairs"] = {
139244,
},
["Periodic Taunt Targetting"] = {
139245,
},
["See Guards Upstairs"] = {
139246,
},
["Catch Me"] = {
139247,
},
["Clear Quest (Operation Shieldwall I)"] = {
139253,
},
["Egg Jump"] = {
139254,
},
["Egg Jump B"] = {
139255,
},
["Clear Quest (Golden Lotus I)"] = {
139256,
},
["Clear Quest (Shado-Pan I)"] = {
139257,
},
["Clear Quest (August Celestials I)"] = {
139258,
},
["Clear Quest (The Klaxxi I)"] = {
139259,
},
["Break Spine"] = {
139260,
},
["Ritualist Death VO"] = {
139263,
},
["Prevent Fall Damage"] = {
139265,
355024,
},
["Forge"] = {
139266,
370508,
},
["Prevent Fall Damage Area Trigger"] = {
139268,
},
["Gatekeeper's Orb"] = {
140690,
},
["Kneeling Cosmetic"] = {
139276,
},
["Force Field"] = {
139277,
},
["Join Player Party"] = {
413568,
430678,
},
["Trigger Sunreaver Captive"] = {
139287,
},
["Kirin Tor Imprisonment"] = {
139288,
},
["Sunreaver Imprisonment"] = {
139289,
},
["Trigger Kirin Tor Captive"] = {
139290,
},
["Summon Fishing Target Bunny"] = {
139291,
},
["Moon Dust"] = {
139292,
},
["Summon Ice Wall Collision"] = {
139293,
},
["Smash & Grab Energize"] = {
139294,
},
["Cheep"] = {
139296,
139298,
140129,
140227,
140570,
},
["Eating Filth"] = {
139297,
},
["Set Horde/Alliance Flag"] = {
139299,
},
["Summon Wrathion Whelp"] = {
139300,
},
["Tenwu Exit Triggered Credit"] = {
139303,
},
["Summon Silver Covenant Hippogryph"] = {
139308,
},
["Frenzied Consumption"] = {
139311,
139313,
},
["Rot"] = {
203535,
203536,
},
["Priceless Zandalari Vase"] = {
139329,
},
["Taoshi Marker"] = {
139338,
},
["Training Dummy Cosmetic Mask"] = {
139339,
},
["Falling Vase Explosion"] = {
139346,
},
["Thunder Smash Dummy"] = {
139357,
},
["Spirit Lantern"] = {
139364,
},
["Purge Xerrath"] = {
139366,
},
["Siphoned Essence of Yu'lon"] = {
139369,
},
["Siphoned Essence of Xuen"] = {
139372,
},
["Siphoned Essence of Niuzao"] = {
139373,
},
["Siphoned Essence of Chi-Ji"] = {
139374,
},
["Summon Wrathion Intro"] = {
139384,
},
["Bestial Roar"] = {
139385,
225393,
225395,
396991,
},
["Event Cleanup"] = {
139386,
140001,
140098,
140132,
140266,
142542,
146711,
},
["Glowing Jade Lungfish Spawn"] = {
139387,
},
["Player Kill Handler"] = {
139389,
},
["Player Kill Credit"] = {
139390,
283324,
283326,
316669,
},
["Fishing Raft"] = {
139391,
},
["Fish Dynamite"] = {
139392,
},
["Thunder Forge Buff"] = {
139401,
139431,
},
["Waves of Fury"] = {
139402,
139404,
139424,
139427,
},
["Thunder Forge Buff Periodic"] = {
139422,
},
["Wild Fire Omni Channel"] = {
139426,
},
["Portal Effect: Violet Rise"] = {
139428,
},
["Wild Fire Balls"] = {
139433,
},
["Wild Fire Balls Impact"] = {
139435,
},
["Portal Effect: Dawnseeker Promontory"] = {
139436,
},
["Wild Frost Omni Channel"] = {
139439,
},
["Wild Frost Balls"] = {
139440,
},
["Wild Frost Balls Impact"] = {
139441,
},
["Meteor Storm"] = {
139443,
139447,
248333,
248334,
248335,
1240262,
},
["Summon Wu Kao Ambusher"] = {
139446,
},
["GT to Taran Zhu"] = {
139449,
},
["GT to Taoshi"] = {
139450,
},
["GT to Lor'themar"] = {
139451,
},
["Wild Poison Omni Channel"] = {
139452,
},
["Wild Arcane Omni Channel"] = {
139453,
},
["Wild Fire Directed Channel"] = {
139454,
},
["Wild Fire Ready Directed Channel"] = {
139455,
},
["Horde Shipyard Scenario Breadcrumb"] = {
139457,
},
["Ride Dinosaur"] = {
139460,
},
["Launch Alliance Panda Riding Quest"] = {
139471,
},
["Launch Blood Elf Riding Quest"] = {
139472,
},
["Launch Draenei Riding Quest"] = {
139473,
139486,
},
["Launch Dwarf Riding Quest"] = {
139474,
},
["Launch Gnome Riding Quest"] = {
139475,
},
["Launch Goblin Riding Quest"] = {
139476,
},
["Launch Horde Pandaren Riding Quest"] = {
139478,
},
["Launch Human Riding Quest"] = {
139479,
},
["Launch Night Elf Riding Quest"] = {
139480,
},
["Launch Orc Riding Quest"] = {
139481,
},
["Launch Tauren Riding Quest"] = {
139482,
},
["Launch Troll Riding Quest"] = {
139483,
},
["Launch Undead Riding Quest"] = {
139484,
},
["Dark Winds"] = {
139485,
254249,
254251,
254252,
254253,
},
["Wild Frost Directed Channel"] = {
139500,
},
["Wild Frost Ready Directed Channel"] = {
139501,
},
["Wild Poison Balls"] = {
139504,
},
["Cocooned"] = {
139506,
260791,
287444,
287446,
287455,
287457,
452075,
453474,
453475,
455508,
455509,
455518,
455519,
1304384,
},
["Wild Poison Balls Impact"] = {
139507,
},
["Wild Poison Directed Channel"] = {
139509,
},
["Wild Poison Ready Directed Channel"] = {
139510,
},
["Bloodstorm"] = {
139512,
139514,
274802,
274804,
304584,
},
["Wild Arcane Balls"] = {
139513,
},
["Wild Arcane Balls Impact"] = {
139515,
},
["Wild Arcane Directed Channel"] = {
139517,
},
["Wild Arcane Ready Directed Channel"] = {
139518,
},
["Throw Dice"] = {
139519,
1216191,
1216196,
1216197,
1216198,
1216199,
1216200,
},
["Stolen Raft"] = {
139520,
},
["Flavor Event Tracking Aura"] = {
139521,
},
["Play Event if Eligible"] = {
139523,
},
["Play Event after turning in Reputation Quest"] = {
139524,
},
["Mark of the Wu Kao"] = {
139533,
},
["Spellblade Area Trigger"] = {
139534,
},
["Activation Sequence"] = {
139537,
},
["Hu'seng the Gatekeeper Asleep"] = {
139538,
},
["Launch Horde Flying Quest"] = {
139539,
410195,
},
["Launch Alliance Flying Quest"] = {
139540,
410196,
},
["Launch Flying Quest"] = {
139541,
410194,
},
["Ninja Rope Channel"] = {
139542,
},
["Wu Kao Descent"] = {
139543,
},
["Al'Chukla Lightning Ball"] = {
139562,
},
["Face Vehicle"] = {
139563,
},
["Alliance Shipyard Scenario Breadcrumb"] = {
139566,
},
["GT to Jaina"] = {
139567,
},
["Combo Point Delayed"] = {
139569,
},
["Shipyard Scenario Credit"] = {
139572,
},
["To the Skies Credit"] = {
139573,
},
["Warlord Teng Credit"] = {
139575,
},
["Electromancer Ju'le Credit"] = {
139576,
},
["Incomplete Drakkari Colossus Credit"] = {
139577,
},
["Scenario Quest: Assault on Shaol'mara"] = {
139581,
},
["Elemental Blood of Megaera"] = {
139586,
139587,
139588,
139589,
},
["Ping Al'Chukla"] = {
139591,
},
["Fury of the Sunreaver Onslaught"] = {
139592,
},
["Wrath of the Kirin Tor Offensive"] = {
139593,
},
["Set Health to Demon Creator Health"] = {
139615,
},
["Chain Swipe"] = {
139629,
139630,
139632,
139634,
},
["Chain Pull"] = {
139635,
139636,
139637,
154186,
158414,
163007,
167241,
167283,
174034,
175022,
177379,
178081,
182119,
182122,
190344,
252070,
},
["5.2 Intro Quest - Horde"] = {
139638,
},
["5.2 Intro Quest - Alliance"] = {
139640,
},
["Constriction"] = {
139642,
139643,
139886,
},
["Al'Chukla Lightning Hand"] = {
139644,
},
["Thermal Collapse"] = {
139645,
139911,
139970,
},
["Horridon Loot"] = {
139659,
},
["Zandalari Troll Council Loot"] = {
139661,
},
["Tortos Loot"] = {
139662,
},
["Magaera Loot"] = {
139663,
},
["Ji'kun, the Ancient Mother Loot"] = {
139664,
},
["Durumu the Forgotten Loot"] = {
139665,
},
["Primordious Loot"] = {
139666,
},
["Dark Animus Loot"] = {
139667,
},
["Ra-den Loot"] = {
139668,
},
["Iron Qon Loot"] = {
139669,
},
["The Empyreal Queens Loot"] = {
139670,
},
["Lei Shen, The Thunder King Loot"] = {
139671,
},
["Jin'rokh the Breaker Loot"] = {
139673,
},
["Jin'rokh the Breaker Bonus"] = {
139674,
},
["Horridon Bonus"] = {
139677,
},
["Zandalari Troll Council Bonus"] = {
139679,
},
["Tortos Bonus"] = {
139680,
},
["Magaera Bonus"] = {
139682,
},
["Storm Attraction"] = {
139925,
},
["Ji'kun, the Ancient Mother  Bonus"] = {
139684,
},
["Ancestral Arrival"] = {
139685,
},
["Durumu the Forgotten Bonus"] = {
139686,
},
["Primordious Bonus"] = {
139687,
},
["Dark Animus Bonus"] = {
139688,
},
["Iron Qon Bonus"] = {
139689,
},
["The Empyreal Queens Bonus"] = {
139690,
},
["Lei Shen, The Thunder King Bonus"] = {
139691,
},
["Ra-den Bonus"] = {
139692,
},
["Oondasta Loot"] = {
139694,
140807,
},
["Arcane Missile Primer"] = {
139695,
},
["Throw Lance"] = {
139696,
139697,
139698,
316779,
},
["Jin'rokh the Breaker - LFR Rep Gain"] = {
139699,
},
["Horridon - LFR Rep Gain"] = {
139700,
},
["Zandalari Troll Council - LFR Rep Gain"] = {
139701,
},
["Tortos - LFR Rep Gain"] = {
139702,
},
["Magaera - LFR Rep Gain"] = {
139703,
},
["Ji'kun, the Ancient Mother - LFR Rep Gain"] = {
139704,
},
["Durumu the Forgotten - LFR Rep Gain"] = {
139705,
},
["Primordious - LFR Rep Gain"] = {
139706,
},
["Dark Animus - LFR Rep Gain"] = {
139708,
},
["Iron Qon - LFR Rep Gain"] = {
139709,
},
["The Empyreal Queens - LFR Rep Gain"] = {
139710,
},
["Lei Shen, The Thunder King - LFR Rep Gain"] = {
139711,
},
["Stand Variant"] = {
139716,
139717,
139719,
},
["Summon Vereesa"] = {
139722,
139725,
},
["Summon Elsia"] = {
139726,
139727,
},
["Summon Orc Grunt"] = {
139728,
},
["Summon Human Peasant"] = {
139729,
},
["Summon Student of Chi-Ji"] = {
139731,
},
["Fight loose"] = {
139732,
},
["Summon Shado-Pan"] = {
139733,
},
["Summon Klaxxi"] = {
139734,
},
["Summon Filled Crate"] = {
139735,
},
["Carrying A Box"] = {
139737,
139738,
139739,
139740,
139741,
144392,
144394,
153899,
168204,
227358,
427283,
},
["Scenario Quest: To the Skies!"] = {
139742,
139743,
},
["Training Project: Ghost Iron Pins"] = {
139745,
},
["Training Project: Simple Eating Utensils"] = {
139746,
},
["Training Project: Ghost Iron Wok"] = {
139747,
},
["Training Project: Ghost Iron Ladle"] = {
139748,
},
["Training Project: Ghost Iron Poker"] = {
139749,
},
["Training Project: Ghost Iron Hook"] = {
139750,
},
["Training Project: Ghost Iron Spatulas"] = {
139751,
},
["Training Project: Decorative Spoons"] = {
139753,
},
["Training Project: Ghost Iron Spade"] = {
139754,
},
["Training Project: Ghost Iron Needles"] = {
139755,
},
["Training Project: Ghost Iron Barrel"] = {
139756,
},
["Training Project: Ghost Iron Saw"] = {
139757,
},
["Training Project: Ghost Iron Wire"] = {
139759,
},
["Training Project: Ghost Iron Pot"] = {
139760,
},
["Training Project: Ghost Iron Cups"] = {
139761,
},
["Training Project: Ghost Iron Bowls"] = {
139762,
},
["Training Project: Ghost Iron Bells"] = {
139763,
},
["Training Project: Ghost Iron Crate"] = {
139764,
},
["Latent Energy"] = {
139766,
182008,
188908,
},
["Toss Fishy Potion"] = {
139768,
},
["Cosmic Strike"] = {
139772,
139774,
139788,
139789,
139790,
},
["Banner of the Mantid Empire"] = {
139773,
139776,
},
["Stone Smash"] = {
139777,
213578,
216124,
216189,
289004,
},
["Ancient Sap Feeder"] = {
139779,
},
["The Praying Mantid"] = {
139780,
},
["Inert Sound Beacon"] = {
139781,
},
["Remains of a Paragon"] = {
139782,
},
["Mantid Lamp"] = {
139783,
},
["Pollen Collector"] = {
139784,
},
["Kypari Sap Container"] = {
139785,
},
["Mantid Sky Reaver"] = {
139786,
},
["Sonic Pulse Generator"] = {
139787,
},
["Loot!"] = {
139792,
303778,
},
["Statue Chest Summon"] = {
139793,
},
["Wild Smash"] = {
139795,
139796,
139797,
},
["Flame Tile"] = {
250450,
},
["Cloud Tile"] = {
139800,
250459,
330751,
},
["Lightning Tile"] = {
250456,
},
["Arrow Tile"] = {
139802,
298296,
},
["Saurok Treasure Summon"] = {
139813,
},
["Triumphant Roar"] = {
139815,
140920,
140921,
203712,
354405,
},
["Cinders"] = {
139834,
},
["Something Foul is Afoot"] = {
139825,
},
["Agony and Anima"] = {
139826,
},
["Zao'cho the Wicked"] = {
139827,
},
["Rocks Fall, People Die"] = {
139828,
},
["Eyes of the Thunder King"] = {
139829,
},
["Taming the Tempest"] = {
139830,
},
["Requiem for a Queen"] = {
139831,
},
["Goop"] = {
139833,
},
["Frozen Fist"] = {
139837,
},
["Toss Money"] = {
139849,
},
["Torrent of Ice"] = {
139857,
139866,
139870,
139890,
140213,
},
["Stormbringing"] = {
139871,
},
["Player Farm - Summon Squatting Virmen (Stunned)"] = {
139879,
},
["Mod Scale -10% [DNT]"] = {
139880,
},
["Ouch!"] = {
139882,
423654,
1215576,
},
["Reduce Critical Strike Damage"] = {
139883,
},
["Increased PVP Power (2H PVP Weapon Budget) Tyrannical Elite"] = {
139891,
},
["Master Plow Effect - Occupied Soil"] = {
139892,
},
["Player Farm - Criteria Debug - 00 All Occupied Soil"] = {
139893,
},
["Thermal Strike"] = {
139894,
},
["Player Farm - Reverse Cast Summon Squatting Virmen (Stunned)"] = {
139896,
},
["Virmen Dust Puff"] = {
139897,
},
["Player Farm - Summoned Demon Aura Removed"] = {
139905,
},
["Player Farm - Occupied Soil Ping (Stunned)"] = {
139906,
},
["Weekly 5-Man Boss Tracking Quest"] = {
139912,
},
["Thermodynamics"] = {
139913,
},
["[DND] Pierre"] = {
139915,
},
["Summon Farmer Yoon"] = {
139916,
},
["Thermal Expansion"] = {
139917,
},
["[DND] Pierre 1"] = {
139918,
},
["[DND] Pierre 2"] = {
139920,
},
["[DND] Summon Basic Campfire - Pierre"] = {
139929,
},
["[DND] Despawn Basic Campfire - Pierre"] = {
139930,
},
["Intro Scene Prevention Aura"] = {
139935,
},
["Hydra Frenzy"] = {
139942,
},
["Summon Stern Eye Wrapper [DNT]"] = {
139946,
},
["Anim Replacement: Swim/Fly -> Walk"] = {
139950,
},
["Left Knockback"] = {
139953,
},
["Right Knockback"] = {
139954,
},
["Timed Run Started Spell"] = {
139955,
},
["Thunder Forged Spear Cosmetic Sparkles"] = {
139956,
},
["Empower Lightning Lance"] = {
139959,
},
["Hozen Faction Set, Hated"] = {
139962,
},
["Overwhelming Darkness"] = {
139964,
252909,
353040,
353491,
359932,
1286258,
1286263,
1286264,
},
["Dest Facing Targeting Primer"] = {
139985,
},
["See Anduin's Cane in Mason's Folly"] = {
139988,
},
["See Anduin at Mason's Folly"] = {
139989,
},
["Summon Leeching Sha"] = {
139990,
},
["Mason's Folly Finale Event"] = {
139999,
},
["Limited Time"] = {
140000,
},
["Hold the Lightning Lance"] = {
140004,
},
["Scenario Completion Blackout Aura"] = {
140005,
},
["Summon Treasure Saurok"] = {
140008,
},
["Suddenly, a Treasure Saurok!"] = {
140009,
},
["Eternal Slumber"] = {
140011,
339372,
},
["Lightning Lance Strike"] = {
140012,
},
["Al'chukla Credit"] = {
140015,
},
["Sheathed Lightning Lance"] = {
140017,
},
["Charged Beam (Right Hand)"] = {
140020,
},
["Heavy Chains"] = {
140030,
140032,
299059,
340100,
},
["Pet Saver Aura"] = {
140033,
145318,
},
["Ji-Kun Pet Saver Area Triggers [DNT]"] = {
140035,
140037,
},
["Clear Phase"] = {
140038,
},
["Malfunctioning Arcane Amplifier"] = {
140042,
},
["Lightning Tree Strike"] = {
140043,
},
["Cinders Backup"] = {
140053,
},
["Summon Player Mount"] = {
140056,
140093,
140119,
140126,
},
["Teleport to Thunder Isle"] = {
140059,
140125,
},
["Fiery Hand"] = {
140066,
},
["Pack Leader"] = {
140070,
197080,
452155,
452195,
},
["Teleport to Graveyard"] = {
140072,
},
["Crown of Heaven Creation"] = {
140073,
},
["Leaving Mission Bounds"] = {
140078,
},
["Berserker Rush"] = {
140079,
158986,
159001,
159002,
159004,
159028,
159029,
159055,
160460,
163180,
163823,
170208,
170211,
},
["Fiery Missiles"] = {
140083,
},
["Far Left Knockback"] = {
140085,
},
["Far Right Knockback"] = {
140086,
},
["Mission Bounds Protection"] = {
140089,
140792,
},
["Summon Boardgame Event Bunny"] = {
140091,
},
["Infected Talons"] = {
140094,
158498,
},
["Stairway Action Trigger Delay"] = {
140096,
},
["Summon Intro Scene"] = {
140097,
140130,
142541,
146710,
},
["Thunder Forged Spear Cosmetic (Lightning Strikes)"] = {
140100,
},
["See Anduin Upstairs"] = {
140104,
},
["Rage of the Zandalari"] = {
140108,
},
["Two-Handed Strike"] = {
140112,
},
["Fel Energy"] = {
140116,
140135,
140136,
140137,
140141,
140159,
140160,
140161,
140163,
140164,
215378,
233111,
239496,
240121,
},
["Barrier Stance"] = {
140117,
},
["Expose Self"] = {
140131,
140133,
},
["Nether Wyrm Spawn"] = {
140151,
},
["Summon Zandalari Rider"] = {
140153,
},
["Force Cast - Summon Zandalari Rider"] = {
140155,
},
["Shoot - Zandalari Mount"] = {
140157,
},
["Shoot - Zandalari Troll"] = {
140158,
},
["Training Project: Ghost Iron Picks"] = {
140165,
},
["Training Project: Ghost Iron Frames"] = {
140166,
},
["Training Project: Ghost Iron Pans"] = {
140167,
},
["Training Project: Ghost Iron Statue"] = {
140168,
},
["Create Tile Trap Area Trigger"] = {
140170,
140786,
298298,
},
["Loot Room Completion Area"] = {
140172,
},
["Bonus Burial Trove Key"] = {
140174,
},
["Create Shan'ze Ritual Stones"] = {
140175,
},
["Create Shan'ze Ritual Stones Timer"] = {
140176,
},
["Nether Spike"] = {
211478,
246090,
},
["Magnificent Hide Pack"] = {
140185,
},
["Wrathion's Wings"] = {
140197,
140520,
},
["Curse of Stone"] = {
182131,
369365,
},
["Wrathion Comment"] = {
140214,
},
["Reverberating Smash"] = {
140220,
140221,
140224,
140225,
},
["Lightning Crack"] = {
140236,
140239,
140240,
140241,
140261,
},
["Zul'chaka Cosmetic"] = {
140237,
},
["Ra-den - LFR Rep Gain"] = {
140242,
},
["Eternal Spirit"] = {
140247,
},
["Wave of Might"] = {
140254,
140256,
140259,
},
["Purple Fire Cosmetic"] = {
140255,
},
["Stealing Workshop Orders"] = {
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
["Straight Shot"] = {
140267,
},
["Straight Shot Precast"] = {
140273,
},
["Blood Diffusion"] = {
140279,
},
["Player Targeted Fire Balls"] = {
140280,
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
["Kirin Tor Beacon"] = {
140292,
140294,
},
["Roll the Bones"] = {
140293,
193316,
208244,
285171,
315508,
473248,
1214909,
},
["Sunreaver Beacon"] = {
140297,
140298,
},
["Zapped"] = {
372980,
442324,
444247,
},
["Add to Participating Percentage"] = {
140302,
140303,
},
["Quest Turn-In Check"] = {
140304,
140305,
},
["Sun Slash"] = {
140311,
},
["Tactical Retreat"] = {
140312,
339651,
339654,
366866,
366869,
389688,
389890,
},
["Powerful Spin"] = {
140313,
140314,
},
["Waves of Light"] = {
140330,
},
["Wings of Vengeance"] = {
140331,
},
["Thunder Forge Charging"] = {
140334,
140487,
},
["Brew Barrel"] = {
140335,
},
["Holding the Heart"] = {
140338,
},
["Grasp of Dread"] = {
140344,
},
["Summon Taoshi's Bomb"] = {
140345,
},
["Force Projection"] = {
140347,
},
["Valorous Spin"] = {
140349,
},
["Unberserk"] = {
140352,
},
["Fire Spouts"] = {
140357,
140373,
},
["Shellwind"] = {
140356,
},
["Dead Leviathan Cosmetic"] = {
140359,
},
["Arcane Pull"] = {
140360,
385351,
385353,
},
["Jump to Target"] = {
140361,
},
["Glacial Spike"] = {
214325,
338488,
338493,
1292270,
1294151,
1294155,
},
["Quest Bang for PvE vs. PvP Choice"] = {
140379,
},
["Shield of Hydra Sputum"] = {
140380,
},
["Thunder Forge Charge"] = {
140382,
140489,
},
["Destroy Staff of Antonidas"] = {
140386,
},
["Trigger Iris Cinematic"] = {
140388,
},
["Call Pterrorwing"] = {
140389,
},
["Mighty Sweep"] = {
140390,
},
["Keg Toss"] = {
140391,
140392,
146213,
146214,
},
["Teleport to Saurok Creation Pit"] = {
140395,
},
["Fetid Quake"] = {
140397,
140405,
140406,
140407,
},
["Wallop"] = {
140398,
161397,
162306,
174087,
174464,
257817,
257818,
260214,
363388,
432068,
456246,
458228,
458685,
459799,
1216186,
1252738,
1252741,
},
["Straight Shot Missile"] = {
140399,
},
["Piercing Cry"] = {
140408,
144039,
241293,
241790,
},
["Devilsaur's Stomp"] = {
140409,
},
["Devilsaur's Bellow"] = {
140411,
},
["Gravity Smash"] = {
140412,
140413,
140420,
},
["Strength of the Loa"] = {
140415,
140422,
},
["Loa of the Ravasaur"] = {
140417,
},
["Acidic Regurgitation"] = {
140427,
},
["Wake Drunkard"] = {
140426,
},
["Passed Out"] = {
140430,
174794,
332501,
},
["Hangover"] = {
140432,
},
["Splitting Headache"] = {
140434,
},
["Recuperate"] = {
140435,
177928,
314597,
1231411,
1231418,
1248165,
},
["Strike from the Shadows"] = {
140437,
140438,
196958,
222775,
248139,
},
["Wipe Threat on Non Tanks"] = {
140440,
},
["Ambushed"] = {
140447,
},
["Shake Off"] = {
140448,
219109,
219111,
297284,
},
["Smoke Bombs"] = {
140467,
140625,
},
["Summon Channel Target"] = {
140473,
},
["Pull Nearby Targets"] = {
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
["Frozen Rune Trap"] = {
140485,
},
["Deactivate Force Field"] = {
140500,
},
["Malaise"] = {
140501,
},
["Volatile Pool"] = {
140506,
},
["Volatile Mutation"] = {
374372,
376212,
376278,
},
["Volatile Mutate Primordius"] = {
140509,
},
["Cease"] = {
140511,
140514,
140515,
140517,
140519,
},
["Rivers of Blood"] = {
140526,
140550,
140556,
},
["Desist"] = {
140531,
},
["Sturdy"] = {
140532,
253785,
},
["Empower Axe"] = {
140543,
},
["Mutated Abomination"] = {
140544,
},
["Fully Mutated"] = {
140546,
140706,
},
["Save/Dismiss Pet"] = {
140557,
290841,
},
["Restore Pet"] = {
140558,
161132,
},
["Break Player Targetting"] = {
140562,
},
["Touch of Ksu'la"] = {
140568,
},
["Lesson of Icarus"] = {
140571,
},
["Eternal Guardian Spawn"] = {
140577,
},
["Bell Channel"] = {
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
["Fungal Explosion"] = {
140596,
},
["Moira's Majesty"] = {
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
["Shale Shards"] = {
140616,
},
["Disappear"] = {
149501,
149502,
},
["Crystal Barbs"] = {
140619,
},
["Fungi Spores"] = {
140620,
},
["Activate Bell"] = {
140627,
},
["Brown Mantid Wings"] = {
140633,
},
["Conjure Elementals"] = {
140634,
140635,
140636,
},
["Zero Critical Strike Chance"] = {
140664,
},
["Cancel Scene Aura"] = {
140670,
},
["Horrifying Roar"] = {
140673,
232331,
425035,
},
["Throw Stalactite"] = {
140677,
},
["Corrosive Breath"] = {
162236,
283621,
},
["Flagquest The Mission"] = {
140698,
},
["Crystal Shell: Full Capacity!"] = {
140701,
},
["Defending the Rift Kill Credit - backup"] = {
140705,
},
["Channeling Storms"] = {
140708,
},
["Gob Squad Recruit"] = {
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
["Correct Drink"] = {
140738,
},
["Incorrect Drink"] = {
140739,
},
["Mingus Actor Slain"] = {
140745,
},
["Titan's Wrath"] = {
223132,
390524,
},
["Ball Target"] = {
140770,
140771,
465285,
},
["Ping Quilen Statue Mount Bunny"] = {
140773,
},
["Destroy Sceptre"] = {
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
["Hexagon Master"] = {
140828,
},
["Auto Poison"] = {
140829,
},
["Summon Poison"] = {
140830,
},
["Dreadful Poison"] = {
140831,
140999,
141000,
141002,
141007,
141012,
},
["Internal Brawl Test"] = {
140840,
},
["Crafted Dreadful Gladiator's Scaled Chestpiece"] = {
140841,
},
["Crafted Dreadful Gladiator's Dreadplate Shoulders"] = {
140842,
},
["Crafted Dreadful Gladiator's Dreadplate Legguards"] = {
140843,
},
["Crafted Dreadful Gladiator's Dreadplate Helm"] = {
140844,
},
["Crafted Dreadful Gladiator's Dreadplate Gauntlets"] = {
140845,
},
["Crafted Dreadful Gladiator's Dreadplate Chestpiece"] = {
140846,
},
["Ocular Stasis"] = {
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
["Fistfight"] = {
140858,
},
["Dodge Left"] = {
140859,
},
["Dodge Right"] = {
140860,
},
["Dodge Back"] = {
140861,
},
["Right Hook"] = {
140862,
141100,
330264,
},
["I am Nibbly"] = {
140864,
},
["Nibblybuff"] = {
140865,
},
["Life Drain Warning[DNT]"] = {
140866,
},
["Extreme Hozen-Fu Effect"] = {
140872,
},
["Dodge Return"] = {
140873,
},
["Summon Ty'thar Vehicle"] = {
140875,
},
["Alliance Mine Cart"] = {
140876,
},
["Admiral Rogers Script Effect"] = {
140885,
},
["Ty'thar Death Prevention Aura"] = {
140887,
},
["Kapow!"] = {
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
["Deploy Boom Box"] = {
140912,
},
["Knockdown!"] = {
140913,
},
["Get Back Up"] = {
140915,
},
["Lite Fuses"] = {
140918,
},
["Sealed Gate"] = {
140923,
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
["Boom Box"] = {
140930,
},
["Summon Direhorn Spirit"] = {
140945,
140947,
},
["Dire Fixation"] = {
140946,
},
["Weak Link"] = {
140948,
140949,
},
["Gloves Up"] = {
140957,
},
["Throw Luckydo"] = {
140962,
},
["Summon Luckydo"] = {
140964,
},
["Throw Luckydon't"] = {
140967,
},
["Summon Luckydon't"] = {
140968,
},
["Throw Luckydo(n't)"] = {
140969,
},
["Luckydon't"] = {
140975,
},
["Corrupt Goblin"] = {
140980,
143386,
},
["Aria of Bad Luckydo"] = {
140986,
},
["Npc Join Player Party Test Spell (Internal Only)"] = {
140989,
},
["Smallest Bomb Slain"] = {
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
["Spit Pool"] = {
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
358428,
358429,
},
["Summon Bad Luckydo"] = {
141019,
},
["Call Bad Luckydo"] = {
141020,
},
["Bad Luckydo"] = {
141027,
},
["Got my Grummlepack"] = {
141029,
},
["Feathery Detonation"] = {
141039,
},
["Jump Nearby on Spawn"] = {
141040,
},
["Fists of Flurry"] = {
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
["Creepy Hop"] = {
141053,
},
["Overcharged!"] = {
293935,
},
["Rock, Paper, Scissors!"] = {
141060,
141206,
},
["Cast Filter[DNT]"] = {
141062,
289554,
},
["Lady Hat"] = {
141063,
},
["Overcharging Tesla Coil"] = {
141065,
},
["Flutter"] = {
141066,
423064,
1259692,
},
["Rock"] = {
141067,
141070,
338290,
338292,
338299,
338314,
338316,
340062,
344974,
381720,
381843,
386121,
386122,
},
["Paper"] = {
141071,
141072,
},
["Scissors"] = {
141073,
141074,
},
["Cold Breath"] = {
141076,
141078,
348271,
},
["Activate After Fight Feathers[DNT]"] = {
141079,
},
["Experimental: Glowing Wolf Eyes"] = {
141080,
},
["Armored"] = {
141084,
},
["Summon Fuse"] = {
141101,
},
["Bodyblow"] = {
141102,
},
["Jeremy's Time Spell"] = {
141118,
},
["Far Sight Totem"] = {
141130,
},
["Critical Bounce!"] = {
141142,
},
["Rapier Parry"] = {
141152,
},
["Failed Experiment"] = {
141155,
},
["Vase Artifact (Creature Visual)"] = {
141160,
},
["Vase Artifact (Create Area Trigger)"] = {
141161,
},
["Book Artifact (Creature Visual)"] = {
141164,
},
["Book Artifact (Create Area Trigger)"] = {
141165,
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
["Embercore"] = {
141186,
},
["Vertical Slash"] = {
141187,
142894,
},
["Blind Strike"] = {
141189,
141290,
246120,
246377,
442913,
},
["Wander"] = {
141191,
141292,
246122,
412464,
442915,
1315471,
},
["Blind Cleave"] = {
141192,
442919,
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
["Urtharges' Shield"] = {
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
["Horde Mine Cart"] = {
141210,
},
["Call the Shot"] = {
141222,
141223,
},
["Choose Rock"] = {
141224,
141226,
1266205,
},
["High Winds"] = {
141225,
200931,
471545,
473837,
473922,
473934,
473935,
1217180,
},
["Summon Lil' Blingie"] = {
141228,
},
["Malfunctioning"] = {
141229,
268734,
268735,
268736,
273078,
277206,
277215,
302480,
311050,
311247,
375048,
455177,
466863,
467343,
471259,
474059,
1214694,
},
["Preparing to Discharge..."] = {
141230,
},
["Upward Thrust"] = {
141235,
315597,
},
["Summon High Winds"] = {
141236,
},
["Throw Paper"] = {
141237,
321095,
},
["Coolup Slap"] = {
141238,
},
["Summon Weak Rocks"] = {
141239,
141240,
},
["Artifact Collection"] = {
141241,
},
["Weak Rocks"] = {
141242,
141247,
},
["Spellcast Omni Freeze"] = {
141245,
},
["Summon Rocks"] = {
141246,
141248,
},
["Tie Game (Rock)"] = {
141250,
},
["Endurance Training"] = {
141252,
264662,
382940,
},
["Venus Flytrap Base"] = {
141253,
},
["Goren Visual"] = {
141254,
154451,
},
["Summon Sand Minion"] = {
141257,
},
["Player Teleport"] = {
141259,
},
["Thatt Teleport"] = {
141260,
},
["Summon Venus Flytrap"] = {
141261,
},
["Venus Flytrap"] = {
141265,
},
["Choose Paper"] = {
141267,
141338,
},
["Throw Scissors"] = {
141268,
},
["Summon Broken Scissors"] = {
141269,
141270,
},
["Princess Hat"] = {
141273,
},
["Summon Ga'nar"] = {
141279,
143664,
143891,
149075,
149567,
149760,
149774,
150151,
151700,
},
["Run To Cache Dummy"] = {
141281,
},
["Sword Face"] = {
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
["Summon Vehicle to Ride to Canyon"] = {
141291,
},
["Wild Thrashing"] = {
141293,
155290,
238246,
},
["KneelLoop Anim Kit Flavor"] = {
141296,
},
["Give Wolf Credit 3 + Apply Aura"] = {
141298,
},
["Shell"] = {
141303,
271173,
271338,
271340,
271341,
271342,
271343,
271344,
271345,
271346,
271347,
271348,
271349,
271350,
271351,
271352,
271353,
271354,
271355,
271356,
271357,
271358,
271359,
271360,
271361,
271362,
271363,
271939,
},
["Kill Credit: Frostwolf Exile"] = {
141312,
},
["Play Scene"] = {
141313,
1308558,
151119,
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
172784,
176779,
178459,
187864,
207842,
213175,
216309,
218317,
219979,
226372,
229649,
229969,
239255,
239285,
241681,
279645,
283670,
289340,
289341,
289342,
289343,
289345,
289346,
291067,
291237,
308543,
311007,
316684,
318810,
325363,
326252,
328645,
330502,
333035,
333196,
333309,
334087,
334571,
343493,
347672,
353709,
357162,
357292,
358532,
362977,
366397,
366414,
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
["Laser Cannon"] = {
141314,
},
["Zandalari Rage"] = {
141315,
},
["Free Scout Stonebeard"] = {
141316,
},
["Tracking a Blood Trail"] = {
141320,
141322,
143307,
},
["Tracking a Blood Trail - Clean Up"] = {
141321,
},
["Vampiric"] = {
141324,
},
["Volatile Explosion"] = {
195712,
},
["Volatile Concoction"] = {
350901,
},
["Elemental Death (General Trigger 1 on Boss)"] = {
141328,
},
["Zandalari Rage Banner"] = {
141329,
},
["Chain Lightning Visual"] = {
141335,
415274,
},
["Hose Cosmetic Spell"] = {
141336,
},
["The King and the Council"] = {
141337,
},
["The Warchief and the Darkness"] = {
141339,
},
["Summon Ripped Books"] = {
141343,
141344,
},
["The Warchief and the Darkness - Complete"] = {
141347,
},
["Choose Scissors"] = {
141348,
141349,
},
["Tie Game (Paper)"] = {
141350,
},
["Tie Game (Scissors)"] = {
141351,
},
["Summon Scissors"] = {
141352,
141353,
},
["Scissors Visual"] = {
141358,
},
["Mostly-Accurate Rocket"] = {
141359,
},
["Scenario: Dagger in the Dark"] = {
141364,
},
["Scenario: A Little Patience"] = {
141366,
},
["Scenario: Battle on the High Seas"] = {
141367,
},
["Scenario: Blood in the Snow"] = {
141368,
},
["Scenario: The Secrets of Ragefire"] = {
141372,
},
["Scenario: Dark Heart of Pandaria"] = {
141375,
},
["Turn In Supplies"] = {
141378,
387875,
},
["Shotgun"] = {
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
["Out of Ammo"] = {
158340,
},
["Shoot Loyalist"] = {
141392,
},
["Assault Mode"] = {
141395,
},
["Intensifying Assault"] = {
141396,
},
["Artillery Mode"] = {
141400,
246301,
},
["Precision Artillery"] = {
141401,
},
["Summon H2-0"] = {
141402,
},
["Summon Fire Patch"] = {
141408,
},
["Artillery Strike"] = {
160298,
160299,
162075,
162077,
164399,
188736,
217107,
217145,
246305,
252513,
252536,
253531,
253534,
278039,
278040,
},
["Ripped Books"] = {
141412,
},
["Buddied Up"] = {
141414,
},
["Tiny Paper Cuts"] = {
141429,
},
["Paper Wad"] = {
141431,
},
["Scene End"] = {
141432,
},
["Hex Dem Good"] = {
141444,
},
["50% Threat Reduction"] = {
141453,
},
["Path of the Last Emperor: Summon Climbing Rope Bunny"] = {
141460,
},
["Falling Rocks"] = {
141461,
141463,
163897,
163900,
199458,
199460,
295465,
295469,
295534,
302971,
1279809,
},
["Wisdom of the Emperor"] = {
141464,
},
["Blood of the Deathborn"] = {
141466,
141500,
},
["Paper Cut"] = {
141467,
312816,
},
["Sabotage Explosion"] = {
141468,
},
["Slicing Scissors"] = {
141470,
141471,
},
["Neltharion's Tears"] = {
141483,
141505,
143303,
143304,
143305,
143306,
},
["Mortar Rocket"] = {
141486,
},
["Assassins-Grade Blinding Powder"] = {
141495,
141498,
141515,
},
["Water in the Tank"] = {
141496,
},
["Test Event Trigger"] = {
141497,
},
["Water Drop"] = {
141499,
},
["Yu'lon's Challenge"] = {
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
["Carrying Gold"] = {
141503,
167588,
},
["Phase Placement Script YU'LON"] = {
141506,
},
["Evaporate"] = {
141507,
437450,
450853,
461542,
464311,
464315,
464320,
},
["Assassins-Grade Flash Powder"] = {
141508,
141509,
141516,
},
["Reign of Fire"] = {
141510,
141511,
141513,
142017,
142348,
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
["Path of the Last Emperor"] = {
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
["Mecha Armor Alpha"] = {
141558,
},
["Razorbite Facing"] = {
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
["Summon Wrathion Image"] = {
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
["Lei Shi Victory"] = {
141597,
},
["Cloaked"] = {
141606,
141610,
},
["Alpha Fade Out"] = {
141608,
168015,
},
["Ionized Water"] = {
141613,
},
["Weapon"] = {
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
},
["Cooldown"] = {
141639,
141649,
246735,
298624,
353098,
436186,
436193,
436194,
},
["Gather Explosives"] = {
179701,
},
["Scouting Dranosh'ar Blockade"] = {
141642,
},
["Summon Explosive Barrel"] = {
141644,
159741,
159742,
159743,
159744,
159746,
},
["That Was Close!"] = {
141647,
},
["Being Tracked"] = {
141648,
},
["\"A Little Field Work\" - Completion Credit"] = {
141652,
},
["Crumbling Arc"] = {
141653,
},
["Remove Scouting Dranosh'ar and Clean-Up"] = {
141654,
},
["Wrathion Jump"] = {
141655,
},
["Primal Rage"] = {
141663,
204276,
243818,
244812,
272678,
275200,
288267,
288269,
},
["Dark Blood"] = {
142150,
},
["Xuen's Challenge"] = {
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
["Image"] = {
231619,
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
["Orb of Healing (Creature Visual)"] = {
141689,
},
["Orb of Healing (Create Area Trigger)"] = {
141691,
},
["Presence of the Dragonborn"] = {
141705,
},
["Summon Healing Orb A (DNT)"] = {
141702,
},
["Molten Brimstone"] = {
141709,
141716,
141717,
184404,
},
["Summon Caravan Raider"] = {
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
["Zulu Rock"] = {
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
["Challenge Accepted"] = {
141743,
},
["Add Summon Visual Wrapper"] = {
141747,
},
["Venom Cloud"] = {
156491,
156508,
156510,
},
["Zulu"] = {
141752,
},
["Summon Vol'jin"] = {
141755,
284180,
284480,
285299,
},
["Niuzao's Challenge"] = {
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
["Tie Climbing Rope"] = {
141760,
141790,
141814,
141907,
141908,
},
["Path of the Last Emperor: Cancel Lead Climber"] = {
141762,
},
["Back Pack"] = {
141763,
},
["Viletongue Torch"] = {
141767,
},
["Scene: Battle of Razor Hill Prelude"] = {
141774,
},
["Scene: Battle of Razor Hill Prelude - Clean Up"] = {
141776,
},
["Fiery Arrow"] = {
141785,
},
["Viletongue Strike"] = {
141794,
},
["Summon Paragon: Skeer"] = {
141795,
},
["Summon Paragon: Hisek"] = {
141796,
},
["Summon Paragon: Ka'roz"] = {
141797,
},
["Summon Paragon: Korven"] = {
141798,
},
["Summon Paragon: Kaz'tik"] = {
141799,
},
["Summon Paragon: Xaril"] = {
141800,
},
["Summon Paragon: Rik'kal"] = {
141801,
},
["Summon Paragon: Iyyokuk"] = {
141802,
},
["Summon Paragon: Kil'ruk"] = {
141803,
},
["Summon Paragons"] = {
141804,
},
["Holding Bomb"] = {
141806,
466496,
},
["Phase Prevention Aura - Crane Temple"] = {
141808,
},
["Chi'ji's Challenge"] = {
141813,
},
["Phase Placement Script CHI-JI"] = {
141815,
},
["Caravan Credit Cover"] = {
141816,
},
["Thrown Spear"] = {
141818,
261710,
},
["Darkspear Throw"] = {
141819,
},
["Chi-ji's Challenge"] = {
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
["Carrying Something"] = {
141842,
},
["Hold Still, Caravan!"] = {
141848,
},
["Summon Rapier"] = {
141849,
},
["Compound Eye"] = {
141852,
148651,
},
["Strong Legs"] = {
141853,
143963,
143964,
148608,
148650,
},
["Master of Amber"] = {
141854,
142616,
148649,
},
["Dominant Mind"] = {
141855,
148648,
205367,
},
["Vast Apothecarial Knowledge"] = {
141856,
148656,
},
["Mad Scientist"] = {
141857,
143277,
144829,
148654,
},
["Ingenious"] = {
141858,
148653,
},
["Clean Up Phase"] = {
141869,
142020,
},
["Test OG Visual Effect"] = {
141871,
},
["Call Elemental"] = {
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
["Viletongue Rush"] = {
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
["Attach Pool Pony"] = {
141889,
},
["Kick Master Out"] = {
141890,
},
["Attach Egg Yolk"] = {
141891,
},
["Pool Pony"] = {
141898,
271676,
},
["Battery"] = {
141904,
153016,
153026,
1217260,
1234440,
},
["Spewing Yolk"] = {
141912,
},
["Shatter Earth"] = {
149945,
149956,
150296,
150322,
150323,
150324,
},
["Egg Yolk"] = {
141914,
},
["Path of the Last Emperor: Climbing Rope"] = {
141915,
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
["Growing Pains"] = {
141928,
},
["Color-Seein'"] = {
142458,
142459,
142460,
142461,
142462,
142463,
},
["Make Real Wrathion"] = {
141935,
},
["Summon Transition Drill"] = {
141936,
},
["Throw Cannon Ball"] = {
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
["Spygear: Shadowstep"] = {
141948,
141953,
},
["Throw Battery"] = {
141949,
},
["Throw Pool Pony"] = {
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
["Cursed Pirate Dice"] = {
141961,
},
["Clean up Adds"] = {
141963,
},
["Set Self On Fire"] = {
141964,
},
["Unconscious"] = {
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
393433,
395118,
413959,
1269489,
1270354,
},
["Caravan Credit 01"] = {
142001,
},
["Caravan Escort"] = {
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
["Put out Fire"] = {
142023,
},
["Black Mark"] = {
142037,
257004,
257005,
},
["Molotov Barrage"] = {
142041,
142042,
142044,
},
["Summon Vol'jin and Baine"] = {
142045,
142051,
},
["Calling Sapper Squad"] = {
142056,
142076,
},
["Curse of the High Seas"] = {
142059,
},
["Mod Scale -10%"] = {
142062,
295567,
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
["Ignite Fuse"] = {
142072,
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
["Crushing Embers"] = {
142091,
142093,
142094,
},
["Old God/Sha Empowered"] = {
142098,
},
["Call Mugg"] = {
142099,
},
["Razorgrin Hop"] = {
142100,
},
["Dream Brew Highlight"] = {
142101,
},
["Titanic Thunderclap"] = {
142108,
},
["Cursed Guardian"] = {
142109,
},
["Disrupting Bellow"] = {
142111,
},
["Trial Failed"] = {
142112,
147497,
149660,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Buff Self"] = {
142115,
142408,
142409,
143679,
143680,
},
["Whirling Axe"] = {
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
["Alliance Ambassador"] = {
142134,
},
["Bladehail"] = {
142135,
142136,
142137,
},
["Stone Rain"] = {
142139,
167295,
167300,
},
["Elaglo Arrives"] = {
142141,
},
["Rocket Swarm"] = {
142142,
142144,
142147,
},
["Path of the Last Emperor: GT 2 to Rope Bunny"] = {
142145,
},
["Heart of Y'Shaarj"] = {
142154,
},
["Heart Corruption Visual"] = {
142155,
},
["Teleporter Spawn"] = {
142156,
},
["Egress"] = {
142162,
142164,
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
["Hemorrhagic Shadowstep"] = {
142171,
},
["Battle of Sen'jin - Prep"] = {
142182,
},
["Spawn Orbs (Force Cast)"] = {
142184,
},
["Maintain Wrathion"] = {
142186,
142188,
142277,
142289,
},
["Guardian's Chain"] = {
142192,
142883,
},
["Path of the Last Emperor: Phase Aura"] = {
142197,
},
["Lead Climber"] = {
142198,
},
["Venom Bombs"] = {
142199,
142200,
142209,
},
["Malevolent Force"] = {
142203,
},
["Summon Uncle Bob Intro Controller"] = {
142206,
},
["Despawn Wrathion"] = {
142207,
},
["Challenge Kill Credit"] = {
142213,
},
["Wrathion Become Questgiver"] = {
142215,
},
["Triple Shot"] = {
142222,
336727,
},
["\"Gathering Intelligence\" - Riko Tracking Flagged"] = {
142223,
},
["\"Gathering Intelligence\" - Zaela Tracking Flagged"] = {
142224,
},
["\"Gathering Intelligence\" - Nazgrim Tracking Flagged"] = {
142226,
},
["Path of the Last Emperor: Maintain Summon and Vehicle Aura"] = {
142231,
},
["Death from Above"] = {
142232,
142263,
142264,
142265,
144126,
152150,
156327,
156527,
160156,
163786,
175245,
175246,
175247,
178070,
178153,
178236,
215212,
269512,
269513,
1227426,
1227430,
1250732,
1253310,
1277696,
},
["Cloaking Chicken"] = {
142233,
},
["Brawling Champion"] = {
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
},
["Disable Spec Swap"] = {
142236,
},
["Test Reputation Set"] = {
142250,
},
["Unborn Val'kyr"] = {
142256,
},
["Unborn Val'kyr Focus"] = {
142258,
},
["Summon Master Gadrin"] = {
142259,
},
["Barrens Toughness"] = {
142271,
},
["Moneybrau Belch"] = {
142274,
142275,
},
["Moneybrau"] = {
142279,
},
["Barrens Swiftness"] = {
142280,
},
["Scorpion's Lethality"] = {
142286,
},
["Debuff Self"] = {
142291,
},
["Defeated"] = {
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
["Mugg Ya'"] = {
142297,
},
["Close Doors"] = {
142300,
},
["Fevered Blood"] = {
142302,
},
["Cancel Fevered Blood"] = {
142304,
},
["Player Summon Wrathion (Xuen Completion)"] = {
142305,
},
["Ruined Earth"] = {
142306,
142307,
142308,
142309,
142310,
142316,
},
["Summon Wrathion (Xuen Completion)"] = {
142312,
},
["Cloaking Chicken Cloak"] = {
142313,
},
["Caustic Blood"] = {
235679,
374327,
},
["Demons of the Past"] = {
142319,
},
["Ricochet Axe"] = {
142324,
},
["Crackling Fury"] = {
1269215,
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
["Open Doors"] = {
142337,
300793,
},
["Poison Bolt Totem"] = {
142341,
},
["Unstable Magma Totem"] = {
142340,
142342,
142344,
},
["Chaotic Barrier"] = {
142343,
},
["Tortos Geyser Win Spell"] = {
142350,
},
["Summon Molten Elemental"] = {
142352,
142353,
142354,
142355,
142495,
142496,
142497,
142498,
},
["Goblin Illusion"] = {
142364,
},
["Teleport to Ratchet"] = {
142365,
},
["Wrathion Party Member"] = {
142369,
},
["One"] = {
142373,
},
["Two"] = {
142374,
},
["Three"] = {
142375,
},
["Four"] = {
142376,
},
["Five"] = {
142377,
},
["Six"] = {
142378,
},
["Seven"] = {
142379,
},
["Eight"] = {
142380,
},
["Dark Twister"] = {
142383,
142384,
142385,
220246,
220247,
220259,
220268,
},
["Calculation"] = {
142386,
142517,
},
["Tiny Hitbox"] = {
142394,
},
["Tornado Stalker Area Trigger"] = {
142399,
},
["Player Summon Wrathion (Yu'lon Completion)"] = {
142402,
},
["Summon Wrathion (Yu'lon Completion)"] = {
142404,
},
["Emberstrikes"] = {
142406,
142407,
},
["Darkspear Net"] = {
142410,
},
["Kor'kron Thrall Fodder"] = {
142411,
},
["Insane Calculation: Fiery Edge"] = {
142416,
},
["Insane Calculation:"] = {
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
["Rising Kick"] = {
142422,
},
["Trigger Wrathion's Attack"] = {
142425,
},
["Protection Shield"] = {
142427,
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
["Slimy"] = {
142465,
1302083,
1302100,
1302280,
},
["Undertow Totem"] = {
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
["Bloody Charge"] = {
142484,
162594,
},
["Player Summon Wrathion (Niuzao Completion)"] = {
142485,
},
["Summon Wrathion (Niuzao Completion)"] = {
142486,
},
["Exposed!"] = {
142489,
271250,
271316,
},
["Encapsulated Pheromones"] = {
142492,
142524,
142559,
145285,
},
["Chain Rip"] = {
142499,
142505,
142506,
164579,
},
["Melee Teleport"] = {
142502,
142503,
},
["Insane Calculation: Cacophonous Calamity"] = {
142504,
},
["Mogu Shadow Ritualist"] = {
142508,
142510,
144893,
145245,
149285,
149290,
149303,
},
["Calculator"] = {
142513,
},
["Calculate"] = {
142514,
},
["Tally"] = {
142518,
148807,
},
["Grandpa Grumplefloot Challenge Card"] = {
142519,
142520,
234134,
},
["Prime Enhancement"] = {
142523,
},
["Stone Statue"] = {
142526,
250488,
250489,
250494,
},
["Toxic Injection"] = {
142528,
},
["Diagnostic Sequence"] = {
142529,
},
["Bloody Dancing Steel (DND)"] = {
142531,
},
["Toxin: Blue"] = {
142532,
},
["Toxin: Red"] = {
142533,
},
["Toxin: Yellow"] = {
142534,
},
["Spirit of Conquest (Passive)"] = {
142536,
},
["Whelp Spawn"] = {
142538,
},
["Mantid Swarm"] = {
142539,
145806,
},
["Force Cast - Scouting Dranosh'ar"] = {
142543,
},
["Thrall's Tornado"] = {
142545,
},
["Apothecary: Knowledge"] = {
142546,
},
["Toxin: Orange"] = {
142547,
},
["Toxin: Purple"] = {
142548,
},
["Toxin: Green"] = {
142549,
},
["Apothecary Cleanse: Blue"] = {
142553,
},
["Apothecary Cleanse: Red"] = {
142554,
},
["Apothecary Cleanse: Yellow"] = {
142555,
},
["Poison: Blue"] = {
142556,
},
["Poison: Red"] = {
142557,
},
["Poison: Yellow"] = {
142558,
},
["Encase in Amber"] = {
142564,
142566,
142618,
142619,
},
["Kickback"] = {
142567,
142631,
162668,
162673,
164315,
164396,
164449,
},
["Amber Regeneration"] = {
142576,
144119,
297558,
297569,
307338,
307339,
},
["Divine Circle"] = {
142581,
142583,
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
["Apothecary: Volatile Poultice"] = {
142598,
},
["Explosvie Shot"] = {
142599,
},
["Despawn Clone"] = {
142601,
245827,
255624,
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
["Crusader Smash"] = {
142624,
},
["Cursed Bubble Brew"] = {
142626,
},
["Bananastorm"] = {
142627,
142628,
142639,
},
["Butcher Cleave"] = {
142634,
},
["Empowered by Y'Shaarj"] = {
142635,
},
["Phoenix Hawk Hatchling Passive"] = {
142642,
},
["Whirling Earth"] = {
142647,
142648,
453406,
},
["Molt"] = {
142651,
146889,
268301,
},
["Teleport Target to Self"] = {
142653,
267414,
267415,
319517,
},
["Tainted Waveling Passive"] = {
142656,
},
["Netherspace Abyssal Passive"] = {
142658,
},
["Filthling Passive"] = {
142660,
},
["Banner of Zandalar"] = {
142669,
},
["Summon Wayward Spirit"] = {
142674,
},
["Lesser Voidcaller Passive"] = {
142675,
},
["Gear Icon (Player Name)"] = {
142677,
},
["Coilfang Stalker Passive"] = {
142680,
},
["Player Summon Tiger"] = {
142682,
},
["Summon Tiger"] = {
142683,
},
["Player Summon Jade Serpent"] = {
142684,
},
["Launch Quest: War is Coming"] = {
142688,
},
["Tap Keg"] = {
142690,
},
["Transform to Kil'rek"] = {
142697,
},
["Flop"] = {
142700,
197111,
251240,
251242,
251243,
251244,
444477,
444478,
444484,
},
["Menagerie Custodian Passive"] = {
142703,
142704,
},
["Green Camo"] = {
142709,
},
["Tito Cosmetic Aura"] = {
142710,
},
["Player Summon Black Ox"] = {
142711,
},
["Player Summon Red Crane"] = {
142713,
},
["Shimmerweed (Create Area Trigger)"] = {
142715,
},
["Summon Tornado"] = {
142717,
364497,
},
["Shimmerweed (Creature Visual)"] = {
142718,
},
["Lift Hook"] = {
142721,
146489,
146491,
146500,
},
["Unstable Defense Systems"] = {
142722,
144256,
144273,
144281,
144921,
145687,
145838,
146529,
147672,
147673,
148505,
149117,
},
["Blue Camo"] = {
142724,
},
["Catalyst: Blue"] = {
142725,
},
["Catalyst: Red"] = {
142726,
},
["Catalyst: Yellow"] = {
142727,
},
["Catalyst: Orange"] = {
142728,
},
["Catalyst: Purple"] = {
142729,
},
["Catalyst: Green"] = {
142730,
},
["Catalyst: White"] = {
142731,
},
["Yellow Camo"] = {
142732,
},
["Red Camo"] = {
142733,
},
["Reaction: Orange"] = {
142738,
},
["Reaction: Purple"] = {
142739,
},
["Reaction: Green"] = {
142740,
},
["Reaction: White"] = {
142741,
},
["Tornado Visual"] = {
142742,
},
["Wrathion Cloak Creation State"] = {
142743,
},
["Launch Tito"] = {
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
["Celestial Impact"] = {
142755,
},
["Mecha-Armor: Beta"] = {
142756,
},
["Periodic Shrink"] = {
142758,
},
["Pulse"] = {
142765,
182920,
194849,
194853,
196462,
202202,
213286,
1325811,
},
["Dire Rage"] = {
142760,
},
["Tito Annoying Yipping Passive"] = {
142762,
},
["Wrathion Celestial Spheres"] = {
142763,
},
["Demolish Armor"] = {
142764,
},
["Shattered Earth"] = {
142766,
142768,
164934,
164936,
164938,
218407,
218409,
218412,
},
["Cloak Complete"] = {
142767,
},
["Stasis Beam"] = {
142769,
142776,
},
["Shattering Charge"] = {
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
1232136,
1232145,
},
["Mecha-Armor: Gamma"] = {
142777,
},
["Mecha-Armor: Delta"] = {
142778,
},
["Mecha-Armor: Epsilon"] = {
142779,
},
["Mecha-Armor: Omega"] = {
142780,
},
["Chomp Chomp Chomp Chomp Chomp Chomp Chomp"] = {
142788,
},
["Better, Stronger, Faster"] = {
142795,
},
["Path of the Last Emperor: Ask Seer Hao for Rope"] = {
142796,
},
["Explosive Ring"] = {
142798,
142799,
142800,
142801,
142802,
144191,
144192,
144193,
144194,
144195,
},
["Big Peck"] = {
142804,
},
["Path of the Last Emperor: Rope Anchor Boss Emote"] = {
142805,
},
["Caravan Aura"] = {
142806,
},
["Titan's Protection"] = {
142807,
},
["Eerie Fog"] = {
142813,
148095,
148110,
272539,
277105,
},
["Breath of Y'Shaarj"] = {
142842,
},
["Ghost Cow State"] = {
142827,
},
["Illusionary Slayer"] = {
142828,
},
["Illusionary Mystic"] = {
142833,
},
["Illusionary Varmint"] = {
142834,
},
["Illusionary Amber-Weaver"] = {
142835,
},
["Illusionary Guardian"] = {
142836,
},
["Illusionary Sha"] = {
142837,
},
["Illusionary Banshee"] = {
142838,
},
["Illusionary Banana-Tosser"] = {
142839,
},
["Objective Fail Dummy"] = {
142841,
},
["Scenario: Dark Heart of Pandaria (Heroic)"] = {
142843,
},
["Path of the Last Emperor: Zephyr Boss Emote"] = {
142860,
},
["Ancient Miasma"] = {
143018,
143042,
143047,
143983,
149440,
149443,
},
["Ancient Barrier"] = {
142862,
142864,
455293,
},
["Weak Ancient Barrier"] = {
142863,
},
["Strong Ancient Barrier"] = {
142865,
},
["Cosmetic - EmoteWork"] = {
142868,
},
["Contested Territory"] = {
142869,
},
["Give Malkorok Energy"] = {
142871,
},
["Brawler's Guild Unit Frame"] = {
142875,
},
["Cosmetic - Flies (All Over the Place)"] = {
142876,
},
["Volatile Poultice"] = {
142877,
},
["Fire Trap (Create Area Trigger)"] = {
142881,
},
["Destroy Armor"] = {
142882,
},
["Blossoming Ancient Visual Chooser"] = {
142899,
},
["Blossoming Ancient Passive"] = {
142903,
},
["Blossoming Ancient Passive Effect"] = {
142904,
},
["Use Iron Hitching Post"] = {
142908,
},
["Summon Iron Warhorse"] = {
142909,
},
["Throw Gold (Visual)"] = {
142911,
},
["Cosmetic - Sleep Zzz Breakable 3x"] = {
142914,
},
["Darkspear Battle Standard"] = {
142916,
},
["Razor Sharp Blades"] = {
142918,
142922,
142930,
},
["Ty'thar Fixate"] = {
142921,
},
["Kil'ruk the Wind-Reaver"] = {
142926,
},
["Tenderizing Strikes"] = {
142927,
142929,
},
["Exposed Veins"] = {
142931,
},
["Xaril the Poisoned Mind"] = {
142932,
},
["Delayed Catalyst: Blue"] = {
142935,
},
["Delayed Catalyst: Red"] = {
142936,
},
["Delayed Catalyst: Yellow"] = {
142937,
},
["Delayed Catalyst: Orange"] = {
142938,
},
["Delayed Catalyst: Purple"] = {
142939,
},
["Delayed Catalyst: Green"] = {
142940,
},
["Return to Stone"] = {
142944,
144872,
144873,
145483,
145489,
145499,
145537,
148508,
148509,
148511,
333145,
},
["Crimson Reconstitution"] = {
142947,
145270,
145271,
},
["Aim"] = {
142948,
144759,
},
["White Cloud Leggings"] = {
142951,
},
["Pennyroyal Leggings"] = {
142952,
},
["Krasari Prowler Britches"] = {
142953,
},
["Blessed Trillium Greaves"] = {
142954,
},
["Leggings of the Night Sky"] = {
142955,
},
["Snow Lily Britches"] = {
142956,
},
["Gorge Stalker Legplates"] = {
142957,
},
["Protector's Trillium Legguards"] = {
142958,
},
["Avenger's Trillium Legplates"] = {
142959,
},
["White Cloud Belt"] = {
142960,
},
["Pennyroyal Belt"] = {
142961,
},
["Krasari Prowler Belt"] = {
142962,
},
["Blessed Trillium Belt"] = {
142963,
},
["Belt of the Night Sky"] = {
142964,
},
["Snow Lily Belt"] = {
142965,
},
["Gorge Stalker Belt"] = {
142966,
},
["Protector's Trillium Waistguard"] = {
142967,
},
["Avenger's Trillium Waistplate"] = {
142968,
},
["Hardened Magnificent Hide"] = {
142976,
},
["Imploding Energy"] = {
142980,
142988,
144069,
},
["Custom Error"] = {
142981,
},
["Wolf Pack Guardian Clean-Up"] = {
142982,
},
["Set to Blow"] = {
142997,
146365,
148054,
148055,
148056,
},
["Overcharged Crawler Mine Spawn Jump"] = {
143001,
},
["Challenge Accepted Skip"] = {
143003,
},
["Corruption Kick"] = {
143007,
143009,
},
["Trigger Wrathion Speech Skip"] = {
143008,
143012,
},
["Celestial Cloth"] = {
143011,
},
["Corrupted Brew"] = {
143019,
143021,
145608,
145609,
145610,
145611,
145612,
145615,
145617,
},
["Childlike Wonder"] = {
143034,
144355,
},
["Challenge in Progress (Xuen)"] = {
143036,
},
["Challenge in Progress (Yu'lon)"] = {
143037,
},
["Challenge in Progress (Chi-Ji)"] = {
143038,
},
["Challenge in Progress (Niuzao)"] = {
143039,
},
["Can Skip (Xuen)"] = {
143043,
},
["Can Skip (Yu'lon)"] = {
143044,
},
["Can Skip (Chi-Ji)"] = {
143045,
},
["Can Skip (Niuzao)"] = {
143046,
},
["Crafted Malevolent Gladiator's Cape of Cruelty"] = {
143053,
},
["Crafted Malevolent Gladiator's Cape of Prowess"] = {
143054,
},
["Crafted Malevolent Gladiator's Cord of Cruelty"] = {
143055,
},
["Crafted Malevolent Gladiator's Cord of Accuracy"] = {
143056,
},
["Crafted Malevolent Gladiator's Cord of Meditation"] = {
143057,
},
["Crafted Malevolent Gladiator's Treads of Cruelty"] = {
143058,
},
["Crafted Malevolent Gladiator's Treads of Alacrity"] = {
143059,
},
["Crafted Malevolent Gladiator's Treads of Meditation"] = {
143060,
},
["Crafted Malevolent Gladiator's Cuffs of Accuracy"] = {
143061,
},
["Crafted Malevolent Gladiator's Cuffs of Prowess"] = {
143062,
},
["Crafted Malevolent Gladiator's Cuffs of Meditation"] = {
143063,
},
["Crafted Malevolent Gladiator's Drape of Cruelty"] = {
143064,
},
["Crafted Malevolent Gladiator's Drape of Prowess"] = {
143065,
},
["Crafted Malevolent Gladiator's Drape of Meditation"] = {
143066,
},
["Crafted Malevolent Gladiator's Silk Handguards"] = {
143067,
},
["Crafted Malevolent Gladiator's Silk Cowl"] = {
143068,
},
["Crafted Malevolent Gladiator's Silk Trousers"] = {
143069,
},
["Crafted Malevolent Gladiator's Silk Robe"] = {
143070,
},
["Crafted Malevolent Gladiator's Silk Amice"] = {
143071,
},
["Crafted Malevolent Gladiator's Mooncloth Gloves"] = {
143072,
},
["Crafted Malevolent Gladiator's Mooncloth Helm"] = {
143073,
},
["Crafted Malevolent Gladiator's Mooncloth Leggings"] = {
143074,
},
["Crafted Malevolent Gladiator's Mooncloth Robe"] = {
143075,
},
["Crafted Malevolent Gladiator's Mooncloth Mantle"] = {
143076,
},
["Crafted Malevolent Gladiator's Satin Gloves"] = {
143077,
},
["Crafted Malevolent Gladiator's Satin Hood"] = {
143078,
},
["Crafted Malevolent Gladiator's Satin Leggings"] = {
143079,
},
["Crafted Malevolent Gladiator's Satin Robe"] = {
143080,
},
["Crafted Malevolent Gladiator's Satin Mantle"] = {
143081,
},
["Crafted Malevolent Gladiator's Cloak of Alacrity"] = {
143082,
},
["Crafted Malevolent Gladiator's Cloak of Prowess"] = {
143083,
},
["Crafted Malevolent Gladiator's Felweave Handguards"] = {
143084,
},
["Crafted Malevolent Gladiator's Felweave Cowl"] = {
143085,
},
["Crafted Malevolent Gladiator's Felweave Trousers"] = {
143086,
},
["Crafted Malevolent Gladiator's Felweave Raiment"] = {
143087,
},
["Crafted Malevolent Gladiator's Felweave Amice"] = {
143088,
},
["Crafted Malevolent Gladiator's Dragonhide Gloves"] = {
143089,
},
["Crafted Malevolent Gladiator's Dragonhide Helm"] = {
143090,
},
["Crafted Malevolent Gladiator's Dragonhide Legguards"] = {
143091,
},
["Crafted Malevolent Gladiator's Dragonhide Robes"] = {
143092,
},
["Crafted Malevolent Gladiator's Dragonhide Spaulders"] = {
143093,
},
["Crafted Malevolent Gladiator's Belt of Meditation"] = {
143094,
},
["Crafted Malevolent Gladiator's Footguards of Meditation"] = {
143095,
143144,
},
["Crafted Malevolent Gladiator's Bindings of Meditation"] = {
143096,
},
["Crafted Malevolent Gladiator's Kodohide Gloves"] = {
143097,
},
["Crafted Malevolent Gladiator's Kodohide Helm"] = {
143098,
},
["Crafted Malevolent Gladiator's Kodohide Legguards"] = {
143099,
},
["Crafted Malevolent Gladiator's Kodohide Robes"] = {
143100,
},
["Crafted Malevolent Gladiator's Kodohide Spaulders"] = {
143101,
},
["Crafted Malevolent Gladiator's Belt of Cruelty"] = {
143102,
},
["Crafted Malevolent Gladiator's Footguards of Alacrity"] = {
143103,
143143,
},
["Crafted Malevolent Gladiator's Bindings of Prowess"] = {
143104,
},
["Crafted Malevolent Gladiator's Wyrmhide Gloves"] = {
143105,
},
["Crafted Malevolent Gladiator's Wyrmhide Helm"] = {
143106,
},
["Crafted Malevolent Gladiator's Wyrmhide Legguards"] = {
143107,
},
["Crafted Malevolent Gladiator's Wyrmhide Robes"] = {
143108,
},
["Crafted Malevolent Gladiator's Wyrmhide Spaulders"] = {
143109,
},
["Crafted Malevolent Gladiator's Waistband of Cruelty"] = {
143110,
},
["Crafted Malevolent Gladiator's Boots of Alacrity"] = {
143111,
},
["Crafted Malevolent Gladiator's Armwraps of Accuracy"] = {
143112,
},
["Crafted Malevolent Gladiator's Ironskin Gloves"] = {
143113,
},
["Crafted Malevolent Gladiator's Ironskin Helm"] = {
143114,
},
["Crafted Malevolent Gladiator's Ironskin Legguards"] = {
143115,
},
["Crafted Malevolent Gladiator's Ironskin Spaulders"] = {
143116,
},
["Crafted Malevolent Gladiator's Ironskin Tunic"] = {
143117,
},
["Crafted Malevolent Gladiator's Copperskin Gloves"] = {
143118,
},
["Crafted Malevolent Gladiator's Copperskin Helm"] = {
143119,
},
["Crafted Malevolent Gladiator's Copperskin Legguards"] = {
143120,
},
["Crafted Malevolent Gladiator's Copperskin Spaulders"] = {
143121,
},
["Crafted Malevolent Gladiator's Copperskin Tunic"] = {
143122,
},
["Crafted Malevolent Gladiator's Waistband of Accuracy"] = {
143123,
},
["Crafted Malevolent Gladiator's Boots of Cruelty"] = {
143124,
},
["Crafted Malevolent Gladiator's Armwraps of Alacrity"] = {
143125,
},
["Crafted Malevolent Gladiator's Leather Tunic"] = {
143126,
},
["Crafted Malevolent Gladiator's Leather Gloves"] = {
143127,
},
["Crafted Malevolent Gladiator's Leather Helm"] = {
143128,
},
["Crafted Malevolent Gladiator's Leather Legguards"] = {
143129,
},
["Crafted Malevolent Gladiator's Leather Spaulders"] = {
143130,
},
["Crafted Malevolent Gladiator's Links of Cruelty"] = {
143131,
},
["Crafted Malevolent Gladiator's Links of Accuracy"] = {
143132,
},
["Crafted Malevolent Gladiator's Sabatons of Cruelty"] = {
143133,
},
["Crafted Malevolent Gladiator's Sabatons of Alacrity"] = {
143134,
},
["Crafted Malevolent Gladiator's Wristguards of Alacrity"] = {
143135,
},
["Crafted Malevolent Gladiator's Wristguards of Accuracy"] = {
143136,
},
["Crafted Malevolent Gladiator's Chain Armor"] = {
143137,
},
["Crafted Malevolent Gladiator's Chain Gauntlets"] = {
143138,
},
["Crafted Malevolent Gladiator's Chain Helm"] = {
143139,
},
["Crafted Malevolent Gladiator's Chain Leggings"] = {
143140,
},
["Crafted Malevolent Gladiator's Chain Spaulders"] = {
143141,
},
["Crafted Malevolent Gladiator's Waistguard of Meditation"] = {
143142,
},
["Crafted Malevolent Gladiator's Armbands of Prowess"] = {
143145,
},
["Crafted Malevolent Gladiator's Armbands of Meditation"] = {
143146,
},
["Crafted Malevolent Gladiator's Ringmail Armor"] = {
143147,
},
["Crafted Malevolent Gladiator's Ringmail Gauntlets"] = {
143148,
},
["Crafted Malevolent Gladiator's Ringmail Helm"] = {
143149,
},
["Crafted Malevolent Gladiator's Ringmail Leggings"] = {
143150,
},
["Crafted Malevolent Gladiator's Ringmail Spaulders"] = {
143151,
},
["Crafted Malevolent Gladiator's Linked Armor"] = {
143152,
},
["Crafted Malevolent Gladiator's Linked Gauntlets"] = {
143153,
},
["Crafted Malevolent Gladiator's Linked Helm"] = {
143154,
},
["Crafted Malevolent Gladiator's Linked Leggings"] = {
143155,
},
["Crafted Malevolent Gladiator's Linked Spaulders"] = {
143156,
},
["Crafted Malevolent Gladiator's Waistguard of Cruelty"] = {
143157,
},
["Crafted Malevolent Gladiator's Mail Armor"] = {
143158,
},
["Crafted Malevolent Gladiator's Mail Gauntlets"] = {
143159,
},
["Crafted Malevolent Gladiator's Mail Helm"] = {
143160,
},
["Crafted Malevolent Gladiator's Mail Leggings"] = {
143161,
},
["Crafted Malevolent Gladiator's Mail Spaulders"] = {
143162,
},
["Crafted Malevolent Gladiator's Dreadplate Chestpiece"] = {
143163,
},
["Crafted Malevolent Gladiator's Dreadplate Gauntlets"] = {
143164,
},
["Crafted Malevolent Gladiator's Dreadplate Helm"] = {
143165,
},
["Crafted Malevolent Gladiator's Dreadplate Legguards"] = {
143166,
},
["Crafted Malevolent Gladiator's Dreadplate Shoulders"] = {
143167,
},
["Crafted Malevolent Gladiator's Scaled Chestpiece"] = {
143168,
},
["Crafted Malevolent Gladiator's Scaled Gauntlets"] = {
143169,
},
["Crafted Malevolent Gladiator's Scaled Helm"] = {
143170,
},
["Crafted Malevolent Gladiator's Scaled Legguards"] = {
143171,
},
["Crafted Malevolent Gladiator's Scaled Shoulders"] = {
143172,
},
["Crafted Malevolent Gladiator's Clasp of Cruelty"] = {
143173,
},
["Crafted Malevolent Gladiator's Clasp of Meditation"] = {
143174,
},
["Crafted Malevolent Gladiator's Greaves of Alacrity"] = {
143175,
},
["Crafted Malevolent Gladiator's Greaves of Meditation"] = {
143176,
},
["Crafted Malevolent Gladiator's Bracers of Prowess"] = {
143177,
},
["Crafted Malevolent Gladiator's Bracers of Meditation"] = {
143178,
},
["Crafted Malevolent Gladiator's Ornamented Chestguard"] = {
143179,
},
["Crafted Malevolent Gladiator's Ornamented Gloves"] = {
143180,
},
["Crafted Malevolent Gladiator's Ornamented Headcover"] = {
143181,
},
["Crafted Malevolent Gladiator's Ornamented Legplates"] = {
143182,
},
["Crafted Malevolent Gladiator's Ornamented Spaulders"] = {
143183,
},
["Crafted Malevolent Gladiator's Girdle of Accuracy"] = {
143184,
},
["Crafted Malevolent Gladiator's Girdle of Prowess"] = {
143185,
},
["Crafted Malevolent Gladiator's Warboots of Cruelty"] = {
143186,
},
["Crafted Malevolent Gladiator's Warboots of Alacrity"] = {
143187,
},
["Crafted Malevolent Gladiator's Armplates of Proficiency"] = {
143188,
},
["Crafted Malevolent Gladiator's Armplates of Alacrity"] = {
143189,
},
["Crafted Malevolent Gladiator's Plate Chestpiece"] = {
143190,
},
["Crafted Malevolent Gladiator's Plate Gauntlets"] = {
143191,
},
["Crafted Malevolent Gladiator's Plate Helm"] = {
143192,
},
["Crafted Malevolent Gladiator's Plate Legguards"] = {
143193,
},
["Crafted Malevolent Gladiator's Plate Shoulders"] = {
143194,
},
["Crafted Malevolent Gladiator's Barrier"] = {
143195,
},
["Crafted Malevolent Gladiator's Redoubt"] = {
143196,
},
["Crafted Malevolent Gladiator's Shield Wall"] = {
143197,
},
["Expel Miasma"] = {
143199,
},
["Resurrect Summon"] = {
143211,
143212,
},
["Snipe"] = {
143216,
143217,
166420,
257440,
257450,
464655,
1217719,
},
["Uplifted Spirit"] = {
143221,
},
["Summon Melody"] = {
143223,
},
["Terrie's Awesome 8 Yard Debug Spell"] = {
143244,
},
["Purple Mantid Wings"] = {
143246,
},
["Yellow Mantid Wings"] = {
143247,
},
["Summon Alpha Wolf Guardian"] = {
143248,
143249,
143250,
},
["Balanced Trillium Ingot"] = {
143255,
},
["Iron Reins"] = {
143256,
},
["Iron Warhorse Mount Transformation"] = {
143257,
},
["Battle Ring Trainee Defeated Credit"] = {
143259,
},
["Big Blossom Mine"] = {
143260,
},
["Relentless Assault"] = {
143261,
195336,
195338,
},
["Summon Deactivated Laser Turret"] = {
143263,
},
["Load Sawblade"] = {
143264,
171968,
},
["Launch Sawblade"] = {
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
["Hewer of Foes"] = {
143273,
},
["Hew"] = {
143274,
194488,
319957,
334002,
},
["Hewn"] = {
143275,
},
["Genetic Alteration"] = {
143278,
143279,
},
["Seeping Sha"] = {
143281,
},
["Ping Wrathion CLOAK ACCEPT"] = {
143299,
},
["Ping Wrathions SCRIPT EFFECT"] = {
143302,
},
["Swirl"] = {
143309,
143410,
143415,
},
["Invisible Stalker Transform"] = {
143315,
},
["Achievement - Fight Anger with Anger"] = {
143316,
},
["Communing with the Spirits"] = {
143324,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Water Strider Water Walking"] = {
143333,
213710,
},
["Direhorn Passive"] = {
143334,
},
["Direhorn Passive Effect"] = {
143335,
},
["Injection"] = {
143340,
143383,
},
["Power Regen"] = {
143345,
143409,
},
["Genetic Modifications"] = {
143355,
},
["Magnetic Pulse"] = {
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
["Player Summon Manticore"] = {
143363,
},
["Summon Manticore"] = {
143364,
},
["Golden Lotus"] = {
143366,
143705,
},
["Faking Death"] = {
143370,
},
["Gene Splice"] = {
143372,
143373,
},
["Tightening Grasp"] = {
374776,
},
["Glass Shard"] = {
143380,
},
["Reactive Armor"] = {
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
["Death Shock"] = {
143401,
},
["Accelerated Archaeology Credit"] = {
143408,
},
["Plant Frostwolf Banner"] = {
152318,
},
["Dummy Spacer Aura - 0.5 Second, Always Allow"] = {
143416,
},
["Ghosted Frostwolf Banner"] = {
143419,
},
["Ironstorm"] = {
143420,
143421,
145565,
145566,
},
["Unstable Blink"] = {
143433,
143471,
385081,
},
["Shadow Word: Bane"] = {
143438,
143443,
143879,
},
["Laser"] = {
143444,
},
["Preparing to Ride"] = {
143449,
},
["Bloodied Wounds"] = {
143451,
},
["Bloodied"] = {
143452,
320167,
335740,
},
["Blind Strike Precast"] = {
143455,
},
["Energize (-1)"] = {
143457,
},
["Sha Slime"] = {
143458,
},
["Sha Pool"] = {
143462,
},
["Reform"] = {
143469,
361282,
361442,
448718,
462126,
},
["Paragon's Purpose"] = {
143482,
143483,
},
["Cooling Off"] = {
143484,
387379,
},
["Open Pipe Handler"] = {
143485,
},
["Magnetic Crush"] = {
143487,
144466,
147369,
147370,
},
["Activated Fire Handler"] = {
143489,
},
["Activated Leave Handler"] = {
143490,
},
["Sundering Blow"] = {
143494,
259406,
261646,
274633,
390256,
1250394,
1270274,
1270351,
1315446,
},
["Pandaren Spirit"] = {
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
["Bond of the Golden Lotus"] = {
143497,
},
["Heroic Shockwave"] = {
143500,
143713,
143715,
143716,
},
["Kor'kron Banner"] = {
143501,
143535,
143536,
143591,
},
["War Song"] = {
143503,
},
["Point Blank Shot"] = {
143505,
298017,
},
["Ga'nar Intro"] = {
143518,
},
["Ga'nar Intro - Teleport"] = {
143519,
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
["Congealing"] = {
143538,
143540,
},
["Ancient Clefthoof Bones - Inspect"] = {
143541,
},
["Ready to Fight"] = {
143542,
},
["Jump to Center"] = {
143545,
143969,
},
["Dark Meditation"] = {
143546,
143649,
143728,
143730,
143745,
143843,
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
["Desiccating Sands"] = {
143562,
143567,
143736,
},
["Summon Activated Turret Placeholder"] = {
143565,
},
["Desiccation"] = {
143566,
},
["Sand Beam"] = {
143569,
},
["Canned Heat"] = {
143570,
143572,
143575,
},
["Swelling Corruption"] = {
143574,
143578,
143581,
},
["Launch Vignette: Scorpar Ritual"] = {
143577,
},
["Take Frostwolf Banner"] = {
143584,
},
["Test Banner"] = {
143585,
205651,
},
["Reverse Death"] = {
143588,
157099,
236532,
},
["Energize Nazgrim"] = {
143590,
143876,
143877,
},
["Generate Rage"] = {
143597,
144278,
},
["Venomous Cleave"] = {
143598,
},
["Red Sword"] = {
143605,
},
["Purple Sword"] = {
143606,
},
["Blue Sword"] = {
143607,
},
["Green Sword"] = {
143608,
},
["Yellow Sword"] = {
143609,
},
["Red Drum"] = {
143610,
},
["Purple Drum"] = {
143611,
},
["Blue Drum"] = {
143612,
},
["Green Drum"] = {
143613,
},
["Yellow Drum"] = {
143614,
},
["Red Bomb"] = {
143615,
},
["Purple Bomb"] = {
143616,
},
["Blue Bomb"] = {
143617,
},
["Green Bomb"] = {
143618,
},
["Yellow Bomb"] = {
143619,
},
["Red Manitd"] = {
143620,
},
["Purple Mantid"] = {
143621,
},
["Blue Mantid"] = {
143622,
},
["Green Mantid"] = {
143623,
},
["Yellow Mantid"] = {
143624,
},
["Red Staff"] = {
143627,
},
["Purple Staff"] = {
143628,
},
["Blue Staff"] = {
143629,
},
["Green Staff"] = {
143630,
},
["Yellow Staff"] = {
143631,
},
["Bonecracker"] = {
143638,
145568,
},
["Shockwave Missile"] = {
143639,
143640,
143641,
143642,
146149,
146152,
146153,
146154,
},
["Feed Frostwolf Mount Visual"] = {
143643,
},
["Kill Credit: Vragor"] = {
143648,
},
["Jammed!"] = {
143650,
},
["Activated Turret Vehicle Fire Notification"] = {
143651,
},
["Deathtoll Quest Credit"] = {
143656,
},
["Summon Durotan"] = {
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
["Diminish"] = {
233830,
233831,
233832,
264899,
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
["Take Ga'nar's Spear"] = {
143677,
},
["Blood of the Worm"] = {
143678,
},
["Apothecary: Cleanse"] = {
143686,
},
["Terrie's Awesome 5 Yard Debug Spell"] = {
143690,
},
["Terrie's Awesome 40 Yard/60 Degree Cone Debug Spell"] = {
143692,
},
["Create Amber Bomb"] = {
143696,
144245,
},
["Summon Dash Target"] = {
143697,
},
["Dashing"] = {
143698,
143699,
},
["Whirling"] = {
143701,
143702,
162393,
163160,
184388,
184389,
},
["Store Kinetic Energy"] = {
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
["Builder Confirmation"] = {
143718,
},
["Spirit Bound"] = {
143723,
143724,
144038,
},
["Hurl Amber"] = {
143733,
143759,
143761,
143966,
},
["Caustic Amber"] = {
143740,
},
["Pipe Transfer"] = {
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
["Manifest Despair"] = {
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
},
["Summon Kor'scrage Stalker"] = {
143756,
},
["Aggressive Strikes"] = {
143762,
},
["Sonic Projection"] = {
143765,
143768,
143778,
},
["Cyclone Ritual"] = {
143769,
},
["Summon Boulders"] = {
143772,
},
["Aggression Adjustment"] = {
143774,
},
["Clear Frozen Solid"] = {
143779,
},
["Scan Friends"] = {
143787,
},
["Hauling Cannon"] = {
143790,
},
["Corrosive Blood"] = {
143795,
144072,
145855,
},
["Cannon Shot"] = {
143796,
143802,
151045,
153124,
154178,
164207,
171044,
171418,
178615,
180844,
249596,
255435,
255438,
261591,
261592,
262365,
265561,
267789,
268388,
271743,
271744,
276255,
277239,
279718,
280382,
280387,
282364,
283219,
283272,
283276,
283280,
285915,
285916,
285917,
285918,
285919,
286508,
286521,
286531,
403005,
457570,
458846,
1298923,
},
["Icy Blood"] = {
143801,
},
["Mark of Anguish"] = {
143808,
143812,
143822,
},
["Fortification Achievement"] = {
143809,
},
["Cho'gall Spawn Visual"] = {
143810,
},
["Darkness Cosmetic"] = {
143811,
},
["Funeral Pyre"] = {
143818,
},
["Twisted Corruption"] = {
143826,
},
["Locked On"] = {
143828,
303780,
308493,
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
["Summon Frostwolf Scout"] = {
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
["Soul Harvest"] = {
143845,
153977,
181880,
217237,
217240,
229906,
243883,
260512,
261580,
327056,
},
["Essence of Y'Shaarj"] = {
143846,
143848,
143850,
143902,
143908,
143913,
},
["Summon Vragor"] = {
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
["Disintegration Laser"] = {
143867,
146680,
},
["Ravager"] = {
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
["Summon Sharpeye"] = {
143883,
},
["Summon Unit Trigger"] = {
143885,
},
["Launch Task: Two Task Test"] = {
143886,
},
["Frostpear Sap"] = {
143889,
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
284783,
},
["Summon Snare"] = {
1227028,
},
["Breach"] = {
143901,
274570,
274571,
390362,
},
["Drop Bundle"] = {
143903,
},
["Worm Bile"] = {
143920,
221368,
221372,
221378,
449765,
},
["Multistrike"] = {
143911,
143912,
146059,
146176,
},
["Readiness"] = {
143914,
389865,
},
["Scorpar Young Aura"] = {
143915,
},
["Eradicate"] = {
143916,
1245707,
1245711,
1245722,
1245723,
1245724,
1245743,
},
["Leech"] = {
143924,
194888,
202230,
202231,
215638,
215639,
},
["Force Cast - Toss Torch"] = {
143925,
},
["Sturdiness"] = {
143928,
},
["Call Cyclone"] = {
143930,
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
["Misery, Sorrow, and Gloom"] = {
143946,
143948,
143949,
143955,
},
["Glider Test"] = {
143951,
160277,
},
["Corruption Shock"] = {
144020,
},
["Frost Pustules"] = {
143968,
},
["Fire Pustules"] = {
143970,
},
["Acid Pustules"] = {
143971,
},
["Falling Ash"] = {
143973,
163292,
163295,
385928,
},
["Kill Credit: Funeral Pyre"] = {
143976,
},
["Vicious Assault"] = {
143977,
143979,
143980,
143981,
143982,
143984,
143985,
200348,
},
["Feral Saurok"] = {
143978,
},
["Falling Ash Cosmetic"] = {
143986,
},
["Lose Item"] = {
143988,
143989,
},
["Foul Geyser"] = {
143990,
143992,
},
["Crawler Mine Controller Periodic"] = {
143995,
},
["Suicide Self"] = {
143996,
143997,
143998,
250867,
255206,
270207,
301114,
430208,
444707,
},
["Battle Pet Challenge"] = {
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
["Toxic Storm"] = {
144005,
144006,
},
["Crawler Mine Jump"] = {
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
["Scenario: _Crafty"] = {
144015,
},
["Toxic Tornado"] = {
144029,
},
["Borehole"] = {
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
["Crystal Breaker"] = {
144052,
},
["Spirit Strangle"] = {
144057,
144059,
},
["Foulness"] = {
144064,
},
["Ashen Wall"] = {
144070,
144071,
},
["Crackling Jade Thunderstorm"] = {
144076,
},
["Lines in the Sand: Ga'nar's Wolf Anim Kit"] = {
144083,
},
["Illusionary Ripper"] = {
144084,
145408,
},
["Illusionary Forager"] = {
144085,
},
["Illusionary Ambusher"] = {
144086,
},
["Illusionary Wind-Guard"] = {
144087,
},
["Illusionary Conqueror"] = {
144088,
145409,
},
["Illusionary Flamecaller"] = {
144091,
145401,
},
["Thunderlord Banner"] = {
144092,
},
["Sonic Resonance"] = {
144094,
},
["Calculated"] = {
144095,
},
["Gronn Meat-Slam"] = {
144099,
},
["Fire Cauldron"] = {
144100,
},
["Use Cauldron"] = {
144101,
},
["Jumpin' IN!"] = {
144102,
153920,
},
["Ice Cauldron"] = {
144104,
},
["Poison Cauldron"] = {
144105,
},
["Wing Blast"] = {
144106,
335853,
396350,
},
["Toxicity"] = {
144107,
169219,
},
["Thunderlord Leap"] = {
144109,
153921,
},
["Thin the Herd"] = {
144114,
},
["Restorative Waters"] = {
144117,
150022,
405101,
},
["Amber Barrier"] = {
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
["Cauldron Ice Check"] = {
144125,
},
["Summon Ice Boss"] = {
144128,
},
["Cauldron Fire Check"] = {
144135,
},
["Summon Fire Boss"] = {
144136,
237277,
},
["Summon Poison Boss"] = {
144137,
},
["Cauldron Poison Check"] = {
144139,
},
["Vertex Color Lime Green"] = {
144140,
},
["Shale Eruption"] = {
144146,
144147,
395188,
395195,
395202,
},
["Fade To Black"] = {
144149,
382683,
},
["Demolisher Cannon"] = {
144153,
144198,
144199,
146854,
271244,
271245,
286364,
},
["Demolisher Cannons"] = {
148840,
148841,
148860,
148861,
},
["Landing Pose"] = {
144157,
},
["Feed Wolves Aura"] = {
144169,
},
["Feed Wolves - Clean Up"] = {
144170,
},
["Empowered Spirit"] = {
144172,
144175,
288117,
},
["Grotan Feign Death"] = {
144173,
},
["Focused Anguish"] = {
144174,
1293236,
},
["Dust Puff When Moving"] = {
144177,
321100,
},
["Dust Puff While Moving Effect"] = {
144179,
321101,
},
["Fiery Tail"] = {
144181,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
144184,
374552,
1215236,
1217923,
},
["Icemother Milk"] = {
144185,
},
["Oasis Waterking Quest Credit"] = {
144186,
},
["Kurak'akan is Dead"] = {
144189,
},
["Summon Vragor (Companion Aura)"] = {
144196,
},
["Bubble Up"] = {
144197,
},
["Borer Drill"] = {
144209,
144220,
144221,
144296,
148823,
},
["Gorgrond Bugs"] = {
144211,
},
["Automatic Repair Beam"] = {
144212,
144213,
145701,
},
["Stalker Clean-up Aura"] = {
144217,
},
["Ash Elemental Spawn"] = {
144222,
},
["Bubble Down"] = {
144223,
},
["Overcharged Laser"] = {
144228,
},
["Summon Alemental"] = {
144235,
},
["Pattern Recognition"] = {
144236,
},
["Close Pipe Handler"] = {
144242,
},
["Conveyor Death Beam"] = {
144282,
144284,
149016,
},
["On Conveyor"] = {
144287,
},
["Poisonmist Totem"] = {
144288,
},
["Foulstream Totem"] = {
144289,
},
["Ashflare Totem"] = {
144290,
},
["Rusted Iron Totem"] = {
144291,
},
["Turret Death Ping"] = {
144292,
},
["Firefly Light Test"] = {
144295,
},
["Summon Urtok"] = {
144298,
},
["Damaged Diving Helmet"] = {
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
["Waterlord Flies"] = {
144314,
},
["Long Reach"] = {
144325,
144326,
144332,
},
["Ricochet"] = {
144327,
144356,
144375,
258906,
272542,
391649,
},
["Iron Tomb"] = {
144328,
144329,
144334,
},
["Iron Prison"] = {
144330,
144331,
},
["Pride"] = {
144343,
173488,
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
["Summon Diving Helmet"] = {
144349,
147196,
},
["Across the Dunes: Summon Intro"] = {
144350,
},
["Mark of Arrogance"] = {
1234382,
1234383,
1234384,
1234385,
1234386,
},
["Gift of the Titans"] = {
144359,
144363,
146594,
307528,
313698,
472270,
},
["Alemental Death Beer"] = {
144361,
144368,
147371,
},
["Power of the Titans"] = {
144364,
},
["Last Word"] = {
144370,
199683,
199816,
215776,
263716,
},
["Quest - Default Interact Objective Placement Visual State"] = {
404406,
},
["Ego Boost"] = {
144380,
},
["Crane Wings"] = {
144385,
},
["Crane Wings Starting Knockback"] = {
144387,
},
["Break Rocks"] = {
144388,
},
["The Crowd Chose You!!!"] = {
144389,
},
["Rock-breaking Hammer"] = {
144393,
177407,
304934,
},
["Create Crane Feather Area Trigger"] = {
144395,
},
["Vengeful Strikes"] = {
144396,
144397,
144437,
145584,
},
["Fan of Bananas"] = {
144398,
},
["Powerful Slam"] = {
144401,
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
["Terokk's Legacy"] = {
144425,
},
["Scenario: Celestial Tournament"] = {
144432,
},
["Item - Warrior T16 DPS 2P Bonus"] = {
144436,
},
["Colossal Rage"] = {
144438,
},
["Item - Warrior T16 DPS 4P Bonus"] = {
144441,
},
["Death Sentence"] = {
144442,
198500,
360150,
360151,
360174,
360175,
363772,
363774,
368439,
368591,
368592,
368593,
368612,
368707,
},
["Bubble Pop"] = {
273309,
273335,
411163,
},
["Talon Sweep"] = {
166774,
176256,
177130,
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
["Spirit Winds"] = {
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
["Scatter Laser"] = {
144460,
},
["[DND] Shadowy Ghost Visual"] = {
144465,
180343,
203036,
},
["Blazing Song"] = {
144471,
},
["Beacon of Hope"] = {
144473,
144474,
144475,
1271402,
},
["Spawn Victory Orb"] = {
144478,
144490,
144491,
145241,
145242,
145243,
146716,
},
["Tear Reality"] = {
207129,
207133,
207134,
207135,
},
["Seismic Activity"] = {
144483,
},
["Reveal Family"] = {
144486,
},
["Explosive Tar"] = {
144492,
},
["Blazing Nova"] = {
144493,
},
["Reckless Defense"] = {
144499,
144500,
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
["Manifest Desperation"] = {
144504,
},
["Instakill Vehicle"] = {
144508,
1223004,
},
["Turret Explosion"] = {
144510,
},
["Monkey Guru - Costume"] = {
144511,
},
["Strike Behind"] = {
144512,
},
["Lingering Corruption"] = {
311261,
},
["Teleport To East  Door"] = {
144518,
},
["Crippling Bite"] = {
144519,
257478,
259880,
384575,
384577,
384579,
},
["Damage Dealer"] = {
144521,
},
["Leap for the Kill"] = {
144531,
144535,
144546,
150612,
150613,
150614,
},
["Jadefire Bolt"] = {
144532,
144541,
144545,
},
["Jadefire Wall"] = {
144533,
},
["Jadefire Blaze"] = {
144537,
},
["Shadowy Cove"] = {
144549,
},
["Corrupted Prison"] = {
144550,
144552,
144559,
},
["Shield Guard"] = {
144551,
},
["Mortar Barrage"] = {
144553,
144555,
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
["Imprison"] = {
144563,
255945,
255949,
255951,
255955,
255957,
255958,
386787,
408944,
1217930,
1233622,
1233633,
1234091,
1234119,
1234319,
},
["Wildfire Magus"] = {
144565,
},
["Item - Paladin T16 Protection 4P Bonus"] = {
144566,
},
["Cutter Laser"] = {
144573,
144575,
144576,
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
["Moonfang's Tears"] = {
144702,
},
["Item - Paladin T16 Protection 2P Bonus"] = {
144580,
},
["Ancestral Fury"] = {
269976,
},
["Item - Paladin T16 Retribution 2P Bonus"] = {
144586,
},
["Riding the Wind"] = {
144591,
},
["Superman Wisp State"] = {
144592,
},
["Item - Paladin T16 Retribution 4P Bonus"] = {
144593,
},
["Giant's Foot"] = {
144597,
},
["Drift Run"] = {
144599,
},
["test spell"] = {
144600,
},
["test spell 2"] = {
144601,
},
["Call the Pack"] = {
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
["Oxen Fortitude"] = {
144606,
144607,
1242197,
},
["Massive Quake"] = {
144611,
144612,
168940,
195801,
195827,
195828,
279736,
},
["Item - Paladin T16 Holy 4P Bonus"] = {
144613,
},
["HMC Dummy Effect Periodic Aura B"] = {
144617,
},
["HMC Dummy Effect Periodic Aura C"] = {
144618,
},
["Favor of the Kings"] = {
144622,
},
["Sunken Hozen Treasure"] = {
144623,
},
["Item - Paladin T16 Holy 2P Bonus"] = {
144625,
},
["Titanic Smash"] = {
144628,
223130,
},
["Crackling Lightning"] = {
284112,
288205,
},
["Item - Hunter T16 2P Bonus"] = {
144637,
},
["Spectral Swipe"] = {
144638,
144652,
444333,
},
["Item - Hunter T16 4P Bonus"] = {
144641,
},
["Chi Barrage"] = {
144642,
144643,
},
["Iron Star Impact"] = {
144645,
144653,
148299,
149468,
},
["Shockwave Missile Visual"] = {
144647,
146155,
},
["Explosive Expert"] = {
144648,
},
["Endless Wave"] = {
144651,
144763,
145086,
},
["Iron Star Impale"] = {
144655,
},
["Piercing Corruption"] = {
144657,
},
["Battle Pet - Chaos"] = {
144665,
144902,
},
["Shellshock"] = {
274355,
274356,
274357,
1252931,
},
["Brutal Kinship"] = {
144670,
145737,
},
["Item - Hunter T16 BM 4P Player Driver"] = {
144671,
},
["Crawler Mine"] = {
144673,
144705,
470542,
470543,
},
["Obsidian Wall"] = {
144675,
},
["Rolling Fire"] = {
144677,
144680,
144681,
},
["Ordos Cosmetic State"] = {
144682,
},
["Ancient Flame"] = {
144691,
144695,
295365,
295369,
295372,
295381,
299348,
299350,
},
["Pool of Fire"] = {
144692,
144693,
254802,
},
["Eternal Agony"] = {
208598,
390268,
},
["Look Within"] = {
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
["Detonation Sequence"] = {
144732,
144753,
144754,
144755,
157867,
},
["Essence of Corruption"] = {
144733,
148452,
},
["Endless Score"] = {
144735,
},
["Manifestation of Corruption"] = {
144739,
},
["Corrupted Rift"] = {
144741,
144742,
144982,
144984,
287417,
},
["Desecrate"] = {
144745,
183743,
345007,
345008,
365912,
368277,
1234559,
1234689,
},
["Item - Druid T16 Balance 4P Bonus"] = {
144756,
},
["Increased All Resist 05"] = {
144757,
},
["Desecrated Weapon"] = {
144760,
145880,
},
["Crawler Mine Blast"] = {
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
["Ghostly Rune"] = {
144783,
},
["Self-Reflection"] = {
144784,
144800,
},
["Engulfed Explosion"] = {
144791,
},
["Thunder Spear"] = {
144805,
144807,
144811,
169232,
},
["Summon Vilepetal"] = {
144810,
},
["Empowered Desecrated Weapon"] = {
144818,
},
["Power of the Old God"] = {
144819,
},
["Unleashed"] = {
144832,
146173,
146174,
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
["Overcome"] = {
144843,
144863,
1252645,
1252695,
},
["Titanic Corruption"] = {
144848,
},
["Test of Serenity"] = {
144849,
},
["Test of Reliance"] = {
144850,
146712,
},
["Test of Confidence"] = {
144851,
},
["Transition Visual"] = {
144852,
145222,
146756,
146845,
},
["Final Gift"] = {
144854,
},
["Item - Druid T16 Feral 2P Bonus"] = {
144864,
},
["Enter Realm of Y'Shaarj"] = {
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
["Sage Mender"] = {
144871,
},
["Item - Druid T16 Restoration 4P Bonus"] = {
144875,
},
["Item - Druid T16 Guardian 2P Bonus"] = {
144879,
},
["Item - Druid T16 Guardian 4P Bonus"] = {
144887,
},
["Ursoc's Vigor"] = {
144888,
},
["Quilen Guardian"] = {
144889,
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
145376,
161613,
161624,
161627,
161647,
},
["Death Shroud"] = {
144901,
},
["Item - Death Knight T16 DPS 4P Bonus"] = {
144907,
},
["Item - Death Knight T16 DPS 4P Bonus (Hidden)"] = {
144909,
},
["Bursting Pride"] = {
144910,
},
["Tar Explosion"] = {
271624,
},
["Y'Shaarj's Protection"] = {
144920,
},
["Harden Flesh"] = {
144922,
145218,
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
["Absorb Energy"] = {
144946,
},
["Bone Wall"] = {
144948,
145719,
},
["Item - Death Knight T16 Blood 4P Bonus"] = {
144950,
},
["Deathbringer"] = {
144953,
},
["Realm of Y'Shaarj"] = {
144954,
144958,
145647,
},
["Ambient FX"] = {
144955,
},
["Jump To Ground"] = {
144956,
145231,
161346,
},
["Noodle Soup"] = {
144957,
146440,
149020,
},
["Item - Shaman T16 Enhancement 2P Bonus"] = {
144962,
},
["Flow of the Elements"] = {
144964,
},
["Item - Shaman T16 Enhancement 4P Bonus"] = {
144966,
},
["Lava Lash Highlight (DND)"] = {
144967,
},
["Melee Combatant"] = {
144975,
},
["Caster"] = {
144977,
},
["Major Corruption"] = {
144979,
},
["Greater Corruption"] = {
144980,
},
["Whirling Corruption"] = {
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
["Item - Shaman T16 Elemental 2P Bonus"] = {
144998,
},
["Elemental Discharge"] = {
144999,
},
["Item - Shaman T16 Elemental 4P Bonus"] = {
145003,
},
["Item - Monk T16 Windwalker 2P Bonus"] = {
145004,
},
["Unleash Corruption"] = {
145005,
145006,
145007,
145768,
145769,
},
["Combo Breaker Energize"] = {
145008,
},
["Rewind Fate"] = {
145009,
145010,
145014,
145015,
},
["Ogre Trophy"] = {
145011,
145013,
},
["Ogre Inspiration"] = {
145012,
145018,
},
["Item - Monk T16 Windwalker 4P Bonus"] = {
145022,
},
["Empowered Whirling Corruption"] = {
145023,
},
["Focus of Xuen"] = {
145024,
252768,
},
["Kneeling Sniper"] = {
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
["Noodle Cart Kit"] = {
149108,
},
["Chain Mounting"] = {
145040,
151038,
},
["Riding Chimaera"] = {
145041,
145042,
},
["Item - Monk T16 Brewmaster 2P Bonus"] = {
145049,
},
["Protection of Niuzao"] = {
145051,
},
["Corrupt"] = {
145052,
223620,
250623,
252250,
252255,
252256,
252257,
252310,
259032,
419144,
421922,
},
["Item - Monk T16 Brewmaster 4P Bonus"] = {
145055,
},
["Purified Healing"] = {
145056,
},
["Deluxe Noodle Cart Kit"] = {
149110,
},
["Pandaren Treasure Noodle Cart Kit"] = {
149113,
},
["Noodle Cart"] = {
145063,
146931,
146933,
146936,
},
["Portal Keeper Hasabel"] = {
145069,
},
["Item - Warlock T16 2P Bonus"] = {
145072,
},
["Residual Corruption"] = {
145074,
},
["Empowered Grasp"] = {
145082,
},
["Deluxe Noodle Cart"] = {
145083,
146934,
146937,
},
["Pandaren Treasure Noodle Cart"] = {
145084,
146935,
146938,
},
["Fiery Wrath"] = {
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
["Lightning Dance"] = {
145102,
145104,
},
["Amalgam"] = {
145118,
},
["Call Reinforcements!"] = {
145119,
},
["Unchecked Corruption"] = {
145126,
145128,
145194,
},
["Kill Credit: Goren Wave"] = {
145130,
},
["Moonfang"] = {
213630,
},
["Extract Corruption"] = {
145139,
145140,
145143,
145144,
145145,
145149,
155226,
},
["Scout"] = {
145148,
168430,
},
["Draka Exposition 1"] = {
145150,
},
["Bloodtalons"] = {
145152,
319439,
},
["Dream of Cenarius"] = {
145162,
158497,
158501,
158504,
372119,
372152,
372523,
},
["Electromagnetic Barrier"] = {
145154,
146663,
},
["Hunter's Mark Chest Test"] = {
145160,
},
["Touch of Y'shaarj"] = {
145163,
},
["Ember Master"] = {
145164,
},
["Ember Master Hidden Cooldown"] = {
145165,
},
["Lavalisk State"] = {
145168,
},
["Ogre Strike"] = {
145173,
145181,
},
["Item - Priest T16 Shadow 2P Bonus"] = {
145174,
},
["Item - Priest T16 Shadow 4P Bonus"] = {
145179,
},
["Giant-felling Spear"] = {
145184,
145186,
145187,
145189,
},
["Gripping Despair"] = {
145207,
},
["Item - Rogue T16 2P Bonus"] = {
145185,
},
["Silent Blades"] = {
145193,
},
["Illusionary Hive-Singer"] = {
145198,
},
["Illusionary Aqualyte"] = {
145204,
},
["Item - Rogue T16 4P Bonus"] = {
145210,
},
["Forger Aura"] = {
145220,
},
["Dragonmaw Flagbearer"] = {
145232,
},
["Throw Axe At Heart"] = {
145235,
},
["Kor'kron Flagbearer"] = {
145239,
},
["Phase Three Transform"] = {
145246,
145598,
},
["Toxicologist"] = {
145249,
},
["Item - Mage T16 2P Bonus"] = {
145251,
},
["Profound Magic"] = {
145252,
},
["Potent Flames"] = {
145254,
},
["Item - Mage T16 4P Bonus"] = {
145257,
},
["Illusionary Tunneler"] = {
145258,
},
["Fiery Adept"] = {
145261,
},
["Ceature XForm"] = {
145265,
},
["Scene - Giantland Corpses"] = {
145268,
},
["Break-in Period"] = {
145269,
},
["Create Conveyor Trigger"] = {
145272,
},
["Molten Hammer"] = {
145277,
},
["Windstorm"] = {
145286,
165820,
167561,
252934,
285151,
304367,
381911,
433252,
435257,
435260,
435262,
},
["Matter Scramble"] = {
145288,
145369,
},
["Orb of Light"] = {
145299,
145705,
},
["Item - Priest T16 Healer 2P Bonus"] = {
145306,
},
["Shatter Frostfire Prison"] = {
145313,
},
["Wall of Ice"] = {
145314,
290445,
290446,
},
["Summon Chronalis"] = {
145316,
},
["Razor Hill - 5.4 - Shaman Heal Trigger"] = {
145326,
},
["Draka's Totem"] = {
145322,
},
["Item - Priest T16 Healer 4P Bonus"] = {
145334,
},
["Absolution"] = {
235440,
235449,
345103,
},
["Shoot Magic Ritual Stuff"] = {
145338,
145339,
},
["Boon of Exurotus"] = {
145342,
146091,
},
["Speak with Rota Surehide"] = {
145343,
},
["Headcount: Summon Frostwolf Grunt Conversation Bunny"] = {
145348,
},
["Magnetic Lasso"] = {
145351,
145358,
},
["Carrying Snowball"] = {
145359,
},
["Permanent Feign Death (Stun, Untrackable, Uninteractible, Immune)"] = {
145362,
},
["Permanent Feign Death (Stun, Untrackable, Immune)"] = {
145363,
165097,
169093,
300332,
381913,
431790,
441883,
441884,
},
["Draka Exposition 2"] = {
145368,
},
["Wind Strike"] = {
262117,
},
["Item - Shaman T16 Restoration 2P Bonus"] = {
145378,
},
["Item - Shaman T16 Restoration 4P Bonus"] = {
145380,
},
["Item - Shaman T16 Restoration 4P Cosmetic"] = {
145384,
},
["Spiritwalker Champion"] = {
145385,
},
["Pale Capture Quest Credit"] = {
145387,
},
["Temporal Anomaly"] = {
145389,
161039,
161044,
161053,
161056,
377826,
395552,
407552,
407569,
407570,
407572,
407602,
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
["Call Speedy"] = {
145412,
},
["Item - Monk T16 Mistweaver 2P Bonus"] = {
145439,
},
["Item - Monk T16 Mistweaver 4P Bonus"] = {
145449,
},
["Mist Wave"] = {
145450,
},
["Automated Shredder Death Notify"] = {
145453,
},
["Summon Ahura"] = {
145454,
145463,
145473,
},
["Summon Maluuf"] = {
145455,
145464,
},
["Summon Hogo"] = {
145456,
145465,
145474,
145476,
145478,
},
["Mogu Rune of Power"] = {
145460,
145461,
255475,
},
["Summon Akama"] = {
145466,
145475,
145477,
148873,
164798,
165089,
222822,
},
["On Platform"] = {
145480,
},
["Elemental Prison"] = {
145482,
},
["Draka and Drek'Thar are near"] = {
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
["Drek'Thar's Ritual"] = {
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
["Kor'kron Choke"] = {
145509,
145510,
145511,
},
["Fading Corruption"] = {
145516,
},
["Ancient Boulder"] = {
145521,
},
["Animated Strike"] = {
145523,
250490,
},
["Minor Portal"] = {
145524,
145531,
149564,
},
["Bribe"] = {
294389,
294393,
},
["Cosmetic - Burning Hanging Warlock"] = {
145567,
},
["Cindermaw Quest Credit"] = {
145577,
},
["Ready to Go!"] = {
145580,
},
["Mote of Fire Infusion"] = {
145582,
},
["Flaming Goren Death"] = {
145586,
145587,
},
["Sha Cloud"] = {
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
["Outland Prophecy"] = {
145607,
},
["Lava Splash"] = {
145618,
392225,
},
["Free Goblin"] = {
145623,
},
["Enter Quarantine"] = {
145633,
},
["Burning Lava"] = {
145673,
353247,
},
["Control Powerful Demon"] = {
145646,
},
["Cobra Shot"] = {
193455,
213829,
240950,
284223,
291363,
300646,
300647,
425649,
427406,
},
["Shared Torment"] = {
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
["Unlock Chains"] = {
145671,
},
["Draka's Earth Elemental Totem"] = {
145678,
},
["10% health"] = {
145683,
285069,
386604,
},
["Magma Belch"] = {
145693,
145695,
398462,
398463,
},
["Draka Exposition 3"] = {
145703,
},
["Gusting Bomb"] = {
145712,
145714,
},
["Overcharged Laser Fire"] = {
145721,
},
["Glyph of Angels"] = {
145722,
145724,
},
["Meet Us at Starfall Outpost: Quest Accept Client-Side Scene"] = {
145723,
},
["Resistance Totem"] = {
145729,
145732,
},
["Item - Hunter T16 BM 4P Pet Driver"] = {
145738,
},
["Spike Mine"] = {
145740,
146682,
154267,
},
["Slave Chains"] = {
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
["Summon Trained Bonestripper"] = {
145753,
},
["Scavengers of Flame"] = {
145755,
},
["Land of Giants - Clean up"] = {
145756,
},
["Vanguard Chain"] = {
145761,
146306,
},
["Vanguard Strike"] = {
145764,
},
["Quarantine Safety Measures"] = {
145773,
145776,
145779,
},
["Earthen Barrier"] = {
145778,
},
["Chain Trip"] = {
145788,
145837,
},
["Draka is Near"] = {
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
["Summon Orgrock"] = {
145798,
},
["Garrosh Energy"] = {
145801,
},
["Iron March Client Scene"] = {
145811,
},
["Rage of the Empress"] = {
145812,
145813,
},
["Growing Pride"] = {
145818,
},
["Cancel Client Scene"] = {
145819,
204665,
},
["Amber Shell"] = {
145828,
},
["Forger Knockdown"] = {
145854,
149873,
},
["Void Rift State"] = {
145856,
245439,
},
["Cordana Felsong"] = {
145859,
},
["Self-Absorbed"] = {
145861,
},
["GB-11010 \"Armageddon\"-Class Defense System"] = {
145864,
},
["Stake Visual"] = {
145878,
},
["Gathered Brew"] = {
145881,
},
["Noodled"] = {
145883,
},
["Noodles"] = {
145884,
147143,
147144,
},
["Bowls"] = {
145885,
145886,
},
["Boiling Broth"] = {
145887,
},
["Overconfidence"] = {
145894,
145895,
145897,
},
["Serrated Rampage"] = {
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
["Skullsplitter's Rage"] = {
145937,
},
["Primitive Axe Strike"] = {
145938,
},
["Growing Overconfidence"] = {
145940,
},
["Arrogance"] = {
145941,
234115,
234317,
},
["Vanity"] = {
145942,
},
["Battle-Bound"] = {
145943,
},
["Sha Smash"] = {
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
["Burn Frostwolf Bodies"] = {
145949,
146516,
},
["Garrosh Hellscream Push Loot 2"] = {
145952,
},
["Garrosh Hellscream Push Loot 2.1"] = {
145954,
},
["Garrosh Hellscream Push Loot 2.2"] = {
145956,
},
["Jump Charge 5 Yards in Front of Target"] = {
145970,
},
["Jump Charge 5 Yards in Front of/Away from Target"] = {
145972,
309863,
321003,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 1 - 10p Spawn"] = {
145973,
},
["Door Channel"] = {
145979,
},
["Jump Charge 5 Yards Away from Target"] = {
145980,
321002,
},
["Dark Fury"] = {
145995,
243114,
},
["Dread Howl"] = {
146002,
},
["Spawn Dead"] = {
146007,
},
["Cosmetic - Chains (Above Base -> Left Hand, Thinner, Straight)"] = {
146013,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
