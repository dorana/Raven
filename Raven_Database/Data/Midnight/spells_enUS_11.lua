local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Death Conversation"] = {
243072,
329617,
},
["Seismic Lightning"] = {
243073,
},
["Create Relic"] = {
243074,
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
},
["Nether Dissolve Out DNT"] = {
243075,
},
["4 Second Can't Talk"] = {
243079,
},
["Graveyard Tracker"] = {
243087,
},
["Detection Aura"] = {
243088,
249044,
307393,
436330,
},
["Shadow of Mephistroth Dissolve Out"] = {
243090,
},
["Squad Leader"] = {
243097,
243103,
243105,
},
["AI Test - Skill Marker Aura"] = {
243098,
},
["Deploy Squad 1"] = {
243099,
},
["Teleport off Stage"] = {
243101,
243528,
248241,
248242,
},
["Deploy Squad 2"] = {
243102,
},
["Deploy Squad 3"] = {
243104,
},
["Squad Leader - SPAWNS ARE NOT DONE YET, USE AT OWN RISK"] = {
243106,
},
["Boom Bloom"] = {
243109,
},
["Rotten Emission Death Aura"] = {
243115,
},
["Haste Test"] = {
243119,
},
["Heave Cudgel"] = {
243124,
243153,
},
["Tomb of Sargeras - Thal'kiel - 01"] = {
243125,
243130,
},
["Orphaned Felbat"] = {
243136,
},
["Portal Trigger 02 (Red)"] = {
243137,
},
["Happy Feet"] = {
243138,
246050,
},
["Warden Guise"] = {
243139,
},
["Tomb of Sargeras - Thal'kiel - 02"] = {
243141,
243142,
},
["Tomb of Sargeras - Thal'kiel - 03"] = {
243143,
243144,
},
["Tomb of Sargeras - Thal'kiel - 04"] = {
243145,
243146,
},
["Tomb of Sargeras - Thal'kiel - 05"] = {
243147,
243148,
243151,
},
["Pillar Cosmetic"] = {
243149,
},
["Tomb of Sargeras - Thal'kiel - 06"] = {
243150,
},
["Conversation - Wave Start"] = {
243162,
},
["Tomb of Sargeras - Thal'kiel - 07"] = {
243169,
243170,
},
["Tehd's Portal"] = {
243172,
},
["Sundering Shadows"] = {
243173,
},
["Old K'zlotec"] = {
243181,
243186,
},
["Hozen Vaulting DNT"] = {
243185,
},
["Bladedancer's Grace"] = {
243188,
},
["Discovered Lost Knowledge"] = {
243189,
},
["[DNT] Aluneth - Whispers About Aegwynn"] = {
243191,
243204,
243206,
243250,
243253,
243263,
243268,
},
["Agressive"] = {
243192,
243193,
243557,
243559,
},
["Intro Conversation DNT"] = {
243194,
},
["Outro Conversation DNT"] = {
243195,
},
["Guitar"] = {
243196,
350654,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Odyn"] = {
243199,
},
["Demonic Gladiator's Storm Dragon"] = {
243201,
},
["Ward of Legionfall"] = {
243202,
},
["Shadow Dome State"] = {
243207,
},
["Crescent Moonstone"] = {
243208,
},
["Pilfered Sweeper"] = {
243209,
243222,
},
["Wrath Cannon"] = {
243211,
243235,
243437,
},
["Summon Blood Troll"] = {
243213,
},
["Scale K'zlotec"] = {
243216,
},
["World - Send General Trigger 1 To Self - 5s"] = {
243218,
},
["Helya's Scorn"] = {
243223,
},
["Field Promotion - Player Killed Enemy"] = {
243225,
},
["Field Promotion"] = {
243226,
439403,
},
["Elixir of Greatest Demonslaying"] = {
243227,
},
["Odyn's Glory"] = {
243228,
},
["Soldier"] = {
243229,
},
["Officer"] = {
243230,
},
["Fel Meteorite"] = {
243232,
},
["Fel-Infused Saliva"] = {
243238,
},
["Kill Credit - Activate Drop Pod"] = {
243239,
},
["Legionfall Banner"] = {
243240,
},
["A Steamy Romance Saga"] = {
243244,
},
["Strange Dimensional Shard"] = {
243246,
},
["Stylish Eyepatch"] = {
243247,
},
["Summon Barrel of Eyepatches"] = {
243248,
},
["Stylish Eyepatch Tracker"] = {
243249,
},
["Mildly Amused"] = {
243256,
},
["Moderately Stirred"] = {
243258,
},
["Fairly Excited"] = {
243259,
},
["Totally Tantalized"] = {
243261,
},
["Elune's Empowerment"] = {
243262,
},
["Doom Stone"] = {
243265,
},
["Velen's Light"] = {
243267,
1227286,
},
["Teleport: Azuremyst Isle"] = {
243270,
247215,
247217,
},
["Aegwynn Intro RP"] = {
243273,
},
["Khadgar Spawn Cosmetic"] = {
243274,
},
["Contagion Counteragent"] = {
243277,
},
["Knock off all players from Legion Ship"] = {
243278,
243279,
},
["Cosmetic Fel Beam"] = {
243287,
},
["Cosmetic Holy Beam"] = {
243288,
},
["Fury of the Ages"] = {
243290,
347490,
},
["Beam Conflict State"] = {
243291,
},
["Fel Slicer"] = {
243292,
243293,
243294,
243295,
243296,
243297,
},
["Lash of Domination"] = {
243298,
},
["WoW's 13th Anniversary"] = {
243305,
},
["Virtos"] = {
243308,
},
["Field Promotion - Promote Generals"] = {
243309,
},
["Teleport to Exodus Point"] = {
243310,
254664,
},
["Warfront General"] = {
243311,
},
["Stage 4 Conversation"] = {
243312,
265211,
},
["Eredar Spirits After Death"] = {
243314,
},
["Stage 2 Room 1 Conversation"] = {
243316,
},
["Trogg Costume"] = {
243317,
},
["Bony Xuk Backup DNT"] = {
243318,
},
["Quilboar Costume"] = {
243319,
},
["Tranquil Mechanical Yeti Costume"] = {
243321,
},
["Sharpen Weapon"] = {
243322,
322749,
322762,
333484,
369521,
},
["Brown Battle Bear"] = {
243323,
},
["Throw Token"] = {
243325,
},
["War Rally"] = {
243327,
},
["Shadow Spirits"] = {
243329,
243330,
243331,
},
["Post Trash Explosion Effect"] = {
243332,
},
["All Phases [DNT]"] = {
243335,
},
["Portal to Forward Command"] = {
243337,
243340,
},
["Portal: Forward Command"] = {
243338,
},
["Teleport to Triumvirate's End"] = {
243339,
},
["Legionfall"] = {
243341,
},
["Ship Bell"] = {
243342,
},
["Attack Beacon"] = {
243345,
243350,
243351,
243352,
243353,
},
["Coalescing Terror"] = {
243346,
},
["Surmounting Terror"] = {
243349,
},
["Grin and Bear It"] = {
243355,
},
["Arsenal: Armaments of the Ebon Blade"] = {
243366,
},
["Arsenal: Armaments of the Silver Hand"] = {
243367,
},
["Ping Player Aura - 10 seconds DNT"] = {
243368,
},
["Larry Test, Lightbloom"] = {
243372,
},
["Void Dash"] = {
243392,
276779,
276780,
},
["Test Spell 1"] = {
243394,
},
["Shadow Snare"] = {
243395,
243396,
},
["Summon Nethershard Mass"] = {
243403,
},
["Summon Shadow Reflection: Hopeless"] = {
243404,
},
["Nourishing Lasher"] = {
243406,
},
["Summon Shadow Reflection: Malignant"] = {
243407,
},
["Summon Shadow Reflection: Wailing"] = {
243408,
},
["Summon Direhorn Hatchling"] = {
243426,
274348,
},
["Flames Off"] = {
243429,
},
["Taeshalach's Reach"] = {
243431,
244675,
245990,
252584,
},
["Direhorn Hatchling"] = {
243432,
243434,
},
["The Beam (DNT)"] = {
243436,
},
["Clear Water"] = {
243440,
},
["Whisper Trigger"] = {
243441,
243442,
},
["Vindicator's Stone Security Blast"] = {
243443,
},
["Direhorn Guardian"] = {
243445,
243446,
243447,
},
["Phase Update Aura"] = {
243449,
},
["Phase Update + Fire Event"] = {
243450,
},
["Putrid Infection"] = {
243451,
243452,
},
["Ping Direhorn Hatchling"] = {
243453,
},
["Bug 485783 - Positioner difference depending on caster 7.2"] = {
243457,
},
["Whispers of a Frightened World Phasing"] = {
243462,
},
["Putrid Bolt"] = {
243463,
243464,
243465,
395946,
},
["Direhorn Training - Summon Vehicle"] = {
243475,
281189,
},
["Chaotic Infusion"] = {
243476,
243483,
330408,
},
["Werebear"] = {
243479,
243595,
},
["Cosmetic Shadow Sky"] = {
243480,
},
["Sholazar Guardian Conversation"] = {
243481,
243482,
},
["Night Time"] = {
243502,
},
["Liquid Helfire"] = {
243503,
243527,
280263,
280264,
280265,
},
["Shrieking Hellbat Non-Target Aura"] = {
243504,
},
["Void Presence"] = {
243508,
431239,
434208,
},
["Inescapable Void"] = {
243511,
},
["Luminous Starseeker"] = {
243512,
},
["Quest Abandon DNT"] = {
243515,
},
["[DNT] General Trigger 53"] = {
243519,
},
["Ride!"] = {
243520,
},
["Whirling Shadow"] = {
243529,
},
["Font of Light"] = {
243532,
},
["Peer Into the Void"] = {
243535,
},
["Lingering Eruption"] = {
243536,
},
["Learn Black Qiraji War Tank"] = {
243538,
},
["Erupting Orb"] = {
243542,
},
["Teleport to Shadowguard Incursion"] = {
243543,
},
["Spirit Sight"] = {
243544,
},
["Summon Fuming Imp"] = {
243547,
},
["Faction"] = {
243548,
249707,
249751,
253673,
260913,
},
["Trial of Style"] = {
243549,
470923,
},
["Destroy Legion Portal"] = {
243550,
},
["Horde Grunt"] = {
243551,
281584,
},
["Holy Missiles"] = {
243555,
},
["Objective 3 Complete"] = {
243558,
},
["Q:47241 - 47244 Abandon"] = {
243562,
245123,
},
["Idle Actions DNT"] = {
243565,
},
["Cosmetic - Skull Hat DNT"] = {
243567,
},
["Paralyzing Venom"] = {
243568,
401338,
447456,
447532,
447533,
447539,
449942,
},
["Carry Basket of Plants"] = {
243569,
243572,
},
["Sticky Starfish"] = {
243576,
264742,
},
["Create Speed Trigger"] = {
243583,
},
["Dungeon Finale Convo"] = {
243591,
},
["Skirmish Test Buff"] = {
243594,
},
["Cancel Aura DNT"] = {
243609,
},
["Tomb Scene [DNT]"] = {
243614,
},
["Popcorn"] = {
243617,
},
["Welcome to Zuldazar"] = {
243620,
273059,
},
["Lingering Hope"] = {
243621,
},
["Lingering Malignance"] = {
243622,
},
["Malignant Wasting"] = {
243623,
},
["Lingering Wail"] = {
243624,
},
["Wailing Grasp"] = {
243625,
243626,
},
["Mogu Rune"] = {
243632,
248005,
248006,
248008,
248009,
248010,
},
["Mogu Rune Visual"] = {
243633,
250621,
},
["Teleporter Arrival"] = {
243634,
243787,
},
["Spirit Skybox"] = {
243635,
},
["Graveyard Investigated"] = {
243638,
},
["Sisters Intro Conversation"] = {
243640,
},
["Conversation Outro"] = {
243646,
243990,
246499,
249941,
250197,
},
["Eat Food"] = {
243647,
254929,
255124,
263557,
441949,
},
["Shackled Ur'zul"] = {
243651,
},
["Vile Fiend"] = {
243652,
},
["Cull the Soul"] = {
243653,
},
["Looming Fear"] = {
243654,
243670,
},
["Owl Be Keeping My Eye On You"] = {
243655,
},
["VPP Glide Mount Test"] = {
243676,
},
["Angels"] = {
243677,
},
["Hold Torch"] = {
243679,
247256,
261692,
261772,
282578,
314644,
318431,
406084,
424548,
424678,
430245,
},
["Mod Scale -25% - -35%"] = {
243685,
},
["Quiver Visual"] = {
243691,
},
["Summon Read"] = {
243695,
},
["Understand Moonkin"] = {
243697,
},
["Direhorn Combat Training"] = {
243698,
},
["Summon Mace"] = {
243701,
245271,
},
["Launch Personal Phase Event"] = {
243703,
},
["Summon Abby Lewis"] = {
243704,
},
["Abby is Near"] = {
243706,
},
["Dark Grasp"] = {
243716,
243717,
252360,
343504,
343509,
343521,
345832,
},
["Arsenal: The Warglaives of Azzinoth"] = {
243721,
},
["Snowblind"] = {
243724,
396514,
},
["Mass Reflection"] = {
243739,
},
["Activate Cheat Death Aura"] = {
243748,
},
["Red Statue Aura"] = {
243752,
252903,
},
["Blue Statue Aura"] = {
243753,
252902,
},
["Yellow Statue Aura"] = {
243754,
252904,
},
["Zandalar Zone Choice"] = {
243756,
},
["Interact - Apply/Remove Red"] = {
243758,
243760,
252865,
252866,
},
["Blue"] = {
243761,
261138,
291522,
},
["Interact - Apply/Remove Blue"] = {
243763,
243764,
252859,
252860,
},
["Interact - Apply/Remove Yellow"] = {
243768,
252873,
},
["Interact- Apply/Remove Yellow"] = {
243769,
252872,
},
["Orange Aura Bun"] = {
243772,
},
["Green Aura Bun"] = {
243773,
},
["Purple Aura Bun"] = {
243774,
},
["Objective 3 - Ambush"] = {
243776,
},
["Hopeless Refelection Dissolve Out"] = {
243778,
},
["Credit - Agatha"] = {
243786,
},
["Bleeding"] = {
243791,
243792,
267064,
320147,
361410,
371794,
374862,
375416,
464181,
},
["Cursed Soul"] = {
243794,
243803,
243827,
243838,
243839,
243847,
243884,
247118,
287017,
353453,
},
["Leaping Veinseeker"] = {
243795,
},
["Fel Volcano Bomb"] = {
243796,
},
["Molten Fel Volcano Blast"] = {
243797,
},
["Map Marker"] = {
243801,
},
["Map Marker (100 Yds)"] = {
243802,
},
["Temp Fire Visuals"] = {
243804,
},
["Destroying Idol"] = {
243807,
},
["Convoy Escort"] = {
243817,
},
["Summon Random Favorite Battle Pet"] = {
243819,
},
["Outro Scene (DNT)"] = {
243824,
},
["Defending Captain Longhammer"] = {
243826,
},
["Panicked Sprint"] = {
243830,
},
["Rapid Growth"] = {
243831,
243832,
246881,
282500,
319367,
338853,
347528,
353787,
353832,
353833,
353834,
},
["Feeding..."] = {
243833,
244020,
274235,
},
["Laser Field - L to R"] = {
243834,
},
["The Deaths of Chromie"] = {
243836,
245930,
245947,
},
["Laser Field - Visual"] = {
243837,
246789,
},
["Summon Direhorn Juvenile"] = {
243840,
},
["Direhorn Juvenile"] = {
243841,
},
["Laser Field"] = {
243842,
},
["Soul Shimmer"] = {
243844,
243845,
},
["Direhorn Training - Teleport Upon Vehicle Abandon"] = {
243848,
245697,
},
["Spawn Bunny"] = {
243850,
},
["Laser Field - Targeted"] = {
243851,
},
["Cursed Soul - Ping"] = {
243852,
},
["Death's Shroud"] = {
243853,
331971,
},
["1st Ambush"] = {
243854,
},
["Escort Start Trigger"] = {
243856,
},
["Safe Rune State 02"] = {
243857,
},
["Hazard Rune State 02"] = {
243863,
},
["Hazard Rune State 01"] = {
243866,
},
["Safe Rune State 01"] = {
243868,
},
["Hazard Rune State 03"] = {
243871,
},
["Safe Rune State 03"] = {
243872,
},
["Convo - 1st Ambush"] = {
243873,
},
["Firing Catapult"] = {
243874,
},
["Panicking!"] = {
243881,
442436,
},
["2nd Ambush"] = {
243882,
},
["Fly Wyvern"] = {
243885,
},
["Summon Yorrick"] = {
243887,
},
["Pool Pony Blue"] = {
243888,
347874,
347887,
347891,
},
["Summon Shadowstalker"] = {
243890,
248305,
254588,
254589,
254590,
},
["Conversation: Escort Kaja"] = {
243892,
},
["To The Other Side"] = {
243894,
243895,
244951,
},
["Dreadtick Larva"] = {
243902,
},
["Teleport to Andorhal"] = {
243905,
},
["Teleport to Stratholme"] = {
243907,
302185,
321674,
},
["Teleport to Well of Eternity"] = {
243911,
246179,
},
["Pool Pony Orange"] = {
243913,
},
["Pool Pony Green"] = {
243914,
},
["REUSE ME"] = {
243916,
259865,
293073,
298610,
307198,
356884,
},
["Teleport to Wyrmrest"] = {
243918,
247195,
247992,
},
["Pterrordax"] = {
243919,
246244,
262818,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
1266370,
},
["Curse of the Bound Soul"] = {
243924,
},
["Pool Pony Speed Boost"] = {
243933,
},
["Plundering Splash"] = {
243940,
244011,
},
["Insidious Corruption"] = {
243941,
},
["Extracted Sanity"] = {
243942,
},
["Direhorn"] = {
243944,
},
["Tome of Unraveling Sanity"] = {
243952,
250998,
},
["A Mighty Pirate"] = {
243955,
},
["Control Aura"] = {
243957,
243975,
},
["Asleep"] = {
243958,
246043,
},
["Distance Check"] = {
243959,
},
["Disturbing"] = {
243962,
299491,
346076,
},
["Alone in the Darkness"] = {
243963,
244326,
},
["Torment of Flames"] = {
243967,
243968,
},
["Temp Torment Flame Visual"] = {
243969,
},
["Temp Torment Frost Visual"] = {
243970,
},
["Temp Torment Fel Visual"] = {
243971,
},
["Temp Torment Shadow Visual"] = {
243972,
},
["Torment of Shadows"] = {
243973,
243974,
},
["Torment of Frost"] = {
243976,
243977,
},
["Torment of Fel"] = {
243979,
243980,
},
["Collapsing World"] = {
243983,
243984,
},
["Kill Credit: Moonkin Dance Instructor"] = {
243985,
},
["Kill Credit: Moonkin Moonfire Instructor"] = {
243986,
},
["Kill Credit: Moonkin Naptime Instructor"] = {
243987,
},
["Blazefury Medallion"] = {
243988,
243991,
243992,
},
["Decapitated"] = {
243993,
},
["Empyrean Demolisher"] = {
243994,
243996,
},
["Calmed State"] = {
243995,
},
["Calming Wave Override"] = {
243997,
},
["Test - BJI"] = {
243998,
},
["Felstorm Barrage"] = {
244000,
244001,
244004,
},
["Dark Eruption"] = {
244006,
248642,
296751,
296753,
296754,
304316,
304321,
361553,
456712,
456713,
456715,
},
["Marking..."] = {
244009,
},
["Summon Notley"] = {
244010,
283398,
},
["Flaming Pitch"] = {
244012,
255247,
255258,
255294,
255783,
255784,
255788,
396975,
},
["Green Dance Sticks"] = {
244014,
246229,
},
["Purple Dance Sticks"] = {
244015,
246218,
246228,
},
["Gateway: Xoroth"] = {
244017,
244073,
244075,
244111,
244112,
248538,
257939,
},
["Prophet's Guidestone"] = {
244018,
},
["Bursting Darkness"] = {
244021,
314777,
314792,
314796,
},
["Summon Void Lord Pet"] = {
244022,
253698,
},
["Command Ship Bombardment"] = {
244030,
244031,
},
["Flame Rend"] = {
244033,
244208,
245463,
254654,
256216,
},
["Emerald Shadowfang"] = {
244034,
244035,
},
["Naptime Instructor"] = {
244036,
},
["[DNT] General Trigger 16"] = {
244039,
},
["Marked Prey"] = {
244042,
244068,
244522,
257156,
322563,
},
["Summon Mine Cart A"] = {
244045,
},
["Summon Mine Cart B"] = {
244046,
},
["Summon Mine Cart C"] = {
244047,
},
["Mine Cart FX"] = {
244048,
},
["Destroyer's Boon"] = {
244049,
244050,
},
["Create Equipment"] = {
244052,
285433,
},
["Soultouched"] = {
244053,
251444,
},
["Flametouched"] = {
244054,
453699,
},
["Siphon Corruption"] = {
244056,
244578,
},
["Enflame Corruption"] = {
244057,
244471,
},
["Desolate Gaze"] = {
244064,
244441,
244442,
244768,
},
["Madness of the Betrayer"] = {
244066,
244067,
},
["Weight of Darkness"] = {
244069,
244071,
244679,
254429,
254444,
340691,
340692,
},
["Shadow Hunter"] = {
244070,
252105,
},
["Molten Touch"] = {
244072,
244084,
244086,
244092,
244095,
244099,
244100,
249119,
249227,
249241,
},
["Physical Realm"] = {
244074,
},
["Moonfire Instructor"] = {
244076,
},
["Dance Instructor"] = {
244079,
},
["Creature - Summon Direhorn Hatchling"] = {
244080,
},
["Shimmering Aura"] = {
244081,
},
["Physical Realm (Cosmetic)"] = {
244087,
},
["Screen Shake"] = {
244088,
278233,
345525,
362049,
419124,
423303,
425482,
437959,
472050,
1226538,
1245710,
1251161,
1251162,
1251163,
1308245,
},
["Eredar Brute After Death"] = {
244090,
},
["Necrotic Embrace"] = {
244093,
244094,
244097,
},
["Mine Cart FX End"] = {
244096,
},
["Thick Plating"] = {
244101,
},
["Warfronts - Barrens - Day Manager"] = {
244102,
},
["Summon Rifu"] = {
244104,
},
["Consuming Sphere"] = {
244107,
244115,
244131,
244159,
254403,
},
["Direhorn Training - Reset Course"] = {
244117,
},
["Memento of Tyrande"] = {
244120,
244134,
},
["Worm State"] = {
244121,
},
["Kill Credit - Beacon Placed"] = {
244123,
},
["Conversation - Notley Grabbed"] = {
244127,
},
["Gateway: Rancora"] = {
244129,
244136,
244137,
244138,
244139,
248539,
257941,
},
["Consuming Detonation"] = {
244130,
251366,
258013,
},
["Bwu'ja Inspired"] = {
244140,
},
["Enter Pod"] = {
244141,
},
["Hostile Skies"] = {
244143,
},
["Gateway: Nathreza"] = {
244144,
244145,
244146,
244148,
244149,
248537,
257942,
},
["Moonkin Hatchlings"] = {
244151,
244155,
244157,
244158,
},
["Learn Spell"] = {
244156,
244207,
246039,
435312,
},
["Molten Flare"] = {
244160,
244162,
244163,
244169,
},
["7.2.5 Raid World Boss - Bonus Roll Prompt"] = {
244164,
244165,
244166,
244182,
244183,
244184,
},
["Abandon - Q47242"] = {
244167,
244462,
244463,
},
["7.2.5 Raid World Boss Bonus Roll"] = {
244168,
244170,
244171,
244185,
244186,
244187,
},
["Psychic Assault"] = {
244172,
314077,
},
["Targeting Prox Dummy"] = {
244173,
244181,
},
["Air Drop"] = {
244174,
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
["Feed Moonkin Hatchling"] = {
244188,
},
["Faction Override (Purple Team)"] = {
244192,
},
["Faction Override (Gold Team)"] = {
244196,
},
["Run Speed Rune"] = {
244198,
468984,
1285615,
},
["Murloc Soup"] = {
244199,
},
["Necropolis Summon Bwu'ja"] = {
244201,
},
["Soothing Lilybud"] = {
244203,
251122,
},
["Ensemble: Elite Fierce Gladiator's Dreadplate Armor"] = {
244210,
244211,
},
["Ensemble: Fierce Combatant's Dreadplate Armor"] = {
244212,
244213,
},
["Ensemble: Fierce Gladiator's Dreadplate Armor"] = {
244214,
244215,
},
["Ensemble: Elite Fierce Gladiator's Felskin Armor"] = {
244216,
244217,
},
["Ensemble: Fierce Combatant's Felskin Armor"] = {
244218,
244219,
},
["Ensemble: Fierce Gladiator's Felskin Armor"] = {
244220,
244221,
},
["Ensemble: Elite Fierce Gladiator's Dragonhide Armor"] = {
244222,
244223,
},
["Ensemble: Fierce Combatant's Dragonhide Armor"] = {
244224,
244225,
},
["Ensemble: Fierce Gladiator's Dragonhide Armor"] = {
244226,
244227,
},
["Ensemble: Elite Fierce Gladiator's Chain Armor"] = {
244228,
244229,
},
["Ensemble: Fierce Combatant's Chain Armor"] = {
244230,
244231,
},
["Ensemble: Fierce Gladiator's Chain Armor"] = {
244232,
244233,
},
["Ensemble: Elite Fierce Gladiator's Silk Armor"] = {
244234,
244235,
},
["Ensemble: Fierce Combatant's Silk Armor"] = {
244236,
244237,
},
["Ensemble: Fierce Gladiator's Silk Armor"] = {
244238,
244239,
},
["Ensemble: Elite Fierce Gladiator's Ironskin Armor"] = {
244240,
244241,
},
["Ensemble: Fierce Combatant's Ironskin Armor"] = {
244242,
244243,
},
["Ensemble: Fierce Gladiator's Ironskin Armor"] = {
244244,
244245,
},
["Ensemble: Elite Fierce Gladiator's Scaled Armor"] = {
244246,
244247,
},
["Ensemble: Fierce Combatant's Scaled Armor"] = {
244248,
244249,
},
["Ensemble: Fierce Gladiator's Scaled Armor"] = {
244250,
244251,
},
["Ensemble: Elite Fierce Gladiator's Satin Armor"] = {
244252,
244253,
},
["Ensemble: Fierce Combatant's Satin Armor"] = {
244254,
244255,
},
["Ensemble: Fierce Gladiator's Satin Armor"] = {
244256,
244257,
},
["Ensemble: Fierce Combatant's Leather Armor"] = {
244258,
244259,
},
["Ensemble: Elite Fierce Gladiator's Leather Armor"] = {
244260,
244261,
},
["Ensemble: Fierce Gladiator's Leather Armor"] = {
244262,
244263,
},
["Ensemble: Elite Fierce Gladiator's Ringmail Armor"] = {
244264,
244265,
},
["Ensemble: Fierce Combatant's Ringmail Armor"] = {
244266,
244267,
},
["Ensemble: Fierce Gladiator's Ringmail Armor"] = {
244268,
244269,
},
["Ensemble: Elite Fierce Gladiator's Felweave Armor"] = {
244270,
244271,
},
["Ensemble: Fierce Combatant's Felweave Armor"] = {
244272,
244273,
},
["Ensemble: Fierce Gladiator's Felweave Armor"] = {
244274,
244275,
},
["Ensemble: Fierce Combatant's Plate Armor"] = {
244276,
244279,
},
["Ensemble: Elite Fierce Gladiator's Plate Armor"] = {
244277,
244278,
},
["Ensemble: Fierce Gladiator's Plate Armor"] = {
244280,
244281,
},
["Clearing Scene"] = {
244285,
},
["Foe Breaker"] = {
244291,
245458,
254655,
256224,
258686,
},
["Velen Escort 2"] = {
244295,
},
["Grant Order Resources (4000)"] = {
244301,
},
["Convo - 2nd Ambush"] = {
244306,
},
["Splintering Charge"] = {
244307,
245718,
245719,
},
["Teleport to Deadmines"] = {
244311,
},
["Forging Strike"] = {
244312,
254919,
257978,
},
["Fire Mine"] = {
244313,
},
["Empowered Portal: Xoroth"] = {
244316,
244318,
244487,
},
["Portal: Xoroth"] = {
244319,
244320,
244393,
244488,
254507,
254508,
},
["Spirit Trap"] = {
244322,
244323,
1287156,
},
["Eyes of the Shadowhunter"] = {
244324,
},
["Summon Rokhan"] = {
244325,
262138,
262139,
262140,
285776,
285777,
},
["Flame Reverberation"] = {
244328,
},
["Is Camp Contested"] = {
244333,
244702,
244703,
},
["3rd Ambush"] = {
244334,
},
["Lightning Glow"] = {
244339,
},
["Inspect"] = {
244342,
258116,
395870,
396032,
410189,
412632,
},
["Throw Toy"] = {
244343,
296983,
},
["Pocket Cannon"] = {
244345,
},
["End Trigger"] = {
244347,
},
["Trespassing"] = {
244350,
1245416,
1245761,
},
["Necropolis Maintain Bwu'ja"] = {
244351,
},
["Barrier Destroyed"] = {
244380,
},
["Blessing of Karabor"] = {
244381,
244386,
},
["Despawn All"] = {
244382,
262561,
272567,
276080,
283351,
296987,
445908,
},
["Aegis of Flames"] = {
244383,
246707,
},
["Stinging Brambles"] = {
244384,
},
["Psychic Scarring"] = {
244388,
253306,
253417,
},
["Fel Injector"] = {
244390,
244414,
},
["Barrier Is Breaking"] = {
244394,
245192,
},
["Searing Barrage"] = {
244395,
244398,
244400,
246360,
246368,
246369,
246373,
396865,
396866,
396868,
397100,
454867,
454868,
},
["Decimation"] = {
244399,
244410,
244448,
244449,
245338,
245768,
245770,
245771,
245772,
245790,
246686,
246687,
246689,
246690,
246691,
252793,
252795,
252796,
252797,
252798,
254946,
254948,
315769,
387176,
387180,
454873,
456985,
457555,
},
["Portal: Nathreza"] = {
244401,
246155,
246159,
254514,
254515,
},
["Portal: Rancora"] = {
244404,
244725,
244730,
244734,
246083,
246084,
254510,
254511,
},
["_JKL - Copy in place example"] = {
244409,
},
["Training Course Finale"] = {
244413,
},
["Direhorn Training - Course Complete"] = {
244417,
},
["Chaos Pulse"] = {
244418,
244419,
244420,
257972,
257973,
257974,
257976,
257977,
},
["Umbra Shift"] = {
244433,
247576,
274665,
},
["Tricorne"] = {
244440,
},
["Flamearc"] = {
244443,
244714,
},
["Direhorn Training - Update Auras"] = {
244446,
},
["Platform: Nexus"] = {
244450,
},
["Carry Wood"] = {
244453,
258648,
268469,
329640,
},
["Platform: Xoroth"] = {
244454,
244455,
251144,
},
["Credit - Captain Read"] = {
244456,
},
["Interacting with Wardkeeper Malo"] = {
244461,
},
["Pet Reaper 50"] = {
244466,
},
["Enflamed"] = {
244473,
248815,
413488,
},
["Dismissed"] = {
244474,
},
["Soul Determination"] = {
244475,
244619,
244633,
244634,
244637,
},
["Null Touch (DEPRECATED)"] = {
244478,
},
["Null Palm (DEPRECATED)"] = {
244479,
244483,
244503,
},
["Credit - Quartermaster Notley"] = {
244482,
},
["Credit - Ensign Yorrick"] = {
244484,
},
["Credit - Lieutenant Mace"] = {
244485,
},
["Direhorn Training - Complete"] = {
244491,
},
["Moonkissed Antidote"] = {
244493,
244495,
244496,
247409,
},
["Grid Test"] = {
244498,
},
["Kill Credit - Training Course Complete"] = {
244499,
},
["Manapoof Link: Westfall"] = {
244502,
},
["Manapoof Link: Wailing Caverns"] = {
244506,
},
["Sorority of the Sargerei"] = {
244509,
},
["Calming Wave"] = {
244510,
},
["Platform: Rancora"] = {
244512,
244515,
251145,
},
["Platform: Nathreza"] = {
244513,
245055,
245060,
251146,
},
["Void Infested"] = {
244519,
251649,
296692,
300204,
304166,
307279,
},
["Convo - Walk Through Gate"] = {
244520,
},
["Vis Prevention"] = {
244521,
},
["Vis Prevention - Cancel"] = {
244523,
},
["Ceremonial Drum"] = {
244524,
244527,
244528,
},
["Rastakhan Greeting"] = {
244534,
258384,
},
["Rastakhan Throne Approach Conversation"] = {
244535,
},
["Questgiver"] = {
244542,
},
["Summon Prickly Fruit"] = {
244545,
},
["Mortal Strike Test"] = {
244546,
},
["Chromie"] = {
244549,
},
["The Future!"] = {
244550,
},
["Blessing of Akunda - TEMP"] = {
244553,
},
["Soul Remnant Death"] = {
244558,
},
["Q: 47248 Accepted"] = {
244564,
},
["Q: 47248 Objective"] = {
244565,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["Love is to die completed"] = {
244568,
244569,
},
["Drum of Spirits"] = {
244573,
},
["Cosmetic - Raptor Plushie Hat DNT"] = {
244577,
},
["Siphoned"] = {
244583,
248819,
392253,
1244511,
},
["Void Sludge"] = {
244588,
1251533,
1251534,
},
["Desolate Path"] = {
244589,
244767,
244825,
244831,
244833,
},
["Molten Hot Fel"] = {
244590,
},
["Credit - Escape into Gol Inath"] = {
244592,
},
["Challenge"] = {
244594,
283789,
459803,
},
["Siphoned Soul"] = {
244595,
244600,
244615,
},
["Dark Expulsion"] = {
244599,
358241,
1290434,
},
["Coalesced Void"] = {
244602,
246139,
1277350,
},
["Coalesced Void Spawn In"] = {
244603,
},
["Ryuli - Clone Prevention Aura"] = {
244604,
},
["Ryuli Area Trigger Aura"] = {
244605,
},
["[DNT] - Credit Ritualists Dead"] = {
244606,
},
["Summon Spirit - Drum Beat"] = {
244609,
},
["DEBUG"] = {
244611,
},
["Everburning Flames"] = {
244612,
244613,
244661,
244664,
245153,
245211,
245277,
},
["Raise Shield"] = {
244617,
},
["Release Void Energy"] = {
244618,
},
["Hold Polearm Upright"] = {
244622,
},
["Fusillade"] = {
244625,
244626,
244627,
257257,
},
["Soul Empowerment"] = {
244629,
338924,
338928,
347054,
347055,
347058,
353744,
353745,
356854,
356855,
},
["Burning Pain"] = {
244631,
},
["Apply Balm"] = {
244636,
},
["Foresight"] = {
244642,
253728,
342968,
345324,
345345,
384861,
384862,
384863,
384864,
384865,
},
["Fixate Phase Aura"] = {
244646,
},
["Summon Revenant"] = {
244652,
244654,
244655,
257680,
},
["Mask of Gee'dae"] = {
244658,
},
["Legion Cruiser Cosmetic"] = {
244660,
},
["Send Event: Alleria Appears"] = {
244662,
},
["Ember of Azzinoth"] = {
244665,
},
["Calming Crystal Draenei Spawn"] = {
244666,
},
["Boss DEBUG Script"] = {
244669,
},
["Vision of Gee'dae"] = {
244671,
},
["Slowing Sands"] = {
244672,
244707,
244726,
377838,
},
["Alleria Peers into the Void"] = {
244673,
250677,
},
["Debug Weather"] = {
244674,
},
["Transport Portal"] = {
244677,
244687,
244689,
244692,
244706,
245485,
245486,
246192,
246194,
},
["Meteor Swarm"] = {
244678,
244680,
244686,
245767,
245769,
245919,
245920,
414433,
414436,
414437,
},
["Burning Flash"] = {
244681,
245021,
},
["[DNT] - Credit Talk To Tokka"] = {
244683,
},
["[DNT] - Credit Talk To Javani"] = {
244685,
},
["Taeshalach Technique"] = {
244688,
256208,
},
["Kill Credit - Inspect Abandoned Altar"] = {
244691,
},
["Wake of Flame"] = {
244693,
244718,
244736,
247158,
254257,
},
["Zeroing In"] = {
244696,
},
["Energy Gain"] = {
244697,
280467,
280557,
280572,
382062,
396431,
404561,
408411,
408446,
409574,
409579,
422983,
440613,
445999,
464949,
1217173,
},
["Kill Credit - Inspect Naaru Figurine"] = {
244698,
},
["Teleport To Scenario DNT"] = {
244700,
},
["Kill Credit - Inspect Wall Scrawling"] = {
244701,
248862,
},
["Calming Beam Helper Version"] = {
244708,
},
["Summon Lightforged Battery"] = {
244710,
255314,
255315,
},
["Spectral Pterrorwing"] = {
244712,
},
["Q: 47250 Accepted"] = {
244715,
244723,
},
["Empowered Portal: Rancora"] = {
244717,
246081,
246082,
},
["Kil'jaeden Outro"] = {
244719,
246240,
},
["AI Cast - Unlocking"] = {
244720,
244727,
244873,
244876,
},
["Umbral Ejection"] = {
244731,
244732,
1269408,
1270212,
1272074,
1286735,
1286736,
1286737,
},
["Torment of Khaz'goroth"] = {
244733,
250333,
259066,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Piercing Light"] = {
244738,
244739,
254302,
254303,
254312,
278236,
278237,
288488,
289128,
},
["Torment of Norgannon"] = {
244740,
250334,
259069,
},
["Enter Zo'bal"] = {
244741,
},
["Drekal Is Near"] = {
244746,
},
["Summon Drekal"] = {
244747,
248832,
},
["Shadow Hunting"] = {
244749,
246658,
},
["Howling Dark"] = {
244751,
245538,
},
["Flight to Zul'jan"] = {
244752,
269365,
},
["Arkhaan's Prayers"] = {
244754,
244755,
244757,
244759,
244760,
244822,
},
["Torment of Golganneth"] = {
244756,
249793,
259070,
},
["Gallywix & Nathanos Conversation - Zocalo"] = {
244765,
},
["Soulbound Begin"] = {
244766,
},
["Umbral Tentacles"] = {
244769,
1263537,
1263538,
1263539,
1268722,
},
["Summon Tentacles"] = {
244770,
245038,
},
["Summon Tentacle Immunity"] = {
244771,
},
["Remove Summon Tentacle Immunity"] = {
244772,
},
["Snapping Slice"] = {
244776,
260651,
388897,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 01"] = {
244777,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 02"] = {
244778,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 03"] = {
244779,
},
["Area Farclip Override"] = {
244780,
245258,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 04"] = {
244781,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 01"] = {
244782,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 02"] = {
244783,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 03"] = {
244784,
},
["Hungering Glaive"] = {
244785,
257938,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 04"] = {
244786,
},
["Rokhan Talking Head"] = {
244788,
},
["Direhorn Training - Vehicle Abandon - Ping Controller"] = {
244791,
},
["Burning Will of Taeshalach"] = {
244792,
},
["\"Your Next Move\" OnAbandon"] = {
244796,
},
["Hatchling Hitchhikers"] = {
244797,
},
["Blackening Inferno"] = {
244798,
244801,
},
["Anim Replacement - New Drunk"] = {
244807,
282999,
},
["Everybody Scream AoE Dummy"] = {
244815,
},
["Warp Field"] = {
244821,
244824,
},
["Nether Gale"] = {
244834,
},
["Pulsing Void"] = {
244841,
244842,
244843,
428428,
1262521,
1262522,
},
["Blazing Torch"] = {
244846,
},
["8.0 Town Crier - Offhand Scroll"] = {
244848,
274049,
},
["8.0 Town Crier - Offhand Scroll Open"] = {
244851,
274048,
},
["Caustic Detonation"] = {
244853,
244864,
329748,
},
["Shattering Smite"] = {
244854,
244857,
244858,
},
["8.0 Carry Barrel New Anim"] = {
244863,
},
["Knockdown Area Trigger Ping Creator"] = {
244865,
},
["Knockdown Area Trigger"] = {
244866,
252305,
},
["8.0 Carry Sack New Anim"] = {
244867,
},
["Scrubbing Floor (w/ brush + bubbles)"] = {
244868,
314143,
},
["Q47529 Abandon"] = {
244871,
},
["8.0 Carry Crate New Anim"] = {
244874,
303500,
},
["Reckless Lunge"] = {
244884,
244885,
},
["Corrupt Aegis"] = {
244894,
254022,
},
["Visions of Darkness"] = {
244895,
},
["Forsaken Ritual"] = {
244896,
252462,
},
["Update Interactions DNT"] = {
244897,
},
["Precision Shot"] = {
244900,
428377,
},
["Catalyzing Presence"] = {
244901,
244903,
},
["Felshield Emitter"] = {
244902,
255140,
},
["Activate Felshield"] = {
244907,
},
["Felshield"] = {
244909,
244910,
253277,
253278,
256055,
1217415,
1217989,
},
["Dark Demise"] = {
244911,
244913,
244917,
},
["Leech Essence"] = {
244915,
244918,
246805,
},
["Void Lashing"] = {
244916,
248733,
255284,
},
["Conversation: Into the Dunes"] = {
244919,
246649,
246651,
246652,
246665,
280354,
},
["Hellfire Rune Visual"] = {
244921,
},
["Umbral Lasher Base Visual"] = {
244924,
},
["Felsilk Wrap"] = {
244926,
244942,
244946,
244948,
244949,
244952,
},
["Void Warp"] = {
244934,
244940,
1242840,
1282348,
},
["Summon Empowered Tentacles"] = {
244943,
245037,
},
["Summon Pyromancer"] = {
244944,
},
["Summon Defender"] = {
244947,
318031,
},
["Grand Entrance"] = {
244950,
330708,
330709,
454769,
},
["Wailing Wall"] = {
244953,
244954,
244955,
245001,
},
["Reinforcements Counter"] = {
244958,
},
["Slithering Plains"] = {
244960,
244961,
},
["Soul Be Going On"] = {
244963,
},
["Draggin' Wagon"] = {
244964,
},
["Void Core"] = {
244965,
1282247,
1282248,
1282250,
},
["Shadow Consumption"] = {
244966,
},
["Summon Void Core"] = {
244967,
},
["Succumb to the Darkness"] = {
244968,
},
["Given to the Void"] = {
244970,
},
["Soul Orb"] = {
244977,
},
["Soul Absorbed"] = {
244978,
},
["Mounting Check Aura"] = {
244981,
},
["Enable PvP Talents"] = {
244983,
},
["Azerite Credit"] = {
244990,
},
["Plant Bomb Trigger"] = {
244995,
246354,
246355,
246356,
},
["Kill Bat Trigger"] = {
244997,
},
["Plant Bomb Override"] = {
245003,
},
["Void Tentacle Proc"] = {
245006,
},
["Slippery Peel"] = {
245009,
245012,
},
["Soul of the Shadowblade"] = {
245011,
247509,
},
["Brewmaster's Balance"] = {
245013,
},
["Latent Eruption"] = {
245014,
245018,
},
["Nazmir loa Choice"] = {
245019,
},
["Shadow Summon"] = {
245020,
},
["Burning Remnant"] = {
245022,
245023,
},
["Withering Fire"] = {
245027,
245033,
245085,
245103,
245292,
347928,
353513,
353514,
353515,
466990,
466991,
},
["Gathering Void"] = {
245028,
249346,
1266823,
},
["Power Chords"] = {
245031,
245032,
245140,
},
["Mind Blown"] = {
245034,
288933,
},
["Summon Ember"] = {
245042,
245056,
245057,
},
["Blood Dissolve In"] = {
245044,
292316,
324504,
},
["Empowered Dark Blast"] = {
245045,
},
["Cosmetic - Raptor Eating - DNT"] = {
245047,
},
["Heal Gryphon"] = {
245048,
},
["Create Army of the Light Codebook"] = {
245051,
},
["Call the Shadow"] = {
245052,
245054,
},
["Create 2nd Missive"] = {
245053,
},
["Dark Destruction"] = {
245059,
245064,
341865,
},
["Casual Fan"] = {
245063,
},
["Serious Fan"] = {
245065,
},
["Hardcore Fan"] = {
245066,
},
["Engorged"] = {
245068,
247783,
335367,
1240377,
1285031,
},
["Hungering Gloom"] = {
245075,
},
["Shadowscar"] = {
245077,
245100,
245149,
245151,
},
["Portal: Black Temple"] = {
245079,
245111,
245173,
245411,
},
["Dismiss Urchin Wagon"] = {
245084,
},
["Water Boss Cosmetic"] = {
245091,
},
["Dusty"] = {
245092,
},
["Demonic Wave"] = {
245095,
},
["Releasing Spirit"] = {
245096,
254041,
},
["Number One Fan"] = {
245102,
},
["Cloying Shadows"] = {
245104,
245118,
},
["Stage Dive"] = {
245105,
246701,
246702,
470094,
470095,
470099,
470100,
},
["Shift"] = {
245106,
245107,
245109,
245390,
346613,
346614,
1223215,
1223229,
1223231,
1223255,
1223256,
1223303,
1223309,
1223377,
1223411,
1234796,
1234814,
1234818,
1242880,
},
["Shattering Slam"] = {
245108,
447204,
447232,
447243,
1233583,
},
["[DNT]Conversation - Post Fight With Jhasan"] = {
245110,
},
["[DNT] - Credit Rescue Mutumba"] = {
245112,
},
["Vileblood"] = {
245114,
},
["Vile Rupture"] = {
245115,
},
["Receiving Message"] = {
245120,
},
["Entropic Blast"] = {
245121,
246638,
253290,
371823,
371826,
1269378,
},
["Abandon - Q47241 - 47244"] = {
245122,
},
["Cannon Chooser"] = {
245124,
},
["Transform Invisible Cannon"] = {
245125,
},
["Rise, Antaen"] = {
245132,
},
["Sand Barrage"] = {
245141,
},
["Cursed Treasure of Zem'lan"] = {
245147,
},
["In the Crowd"] = {
245148,
},
["Yeaaaah"] = {
245152,
},
["Woooh Yeah!"] = {
245154,
},
["Whooooooah!"] = {
245155,
},
["Everburning Light"] = {
245157,
},
["Kill Credit TK Lahzarrun"] = {
245158,
},
["Entropic Mine"] = {
245159,
245161,
245304,
257262,
},
["Bass"] = {
245160,
},
["Oppressive Gloom"] = {
245163,
245240,
},
["Fragment of Despair"] = {
245164,
245165,
245177,
1261647,
},
["Set Vignette Record Override Points DNT"] = {
245171,
},
["Summon Disruptor Beacon"] = {
245174,
255147,
},
["Void Tear Open"] = {
245176,
},
["Erupting Despair"] = {
245178,
},
["Intro Convo DNT"] = {
245182,
},
["On Wyrmrest"] = {
245183,
},
["Crash Targeting Aura"] = {
245187,
},
["Create Slippery Peel"] = {
245195,
},
["Void Sky"] = {
245196,
1296936,
},
["Void Tendrils 01"] = {
245197,
},
["Void Tendrils 02"] = {
245198,
},
["Sunfire Dive"] = {
245199,
251219,
},
["Ping Mace"] = {
245201,
},
["Void Tendrils 03"] = {
245202,
},
["Void Tendrils 04"] = {
245203,
},
["Crossing Over"] = {
245205,
245213,
250841,
},
["Void Decimation"] = {
245206,
},
["Attack2H"] = {
245207,
},
["Send Portal Open Event"] = {
245209,
},
["Dummy Ping Boss"] = {
245210,
},
["Boss Stalker Transform"] = {
245212,
},
["Q: 47248 Battered"] = {
245214,
},
["Crash Targeting Aura (No Players)"] = {
245216,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Cannon Shield State"] = {
245222,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Assume Command"] = {
245227,
245229,
},
["Soulbound - Mambu"] = {
245232,
},
["Soulbound - Gee'dae"] = {
245233,
},
["From the Void"] = {
245235,
245236,
247911,
},
["Void Despair Visual Aura"] = {
245238,
},
["Remnant of Anguish"] = {
245241,
245242,
245244,
249057,
249058,
1263543,
1263544,
1263545,
},
["Dark Resonance"] = {
245246,
245247,
245487,
307357,
343089,
},
["Cancel Void Walking"] = {
245248,
253034,
},
["Tea Party"] = {
245251,
},
["Kill Credit: Any Cannon Destroyed"] = {
245252,
255261,
255262,
},
["Deathly Pallor"] = {
245255,
},
["Prophet's Wrath"] = {
245262,
246222,
},
["Harvesting..."] = {
245269,
291485,
},
["Mace Vis Controller"] = {
245273,
},
["Mace Vis Controller Cancel"] = {
245274,
},
["Void Trap"] = {
245278,
245873,
246027,
470698,
},
["Credit - Crossbows Active"] = {
245279,
},
["Void Collapse"] = {
245280,
245282,
245347,
267008,
306881,
307632,
309466,
309771,
329569,
1228052,
},
["Chromie RP: All Convos Done"] = {
245283,
},
["Mining Pick"] = {
245284,
},
["Empowered Annihilation"] = {
245287,
245288,
245354,
},
["Empowered Decimation"] = {
245294,
},
["Boil Shadows"] = {
245295,
255223,
},
["Event - Guards Attack"] = {
245297,
},
["Searing Tempest"] = {
245301,
246014,
254653,
256225,
},
["Create Arena Trigger"] = {
245306,
265940,
},
["Storm of Darkness"] = {
245307,
245337,
245350,
245444,
252861,
252919,
253020,
254018,
254574,
255232,
},
["Suspicious"] = {
245308,
309746,
338580,
},
["Pouring Tea"] = {
245309,
},
["GDI Pedestal - Cloth Vendor"] = {
245311,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Q: 47248 Guranteed Urn"] = {
245318,
},
["Hanged"] = {
245319,
},
["GDI Pedestal - Leather Vendor"] = {
245320,
},
["GDI Pedestal - Mail Vendor"] = {
245321,
},
["GDI Pedestal - Plate Vendor"] = {
245322,
},
["GDI Pedestal - Trinket Vendor"] = {
245323,
},
["GDI Pedestal - Accessories Vendor"] = {
245324,
},
["GDI Pedestal - Legendary Vendor"] = {
245326,
},
["Metal Health"] = {
245327,
},
["Nether Shift"] = {
245332,
1223426,
},
["Fel Orb Shield"] = {
245334,
},
["Holy Bombardment"] = {
245335,
245336,
},
["GDI Pedestal - Relic Vendor"] = {
245339,
},
["GDI Pedestal - General Vendor"] = {
245340,
},
["GDI Pedestal - Enchants Vendor"] = {
245341,
},
["Feed Moonkin Hatchling (Visual)"] = {
245342,
},
["Feed Moonkin Hatchling (Visual - Poo)"] = {
245345,
},
["Titanic Focus"] = {
245346,
245704,
245825,
251086,
},
["Titanic Pulse"] = {
245348,
245349,
},
["Ancient Troll Spirit - Visual"] = {
245352,
},
["GDI Pedestal - Tier Vendor"] = {
245353,
},
["Headhunter Jo Aftermath"] = {
245356,
},
["Growing Despair"] = {
245360,
245362,
329619,
329623,
336182,
},
["Void Well"] = {
245361,
245365,
245373,
},
["Tally Scores"] = {
245363,
},
["Grand Barrage"] = {
245366,
245368,
},
["Collect Glowfly"] = {
245367,
246096,
340097,
},
["Banner Offhand"] = {
245369,
},
["Darkfall Ridge"] = {
245370,
245371,
250546,
250547,
},
["Timewalking Artifact Mod"] = {
245372,
},
["Blood Spirit Cosmetic Spell with Hover"] = {
245374,
},
["Mojo Beam"] = {
245375,
},
["Mojo Barrier Beam"] = {
245378,
},
["Near Boat Trigger"] = {
245380,
},
["Flynn's Deadeye"] = {
245381,
245619,
},
["Toxic Blade"] = {
245388,
245389,
257281,
257282,
},
["Naaru's Lament"] = {
245393,
245396,
248535,
1254256,
},
["Mark for Attack!"] = {
245398,
},
["Attack!"] = {
245399,
245400,
277702,
292151,
292154,
354339,
392274,
392290,
392428,
392431,
392433,
432511,
444424,
1233584,
1262291,
},
["Credit - Captain Denholm"] = {
245401,
},
["Conversation - Enter Drustvar"] = {
245407,
},
["Destroying Soul Jar"] = {
245409,
},
["Summon Training Controller"] = {
245427,
},
["Patch - Mod Aura Vision - Quest Zone-Specific 1"] = {
245428,
},
["Maintain Controller Bunny"] = {
245429,
},
["Channeled Spell (Template)"] = {
245430,
},
["Patch Stand"] = {
245432,
},
["Summon Combat 1 Entry Gate"] = {
245433,
},
["Cancel Aura and Update Phase"] = {
245434,
},
["Open Combat 1 Entry Gate"] = {
245435,
},
["Summon Combat 1 Exit Gate"] = {
245436,
},
["Ship Signal"] = {
245437,
},
["Prayer of Healing (Sarah's Precast Missile Test)"] = {
245438,
245448,
},
["Billboard RP"] = {
245441,
},
["Conversation - Billboard"] = {
245443,
},
["Infernal Tower 1"] = {
245447,
},
["Summon Devilsaur"] = {
245450,
267282,
},
["Training Course - Ping Devilsaur & Handlers"] = {
245454,
},
["Dispel Action"] = {
245455,
},
["Throw Frost Trap"] = {
245456,
245457,
},
["Summon Handler 1"] = {
245460,
},
["Summon Finale Handler"] = {
245461,
},
["Summon Handler 3"] = {
245462,
},
["Making Offering To Frog Loa"] = {
245464,
},
["Searching for Zulsan"] = {
245465,
},
["Zulsan Summoned"] = {
245466,
},
["Sand Pile"] = {
245476,
280298,
280357,
280414,
280471,
},
["Storm's Strike"] = {
245479,
388979,
388980,
389812,
},
["Aegwynn Intro Conversation"] = {
245480,
},
["Dark Experimentation"] = {
245483,
252680,
252681,
252683,
252684,
252685,
},
["[DNT] Frog Loa Offering Event Tracking Aura"] = {
245488,
},
["Shadow Dissolve In (Slow)"] = {
245490,
},
["Release Glowflies"] = {
245491,
},
["GDI Pedestal - Keystone Vendor"] = {
245492,
},
["Ethereal Beam"] = {
245493,
461141,
1227305,
1227306,
1245450,
},
["Offering Event Failed"] = {
245494,
},
["Trigger Remove Stack of Throw Meat"] = {
245496,
},
["Trigger Remove Stack of Release Glowflies"] = {
245497,
},
["Dragon Crash"] = {
245501,
245503,
},
["Remove Stack of Offering Event Aura"] = {
245502,
},
["Howling Shadows"] = {
245504,
249212,
},
["Lightning Trapped"] = {
245507,
},
["Infernal Tower Visual"] = {
245508,
},
["Corrupting Void"] = {
245510,
246591,
246592,
249077,
254614,
284395,
},
["Umbral Empowerment"] = {
245512,
245517,
245519,
1229084,
},
["Decimator Cannon Eject"] = {
245515,
},
["Reset Encounter"] = {
245516,
},
["Update Phase - Delay 10s"] = {
245521,
399010,
},
["Entropic Mist"] = {
245522,
254613,
1232287,
},
["Annihilator Cannon Eject"] = {
245527,
},
["[DNT] Trigger Remove Meat"] = {
245528,
},
["[DNT] Trigger Remove Flies"] = {
245529,
},
["Update Phase - SendEvent + UpdatePhase"] = {
245531,
},
["Cosmetic Transform"] = {
245534,
253847,
253853,
},
["Lich Aura"] = {
245535,
},
["Unsummon Escort"] = {
245536,
},
["Forge Soul Crystal"] = {
245537,
},
["Chromie Interact OK"] = {
245539,
},
["Fel Adaptation"] = {
245542,
},
["GDI Pedestal - Teleport NPC"] = {
245545,
},
["50,000 Gold"] = {
245547,
},
["GDI Pedestal - Gold Vendor"] = {
245548,
},
["Head Bash"] = {
245549,
1245186,
},
["[DNT] Summon a Bunch of Glowflies"] = {
245553,
},
["[DNT] Trigger Throw Meat Visual"] = {
245554,
},
["[DNT] Throw Meat Visual"] = {
245555,
},
["Open Combat 1 Exit Gate"] = {
245560,
},
["Aggressive Blow"] = {
245561,
},
["Queue for Timewalking: Black Temple"] = {
245562,
},
["Play Bite"] = {
245563,
},
["Smash Reade"] = {
245564,
},
["Close Combat 1 Entry Gate"] = {
245567,
},
["Krokuun"] = {
245568,
245569,
},
["Lightforged Beacon Arrival"] = {
245570,
},
["Smash Others"] = {
245576,
},
["Dreadlord Aura"] = {
245577,
},
["Satyr Aura"] = {
245578,
},
["Void God Aura"] = {
245579,
},
["Player Check Aura"] = {
245580,
},
["Flames of Taeshalach"] = {
245581,
245582,
245583,
},
["Teleport: Return to Karazhan"] = {
245588,
},
["Close Combat 1 Exit Gate"] = {
245589,
},
["Energetic Rip"] = {
245591,
},
["AI Regen / Crit"] = {
245594,
264071,
281824,
284397,
292578,
292657,
292758,
292780,
295235,
295334,
296952,
297414,
413873,
420130,
420181,
430526,
430779,
458019,
472912,
1232713,
},
["Pyresoul Rune Visual"] = {
245596,
},
["Pyresoul Cannon"] = {
245598,
},
["Imploding Collapse"] = {
245599,
245602,
},
["Accelerated Aggression"] = {
245600,
247750,
247760,
247902,
247904,
},
["Umbral Bolt"] = {
245601,
249350,
254621,
1262510,
1275583,
},
["Dragon's Determination"] = {
245604,
},
["Chrono Charisma Passive"] = {
245607,
247099,
},
["Cover Spell"] = {
245608,
250053,
250055,
250057,
250059,
254449,
255054,
255132,
256868,
273838,
282783,
282791,
283571,
283763,
283879,
296098,
296427,
307173,
314705,
},
["Broken Shore Treasure Daily [DNT]"] = {
245609,
},
["Coins of Air"] = {
245616,
245645,
},
["Island Complete"] = {
245618,
},
["Blood Imprisonment"] = {
245620,
},
["Ceiling Spider Descend"] = {
245624,
},
["Whirling Saber"] = {
245627,
245629,
245630,
245634,
246486,
},
["Unchecked Flame"] = {
245631,
245632,
246060,
},
["Cosmetic - Question Mark White"] = {
245633,
},
["Purple Team Alliance"] = {
245635,
},
["Absolved"] = {
245637,
},
["Shuriken Combo"] = {
245639,
245640,
},
["Caster Revamp - Cast Sweep"] = {
245646,
},
["Void Rage"] = {
245647,
245648,
245649,
245650,
245651,
},
["Snakes in a Crate"] = {
245654,
},
["Arcing Void"] = {
245655,
245656,
426283,
430805,
},
["Placing Tablet"] = {
245666,
245667,
245668,
245669,
245670,
},
["Flames of Khaz'goroth"] = {
245671,
245674,
245937,
},
["Caster Revamp - Cast Curse"] = {
245675,
},
["Caster Revamp - Cast Strong"] = {
245676,
},
["Caster Revamp - Cast Strong Up"] = {
245679,
},
["Ensemble: Mana-Etched Regalia"] = {
245680,
},
["Caster Revamp - Cast Strong Out"] = {
245681,
},
["Caster Revamp - Cast Twist Up"] = {
245682,
},
["Ensemble: Obsidian Prowler's Garb"] = {
245683,
},
["Ensemble: Der'izu Armor"] = {
245684,
},
["Ensemble: Righteous Battleplate"] = {
245685,
},
["Fashionable!"] = {
245686,
},
["Dark Shadow"] = {
245687,
},
["Hold Oar"] = {
245690,
250943,
278111,
},
["Summon Breakable Barrier 1"] = {
245695,
},
["Door Visuals"] = {
245696,
249432,
},
["Legion Assault Scenario Quest Reset [DNT]"] = {
245699,
245700,
245701,
245702,
},
["Ruinous Strike"] = {
245706,
246660,
246671,
254578,
254579,
254581,
},
["Direhorn Training - Vehicle Abandon"] = {
245711,
},
["Forked Lighting"] = {
245712,
},
["Cancel Infusions"] = {
245713,
},
["Summon Breakable Barrier 2"] = {
245714,
},
["Open Barrier"] = {
245716,
245717,
},
["Dark Wound"] = {
245722,
254582,
},
["Stormwind Skychaser"] = {
245723,
},
["Orgrimmar Interceptor"] = {
245725,
},
["Dump Auras"] = {
245726,
252910,
},
["Fashion Emergency"] = {
245730,
},
["Camera: Test - IGC"] = {
245732,
},
["Direhorn Training - Clear Quest"] = {
245733,
},
["Dark Withering"] = {
245735,
249080,
},
["Void Rend"] = {
245736,
254583,
260199,
274242,
277525,
309894,
309997,
317021,
},
["Stylish!"] = {
245743,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["Full Strength"] = {
245759,
},
["Nomi Snacks"] = {
245760,
},
["Nomi Snacks Visual"] = {
245761,
},
["Essence of the Lifebinder"] = {
245764,
253875,
},
["Void Clash"] = {
245766,
245773,
},
["Dark Break"] = {
245774,
245775,
},
["Starting Line Fireworks"] = {
245776,
},
["Pod Spawn Transition Cosmetic Missile"] = {
245777,
245785,
},
["Umbral Effusion"] = {
245778,
245780,
},
["Surge of Life"] = {
245781,
245782,
245786,
253874,
254506,
255079,
},
["Dark Shift"] = {
245783,
245784,
245789,
254070,
254071,
254072,
},
["Hardened Defenses"] = {
245788,
},
["Pod Retreat Transition Cosmetic Missile"] = {
245791,
245793,
},
["Void Harpoon"] = {
245795,
245796,
245797,
},
["Dark Residue"] = {
245799,
1233105,
},
["Ravaging Darkness"] = {
245800,
245801,
245802,
245803,
245806,
},
["Voidcallers' Scroll"] = {
245805,
},
["Umbral Flanking"] = {
245819,
245820,
245821,
245829,
245837,
247245,
247246,
},
["Inescapable Nightmare"] = {
245822,
},
["Sean's Test Spell"] = {
245828,
},
["Power of the Frog Loa"] = {
245831,
245832,
265126,
265128,
},
["Jump Off"] = {
245833,
265670,
274956,
},
["Broken Shore Nether Portal onDeath [DNT]"] = {
245834,
245846,
},
["Umbral Flanking Immunity"] = {
245840,
},
["Caster Revamp - Warlock Ready"] = {
245841,
},
["Caster Revamp - Mage Ready"] = {
245843,
},
["Ticker Timer"] = {
245845,
},
["Cancel Ticker Timer"] = {
245847,
},
["Caster Revamp - Druid Ready"] = {
245848,
},
["Caster Revamp - Shaman Ready"] = {
245849,
},
["Launch Emerald Dragonshrine Quest"] = {
245850,
},
["Belly Smash"] = {
245852,
245855,
},
["Caster Revamp - Priest1 Ready"] = {
245853,
},
["Caster Revamp - Priest2 Ready"] = {
245854,
},
["Nightmare-Catcher"] = {
245863,
245865,
},
["Quest Launch: Fangcaller Sk'eth"] = {
245867,
},
["Dark Leap"] = {
245875,
245880,
245886,
273657,
273658,
324842,
324849,
1215313,
},
["Wreck of the Libation"] = {
245876,
245878,
},
["Devastator Blast"] = {
245879,
248395,
252097,
},
["Planetary Shift"] = {
245881,
245887,
249347,
},
["Exude Poison"] = {
245883,
},
["Electrocuting Strike"] = {
245884,
},
["The Libation's Landing - Abandon"] = {
245893,
},
["Fel Channel Omni"] = {
245899,
248706,
},
["Spectral Army of Norgannon"] = {
245904,
245906,
245908,
245909,
245910,
245921,
246366,
},
["Molten Remnants"] = {
245905,
245916,
},
["Wrought in Flame"] = {
245911,
},
["Flames On"] = {
245912,
},
["Insulated"] = {
245914,
},
["Point Jump"] = {
245925,
245929,
245974,
245976,
},
["Grand Strike"] = {
245932,
245936,
245986,
247155,
},
["Fury of Golganneth"] = {
245933,
246488,
246489,
246739,
246763,
246769,
246770,
246772,
258065,
260806,
},
["Kruul's Resolve"] = {
245941,
},
["Shoddy Parachute"] = {
245942,
245943,
},
["Broken Shore Nether Portal Daily [DNT]"] = {
245944,
},
["Rapid Decompression"] = {
245946,
245950,
245954,
},
["World Boss Damage Reduction"] = {
245948,
1308596,
1308726,
},
["Reckless Descent"] = {
245952,
},
["Summon Empowered Ember"] = {
245955,
245956,
245957,
},
["Empowered Ember Cosmetics"] = {
245958,
},
["Teleport Disconnected Highmountain Scenario Player"] = {
245959,
},
["Empowered Blazing Eruption"] = {
245960,
},
["[DNT] General Trigger 1 If Quest Complete"] = {
245961,
},
["Red Dragonshrine Gossip Complete"] = {
245962,
},
["Black Dragonshrine Gossip Complete"] = {
245963,
},
["Green Dragonshrine Gossip Complete"] = {
245964,
},
["Blue Dragonshrine Gossip Complete"] = {
245965,
},
["Dispel Illusion"] = {
245966,
312596,
312616,
312701,
312716,
315737,
321213,
321435,
351205,
},
["Rickety Plank"] = {
245968,
279979,
279980,
279982,
279985,
},
["Cup of Water"] = {
245972,
},
["Two Cups of Water"] = {
245975,
},
["Direct Runners"] = {
245979,
245980,
1279528,
},
["Hunted Phase Aura"] = {
245982,
},
["Dark Shroud"] = {
245985,
260237,
325476,
335141,
335142,
1282588,
},
["Shining Vigorously"] = {
245988,
},
["Scorching Blaze"] = {
245993,
245994,
245995,
246036,
},
["Arcane Orb Deflection"] = {
246005,
},
["From the Fel"] = {
246009,
},
["Arcane Orb Volleyball 1"] = {
246010,
},
["Arcane Orb Volleyball 2"] = {
246011,
},
["Restore Health"] = {
246012,
357514,
358106,
358107,
358108,
},
["Umbral Shroud Removal"] = {
246013,
},
["Summon Captured Loot"] = {
246015,
},
["Captured Loot Visual"] = {
246017,
246018,
246020,
},
["Broken Bottle"] = {
246021,
279087,
},
["8.0 Town Crier - Bell and Scroll"] = {
246022,
},
["Training Course - Ping Devilsaur"] = {
246024,
},
["Incontrovertible Truth"] = {
246025,
},
["Direhorn Combat Training - Immunity"] = {
246028,
},
["Crystal Matrix"] = {
246031,
},
["Spirit Rune"] = {
246033,
},
["Boulderfist"] = {
246035,
},
["[DNT] General Trigger 99"] = {
246040,
262416,
1244115,
},
["Generic - Instakill Self - Bloody"] = {
246041,
},
["Kill Credit Speak to Romuul"] = {
246044,
},
["Kill Credit Vindicator's Stone History"] = {
246045,
},
["Essence Consumption"] = {
246047,
247784,
273396,
},
["Sargeras' Blessing"] = {
246057,
},
["Eredar Spirit Death State"] = {
246059,
},
["Brawler's Purse - Splat"] = {
246061,
},
["Brawler's Purse - The Bear and the Lady Fair"] = {
246064,
},
["Brutal Wildlife"] = {
246066,
},
["Brawler's Purse - Big Badda Boom"] = {
246067,
},
["Brawler's Purse - Ty'thar"] = {
246068,
},
["Race Gate Fireworks"] = {
246069,
1279765,
},
["Finish Line Fireworks"] = {
246070,
},
["Brawler's Purse - Razorgrin"] = {
246071,
},
["Catastrophic Implosion"] = {
246075,
},
["Artillery Setup"] = {
246076,
},
["Summon Artillery"] = {
246078,
272111,
},
["Brawler's Purse - Grandpa Grumplefloot"] = {
246080,
},
["Applying Salve"] = {
246085,
376906,
431794,
1226636,
1238193,
},
["Power Word: Radiance (Sarah's Precast Missile Test)"] = {
246097,
},
["Felslate Anchor"] = {
246098,
247700,
},
["Brawler's Purse - Mecha-Bruce"] = {
246099,
},
["Brawler's Purse - Dippy & Doopy"] = {
246100,
},
["Reverse Ride ARTILLERY SPECIAL"] = {
246101,
},
["Ride Artillery"] = {
246102,
},
["Brawler's Purse - Ro-Shambo"] = {
246104,
},
["Brawler's Purse - Blingtron 3000"] = {
246106,
},
["Felslate Anchor - Cancel Aura"] = {
246107,
},
["Brawler's Purse - Mingus Diggs"] = {
246108,
},
["Hold Bouquet"] = {
246112,
},
["Naga Credit Dummy"] = {
246114,
},
["Bestial Rage"] = {
246116,
1277711,
},
["Brawler's Purse - Blind Hero"] = {
246119,
},
["Item - Hunter T20 Beast Mastery 2P Bonus Driver"] = {
246126,
},
["Deadly Whirl"] = {
246127,
},
["God Ray"] = {
246130,
},
["Null Palm"] = {
246133,
246134,
246135,
246136,
259980,
259982,
259984,
1268916,
},
["Beam Down"] = {
246141,
246866,
},
["Cover Spell - Delay Event"] = {
246142,
},
["Kill Credit - Event"] = {
246143,
},
["Stableing"] = {
246145,
},
["Empowered Portal: Nathreza"] = {
246154,
246157,
},
["Cluster Burst"] = {
246156,
},
["Felbat Swarm"] = {
246160,
},
["Gaze of Destruction"] = {
246161,
246162,
246171,
},
["Leyline Blitz"] = {
246169,
},
["Might of Argus"] = {
246172,
},
["Vile Wrath"] = {
246173,
},
["Haywire Crystal"] = {
246174,
246184,
},
["Fel Eruption Channel"] = {
246176,
},
["Teleport to Queen Azshara's Throne"] = {
246178,
},
["Ping Artillery - Cluster"] = {
246181,
},
["Goldtusk Visions"] = {
246186,
263442,
},
["Teleport to Kil'jaeden"] = {
246189,
},
["Deathnote Reaper"] = {
246191,
},
["Resonating Death Notes"] = {
246193,
},
["Ping Artillery - AP"] = {
246200,
},
["Load Ammo"] = {
246201,
246311,
},
["Azerite Empowered Shell"] = {
246203,
},
["Acidic Web"] = {
246208,
249211,
},
["Punishing Flame"] = {
246209,
},
["Curse of Death's Hold"] = {
246210,
},
["Shriek of the Graveborn"] = {
246211,
},
["Brawler's Purse - Klunk"] = {
246212,
},
["Holy Barrage"] = {
246213,
246214,
246219,
246254,
},
["Performance Echo"] = {
246215,
246216,
},
["Grobathan Credit Dummy"] = {
246217,
},
["Item - Mage T20 Arcane 4P Bonus"] = {
246225,
},
["Summon Water"] = {
246232,
},
["Alleria Wave Event Starter Conversation"] = {
246234,
},
["Exquisite Xavius Costume"] = {
246237,
},
["Naxxy Cosmetic"] = {
246238,
246239,
},
["Horse Tail Costume"] = {
246241,
},
["Horse Head Costume"] = {
246242,
},
["Infernal Tower 2"] = {
246252,
},
["Shinescale Fish"] = {
246253,
},
["Profit-O-Matic"] = {
246255,
248446,
259503,
259504,
301935,
},
["Argus Dungeon Wave Event Portal Visual Marker"] = {
246258,
},
["Ping Artillery - Default"] = {
246259,
},
["Frozen Burst"] = {
246265,
},
["Artillery - Switch to Seat 2"] = {
246268,
},
["Chromie Form"] = {
246269,
},
["Eternal Curse of Zem'lan"] = {
246270,
248425,
254366,
},
["Artillery - Switch to Seat 3"] = {
246271,
},
["Terror of Urok"] = {
246275,
},
["We're Under Attack!"] = {
246278,
246279,
246298,
246300,
246314,
248631,
248632,
248755,
248756,
},
["Wave Grog"] = {
246282,
},
["Zeb'ahari Cannons"] = {
246285,
},
["Hearthstation"] = {
246289,
246351,
},
["Deck-O-Matic"] = {
246290,
},
["Entropic Void"] = {
246291,
246295,
246299,
246306,
},
["Improved Card Pack"] = {
246292,
},
["Set Up Board"] = {
246293,
},
["Pack Up"] = {
246294,
},
["Fel Wrath"] = {
246296,
246297,
},
["Play Match"] = {
246308,
246343,
},
["Grim Wound"] = {
246312,
},
["Paraxis Artillery"] = {
246313,
246315,
248836,
252510,
},
["Poison Essence"] = {
246316,
},
["Negation Blade"] = {
246317,
252695,
},
["Soul Drain REMOVED"] = {
246320,
},
["Jinxed REMOVED"] = {
246322,
},
["AI Cast - Opening"] = {
246323,
},
["Entropic Force"] = {
246324,
246326,
},
["Curse of Shrinking"] = {
246325,
},
["Everlasting Dance Sticks"] = {
246327,
},
["Surge of Mists"] = {
246328,
},
["Swift Feet"] = {
246330,
},
["Nether Eruption"] = {
246340,
},
["Whisper all players"] = {
246342,
},
["Death of a Titan"] = {
246344,
},
["Owner Wins"] = {
246346,
},
["Guest Wins"] = {
246347,
},
["Kill Credit: Hakasi rescued"] = {
246349,
},
["Kill Credit: Mekaru rescued"] = {
246358,
},
["Kill Credit: Kinaki rescued"] = {
246359,
},
["Kill Credit: Nisha rescued"] = {
246361,
},
["Hunter's Sight (Hunter Found)"] = {
246363,
},
["Hunter's Sight"] = {
246364,
},
["Hunter's Sight (Hunter Missing)"] = {
246365,
},
["Rakera's Journal Page"] = {
246378,
},
["Break Web"] = {
246388,
328317,
},
["Toy Weapon Set"] = {
246407,
246413,
},
["Skeleton Sleep"] = {
246409,
},
["Eredun Scroll"] = {
246415,
},
["Fel Heart Bond"] = {
246421,
248011,
248019,
248022,
248023,
255222,
},
["The Perfect Gift"] = {
246422,
},
["Defiler's Guile"] = {
246423,
},
["Varimathras' Hunger"] = {
246424,
},
["Activate Bodyguard and Vindicator's Stone"] = {
246431,
},
["Warn Players of Fragment of Despair"] = {
246435,
249905,
},
["Throw Drumstick"] = {
246438,
},
["Volcano Camera Shake - 4 sec"] = {
246439,
},
["8.0 Wheelbarrow New Anim"] = {
246441,
},
["Activate Shortcut"] = {
246443,
},
["Spiderling Squish Aura"] = {
246448,
},
["Crackling Strike"] = {
246450,
274108,
},
["Ticker Leaves"] = {
246452,
},
["Q47599 Abandon"] = {
246453,
},
["Fueled by Torment"] = {
246454,
246455,
247141,
},
["Q 47597 Abandon"] = {
246456,
},
["Hand-Painted War Mask"] = {
246457,
},
["Summon Dread Reflection"] = {
246461,
},
["Command Dread Reflections"] = {
246463,
},
["Dread Torrent"] = {
246464,
406342,
406343,
406344,
},
["Dread Reflections"] = {
246466,
},
["Q47601 Accepted - NPC 1"] = {
246468,
},
["Q47601 Accepted - NPC 2"] = {
246469,
},
["Q47601 Accepted - NPC 3"] = {
246470,
},
["Void Slip"] = {
246476,
246478,
246483,
252698,
253206,
253207,
1232918,
1269137,
1269138,
1269139,
},
["Dump Auras - Current Complete"] = {
246477,
},
["Music"] = {
246479,
246750,
246767,
397477,
419584,
419588,
442606,
442607,
442608,
442609,
466941,
473880,
1223523,
1285130,
},
["Q47601 Accepted - NPC 4"] = {
246480,
},
["Q47601 Accepted - NPC 5"] = {
246484,
},
["Q47601 Accepted"] = {
246485,
247967,
247969,
247970,
247971,
},
["In a Versatile State"] = {
246487,
},
["Hardened Shell (Red Visual)"] = {
246491,
},
["Hardened Shell (Blue Visual)"] = {
246492,
},
["Hardened Shell (Green Visual)"] = {
246493,
},
["Activate Heartwell Target"] = {
246494,
},
["Image Cosmetics"] = {
246495,
},
["Flame State"] = {
246496,
},
["Initializing"] = {
246504,
},
["Reaver Spawn"] = {
246511,
},
["Nether Beacon"] = {
246514,
},
["Destroy 7ER Inn Medium"] = {
246515,
},
["Apocalypse Protocol"] = {
246516,
},
["Sabotaging - Summon Horde Researcher"] = {
246517,
},
["Sabotaging - Summon Alliance Surveyor"] = {
246518,
},
["Penitent"] = {
246519,
341421,
},
["Tortollan Guard Stance"] = {
246529,
},
["Move Feet"] = {
246546,
},
["Heavy Iron Plating"] = {
246547,
},
["Electrokinetic Defense Grid"] = {
246548,
},
["AI Warsong Gulch - Unit Has Flag AI Need Aura"] = {
246549,
},
["Experimental Alchemy Reagent"] = {
246551,
246553,
},
["Lightning Absorption Capsule"] = {
246554,
},
["Military Explosives"] = {
246556,
246557,
},
["Lesser Adrenaline Rush"] = {
246558,
},
["Patch Greeting"] = {
246565,
},
["AI Cast - Drinking"] = {
246577,
},
["Guitarist"] = {
246583,
},
["Bassist"] = {
246584,
},
["Drummer"] = {
246585,
350657,
},
["Vocals"] = {
246586,
},
["Skeleton Sleep On Spawn"] = {
246588,
},
["Reconstitute"] = {
246589,
},
["Void-Blades"] = {
246590,
},
["Focused Elements"] = {
246594,
},
["Light's Judgment"] = {
246595,
246596,
247308,
247427,
247985,
248091,
248149,
248150,
248152,
248185,
248186,
248408,
251465,
251483,
251986,
254807,
255647,
256893,
257588,
286550,
288652,
},
["Apocalypse Blast"] = {
246599,
246629,
246634,
250533,
251911,
},
["Entropic Mine Radius Cosmetic"] = {
246601,
},
["Skeletal Fade"] = {
246622,
},
["Ping Rune - Despawn"] = {
246627,
},
["Cancel All Auras"] = {
246628,
353819,
},
["We're Under Attack, Again!"] = {
246635,
246636,
246637,
248753,
248754,
},
["Field Evaluation - Abandon"] = {
246639,
},
["Endless Halls"] = {
246640,
247796,
},
["Dark Shard"] = {
246641,
246653,
254618,
254619,
419936,
},
["Down Below"] = {
246642,
},
["Void Tear Visual"] = {
246643,
},
["Prisoner's Pass"] = {
246644,
},
["Sethrak Empire"] = {
246647,
},
["Titanic Orb"] = {
246648,
},
["Chromie Scenario Timer Aura"] = {
246650,
},
["Titanic Explosion"] = {
246656,
},
["Annihilation Blast"] = {
246666,
303206,
},
["Gripping Void"] = {
246669,
246672,
246673,
246684,
},
["Teleport Players to Argus Vindicaar on Abandon"] = {
246683,
},
["Carrying Pumpkin"] = {
246693,
},
["Saurolisk Burst"] = {
246694,
},
["Summon Mobile Area Trigger (R to L)"] = {
246695,
},
["Caster Revamp - Cast Race"] = {
246696,
},
["Negating Brand"] = {
246697,
},
["Carrying Carrots"] = {
246699,
},
["Laser Field - Area Trigger Visual"] = {
246700,
},
["Carrying Turnips"] = {
246703,
},
["Summon Light Shield"] = {
246709,
248515,
},
["Something Potent"] = {
246710,
},
["Cora's Rocket Pack"] = {
246712,
246716,
247445,
},
["Dunewing Burst"] = {
246713,
},
["Summon Mobile Area Trigger (L to R)"] = {
246718,
},
["Blast Off! DNT"] = {
246720,
},
["Summon Mobile Area Trigger (F to B)"] = {
246721,
},
["Rocket Grenades"] = {
246722,
246723,
},
["Something Rumbling"] = {
246725,
},
["Rocket Pack Return"] = {
246727,
255387,
},
["Summon Mobile Area Trigger (B to F)"] = {
246728,
},
["Hangover Fixer"] = {
246730,
},
["Item - Shaman T20 Restoration 2P Bonus Dummy Crit Marker"] = {
246733,
},
["Collecting Artifact"] = {
246734,
},
["King Rastakhan"] = {
246736,
246737,
},
["Carrying Yak Meat"] = {
246738,
291074,
},
["Carry Water"] = {
246740,
},
["South Rocks Phase"] = {
246741,
},
["North Rocks Phase"] = {
246742,
},
["East Rocks Phase"] = {
246743,
},
["West Rocks Phase"] = {
246744,
},
["Purifiier"] = {
246745,
},
["Diabolic Bomb"] = {
246746,
246754,
246779,
248214,
},
["Stabilized Essence"] = {
246747,
},
["Critically Amped Up"] = {
246749,
},
["Piercing Anguish"] = {
246751,
},
["Arcane Death Ball"] = {
246752,
},
["Edge of Oblivion"] = {
246765,
336037,
},
["Adrenaline is Pumping"] = {
246766,
},
["Arise Rastakhan"] = {
246768,
246781,
246782,
},
["Spirit Rain"] = {
246771,
},
["Chaos Mind"] = {
246774,
},
["Orb of Deflection"] = {
246775,
},
["Smaller Bloody Explosion"] = {
246777,
246838,
258108,
},
["Ping Start Rune"] = {
246778,
},
["Direct Runners Dance"] = {
246780,
},
["Disable Wards"] = {
246783,
},
["Light Snow"] = {
246784,
281429,
},
["Door Visual"] = {
246786,
332242,
333058,
},
["Cosmetic Flies"] = {
246790,
},
["Heavy Snow"] = {
246791,
},
["Ruiner"] = {
246793,
246798,
246833,
246840,
255617,
},
["Light Ash"] = {
246796,
},
["Heavy Ash"] = {
246797,
},
["Item - Warrior T20 Arms 2P Bonus Target Finder"] = {
246799,
},
["Location"] = {
246803,
},
["Throw Sphere"] = {
246809,
363403,
},
["Juggle Sphere (Other, Slow)"] = {
246810,
},
["Juggle Sphere (Other, Medium)"] = {
246811,
},
["Juggle Sphere (Other, Fast)"] = {
246812,
},
["Sphere Toss (Shadow), Fast"] = {
246813,
},
["Sphere Toss (Shadow), Medium"] = {
246814,
},
["Sphere Toss (Shadow), Slow"] = {
246815,
},
["Sphere Toss (Shadow), Self"] = {
246816,
},
["Juggle Sphere (Self)"] = {
246817,
},
["Timewarped Badges"] = {
246818,
},
["Chromie Reputation"] = {
246819,
246827,
246828,
},
["Scene: Out Like Flynn Jailbreak"] = {
246821,
},
["Juggle Sphere (Catch)"] = {
246823,
},
["Warfronts Prototype - Troops Spawner"] = {
246825,
},
["Fangs of the Bronze"] = {
246830,
},
["Hide of the Bronze"] = {
246831,
},
["Wings of the Bronze"] = {
246832,
},
["Favor of the Bronze"] = {
246835,
},
["Priest Rescue"] = {
246842,
},
["Splashy Drowning"] = {
246844,
},
["Capturing Location"] = {
246845,
246979,
246986,
246993,
247010,
},
["Luring Destruction"] = {
246848,
247159,
},
["Move Alleria Area Trigger"] = {
246858,
},
["Wave Rift Missile"] = {
246859,
246860,
246861,
1262304,
1266430,
},
["Direct Runners Dance (Left Hand)"] = {
246862,
},
["Direct Runners (Left Hand)"] = {
246864,
},
["Raising..."] = {
246868,
246877,
},
["Juggle Sphere (Missed, Explosion Visual)"] = {
246873,
},
["Tormented Spirit Emerge"] = {
246875,
},
["Saprish Calls in Reinforcements 01"] = {
246876,
},
["Saprish Calls in Reinforcements 02"] = {
246878,
},
["Saprish Calls in Reinforcements 03"] = {
246879,
},
["Saprish Appears"] = {
246880,
},
["Mindcraft"] = {
246882,
},
["Ice Wall Explosion"] = {
246883,
},
["Legion Ship - Large"] = {
246885,
},
["Chaotic Rift"] = {
246887,
246898,
302256,
350394,
},
["Trigger Nearby Rounds"] = {
246894,
260105,
},
["Volatile Devastator Rounds"] = {
246895,
},
["Activate Spotlights"] = {
246899,
},
["Dark Outbreak"] = {
246900,
},
["Create Ground Target"] = {
246901,
},
["Ancient Binding"] = {
246902,
},
["Draw Flames"] = {
246903,
},
["Smoldering Rend"] = {
246904,
289355,
},
["Channel Spotlight Ground Target"] = {
246905,
},
["Inside Rift Boundary"] = {
246906,
},
["Cursed"] = {
246908,
246932,
247182,
248423,
248917,
258625,
262911,
262912,
278677,
288023,
1283470,
1283474,
1309980,
},
["Binding: Xoroth"] = {
246911,
},
["Calcified Axe"] = {
246912,
246914,
},
["Void Phased"] = {
246913,
},
["Fade to Black - 2 Seconds - Client Scene"] = {
246915,
},
["Ruptured Binding"] = {
246916,
246927,
246930,
},
["Haywire Decimation"] = {
246919,
246920,
},
["Kevin's Test Spell"] = {
246921,
},
["Void Containment"] = {
246922,
},
["Eyecraft"] = {
246924,
},
["Binding: Rancora"] = {
246925,
},
["Binding: Nathreza"] = {
246929,
},
["Maintain Summon: Flynn Prison Escape"] = {
246931,
},
["Summon Flynn Guardian"] = {
246933,
255486,
},
["Open Lock - Current Target"] = {
246934,
280003,
},
["Teleport to Neltharion Back Entrance"] = {
246936,
},
["Teleport Neltharion Back Entrance"] = {
246937,
},
["Wave Event - Upper Nether Gate"] = {
246953,
},
["Wave Event - Lower Nether Gate"] = {
246954,
},
["Wave Event - Lower Void Breach"] = {
246955,
},
["Wave Event - Upper Void Breach"] = {
246956,
},
["Wave Event - Ruined Overlook"] = {
246957,
},
["Wave Event - Template Foundation"] = {
246958,
},
["Dreaded Haste"] = {
246962,
},
["Vile Thorns"] = {
246966,
247008,
},
["Urok Devour"] = {
246967,
},
["Glyph of Floating Shards"] = {
246972,
246984,
},
["Sacred Judgment"] = {
246973,
253806,
},
["Glyph of Ember Shards"] = {
246975,
246982,
},
["Warn the Tribes Kill Credit"] = {
246977,
},
["Time Dragon Port In"] = {
246980,
},
["Ember Shards"] = {
246981,
},
["Floating Shards"] = {
246983,
},
["Fel Wounds"] = {
246989,
},
["Larry Test Shake"] = {
246991,
},
["Huge Impact"] = {
246994,
},
["Master of Ghouls"] = {
246995,
},
["Glyph of Fel-Touched Shards"] = {
246997,
246999,
},
["Fel-Touched Shards"] = {
246998,
},
["Summon TEST"] = {
247000,
},
["Exploding"] = {
247002,
247003,
266471,
285993,
286029,
},
["The Race Must Go On!"] = {
247005,
},
["Caster Revamp - Cast Shaman"] = {
247011,
},
["Caster Revamp - Cast Mage"] = {
247013,
},
["Caster Revamp - Cast Druid"] = {
247015,
},
["Caster Revamp - Cast Priest"] = {
247016,
},
["Keepsake Box"] = {
247020,
247021,
247022,
247023,
247024,
247025,
},
["Caster Revamp - Cast Priest Forward"] = {
247029,
},
["Phase Aura"] = {
247030,
},
["Accept TH"] = {
247035,
247132,
249010,
249018,
249022,
249025,
249026,
249028,
249030,
249032,
249034,
249036,
249038,
249040,
249042,
249988,
250125,
253441,
253444,
253446,
253449,
253451,
253453,
253456,
253458,
253460,
253462,
253464,
253466,
253468,
253470,
253472,
253474,
253476,
253478,
253480,
253482,
253484,
253486,
253488,
253490,
253492,
263435,
263452,
263566,
263660,
263752,
263797,
264273,
264283,
264393,
265158,
265325,
265340,
265425,
265604,
266046,
267121,
268921,
269080,
269577,
270181,
270204,
270249,
270251,
270257,
270260,
270262,
270550,
270552,
270554,
270556,
286003,
},
["Complete TH"] = {
247036,
247134,
249011,
249019,
249023,
249024,
249027,
249029,
249031,
249033,
249035,
249037,
249039,
249041,
249043,
250126,
253442,
253445,
253447,
253450,
253452,
253454,
253455,
253457,
253459,
253461,
253463,
253465,
253467,
253469,
253471,
253473,
253475,
253477,
253479,
253481,
253483,
253485,
253487,
253489,
253491,
263437,
263454,
263567,
263661,
263754,
263826,
264274,
264284,
264395,
265159,
265328,
265343,
265426,
265607,
266048,
268922,
269082,
269578,
270182,
270206,
270250,
270252,
270259,
270261,
270263,
270551,
270553,
270555,
270558,
},
["Caster Revamp - Cast Warlock"] = {
247037,
},
["Maddened Frenzy"] = {
247038,
},
["Frost Familiar"] = {
247042,
257933,
},
["Getaway Boat Interact"] = {
247045,
},
["Ghost State V2 (Purple)"] = {
247046,
},
["Carrying Bomb"] = {
247050,
454619,
1279688,
},
["Arming Bomb"] = {
247056,
},
["Reverse Cast Threat"] = {
247058,
},
["Brimstone Beacon"] = {
247063,
},
["Exploding!"] = {
247068,
},
["Enter Rift"] = {
247069,
},
["Pick Me Up!"] = {
247072,
247080,
},
["Empowered Flame Rend"] = {
247079,
255058,
},
["Spew Goblin"] = {
247081,
},
["Chromie - Player Periodic Aura"] = {
247086,
},
["Dragon Crash Passive"] = {
247089,
247090,
},
["Catalyzed"] = {
247091,
},
["Accelerated Aggression Passive"] = {
247092,
},
["Dragon's Determination Passive"] = {
247093,
},
["Fortuitous"] = {
247094,
247689,
},
["Teleport from Rift"] = {
247095,
247203,
247234,
},
["Rapid Recovery Passive"] = {
247096,
247097,
},
["Cannonfire"] = {
247098,
247775,
280587,
},
["Insight Passive"] = {
247101,
},
["Time Stop Passive"] = {
247102,
247103,
},
["Acceleration Passive"] = {
247104,
247105,
},
["Manipulate Time Passive"] = {
247107,
},
["Infinite Velocity"] = {
247108,
247110,
},
["Summon Yak Meat"] = {
247109,
},
["Blessing of the Bronze Dragonflight Passive"] = {
247111,
},
["Spear of Death"] = {
247119,
},
["Sneaky Marmot"] = {
247123,
},
["Time Stopped"] = {
247125,
248586,
},
["Manipulate Time"] = {
247128,
},
["Provisioning Azeroth"] = {
247129,
},
["Create Crystal + Kill Credit"] = {
247137,
},
["Dark Hatchet"] = {
247138,
},
["Communed"] = {
247139,
},
["First Ever Chronoshard Complete"] = {
247144,
},
["Soul Reveal"] = {
247148,
},
["Ambient Scene - Frog Lair"] = {
247150,
},
["Obtain Key"] = {
247151,
},
["Obtain Beacon"] = {
247152,
},
["Obtain Moonstone"] = {
247153,
},
["Obtain Documents"] = {
247154,
},
["Burn Flag"] = {
247156,
},
["Jobber Kill Credit"] = {
247160,
},
["Anchoring Crystal Kill Credit"] = {
247161,
},
["Corpse Dissolve"] = {
247163,
},
["Rift Closing Conversation"] = {
247164,
},
["Exit Camera Shake Periodic"] = {
247165,
247166,
},
["Cosmetic Rift Closing Missile"] = {
247168,
},
["Spotlight Ground Bunny"] = {
247170,
},
["Hammer Placed"] = {
247171,
},
["Tears Placed"] = {
247172,
},
["Tidestone Placed"] = {
247173,
},
["Brutish Charge"] = {
247183,
247186,
},
["Hold Utensils"] = {
247184,
247185,
},
["8.0 Blowdart Anim Replacement"] = {
247187,
},
["Reclaiming Shalamayne"] = {
247188,
},
["Kil'Jaeden's Assault"] = {
247190,
},
["Surviving Kalimdor"] = {
247191,
},
["Opening the Tomb"] = {
247192,
},
["Potion of Monstrous Growth"] = {
247193,
},
["Confronting the Deceiver"] = {
247194,
},
["Potionmaster"] = {
247198,
},
["Hanzabu's Exit"] = {
247199,
},
["Hanzabu's Exit Remove"] = {
247200,
},
["Overload Trap"] = {
247206,
},
["Walking Kalimdor with the Earthmother"] = {
247212,
},
["Blood Troll Army Scene"] = {
247216,
},
["Raging Strike"] = {
247218,
1251714,
},
["Blighthead Slack-Jaw Mask"] = {
247219,
},
["Blighthead Mohawk Mask"] = {
247220,
},
["Blighthead Romero Mask"] = {
247221,
},
["Blighthead Electric Beehive Mask"] = {
247222,
},
["Blighthead Grim Smile Mask"] = {
247223,
},
["Blighthead Bitter Wounds Mask"] = {
247224,
},
["Devlynn Styx Mask"] = {
247225,
},
["Empty Mind"] = {
247226,
},
["The Azeroth Campaign"] = {
247227,
},
["Getaway Boat Conversation 01"] = {
247230,
},
["Legion Scout Ship"] = {
247233,
250380,
},
["Spotted by the Legion"] = {
247235,
},
["Achievement Summon"] = {
247238,
},
["Dire Beast: Frog"] = {
247242,
},
["Near Camp"] = {
247243,
247906,
},
["Kate's test spell"] = {
247248,
},
["Pressure Point"] = {
247255,
278577,
337482,
393053,
},
["Volatile Vials"] = {
247257,
247283,
247307,
},
["Hatch Mythic Egg Cover"] = {
247258,
},
["Summoning..."] = {
247259,
},
["[DNT] Reverse Cast Ride Seat 1 (Mutumba)"] = {
247263,
},
["Back to Work"] = {
247266,
247296,
247298,
247300,
248389,
248392,
248394,
248707,
248711,
248718,
256100,
257504,
259061,
},
["Walk"] = {
247268,
248454,
322703,
348309,
398149,
1220994,
1231458,
1247949,
1248469,
1249458,
1329899,
},
["Scene: Out Like Flynn Getaway Boat"] = {
247271,
281331,
},
["Getaway Boat Conversation 02"] = {
247275,
},
["Opening..."] = {
247277,
257819,
311691,
311692,
311716,
382212,
},
["Miniboss Kill Credit"] = {
247278,
},
["Warn Players of Missed Unchecked Rage"] = {
247281,
},
["Summon Turalyon"] = {
247282,
},
["Ambusher Swipe"] = {
247284,
},
["Maintain Summon"] = {
247287,
284103,
307986,
307991,
307993,
307995,
307997,
307999,
317523,
},
["Rear"] = {
247291,
},
["Creeping Sludge"] = {
247292,
247306,
},
["Summon Kimbul Visual"] = {
247293,
247304,
},
["Ooze Covered Skull"] = {
247294,
},
["Ooze Covered Knife"] = {
247301,
},
["Ooze Covered Bone"] = {
247302,
},
["Ancient Mojo"] = {
247309,
},
["Vunanju Summon Visual"] = {
247311,
},
["Kill Credit Search Arcatraz"] = {
247313,
},
["Absorb Avoidable Damage"] = {
247317,
},
["Red Orb"] = {
247321,
},
["Blue Orb"] = {
247322,
},
["Yellow Orb"] = {
247323,
},
["Purple Orb"] = {
247324,
},
["Green Orb"] = {
247326,
},
["Canter"] = {
247327,
248455,
},
["Cursed Beasts"] = {
247328,
},
["Summon Ur'zul"] = {
247329,
247374,
252303,
252458,
268001,
},
["Blue Rune"] = {
247331,
},
["Red Rune"] = {
247333,
},
["Yellow Rune"] = {
247334,
},
["Purple Rune"] = {
247335,
},
["Green Rune"] = {
247336,
},
["Red Orb Phase"] = {
247338,
},
["Blue Orb Phase"] = {
247339,
},
["Green Orb Phase"] = {
247340,
},
["Purple Orb Phase"] = {
247341,
},
["Yellow Orb Phase"] = {
247342,
},
["Red Rune Phase"] = {
247343,
},
["Blue Rune Phase"] = {
247344,
},
["Green Rune Phase"] = {
247345,
},
["Purple Rune Phase"] = {
247346,
},
["Yellow Rune Phase"] = {
247347,
},
["Teleport To Final Room"] = {
247348,
},
["Main Room North"] = {
247350,
},
["Main Room South"] = {
247351,
},
["Main Room East"] = {
247352,
},
["Main Room West"] = {
247353,
},
["Beat Da Drums"] = {
247356,
247359,
247538,
247562,
},
["Unleash Chronoshard"] = {
247357,
247364,
247365,
247366,
},
["Teleport: Conservatory of the Arcane"] = {
247363,
},
["Pulse Grenade"] = {
247373,
247375,
247376,
247381,
247386,
247388,
247397,
247668,
247681,
248223,
250002,
},
["Seal Stasis Door"] = {
247377,
},
["Static Blast"] = {
247378,
},
["Slumbering Gasp"] = {
247379,
247382,
247389,
},
["Dreadtick Infect"] = {
247383,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Empowered Pulse Grenade"] = {
247390,
247398,
247400,
248068,
248154,
248155,
248156,
250006,
250007,
250009,
},
["Spear Stabbed"] = {
247394,
},
["Interrogating"] = {
247396,
1282106,
},
["Permanent Feign Death (Submerged Anim)"] = {
247399,
},
["Scorching Presence"] = {
247401,
247411,
},
["Lucid Nightmare"] = {
247402,
},
["Show Chronoportals POI"] = {
247405,
},
["Hyjal Clear"] = {
247406,
},
["Stratholme Clear"] = {
247407,
},
["Well of Eternity Clear"] = {
247408,
},
["Citadel"] = {
247434,
},
["Randall's Boat"] = {
247435,
},
["Nausea"] = {
247441,
},
["Grotesque Spawn"] = {
247443,
247447,
247497,
247498,
247499,
},
["Active Coil"] = {
247446,
},
["Darkmoon Dirigible"] = {
247448,
},
["Blight Gas"] = {
247450,
247569,
249013,
282199,
282242,
282614,
},
["Mining Monkey"] = {
247452,
},
["Captain's Hat"] = {
247462,
},
["[DNT] Summon Frog Loa for Death Ritual"] = {
247470,
},
["Stealing Hat"] = {
247471,
},
["Seafaring Hat"] = {
247472,
},
["Dig Rat"] = {
247474,
},
["Return to the Frogs"] = {
247475,
247478,
247482,
},
["Complete"] = {
247476,
287862,
290379,
290382,
290384,
290386,
290388,
290390,
1286799,
1286803,
1290785,
1290786,
1298544,
1299083,
},
["Xenedar"] = {
247479,
},
["Jostling"] = {
247481,
},
["Tigereye Brew"] = {
247483,
248643,
248646,
248689,
1261703,
1261724,
1261844,
1261849,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 01"] = {
247484,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 02"] = {
247485,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 03"] = {
247486,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 04"] = {
247487,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 01"] = {
247488,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 02"] = {
247489,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 03"] = {
247490,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 04"] = {
247491,
},
["Sow"] = {
247495,
247577,
259857,
259859,
259861,
337577,
340814,
341124,
345428,
345433,
345684,
},
["Clear Threat"] = {
247500,
248097,
267725,
395114,
},
["Clear My Threat"] = {
247501,
247504,
354207,
},
["Placing Incense"] = {
247502,
261418,
267183,
},
["Soul of the Archdruid"] = {
247503,
247505,
247506,
247507,
247508,
},
["Set Up Mortar"] = {
247514,
},
["Heart Breaker"] = {
247517,
449447,
},
["Soul of the Deathlord"] = {
247518,
247523,
247524,
247525,
},
["Make Bounds"] = {
247519,
},
["Soul of the Slayer"] = {
247520,
247521,
247786,
},
["Summoning Book"] = {
247522,
},
["Dump Auras Lite"] = {
247527,
},
["Summon Taelia Guardian"] = {
247528,
265766,
277352,
},
["Soul of the Huntmaster"] = {
247529,
247530,
247531,
247533,
},
["Maintain Summon: Taelia Hub Tour"] = {
247532,
},
["Beat Da Drums - Drum Beat"] = {
247539,
},
["Void Elf"] = {
247541,
262062,
},
["Entangling Bark"] = {
247543,
},
["Rastakhan Vision"] = {
247545,
},
["Beguiling Charm"] = {
247549,
247551,
},
["Sleep Canister"] = {
247552,
254244,
255029,
257196,
},
["Soul of the Archmage"] = {
247553,
247554,
247555,
247556,
},
["Soul of the Grandmaster"] = {
247558,
247559,
247560,
247561,
},
["Slumber Gas"] = {
247565,
},
["Soul of the Highlord"] = {
247566,
247578,
247579,
247580,
},
["Activating Totems"] = {
247581,
247789,
247790,
},
["Hub Tour Conversation 01"] = {
247583,
},
["Seeds of Chaos"] = {
247585,
247586,
247588,
247589,
247592,
},
["Soul of the High Priest"] = {
247591,
247593,
247594,
247595,
},
["Soul of the Farseer"] = {
247598,
247600,
247601,
247602,
},
["Soul of the Netherlord"] = {
247603,
247605,
247607,
247608,
},
["Check For Miners"] = {
247606,
},
["Soul of the Battlelord"] = {
247610,
247611,
247612,
247618,
},
["Vantus Rune: Antorus, the Burning Throne"] = {
247614,
247615,
247616,
247617,
},
["Lightblood Elixir"] = {
247619,
247620,
247622,
247625,
252258,
},
["Debug Wave Portal Teleport"] = {
247626,
},
["Ensemble: Chronoscryer's Finery"] = {
247627,
},
["Ensemble: Riftscarred Vestments"] = {
247628,
},
["Ensemble: Epoch Sentinel's Mail"] = {
247629,
},
["Ensemble: Timewarden's Plate"] = {
247630,
},
["Death Field"] = {
247632,
247635,
},
["Eredar Spirit Death State (Large)"] = {
247636,
},
["Ferry Dock Objective Complete"] = {
247639,
},
["Ashvane Disguise"] = {
247642,
247648,
266248,
266466,
},
["Volatile Rift"] = {
247643,
},
["Shadow of Azeroth"] = {
247647,
},
["Subdue and Capture"] = {
247651,
},
["Hub Tour Conversation 02"] = {
247652,
},
["Lethal Force"] = {
247653,
355479,
355480,
355487,
},
["Create Legion Portal"] = {
247654,
},
["Hub Tour Conversation 03"] = {
247655,
},
["Blood Troll Cannibalize"] = {
247656,
},
["General Trigger 1 to Spider"] = {
247660,
},
["Charred Boulder Spawn"] = {
247661,
},
["Hub Tour Conversation 00"] = {
247663,
},
["Play Song"] = {
247666,
308656,
},
["End Song"] = {
247667,
},
["Hub Tour Conversation Ferry"] = {
247669,
},
["Create Rift Foozle"] = {
247670,
},
["Rift Completion Tracking"] = {
247671,
},
["Upgrade Rift Foozle"] = {
247672,
},
["Aura of Reckoning"] = {
247675,
},
["Deadly Wail"] = {
247678,
},
["Blood Troll Eating Bone"] = {
247682,
},
["Tears of the Naaru"] = {
247686,
247688,
247690,
247691,
},
["Keepsake Continuum"] = {
247692,
247693,
},
["Astral Alchemist Stone"] = {
247694,
247695,
247696,
247697,
},
["Transmute: Primal Sargerite"] = {
247701,
},
["Faith's Fetters"] = {
247702,
247730,
},
["Charged Blasts"] = {
247704,
247707,
247711,
247716,
247727,
248254,
248968,
257197,
},
["Over the Shoulder"] = {
247705,
},
["Client Scene"] = {
247706,
250914,
255921,
255979,
257835,
260407,
261530,
261637,
261852,
261853,
262196,
265706,
268649,
268650,
268732,
271136,
271528,
271529,
274083,
274084,
278754,
279529,
281026,
281694,
281963,
290404,
292173,
298180,
398147,
398148,
},
["Empyrial Breastplate"] = {
247710,
247713,
247714,
248870,
},
["Gravitational Reduction Slippers"] = {
247717,
247732,
},
["Gravitational Reduction Slippers - Jump"] = {
247719,
247720,
247721,
247722,
247723,
247724,
247725,
247726,
247728,
247729,
},
["Aura of the Devout"] = {
247735,
},
["Blessing of the Devout"] = {
247736,
},
["Create Nightmare-Catcher"] = {
247738,
},
["Alterac Valley Mob Scaling Aura"] = {
247743,
307483,
},
["Wormhole Generator: Argus"] = {
247744,
},
["Arrive in Andorhal Conversation B"] = {
247747,
},
["Bank Objective Complete"] = {
247748,
},
["Hub Tour Conversation Bank"] = {
247749,
},
["Empyrial Cosmic Crown"] = {
247751,
247754,
247755,
},
["Flight Master Objective Complete"] = {
247752,
},
["Hub Tour Conversation Flight Master"] = {
247753,
},
["Empyrial Deep Crown"] = {
247756,
247757,
247758,
},
["Run for Gnomeregan"] = {
247759,
247768,
},
["Mass Prospect Empyrium"] = {
247761,
},
["Empyrial Elemental Crown"] = {
247762,
247763,
247764,
},
["Empyrial Titan Crown"] = {
247765,
247766,
247767,
},
["Chrono Charisma"] = {
247769,
247770,
},
["Deadly Deep Chemirine"] = {
247771,
},
["Quick Lightsphene"] = {
247772,
},
["Masterful Argulite"] = {
247773,
},
["Versatile Labradorite"] = {
247774,
},
["Lingering Aether"] = {
247788,
},
["Release Devilsaur"] = {
247794,
},
["Frog Talk 1"] = {
247797,
},
["Absorb Avoidable Damage (Raid)"] = {
247798,
},
["Cancel Absorb Avoidable Damage (Raid)"] = {
247799,
},
["Fiendish Shoulderguards"] = {
247800,
247801,
247802,
},
["Fiendish Spaulders"] = {
247803,
247804,
247805,
},
["Frog Talk 2"] = {
247806,
},
["Lightweave Breeches"] = {
247807,
247808,
247809,
},
["Frog Talk Complete"] = {
247810,
},
["Shoak Stabbed"] = {
247811,
},
["Astral Glory"] = {
247812,
247813,
247814,
247827,
},
["Herbalism Technique: Astral Glory (Rank 1)"] = {
247815,
},
["Herbalism Technique: Astral Glory (Rank 2)"] = {
247817,
},
["Herbalism Technique: Astral Glory (Rank 3)"] = {
247818,
},
["Crowd Cheer"] = {
247821,
1279763,
1279764,
1279768,
1279769,
},
["SkyJump"] = {
247825,
247832,
247865,
247953,
319738,
319741,
319746,
355017,
},
["Enter Tavern Objective Complete"] = {
247828,
},
["Summon Greater Rift Warden"] = {
247831,
},
["Astral Glory - Heal Effect"] = {
247833,
},
["Void Bound"] = {
247835,
434402,
440456,
},
["Argus Dungeon Portal Visual"] = {
247840,
},
["Fiendish Leather"] = {
247842,
247843,
247844,
},
["Skinning Technique: Fiendish Leather (Rank 1)"] = {
247845,
},
["Skinning Technique: Fiendish Leather (Rank 2)"] = {
247846,
},
["Skinning Technique: Fiendish Leather (Rank 3)"] = {
247847,
},
["Empyrium Deposit"] = {
247848,
247849,
247850,
},
["Empyrium Seam"] = {
247851,
247852,
247853,
},
["Mining Technique: Empyrium Deposit"] = {
247854,
247855,
247856,
},
["Mining Technique: Empyrium Seam"] = {
247857,
247858,
247859,
},
["Warrior Skyjumped"] = {
247860,
},
["Mass Mill Astral Glory"] = {
247861,
},
["Recipe: Mass Mill Astral Glory"] = {
247862,
},
["Cosmetic Blood Channel"] = {
247863,
},
["Blood Torture"] = {
247864,
},
["Set Health % (Uses Override Points) (No Health Regen)"] = {
247866,
},
["Check for Unbound Rifts/Cast Dark Torrent"] = {
247870,
},
["Examining..."] = {
247874,
251293,
263729,
303574,
371783,
429832,
},
["Assemble Cooking Recipe"] = {
247875,
},
["Crab Trap"] = {
247876,
247882,
394272,
},
["Void Sever"] = {
247878,
},
["Empower Familiar"] = {
247879,
},
["Capture Point"] = {
247883,
247884,
},
["Teleport to Obsidian Dragonshrine"] = {
247885,
},
["Teleport to Azure Dragonshrine"] = {
247887,
},
["Dance of Mists"] = {
247891,
},
["Hub Tour Conversation Inn"] = {
247894,
},
["Summon Kaja"] = {
247900,
256629,
258379,
},
["Smoldering Blast"] = {
247901,
247908,
},
["Summon Waning Voids"] = {
247909,
},
["Islands Health And Damage Increase"] = {
247910,
},
["Weapons"] = {
247917,
247922,
247928,
},
["Shield Summoner"] = {
247919,
},
["Lura Phase Picker"] = {
247920,
},
["Umbral Cadence"] = {
247930,
},
["Play Scene - Goroth Intro"] = {
247931,
},
["Adventuring Destinations of Kalimdor"] = {
247933,
},
["Eastern Kingdoms Travel Guide"] = {
247936,
},
["Void Decimation Scene"] = {
247942,
},
["Sorrow Shock"] = {
247948,
},
["Rift Teleport"] = {
247950,
247951,
250466,
251190,
251210,
251213,
251215,
251222,
251226,
251594,
251595,
251674,
251675,
251676,
251677,
251678,
255190,
255214,
255215,
255216,
255217,
255218,
},
["Jal'aya Cannibalize"] = {
247952,
},
["Blastwire"] = {
247955,
247962,
248237,
},
["Accept"] = {
247958,
253289,
287861,
290380,
290381,
290383,
290385,
290387,
290389,
306519,
395768,
395773,
395775,
395776,
395777,
395778,
395779,
395780,
397890,
397894,
397902,
397905,
424007,
424011,
424017,
424021,
},
["Lightforged Dissolve In"] = {
247963,
359006,
},
["Pull Object"] = {
247965,
},
["Q47601 - Newt maintain"] = {
247968,
},
["Ping Area"] = {
247972,
253944,
254142,
254145,
256030,
256601,
265155,
},
["Choice: Highmountain Tauren"] = {
247978,
},
["Choice: Nightborne"] = {
247980,
},
["Conversation: Randall Moves"] = {
247981,
},
["Choose Ally"] = {
247982,
251726,
},
["Kill Credit: Warguard Rakera"] = {
247986,
248498,
},
["Lightforged Beacon Departure"] = {
247987,
},
["Here Piggy"] = {
247991,
},
["Mogu  Rune"] = {
248007,
248126,
},
["Mana-Cloaked Choker"] = {
248012,
},
["Glitzy Mana-Chain"] = {
248013,
},
["Manaforged Worry-Chain"] = {
248014,
},
["Elegant Manabraid"] = {
248015,
},
["Locket of Magical Memories"] = {
248016,
},
["Subtle Chronometer"] = {
248017,
},
["Managraphic Card"] = {
248018,
},
["Chromie Leash/Teleporter"] = {
248024,
},
["Summon Bronze Proto-Whelp"] = {
248025,
},
["Verdant Sphere Expertise"] = {
248026,
},
["Smoldering Heart"] = {
248029,
},
["Chameleon Song"] = {
248034,
},
["Doorway to Nowhere"] = {
248035,
},
["Fire in the Deep"] = {
248036,
},
["Inner Hallation"] = {
248037,
},
["Tortaka Spirit Aura"] = {
248038,
},
["Stormstout's Last Gasp"] = {
248044,
},
["Purging Protocol"] = {
248048,
248061,
258020,
258021,
259493,
350534,
352538,
354742,
456948,
456952,
456956,
456986,
},
["Essence Split"] = {
248049,
248232,
266067,
266068,
266069,
266080,
},
["War-Adept Essence Visual"] = {
248052,
},
["Igneous Shell"] = {
248053,
453493,
},
["Blessing of Pa'ku"] = {
248054,
259241,
},
["Dark Advance"] = {
248055,
248057,
248059,
248060,
254598,
254600,
},
["8.0 Wheelbarrow New Anim (Vehicle)"] = {
248056,
},
["Flynn's Pistol"] = {
248062,
248082,
248115,
274574,
420187,
},
["Blessing of Torcali"] = {
248063,
},
["Rifts Exit Point Storage"] = {
248064,
},
["Soulflayer's Corruption"] = {
248066,
},
["Grand Swing"] = {
248067,
248071,
254601,
},
["Empowered Shrapnel Blast"] = {
248070,
248076,
248077,
248079,
248080,
248094,
248309,
},
["Chaos Theory"] = {
248072,
337551,
389687,
390195,
},
["Oblivion's Embrace"] = {
248074,
},
["Deactivate Heartwell"] = {
248078,
},
["Behemoth Headdress"] = {
248081,
},
["Fury of Nature"] = {
248083,
248521,
248522,
370695,
370701,
370704,
},
["Parsel's Tongue"] = {
248084,
248085,
},
["Blessing of Gonk"] = {
248086,
},
["Celerity of the Windrunners"] = {
248087,
248088,
281297,
},
["Unseen Predator's Cloak"] = {
248089,
248212,
},
["Barrel Visual"] = {
248090,
},
["King of the Pits"] = {
248092,
},
["Nether Summoning"] = {
248093,
},
["Summon Melee Lieutenant"] = {
248095,
},
["Summon Caster Lieutenant"] = {
248096,
},
["Arcane Barrage Procs Arcane Orb"] = {
248098,
},
["Contained Infernal Core"] = {
248099,
248146,
},
["Shattered Fragments of Sindragosa"] = {
248100,
248176,
},
["The Wind Blows"] = {
248101,
281452,
},
["Pillars of Inmost Ligiht"] = {
248102,
281291,
},
["Scarlet Inquisitor's Expurgation"] = {
248103,
248289,
},
["Valor of the Horde"] = {
248104,
},
["The Empty Crown"] = {
248106,
248201,
281492,
},
["The Curse of Restlessness"] = {
248107,
281493,
},
["Send Event Delay"] = {
248108,
},
["The First of the Dead"] = {
248110,
248210,
},
["Stormcallers of the Ascendant"] = {
248111,
},
["The Master Harvester"] = {
248113,
},
["Ararat's Bloodmirrors"] = {
248117,
},
["The Great Storm's Eye"] = {
248118,
},
["Death Screamers"] = {
248119,
},
["Valarjar Berserkers"] = {
248120,
},
["Dispel Ritual"] = {
248123,
248125,
},
["Sacrifice Loa"] = {
248124,
},
["Rune Shielded"] = {
248127,
},
["Darkened Remnant"] = {
248128,
248129,
248130,
1262060,
1262097,
},
["ANIM TEST"] = {
248131,
248991,
248992,
248993,
},
["Stir Anim Test"] = {
248132,
},
["Stygian Blast"] = {
248133,
331689,
356204,
356205,
356206,
356207,
},
["Shackles of Rezan"] = {
248134,
248135,
},
["Summon Ridgestalkers"] = {
248136,
},
["Sharpen Anim Test"] = {
248138,
},
["Pour Anim Test"] = {
248140,
},
["Snap to Ground"] = {
248141,
},
["Tornado's Eye"] = {
248142,
248145,
},
["Near Wave Event Aura"] = {
248143,
},
["Wave Marker Aura Tall"] = {
248144,
},
["Erupting Infernal Core"] = {
248147,
},
["Witnessing"] = {
248160,
249810,
249916,
255198,
275581,
276103,
276106,
276107,
},
["Ride Rezan"] = {
248162,
},
["Radiant Moonlight"] = {
248163,
394121,
},
["Release Rezan"] = {
248164,
272998,
},
["Cone of Death"] = {
248165,
248166,
256457,
333733,
333735,
333736,
342053,
342054,
342583,
342584,
342641,
364643,
364644,
371169,
},
["Death Fog"] = {
248167,
248290,
266981,
266982,
342052,
342582,
371202,
},
["Force of Magma"] = {
248168,
248169,
470647,
470648,
},
["Smoldering Claw"] = {
248170,
248171,
},
["Drakefang Butcher"] = {
248172,
248173,
},
["Rage of the Frost Wyrm"] = {
248177,
},
["Valarjar Berserking"] = {
248179,
},
["Rezan"] = {
248180,
},
["Dark Flay"] = {
248184,
254577,
},
["Profane Aura"] = {
248187,
},
["Activate Vindicaar Target"] = {
248188,
},
["Conversation with Rezan and Rastakhan"] = {
248189,
},
["Islands"] = {
248191,
259547,
273902,
286094,
286491,
298511,
},
["Credit - fetish interact"] = {
248192,
},
["Scroll of Inferno"] = {
248193,
253210,
},
["Jetpacks"] = {
248194,
248995,
},
["Kil'jaeden Farclip Aura"] = {
248197,
},
["Stoneslayer"] = {
248198,
},
["Demonshear"] = {
248199,
},
["Naglering"] = {
248200,
470627,
},
["Tomb of Sargeras - Spirit of Netrezaar - 2"] = {
248202,
},
["Dance Music"] = {
248203,
248207,
},
["Near Harbor"] = {
248204,
},
["Reunite"] = {
248205,
},
["Tomb of Sargeras - Spirit of Netrezaar"] = {
248206,
},
["Conversation: Reunited"] = {
248213,
},
["Update Phase Shift Zone Aura"] = {
248216,
452571,
474395,
1245303,
1245706,
},
["Scroll of Guidance"] = {
248217,
256812,
},
["Houndmaster's Weapons"] = {
248218,
470629,
},
["Heart of the Void"] = {
248219,
248296,
},
["Tortollan Guidance Trail"] = {
248220,
},
["Dark Feedback"] = {
248221,
270374,
},
["Jump Pad"] = {
248222,
361924,
361925,
361937,
378306,
378390,
386209,
386213,
388481,
1239212,
},
["PH - Teleport to Foundry"] = {
248234,
248235,
},
["Sludge Burst"] = {
248236,
},
["Dark Splice"] = {
248239,
248249,
254606,
},
["Summon Ageless Bronze Drake"] = {
248240,
},
["Mire Mist"] = {
248243,
},
["Choose Light's Judgment"] = {
248244,
},
["Choose Fel Heart Bond"] = {
248245,
},
["Score Up"] = {
248246,
},
["Score Down"] = {
248247,
},
["Catalytic Spores"] = {
248248,
},
["Infernal Landing"] = {
248250,
255472,
},
["Infernal Rockets"] = {
248252,
248255,
},
["Firebreather"] = {
248256,
},
["Bloodfist"] = {
248257,
470637,
},
["General Trigger 22 to Self"] = {
248258,
},
["Barman Shanker"] = {
248260,
470631,
},
["Skullforge Reaver"] = {
248262,
},
["Keris of Zul'Serak"] = {
248264,
},
["The Cruel Hand of Timmy"] = {
248265,
},
["Fist of the Damned"] = {
248266,
},
["Wraith Scythe"] = {
248267,
},
["Blade of the Wretched"] = {
248269,
},
["Drowning Waters"] = {
248270,
278817,
},
["Summon Lightforged Warframe"] = {
248272,
248273,
250436,
255492,
},
["Galgann's Firehammer"] = {
248274,
},
["Venomspitter"] = {
248276,
},
["Hookfang Shanker"] = {
248277,
},
["Judgment Blast"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["The Alabaster Lady"] = {
248295,
335928,
},
["Cosmetic Acid Spit"] = {
248299,
},
["Kin'garoth Energize Periodic"] = {
248303,
248316,
},
["Wild Summon"] = {
248304,
254592,
281218,
},
["Summon Skyfin"] = {
248306,
},
["Summon Warp Stalker"] = {
248307,
467807,
},
["Destroy Eggs"] = {
248310,
1302953,
},
["Soulblight Orb"] = {
248317,
},
["Blooming Fungus Explosion"] = {
248318,
},
["Consume Energy 100%"] = {
248319,
},
["Conversation - Mayor's Bulletin"] = {
248322,
},
["Credit - Farmer's Journal"] = {
248323,
},
["Credit  - Ava's Note"] = {
248324,
},
["Credit - Rancher's Letter"] = {
248325,
},
["Build Stables"] = {
248331,
248337,
248341,
248378,
248379,
248380,
},
["Warfront Command Bar"] = {
248343,
},
["Carry Mushroom"] = {
248344,
313155,
},
["Talisman of the Prophet"] = {
248345,
252295,
},
["Sign of the Second"] = {
248362,
},
["PPLP Active"] = {
248363,
},
["Fel Wake"] = {
248365,
248795,
248796,
250151,
250170,
},
["Iron"] = {
248366,
259942,
260801,
261664,
282542,
282546,
},
["Engulfing Doom"] = {
248370,
},
["Naga Spear"] = {
248371,
},
["Credit - Charm Removed"] = {
248372,
},
["Blight Orb"] = {
248376,
},
["Purchase"] = {
248377,
248531,
248532,
248533,
248545,
248546,
248822,
248823,
248824,
248825,
248826,
250010,
250724,
250725,
250726,
250727,
406588,
},
["Recipe: Lightblood Elixir"] = {
248381,
},
["Set Item Level"] = {
248384,
248385,
248386,
248387,
254483,
},
["Soulblight"] = {
248396,
},
["Use Nightmare-Catcher"] = {
248398,
},
["Recipe: Tears of the Naaru"] = {
248402,
},
["Recipe: Astral Alchemist Stone"] = {
248403,
},
["Unstable Trap"] = {
248411,
248412,
248413,
254595,
254596,
254597,
},
["Charm Visual"] = {
248415,
},
["Active Charm Visual"] = {
248416,
},
["Pour Hold Anim Test"] = {
248418,
},
["Fel Heart Bond Frayed"] = {
248419,
},
["Witch Circle Visual"] = {
248420,
},
["Using Scroll of Inferno..."] = {
248421,
},
["Burn It With Fire"] = {
248422,
},
["Gathering Power"] = {
248424,
353288,
355049,
},
["Ride Horse"] = {
248426,
248440,
},
["Generic Fire Dissolve Out"] = {
248427,
},
["Credit - Eastern Effigy"] = {
248428,
},
["Credit - Southern Effigy"] = {
248429,
},
["Credit - Western Effigy"] = {
248430,
},
["Stratholme Intro Scene"] = {
248435,
},
["Scroll of Miracle Heal"] = {
248438,
},
["Images of Doom"] = {
248442,
248444,
},
["Ranger's Finesse"] = {
248443,
408518,
408579,
},
["Spawn Tick"] = {
248447,
},
["Andorhal Intro Scene"] = {
248448,
},
["Hyjal Intro Scene"] = {
248449,
},
["Well of Eternity Intro Scene"] = {
248450,
},
["Open L'ura's Door Conversation"] = {
248451,
},
["Door Barrier Visual"] = {
248453,
},
["Open Door Barrier"] = {
248460,
248461,
1265989,
1270790,
},
["Credit - Lesser Effigy"] = {
248462,
},
["Guide Xe'ra"] = {
248463,
},
["Thunder Bluff Fireworks"] = {
248464,
},
["Mistress Ssin Intro"] = {
248465,
},
["Celebration Fireworks"] = {
248469,
1252155,
},
["Flight to Gloom Hollow"] = {
248470,
},
["Cosmetic - Kneel and Channel"] = {
248472,
305529,
},
["Battleground Insight"] = {
248473,
},
["Deathcursed"] = {
248476,
255674,
271231,
271919,
278242,
},
["Teleport: Death Realm (Fake)"] = {
248477,
248560,
},
["Fel-Lust"] = {
248479,
},
["Summon Saprish's Staff"] = {
248480,
1266451,
},
["Saprish's Staff Look"] = {
248481,
},
["Summon Jump Marker"] = {
248482,
},
["Dreadlord Spawn"] = {
248493,
},
["Scroll of Illusion"] = {
248495,
},
["Sweeping Scythe"] = {
248499,
342050,
342581,
},
["Old God Sky"] = {
248514,
},
["Spore-Covered"] = {
248517,
},
["Interlope"] = {
248518,
248519,
},
["Talgath Appears"] = {
248520,
},
["Shadowy Illusion Visual"] = {
248524,
},
["Shape of Gral"] = {
248527,
},
["Deadly Swimmer"] = {
248528,
},
["Cancel Shark Form"] = {
248530,
265418,
265556,
345123,
},
["Offering of Gral"] = {
248534,
},
["_JKL - AI Behavior Tree Test"] = {
248536,
},
["Teleport to Vindicaar"] = {
248543,
250329,
250362,
250365,
250367,
251898,
251906,
251907,
258297,
258298,
},
["The Arrival"] = {
248544,
257565,
},
["Legion Flying Disc"] = {
248550,
},
["Summon Crypt Deceiver"] = {
248551,
},
["Teleport: Fallhaven"] = {
248554,
248561,
},
["Reverse Cast Chromie Ride"] = {
248555,
},
["Ride Cooper"] = {
248559,
},
["Spire of Woe Trigger"] = {
248564,
},
["Kill Credit: Any Spire Dismantled"] = {
248565,
},
["Chest of Gold"] = {
248568,
248571,
248573,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["Woeful Blast"] = {
248572,
},
["Step 2 Start Conversation"] = {
248574,
},
["Warfront Cleanup"] = {
248575,
},
["Ebonhorn Old God Subued"] = {
248576,
249007,
},
["Step 3 Start Conversation"] = {
248577,
},
["Step 3 End Conversation"] = {
248578,
},
["Boost 2.0 - Healer - Trigger Heal Event"] = {
248581,
},
["Plans: Felslate Anchor"] = {
248582,
},
["Krubbs Carapace"] = {
248584,
},
["Plans: Empyrial Breastplate"] = {
248589,
},
["Binding Waters"] = {
248596,
273276,
},
["Schematic: Gravitational Reduction Slippers"] = {
248600,
},
["Summon Bound Tide Elemental"] = {
248605,
272257,
278986,
},
["Check for Baddies"] = {
248607,
248608,
248611,
267844,
},
["Holy Beam (Base to Base)"] = {
248610,
},
["Talgath Conversation"] = {
248614,
},
["Velen Flashback: Sargeras Appears to the Triumvirate"] = {
248615,
248617,
},
["Despawn Personal Phase"] = {
248618,
254370,
279110,
281308,
284079,
285750,
294169,
295156,
295611,
296680,
298541,
309824,
313650,
325979,
325980,
325993,
326578,
326591,
326592,
340029,
343583,
346996,
353002,
364970,
365083,
367020,
407400,
430781,
},
["Spin Up Personal Phase"] = {
248619,
},
["In For The Kill"] = {
248621,
248622,
},
["Final Prayer"] = {
248628,
},
["Gang's back together"] = {
248630,
},
["Rocket Flight out of Sundered Span"] = {
248633,
},
["Newt sets up Rocket"] = {
248634,
},
["Reveal Rocket"] = {
248635,
},
["Cull the Weak"] = {
248645,
248662,
315832,
316037,
316077,
329395,
351686,
453056,
1259886,
},
["Q47596 Turn-in"] = {
248647,
248649,
},
["Tigereye Brew!"] = {
248648,
},
["Schematic: Wormhole Generator: Argus"] = {
248661,
},
["Grenja Skull: Gossip Option 1"] = {
248666,
},
["Light's Zeal"] = {
248667,
},
["Azerite Geyser"] = {
248668,
291100,
291102,
},
["Unbridled Torment"] = {
248669,
248671,
},
["TEST Ride Vehicle"] = {
248670,
},
["Grenja Skull: Gossip Option 2"] = {
248673,
},
["Summon Azerite Capture Node"] = {
248674,
262748,
262749,
},
["Grenja Skull: Gossip Option 3"] = {
248677,
},
["Grenja Skull: Gossip Option 4"] = {
248678,
},
["Volni Skull: Gossip Option 1"] = {
248680,
},
["Volni Skull: Gossip Option 2"] = {
248681,
},
["Volni Skull: Gossip Option 3"] = {
248682,
},
["Volni Skull: Gossip Option 4"] = {
248683,
},
["Man'zul Skull: Gossip Option 1"] = {
248684,
},
["Man'zul Skull: Gossip Option 2"] = {
248685,
},
["Man'zul Skull: Gossip Option 3"] = {
248686,
},
["Man'zul Skull: Gossip Option 4"] = {
248687,
},
["Activate Azerite"] = {
248688,
305698,
},
["Talgath Encounter End"] = {
248692,
248693,
},
["Song of the Sea"] = {
248694,
248695,
289971,
289974,
289975,
1240083,
1249457,
},
["Objective Complete: Barrel Shot"] = {
248699,
},
["Ride Donkey"] = {
248703,
},
["Shoot Barrel Conversation"] = {
248704,
},
["_JKL - Behavior Tree - Apply Marker Aura - X"] = {
248723,
},
["Echoes of Doom"] = {
248725,
248732,
248740,
248835,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
},
["7.3 Argus Dungeon - Void Brute Mythic Image"] = {
248727,
},
["Barrel of Fish"] = {
248728,
},
["Burning Call"] = {
248729,
},
["The Siren's Call: Force Cast Play Scene"] = {
248731,
},
["Rope a Dope"] = {
248734,
},
["Eternal Twilight"] = {
248736,
},
["The Siren's Call: Teleport 2"] = {
248738,
},
["Warn Players of Eternal Twilight"] = {
248742,
},
["Nara Wildmane Credit"] = {
248746,
},
["Kador Cloudsong Credit"] = {
248751,
},
["Design: Lightweave Breeches (Rank 1)"] = {
248752,
},
["Thieves' Gambit"] = {
248762,
},
["Vindicaar Cloaking"] = {
248778,
248820,
},
["Shroud of Arcane Echoes"] = {
248779,
250832,
251491,
251492,
254809,
},
["Spear of Doom"] = {
248789,
248861,
},
["Design List: Argus Gemcutting"] = {
248792,
},
["Aponi Brightmane Credit"] = {
248793,
},
["Design List: Argus Crowns"] = {
248797,
},
["Pattern List: Argus Leatherworking"] = {
248798,
},
["Crusader Rush"] = {
248802,
248803,
249982,
},
["Ping Da White Shark"] = {
248805,
},
["Applause"] = {
248806,
452458,
452461,
452471,
1266754,
},
["Cut Onions"] = {
248808,
250130,
},
["Summon Nickel"] = {
248809,
},
["Permanent Feign Death (Stun, Untrackable, Force Var 0)"] = {
248811,
},
["Eligible for Personal Phase"] = {
248816,
254937,
},
["Consuming Silence"] = {
248818,
},
["Hunting Dog"] = {
248828,
},
["Spawn Event 1 Check"] = {
248834,
},
["Bananas of Invisibility"] = {
248838,
283930,
},
["Spawn Clone"] = {
248840,
},
["Call to the Light"] = {
248851,
},
["Spawn Event 2 Check"] = {
248852,
},
["Spawn Event 3 Check"] = {
248853,
},
["Spawn Event 4 Check"] = {
248854,
},
["Gateway Mastery"] = {
248855,
},
["Magic Siphon"] = {
248857,
250179,
},
["Water of Vision"] = {
248858,
},
["Empyrial Rivets"] = {
248864,
},
["Cosmetic - Ball On Horn DNT"] = {
248866,
},
["Empyrial Chest Plate"] = {
248867,
},
["Cosmetic - Flowers On Head DNT"] = {
248868,
},
["Empyrial Back Plate"] = {
248869,
},
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
},
["Prototype Gravitational Reduction Slippers"] = {
248873,
248874,
248875,
},
["Calibrating Slippers"] = {
248876,
248877,
},
["Prototype Gravitational Reduction Slippers - Jump 01"] = {
248879,
},
["Prototype Gravitational Reduction Slippers - Jump 02"] = {
248880,
},
["Prototype Gravitational Reduction Slippers - Jump 03"] = {
248881,
},
["Netted!"] = {
248883,
},
["Carry Satchel"] = {
248886,
},
["Critical Polymorph"] = {
248888,
},
["Warp Out"] = {
248893,
},
["Holy Fade In with Light Beam (Spawn)"] = {
248895,
},
["Teleport To Recall Beacon"] = {
248899,
},
["A Harsh Mistress - Clear Auras"] = {
248903,
},
["Empowerment Potion"] = {
248905,
248921,
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Enstraa's Tanning Oil"] = {
248914,
},
["Destroy Mats - Abandon - Empyrial Breastplate"] = {
248916,
},
["Stormtouched"] = {
248918,
257773,
},
["Skycaller's Blessing"] = {
248922,
257730,
},
["Play Client Scene"] = {
248923,
248955,
258631,
258633,
279570,
281154,
},
["Feeding Dinos DNT"] = {
248924,
},
["Abandon Vehicle Teleport"] = {
248935,
249937,
249939,
},
["Voodoo of Freedom"] = {
248936,
},
["Empyrial Circlet"] = {
248937,
},
["Empyrial Hesselian Setting"] = {
248938,
},
["Empyrial Florid Malachite Setting"] = {
248939,
},
["Empyrial Crown"] = {
248940,
},
["Destroy Mats - Abandon - Empyrial Crown"] = {
248943,
},
["Crying"] = {
248944,
},
["Ground Cracks"] = {
248946,
288423,
},
["Holy Form"] = {
248948,
},
["Seared Corpse"] = {
248949,
},
["Horde Spawner"] = {
248950,
},
["Grant Light's Judgment Trigger"] = {
248952,
},
["Grant Fel Heart Bond"] = {
248953,
},
["Periodic"] = {
248957,
272952,
328005,
328759,
331360,
336104,
1236817,
},
["Biting Insects"] = {
248961,
},
["Animation Test - Cauldron"] = {
248963,
},
["Shattering..."] = {
248964,
313950,
},
["Abandon Scenario - Felwing Ledge"] = {
248966,
},
["Abandon Scenario - Dispersion of the Discs"] = {
248967,
},
["Abandon Scenario - Stirring in the Shadows"] = {
248969,
},
["Argus Troop - Recruit Felbroken"] = {
248970,
},
["Abandon Scenario - Throne of the Four Winds"] = {
248971,
},
["Argus Troop - Recruit Voidbroken"] = {
248972,
},
["Abandon Scenario - Trial of Rage"] = {
248973,
},
["Argus Troop - Recruit Army of the Light"] = {
248974,
},
["Animation Test - Sharpening Stone"] = {
248975,
},
["Animation Test - Jar Hold"] = {
248977,
},
["Felbroken"] = {
248978,
248979,
},
["Voidbroken"] = {
248980,
248981,
},
["Army of the Light"] = {
248982,
248983,
},
["Choose Call to the Light"] = {
248996,
},
["Grant Call to the Light"] = {
248997,
},
["Animation Test - Troll Wheelbarrow"] = {
248998,
},
["Choose Vindicaar Cloaking Device"] = {
248999,
},
["Grant Vindicaar Cloaking Device"] = {
249000,
},
["Grant Vindicaar Teleport Beacon"] = {
249001,
},
["Choose Vindicaar Teleport Beacon"] = {
249002,
},
["Choose Lightforged Warframe"] = {
249003,
},
["Grant Lightforged Mech Suit"] = {
249004,
},
["Spawn Door"] = {
249005,
249915,
249950,
},
["Grand Shift"] = {
249009,
},
["Create Onion"] = {
249012,
},
["Feedback - Foul Steps"] = {
249014,
},
["Feedback - Burning Embers"] = {
249015,
},
["Feedback - Targeted"] = {
249016,
},
["Feedback - Arcane Singularity"] = {
249017,
},
["Placed Kill Credit"] = {
249046,
249938,
250116,
258232,
258613,
},
["Apocalypse Blast Trigger"] = {
249048,
},
["+2 Victory Points!"] = {
249049,
},
["+1 Victory Point!"] = {
249050,
},
["+16 Victory Points!"] = {
249051,
},
["+12 Victory Points!"] = {
249052,
},
["Empowerment - Yellow"] = {
249053,
249907,
},
["Empowerment - Red"] = {
249054,
249908,
},
["Empowerment - Green"] = {
249055,
249909,
},
["Empowerment - Blue"] = {
249056,
249910,
},
["Cancel Aura and Update Phase Shift"] = {
249059,
392769,
},
["Area Trigger - On Enter Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249061,
},
["Area Trigger - On Leave Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249062,
},
["Let It Out"] = {
249063,
256204,
},
["7.3 Test (Area Trigger Range Check Summons) - ELM"] = {
249064,
},
["Frogs Captured"] = {
249076,
},
["Unstable Entrance"] = {
249082,
},
["Speak to Zul Loyalist"] = {
249083,
277176,
277177,
},
["Messenger Beast"] = {
249092,
249093,
},
["Teleporter"] = {
249094,
1224523,
1230515,
1230526,
1230527,
1264244,
1264261,
1264267,
},
["Mod Scale +40 %"] = {
249096,
1271264,
},
["Battle Suit Cosmetic Field of Fire"] = {
249099,
249100,
},
["Credit - Onion Looted"] = {
249102,
},
["Breaching the Gates"] = {
249106,
249107,
},
["Release Bloodflies"] = {
249108,
250131,
},
["Administering Venom"] = {
249110,
250132,
},
["Boss Fell Reaver Approach"] = {
249111,
249112,
},
["Weak Dispell"] = {
249115,
},
["Boss Fel Reaver Defeated"] = {
249117,
},
["Drain Sapped Voidlord Cosmetic"] = {
249120,
},
["Final Doom"] = {
249121,
357551,
467900,
},
["Boss Portal Keeper Approach"] = {
249124,
},
["Boss Portal Keeper Defeated"] = {
249125,
},
["Disease Shield"] = {
249129,
},
["Famished Broken Cannibalize Ooze Cosmetic"] = {
249133,
},
["Boss Hounds Approach"] = {
249145,
249424,
},
["Boss Hounds Defeated"] = {
249147,
},
["Boss War Council Approach"] = {
249152,
},
["Boss War Council Defeated"] = {
249154,
},
["Testing 01"] = {
249166,
},
["Payload Attached"] = {
249197,
249524,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Boss Eonar Approach"] = {
249247,
},
["Burning Rift"] = {
249252,
249253,
249254,
},
["Fel Rift"] = {
249262,
249265,
249266,
},
["Counter"] = {
249279,
249821,
253683,
255342,
385256,
},
["Summon Demon Combatant"] = {
249280,
},
["Consuming Obliteration"] = {
249293,
},
["Void Sludge Screen Effect"] = {
249294,
},
["Eonar Transform"] = {
249296,
},
["Flames of Reorigination"] = {
249297,
249303,
249418,
},
["Maddened Strike"] = {
249298,
},
["Summon Lightforged Combatant"] = {
249321,
255706,
},
["Attunement - Yellow"] = {
249323,
},
["Attunement - Red"] = {
249324,
},
["Attunement - Green"] = {
249325,
},
["Attunement - Blue"] = {
249326,
},
["Reforging Armory Key"] = {
249330,
},
["Summon Ethereal Guards"] = {
249335,
249336,
},
["Cruising Speed"] = {
249352,
},
["Wraith Mode"] = {
249359,
249362,
},
["Bandaging..."] = {
249366,
},
["Boss Eonar Saved"] = {
249373,
},
["War Supply Cache"] = {
249376,
249378,
},
["Cosmetic Heal Channel"] = {
249402,
1294294,
},
["Ruination"] = {
249425,
249429,
249430,
249453,
249455,
428522,
433885,
434635,
434636,
},
["Wing 01 Cleared"] = {
249441,
249674,
},
["Armory Door Opened"] = {
249444,
},
["Unlock the Triumvirate Armory"] = {
249446,
},
["Vindicaar Departure"] = {
249454,
},
["Vindicaar Arrival"] = {
249456,
},
["Ruination Blast"] = {
249458,
},
["Fragment Cosmetic Cover"] = {
249470,
},
["Hard to Port!"] = {
249489,
},
["Hard to Starboard!"] = {
249490,
},
["Full Speed Ahead!"] = {
249491,
},
["Kul Tiran Corvette"] = {
249498,
},
["Shadow State"] = {
249500,
},
["Generic - Town Advert - Socialize with passerby (target self)"] = {
249526,
},
["Demolished"] = {
249535,
356039,
},
["Engines"] = {
249536,
},
["Diabolic Demolition"] = {
249539,
249541,
},
["Blasting Run"] = {
249543,
249544,
249547,
249549,
},
["Exit Ship"] = {
249568,
},
["Port Cannons, Fire!"] = {
249592,
},
["Starboard Cannons, Fire!"] = {
249594,
},
["Fel State"] = {
249595,
},
["Tailwind"] = {
249597,
270001,
308200,
374149,
374154,
375556,
378105,
391958,
393597,
},
["Erupting Essence"] = {
249629,
},
["Generic - Town NPC - Worker - Push Need - Carry Load to Drop Point, Self"] = {
249650,
},
["Armory Seal"] = {
249655,
},
["Open the Armory"] = {
249656,
},
["Holy Well"] = {
249676,
249677,
250707,
},
["Reverberating Decimation"] = {
249680,
249686,
249724,
},
["Generic - Town NPC - Worker - Remove Need - Carry Load to Drop Point, Self"] = {
249683,
},
["Start Match"] = {
249685,
249862,
253671,
253672,
},
["Switch Seat"] = {
249695,
},
["Chopping Food"] = {
249697,
},
["Reset Faction"] = {
249708,
253674,
260915,
},
["Empowered Shield of Light"] = {
249715,
},
["Propeller"] = {
249716,
249725,
},
["Carry Barrel"] = {
249732,
260516,
302318,
306708,
312430,
317266,
317397,
1235262,
1241997,
},
["Binding of Pain"] = {
249755,
},
["Boss Bounty Hunter Approach"] = {
249794,
},
["Boss Engineer Approach"] = {
249802,
},
["Commander Atalaa Killed"] = {
249805,
},
["Boss Engineer Defeated"] = {
249807,
},
["Visage of the Titan"] = {
249863,
},
["Attack Aura"] = {
249865,
},
["Winner"] = {
249868,
255320,
255335,
369809,
369810,
412514,
},
["Donkey Kick"] = {
249869,
},
["Micronax"] = {
249870,
249889,
},
["Searing Claws"] = {
249875,
249876,
404939,
404942,
},
["Blistering Wave"] = {
249877,
249878,
249879,
249880,
249881,
249882,
},
["Micronax Focus"] = {
249888,
},
["Holy Retribution"] = {
249896,
249897,
249901,
249902,
249903,
250366,
250702,
254521,
254523,
},
["Holy Retribution Cosmetic"] = {
249898,
249899,
},
["Summon Breakable Barrier 3"] = {
249906,
},
["Training Course - Ping Controller"] = {
249911,
},
["Weapons Upgrade"] = {
249920,
},
["Fel Leak"] = {
249922,
},
["Witch Doctor Mask"] = {
249925,
},
["Soulspawn"] = {
249926,
},
["Soulbend"] = {
249943,
},
["Dissolve Out"] = {
249944,
262165,
},
["Start the Shadowguard Assault Conversation"] = {
249945,
},
["Dark Emanation"] = {
249946,
},
["Destroy the Wall, Start the Assault"] = {
249952,
},
["Primal Obliterum"] = {
249954,
249956,
249957,
249958,
249959,
249960,
249961,
249962,
249964,
249965,
249966,
},
["Summon Locus Walker After Boss 2"] = {
249955,
},
["Locus Walker Takes the Staff Pt 1 Conversation"] = {
249963,
},
["Despawn Saprish's Staff"] = {
249967,
},
["Holy Weapon"] = {
249976,
},
["Blazing Sky"] = {
249984,
270758,
},
["No Azerite Residue"] = {
249986,
},
["Alleria Initial Conversation"] = {
249987,
},
["Power of the Loa"] = {
249990,
},
["Rocket Propelled Rocket"] = {
249991,
},
["Waternado"] = {
249992,
257864,
387732,
389745,
},
["Dark Ejection"] = {
249994,
},
["Ridiculous Speed"] = {
249998,
},
["Leeching Power Step 02 Convo"] = {
249999,
},
["Shadowshift"] = {
250000,
},
["Alleria Describes L'ura Conversation"] = {
250011,
},
["Echoes of Shadra"] = {
250013,
250020,
250022,
250028,
250050,
256036,
256116,
257066,
257074,
257291,
258611,
258612,
263069,
263092,
263093,
263094,
263096,
263100,
},
["Leeching Power Intro Convo"] = {
250014,
},
["Leeching Power Step 03 Convo"] = {
250015,
},
["Leeching Power Step Outro Convo"] = {
250016,
},
["Start Final Argus Dungeon Scene (No Cutscene)"] = {
250018,
},
["Alleria Transforms Conversation (No Cutscene)"] = {
250019,
},
["Start Final Argus Dungeon Scene (With Cutscene)"] = {
250021,
},
["Counter Spell Charm"] = {
250023,
},
["Alleria Transforms Conversation (With Cutscene) Pt 1"] = {
250024,
},
["Alleria Transforms Conversation (With Cutscene) Pt 2"] = {
250025,
},
["Flame Conversation"] = {
250026,
},
["Void Alleria Form"] = {
250027,
},
["Determine Argus Dungeon Ending"] = {
250029,
},
["Draining Blood"] = {
250031,
},
["Arsenal: Lightforged Weapons"] = {
250032,
},
["VT"] = {
250035,
},
["Shadowy Remains"] = {
250036,
263098,
},
["ADRPVT Ended"] = {
250038,
},
["Defenseless"] = {
250044,
360415,
},
["Create Etching"] = {
250052,
250054,
250056,
250058,
},
["Sessile On"] = {
250061,
},
["Sessile Off"] = {
250062,
},
["Kajosh Scroll Guidance"] = {
250082,
},
["Credit - Lucille Waycrest"] = {
250087,
},
["Explosive Charge"] = {
250090,
271451,
329598,
},
["Cannonball Runner"] = {
250091,
},
["Book of the Dead"] = {
250092,
},
["Machinations of Aman'Thul"] = {
250095,
250097,
},
["Ping Reade"] = {
250098,
},
["Conversation - Area Secured"] = {
250099,
},
["Vigilant Activated"] = {
250100,
},
["Skeletal Swing"] = {
250102,
},
["Credit - Villager 01 Questioned"] = {
250105,
},
["Credit - Villager 02 Questioned"] = {
250106,
},
["Credit - Villager 03 Questioned"] = {
250107,
},
["Credit - Villager 04 Questioned"] = {
250108,
},
["Credit - Villager 05 Questioned"] = {
250109,
},
["Credit - Villager Questioned"] = {
250110,
},
["Lo'gwush the Valiant"] = {
250115,
},
["Blast Off! Impact"] = {
250117,
},
["Ping Lucille"] = {
250118,
},
["Tell Rebecca to Move to Loc C"] = {
250119,
},
["Touch of Krag'wa"] = {
250127,
},
["Touch of Krag'wa Dispell"] = {
250134,
},
["Foul Steps"] = {
250139,
250140,
314361,
314363,
314364,
},
["Azerite Grenade"] = {
250141,
250142,
258672,
258673,
274680,
274686,
282553,
282894,
383675,
},
["Vantus Rune: Aggramar"] = {
250143,
250144,
},
["Vantus Rune: Argus the Unmaker"] = {
250145,
250146,
},
["Vantus Rune: Kin'garoth"] = {
250147,
250148,
},
["Vantus Rune: Eonar the Lifebinder"] = {
250149,
250150,
},
["Vantus Rune: Garothi Worldbreaker"] = {
250152,
250153,
},
["Blood Bags"] = {
250154,
},
["Vantus Rune: Felhounds of Sargeras"] = {
250155,
250156,
},
["Vantus Rune: Imonar the Soulhunter"] = {
250157,
250158,
},
["Vantus Rune: Portal Keeper Hasabel"] = {
250159,
250160,
},
["Vantus Rune: The Coven of Shivarra"] = {
250162,
250163,
},
["Vantus Rune: Varimathras"] = {
250164,
250165,
},
["Vantus Rune: War Council"] = {
250166,
250167,
},
["Velen Flashback: Escape from Argus"] = {
250174,
254671,
},
["Lightforged Satchel Charge"] = {
250175,
250176,
},
["Despawn Velen"] = {
250178,
},
["Amplify Void Tear"] = {
250182,
250185,
251115,
251116,
},
["Blasting Beam"] = {
250183,
250186,
253000,
},
["Max Energy"] = {
250189,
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
["Reanimation Totem"] = {
250190,
252720,
252726,
252728,
253626,
},
["Bad Voodoo"] = {
250192,
255960,
255967,
255968,
255970,
255971,
255972,
272618,
},
["Summon Blood Beast, On Fire"] = {
250198,
},
["Collect Earworm"] = {
250199,
},
["Burned with Fire"] = {
250201,
},
["The Child of Light and Shadow"] = {
250203,
254677,
1270272,
},
["Warp-In Complete"] = {
250204,
},
["Soul Totem"] = {
250210,
255642,
},
["Astralfall"] = {
250225,
250226,
250228,
},
["Soul Anchor"] = {
250229,
256675,
259537,
},
["Event - Onions Cut"] = {
250231,
},
["Event - Flies Released"] = {
250232,
},
["Event - Toxin Given"] = {
250233,
},
["Obliteration Beam"] = {
250234,
250235,
250236,
250237,
250239,
250242,
250248,
250249,
252459,
272109,
272110,
272115,
274113,
279887,
279896,
280935,
},
["Junior Hex: Saurid"] = {
250238,
},
["Rapid Decay"] = {
250241,
250694,
250696,
250697,
},
["Power Dilation"] = {
250244,
},
["Waning Power"] = {
250246,
427626,
},
["Void Portal Channel"] = {
250250,
},
["Temporal Precognition"] = {
250252,
250253,
252488,
},
["ReadyWeapon"] = {
250254,
},
["Empowered Shock Lance"] = {
250255,
},
["Empowered Electrify"] = {
250256,
250257,
},
["Toxic Leap"] = {
250258,
250259,
250708,
395961,
395963,
395964,
},
["Dragon to Humanoid Transform"] = {
250260,
},
["Drop It!"] = {
250261,
267134,
},
["Surging Blood"] = {
250262,
250263,
},
["Stolen Scrolls"] = {
250265,
},
["Generic Energize 50 Energy"] = {
250274,
},
["Turtle Egg"] = {
250276,
},
["Submerged - NYI"] = {
250277,
},
["Poisoned Blowdarts"] = {
250278,
},
["Damaged Suit"] = {
250279,
250286,
},
["Poison Tipped Dart"] = {
250280,
267934,
},
["Fury of the Light"] = {
250281,
250282,
250283,
},
["Scroll of Illusion: Scamp"] = {
250284,
250337,
},
["Poison Induced Terror"] = {
250285,
},
["Recently Poisoned"] = {
250291,
},
["Light's Judgment Cooldown"] = {
250300,
},
["Check if both quests are completed"] = {
250304,
},
["Drop Blood Bag"] = {
250308,
250310,
},
["Free Lightforged"] = {
250325,
},
["Lightforged Ally"] = {
250327,
250336,
250339,
250341,
},
["Torment of Aman'Thul"] = {
250335,
252479,
259068,
},
["Summon Spirit Zombie"] = {
250338,
},
["Nature Dissolve Out DNT"] = {
250344,
},
["Bwonsamdi Follower"] = {
250354,
},
["Dust to Dust"] = {
250355,
},
["NPC Burning Corpses"] = {
250358,
},
["Water Bolt Spray"] = {
250359,
},
["Mass Healing Wave"] = {
250360,
},
["Cave Dweller"] = {
250364,
},
["Noxious Stench"] = {
250368,
259572,
301826,
301850,
},
["Lingering Nausea"] = {
250372,
259574,
},
["Heart of Light"] = {
250383,
},
["Refractive Shell"] = {
250386,
252207,
252208,
},
["Summon Earworms"] = {
250387,
},
["Feline Rush"] = {
250396,
250397,
250398,
250399,
},
["Test Armor"] = {
250400,
},
["7.3 Follower Equipment - Argus - Felbroken - More Than 16"] = {
250401,
},
["7.3 Follower Equipment - Argus - Felbroken - All Missions"] = {
250402,
},
["7.3 Follower Equipment - Argus - Felbroken - Hazards"] = {
250403,
},
["Evacuating"] = {
250404,
319079,
319295,
319760,
1239742,
},
["7.3 Follower Equipment - Argus - Voidscarred - Less Than 16"] = {
250405,
},
["7.3 Follower Equipment - Argus - Voidscarred - Mission Duration"] = {
250406,
},
["7.3 Follower Equipment - Argus - Voidscarred - Spells"] = {
250407,
},
["7.3 Follower Equipment - Argus - Lightforged - Less Than 16"] = {
250408,
},
["7.3 Follower Equipment - Argus - Lightforged - More Than 16"] = {
250409,
},
["7.3 Follower Equipment - Argus - Lightforged - All Missions"] = {
250410,
},
["7.3 Follower Equipment - Argus - Lightforged - Mission Duration"] = {
250413,
},
["7.3 Follower Equipment - Argus - Lightforged - Minions"] = {
250414,
},
["7.3 Follower Equipment - Argus - Legendary - Success/Duration"] = {
250415,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Minion"] = {
250416,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Spell"] = {
250417,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Minion"] = {
250418,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Hazard"] = {
250419,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Spell"] = {
250420,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Hazard"] = {
250421,
},
["Raw Meat"] = {
250426,
294947,
},
["Destroyed Suit"] = {
250427,
},
["Drunk Anims"] = {
250429,
},
["Matrix Fire Up"] = {
250430,
},
["Matrix Bunny"] = {
250431,
},
["Crusader Leap"] = {
250434,
251484,
251485,
251691,
},
["Lightforged Warframe Activated"] = {
250437,
},
["Consume Food"] = {
250438,
250439,
250493,
},
["Blood Morph"] = {
250451,
258080,
},
["Earthbreaker"] = {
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
["Blood Communication"] = {
250465,
},
["A Colorful Key - Kill Credit - Blue Gem"] = {
250468,
},
["A Colorful Key - Kill Credit - Red Gem"] = {
250469,
},
["A Colorful Key - Kill Credit - Green Gem"] = {
250470,
},
["A Colorful Key - Kill Credit - Orange Gem"] = {
250471,
},
["A Colorful Key - Kill Credit - Purple Gem"] = {
250472,
},
["A Colorful Key - Kill Credit - Yellow Gem"] = {
250473,
},
["Buff Ground Visual"] = {
250476,
},
["Spike Tile"] = {
250477,
250478,
250479,
},
["Mogu Traps"] = {
250480,
},
["Island Healing And Damage Increase"] = {
250483,
},
["Take Matrix and Activate Light's Judgment"] = {
250492,
251548,
},
["AI Avoidance Stalker"] = {
250496,
},
["Taxi Node"] = {
250498,
},
["[DNT] Q: 47696 General Trigger 1"] = {
250506,
},
["[DNT] Q: 47696 General Trigger 2"] = {
250508,
},
["Dark Invocation"] = {
250510,
250511,
412348,
412349,
412356,
},
["AI Cast - Blue Gem"] = {
250512,
},
["AI Cast - Green Gem"] = {
250513,
},
["AI Cast - Orange Gem"] = {
250514,
},
["AI Cast - Purple Gem"] = {
250515,
},
["AI Cast - Red Gem"] = {
250516,
},
["AI Cast - Yellow Gem"] = {
250517,
},
["Landing Shake"] = {
250519,
250520,
},
["Lightning Shake"] = {
250521,
},
["Voidstream Visual"] = {
250522,
},
["Yellow Beam"] = {
250525,
},
["Orange Beam"] = {
250526,
},
["Spirit Essence"] = {
250529,
250530,
1233447,
1233478,
1284646,
1293072,
1293091,
},
["Summon Lightforged"] = {
250531,
},
["Lich Shield"] = {
250532,
419539,
},
["Final Beam"] = {
250534,
},
["Anim Replacement - Siren Stand"] = {
250535,
},
["Class Hall - Brawlers - Fight 04 - Clear Overmax Reward Credit"] = {
250536,
},
["Class Hall - Brawlers - Fight 03 - Clear Overmax Reward Credit"] = {
250537,
},
["Class Hall - Brawlers - Fight 02 - Clear Overmax Reward Credit"] = {
250538,
},
["Class Hall - Brawlers - Fight 01 - Clear Overmax Reward Credit"] = {
250539,
},
["Class Hall - Brawlers - Intro - Clear Reward Credit"] = {
250540,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 01"] = {
250541,
},
["[DNT] Q: 47696 General Trigger 3"] = {
250542,
},
["Lugeia's Song"] = {
250543,
},
["Poke Lich"] = {
250544,
},
["Teach Taxi Node: Vindicaar 1"] = {
250545,
},
["Players Cast Ending"] = {
250553,
},
["Bwonsamdi's Ritual"] = {
250560,
},
["Lighting Torch..."] = {
250572,
},
["Stupefying Roar"] = {
250573,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 02"] = {
250574,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 03"] = {
250575,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 04"] = {
250576,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 05"] = {
250577,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 06"] = {
250578,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 07"] = {
250579,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 08"] = {
250580,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 09"] = {
250581,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 10"] = {
250582,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 11"] = {
250583,
},
["Stasis Channel"] = {
250584,
251046,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 01"] = {
250588,
},
["Earthen Bolts"] = {
250593,
},
["Cosmetic - Emote Eat (Blood)"] = {
250594,
},
["Battle Incense"] = {
250595,
250596,
250597,
250599,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 02"] = {
250598,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 03"] = {
250600,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 04"] = {
250601,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 05"] = {
250602,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 06"] = {
250603,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 07"] = {
250604,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 08"] = {
250605,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 09"] = {
250606,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 10"] = {
250607,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 11"] = {
250608,
},
["Kill Credit: Chronicler Arnlek (H)"] = {
250612,
},
["Placeholder Pacing Quest"] = {
250614,
250615,
},
["Summon Turalyon and Event Validation"] = {
250620,
},
["Soul Collapse"] = {
250624,
346878,
346879,
},
["Phylactery Explode"] = {
250626,
},
["Validated Quest Accept"] = {
250633,
253274,
254816,
254831,
258666,
262110,
272917,
273440,
289392,
298984,
325309,
329079,
330507,
352591,
},
["Coalesced Flame"] = {
250634,
250676,
253082,
},
["Black Hole Channel"] = {
250635,
},
["Board Vehicle - Trip 001"] = {
250636,
},
["Periodic Void Missile"] = {
250640,
250643,
250644,
254745,
254746,
},
["Chieftain's Salve"] = {
250647,
251088,
},
["Touch of the Cosmos"] = {
250648,
},
["Void Orb Channel"] = {
250649,
},
["Encounter Start"] = {
250650,
332151,
},
["General Trigger 1:  Chronicler Arnlek (H)"] = {
250651,
},
["Void Affliction Channel"] = {
250654,
},
["Xibala Spawned DNT"] = {
250657,
},
["Xibala Ping Player"] = {
250659,
},
["Rift Smash"] = {
250660,
250661,
250730,
250850,
251679,
251680,
251681,
},
["Ghostly Haunting"] = {
250665,
255281,
255364,
255468,
},
["Soulburst"] = {
250669,
275243,
1226091,
1226093,
1226095,
1226112,
1226115,
1226117,
1236578,
1239727,
1239728,
1239729,
1297432,
1297433,
},
["Plague Tinged"] = {
250674,
250678,
},
["Something Stirs"] = {
250687,
250688,
250689,
250690,
},
["Coalesced Power"] = {
250692,
250740,
250753,
250756,
250759,
250761,
},
["Arcane Buildup"] = {
250693,
},
["Arrival at Wing 03"] = {
250695,
},
["Enter Holy Area"] = {
250698,
},
["Aggramar Boss Approach"] = {
250700,
250728,
},
["Pyrox Trigger Aura"] = {
250705,
},
["Summon Trigger"] = {
250710,
},
["Animate Sphere"] = {
250715,
250716,
250717,
255731,
255732,
},
["Ribbon of Souls Fountain"] = {
250719,
256668,
},
["Teach Taxi Node: Krokul Hovel"] = {
250720,
},
["Smoldering Rift"] = {
250722,
},
["Check World State"] = {
250731,
251553,
},
["Gravebloom Salve"] = {
250733,
},
["Recording Geography"] = {
250734,
},
["Bloodgorged Crawg"] = {
250735,
},
["Apply Gravebloom Salve"] = {
250736,
},
["Copy Appearance"] = {
250738,
319431,
319542,
460992,
},
["Grave Vision"] = {
250741,
},
["Force Cast Copy Appearance"] = {
250743,
},
["Searchlight"] = {
250744,
},
["Sealed Void Cache Visual"] = {
250745,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Cosmic Glare"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
250912,
},
["Released Sludge"] = {
250764,
},
["Leeching Void"] = {
250765,
250896,
251498,
1262506,
1262507,
},
["Pool of Pure Void"] = {
250766,
},
["Void Leech"] = {
250767,
451311,
451963,
451964,
},
["Whispers of L'ura"] = {
250768,
},
["Holding an Apple"] = {
250769,
},
["Holding a Potion"] = {
250770,
},
["Explosive Munitions"] = {
250771,
250772,
250773,
},
["Loading Cannon"] = {
250774,
252504,
252505,
},
["Chadwick Paxton Forsaken Bleeding"] = {
250778,
},
["Use Matrix Uplink"] = {
250779,
},
["Fixing Chadwick"] = {
250780,
254820,
},
["L'ura's Word"] = {
250781,
},
["Recovering legs..."] = {
250782,
},
["Exothermic Rift"] = {
250789,
},
["Alleria Breaks Free"] = {
250791,
},
["Windrunner's Resolve"] = {
250792,
250794,
},
["Check if all quests are completed"] = {
250795,
},
["Approach Varimathras"] = {
250797,
254650,
},
["Launch Void Elf Unlock Scenario"] = {
250798,
},
["Soul Beam Impact"] = {
250799,
},
["Pyrochlastic Burst"] = {
250800,
250805,
250807,
250808,
250818,
252790,
},
["Boss Coven Defeated"] = {
250806,
},
["Void Orb Visual"] = {
250809,
},
["Enter Ruins Talking Head"] = {
250810,
},
["Brainsucker"] = {
250811,
},
["Eat Fly"] = {
250812,
},
["Hold Hammer and Nail"] = {
250817,
362776,
},
["Breaking..."] = {
250819,
252030,
264391,
},
["Growing Pressure"] = {
250820,
},
["Purifying Flame"] = {
250823,
250825,
251509,
251510,
251699,
251700,
254651,
254652,
267795,
267802,
267803,
267887,
268173,
268176,
268277,
268392,
268393,
268789,
269921,
269922,
270292,
274192,
286466,
286467,
387317,
393434,
},
["Incited"] = {
250826,
250828,
},
["Fel Heart of Argus"] = {
250827,
251493,
251494,
254810,
},
["Vindicaar Teleport Beacon"] = {
250831,
},
["Current Complete Talking Head"] = {
250833,
},
["Void Tendril"] = {
250834,
250846,
250848,
277597,
277652,
277654,
277655,
453395,
},
["Introducing Yourself"] = {
250837,
},
["Completion Event"] = {
250838,
},
["Current Complete Delay"] = {
250839,
},
["Completion Event Delay"] = {
250842,
250843,
},
["Skycaller Gem"] = {
250845,
250849,
250996,
251020,
254999,
},
["Evaporated"] = {
250847,
},
["Destroyed Ship"] = {
250851,
},
["Crashing Ship"] = {
250852,
},
["Cave Glow"] = {
250854,
},
["Summon Wicker Man"] = {
250858,
251555,
},
["Range Check Area Trigger"] = {
250861,
},
["Summon Joan escort NPC"] = {
250862,
},
["Reckless Stomp"] = {
250863,
250868,
290543,
290544,
},
["Ambush 1"] = {
250864,
},
["Favor of the Sea"] = {
250865,
250866,
255452,
},
["Felfire Crash"] = {
250869,
290545,
},
["Coastal Healing Potion"] = {
250870,
252382,
252383,
252384,
},
["Coastal Mana Potion"] = {
250871,
252385,
252386,
252387,
},
["Coastal Rejuvenation Potion"] = {
250872,
252388,
252389,
252390,
},
["Phase Exclusion Aura"] = {
250874,
258437,
},
["Phase Exclusion Aura Cancel"] = {
250875,
},
["Water Cast"] = {
250876,
},
["Vindicaar"] = {
250877,
},
["Lightfoot Potion"] = {
250878,
252394,
252395,
252396,
},
["Netherlight Fortification"] = {
250879,
},
["Felshock Bombardment"] = {
250880,
250885,
250887,
250888,
290546,
290547,
290548,
290549,
},
["Soul Beam Visible DNT"] = {
250881,
},
["Cancel Aura: Soul Beam Visible DNT"] = {
250882,
},
["Kill Credit - Crest of Knowledge"] = {
250884,
},
["Ride Rowboat"] = {
250886,
},
["Vindicaar Goes Gold"] = {
250890,
250892,
},
["Light's Protection"] = {
250893,
250895,
414382,
414397,
414399,
416799,
416806,
461243,
},
["Ambush 2"] = {
250894,
},
["PH Wicker Man Transform"] = {
250902,
},
["Bloody Leap"] = {
250904,
250909,
},
["Teach Taxi Node: Destiny Point"] = {
250905,
},
["Call of the Void Stalker"] = {
250908,
250966,
251035,
251121,
},
["Lovesick"] = {
250911,
},
["Rocket Parachute"] = {
250917,
250921,
361929,
},
["Fel Sludge Immunity"] = {
250924,
},
["Sundering Crash"] = {
250925,
251276,
385762,
386259,
386462,
386665,
386666,
387635,
},
["Sundered Ground"] = {
250926,
},
["Ambient"] = {
250928,
250930,
},
["Whirling Fel"] = {
250929,
},
["Taint of the Blood God"] = {
250932,
},
["Grand Immolation"] = {
250933,
},
["Rusty Claws"] = {
250937,
250938,
},
["Cancel Ride Rowboat"] = {
250940,
},
["Overloaded Skycaller Gem"] = {
250942,
250959,
250995,
},
["Soulorb"] = {
250944,
},
["Cancel Target Hold Oar"] = {
250945,
},
["Advert: I'm a Critter"] = {
250946,
},
["Instakill: Critter"] = {
250948,
},
["Judgment Bolt"] = {
250949,
},
["Vile Expulsion"] = {
250950,
269813,
269836,
269838,
269842,
269843,
},
["Reaping Blades"] = {
250951,
250953,
},
["Lingering Essence"] = {
250954,
},
["Potion of Concealment"] = {
250956,
250960,
252400,
252401,
252402,
},
["Dread Crush"] = {
250961,
250962,
},
["Overpowering Flurry"] = {
250963,
250964,
254431,
254432,
},
["Reverse Cast Judgment Bolt"] = {
250965,
},
["Introduction Conversation"] = {
250967,
250968,
250969,
250970,
250973,
250974,
250975,
250976,
250977,
250978,
250979,
250980,
250981,
250982,
250983,
250984,
250986,
250987,
250988,
250989,
250990,
250991,
250992,
250993,
251003,
251004,
251005,
251006,
251010,
251011,
251012,
251013,
251014,
251015,
251016,
},
["Establishing Base"] = {
250994,
},
["Warn about Skycaller Gem"] = {
250997,
},
["Armor Up"] = {
250999,
},
["Ritual Circle Drawing"] = {
251002,
},
["Step Advance Conversation"] = {
251008,
},
["Credit - Cairn interact"] = {
251019,
},
["Deliver Fish"] = {
251025,
},
["Blistering Chomp"] = {
251026,
},
["Flynn's Flask"] = {
251027,
},
["Erupting Shadows"] = {
251033,
257238,
257240,
257484,
},
["Summon Lightforged Combatant Battleground"] = {
251036,
},
["Summon Flynn Escort"] = {
251037,
},
["Void Ethereal Spawn"] = {
251038,
},
["Rending Clip"] = {
251040,
254320,
},
["Teleport: The Vindicaar"] = {
251041,
},
["Dread Rush"] = {
251042,
251043,
},
["Explosive Fel Rune"] = {
251047,
251048,
},
["Pig Heart"] = {
251049,
},
["Explosions"] = {
251052,
251060,
},
["Tunnelport"] = {
251053,
251054,
251055,
251056,
},
["Seeping Claws"] = {
251058,
},
["Flynn Throws Flask"] = {
251065,
},
["Polymorph: Talbuk"] = {
251073,
},
["Grand Lector's Fury"] = {
251075,
251103,
251111,
},
["Circle of Light"] = {
251076,
251077,
348540,
},
["Dark Visions"] = {
251083,
},
["Grind Ingredients"] = {
251087,
},
["Crash Down"] = {
251089,
282245,
283394,
287796,
287797,
321035,
321036,
321090,
428775,
435457,
435513,
435514,
435737,
435742,
435761,
435763,
},
["Order Bombardment"] = {
251091,
},
["Dread Swing"] = {
251094,
},
["Purple Path"] = {
251095,
},
["Orange Path"] = {
251097,
},
["Green Path"] = {
251098,
},
["Erupting Crack"] = {
251100,
},
["Purple Path Cat Marks"] = {
251101,
},
["Cloak of the Antoran"] = {
251104,
},
["Chest of the Antoran"] = {
251105,
},
["Beat Da Drums - Ritual"] = {
251106,
},
["Shoulders of the Antoran"] = {
251107,
},
["Helm of the Antoran"] = {
251108,
},
["Leggings of the Antoran"] = {
251109,
},
["Gloves of the Antoran"] = {
251110,
},
["Plant Bomb"] = {
251112,
251174,
251175,
},
["Embedded Spores"] = {
251123,
},
["Arcanetic Rending"] = {
251125,
},
["Glacial Sphere"] = {
251128,
251130,
},
["Righteous Shield"] = {
251133,
251134,
},
["Void Elf Void Storm"] = {
251139,
262605,
},
["Serving Platter"] = {
251140,
280936,
299038,
301745,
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
466054,
},
["Sea Mist Potion"] = {
251143,
252397,
252398,
252399,
},
["Whoosh!"] = {
251148,
251149,
275326,
275327,
275328,
275329,
275330,
},
["Blade of the High Exarch"] = {
251150,
268742,
268753,
343088,
},
["Spore Stalk"] = {
251153,
},
["Fel Wave"] = {
251155,
251156,
},
["Punishing Crash"] = {
251159,
},
["Fel Cross"] = {
251160,
422396,
432774,
},
["Fel Fan"] = {
251161,
},
["Unstable Concoctions"] = {
251163,
251164,
},
["Downward Smash"] = {
251166,
316954,
},
["Override"] = {
251167,
267009,
338480,
397828,
397829,
397835,
397836,
397837,
397839,
397840,
397841,
397845,
406532,
431710,
431712,
431797,
461552,
461554,
461564,
461565,
461566,
461567,
461624,
461626,
461627,
},
["Crackling Fel"] = {
251170,
251172,
251173,
},
["Turalyon Talkie 1"] = {
251171,
},
["Turalyon Talkie 2"] = {
251177,
},
["Turalyon Talkie 3"] = {
251178,
},
["Turalyon Talkie 4"] = {
251179,
},
["Turalyon Talkie 5"] = {
251180,
},
["Turalyon Talkie 6"] = {
251181,
},
["Turalyon Talkie 7"] = {
251182,
},
["8.0 Nazmir Hand-off - Summons Aura"] = {
251183,
},
["Maintain Rokhan Summoning"] = {
251184,
251236,
},
["Leaping Thrash"] = {
251187,
251188,
257969,
257970,
257971,
264682,
264683,
323107,
323110,
330693,
330694,
427292,
427293,
428096,
428097,
454629,
454630,
454634,
},
["Shipyard Explosion"] = {
251189,
},
["Ghost Shark"] = {
251191,
},
["Unleash the Light"] = {
251192,
},
["Sorvos State"] = {
251193,
},
["Maintain Jo'Chunga Summoning"] = {
251195,
256335,
},
["Summon Narez"] = {
251196,
},
["Maintain Bwu'ja Summoning"] = {
251197,
},
["Maintain Narez Summoning"] = {
251200,
},
["Maintain Zel'duk Summoning"] = {
251201,
},
["Summon Zel'duk"] = {
251202,
},
["Cosmetic - Demonic Circle (scale x2; Visual in Front)"] = {
251204,
},
["Tell Rebecca to Move onto the Path for the Escort"] = {
251207,
},
["Void Elf Voidwraith Portal Visual"] = {
251208,
},
["Trawler Totem"] = {
251211,
251216,
},
["Rift Boss Spawn"] = {
251212,
},
["Tear Down"] = {
251218,
1227756,
},
["Poke Rokhan"] = {
251221,
},
["Unstable Fel Crystal"] = {
251225,
251233,
},
["Baldrazar Intro Convo"] = {
251227,
},
["Reanimate construct"] = {
251229,
251237,
},
["Steelskin Potion"] = {
251231,
252334,
252335,
252336,
},
["Cancel Rokhan Summon"] = {
251239,
},
["Cancel Aura: Critter Advert"] = {
251241,
},
["Dread Inspiration"] = {
251245,
},
["Brutish Slam"] = {
251246,
},
["Destroying Soul Coffer"] = {
251249,
},
["Keula's Helper"] = {
251253,
251257,
},
["Feast of the Fishes"] = {
251254,
251258,
},
["Scare Pterrordax"] = {
251262,
251263,
},
["Fel Backdraft"] = {
251265,
251266,
},
["Alpaca Feeding Whistle"] = {
251267,
},
["Ghostly Troll Child - Complete"] = {
251270,
},
["Pterrorfying Roar"] = {
251274,
},
["Screaming Pterrordax"] = {
251275,
},
["Corrupted Blades"] = {
251279,
251280,
251281,
251282,
},
["Come to me"] = {
251283,
},
["Obey"] = {
251284,
},
["Void Tentacles"] = {
251285,
1269866,
1269878,
},
["Arrow (Miss)"] = {
251287,
},
["Sezahjin's Trusty Vulture Bow"] = {
251288,
},
["Take Copper"] = {
251289,
251297,
},
["Summon Corbyn"] = {
251291,
},
["Claw Hands"] = {
251292,
},
["Give Copper"] = {
251294,
},
["Maze"] = {
251301,
251304,
},
["Colossal Blowback"] = {
251302,
330461,
338362,
},
["Transmute: Herbs to Ore"] = {
251305,
},
["Transmute: Herbs to Cloth"] = {
251306,
},
["Transmute: Ore to Gems"] = {
251311,
},
["Underlight Emerald"] = {
251315,
},
["Potion of Bursting Blood"] = {
251316,
252341,
252342,
252343,
265514,
},
["Imperious Beam"] = {
251317,
251318,
251319,
},
["Form of the Great Eagle"] = {
251320,
},
["Caustic Leakage"] = {
251324,
251325,
},
["Spit Tar"] = {
251329,
},
["Oily Slap"] = {
251330,
},
["Dusk Strike"] = {
251337,
251338,
251339,
},
["Unearthly Howl"] = {
251341,
300858,
},
["Flynn's Spyglass"] = {
251342,
280097,
},
["Bloodform"] = {
251344,
254119,
},
["_JKL - EF test"] = {
251351,
},
["Focusing Power"] = {
251356,
},
["Vile Swipe"] = {
251358,
316192,
},
["Shadowy Ghost Visual Angry"] = {
251361,
},
["Construct Building"] = {
251362,
251407,
251410,
251476,
251477,
255867,
255868,
255869,
259031,
259176,
259559,
259560,
259992,
260017,
260024,
260039,
264536,
273957,
273964,
274325,
274328,
274331,
274333,
274334,
274378,
274381,
274535,
274537,
},
["Staff of the Frosty Cavedweller"] = {
251364,
253085,
253705,
265287,
265693,
265694,
265695,
},
["Teleport A- Start"] = {
251367,
},
["Teleport B - Dismantled Portal"] = {
251368,
},
["Teleport C - Image of Saprish"] = {
251369,
},
["Teleport D - Voidforge"] = {
251370,
},
["Seaweed Credit"] = {
251371,
},
["Dark Spores"] = {
251378,
251379,
251380,
252072,
252073,
252134,
},
["Quad Strike"] = {
251386,
251399,
},
["Baleful Beam"] = {
251388,
},
["Old God Dissolve Out"] = {
251389,
},
["Destroy Door"] = {
251391,
258059,
},
["Frenzied"] = {
251392,
461978,
},
["Ethereal Talkie 01"] = {
251393,
},
["Ethereal Talkie 02"] = {
251394,
},
["Ethereal Talkie 03"] = {
251395,
},
["Ethereal Talkie 04"] = {
251396,
},
["Summon Finale Gate"] = {
251397,
},
["Close Finale Gate"] = {
251398,
},
["Carry Scythe"] = {
251400,
},
["Uncontrollable"] = {
251401,
},
["Carry Bundle"] = {
251405,
},
["Kill Credit: Peon"] = {
251415,
},
["Summon Peon"] = {
251420,
258411,
},
["Legion Ship Invasion Spawn"] = {
251446,
},
["Corrupting Maw"] = {
251447,
254760,
},
["Ensemble: Burnished Triumvirate Armor"] = {
251449,
},
["Ensemble: Light-Woven Triumvirate Regalia"] = {
251451,
},
["Pit Slag"] = {
251452,
251455,
251456,
251457,
},
["Ensemble: Sterling Triumvirate Chainmail"] = {
251453,
},
["Ensemble: Venerated Triumvirate Battleplate"] = {
251454,
},
["Abyssal Embrace"] = {
251458,
442422,
},
["Void Stalking"] = {
251459,
251461,
},
["Training Course - Ping Devilsaur & Finale Handler"] = {
251460,
},
["Throw Wreckage"] = {
251462,
},
["Vindicaar Matrix Crystal"] = {
251463,
255529,
},
["Credit - Evelyn Pare"] = {
251464,
},
["Infernal Infusion"] = {
251466,
},
["Druid Transform Visual"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
},
["Burning Cleave"] = {
251473,
1264093,
},
["Restriction Aura [DNT]"] = {
251474,
282270,
},
["Vindicaar Destroys Door"] = {
251475,
},
["Infuse Light"] = {
251479,
},
["Vile Spew"] = {
251488,
256851,
1286778,
1286785,
1286869,
1286974,
},
["Protective Shielding"] = {
251501,
},
["Absorbing Lifeforce"] = {
251503,
268180,
},
["Upgrade Building"] = {
251511,
251512,
259524,
259525,
260082,
260085,
274329,
274330,
274525,
274526,
274547,
274550,
},
["Holy Onslaught"] = {
251521,
251522,
},
["Arcanetic Blowback"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
},
["Divine Fist"] = {
251532,
269919,
},
["Summon Hunter's Freed Ghost"] = {
251536,
},
["Call Sar'jun"] = {
251537,
},
["Locus-Walker's Gift"] = {
251538,
251539,
251543,
251561,
},
["Anti-Eject"] = {
251540,
},
["Tell Riders to Abandon Vehicle"] = {
251544,
},
["Credit - Wicker Burned"] = {
251545,
},
["Brazier's Warmth"] = {
251547,
},
["Hunter Phase Exclusion Aura"] = {
251551,
},
["Hunter Phase Exclusion Aura Cancel"] = {
251552,
},
["Kill Credit - Dangerous Dino"] = {
251554,
},
["Phase Exclusion"] = {
251556,
253002,
253872,
254186,
254939,
259526,
264152,
},
["Cancel Phase Exclusion"] = {
251557,
253003,
254179,
254187,
254940,
259528,
264156,
},
["Ping Wicker Man"] = {
251558,
},
["Sur'jan's Grappling Hook"] = {
251559,
},
["Current Complete Conversation"] = {
251560,
},
["Crippling Cold"] = {
251563,
251564,
397644,
397700,
397729,
397730,
397761,
},
["Purple Team"] = {
251567,
251578,
},
["Aura of Dissipation"] = {
251568,
},
["Soulbomb"] = {
251570,
260227,
},
["Soulbomb Detonation"] = {
251571,
},
["Soulburst Detonation"] = {
251572,
},
["Priest Phase Exclusion Aura"] = {
251573,
},
["Priest Phase Exclusion Aura Cancel"] = {
251574,
},
["Tell Mercy to Move to Loc B"] = {
251576,
},
["Purple Team Horde"] = {
251579,
},
["Cosmetic - Infected Corpse"] = {
251583,
},
["Burn Totem"] = {
251584,
},
["Burst of Shadow"] = {
251585,
260483,
},
["Infuse Shadow"] = {
251587,
},
["Divine Barrage"] = {
251590,
251591,
251593,
},
["Burnt Corpse"] = {
251596,
},
["Eldritch Bolt"] = {
251601,
},
["On Fire, Dissolve"] = {
251602,
},
["Worship"] = {
251603,
307003,
337359,
},
["Dead Infected Corpse"] = {
251604,
},
["Dead Infected Corpse On Fire"] = {
251607,
},
["Velen's Staff"] = {
251608,
},
["Summon Stoat"] = {
251610,
},
["Siphoning Souls"] = {
251615,
251663,
},
["Blood Bond"] = {
251616,
337957,
337960,
1267028,
1267032,
1267044,
1277365,
},
["Urok's Area Trigger"] = {
251629,
},
["Rite of Binding"] = {
251630,
},
["Divine Drive"] = {
251631,
},
["Searing Power"] = {
251636,
251914,
254457,
},
["Poke Urok"] = {
251639,
},
["Light's Radiance"] = {
251640,
251643,
251644,
252712,
252717,
},
["Astral Healing Potion"] = {
251645,
251646,
251651,
251658,
},
["Leave Wicker Man"] = {
251647,
251648,
},
["Loti's Totem"] = {
251650,
251652,
251685,
272027,
},
["Wicker Man Eject"] = {
251653,
251655,
251669,
},
["Update Zone Auras and Phase Shift - 1 Second Delay"] = {
251654,
},
["Corrupting Rune"] = {
251656,
},
["Sur'jan's Might"] = {
251664,
},
["Check if part 1 quests have all been accepted"] = {
251670,
255816,
},
["Insignia of the Grand Army"] = {
251671,
251977,
},
["Fury of the Grand Army"] = {
251673,
251926,
},
["Elder's Wrath"] = {
251683,
},
["Voidforge Active"] = {
251686,
251688,
},
["Check if part 1 quests have all been completed"] = {
251687,
},
["Matron's Rage"] = {
251689,
251690,
},
["Azerite Powder Keg"] = {
251693,
251694,
251695,
280820,
280821,
280833,
},
["Wrath Bolt"] = {
251703,
},
["Fel Rampage"] = {
251706,
},
["Training Course - Ping Finale Handler - Bait Event"] = {
251710,
},
["Tar Expulsion"] = {
251714,
251715,
251716,
},
["Pa'ku Pet"] = {
251717,
},
["Grime Smash"] = {
251718,
},
["Reset Spell"] = {
251720,
},
["Tackle"] = {
251723,
},
["Choice: Void Elf"] = {
251724,
},
["Choice: Lightforged Draenei"] = {
251725,
},
["Ancient Ward"] = {
251727,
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
["Ancient Boon"] = {
251728,
},
["Ancient Blessing"] = {
251729,
},
["Fel Orbs"] = {
251731,
251732,
251733,
251734,
},
["Wave of Destruction"] = {
251736,
},
["Winds of Torment"] = {
251739,
251740,
},
["Oppressive Darkness"] = {
251743,
447023,
447025,
447042,
447047,
447049,
447075,
447104,
447107,
447112,
447119,
447120,
447150,
447154,
447236,
447237,
450633,
450635,
463083,
1248709,
1270255,
},
["Mass Fel Eruption"] = {
251745,
251747,
},
["Ata the Winglord"] = {
251746,
252916,
257179,
289965,
289967,
},
["Item - Hunter T21 Survival 2P Bonus"] = {
251751,
},
["Item - Hunter T21 Survival 4P Bonus"] = {
251752,
},
["Item - Hunter T21 Marksmanship 4P Bonus"] = {
251753,
},
["Item - Hunter T21 Marksmanship 2P Bonus"] = {
251754,
},
["Item - Hunter T21 Beast Mastery 2P Bonus"] = {
251755,
},
["Item - Hunter T21 Beast Mastery 4P Bonus"] = {
251756,
},
["Item - Shaman T21 Elemental 2P Bonus"] = {
251757,
},
["Item - Shaman T21 Elemental 4P Bonus"] = {
251758,
},
["Dread Scythe"] = {
251759,
251763,
251766,
251768,
},
["Blood Drainer Death"] = {
251760,
251775,
251784,
},
["Item - Shaman T21 Enhancement 4P Bonus"] = {
251761,
},
["Item - Shaman T21 Enhancement 2P Bonus"] = {
251762,
},
["Item - Shaman T21 Restoration 2P Bonus"] = {
251764,
},
["Item - Shaman T21 Restoration 4P Bonus"] = {
251765,
},
["Item - Demon Hunter T21 Havoc 2P Bonus"] = {
251767,
},
["Item - Demon Hunter T21 Havoc 4P Bonus"] = {
251769,
},
["Item - Demon Hunter T21 Vengeance 2P Bonus"] = {
251770,
},
["Volatile Lava"] = {
251772,
251773,
251916,
252649,
},
["Item - Demon Hunter T21 Vengeance 4P Bonus"] = {
251774,
},
["Item - Rogue T21 Assassination 2P Bonus"] = {
251776,
},
["Item - Rogue T21 Assassination 4P Bonus"] = {
251777,
},
["Item - Rogue T21 Outlaw 2P Bonus"] = {
251778,
},
["Edge of Obliteration"] = {
251779,
251815,
252049,
252152,
255826,
255839,
258687,
342066,
342067,
342068,
342585,
342586,
342587,
342658,
343027,
},
["Bloody Pool"] = {
251781,
251782,
252019,
252024,
},
["Item - Rogue T21 Outlaw 4P Bonus"] = {
251783,
},
["Item - Rogue T21 Subtlety 2P Bonus"] = {
251785,
},
["Pilot Warframe"] = {
251786,
251807,
},
["Item - Rogue T21 Subtlety 4P Bonus"] = {
251788,
},
["Item - Druid  T21 Feral 2P Bonus"] = {
251789,
},
["Item - Druid  T21 Feral 4P Bonus"] = {
251790,
},
["Item - Druid  T21 Guardian 2P Bonus"] = {
251791,
},
["Item - Druid  T21 Guardian 4P Bonus"] = {
251792,
},
["Teach Taxi Node: Xenedar"] = {
251793,
},
["Wounded Rage"] = {
251797,
},
["Rending Flurry"] = {
251798,
251799,
},
["Item - Druid  T21 Balance 2P Bonus"] = {
251803,
},
["Cragscaler Steed"] = {
251804,
},
["Destroying..."] = {
251805,
1301132,
},
["Item - Druid  T21 Balance 4P Bonus"] = {
251809,
},
["Sorrow"] = {
251810,
252921,
253022,
},
["Blood Troll Disguise"] = {
251811,
},
["Wisdom of the Grand Army"] = {
251812,
251930,
},
["Item - Druid  T21 Restoration 2P Bonus"] = {
251813,
},
["Item - Druid  T21 Restoration 4P Bonus"] = {
251814,
},
["Urgency of the Grand Army"] = {
251817,
251929,
},
["Breakable WALean 02 (Female Only, No Weapon Flip)"] = {
251818,
},
["Breakable WALean 02 (Female Only)"] = {
251819,
},
["Breakable WALean 01"] = {
251820,
},
["Item - Monk T21 Windwalker 2P Bonus"] = {
251821,
},
["Item - Monk T21 Windwalker 4P Bonus"] = {
251823,
},
["Item - Monk T21 Mistweaver 2P Bonus"] = {
251825,
},
["Item - Monk T21 Mistweaver 4P Bonus"] = {
251826,
},
["Light Cannon"] = {
251827,
251828,
},
["Item - Monk T21 Brewmaster 2P Bonus"] = {
251829,
},
["Item - Monk T21 Brewmaster 4P Bonus"] = {
251830,
},
["Item - Priest T21 Holy 2P Bonus"] = {
251831,
},
["Transmute: Expulsom"] = {
251832,
},
["Flask of the Currents"] = {
251836,
252348,
252349,
252350,
},
["Flask of Endless Fathoms"] = {
251837,
252351,
252352,
252353,
},
["Flask of the Vast Horizon"] = {
251838,
252354,
252355,
252356,
},
["Flask of the Undertow"] = {
251839,
252357,
252358,
252359,
},
["Followed"] = {
251840,
},
["Item - Priest T21 Holy 4P Bonus"] = {
251842,
},
["Item - Priest T21 Discipline 2P Bonus"] = {
251843,
},
["Item - Priest T21 Discipline 4P Bonus"] = {
251844,
},
["Item - Priest T21 Shadow 2P Bonus"] = {
251845,
},
["Item - Priest T21 Shadow 4P Bonus"] = {
251846,
},
["Item - Warlock T21 Affliction 2P Bonus"] = {
251847,
},
["Item - Warlock T21 Affliction 4P Bonus"] = {
251849,
},
["Item - Warlock T21 Demonology 2P Bonus"] = {
251851,
},
["Item - Warlock T21 Demonology 4P Bonus"] = {
251852,
},
["Breakable WASit"] = {
251853,
},
["Item - Warlock T21 Destruction 2P Bonus"] = {
251854,
},
["Item - Warlock T21 Destruction 4P Bonus"] = {
251855,
},
["Breakable WAGuardStand 01"] = {
251856,
},
["Item - Mage T21 Fire 2P Bonus"] = {
251857,
},
["Item - Mage T21 Fire 4P Bonus"] = {
251858,
},
["Item - Mage T21 Frost 2P Bonus"] = {
251859,
},
["Item - Mage T21 Frost 4P Bonus"] = {
251860,
},
["Item - Mage T21 Arcane 2P Bonus"] = {
251861,
},
["Item - Mage T21 Arcane 4P Bonus"] = {
251862,
},
["Item - Paladin T21 Holy 2P Bonus"] = {
251863,
},
["Breakable WAGuardStand 01 (Casual Head)"] = {
251864,
},
["Item - Paladin T21 Holy 4P Bonus"] = {
251865,
},
["Item - Paladin T21 Retribution 2P Bonus"] = {
251867,
},
["Item - Paladin T21 Retribution 4P Bonus"] = {
251868,
},
["Item - Paladin T21 Protection 2P Bonus"] = {
251869,
},
["Item - Paladin T21 Protection 4P Bonus"] = {
251870,
},
["Item - Death Knight T21 Unholy 2P Bonus"] = {
251871,
},
["Item - Death Knight T21 Unholy 4P Bonus"] = {
251872,
},
["Item - Death Knight T21 Frost 2P Bonus"] = {
251873,
},
["Beam Up"] = {
251874,
},
["Item - Death Knight T21 Frost 4P Bonus"] = {
251875,
},
["Item - Death Knight T21 Blood 2P Bonus"] = {
251876,
},
["Item - Death Knight T21 Blood 4P Bonus"] = {
251877,
},
["Item - Warrior T21 Arms 2P Bonus"] = {
251878,
},
["Item - Warrior T21 Arms 4P Bonus"] = {
251879,
},
["Item - Warrior T21 Fury 2P Bonus"] = {
251880,
},
["Item - Warrior T21 Fury 4P Bonus"] = {
251881,
},
["Item - Warrior T21 Protection 2P Bonus"] = {
251882,
251883,
},
["Fire Enchanted"] = {
251888,
251917,
},
["Fiery Release"] = {
251890,
251891,
252575,
},
["Fel Chitin"] = {
251892,
251893,
},
["Burning Steps"] = {
251896,
251900,
251918,
474231,
474234,
474235,
},
["Farseer Totem"] = {
251899,
},
["Molten Lava"] = {
251901,
252735,
},
["Shoot Bola"] = {
251902,
251909,
},
["Return to the Terrace"] = {
251903,
},
["Thistlevine Seedling"] = {
251905,
},
["Launch Nightborne Unlock Scenario"] = {
251908,
},
["Imminent Apocalypse"] = {
251910,
253054,
},
["Searing Rune"] = {
251915,
},
["Searing Runes"] = {
251919,
},
["Fiery Mortars"] = {
251924,
251931,
251933,
},
["Unstable Portals"] = {
251925,
},
["Winds of Kareth"] = {
251927,
251928,
251938,
251939,
},
["Petrified Forest World Quests"] = {
251934,
},
["Chilling Nova"] = {
251940,
},
["Frozen Armor"] = {
251941,
},
["Bulwark of Flame"] = {
251946,
255587,
},
["Wave of Flame"] = {
251947,
251948,
410629,
410639,
},
["Hammer-Forged"] = {
251949,
251952,
},
["Vile Bite"] = {
251953,
1282244,
},
["Voice of Pa'ku"] = {
251954,
251956,
251978,
},
["Eye of the Hounds"] = {
251963,
255768,
255769,
},
["Damage to Self (90%)"] = {
251965,
},
["Dread Plague"] = {
251966,
252063,
1240996,
1242564,
},
["Eye of Shatug"] = {
251967,
256718,
},
["Eye of F'harg"] = {
251968,
256719,
},
["Rescue Trooper"] = {
251973,
},
["Flamewreathed"] = {
251974,
},
["Drag Trooper"] = {
251976,
},
["Torndao"] = {
251979,
},
["Dripping Venom"] = {
251980,
},
["Carrying Azerite Cannonball"] = {
251982,
},
["Ashvane Cannon Visual"] = {
251983,
},
["Attack Prey"] = {
251988,
},
["Felshard Explosion"] = {
251995,
},
["Workshop"] = {
251998,
274619,
282599,
285162,
},
["Eonar Cosmetic Wisp"] = {
252003,
},
["Infected Beast"] = {
252004,
},
["Skeletal Infection"] = {
252006,
},
["Crashing Fissure"] = {
252008,
252009,
},
["Fel Emanations"] = {
252010,
252011,
},
["Wrangled"] = {
252012,
316323,
377613,
},
["Boss Spawned"] = {
252015,
},
["Ritual Stone Area Trigger"] = {
252016,
},
["Empowering Ritual"] = {
252020,
252028,
252047,
},
["Eonar Cosmetic Fireflies"] = {
252021,
},
["Conduit of Zem'lan"] = {
252022,
},
["Twin Felbeams"] = {
252023,
},
["Swap Hounds"] = {
252025,
252074,
252075,
255770,
255771,
},
["Check if part 2 quests have all been completed"] = {
252026,
253241,
},
["Consume Spore Stalk"] = {
252029,
},
["Succor"] = {
252031,
},
["Scattering Blast"] = {
252035,
252123,
260495,
},
["Majestic Roar"] = {
252037,
},
["Sovereign's Tear"] = {
252038,
},
["Eonar Cosmetic Bird"] = {
252039,
},
["Check if part 3 quests have all been completed"] = {
252043,
},
["Invigorating Mushroom"] = {
252048,
252050,
252052,
},
["Crippling Burst"] = {
252057,
},
["Broken Soul Fragment"] = {
252060,
},
["Broken Essence"] = {
252061,
252062,
},
["Cleansing Fire"] = {
252066,
1312161,
1312290,
},
["7.3 Rifts - Blood - Blood Vial Stalker"] = {
252068,
},
["Cosmetic - Interactable"] = {
252082,
},
["Sacred Vines"] = {
252083,
252084,
252085,
252086,
252093,
},
["Light Speed"] = {
252088,
},
["Craft Quintet"] = {
252089,
},
["Rustling"] = {
252092,
},
["Exposed Flank"] = {
252094,
459861,
459864,
},
["In for the Kill"] = {
252095,
},
["Warm Hearth"] = {
252096,
},
["Void Stream Effect"] = {
252102,
252104,
},
["Chaos Shatter"] = {
252106,
},
["Anti-Air Fire"] = {
252107,
},
["Shadow Fragment"] = {
252108,
},
["Blood Sacrifice to Zem'lan"] = {
252110,
},
["Spore Filled"] = {
252113,
},
["Targeted Focus"] = {
252118,
},
["Spore Pool"] = {
252119,
252120,
252289,
},
["Maddening Spores"] = {
252121,
252122,
252338,
},
["AI Cast - Blood Sacrifice to Zem'lan"] = {
252124,
},
["Red Rune State"] = {
252125,
},
["Check if part 2 quests have been accepted"] = {
252127,
},
["Knockoff"] = {
252128,
},
["Throwing Rock"] = {
252130,
},
["Blue Rune State"] = {
252133,
},
["Spore Laden"] = {
252135,
},
["Edge of Obliteration Warning Vis"] = {
252136,
},
["Fel Enraged"] = {
252137,
},
["Earthen Strength"] = {
252141,
},
["Earth Shock Overload"] = {
252143,
381725,
},
["Summon Manabound Familiar"] = {
252145,
},
["Overload Familiar"] = {
252146,
252147,
},
["Exposed Elements"] = {
252151,
260694,
269808,
},
["Ritual Trance"] = {
252155,
252156,
},
["Summon Bat"] = {
252163,
},
["Betrayer's Fury"] = {
252165,
},
["Kill Credit: Northeastern Foothold"] = {
252167,
},
["Kill Credit: Southern Foothold"] = {
252168,
},
["Consumed Spores"] = {
252173,
},
["Energized Vine"] = {
252176,
252183,
},
["Corrupt Spore Stalk"] = {
252177,
},
["Arcanetic Ward"] = {
252178,
},
["Eldritch Strike"] = {
252181,
},
["Crystalline Defense Grid"] = {
252184,
252186,
252187,
252188,
},
["Arcanetic Flash"] = {
252189,
},
["Taxi Node: Conservatory of the Arcane"] = {
252192,
},
["Lightforged Beacon: Conservatory of the Arcane"] = {
252193,
},
["Lightforged Beacon: Prophet's Reflection"] = {
252194,
},
["Taxi Node: Prophet's Reflection"] = {
252195,
},
["Lightforged Beacon: Shadowguard Incursion"] = {
252196,
},
["Taxi Node: Shadowguard Incursion"] = {
252197,
},
["Greater Mage Ward"] = {
252198,
},
["Lightforged Beacon: Triumvirate's End"] = {
252199,
},
["Taxi Node: Triumvirate's End"] = {
252200,
},
["Lightforged Beacon: Krokul Hovel"] = {
252201,
},
["Lightforged Beacon: Destiny Point"] = {
252203,
},
["Mystic Barrage"] = {
252204,
252205,
},
["Steel Weapons"] = {
252214,
},
["Tiger Dash"] = {
252216,
},
["Taxi Node: City Center"] = {
252219,
254089,
},
["Lightforged Beacon: City Center"] = {
252220,
},
["Azerite Cannonball"] = {
252230,
252231,
},
["Ignore Snare Effects"] = {
252235,
},
["Consume Azerite Cannonball"] = {
252238,
},
["Urok Stomp"] = {
252239,
},
["Pull Fire"] = {
252241,
},
["Defensive Matrix"] = {
252242,
368021,
},
["Choose Matrix"] = {
252243,
},
["Emblazoned"] = {
252244,
},
["Offensive Matrix"] = {
252245,
252247,
},
["Neutral ForceReaction"] = {
252246,
},
["Temporal Instability"] = {
252249,
252263,
},
["Teach Taxi Node: Hope's Landing"] = {
252251,
},
["Teach Taxi Node: Northeastern Camp"] = {
252252,
},
["Teach Taxi Node: Southern Camp"] = {
252253,
},
["Carry Bomb"] = {
252260,
464637,
},
["Quaking Spike"] = {
252261,
375033,
378040,
381610,
},
["Quaking Ground"] = {
252262,
257624,
257625,
375021,
376267,
376268,
378028,
378037,
},
["Frost Patch"] = {
252265,
252266,
282410,
282414,
341919,
341920,
341922,
341923,
1297648,
},
["Snow Orb"] = {
252267,
252268,
},
["Strange Scent"] = {
252275,
},
["Virulent Poisons"] = {
252277,
381543,
},
["Vizier's Celerity"] = {
252278,
},
["Grand Nova"] = {
252279,
},
["Volatile Soul"] = {
252280,
},
["Unleashed Familiars"] = {
252281,
252282,
},
["Sharpened Sabers"] = {
252285,
},
["Revealing Howl"] = {
252286,
},
["Reverse Cast Ride Ashvane Cannon"] = {
252287,
},
["Ride Ashvane Cannon"] = {
252288,
},
["Hold Up"] = {
252290,
},
["Reforging Armory Key Trigger"] = {
252293,
},
["Conversation: Wagon Departs"] = {
252294,
},
["Create Blood Troll Disguise"] = {
252296,
},
["Ashvane Co. Supplies Destroyed"] = {
252298,
},
["Conversation: Jorak Confronted"] = {
252299,
},
["Conversation: Jorak Spotted"] = {
252306,
},
["TEST  - Dripping Wet"] = {
252307,
},
["Test - Decal Wet"] = {
252308,
},
["Eldritch Crash"] = {
252311,
252312,
252313,
334923,
},
["Energy Breach"] = {
252315,
252316,
252317,
},
["Teach Taxi Node: Stygian Wake"] = {
252319,
},
["Stabbed"] = {
252321,
252323,
258898,
258900,
258912,
1249336,
},
["Credit Pulse- Stuck in P Phase"] = {
252325,
},
["Doug Test - Dancing Blade"] = {
252326,
},
["Bloody Channel Cosmetic"] = {
252327,
},
["Cross Strike"] = {
252329,
329764,
329765,
},
["Fel Shiv"] = {
252330,
},
["Potion of Replenishment"] = {
252337,
252339,
252340,
252753,
},
["Potion of Rising Death"] = {
252344,
252345,
252346,
269853,
271292,
},
["Void Howl"] = {
252347,
1244917,
1245058,
1245059,
1245070,
1245301,
1245302,
1285374,
1285375,
},
["Endless Tincture of Renewed Combat"] = {
252361,
252362,
252363,
265476,
265477,
},
["Inoculation"] = {
252364,
433290,
},
["Siren's Alchemist Stone"] = {
252368,
252369,
252370,
},
["Endless Tincture of Fractional Power"] = {
252376,
252377,
252378,
},
["Surging Alchemist Stone"] = {
252379,
252380,
252381,
},
["Demitri's Draught of Deception"] = {
252391,
252392,
252393,
},
["Urchin Teleport"] = {
252404,
},
["Riverbud"] = {
252405,
252406,
252407,
},
["Star Moss"] = {
252408,
252409,
252410,
},
["Akunda's Bite"] = {
252411,
252412,
252413,
},
["Dark Palm Strike"] = {
252414,
},
["Winter's Kiss"] = {
252415,
252416,
252417,
},
["Siren's Pollen"] = {
252418,
252419,
252420,
},
["Sea Stalk"] = {
252421,
252422,
252423,
},
["Anchor Weed"] = {
252424,
252425,
252426,
},
["Herbalism Technique: Riverbud (Rank 1)"] = {
252427,
},
["Herbalism Technique: Riverbud (Rank 2)"] = {
252428,
},
["Herbalism Technique: Riverbud (Rank 3)"] = {
252429,
},
["Herbalism Technique: Star Moss (Rank 1)"] = {
252430,
},
["Herbalism Technique: Star Moss (Rank 2)"] = {
252431,
},
["Herbalism Technique: Star Moss (Rank 3)"] = {
252432,
},
["Herbalism Technique: Akunda's Bite (Rank 1)"] = {
252433,
},
["Herbalism Technique: Akunda's Bite (Rank 2)"] = {
252434,
},
["Herbalism Technique: Akunda's Bite (Rank 3)"] = {
252435,
},
["Herbalism Technique: Winter's Kiss (Rank 1)"] = {
252436,
},
["Herbalism Technique: Winter's Kiss (Rank 2)"] = {
252437,
},
["Herbalism Technique: Winter's Kiss (Rank 3)"] = {
252439,
},
["Herbalism Technique: Siren's Pollen (Rank 1)"] = {
252440,
},
["Herbalism Technique: Siren's Pollen (Rank 2)"] = {
252441,
},
["Herbalism Technique: Siren's Pollen (Rank 3)"] = {
252442,
},
["Herbalism Technique: Sea Stalk (Rank 1)"] = {
252443,
},
["Herbalism Technique: Sea Stalk (Rank 2)"] = {
252444,
},
["Herbalism Technique: Sea Stalk (Rank 3)"] = {
252445,
},
["Herbalism Technique: Anchor Weed (Rank 1)"] = {
252446,
},
["Herbalism Technique: Anchor Weed (Rank 2)"] = {
252447,
},
["Herbalism Technique: Anchor Weed (Rank 3)"] = {
252448,
},
["Cosmetic - Chef's Hat visual for Troggs"] = {
252449,
},
["Crushing Blast"] = {
252450,
252451,
252453,
},
["Zealot's Strike"] = {
252454,
},
["Legion's Might"] = {
252455,
},
["Fel Fist"] = {
252460,
},
["Felhunter's Blow"] = {
252461,
},
["Fel Sundering"] = {
252463,
},
["Cosmetic Fade In"] = {
252464,
},
["Executioner's Cleave"] = {
252465,
},
["Radiance Blast"] = {
252468,
252469,
},
["Bunker Call Down"] = {
252471,
},
["Dark Force"] = {
252473,
299051,
299055,
299056,
299061,
330890,
},
["Umbral Crunch"] = {
252474,
},
["Touch of the Void"] = {
252475,
310956,
310959,
310967,
1266856,
},
["Dread Bolt"] = {
252476,
266460,
288966,
288970,
289972,
289973,
1307184,
},
["Moving"] = {
252477,
272075,
275871,
319693,
330076,
330078,
},
["AI Cast - Moving"] = {
252478,
330066,
},
["Tethered Goods Visual (Barrel)"] = {
252480,
},
["Kul Tiras Rope Beam"] = {
252481,
252554,
},
["Tethered Goods"] = {
252484,
},
["Permanent Feign Death (Blood Pool and Flies, no anim)"] = {
252486,
},
["Time Paradox"] = {
252487,
},
["Synchronicity"] = {
252490,
},
["Start Attack Run"] = {
252493,
},
["Return to Hope's Landing"] = {
252494,
},
["Cancel Piloting Aura"] = {
252495,
},
["Enter Antorus Credit"] = {
252497,
},
["Acid Globule"] = {
252498,
326020,
326021,
326022,
},
["Acid Infusion"] = {
252501,
},
["Smithing"] = {
252506,
252507,
},
["The Paraxis"] = {
252508,
},
["Light's Shield"] = {
252509,
252832,
252973,
},
["Gaze of the Titan"] = {
252514,
252515,
},
["The Discs of Norgannon"] = {
252516,
},
["The Ritual of Bat"] = {
252517,
252780,
},
["Activate Smoldering Rift"] = {
252518,
},
["Void Shot"] = {
252519,
470747,
470750,
1220965,
1220966,
1233772,
1260724,
},
["Dark Claw"] = {
252521,
278919,
397931,
},
["Activate Exothermic Rift"] = {
252522,
},
["Life Cosmetic Spell"] = {
252523,
},
["Make Interactible Area"] = {
252525,
},
["Hidden Quest"] = {
252527,
},
["Void Bleating"] = {
252529,
},
["Umbral Tackle"] = {
252534,
},
["Abandon - Sneaking into Shaldra'mah"] = {
252535,
252853,
252855,
},
["Tethered Goods Visual (Pool Pony)"] = {
252537,
},
["Umbral Vortex"] = {
252539,
252556,
1259772,
1259777,
1259779,
1264309,
},
["Talon Swipe"] = {
252540,
454539,
},
["Filling Canteen"] = {
252541,
276940,
},
["Leafblower"] = {
252542,
},
["Light of Absolarn"] = {
252543,
252545,
252546,
252547,
},
["Tethered Goods Visual (Crate)"] = {
252548,
},
["Flames of Ruvaraad"] = {
252549,
252550,
252551,
252552,
256415,
},
["Tethered Goods Visual (Bobber)"] = {
252553,
},
["Tethered Goods Complete"] = {
252558,
},
["Hold Herbs"] = {
252561,
},
["Hold Entrails"] = {
252562,
},
["Hold Grain"] = {
252563,
},
["Hold Wicker"] = {
252564,
},
["Tethered Goods Pulled - Barrel"] = {
252565,
},
["Hold Bones"] = {
252566,
},
["Binding of Thun'ka"] = {
252567,
},
["Hold Scrolls"] = {
252568,
},
["Transition Over"] = {
252570,
},
["Hold Fruit"] = {
252572,
},
["Krokuun World Quests"] = {
252573,
},
["Nath'raxas Hold World Quests"] = {
252574,
},
["Antoran Wastes World Quests"] = {
252576,
},
["Destructive Gust"] = {
252577,
391115,
},
["Billow"] = {
252580,
},
["Summon Bursting Elemental"] = {
252581,
},
["Mezmerize"] = {
252582,
},
["Signal Gryphons"] = {
252583,
},
["Force Cast: Summon Tethered Barrel"] = {
252587,
},
["Hexlord Raal Conversation"] = {
252588,
},
["Summon: Flopping Fish"] = {
252592,
},
["Flopping Fish Visual"] = {
252594,
},
["Zardrax's Blessing"] = {
252597,
252601,
},
["Summon Eddie Norwington"] = {
252598,
},
["Eddie is Near"] = {
252599,
},
["Bloody Birth"] = {
252603,
266269,
},
["Zardrax Worship"] = {
252605,
},
["Fly to Sentinax"] = {
252613,
},
["Cosmic Beacon"] = {
252616,
},
["Blood Empower"] = {
252618,
253682,
261517,
271577,
271578,
},
["Restless Energy"] = {
252625,
1214947,
1215040,
},
["Knockdown Totem"] = {
252627,
},
["Teleport: Seat of the Triumvirate"] = {
252631,
},
["Eredath World Quests"] = {
252632,
},
["Remove Offerings"] = {
252633,
},
["Trounce"] = {
252635,
},
["Warpack"] = {
252636,
252638,
275792,
},
["Tethered Goods Pulled - Pool Pony"] = {
252639,
},
["Pony Bounce"] = {
252642,
},
["Force Cast: Pony Bounce"] = {
252643,
},
["Empower Zardrax"] = {
252644,
},
["Tethered Goods Pulled - Crate"] = {
252645,
},
["Force Cast: Summon Crate Contents"] = {
252646,
},
["Terrie - Decal Test - For Engineering"] = {
252647,
},
["Summon: Crate Contents"] = {
252650,
},
["Tethered Goods Pulled - Bobber"] = {
252652,
},
["Summon: Crab"] = {
252653,
},
["Mole Machine"] = {
252654,
265225,
381847,
381852,
389798,
389835,
390156,
1223742,
},
["Summon Godray"] = {
252655,
},
["Worshipper Empower"] = {
252658,
},
["Eldritch Lapse"] = {
252659,
},
["Venom-Tipped Blade"] = {
252661,
252666,
1289263,
},
["Wrath of Argus"] = {
252663,
},
["Credit - Offering Given"] = {
252667,
},
["Eredar's Fury"] = {
252668,
252669,
},
["Offering - Entrails"] = {
252671,
},
["Burning Iris"] = {
252672,
},
["Offering - Wicker"] = {
252675,
},
["Terrie - Decal Test - For Engineering (Blendadd)"] = {
252676,
},
["Offering - Bones"] = {
252677,
},
["Offering - Fruit"] = {
252678,
},
["Offering - Herbs"] = {
252679,
},
["Offering - Grain"] = {
252682,
},
["Offering - Scrolls"] = {
252686,
},
["Venomfang Strike"] = {
252687,
},
["Ride Saurolisk"] = {
252688,
},
["Combustible Pitch"] = {
252690,
252691,
},
["Waylaying Jab"] = {
252692,
265678,
},
["Drums"] = {
252693,
},
["Blood Gather"] = {
252696,
254762,
261751,
},
["Noxious Swamp Gas"] = {
252697,
281034,
},
["Rift Collapse"] = {
252699,
},
["Totem Blood Burst"] = {
252700,
},
["Colossal Uppercut"] = {
252701,
},
["Empower Witch"] = {
252706,
},
["Cosmic Ray"] = {
252707,
252729,
},
["Void Splash"] = {
252708,
303563,
},
["Dark Shred"] = {
252709,
},
["Void Conduit"] = {
252714,
252716,
299180,
299181,
299215,
299216,
299217,
299226,
299265,
299266,
},
["Burn Skeletal Mound"] = {
252718,
},
["Sense Vitals"] = {
252719,
},
["Dark Slam"] = {
252721,
441792,
},
["Gloom Burst"] = {
252722,
326837,
},
["Wheelbarrow of Mojo"] = {
252724,
},
["Light's Aegis"] = {
252725,
},
["Blazing Aegis"] = {
252727,
374812,
374839,
374842,
374846,
375046,
377165,
377170,
377172,
377174,
377175,
377176,
377185,
377186,
392626,
392666,
},
["Weaken"] = {
252730,
336060,
},
["Shadow Gestures"] = {
252732,
257945,
},
["Honor Guard Sleep"] = {
252737,
},
["Umbral Slice"] = {
252738,
},
["Jagged Darkness"] = {
252748,
455104,
},
["Persistance"] = {
252749,
},
["Bloody Gash"] = {
252750,
},
["Apex Predator"] = {
252752,
255984,
1223813,
1277025,
},
["Sumber's Totem"] = {
252754,
},
["Kil'jaeden's Terrace World Quests"] = {
252755,
},
["Talon Firing at Battle Suit Cosmetic"] = {
252756,
252759,
},
["Loa Choice"] = {
252757,
},
["Western Eredath World Quests"] = {
252761,
},
["Choosing Gonk"] = {
252763,
279561,
},
["Choosing Pa'ku"] = {
252764,
279560,
},
["Solar Solstice"] = {
252767,
},
["Void Step"] = {
252771,
450480,
450483,
450497,
450958,
461040,
1246916,
},
["Dark Nibble"] = {
252772,
},
["Dark Assault"] = {
252773,
252774,
},
["Howl from the Void"] = {
252775,
1217171,
},
["Fire Tamer"] = {
252778,
},
["Dark Collapse"] = {
252779,
306876,
361463,
},
["Unstable Hex"] = {
252781,
252845,
279118,
},
["Refuse Zardrax"] = {
252782,
},
["Crunch"] = {
252783,
320655,
330636,
389572,
393609,
460977,
471185,
1295398,
},
["Ping: Elemental to Water Totem"] = {
252786,
},
["Battle Suit Cosmetic Bombardment"] = {
252787,
252789,
252791,
252792,
},
["Jo'chunga Speaks"] = {
252788,
},
["Shocklight"] = {
252799,
252801,
},
["Jo'chunga Done"] = {
252800,
},
["Follow Jo'chunga"] = {
252802,
},
["Weaken Voodoo"] = {
252804,
252829,
},
["Light's Momentum"] = {
252827,
252828,
},
["Restore Elemental"] = {
252831,
},
["Event - Wickerite Chant"] = {
252836,
},
["Zardrax Mirror Image"] = {
252840,
},
["Zardrax's Projections"] = {
252842,
},
["Summon Mirror Images"] = {
252843,
252851,
252852,
315111,
},
["Light's Halo"] = {
252844,
252850,
252854,
},
["Rapid Dash"] = {
252847,
},
["Radiant Focus"] = {
252848,
454558,
454559,
454560,
454782,
463108,
},
["Sign of the Consular"] = {
252858,
},
["Sign of the Scholar"] = {
252863,
},
["Renewing Waters"] = {
252868,
},
["Sign of the Wakener"] = {
252869,
},
["Grab Grub"] = {
252871,
449228,
},
["Buff Randomizer"] = {
252876,
},
["Covered in Bees!"] = {
252877,
},
["Battle Suit Firing at Talon Cosmetic"] = {
252878,
252880,
},
["Credit - Edwin Saved"] = {
252881,
},
["Fist of the Vindicator"] = {
252885,
},
["Chaotic Darkness"] = {
252888,
252896,
252897,
},
["Summon Mirror Image"] = {
252908,
315121,
315122,
315123,
315124,
315125,
},
["Ghostly Projection"] = {
252911,
1250975,
1285430,
},
["Mirror Image Destroyed"] = {
252913,
},
["Experimental Draught"] = {
252914,
},
["Dark Sorrows"] = {
252922,
},
["Venom Blast"] = {
252923,
},
["Calling down"] = {
252924,
},
["Flames of Antorus"] = {
252926,
},
["Alchemical Infusion"] = {
252927,
},
["Conviction of the Coven"] = {
252929,
},
["Snake Cosmetic"] = {
252930,
},
["Argus - Thal'kiel - 01"] = {
252935,
252937,
},
["Tormented Agony"] = {
252938,
256807,
},
["Thun'ka's Trap"] = {
252939,
},
["Argus - Thal'kiel - 02"] = {
252940,
252941,
},
["Argus - Thal'kiel - 03"] = {
252942,
252943,
},
["Argus - Thal'kiel - 04"] = {
252944,
252945,
},
["Seat - Thal'kiel - 01"] = {
252947,
252948,
},
["Banish From the Void"] = {
252949,
},
["Seat - Thal'kiel - 02"] = {
252951,
252952,
},
["Seat - Thal'kiel - 03"] = {
252953,
252954,
},
["Raid - Thal'kiel - 01"] = {
252955,
252956,
},
["Raid - Thal'kiel - 02"] = {
252957,
252958,
},
["Generic - Spawn Alpha w/ Yellow Vertex Glow (50%)"] = {
252959,
},
["Raid - Thal'kiel - 03"] = {
252960,
252961,
},
["Raid - Thal'kiel - 04"] = {
252962,
252963,
},
["Raid - Thal'kiel - 05"] = {
252964,
252965,
},
["Raid - Thal'kiel - 06"] = {
252966,
252967,
},
["War Raptor"] = {
252968,
},
["Argus - Xal'atath - 01"] = {
252969,
252970,
},
["Argus - Xal'atath - 02"] = {
252971,
252972,
},
["Argus - Xal'atath - 03"] = {
252974,
252975,
},
["Argus - Xal'atath - 04"] = {
252976,
252977,
},
["Argus - Xal'atath - 05"] = {
252978,
252979,
},
["Seat - Xal'atath - 01"] = {
252980,
252981,
},
["Seat - Xal'atath - 02"] = {
252982,
252983,
},
["Seat - Xal'atath - 03"] = {
252984,
252985,
},
["Raid - Xal'atath - 01"] = {
252986,
252987,
254913,
254914,
254915,
254916,
254917,
254918,
254921,
254922,
254923,
254925,
},
["Raid - Xal'atath - 02"] = {
252988,
252993,
},
["Raid - Xal'atath - 03"] = {
252989,
252994,
},
["Raid - Xal'atath - 04"] = {
252990,
252995,
},
["Raid - Xal'atath - 05"] = {
252991,
252996,
},
["Raid - Xal'atath - 06"] = {
252992,
252997,
},
["Bug ID: 501763"] = {
252998,
},
["Amethyst Ruinstrider"] = {
253004,
},
["Beryl Ruinstrider"] = {
253005,
},
["Russet Ruinstrider"] = {
253006,
},
["Cerulean Ruinstrider"] = {
253007,
},
["Umber Ruinstrider"] = {
253008,
},
["AI Cast - Summon Thun'ka the Witherer"] = {
253009,
},
["Desecrate Shrine"] = {
253010,
253029,
},
["Alleria Reaction Enable"] = {
253013,
},
["Rage of Gul'dan"] = {
253014,
257926,
},
["Commander's Presence"] = {
253015,
253023,
},
["Inevitability"] = {
253021,
278683,
279720,
305128,
321432,
407295,
407341,
407343,
407346,
407347,
407348,
411784,
},
["Impending Inevitability"] = {
253026,
},
["Bloodseeking Slash"] = {
253028,
},
["Harpoon Jab"] = {
253030,
},
["Join Summoner's Party"] = {
253031,
},
["Call Pterrordax"] = {
253041,
281048,
},
["Practice Charge"] = {
253044,
},
["Praise Thun'ka"] = {
253045,
},
["Skinned"] = {
253046,
},
["Freeing RP"] = {
253047,
},
["Colossus Trigger"] = {
253053,
253067,
253091,
},
["Maddened Chaosrunner"] = {
253058,
},
["Battle Suit Firing at Fel Reaver Cosmetic"] = {
253060,
253062,
253066,
},
["Starblast"] = {
253061,
},
["AI Cast - Communing"] = {
253063,
253766,
},
["Vulture Bow"] = {
253064,
},
["Prophecy of Calamity"] = {
253068,
},
["Secure in the Light"] = {
253070,
253073,
},
["Expose Wound"] = {
253077,
},
["Ferocious Cleave"] = {
253079,
},
["Hero of the Horde"] = {
253081,
},
["Ride Rose"] = {
253086,
290230,
},
["Antoran Gloomhound"] = {
253087,
},
["Antoran Charhound"] = {
253088,
},
["Demonic Crash"] = {
253089,
},
["Glaive Strike"] = {
253094,
253095,
},
["Rekindled"] = {
253101,
},
["Return to Dazar'alor"] = {
253104,
},
["Fishing Rod"] = {
253105,
253128,
377829,
454446,
454447,
457186,
457311,
457312,
457313,
457314,
457315,
457316,
1237759,
},
["Vibrant Mana Ray"] = {
253106,
},
["Lambent Mana Ray"] = {
253107,
},
["Felglow Mana Ray"] = {
253108,
},
["Scintillating Mana Ray"] = {
253109,
},
["Monel-Hardened Hoofplates"] = {
253110,
267557,
267558,
286015,
286016,
},
["Monel-Hardened Stirrups"] = {
253112,
267559,
267560,
286017,
286018,
},
["Monel-Hardened Shield"] = {
253113,
},
["Stormsteel Shield"] = {
253116,
253117,
253118,
},
["Reinforced Girdle"] = {
253119,
332618,
},
["Magnetic Discombobulator"] = {
253122,
},
["Monel-Hardened Cutlass"] = {
253125,
},
["9.0 Blacksmithing - Modified Crafting Reagent 02"] = {
253129,
},
["Monel-Hardened Deckpounder"] = {
253132,
},
["Monel-Hardened Claymore"] = {
253135,
},
["Monel-Hardened Shanker"] = {
253138,
},
["Monel-Hardened Polearm"] = {
253141,
},
["Honorable Combatant's Spellblade"] = {
253144,
253149,
256786,
},
["Khaz'gorian Smithing Hammer"] = {
253145,
},
["Precision Attitude Adjuster"] = {
253150,
253151,
253152,
},
["Stormsteel Dagger"] = {
253156,
253157,
253158,
},
["Stormsteel Spear"] = {
253159,
253160,
253161,
},
["Monel-Hardened Breastplate"] = {
253162,
},
["Monel-Hardened Boots"] = {
253165,
},
["Monel-Hardened Gauntlets"] = {
253168,
},
["Monel-Hardened Helm"] = {
253171,
},
["Monel-Hardened Greaves"] = {
253174,
},
["Monel-Hardened Pauldrons"] = {
253177,
},
["Monel-Hardened Waistguard"] = {
253180,
},
["Monel-Hardened Armguards"] = {
253183,
},
["Stormsteel Legguards"] = {
253186,
},
["Imbued Stormsteel Legguards"] = {
253187,
},
["Emblazoned Stormsteel Legguards"] = {
253188,
},
["Shivan Pact"] = {
253189,
253203,
},
["Stormsteel Girdle"] = {
253190,
},
["Imbued Stormsteel Girdle"] = {
253191,
},
["Emblazoned Stormsteel Girdle"] = {
253192,
},
["Close Gateways"] = {
253198,
253199,
},
["Gnomish Telebomb"] = {
253200,
},
["Khaz'gorian Hammer - Repair"] = {
253201,
},
["Anger Skytalon"] = {
253204,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
296048,
},
["Ping Priestess"] = {
253208,
253209,
253212,
},
["Consume Flame"] = {
253211,
444088,
444089,
445495,
},
["Battle Suit Landing"] = {
253214,
253832,
},
["Pyro Flash"] = {
253217,
},
["Empower Effigy"] = {
253223,
},
["Indoors"] = {
253226,
327177,
330891,
},
["Suit Up"] = {
253231,
258649,
},
["Alleria Void Elf Cast Transform"] = {
253233,
253234,
},
["Summon Majo"] = {
253237,
},
["Merciless Assault"] = {
253239,
253279,
344956,
344957,
409983,
},
["Prototype Personnel Decimator"] = {
253242,
253243,
255629,
},
["Gutting"] = {
253245,
},
["Summon Joma"] = {
253247,
},
["Legion Bombardment"] = {
253248,
255712,
255713,
255724,
256119,
256120,
256135,
256325,
256327,
257364,
257376,
},
["Reeling"] = {
253249,
253270,
454445,
1216089,
},
["Apply Matrix Core Cover Spell"] = {
253250,
},
["Remove Matrix Core Cover Spell"] = {
253252,
},
["Arctic Blast"] = {
253257,
420171,
},
["Reverberating Vitality"] = {
253258,
},
["Cycle of the Legion"] = {
253259,
253260,
},
["Fervor of the Legion"] = {
253261,
},
["Expanding Mind"] = {
253262,
},
["Rupturing Singularity Stalker Visual"] = {
253267,
},
["Feedback Loop"] = {
253268,
253269,
405633,
1270061,
1270062,
1270064,
},
["Fear of Poz'ga"] = {
253271,
253272,
},
["Tarratus Keystone"] = {
253282,
255924,
256046,
256092,
},
["Give Fish"] = {
253283,
454448,
},
["Refreshing Agony"] = {
253284,
255980,
255981,
},
["Highfather's Timekeeping"] = {
253285,
253287,
253288,
255932,
},
["Majo Ride Horse"] = {
253294,
},
["Board Vehicle - Trip 002"] = {
253298,
},
["Quick Thinker"] = {
253299,
},
["Teleport Visuals"] = {
253303,
},
["Corruption of Shatug"] = {
253304,
253307,
},
["Flames of F'harg"] = {
253305,
253308,
},
["Lightning Jolt"] = {
253309,
256067,
381816,
381817,
},
["Fire Mines"] = {
253310,
253320,
253321,
253322,
256025,
},
["Harpoon Jab Visual"] = {
253319,
},
["Echo of Gorshalach"] = {
253326,
253327,
255672,
256647,
},
["Gorshalach's Legacy"] = {
253329,
255673,
255987,
},
["Vindicator's Shield"] = {
253331,
},
["Monelite Deposit"] = {
253333,
253334,
253335,
},
["Storm Silver Deposit"] = {
253336,
253337,
253338,
},
["Platinum Deposit"] = {
253339,
253340,
253341,
},
["Monelite Seam"] = {
253342,
253343,
253344,
},
["Storm Silver Seam"] = {
253345,
253346,
253347,
},
["Mining Technique: Monelite Deposit (Rank 1)"] = {
253349,
},
["Mining Technique: Monelite Deposit (Rank 2)"] = {
253350,
},
["Mining Technique: Monelite Deposit (Rank 3)"] = {
253351,
},
["Mining Technique: Storm Silver Deposit (Rank 1)"] = {
253352,
},
["Mining Technique: Storm Silver Deposit (Rank 2)"] = {
253353,
},
["Mining Technique: Storm Silver Deposit (Rank 3)"] = {
253354,
},
["Mining Technique: Platinum Deposit (Rank 1)"] = {
253355,
},
["Mining Technique: Platinum Deposit (Rank 2)"] = {
253356,
},
["Mining Technique: Platinum Deposit (Rank 3)"] = {
253357,
},
["Mining Technique: Monelite Seam (Rank 1)"] = {
253358,
},
["Mining Technique: Monelite Seam (Rank 2)"] = {
253359,
},
["Mining Technique: Monelite Seam (Rank 3)"] = {
253360,
},
["Mining Technique: Storm Silver Seam (Rank 1)"] = {
253361,
},
["Mining Technique: Storm Silver Seam (Rank 2)"] = {
253362,
},
["Mining Technique: Storm Silver Seam (Rank 3)"] = {
253363,
},
["Krokuun Equipment"] = {
253365,
},
["Coils of Devastation"] = {
253367,
},
["Krokuun Missions"] = {
253368,
},
["Eredath Equipment"] = {
253369,
},
["Eredath Missions"] = {
253370,
},
["Build Redrock Dam"] = {
253373,
},
["Teleport: Felhounds of Sargeras"] = {
253374,
},
["Lightforged Equipment"] = {
253375,
},
["Lightforged Missions"] = {
253376,
},
["Teleport: War Council"] = {
253377,
},
["Teleport: Portal Keeper Hasabel"] = {
253378,
},
["Teleport: Eonar"] = {
253379,
},
["Teleport: Imonar the Soulhunter"] = {
253380,
},
["Rune Master"] = {
253381,
},
["War Veteran"] = {
253382,
},
["Weighted Blade"] = {
253383,
347227,
},
["Slaughter"] = {
253384,
1258602,
},
["Cancel Psychic Assault"] = {
253386,
},
["Curse of Jani"] = {
253391,
253420,
262388,
262414,
262574,
262575,
263002,
263003,
266309,
266311,
268290,
268291,
273416,
},
["Communing with Jani"] = {
253397,
262169,
262409,
262563,
262918,
262933,
262954,
262971,
262978,
262998,
266123,
266165,
266189,
266283,
268252,
289079,
294105,
},
["Bite Nokano"] = {
253398,
},
["Cascade of Death"] = {
253401,
253402,
253403,
253404,
},
["Drain Titanic Essence"] = {
253405,
},
["Destroyed"] = {
253406,
377941,
390443,
438437,
},
["Lightforged Beacon: Shattered Fields"] = {
253409,
},
["Lightforged Beacon: Antoran Wastes"] = {
253410,
},
["Eonar Cosmetic Globe"] = {
253411,
},
["Lightforged Beacon: Light's Purchase"] = {
253412,
},
["Lightforged Beacon: The Veiled Den"] = {
253413,
},
["Curse of Jani Wrap Up"] = {
253414,
253415,
268292,
268293,
},
["Holo-Projector"] = {
253416,
253435,
},
["Ping Dog to Fetch"] = {
253419,
},
["Teleport: Kin'garoth"] = {
253421,
},
["Teleport: Coven of Shivarra"] = {
253422,
},
["Teleport: Varimathras"] = {
253423,
},
["Teleport: Aggramar"] = {
253424,
},
["Teleport: Argus the Unmaker"] = {
253425,
},
["Cancel Aggramar Boss Approach"] = {
253426,
},
["Kill Credit: Meerah"] = {
253427,
265470,
},
["Wall of Iron"] = {
253428,
},
["Fulminating Pulse"] = {
253429,
253520,
253538,
},
["Mass Corruption"] = {
253431,
},
["Dreamer"] = {
253432,
},
["Awakened"] = {
253434,
256049,
365575,
375476,
},
["Answered Prayers"] = {
253437,
391387,
394289,
},
["Cosmetic Life Beam"] = {
253438,
},
["Create Netherwalker's Portal Generator"] = {
253439,
},
["Dispatching Shadows"] = {
253440,
},
["Everlasting Hope"] = {
253443,
},
["Tranquil Mist"] = {
253448,
},
["Throw Bolas Visual"] = {
253495,
},
["Advert: I'm a Player, Follow Me"] = {
253496,
},
["Summon Lord Kennings"] = {
253497,
},
["Style"] = {
253498,
},
["Communing with Jani Clean-up"] = {
253499,
262170,
262203,
262410,
262564,
262919,
262921,
262934,
262935,
262955,
262956,
262973,
262974,
262979,
262981,
262999,
266125,
266126,
266166,
266168,
266194,
266196,
266284,
268284,
},
["Summon Cooper"] = {
253500,
284350,
},
["Kennings is Near"] = {
253501,
},
["Assassin's Flurry"] = {
253502,
},
["_JKL - Mirror Player Visual Test"] = {
253503,
},
["Warpack Empowerment"] = {
253507,
},
["Mending Word"] = {
253512,
253517,
},
["Hexabite"] = {
253516,
},
["Beckon Life"] = {
253522,
},
["Teleport: Antorus, the Burning Throne"] = {
253524,
},
["Vigilant's Blow"] = {
253527,
},
["Defender's Wall"] = {
253528,
253535,
},
["Reverse Cast Ride Cooper"] = {
253529,
},
["Summon Corruption Target - War Side"] = {
253533,
},
["Infernal Bombardment"] = {
253537,
253541,
253542,
253543,
253559,
253560,
253561,
},
["Loaded Up"] = {
253539,
253546,
253547,
253549,
253550,
},
["Horse Show Master Aura"] = {
253540,
},
["Bwonsamdi's Mantle"] = {
253544,
253548,
},
["Empowered Doom"] = {
253545,
253554,
},
["Gnoll Target Points"] = {
253551,
253591,
},
["General Trigger 22"] = {
253556,
363443,
},
["General Trigger 33"] = {
253557,
},
["General Trigger 44"] = {
253558,
},
["Doom Star"] = {
253563,
253568,
253571,
},
["Summon Bella"] = {
253565,
253720,
},
["Carry Spore Cap"] = {
253566,
},
["Bargain"] = {
253567,
},
["Mote of Titanic Power"] = {
253569,
253580,
},
["Class Interaction"] = {
253572,
},
["Spore Stalk Interaction"] = {
253573,
},
["Ranishu Rolling"] = {
253574,
262456,
},
["Regenerative Fur"] = {
253575,
},
["Summon Acolyte Spirit"] = {
253576,
},
["Summon Corruption Target - Caster Side"] = {
253577,
},
["Chi Bolt"] = {
253581,
},
["Copy Cosmetic Life Beam"] = {
253585,
},
["Jorak's Offering"] = {
253587,
},
["Fulminating Burst"] = {
253588,
303885,
303886,
},
["Hologram Spawn"] = {
253589,
},
["Freezing Death"] = {
253590,
},
["Inexorable Assault"] = {
253593,
253594,
253595,
253597,
281043,
},
["Magura's Passing"] = {
253596,
},
["Fel Imbuement"] = {
253602,
},
["Achievement Trigger"] = {
253604,
},
["Argus Dungeon WQ Dungeon Creature Intro 01"] = {
253608,
},
["Argus Dungeon WQ Dungeon Creature Intro 02"] = {
253615,
},
["Argus Dungeon WQ Dungeon Creature Intro 03"] = {
253616,
},
["Argus Dungeon WQ Dungeon Rift Intro 01"] = {
253617,
},
["Argus Dungeon WQ Dungeon Rift Intro 02"] = {
253618,
},
["Argus Dungeon WQ Dungeon Creature Outro 01"] = {
253619,
},
["Argus Dungeon WQ Dungeon Creature Outro 02"] = {
253620,
},
["Argus Dungeon WQ Dungeon Creature Outro 03"] = {
253621,
},
["Argus Dungeon WQ Dungeon Rift Outro 01"] = {
253622,
},
["Argus Dungeon WQ Dungeon Rift Outro 02"] = {
253623,
},
["Dummy - Can Fite"] = {
253630,
253635,
},
["Marching Legion Teleport"] = {
253636,
},
["Violet Spellwing"] = {
253639,
},
["Hanging Fiend Trigger"] = {
253642,
253732,
},
["Launch Unlock Scenario"] = {
253643,
253751,
255266,
273325,
274462,
279496,
279743,
279815,
},
["Teleport Players to Eredath Surface"] = {
253646,
254212,
254899,
},
["Creepy Fingers"] = {
253656,
},
["Creepy Feeling"] = {
253657,
},
["Lightly Roasted Cleanup"] = {
253658,
},
["Begin Show"] = {
253659,
},
["Biletooth Gnasher"] = {
253660,
},
["Crimson Slavermaw"] = {
253661,
},
["Acid Belcher"] = {
253662,
},
["Close Fissure"] = {
253663,
364952,
},
["Summon P Vis Vehicle"] = {
253668,
255337,
},
["Despawn Ping"] = {
253670,
275248,
405791,
},
["Score"] = {
253689,
376285,
},
["Thunderous"] = {
253694,
},
["Glyph of Torture"] = {
253699,
},
["Bone Climber"] = {
253702,
},
["Banish Doombringer"] = {
253706,
253707,
253727,
},
["Bindings of Torture"] = {
253708,
},
["Pond Nettle"] = {
253711,
},
["Cowardly"] = {
253714,
253723,
253873,
259911,
263115,
},
["Credit - Supplies Recovered"] = {
253716,
},
["Credit - Barrel Recovered"] = {
253717,
},
["Credit - Lockbox Recovered"] = {
253718,
},
["Credit - Bucket Recovered"] = {
253719,
},
["Bulwark of Juju"] = {
253721,
258653,
268931,
},
["Get Score From Rider"] = {
253722,
},
["Summon Gnoll Target"] = {
253726,
},
["Reorigination Module"] = {
253729,
256389,
},
["Frostchill"] = {
253730,
256537,
},
["Hindsight"] = {
253733,
},
["Dimensional Slip"] = {
253736,
253737,
253739,
254063,
},
["Oversight"] = {
253738,
253877,
253879,
253882,
253885,
253886,
253887,
355989,
355991,
},
["Inside Dark Ritual Rune 1"] = {
253740,
},
["Hanging Fiend Cosmetic"] = {
253741,
253742,
},
["Inside Dark Ritual Rune 2"] = {
253743,
},
["Inside Dark Ritual Rune 3"] = {
253744,
},
["Mass Summon Gnoll Targets"] = {
253746,
},
["Pebble Toss"] = {
253749,
},
["Achievment"] = {
253750,
254759,
},
["Sense of Dread"] = {
253752,
253753,
253757,
253759,
258018,
},
["Orb of Life"] = {
253754,
254155,
254156,
254157,
254158,
},
["Talk Blocker"] = {
253762,
},
["000"] = {
253764,
},
["Doug Test - Reorigination Module"] = {
253769,
},
["Akunda Speaks"] = {
253770,
},
["Control Active 1"] = {
253775,
},
["Control Inactive 1"] = {
253779,
},
["Control Active 2"] = {
253780,
},
["Control Active 3"] = {
253781,
},
["Control Inactive 2"] = {
253782,
},
["Control Inactive 3"] = {
253783,
},
["Wyrmtongue Collector Disguise"] = {
253784,
},
["Tinytron"] = {
253788,
},
["A Void Dance"] = {
253789,
},
["Discarded Experiment"] = {
253790,
},
["Voidclaw"] = {
253793,
253797,
},
["Permanent Feign Death (SitGround, Untrackable, Immune)"] = {
253798,
},
["Rattlejaw"] = {
253799,
},
["Void Hunter"] = {
253802,
1215372,
},
["Flow of the Blood"] = {
253803,
},
["Twilight Clutch-Sister"] = {
253805,
},
["Void's Embrace"] = {
253807,
253808,
312933,
445902,
449625,
},
["Bound Stream"] = {
253809,
},
["Faceless Minion"] = {
253813,
},
["Stormcalling"] = {
253815,
},
["Zephyrian Prince"] = {
253816,
},
["Drafty"] = {
253818,
},
["Umbral Shift"] = {
253819,
253825,
253826,
1290152,
},
["Searing Zap"] = {
253827,
269889,
269891,
},
["Calling Battlesuit"] = {
253829,
253830,
253935,
253936,
},
["Cook-Cook"] = {
253831,
},
["7.3 Follower Equipment - Argus - Felbroken - Less Than 16"] = {
253837,
},
["7.3 Follower Equipment - Argus - Felbroken - Minions"] = {
253838,
},
["7.3 Follower Equipment - Argus - Felbroken - Mission Duration"] = {
253839,
},
["7.3 Follower Equipment - Argus - Felbroken - Spell"] = {
253840,
},
["7.3 Follower Equipment - Argus - Lightforged - Hazards"] = {
253841,
},
["7.3 Follower Equipment - Argus - Lightforged - Spells"] = {
253842,
},
["7.3 Follower Equipment - Argus - Voidscarred - All Missions"] = {
253843,
},
["7.3 Follower Equipment - Argus - Voidscarred - Hazards"] = {
253844,
},
["7.3 Follower Equipment - Argus - Voidscarred - Minions"] = {
253845,
},
["7.3 Follower Equipment - Argus - Voidscarred - More Than 16"] = {
253846,
},
["Twilight's End"] = {
253849,
253850,
},
["Battlehorn of the Mountain"] = {
253855,
253908,
272923,
},
["Kill Credit: Enter The Eternal Spring"] = {
253856,
},
["Eating Contest Champion"] = {
253860,
},
["Accuse"] = {
253861,
253864,
},
["King Munchi-Munchi"] = {
253863,
},
["WRONG"] = {
253869,
},
["Choose Longfang"] = {
253870,
},
["Repair Portal Generator"] = {
253871,
},
["Touch of G'huun"] = {
253876,
262972,
},
["Choose Breakwater"] = {
253878,
},
["Withering Breath"] = {
253880,
},
["Khaz'goroth's Spirit"] = {
253881,
},
["Dissolve In/Out Test"] = {
253883,
},
["Gift of the Sky"] = {
253884,
257313,
258646,
},
["Debilitating Barrage"] = {
253888,
253890,
253891,
},
["Gift of the Sea"] = {
253889,
257306,
258647,
},
["Breakwater Dies"] = {
253892,
},
["Stolen Ranishu Mask"] = {
253893,
},
["Argussian Reach Insignia"] = {
253894,
253895,
1249746,
},
["Army of the Light Insignia"] = {
253896,
253897,
1249734,
},
["Longfang Dies"] = {
253899,
},
["Strength of the Sea"] = {
253901,
},
["Strength of the Sky"] = {
253903,
},
["Rebellious Drudge Aura"] = {
253904,
},
["Trigger Drudge"] = {
253905,
254077,
},
["Fading Volley"] = {
253907,
},
["Teleport to Vishax's Ship"] = {
253910,
},
["Teleport from Vishax's Ship"] = {
253911,
},
["Blazehound"] = {
253916,
},
["Cinderweb Recluse"] = {
253918,
},
["Destroy Wildlife"] = {
253919,
253920,
253922,
253923,
253943,
253945,
253946,
253959,
},
["Surger"] = {
253924,
},
["Infernal Pyreclaw"] = {
253925,
},
["Faceless Mindlasher"] = {
253926,
},
["Unstable Tendril"] = {
253928,
},
["Amalgam of Destruction"] = {
253929,
},
["Void Flare"] = {
253930,
},
["Return to the Dark"] = {
253933,
253934,
},
["Argussian Krokul Signal"] = {
253938,
},
["Dark Slobber"] = {
253939,
253940,
253942,
253948,
},
["Reveal"] = {
253947,
254382,
263655,
312732,
333677,
362962,
365803,
373128,
373786,
373980,
376656,
376663,
394292,
412237,
418492,
425627,
1255211,
},
["Aman'Thul's Spirit"] = {
253949,
},
["Norgannon's Spirit"] = {
253950,
},
["Golganneth's Spirit"] = {
253951,
},
["Kill Credit: Trial Passed"] = {
253954,
},
["The Burning Throne"] = {
253955,
},
["Cosmetic - Water Beam Channel (with Anim)"] = {
253961,
},
["Kill Goat"] = {
253962,
},
["Hanging Around"] = {
253963,
},
["Eonar Cosmetic Flower Growth"] = {
253964,
},
["Yeti Dead"] = {
253965,
},
["Spectral Leap"] = {
253966,
253967,
253968,
},
["Wicker Ritual"] = {
253970,
},
["Terror Howl"] = {
253971,
},
["Unstable Portal Emitter"] = {
253977,
253992,
},
["Catalyzed - Speed Test"] = {
253980,
},
["Bookcase Visual"] = {
253981,
},
["Hold Meat"] = {
253985,
},
["Ranishu Eater's Mask"] = {
253986,
},
["Kicking Up Dust"] = {
253988,
253989,
269184,
},
["Charmed"] = {
253996,
},
["Feed King Munchi-Munchi"] = {
253998,
254010,
},
["Warn Players of Nether Eruption"] = {
253999,
},
["Enthralled"] = {
254001,
257881,
259634,
259635,
259712,
259716,
273813,
281391,
414396,
},
["Poisoned Stab"] = {
254011,
},
["Dalaran Sewers Pet Teleport"] = {
254013,
},
["Blood Bind"] = {
254017,
},
["Cancel Missile"] = {
254019,
},
["Darkened Shroud"] = {
254020,
254021,
},
["Summon Ranishu Swarmer"] = {
254023,
},
["Kill Credit: Trolls Questioned"] = {
254025,
},
["Create Fiend Bone"] = {
254030,
},
["Create Ur'zul Bone"] = {
254031,
},
["Avenging Wave"] = {
254032,
254034,
254035,
254036,
254038,
},
["Create Imp Bone"] = {
254033,
},
["Create Bone Effigy"] = {
254037,
},
["Scroll of Holy Charge"] = {
254039,
254040,
},
["Blessing of the Lifebinder"] = {
254042,
254097,
},
["Shattering Screech"] = {
254044,
411309,
},
["Whittle Vrykul Toy Boat"] = {
254050,
},
["Holy Charge Disrupt"] = {
254051,
},
["Break Tusk"] = {
254053,
},
["Muffin Top Hat"] = {
254059,
},
["Muffin Us!"] = {
254060,
254061,
},
["Winter Veil Saprish"] = {
254068,
},
["Glorious Felcrusher"] = {
254069,
},
["Winter Veil Varimathras"] = {
254076,
},
["Disgusting Feast Spawn Visual"] = {
254078,
},
["Umbral Crush"] = {
254079,
254091,
254092,
272478,
272485,
272488,
},
["Augari Rune"] = {
254086,
},
["Conversation: Directions"] = {
254087,
},
["Conversation: Zombies"] = {
254088,
},
["Push Bloodstained Fur"] = {
254090,
},
["Tentacle Base"] = {
254095,
271955,
},
["Mother Rosula Hint Area"] = {
254098,
},
["Summon Zeppelin Target"] = {
254103,
281187,
},
["Flask of Poisoned Mojo"] = {
254104,
},
["Create Disgusting Feast"] = {
254105,
},
["Box of Void-Tainted Entities"] = {
254107,
254110,
254112,
254113,
254114,
254115,
254116,
254117,
254118,
},
["Place Disgusting Feast"] = {
254108,
},
["Sample Disgusting Feast"] = {
254109,
},
["Netherlight Crucible"] = {
254111,
},
["Kill Credit: Ranah"] = {
254120,
},
["Dungeon: Seat of the Triumvirate"] = {
254121,
},
["Cloud of Confusion"] = {
254122,
254125,
},
["Spawn Elementals"] = {
254124,
},
["Maintain Summon - Alleria"] = {
254126,
},
["Sealed Scroll"] = {
254129,
},
["Extract Interloper"] = {
254130,
254131,
},
["Pod Passenger Cover"] = {
254132,
},
["Summon Mythic Bats Periodic"] = {
254133,
},
["Poisoned Mojo"] = {
254134,
},
["Summon Ranishu Swarmer Follower"] = {
254138,
},
["Ping Threat List"] = {
254139,
256031,
},
["High Priestess Zenja"] = {
254140,
},
["Ping Arkhaan"] = {
254146,
255192,
},
["Dinner on the Run"] = {
254152,
},
["Skinned Grizzly"] = {
254159,
},
["Shroud of Arcane Echoes Overpowered"] = {
254161,
},
["Lifebinder Construct Visual"] = {
254167,
},
["Seismic Stomp"] = {
254168,
333827,
403788,
1257514,
1257517,
1257518,
1257563,
1260174,
1260175,
},
["Summon Lucille"] = {
254171,
},
["Agent of the All-Seer"] = {
254174,
},
["Lash of Punishment"] = {
254176,
254178,
},
["Scroll of Combustion"] = {
254180,
254184,
254726,
267321,
279534,
},
["Seared Skin"] = {
254181,
254183,
},
["Scroll of Purging"] = {
254185,
},
["Blood Ritual Explode"] = {
254189,
},
["Trogg Tied"] = {
254193,
},
["Cross Gazer"] = {
254196,
},
["Orphaned Marsuul"] = {
254197,
},
["Roped"] = {
254203,
275757,
275758,
372280,
},
["Drag Trogg Damage"] = {
254205,
},
["Blood Grasp"] = {
254207,
254241,
254246,
254247,
254248,
},
["See To The Fallen"] = {
254208,
},
["Drag Trogg Damage Periodic"] = {
254209,
},
["Blessing of the Righteous"] = {
254210,
},
["Wretched Chomp"] = {
254211,
},
["Oozing Leap"] = {
254213,
254215,
254216,
},
["Out of Sight"] = {
254214,
},
["Oozing Pool"] = {
254218,
},
["Defensive Countermeasures"] = {
254219,
254221,
},
["Stay of Execution Lifted"] = {
254223,
},
["Lightspawn"] = {
254224,
254226,
398342,
},
["Glyph of the Lightspawn"] = {
254225,
254227,
},
["Voidling"] = {
254230,
254232,
254234,
398364,
1244618,
1244619,
},
["Glyph of the Voidling"] = {
254231,
254233,
},
["Glyph of Dark Absolution"] = {
254236,
254238,
},
["Dark Absolution"] = {
254237,
},
["Boon of the Titans"] = {
254239,
},
["Crystalline Campfire"] = {
254240,
},
["Burning Claw"] = {
254243,
254700,
},
["Determined"] = {
254250,
288021,
},
["Summon Torga"] = {
254254,
},
["Felclaw Marsuul"] = {
254255,
},
["Blessed Felcrusher"] = {
254258,
},
["Avenging Felcrusher"] = {
254259,
},
["Bleakhoof Ruinstrider"] = {
254260,
},
["Dread Frenzy"] = {
254263,
},
["Fel Entropy"] = {
254265,
},
["Ravenous Scream"] = {
254266,
},
["Bloody Swipe"] = {
254268,
292179,
},
["Fel Lasher"] = {
254271,
},
["PTR End Game Cheat"] = {
254274,
},
["Vents"] = {
254275,
254277,
},
["Slavering Maw"] = {
254278,
},
["Jagged Maw"] = {
254280,
256715,
277309,
453947,
},
["Mojo Jar"] = {
254283,
},
["Check if part 5 quests have been accepted"] = {
254284,
},
["Striking Viper"] = {
254285,
},
["Debilitating Shade"] = {
254286,
},
["Felfire Descent"] = {
254292,
},
["Docile Skyfin"] = {
254295,
},
["Fel-Afflicted Skyfin"] = {
254296,
},
["Grasping Manifestation"] = {
254297,
},
["Fossorial Bile Larva"] = {
254298,
},
["Board Vehicle - Trip 003"] = {
254300,
},
["Check if part 6 quests have been accepted"] = {
254305,
},
["Fel Crush"] = {
254306,
},
["Force of the Mountain"] = {
254308,
},
["Augari Protection"] = {
254310,
},
["Titans Assemble Movie"] = {
254311,
},
["Event - Frostmange Engaged"] = {
254313,
},
["Aggramar Boss Defeated"] = {
254315,
},
["Spider Conversation"] = {
254321,
},
["Soul Transfer Cosmetic"] = {
254322,
},
["Fel Hatchet"] = {
254323,
},
["Check if part 7 quests have been accepted"] = {
254324,
},
["Death Barrier"] = {
254326,
},
["Perimeter Defenses"] = {
254327,
254331,
254494,
},
["Sanctifying Totem Placed"] = {
254330,
},
["Purity of Light"] = {
254332,
},
["Tower Fire Visual"] = {
254336,
},
["Stand Your Ground"] = {
254339,
298193,
298197,
298204,
298351,
298352,
299274,
299277,
},
["Leap on Hir'eek"] = {
254343,
},
["Demon's Soulstone"] = {
254344,
},
["Holy Purge"] = {
254345,
254349,
},
["Nathrezim Tome of Manipulation"] = {
254346,
},
["Play Scene: Vindicaar Shoots Wall"] = {
254355,
},
["Ju'ngo Area Trigger"] = {
254357,
},
["Poke Ju'ngo"] = {
254358,
},
["Touch of the Blood God"] = {
254359,
},
["Add Spawn"] = {
254363,
352557,
},
["Cracked Radinax Control Gem"] = {
254365,
},
["Ju'ngo Explode"] = {
254367,
},
["Riding the Radinax"] = {
254372,
},
["Spire of Spite"] = {
254376,
},
["Laser Blast"] = {
254377,
254378,
267896,
267897,
275450,
275451,
275737,
275738,
},
["Learn Explore Argus"] = {
254390,
},
["Argus Explorer"] = {
254392,
1262734,
},
["Unleash Darkness"] = {
254394,
474104,
474107,
474123,
474519,
1214628,
1214631,
},
["Gravebloom"] = {
254395,
},
["Scroll of Eternal Return"] = {
254396,
268031,
},
["Felburst Micro-Artillery"] = {
254397,
},
["Become Torga"] = {
254401,
},
["Eternal Return"] = {
254404,
},
["Cube of Discovery"] = {
254405,
254406,
},
["Major Corrupting Circle Credit"] = {
254407,
},
["Become Baby Torga"] = {
254408,
},
["Man'ari Training Amulet"] = {
254409,
},
["Ping Elemental Spawn"] = {
254426,
},
["Grave Vision Transition"] = {
254433,
},
["7.3 Raid World Boss Bonus Roll"] = {
254434,
254436,
254438,
254440,
254442,
254445,
},
["7.3 Raid World Boss - Bonus Roll Prompt"] = {
254435,
254437,
254439,
254441,
254443,
254446,
},
["Yell Passed Points 0"] = {
254447,
356498,
},
["Felfire Ward"] = {
254448,
},
["Ravenous Blaze"] = {
254451,
254452,
254455,
254458,
254459,
254460,
254461,
},
["Flight Whistle Upgraded"] = {
254462,
},
["Befouled Pool"] = {
254463,
},
["Valorous Charger's Bridle"] = {
254465,
254466,
},
["Vengeful Charger's Bridle"] = {
254467,
254468,
},
["Vigilant Charger's Bridle"] = {
254469,
254470,
},
["Golden Charger's Bridle"] = {
254475,
254476,
},
["Blistering Fel"] = {
254477,
254478,
},
["Red Rune of Power"] = {
254481,
},
["Stolen Booty"] = {
254484,
},
["Blue Rune of Power"] = {
254485,
},
["Yellow Rune of Power"] = {
254486,
},
["Purple Rune of Power"] = {
254487,
},
["Green Rune of Power"] = {
254488,
},
["Orange Rune of Power"] = {
254489,
},
["Flight Out of Hir'eek's Lair"] = {
254490,
},
["Minor Corrupting Circle Credit"] = {
254492,
},
["Defiled Bwonsamdi Worshipper"] = {
254493,
},
["Fearsome Leap"] = {
254496,
254500,
254501,
254502,
},
["Dive Down"] = {
254497,
259946,
},
["1Raid Transition 01"] = {
254498,
},
["Raid Transition 02"] = {
254499,
},
["Throw Lightsphere"] = {
254503,
},
["Return Lightsphere"] = {
254504,
},
["Return to Zo'bal"] = {
254505,
},
["Barrier Generator"] = {
254513,
},
["Dwarven Cannon"] = {
254516,
},
["Flamearc (Engine Test)"] = {
254517,
},
["Glimmering Sand"] = {
254519,
},
["All-Seer's Vision"] = {
254533,
254541,
},
["Greater Blessed Bandage"] = {
254534,
254535,
},
["Hostile Territory"] = {
254536,
},
["Shattered Lightsword"] = {
254537,
},
["Ascended Vindicator"] = {
254539,
},
["7.3 Raid - Antorus - Push Loot - Boss 11"] = {
254540,
},
["7.3 Raid - Antorus - Push Loot - Boss 05"] = {
254542,
},
["Sunglow"] = {
254544,
},
["Turbo Talbuk"] = {
254545,
},
["Shatter Effigy"] = {
254551,
},
["Cancel Deathcursed"] = {
254558,
255675,
271509,
278243,
},
["Conversation: Fire!"] = {
254561,
},
["Conversation: Assassins Spotted"] = {
254563,
},
["Summon Whisper Stalker"] = {
254569,
},
["Ride Battlebeast"] = {
254571,
254832,
},
["Murloc Shield Hat"] = {
254572,
},
["Prophet's Penance"] = {
254573,
},
["The Sigil of Awakening"] = {
254576,
},
["Boon of the Steadfast"] = {
254584,
254591,
},
["+6 Fishing"] = {
254605,
},
["Ancient Fishing Line"] = {
254607,
},
["Event Throttle"] = {
254627,
},
["Credit - Feed Burned"] = {
254647,
},
["Teleport to Observer's Locus"] = {
254665,
},
["Teleport from Observer's Locus"] = {
254666,
254669,
},
["Portal to Observer's Locus"] = {
254667,
},
["Conversation: Last Time, On Eredath"] = {
254668,
},
["Squished Demon Eye"] = {
254670,
},
["Pet Cosmetic"] = {
254675,
254676,
254678,
254679,
254680,
254681,
254682,
254683,
254684,
254685,
254686,
254687,
254688,
254689,
254690,
254691,
254692,
254693,
254829,
255032,
255390,
255391,
256642,
256643,
260472,
260613,
},
["Unleash Manifestation"] = {
254694,
},
["Unending Blaze"] = {
254695,
},
["Summon Subdued Exile"] = {
254704,
},
["Boon of the Lightbearer"] = {
254706,
254707,
},
["Shield Bash Summoned Combatant"] = {
254708,
},
["Extracting Core"] = {
254710,
},
["Downward Strike"] = {
254711,
317894,
},
["Trick Smoke"] = {
254716,
},
["Malfunctioning Nova"] = {
254718,
254719,
},
["Summon Soultainted Cobra"] = {
254721,
},
["Attuning Crystal"] = {
254722,
},
["Flanking"] = {
254724,
},
["Malfunctioning Charge"] = {
254725,
},
["Dark Lashing"] = {
254727,
254728,
254732,
254733,
260256,
},
["Murmurs of the Realm"] = {
254730,
},
["Vindicate"] = {
254736,
254738,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
},
["Fresh Talbuk Meat"] = {
254742,
},
["Open Rocks"] = {
254743,
},
["Void Release"] = {
254744,
1278148,
},
["Rebellious Imp"] = {
254749,
},
["S.F.E. Interceptor"] = {
254752,
},
["S.F.E. Interceptor Passive"] = {
254753,
},
["Backpack Credit"] = {
254754,
},
["Journal Found Credit"] = {
254755,
},
["Legion Communication Orb"] = {
254756,
},
["Uuna"] = {
254763,
260548,
260576,
260578,
262319,
},
["Argus Intro"] = {
254765,
},
["Xe'ra's Resurrection"] = {
254766,
},
["Krokul Mining Pick"] = {
254767,
},
["Alleria's Encounter"] = {
254768,
},
["Tell Marcus to Move to Loc B"] = {
254770,
},
["Empowered Reverberating Strike"] = {
254795,
},
["Empowered Diabolic Bomb"] = {
254796,
},
["Empowered Ruiner"] = {
254797,
},
["COSMETIC - Arcane Dissolve Out"] = {
254799,
1244360,
},
["Anger of Ancients"] = {
254801,
},
["Credit - Trap Sprung"] = {
254804,
},
["Squawks"] = {
254811,
},
["Royal Seafeather"] = {
254812,
},
["Summon Sharkbait"] = {
254813,
},
["Free T'paartos"] = {
254814,
254817,
254819,
255084,
255085,
},
["Set ImmuneNPC ON"] = {
254815,
},
["Gutrip's Tusks"] = {
254818,
},
["Spawn Relic Elementals"] = {
254821,
},
["Relic Spawn"] = {
254822,
},
["Leave Combat"] = {
254823,
290601,
},
["Devouring Souls"] = {
254824,
},
["Steaming Turtle Soup"] = {
254825,
},
["Blackfin Stew"] = {
254826,
},
["Snapper Tofu Soup"] = {
254827,
},
["Steaming Spring Rolls"] = {
254828,
},
["Sizzling Steak"] = {
254833,
},
["Steamed Crab"] = {
254834,
},
["Jade Seared Salmon"] = {
254835,
},
["Dry-Rubbed Ribs"] = {
254837,
},
["Coastal Melon"] = {
254839,
},
["Grilled Lemonfish"] = {
254840,
},
["Onion-Tossed Rice"] = {
254841,
},
["Coastal Combination Rice"] = {
254842,
},
["Pandaren Dumplings"] = {
254844,
},
["Rotisserie Wildfowl"] = {
254845,
},
["Baked Mudfish"] = {
254846,
},
["Lob Flames"] = {
254847,
254848,
254850,
254854,
254860,
254864,
},
["Fishburger"] = {
254849,
},
["Heartland Corn"] = {
254851,
},
["\"Jade Dragon\" Noodles"] = {
254852,
},
["Bucket o' Clams"] = {
254853,
},
["Skewered Squid"] = {
254856,
},
["Grub Kabob"] = {
254857,
},
["Speared Roach"] = {
254859,
},
["Jelly-Topped Millipede"] = {
254861,
},
["Baked Shellfood"] = {
254862,
},
["Sethrak Sampler Platter"] = {
254863,
},
["Sethrak Kabob Tower"] = {
254865,
},
["Well-Aged Cheddar"] = {
254867,
},
["Tossed Fjarnshrooms"] = {
254868,
},
["Bull Steak Board"] = {
254870,
},
["Will of Thunder"] = {
254871,
},
["Irontide Recruit"] = {
254873,
},
["Holding Empty Mug"] = {
254878,
267324,
},
["Mug of Caustic Grog"] = {
254879,
},
["The Captain's Favorite Dessert"] = {
254881,
},
["Cured Charcuterie"] = {
254882,
},
["Delicate Pairing"] = {
254883,
},
["Mixed Greens"] = {
254884,
},
["Tropical Nut Blend"] = {
254885,
},
["Fresh Catch"] = {
254886,
384842,
384847,
384848,
385492,
},
["Mottled Saberfish Pair"] = {
254887,
},
["Glosseyed Perch"] = {
254888,
},
["Half-Eaten Sockeye"] = {
254889,
},
["Redshell Tartare"] = {
254890,
},
["Bucket of Chum"] = {
254891,
},
["Fruit and Cheese Platter"] = {
254892,
},
["Half-Eaten Leg of Hippogryph"] = {
254893,
},
["Chicken and Apple Plate"] = {
254894,
},
["Juicy Tomahawk"] = {
254896,
},
["Mushan Ribs"] = {
254897,
},
["Seaside Snack"] = {
254898,
},
["Raid - Aluneth  - 01"] = {
254902,
},
["Raid - Aluneth - 01"] = {
254903,
},
["Revitalize Spirit Obelisk"] = {
254904,
},
["Raid - Aluneth  - 02"] = {
254905,
},
["Raid - Aluneth  - 03"] = {
254906,
},
["Raid - Aluneth  - 04"] = {
254907,
},
["Raid - Aluneth  - 05"] = {
254908,
},
["Raid - Aluneth - 02"] = {
254909,
},
["Raid - Aluneth - 03"] = {
254910,
},
["Raid - Aluneth - 04"] = {
254911,
},
["Raid - Aluneth - 05"] = {
254912,
},
["Triple Bite"] = {
254920,
254924,
254928,
266120,
266121,
266122,
298771,
298772,
330676,
330677,
340288,
340289,
388688,
1248434,
1248436,
},
["Cursed Sausage Vendor"] = {
254930,
},
["Spirits Watch Over You"] = {
254931,
255728,
},
["Mossberry Bush"] = {
254936,
},
["Makeshift Rope"] = {
254941,
},
["Rope Snare"] = {
254942,
254949,
254950,
254951,
254954,
254955,
},
["Petrified Bones"] = {
254945,
},
["Giant Skeleton T-Rex Suicide"] = {
254947,
},
["Soulforged Construct"] = {
254958,
254973,
},
["Coin Splash"] = {
254960,
},
["Toxic Dart"] = {
254962,
256480,
453887,
},
["Gathered Souls"] = {
254974,
},
["Pickpocket Mastery"] = {
254975,
},
["Lightning Ball"] = {
254976,
254985,
254986,
254987,
254988,
254989,
258209,
259325,
471323,
471333,
471337,
},
["Pocket Flying Machine"] = {
254977,
},
["Lightning Shot"] = {
254978,
256007,
260740,
283377,
},
["Spawn Skeleton - NOT USED"] = {
254984,
},
["Arena Bonus Reward"] = {
254990,
255025,
},
["Testing"] = {
254997,
},
["Old Rotana"] = {
254998,
271238,
},
["Memory of Zem'lan"] = {
255000,
255027,
},
["Tristab"] = {
255009,
},
["Slitherskin"] = {
255012,
},
["Carry Crate Cosmetic"] = {
255013,
},
["Credit - Jar Found"] = {
255014,
},
["Grounding Totem Effect"] = {
255016,
},
["Burning Effigy"] = {
255030,
255031,
255033,
255036,
},
["Kul Tiran Herbalism"] = {
255035,
265833,
},
["Kul Tiran Mining"] = {
255040,
265852,
},
["Hologram-ify (Blue, 70% Alpha, No Fade In)"] = {
255042,
},
["Moon Frenzy"] = {
255046,
},
["Zardrax's Calling"] = {
255052,
},
["Empowered Foe Breaker"] = {
255059,
255060,
},
["Empowered Searing Tempest"] = {
255061,
255062,
255063,
},
["Kul Tiran Skinning"] = {
255065,
265870,
},
["Kul Tiran Surveying"] = {
255066,
},
["Swift Hearthing"] = {
255067,
255068,
267495,
},
["Faster Crafting"] = {
255069,
},
["Kul Tiran Crafting"] = {
255070,
},
["Seal of Critical Strike"] = {
255071,
255086,
255094,
},
["Seal of Haste"] = {
255072,
255087,
255095,
},
["Seal of Mastery"] = {
255073,
255088,
255096,
},
["Seal of Versatility"] = {
255074,
255089,
255097,
},
["Pact of Critical Strike"] = {
255075,
255090,
255098,
},
["Pact of Haste"] = {
255076,
255091,
255099,
},
["Pact of Mastery"] = {
255077,
255092,
255100,
},
["Pact of Versatility"] = {
255078,
255093,
255101,
},
["External Link Aura"] = {
255081,
},
["Zardrax Vanish"] = {
255083,
},
["Paraxis Incoming"] = {
255102,
},
["Coastal Surge"] = {
255103,
255104,
255105,
255148,
267537,
},
["9.0 Blacksmithing - Modified Crafting Reagent 03"] = {
255106,
},
["9.0 Blacksmithing - Modified Crafting Reagent 04"] = {
255107,
},
["Wanderer's Endurance"] = {
255114,
},
["Imparting Power"] = {
255121,
255125,
},
["Orange"] = {
255126,
291528,
466242,
},
["Torrent of Elements"] = {
255129,
255130,
255131,
255150,
267685,
},
["AI Cast - Zem'lan Bone Pile"] = {
255133,
},
["Curse of Gigantism"] = {
255135,
},
["Soul Feast REMOVED"] = {
255136,
},
["Soul Speed REMOVED"] = {
255138,
},
["Recruit of the Damned"] = {
255139,
},
["Gale-Force Striking"] = {
255141,
255142,
255143,
255151,
267612,
},
["Severing Strikes"] = {
255144,
255146,
277312,
277315,
},
["Open Augari Chest"] = {
255145,
},
["Battlefield: Blood Gate"] = {
255154,
},
["Ping Vehicle Units"] = {
255156,
},
["Remove Inferno Voodoo"] = {
255174,
},
["Grasp of Terror"] = {
255189,
},
["Lightforging"] = {
255191,
},
["Blast Doors"] = {
255193,
},
["Ping Adds"] = {
255195,
},
["Pirate-King Zem'lan"] = {
255196,
},
["Avatar of Aggramar"] = {
255199,
},
["Aggramar's Boon"] = {
255200,
},
["Aggramar's Sacrifice"] = {
255201,
},
["Sacrifice Jamboya"] = {
255202,
},
["Blood Gather, Zardrax Empowerer"] = {
255204,
},
["8.0 Carry Log"] = {
255205,
430135,
},
["Talon Flurry"] = {
255211,
},
["Battle Scene Static"] = {
255219,
},
["Siphon Blood"] = {
255220,
474341,
474343,
1295229,
},
["Gift of the Queen"] = {
255227,
278082,
},
["Polymorphed"] = {
255228,
386368,
393769,
459457,
1259621,
1259622,
1259623,
1259624,
1292634,
1292635,
1292636,
1292637,
1292638,
1292644,
},
["Reflective Skin"] = {
255229,
},
["Argus Outro"] = {
255233,
255235,
1249365,
1287397,
},
["Summon Steed"] = {
255236,
},
["Give Kill Credit"] = {
255238,
257755,
276022,
},
["Blood Feasting"] = {
255239,
},
["Soggy Groggy Joggy"] = {
255243,
},
["Exploding Aura"] = {
255250,
},
["F.R.I.E.D."] = {
255251,
255252,
255392,
255393,
255394,
},
["Bat Spell"] = {
255253,
255269,
255297,
},
["Rowing (Left)"] = {
255263,
269246,
},
["Battle Scene War Council Alive"] = {
255264,
},
["Pirate Crew (Bicorne, Blue)"] = {
255267,
},
["Phylactery Projection"] = {
255268,
},
["Quartermaster Tulmac"] = {
255272,
},
["Pirate Captain (Blue)"] = {
255273,
},
["Pirate Crew (Eyepatch)"] = {
255275,
},
["Cannibal Rage"] = {
255276,
},
["Pirate Crew (Eyepatch, Left)"] = {
255277,
},
["Kel'vax Dissolve"] = {
255278,
},
["Whirling Spin"] = {
255279,
255282,
255307,
255308,
337351,
337352,
},
["Pirate First Mate (Blue)"] = {
255280,
},
["Battle Scene War Council Defeated"] = {
255287,
},
["Draining Essence"] = {
255289,
1224458,
1228085,
},
["Battle Scene Portal Keeper Defeated"] = {
255291,
},
["Holding Pirate Sign"] = {
255292,
},
["Bound to Bwonsamdi"] = {
255293,
},
["Bwonsamdi Follower Dissolve"] = {
255295,
},
["Flying Roundhouse"] = {
255300,
255303,
255305,
},
["Aman'thul Energy Controller"] = {
255306,
},
["Accelerated Plague Spreader"] = {
255318,
255319,
},
["Self Combat Ping"] = {
255333,
255334,
255340,
},
["Block Ping"] = {
255338,
},
["Grapple Ping"] = {
255339,
},
["AI Cast - Sumber's Totem"] = {
255346,
},
["Jug"] = {
255351,
},
["Ancient Dry Bones"] = {
255365,
255444,
},
["Sethrak - Combat Ready"] = {
255367,
},
["Summon Dolly"] = {
255368,
},
["Dolly Is Near"] = {
255369,
},
["Sethrak Melee Attack"] = {
255370,
},
["Terrifying Visage"] = {
255371,
282521,
},
["Summon Dot"] = {
255376,
},
["Dot Is Near"] = {
255377,
},
["Withering Touch"] = {
255378,
318833,
318865,
340849,
340852,
340854,
340860,
1215600,
},
["Pirate Crew Hippo"] = {
255382,
},
["Murloc Tiki Mask"] = {
255383,
},
["Sethrak Melee Attack Spar"] = {
255385,
},
["Follow"] = {
255386,
1233996,
},
["Ferriny's Rocket Pack"] = {
255388,
},
["Ferriny's  Rocket Pack"] = {
255389,
},
["Thermo-Accelerated Plague Spreader"] = {
255395,
255396,
255397,
},
["Organic Discombobulation Grenade"] = {
255407,
255408,
255409,
},
["Shoot Wickerman"] = {
255416,
},
["Bizmo's Bountiful Bag of Bombs Aura"] = {
255417,
},
["Physical Vulnerability"] = {
255418,
},
["Holy Vulnerability"] = {
255419,
283476,
},
["Warstomp"] = {
255424,
},
["Shoot Wickerman Trigger"] = {
255426,
},
["Shadow Vulnerability"] = {
255430,
283493,
330725,
},
["Arcane Vulnerability"] = {
255433,
283494,
302999,
303673,
323692,
326127,
340533,
362837,
366381,
},
["Serrated Teeth"] = {
255434,
454587,
},
["Grogmaster"] = {
255443,
},
["Corrupt Blood"] = {
255446,
257320,
},
["Credit - large Cairn interact"] = {
255450,
},
["Elemental Cosmetic Channel"] = {
255451,
},
["Finely-Tuned Stormsteel Destroyer"] = {
255457,
255458,
255459,
},
["Rebellious Strike"] = {
255461,
},
["Bouncer Area Trigger"] = {
255462,
},
["Chat Emote Passed Points 0 @ Target"] = {
255466,
},
["Stomp Skittering Spiderling"] = {
255469,
403230,
},
["Blood Spawn"] = {
255470,
263794,
263808,
263809,
1266133,
},
["Blood Spawning"] = {
255471,
},
["Interdimensional Companion Repository"] = {
255473,
256080,
256082,
256084,
},
["Blades of the Eternal"] = {
255478,
},
["Born of Blood"] = {
255479,
},
["Maintain Summon: Flynn Guardian"] = {
255485,
},
["Ping Flynn Guardian"] = {
255487,
},
["Credit - Egg sac interact"] = {
255489,
},
["XA-1000 Surface Skimmer"] = {
255491,
256073,
256074,
256075,
},
["Random Run Speed"] = {
255494,
},
["Time of Day"] = {
255495,
264875,
267914,
267915,
274810,
274811,
274812,
313254,
1231593,
1231596,
1231597,
1231599,
},
["Sword of the Cosmos"] = {
255496,
},
["Water Barrage"] = {
255499,
429766,
429768,
},
["Zombie Interact"] = {
255501,
},
["Larry VFX Test"] = {
255507,
},
["Torch Erupt"] = {
255508,
},
["Egg Hatch Spawn In"] = {
255509,
},
["Greater Invasion Points"] = {
255510,
},
["Bwonsamdi's Presence"] = {
255512,
341843,
},
["Zo'bal Ruins"] = {
255519,
},
["Kel'vax Death"] = {
255524,
},
["Administer Tonic"] = {
255525,
},
["Golem Good"] = {
255527,
},
["Searing Binding"] = {
255528,
255530,
},
["Golem Bad"] = {
255531,
},
["Zardrax Power Expelled"] = {
255532,
},
["Glittering Scrap Musket"] = {
255538,
255539,
},
["Wind Channel"] = {
255540,
},
["Check For Players [DNT]"] = {
255547,
},
["Cut Rope"] = {
255548,
},
["Dark Spear"] = {
255553,
255554,
255845,
},
["Heavy Rope"] = {
255561,
255562,
255563,
255564,
272520,
272840,
284448,
},
["Frenzied Charge"] = {
255567,
265541,
357512,
},
["Lashing Tail"] = {
255569,
},
["Kill Credit: Speak to Vorrik"] = {
255570,
},
["Enter Wicker Man Vehicle"] = {
255578,
255621,
},
["Gilded Claws"] = {
255579,
255581,
},
["Expulsion"] = {
255580,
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
["Molten Gold"] = {
255582,
255583,
255584,
255591,
265914,
265915,
287074,
377017,
377018,
473694,
473704,
1218157,
1218158,
1310759,
},
["Rastari Skull Whistle"] = {
255588,
256090,
263018,
263597,
263598,
},
["Monocle Spawn"] = {
255590,
},
["Sky and Sea"] = {
255594,
},
["Temp"] = {
255596,
},
["Barricade Destroyed"] = {
255598,
},
["Rot Bite"] = {
255599,
},
["Boss Emote Passed Points 0 @ Target"] = {
255600,
},
["Grasping"] = {
255608,
},
["Isolated Strike"] = {
255609,
},
["Mongoose Bite"] = {
255616,
259387,
265888,
265893,
282222,
},
["Lightning Torrent"] = {
255618,
444034,
444044,
444057,
444123,
444250,
464868,
1214315,
1214322,
1214323,
1238691,
1306359,
1306366,
1307488,
},
["Blood-Tainted Cauldron of Gold"] = {
255619,
255842,
},
["Festering Eruption"] = {
255620,
255626,
},
["Emote Use"] = {
255623,
},
["Wrath of Lei Shen"] = {
255625,
},
["Piercing Thrust"] = {
255627,
271841,
},
["Thundering Blast"] = {
255630,
265496,
265497,
265512,
265519,
273748,
273750,
273751,
273756,
273757,
281100,
},
["Condensed Thunder"] = {
255631,
},
["Use Salve"] = {
255633,
},
["Golganneth's Wrath"] = {
255646,
255648,
255683,
255684,
256674,
},
["Forge of Light"] = {
255650,
259930,
},
["Holy Providence"] = {
255651,
},
["Light's Reckoning"] = {
255652,
256896,
},
["Pride of Ironhorn"] = {
255655,
},
["Waste Not, Want Not"] = {
255656,
258851,
},
["Allowed to Flee"] = {
255657,
414042,
},
["Mountaineer"] = {
255658,
},
["Rugged Tenacity"] = {
255659,
},
["Cantrips"] = {
255661,
},
["Ancient History"] = {
255663,
},
["Magical Affinity"] = {
255665,
},
["Ethereal Connection"] = {
255667,
},
["Chill of Night"] = {
255668,
},
["Entropic Embrace"] = {
255669,
256374,
259756,
259760,
470224,
1270087,
},
["Preternatural Calm"] = {
255670,
},
["Breaking Will"] = {
255671,
},
["Flame Gun"] = {
255676,
271740,
278157,
},
["Hunter Focus -40%"] = {
255677,
257280,
},
["Rupturing Note"] = {
255680,
},
["Credit - Seething Cache"] = {
255681,
},
["Ping String ID"] = {
255682,
264756,
271308,
272101,
273039,
274370,
275321,
277229,
277230,
277231,
280495,
287516,
},
["Forceful Spout"] = {
255687,
},
["Spell Vis Debug"] = {
255694,
},
["Seabraid Stallion"] = {
255695,
},
["Gilded Ravasaur"] = {
255696,
},
["Expel Worms"] = {
255697,
},
["Sandcharger Explosion"] = {
255698,
},
["Tottle"] = {
255702,
},
["Summon Sandcharger"] = {
255703,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
},
["Credit - Wicker Man Charmed"] = {
255707,
},
["Spawn Incited Sandcharger"] = {
255708,
},
["Wavesmash"] = {
255709,
},
["Da Voodoo"] = {
255717,
},
["Ready"] = {
255719,
271571,
272909,
285203,
290227,
290229,
369984,
369986,
369987,
369988,
414062,
419346,
419347,
419348,
419349,
437885,
439061,
468544,
1231189,
1276189,
1279080,
1279082,
},
["Summon Mindsucker"] = {
255721,
},
["Force Driver to Switch to Seat 2"] = {
255734,
296351,
},
["Hive Splat"] = {
255735,
312484,
},
["Burning Reflection"] = {
255737,
255738,
},
["Cosmetic - Vile Corruption"] = {
255739,
257894,
257896,
257898,
257907,
257909,
257910,
},
["Brutality of the Legion"] = {
255742,
},
["Dispel Desecration"] = {
255743,
},
["Malice of the Legion"] = {
255744,
},
["Venomous Claw"] = {
255745,
255750,
},
["Force Driver to Abandon Vehicle"] = {
255748,
},
["Ride Hozen Hang Bunny"] = {
255749,
},
["Wailing Torrent"] = {
255751,
255752,
255753,
},
["Blazing Sweep"] = {
255755,
},
["Cosmetic - WASit02 and Drink Breakable"] = {
255756,
},
["Cosmetic - Vile Corruption Burst"] = {
255757,
},
["Naja Spit"] = {
255759,
},
["Destructive Tornado"] = {
255763,
255764,
},
["Invocation of Thunder"] = {
255765,
},
["Grasp of G'huun"] = {
255767,
},
["Create Lumber +50"] = {
255774,
},
["Flaming Charge"] = {
255780,
263244,
419196,
419203,
},
["Create Iron +50"] = {
255786,
},
["Marred Corpse"] = {
255789,
255791,
255961,
255963,
290737,
},
["GM - Hidden"] = {
255792,
},
["Phoenix Renewal"] = {
255797,
255798,
},
["Anchor Me"] = {
255801,
},
["Heal Me"] = {
255806,
369407,
},
["Necropolis Ghost Scene"] = {
255807,
},
["Siren Chooser"] = {
255808,
},
["Rending Maul"] = {
255814,
270845,
319145,
472196,
1295737,
},
["0"] = {
255818,
463715,
463724,
},
["Fanatic's Rage"] = {
255824,
},
["Elemental Vision"] = {
255825,
},
["Squished!"] = {
255828,
255833,
},
["Rakera's Journal"] = {
255829,
},
["Ethereal Armor"] = {
255840,
},
["Bulwark of the Sun"] = {
255841,
},
["Poke G'huun"] = {
255850,
},
["Butcher Torga"] = {
255853,
},
["Nullification Totem Periodic"] = {
255862,
},
["Nullification Totem"] = {
255863,
255876,
},
["Summon Brannon"] = {
255864,
},
["Crawg Devour"] = {
255865,
1229945,
},
["Nullification Totem Aura Credit"] = {
255866,
},
["Trigger A"] = {
255871,
},
["Trigger B"] = {
255872,
},
["Trigger C"] = {
255873,
},
["Kill Credit: Tortollan Freed"] = {
255874,
},
["Kill Credit: Ranishu Food"] = {
255877,
},
["Banish Void"] = {
255879,
},
["Koloa Cage Accept"] = {
255885,
},
["Phoenix Feather"] = {
255891,
},
["Chronicler 1"] = {
255892,
},
["Poisoned Claws"] = {
255894,
255895,
450441,
450442,
},
["Remove Chronicler 1"] = {
255896,
},
["Shackling"] = {
255898,
350491,
355138,
1250411,
},
["Sethrak Prisoner"] = {
255900,
255902,
},
["Stinging Vulnerability"] = {
255909,
},
["Use antidote"] = {
255911,
},
["Guard 1"] = {
255912,
},
["Remove Guard 1"] = {
255913,
},
["Guard 2"] = {
255922,
},
["Remove Guard 2"] = {
255923,
},
["Ritual Voodoo"] = {
255934,
255943,
258727,
},
["Cosmic Power"] = {
255935,
364821,
431125,
},
["Belt Enchant: Holographic Horror Projector"] = {
255936,
269205,
},
["Belt Enchant: Personal Space Amplifier"] = {
255940,
269208,
},
["Illidan's Message"] = {
255942,
},
["Personal Clone Despawn"] = {
255944,
255950,
333776,
},
["Release Drekal"] = {
255947,
},
["Charrrrrge"] = {
255952,
258773,
268718,
},
["Personal Space Amplifier"] = {
255974,
},
["Steal Trinket"] = {
255977,
337356,
},
["Pallid Glare"] = {
255978,
265346,
},
["Placing Skull"] = {
255997,
},
["Vile Bombardment"] = {
256000,
256005,
256035,
256040,
256042,
257272,
257273,
278992,
278993,
},
["Blood Troll Transform"] = {
256002,
256004,
256024,
276772,
},
["Bloodhunter Poison"] = {
256003,
},
["Illidan Crystal"] = {
256006,
256012,
256015,
},
["Electroshock Mount Motivator"] = {
256008,
256070,
256071,
256072,
},
["Cinderflame Orb"] = {
256009,
256019,
256022,
},
["Anim Replacement: 1H to 1H Pierce"] = {
256013,
},
["Vile Coating"] = {
256016,
257274,
278994,
},
["Conversation: Heart of Sethraliss"] = {
256027,
},
["Arrival of the Fleet"] = {
256032,
256033,
256081,
},
["Joy!"] = {
256043,
},
["Trigger Poop"] = {
256052,
},
["Azerite Footbomb"] = {
256054,
},
["Spawn Parrot"] = {
256056,
},
["Cross Ignition"] = {
256057,
256078,
256079,
256083,
265161,
},
["Vampiric Drain"] = {
256058,
330387,
},
["Revitalizing Brew"] = {
256060,
256064,
263274,
263292,
263296,
263297,
},
["Horde Raider"] = {
256063,
281590,
},
["Gut Shot"] = {
256076,
273470,
384343,
384353,
},
["Spirits' Call"] = {
256086,
},
["AI Cast - Goldtusk Visions"] = {
256093,
},
["AI Cast - Goldtusk Visions (After Quest)"] = {
256094,
},
["Horde Shaman"] = {
256097,
281589,
},
["Viceroy Nezhar Death Transform [DNT]"] = {
256104,
},
["Azerite Powder Shot"] = {
256106,
256107,
},
["Spearhead Shot"] = {
256108,
},
["PH Goblin Hovercraft (Blue)"] = {
256121,
},
["Xiwyllag ATV"] = {
256123,
},
["PH Goblin Hovercraft (Red)"] = {
256124,
},
["PH Goblin Hovercraft (Green)"] = {
256125,
},
["Whistlebloom Burst"] = {
256127,
},
["Carry Crate (Zandalari) With Kneeling"] = {
256129,
},
["Carry Crate Stack (Zandalari) With Kneeling"] = {
256130,
},
["Super-Charged Engine"] = {
256132,
},
["Potion of Specter Swiftness"] = {
256133,
307501,
},
["Potion of Soul Purity"] = {
256134,
307199,
},
["Fervent Strike"] = {
256138,
},
["Don't See Jo'Chunga"] = {
256139,
},
["Cancel Don't See Jo'Chunga"] = {
256140,
},
["Conversation: Confront Jakra'zet"] = {
256141,
},
["Covered in Honey"] = {
256142,
},
["Dispel Disguise"] = {
256150,
256152,
256168,
309749,
339783,
},
["Deployable Attire Rearranger"] = {
256153,
256154,
256155,
256156,
},
["Drekal Confronted"] = {
256157,
},
["Carry Barrel (Zandalari) With Kneeling"] = {
256160,
},
["Blazing Azerite"] = {
256163,
256493,
270882,
},
["Blinding Powder"] = {
256165,
291490,
1253884,
1253888,
},
["Summon Bladeguard Tarkaj"] = {
256166,
},
["AI Cast - Give Water"] = {
256173,
},
["Releasing..."] = {
256174,
258544,
408028,
},
["Offer Bandages"] = {
256175,
},
["AI Cast - Give Bandages"] = {
256176,
},
["AI Cast - Give Food"] = {
256178,
},
["Offer Bed"] = {
256179,
},
["AI Cast - Offer Bed"] = {
256180,
},
["Retractable Hook"] = {
256188,
},
["Dead Man's Ale"] = {
256190,
},
["Goat's Milk"] = {
256192,
},
["Goat's Milk in a Skull Mug"] = {
256195,
},
["Void Hands Cosmetic"] = {
256197,
},
["Azerite Rounds: Incendiary"] = {
256198,
},
["Azerite Rounds: Blast"] = {
256199,
},
["Heartstopper Venom"] = {
256200,
256211,
256474,
263116,
472895,
},
["Jetpack"] = {
256205,
322353,
326791,
326793,
329046,
329047,
448487,
},
["Blast Rounds"] = {
256207,
256227,
},
["Sloppy Eater"] = {
256210,
},
["Deploy Barrel"] = {
256212,
},
["Footbomb Launcher"] = {
256213,
256214,
269493,
269496,
},
["Mass Mill Riverbud"] = {
256217,
},
["Mass Mill Star Moss"] = {
256218,
},
["Mass Mill Akunda's Bite"] = {
256219,
},
["Mass Mill Winter's Kiss"] = {
256220,
},
["Mass Mill Siren's Pollen"] = {
256221,
},
["Bleat"] = {
256222,
275569,
},
["Mass Mill Sea Stalk"] = {
256223,
},
["Codex of the Quiet Mind"] = {
256229,
256230,
256232,
256233,
256234,
},
["Tome of the Quiet Mind"] = {
256231,
256235,
256236,
256237,
},
["Darkmoon Card of War"] = {
256245,
256246,
278527,
},
["Inscribed Vessel of Mysticism"] = {
256247,
256248,
256249,
},
["Viridium Staff of Alacrity"] = {
256253,
},
["Rubellite Staff of Intuition"] = {
256254,
},
["Laribole Staff of Alacrity"] = {
256255,
256256,
256257,
},
["Scarlet Diamond Staff of Intuition"] = {
256258,
256259,
256260,
},
["Hexxed Sight"] = {
256274,
},
["Contract: Proudmoore Admiralty"] = {
256275,
256276,
256277,
256434,
},
["Contract: Order of Embers"] = {
256278,
256279,
256280,
256451,
},
["Contract: Storm's Wake"] = {
256281,
256282,
256283,
256452,
},
["Contract: Zandalari Empire"] = {
256284,
256285,
256286,
256453,
},
["Contract: Talanji's Expedition"] = {
256287,
256288,
256289,
256455,
},
["Contract: Voldunai"] = {
256290,
256291,
256293,
256456,
},
["Contract: Tortollan Seekers"] = {
256294,
256295,
256296,
256459,
},
["Contract: Champions of Azeroth"] = {
256297,
256298,
256299,
256460,
},
["Sanguine Feather Quill of Lana'thel"] = {
256301,
},
["Vantus Rune: Uldir"] = {
256302,
256303,
256304,
256305,
},
["Mass Mill Anchor Weed"] = {
256308,
},
["Health Cut"] = {
256309,
},
["Scroll of Capsizing"] = {
256310,
},
["Barbed Strike"] = {
256314,
},
["Hir'eek's Fury"] = {
256316,
256328,
256530,
256531,
256917,
},
["Volatile Drum"] = {
256317,
256318,
256319,
},
["Hardened Belly"] = {
256320,
256670,
},
["Shaving"] = {
256323,
},
["Check if Q48800 and Q49078 are completed"] = {
256326,
},
["The Coup"] = {
256332,
256345,
279079,
279082,
},
["Gift of the Lifebinder"] = {
256338,
256351,
257619,
261239,
},
["Pointed Carapace"] = {
256339,
256340,
},
["Within Blood Pool"] = {
256341,
},
["Poke Jo'Chunga"] = {
256348,
},
["Hir'eek Ride"] = {
256352,
256353,
},
["Major Dinofication"] = {
256354,
},
["Vicious Chomp"] = {
256355,
392006,
444972,
465820,
},
["Shark Toss"] = {
256358,
256420,
256424,
256477,
256584,
},
["Objective Complete: Have Drink"] = {
256360,
},
["Ripper Punch"] = {
256363,
},
["Poison Stab"] = {
256364,
256367,
},
["Right Shark Riding"] = {
256368,
},
["Hir'eek Diving Vehicle"] = {
256373,
},
["Minor Dinofication"] = {
256384,
},
["Temple Grounds"] = {
256385,
256386,
},
["Cursed Hoof"] = {
256387,
288502,
},
["Initialization Sequence"] = {
256388,
256397,
258029,
},
["Conversation: The Keepers' Keys"] = {
256392,
270489,
},
["Reorigination Pulse"] = {
256393,
256396,
},
["Life-giving Roots"] = {
256398,
},
["Withering Roots"] = {
256399,
},
["Hir'eek Ride Cancel"] = {
256400,
},
["Left Shark Riding"] = {
256402,
},
["Shark Tornado"] = {
256405,
256546,
},
["Dread Superstition"] = {
256407,
},
["Essence Swap"] = {
256408,
},
["Sample Blood"] = {
256411,
},
["Armory Research"] = {
256413,
283318,
285243,
},
["Check Player Possessed Aura (Hexxed Sight)"] = {
256414,
},
["\"Testing\""] = {
256416,
},
["Check Player Possessed Aura (Unnerving Howl)"] = {
256417,
},
["Check Player Possessed Aura (Pallid Glare)"] = {
256418,
},
["Check Player Possessed Aura (Cursed Hoof)"] = {
256419,
},
["Saurolisk Venom"] = {
256421,
},
["Steel Weapons Upgrade"] = {
256433,
},
["Conversation: Singing"] = {
256435,
},
["Summon Shadow Trigger"] = {
256436,
},
["Habutu"] = {
256437,
},
["Zolani"] = {
256438,
},
["Tied Down"] = {
256441,
262096,
},
["Cannon Lob"] = {
256446,
256447,
},
["Steel Armor Upgrade"] = {
256449,
},
["Tether Shot"] = {
256450,
256465,
262101,
},
["Steel Armor"] = {
256454,
264740,
},
["Beat Wings"] = {
256469,
},
["Trigger Golganneth Ability"] = {
256471,
},
["Blowgun"] = {
256478,
},
["Scare Tadpole"] = {
256481,
},
["Rearm"] = {
256489,
256490,
256494,
256588,
256706,
348124,
348372,
},
["Carrying Munitions"] = {
256496,
285497,
348494,
1241255,
},
["Blood Horror"] = {
256497,
256548,
},
["Kyanite Ring"] = {
256501,
272230,
},
["Arf Arf"] = {
256506,
},
["Solstone Ring"] = {
256507,
272226,
},
["Golden Beryl Ring"] = {
256508,
272227,
},
["Kubiline Ring"] = {
256509,
272228,
},
["Amberblaze Loop"] = {
256510,
256514,
256515,
},
["Owlseye Loop"] = {
256511,
256516,
256517,
},
["Tidal Amethyst Loop"] = {
256512,
256518,
256519,
},
["Royal Quartz Loop"] = {
256513,
256520,
256521,
},
["Fredfall"] = {
256527,
256528,
},
["Conversation Delay Aura"] = {
256533,
},
["Falling on Jo'chunga Conversation"] = {
256534,
},
["Fake Cower"] = {
256540,
256547,
256549,
},
["End of All Things"] = {
256544,
1287477,
},
["Flailing Shark"] = {
256550,
256551,
256552,
256553,
256555,
},
["Poke Jo'Chunga to Highlight"] = {
256554,
},
["Left Blood Pool"] = {
256556,
},
["Poke Jo'Chunga to remove highlight"] = {
256557,
},
["Finished Gryphon Dummy"] = {
256558,
},
["Eaten by Hir'eek"] = {
256560,
},
["Frost Shock Overload"] = {
256561,
},
["Hir'eek Eat Sacrifice"] = {
256562,
},
["Gore Vomit"] = {
256563,
},
["Summon Gryphon Vehicle"] = {
256566,
256729,
},
["Death Fog Warning Visual"] = {
256570,
},
["In Spawned WMO"] = {
256571,
},
["Mark of the Damned"] = {
256573,
350505,
350837,
351376,
},
["Pig Top Hat"] = {
256574,
},
["Pig Goggles"] = {
256576,
},
["Soulfeast"] = {
256577,
259147,
},
["Put Down Gently"] = {
256578,
348496,
},
["Ranishu Escape"] = {
256580,
},
["Stomp!"] = {
256581,
441012,
448351,
472345,
1233454,
},
["Pig Dock Hat"] = {
256582,
},
["Barrel Smash"] = {
256589,
256594,
},
["reuseme"] = {
256596,
268707,
268727,
296744,
},
["Pig Belt"] = {
256598,
},
["Point Blank Blast"] = {
256600,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Drust Skeleton Helm"] = {
256604,
},
["Pile of Bones"] = {
256606,
256608,
256634,
256708,
256720,
257446,
257483,
260679,
324083,
},
["Ride Cannon"] = {
256609,
272137,
},
["Mass Prospect Monelite"] = {
256611,
},
["Mass Prospect Storm Silver"] = {
256613,
},
["Shock Baton"] = {
256615,
261688,
261794,
},
["Tooth Breaker"] = {
256616,
},
["Outrigger Harpoon"] = {
256617,
256618,
},
["Mass Prospect Platinum"] = {
256622,
},
["Slobber Knocker"] = {
256627,
},
["Kaja Is Near"] = {
256628,
258378,
},
["Summon Rakera"] = {
256630,
},
["Rakera is Near"] = {
256631,
280396,
},
["Reanimated Raptor"] = {
256633,
257525,
},
["AI Controller - Remove Need"] = {
256646,
},
["Loa Corruption"] = {
256652,
},
["Don't See Jomubu"] = {
256654,
},
["Cancel Don't See Jomubu"] = {
256655,
},
["Soulcatcher Totem"] = {
256659,
256725,
},
["Soul Siphon Ping"] = {
256662,
},
["Soulless Husk"] = {
256665,
},
["Outrigger Harpoon Dummy"] = {
256669,
260493,
260494,
},
["Summon Kenzou"] = {
256672,
},
["Hanging Pig"] = {
256677,
},
["Summon Tacha NOT USED"] = {
256680,
},
["Summon Omi"] = {
256684,
},
["Deadly Solstone"] = {
256689,
},
["Versatile Kyanite"] = {
256690,
},
["Straddling Viridium"] = {
256691,
},
["Masterful Kubiline"] = {
256692,
},
["Natant Rubellite"] = {
256693,
},
["Quick Golden Beryl"] = {
256694,
},
["Versatile Royal Quartz"] = {
256695,
},
["Deadly Amberblaze"] = {
256696,
},
["Masterful Tidal Amethyst"] = {
256698,
},
["Quick Owlseye"] = {
256699,
},
["Kraken's Eye of Strength"] = {
256700,
},
["Kraken's Eye of Agility"] = {
256701,
},
["Kraken's Eye of Intellect"] = {
256702,
},
["Jewelhammer's Focus"] = {
256703,
},
["Cancel Spirit Journey"] = {
256704,
},
["Singing Steel"] = {
256709,
},
["Burning Arsenal"] = {
256710,
265688,
},
["Go"] = {
256712,
},
["Ancient Vision"] = {
256714,
},
["Sunwell (Void)"] = {
256717,
256876,
256877,
},
["Ping Summons String ID"] = {
256721,
},
["Ancient Vision, Heretic"] = {
256722,
},
["Conversation: Friends"] = {
256726,
},
["Ping String ID NOT USED"] = {
256727,
},
["Conversation: That's Mine!"] = {
256728,
},
["Retrieve Phylactery"] = {
256733,
},
["Poking"] = {
256738,
279508,
292181,
292191,
292192,
294932,
326640,
326643,
326664,
},
["Coarse Leather Barding"] = {
256739,
256790,
286019,
286021,
},
["Drums of the Maelstrom"] = {
256740,
256791,
},
["Focusing Crystal"] = {
256741,
256743,
256744,
256746,
256747,
461257,
},
["Shimmerscale Diving Suit"] = {
256742,
256792,
},
["Shimmerscale Diving Helmet"] = {
256745,
256793,
},
["Coarse Leather Treads"] = {
256748,
},
["Coarse Leather Vest"] = {
256749,
},
["Coarse Leather Gauntlets"] = {
256750,
},
["Coarse Leather Helm"] = {
256751,
},
["Coarse Leather Leggings"] = {
256752,
},
["Shadow Dissolve Out"] = {
256753,
264928,
},
["Coarse Leather Pauldrons"] = {
256754,
},
["Coarse Leather Waistguard"] = {
256755,
},
["Coarse Leather Armguards"] = {
256756,
},
["Shimmerscale Armguards"] = {
256757,
},
["Shimmerscale Waistguard"] = {
256758,
},
["Shimmerscale Pauldrons"] = {
256759,
},
["Shimmerscale Leggings"] = {
256760,
},
["Shimmerscale Helm"] = {
256761,
},
["Shimmerscale Gauntlets"] = {
256762,
},
["Shimmerscale Vest"] = {
256763,
},
["Shimmerscale Treads"] = {
256764,
},
["Hardened Tempest Boots"] = {
256765,
},
["Imbued Tempest Boots"] = {
256766,
},
["Emblazoned Tempest Boots"] = {
256767,
},
["Hardened Tempest Leggings"] = {
256768,
},
["Imbued Tempest Leggings"] = {
256769,
},
["Emblazoned Tempest Leggings"] = {
256770,
},
["Mistscale Boots"] = {
256771,
},
["Imbued Mistscale Boots"] = {
256772,
},
["Emblazoned Mistscale Boots"] = {
256773,
},
["Mistscale Leggings"] = {
256774,
},
["Imbued Mistscale Leggings"] = {
256775,
},
["Emblazoned Mistscale Leggings"] = {
256776,
},
["Shimmerscale Striker"] = {
256777,
},
["Coarse Leather Cestus"] = {
256778,
},
["Mistscale Knuckles"] = {
256779,
256780,
256781,
},
["Hardened Tempest Knuckles"] = {
256782,
256783,
256784,
},
["Ride Construct"] = {
256785,
272690,
},
["Recurve Bow of the Strands"] = {
256787,
256788,
256789,
},
["Curved Diamond Awl Blade"] = {
256794,
},
["Conversation: Discovery"] = {
256795,
},
["Ping Death"] = {
256797,
},
["Surv 8 - Flanking Strike"] = {
256802,
},
["Ghost Beam"] = {
256804,
},
["Shadow Dissolve In (Very Slow)"] = {
256808,
},
["Revealing Gaze"] = {
256811,
370223,
370754,
371042,
397215,
},
["Keg of Caustic Grog"] = {
256813,
},
["Mark of the Pantheon"] = {
256814,
257233,
},
["Mark of Aggramar"] = {
256815,
},
["Celestial Bulwark"] = {
256816,
},
["Mark of Aman'thul"] = {
256817,
},
["Glimpse of Enlightenment"] = {
256818,
},
["Mark of Golganneth"] = {
256819,
256821,
},
["Ravaging Storm"] = {
256820,
257286,
},
["Mark of Eonar"] = {
256822,
256824,
},
["Emerald Blossom"] = {
256823,
257442,
257503,
355913,
355916,
365261,
367979,
373766,
},
["Mark of Khaz'goroth"] = {
256825,
},
["Worldforger's Flame"] = {
256826,
257244,
},
["Rush of Knowledge"] = {
256828,
},
["Pantheon's Gaze"] = {
256829,
},
["Path of the Titans"] = {
256830,
},
["Aggramar's Fortitude"] = {
256831,
},
["Aman'Thul's Grandeur"] = {
256832,
},
["Golganneth's Thunderous Wrath"] = {
256833,
257430,
257671,
},
["Eonar's Verdant Embrace"] = {
256834,
257470,
257471,
257472,
257473,
257474,
257475,
},
["Khaz'goroth's Shaping"] = {
256835,
},
["Norgannon's Command"] = {
256836,
},
["Abandon Keula"] = {
256837,
},
["Golem: Summon Spirit"] = {
256841,
},
["Assign Need"] = {
256843,
},
["Golem: Spirit Summon to Threat List"] = {
256845,
},
["Deadeye Aim"] = {
256846,
},
["Jo'Chunga Ride Along"] = {
256847,
},
["Dino Might"] = {
256849,
256850,
},
["Tumbling Down"] = {
256852,
},
["Warboard - Neutral"] = {
256856,
},
["Ping Jo'chunga to appear"] = {
256858,
},
["Animate Golem"] = {
256859,
256860,
},
["Jo'chunga appears on Hir'eek"] = {
256861,
},
["Keula's Call"] = {
256862,
},
["Vehicle Safe Fall"] = {
256863,
},
["Quickshot"] = {
256864,
},
["Ruinous Bolt"] = {
256865,
256952,
260696,
260700,
265877,
273150,
277394,
280206,
339120,
386096,
},
["Iron Ambush"] = {
256866,
257270,
},
["Heavy Hitter"] = {
256867,
273681,
381885,
},
["Ruinous Volley"] = {
256871,
265876,
},
["Soul Curse"] = {
256874,
},
["Bone Splinter"] = {
256880,
266035,
},
["Refugee Cower"] = {
256883,
},
["Runic Mark"] = {
256885,
256887,
264104,
264105,
354926,
354927,
354928,
357046,
1224801,
1224842,
1224845,
1225787,
1225792,
1225796,
1268925,
},
["Scroll of the Missing"] = {
256886,
},
["Feasting"] = {
256888,
273717,
396959,
417308,
1217217,
},
["Summon Hungering Soul"] = {
256891,
},
["Blood Corrupt"] = {
256892,
},
["Hungering Soul"] = {
256894,
},
["Clamping Jaws"] = {
256897,
256928,
},
["Summon Deathkeeper Chala"] = {
256898,
},
["Hold Helmet"] = {
256902,
257943,
},
["Sic' em"] = {
256903,
256910,
256961,
},
["Throw Crates"] = {
256911,
256967,
},
["Barbed Blade"] = {
256913,
256914,
},
["Hammer Shark"] = {
256918,
},
["Runic Blade"] = {
256921,
256922,
},
["Sawtooth Shark"] = {
256923,
},
["Summon Thornhound"] = {
256930,
},
["Summon Boss Tak"] = {
256933,
},
["Boss Tak is Near"] = {
256934,
},
["Summon Brambleguard"] = {
256936,
},
["Feed Krolusk"] = {
256943,
},
["Pantheon Intro Movie"] = {
256945,
},
["Void Boss Dissolve In"] = {
256946,
},
["Spatial Rift"] = {
256948,
257034,
257040,
1247312,
1297867,
},
["Decaying Touch"] = {
256951,
265881,
318312,
339046,
},
["Cinderflame"] = {
256953,
256955,
257016,
},
["Bad Voodoo - Dummy"] = {
256956,
},
["Watertight Shell"] = {
256957,
257069,
},
["Rotting Decay"] = {
256959,
256960,
258722,
258724,
258725,
258726,
368700,
392758,
392760,
},
["Thorned Barrage"] = {
256962,
256964,
256965,
265760,
265761,
},
["Scroll of Refrigeration"] = {
256966,
},
["Scroll of Quickening"] = {
256968,
},
["Beast Master Dies"] = {
256972,
},
["Beast Dies"] = {
256974,
},
["Carrying Contained Soul"] = {
256975,
},
["Powder Shot"] = {
256979,
274830,
},
["Frightened Stomp"] = {
256981,
256983,
256991,
256992,
256995,
256996,
262606,
},
["Gather Cargo"] = {
256985,
},
["Soul Restored"] = {
256987,
},
["Spirit Cosmetic Spell with Hover Lower Body"] = {
256988,
},
["Jump Charge Landing"] = {
256989,
},
["Grapeshot"] = {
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
["Weeping Soul"] = {
257010,
265878,
},
["Cosmetic Dead Hanging"] = {
257012,
},
["Splinter Spike"] = {
257015,
257017,
257020,
265757,
265758,
265759,
},
["Cosmetic Dead Hanging While Kneeling"] = {
257018,
},
["Cosmetic Dead Drowned (Drowned Frozen) (DNT)"] = {
257022,
},
["Dread Mark"] = {
257024,
257026,
265879,
265880,
},
["Island Initialization"] = {
257025,
},
["Fuselighter"] = {
257028,
257033,
258634,
259273,
271839,
271840,
},
["Cosmetic Dead While Chanting"] = {
257029,
},
["Lingering Dread"] = {
257030,
265882,
1251813,
},
["Dread Call"] = {
257032,
},
["Cut Out Stomach"] = {
257035,
},
["Blubbering Charge"] = {
257037,
257038,
},
["Feral Bond"] = {
257042,
257043,
},
["Rain of Decay"] = {
257046,
257047,
257051,
257060,
257061,
},
["Pecking Fury"] = {
257054,
},
["Larry Bug Test"] = {
257057,
},
["Decaying Ground"] = {
257065,
},
["Heave Ho!"] = {
257067,
},
["Armament"] = {
257068,
262327,
263052,
263053,
},
["Dominate the Weak"] = {
257070,
257072,
},
["Dagger Foot Cosmetic"] = {
257071,
},
["Summon Barbed Goliath"] = {
257085,
},
["Vile Stench"] = {
257090,
257094,
},
["Tidespray Linen Sandals"] = {
257095,
},
["Tidespray Linen Mittens"] = {
257096,
},
["Tidespray Linen Hood"] = {
257097,
},
["Tidespray Linen Pants"] = {
257099,
},
["Cleaving Smack"] = {
257100,
},
["Tidespray Linen Spaulders"] = {
257101,
},
["Tidespray Linen Belt"] = {
257102,
},
["Tidespray Linen Bracers"] = {
257103,
},
["Tidespray Linen Robe"] = {
257104,
},
["Tidespray Linen Cloak"] = {
257107,
},
["Embroidered Deep Sea Cloak"] = {
257114,
257115,
257116,
},
["Lucky Sevens"] = {
257117,
},
["Embroidered Deep Sea Gloves"] = {
257118,
},
["Imbued Deep Sea Gloves"] = {
257120,
},
["Emblazoned Deep Sea Gloves"] = {
257121,
},
["Embroidered Deep Sea Breeches"] = {
257122,
},
["Imbued Deep Sea Breeches"] = {
257123,
},
["Emblazoned Deep Sea Breeches"] = {
257124,
},
["Deep Sea Bag"] = {
257125,
257126,
257127,
},
["Embroidered Deep Sea Bag"] = {
257128,
257129,
257130,
},
["Battle Flag: Spirit of Freedom"] = {
257131,
257132,
257133,
274827,
},
["Battle Flag: Phalanx Defense"] = {
257134,
257135,
257136,
274836,
},
["Battle Flag: Rallying Swiftness"] = {
257137,
257138,
257139,
},
["REUSE ME (DNT)"] = {
257140,
282541,
282721,
283036,
283037,
283096,
290660,
},
["Pet - Hot Air Balloon (DNT)"] = {
257141,
},
["Da Mojo"] = {
257142,
},
["Earthen Hold"] = {
257143,
275821,
387657,
},
["Leather Gathering"] = {
257146,
257147,
257148,
},
["Scale Gathering"] = {
257149,
257150,
257151,
},
["Bone Gathering"] = {
257152,
257153,
257154,
},
["Skinning Technique: Leather Gathering (Rank 1)"] = {
257155,
},
["Skinning Technique: Leather Gathering (Rank 2)"] = {
257158,
},
["Skinning Technique: Leather Gathering (Rank 3)"] = {
257159,
},
["Skinning Technique: Bone Gathering (Rank 1)"] = {
257162,
},
["Skinning Technique: Bone Gathering (Rank 2)"] = {
257163,
},
["Skinning Technique: Bone Gathering (Rank 3)"] = {
257164,
},
["Skinning Technique: Scale Gathering (Rank 1)"] = {
257165,
},
["Skinning Technique: Scale Gathering (Rank 2)"] = {
257166,
},
["Skinning Technique: Scale Gathering (Rank 3)"] = {
257167,
},
["Cursed Slash"] = {
257168,
},
["Savage Tempest"] = {
257170,
275775,
},
["Update Phase Shift and Zone Auras and Despawn Summons"] = {
257177,
},
["Mount is Dead"] = {
257180,
},
["Summon Lumberjack Guardian"] = {
257194,
257198,
281891,
281892,
},
["Lavacore Bomb"] = {
257199,
257201,
257202,
257211,
},
["Dirty Horse Costume"] = {
257204,
257205,
},
["Holy Cremation"] = {
257206,
},
["Summon Golly"] = {
257207,
},
["Check if all quests are accepted (DNT)"] = {
257210,
},
["Khaz'goroth Energy Bar"] = {
257213,
},
["Titanforging"] = {
257214,
},
["Titanforged"] = {
257215,
},
["Shooing"] = {
257217,
279313,
295626,
1219657,
1262675,
},
["Bag"] = {
257219,
},
["Swooping Charge"] = {
257221,
257222,
257224,
266988,
266989,
},
["Jagged Fangs"] = {
257223,
},
["Thorned Claw"] = {
257225,
264140,
277395,
},
["Zeecha is Dead"] = {
257227,
257245,
},
["Barbed Explosion"] = {
257228,
},
["Blow the Man Down!"] = {
257229,
257230,
},
["Erupting Flames"] = {
257236,
257239,
257485,
381476,
},
["Norgannon's Fireball"] = {
257241,
},
["Norgannon's Frostbolt"] = {
257242,
},
["Norgannon's Arcane Missile"] = {
257243,
},
["Talanji Running Off"] = {
257248,
257249,
},
["Bramblepelt"] = {
257250,
257251,
},
["Play Chapter 1 Movie (DNT)"] = {
257255,
},
["Summon Lumberjack"] = {
257259,
257261,
},
["Swiftwind Saber"] = {
257267,
257268,
257269,
257278,
257293,
257454,
413139,
413140,
413143,
413145,
413146,
413147,
413149,
},
["Dread Roar"] = {
257275,
325549,
1305775,
},
["Targeted"] = {
257277,
309312,
},
["Mysterious Whispers"] = {
257290,
},
["Feed Macaw"] = {
257294,
},
["Wolf Eating"] = {
257295,
},
["Tortured Rage"] = {
257296,
},
["Thornshaping"] = {
257297,
272285,
},
["Ember of Rage"] = {
257298,
257299,
257300,
},
["Flaming Shrapnel"] = {
257308,
},
["Aimed Sjot"] = {
257311,
257312,
},
["Black Powder Bomb"] = {
257314,
257315,
},
["Avast, ye!"] = {
257316,
},
["Zardrax's Grasp"] = {
257319,
},
["The Dazar'ai Complete"] = {
257323,
},
["Gore Crash"] = {
257326,
},
["Awoken Essence"] = {
257327,
},
["Soulguard"] = {
257328,
274458,
274459,
314797,
},
["You Were Warned"] = {
257329,
257331,
257335,
262038,
305442,
305443,
},
["Shocking Claw"] = {
257333,
257337,
267551,
275102,
1217294,
1217295,
1217296,
},
["Deer Eating"] = {
257341,
},
["Dauntless Strike"] = {
257345,
},
["Thorned Burst"] = {
257351,
},
["Soul Filth"] = {
257359,
},
["none"] = {
257368,
},
["Warcry"] = {
257383,
265081,
276699,
},
["Soul Filth Volley"] = {
257385,
},
["Closed"] = {
257386,
},
["Hold Bow State"] = {
257389,
},
["Ground Rot"] = {
257390,
257393,
277649,
277650,
},
["Pointed Smash"] = {
257396,
},
["Healing Balm"] = {
257397,
},
["Golem's Wrath"] = {
257400,
257401,
},
["Loaded Dice: All Hands!"] = {
257402,
},
["Hook Despawn"] = {
257406,
257439,
},
["Brutal Backhand"] = {
257412,
257426,
},
["Jetpack Flames"] = {
257416,
448491,
1219172,
},
["Thorned Javelin"] = {
257429,
},
["Summon Skeleon"] = {
257432,
},
["All hands!"] = {
257435,
},
["Grasp of the Damned"] = {
257438,
323827,
},
["Sethrak - Guarding"] = {
257441,
},
["Ateena's Revenge"] = {
257443,
257445,
},
["Verdant Embrace"] = {
257444,
360995,
361195,
370115,
373514,
396557,
409895,
1242513,
1242514,
},
["Jocasta's Revenge"] = {
257447,
257449,
},
["On the Hook"] = {
257452,
257459,
321768,
},
["Fracking Totem"] = {
257455,
257480,
257481,
258475,
268204,
268206,
},
["Pterrordax Released"] = {
257456,
},
["Throw Fishbones"] = {
257457,
},
["Loaded Dice: Man-O-War"] = {
257458,
},
["Fiery Debris"] = {
257460,
347935,
},
["Rapid Strike"] = {
257462,
},
["Sethrak - Combat Ready, Boss"] = {
257463,
},
["Summon Pterrordax Hatchling"] = {
257466,
},
["Soul's Gaze"] = {
257467,
257468,
257489,
},
["Empowering Skycaller Gem"] = {
257469,
257486,
257487,
},
["Encrusted Shell"] = {
257477,
},
["Charged Spear Throw"] = {
257490,
257492,
257493,
},
["Cutwater Wake"] = {
257491,
257494,
},
["Bubble Barrier"] = {
257496,
},
["Forest Guardian"] = {
257499,
1217474,
1217484,
},
["Grand Howl"] = {
257502,
},
["Cosmetic - WASit02 and Fish Breakable"] = {
257507,
280186,
},
["Release Rak'jani"] = {
257509,
266203,
},
["Skycaller's Subjugation"] = {
257512,
},
["Find All Piles"] = {
257513,
},
["Restless Bones"] = {
257515,
},
["Rotten Strike"] = {
257518,
257519,
},
["Rabbit Eating"] = {
257529,
},
["Norgannon's Divine Smite"] = {
257532,
},
["Norgannon's Wrath"] = {
257533,
},
["Norgannon's Shadow Bolt"] = {
257534,
},
["Quilboar Trap"] = {
257539,
},
["Jagged Cut"] = {
257543,
257544,
},
["Cosmetic - Boar Eating"] = {
257545,
},
["Summon Scion of Rakjan"] = {
257547,
},
["Deathly Howl"] = {
257548,
358635,
},
["Rocky Bash"] = {
257549,
},
["Client Scene Start"] = {
257550,
264095,
264346,
},
["Client Scene Aura Cancel"] = {
257551,
},
["Earthen Strike"] = {
257552,
352671,
420125,
},
["Whirling Stone"] = {
257553,
},
["Whack"] = {
257556,
},
["[NOT USED] Summon Hatchling (Orange)"] = {
257557,
},
["[NOT USED] Summon Black Hatchling"] = {
257560,
},
["[NOT USED] Summon Hatchling (Brown)"] = {
257562,
},
["Tainted Guardian Idle (DNT)"] = {
257566,
},
["Skeleton Death"] = {
257569,
257573,
257574,
257576,
},
["Add All Players in 300 yards to Tap List (Dead or Alive)"] = {
257581,
},
["Raging Gaze"] = {
257582,
271526,
},
["Escape From Argus"] = {
257586,
},
["The Triumvirate's Decision"] = {
257587,
},
["Windrunner's Sight"] = {
257589,
},
["Earthen Animation"] = {
257590,
257592,
},
["Crown's Gift"] = {
257591,
},
["Call Earthrager"] = {
257593,
},
["Earthrager Spawn"] = {
257595,
},
["Azerite Infusion"] = {
257596,
257597,
271698,
275806,
275807,
275808,
275812,
275813,
275814,
275817,
275818,
275819,
276102,
276104,
276105,
},
["Pterrordax Rescued"] = {
257599,
},
["Perculia's Peculiar Parrot"] = {
257603,
},
["Chaud's Chariot"] = {
257604,
},
["Argus Summoning"] = {
257605,
},
["Argus Leaving"] = {
257606,
},
["Soaked"] = {
257607,
257854,
},
["Upheaval"] = {
257608,
257612,
257615,
257617,
259717,
259718,
259720,
268070,
270438,
272511,
272756,
273615,
274213,
280568,
319273,
375943,
376343,
376484,
376487,
396286,
396288,
408092,
410295,
410296,
410297,
410298,
431620,
1219253,
1219254,
1219255,
1219257,
1306008,
1306011,
1306015,
1306052,
1306329,
},
["Haunting Expulsion"] = {
257610,
257611,
257613,
257614,
257643,
},
["Trick Shots"] = {
257621,
257622,
1220290,
1220309,
1220353,
1220370,
1220375,
1222788,
1225925,
1225935,
1226288,
},
["Witch Doctor Spoken"] = {
257623,
},
["Earthen Crash"] = {
257629,
},
["Dust Exhaust"] = {
257640,
},
["Ping Summons: End Rak'jan Bombing Run"] = {
257646,
},
["Savage Hook"] = {
257647,
},
["Drop the Grog"] = {
257648,
257699,
},
["Boiling Rage"] = {
257649,
257650,
283206,
283207,
283208,
377384,
},
["Choking Smoke"] = {
257651,
},
["Grounded Rage"] = {
257659,
257660,
257661,
},
["Summon Rak'jan the Unbroken Vehicle"] = {
257668,
},
["Breakable WAHammer 01"] = {
257669,
257888,
258240,
260439,
390427,
},
["G'huun's Fury"] = {
257670,
},
["Larry Test Heal"] = {
257672,
},
["Life Energy"] = {
257673,
},
["Spawn Oozes"] = {
257681,
},
["Ping Ooze Spawn"] = {
257682,
},
["Tiki Mask"] = {
257685,
277065,
},
["See Venrik Cower Emote"] = {
257686,
},
["Venrik Cower Emote"] = {
257687,
},
["Tiki Blaze"] = {
257689,
257692,
258421,
279247,
279249,
},
["IconA"] = {
257695,
},
["IconB"] = {
257696,
},
["IconC"] = {
257697,
},
["Dropped Mug of Caustic Grog"] = {
257698,
},
["Teleport to Atal'Dazar"] = {
257700,
275277,
293667,
},
["Teleport to Freehold"] = {
257701,
},
["Thesis Pages on Boar tusk"] = {
257706,
},
["Caustic Splash of Grog"] = {
257708,
},
["8.0 Blacksmithing"] = {
257709,
},
["8.0 Blacksmithing - Teach"] = {
257710,
},
["Ceremonial Bonesaw"] = {
257715,
},
["Ancient Runebound Tome"] = {
257716,
},
["Disembowling Sickle"] = {
257717,
},
["Jagged Blade of the Drust"] = {
257718,
},
["Ritual Fetish"] = {
257719,
},
["Akun'Jar Vase"] = {
257720,
},
["Urn of Passage"] = {
257721,
},
["Rezan Idol"] = {
257722,
},
["High Apothecary's Hood"] = {
257723,
},
["Bwonsamdi Voodoo Mask"] = {
257724,
},
["Cross da Veil"] = {
257731,
},
["Shattering Bellow"] = {
257732,
},
["Raoul's Private Reserve"] = {
257734,
},
["Under The Table"] = {
257735,
},
["Thundering Squall"] = {
257736,
257737,
},
["Blind Rage"] = {
257739,
257741,
343371,
343372,
420525,
420531,
420604,
422139,
455549,
455551,
455555,
},
["Grappling Shot"] = {
257745,
257746,
261222,
261233,
},
["Loaned S.E.L.F.I.E. Camera"] = {
257750,
262333,
},
["Goin' Bananas"] = {
257756,
257757,
},
["Diplomacy: Amani"] = {
257758,
},
["Vial of Wild Mojo"] = {
257770,
},
["Wicker Man Idle"] = {
257771,
},
["Plague Step"] = {
257774,
257775,
},
["Crippling Shiv"] = {
257777,
},
["Wraithstrike"] = {
257778,
257781,
},
["Diplomacy: Sandfury"] = {
257779,
},
["Getting Ugly"] = {
257780,
},
["Mojo of Wraithstrike"] = {
257782,
},
["Flashing Daggers"] = {
257785,
263019,
263020,
265503,
},
["Freehold Arena Personal Phase"] = {
257786,
},
["Barge Ride"] = {
257788,
257789,
},
["Howling Fear"] = {
257791,
422959,
449455,
},
["Disabled Portal Visual"] = {
257792,
},
["Barge Ride, Summon Troll"] = {
257794,
},
["Chanting"] = {
257795,
},
["Vampiric Brew"] = {
257798,
},
["Cutwater Regalia"] = {
257800,
},
["Despawn Freehold Arena Personal Phase"] = {
257801,
},
["Venomous Jaw"] = {
257804,
257805,
},
["Azshara"] = {
257809,
},
["Preparing Barge"] = {
257811,
},
["Release Prisoner"] = {
257814,
265644,
326925,
},
["Under One Banner"] = {
257821,
},
["[DNT] Summon Ungo"] = {
257822,
},
["[DNT] Despawn Cauldron + WD"] = {
257824,
},
["[DNT] Summon Cauldron"] = {
257825,
257838,
257844,
},
["Motivating Cry"] = {
257827,
273633,
},
["Greasy"] = {
257829,
257950,
},
["Ring of Boot Round 1 Intro"] = {
257830,
282337,
282338,
282339,
282340,
282341,
282342,
},
["Grabbing..."] = {
257831,
318682,
409680,
1302187,
},
["Squeal!"] = {
257832,
},
["Worshipper Empower (DNT)"] = {
257836,
},
["Untying"] = {
257837,
413109,
},
["[DNT] Summon Iri"] = {
257839,
},
["General Trigger - 132 - Self"] = {
257843,
},
["[DNT] Summon Kor"] = {
257845,
},
["Ring of Boot Round 2 Intro"] = {
257850,
},
["Witch Channel"] = {
257853,
262055,
266050,
},
["Sargeras' Rage"] = {
257869,
},
["Barge Phase"] = {
257873,
},
["Enrage Skeletons"] = {
257874,
},
["No Good, Dirty, Rotten, Candy Stealer!"] = {
257875,
},
["Ring of Boot Round 4 Intro"] = {
257876,
},
["Valiant Thrust"] = {
257878,
},
["Break Water"] = {
257882,
257883,
257884,
395167,
395168,
395169,
},
["Brine Pool"] = {
257886,
279959,
},
["Summon Escape Gryphon"] = {
257897,
},
["Painful Motivation"] = {
257899,
},
["Shell Bounce"] = {
257900,
257901,
257902,
257904,
257905,
257906,
},
["Set Trap"] = {
257903,
},
["Oiled Blade"] = {
257908,
1214712,
},
["Unleashed Rage"] = {
257911,
284883,
297925,
297929,
297931,
297936,
},
["Mother's Spirit"] = {
257912,
},
["Destroy Effigy"] = {
257913,
1257871,
1257903,
},
["Pickup Pig"] = {
257915,
257917,
},
["Valiant Defense"] = {
257916,
},
["Urn of Voices"] = {
257918,
277739,
277740,
},
["Fel Torch"] = {
257920,
257921,
},
["Breakable WAScrubbing 01"] = {
257925,
314020,
},
["Sargeras' Fear"] = {
257931,
258739,
},
["Harlan Dice Boss Whisper 01"] = {
257934,
},
["Harlan Dice Boss Whisper 02"] = {
257935,
},
["Matriarch's Call"] = {
257936,
257951,
261467,
261475,
},
["Harlan Dice Boss Whisper 03"] = {
257937,
},
["Harlan Dice Boss Whisper 04"] = {
257940,
},
["Thrill of the Hunt"] = {
257944,
257946,
312365,
1265051,
},
["Wispy Effect"] = {
257948,
},
["Kill Credit: Voice"] = {
257953,
},
["Kill Credit: Eyes"] = {
257954,
},
["Fel Reaver Hover"] = {
257955,
},
["Tiki Mask (Zandalari)"] = {
257957,
258061,
},
["Chains of Sargeras"] = {
257961,
},
["Sentence of Sargeras"] = {
257966,
257987,
258088,
},
["Death Titan Floating in Space Visual"] = {
257967,
},
["Blood Spatter"] = {
257975,
257983,
257984,
257985,
257986,
},
["Hydrate"] = {
257982,
431683,
},
["Thwarting"] = {
257988,
},
["Create Leather"] = {
257993,
},
["Create Mail"] = {
257994,
},
["Create Plate"] = {
257995,
},
["Zuvembi Haze"] = {
257998,
259060,
},
["Port to Sunwell Portal"] = {
257999,
},
["Shattered Bonds"] = {
258000,
},
["Search for Puddles"] = {
258002,
},
["Sanguine Pool"] = {
258003,
258004,
294667,
294669,
1301052,
},
["Fury Subsides"] = {
258006,
258069,
},
["Apocalypsis Module"] = {
258007,
258206,
258207,
},
["Elevator Audio"] = {
258008,
},
["Dredging the Deep"] = {
258009,
258010,
258011,
},
["Barge Ride, Summon Skeletal Troll"] = {
258019,
},
["Lightforged Felcrusher"] = {
258022,
},
["Bilewing Hive Breaks"] = {
258023,
},
["Collective Punishment"] = {
258026,
258027,
258782,
258783,
},
["Doug Test - Undesaturate Aura"] = {
258028,
},
["Apocalypsis Zone"] = {
258030,
258034,
258035,
},
["AI Whisper Points 0 @ Target"] = {
258031,
314967,
},
["Energy Fill [DNT]"] = {
258032,
265249,
276280,
},
["Energy Drain [DNT]"] = {
258033,
265250,
274558,
274561,
},
["Apocalypsis Pulse"] = {
258037,
258038,
},
["Deadly Scythe"] = {
258039,
},
["Titanic Essence"] = {
258040,
},
["Argus P1 Energy Controller"] = {
258041,
},
["Argus P2 Energy Controller"] = {
258042,
},
["Bursting Soul"] = {
258043,
},
["Argus P4 Energy Controller"] = {
258044,
},
["Blood Troll Dive (DNT)"] = {
258048,
},
["Barge Ride, Summon Bat Rider"] = {
258049,
},
["Handsomified"] = {
258053,
},
["Saltwater Whirl"] = {
258054,
},
["Ping Eel Aggro"] = {
258056,
},
["Kill Credit: Zul"] = {
258057,
},
["Highmountain Thunderhoof"] = {
258060,
},
["Hanzabu's Mojo Fetish"] = {
258062,
},
["A Tribute for Death"] = {
258063,
},
["Barge Ride, Summon Talanji"] = {
258064,
},
["Talanji's Fury"] = {
258066,
},
["Trigger Talanji Death Beam (DNT)"] = {
258067,
},
["Sargeras' Gaze"] = {
258068,
},
["Itchy Bite"] = {
258075,
260016,
},
["Effigy Beam"] = {
258077,
},
["Chilling Roar"] = {
258078,
259854,
},
["Massive Chomp"] = {
258079,
326909,
},
["Cosmetic - Ready Thrown Anim Kit"] = {
258081,
},
["Icy Claws"] = {
258082,
},
["Mythic P1 Cleanup"] = {
258083,
},
["Conversation: Healed"] = {
258091,
},
["Fire Mojo"] = {
258092,
},
["Breath of Vol'jamba"] = {
258094,
},
["Eyes of Vol'jamba"] = {
258097,
258799,
},
["Death Spiral"] = {
258103,
473519,
1215787,
1215790,
1215793,
1215810,
1215881,
1215884,
1215889,
1216453,
1216474,
1216745,
1216748,
1223240,
},
["Argus Mythic Transform"] = {
258104,
},
["Eye of Vol'jamba"] = {
258105,
258106,
258109,
},
["Empty Pod"] = {
258122,
},
["Detonation Warning"] = {
258123,
},
["Effigy Knockback Event"] = {
258127,
},
["8FX Bonfire (With Sound)"] = {
258131,
},
["Lashers Attack"] = {
258132,
},
["Darkstep"] = {
258133,
389424,
391642,
420886,
1286169,
1286173,
},
["Makeshift Shiv"] = {
258134,
},
["Draining Grip"] = {
258136,
258137,
258140,
},
["Sandblast"] = {
258138,
281318,
},
["Seawater Bolt"] = {
258142,
},
["Phase Prereq - Helena's House"] = {
258145,
},
["Wounding Bite"] = {
258147,
},
["Salt Blast"] = {
258150,
271046,
},
["Watery Dome"] = {
258153,
},
["Taz'dingo!"] = {
258154,
265319,
},
["Wardrums"] = {
258156,
258159,
},
["Pencil In Ear - Gnome - Cosmetic"] = {
258161,
},
["Bane Strike"] = {
258162,
},
["Conversation: Wagon Ready"] = {
258163,
},
["Quakesand"] = {
258169,
258170,
258171,
258173,
258174,
},
["Grit Nova"] = {
258175,
258178,
258196,
258211,
},
["Blood Troll Missile (DNT)"] = {
258176,
},
["Twin Cleave"] = {
258183,
258184,
265323,
265324,
265332,
265341,
},
["Trigger Spell"] = {
258185,
},
["Crushing Cleave"] = {
258186,
},
["Earth Fracture"] = {
258188,
},
["Fury of the Phoenix"] = {
258189,
258191,
260427,
},
["Irontide Hat"] = {
258192,
},
["Generic - Demon Creator Full Heal"] = {
258193,
},
["Credit - Cyril White"] = {
258198,
},
["Impaling Quills"] = {
258200,
258201,
258204,
277415,
},
["Rubble"] = {
258202,
322778,
},
["Landmine"] = {
258210,
},
["Leap to Hir'eek"] = {
258213,
258217,
259111,
},
["Zala'marTalking - 01"] = {
258214,
},
["Throw Sap"] = {
258223,
},
["Throw Mine"] = {
258224,
258305,
472633,
},
["Summit Ward"] = {
258225,
},
["Weighted Glove"] = {
258230,
},
["Sleeping Quill Dart"] = {
258235,
258236,
259226,
261567,
},
["Stone Rush"] = {
258237,
},
["Zala'mar Talking - 02"] = {
258238,
},
["Digging Through The Past - Deliver Book Credit"] = {
258239,
},
["Here, Boy!"] = {
258242,
259592,
},
["combat test"] = {
258243,
},
["Zala'mar Talking - 03"] = {
258244,
},
["Subdue Tainted Guardian"] = {
258246,
},
["Perched"] = {
258247,
466036,
},
["AI Cast - Give Weapon: Swords"] = {
258248,
},
["AI Cast - Give Helmet"] = {
258251,
},
["AI Cast - Give Banner"] = {
258253,
},
["Keyholder"] = {
258254,
},
["Vile Corruption Burst"] = {
258255,
},
["Quillbomb"] = {
258257,
258258,
260148,
260149,
},
["Quest Credit - The Sea Shrine - Investigate"] = {
258263,
},
["Nisha is Near"] = {
258265,
309504,
},
["Nisha Guardian Spawn - Equipment Check"] = {
258267,
},
["Has Swords"] = {
258271,
},
["Pumpkin"] = {
258273,
258292,
},
["Pistol Shot - Kul Tiran Axe Spell Visual"] = {
258274,
},
["Has Staff"] = {
258275,
},
["Has Scythe"] = {
258276,
},
["Has Helmet"] = {
258277,
},
["Viscous Quill Repellent"] = {
258278,
},
["Has Banner"] = {
258279,
},
["Summon Lil' Tika"] = {
258280,
274202,
},
["Nisha Guardian - Helmet"] = {
258281,
},
["Maintain Summon - Lil' Tika"] = {
258282,
},
["Ping Raptor Baby - Quest Complete"] = {
258283,
},
["Nisha Guardian - Banner"] = {
258284,
},
["Phase Prereq - Tea Party"] = {
258286,
},
["AI Cast - Give Weapon: Staff"] = {
258287,
},
["AI Cast - Give Weapon: Sethrak Scythe"] = {
258289,
},
["Kill Credit (DNT)"] = {
258293,
1288339,
258294,
258307,
264807,
268043,
288122,
288123,
288287,
289210,
289938,
320090,
321013,
321341,
321668,
323023,
324465,
324491,
331681,
332813,
332925,
333328,
334085,
356617,
356768,
356780,
356858,
356882,
356903,
357395,
361456,
363281,
374266,
375409,
376602,
377275,
377424,
377529,
381898,
382011,
386217,
389187,
390559,
390731,
390735,
390739,
390743,
394755,
396389,
396398,
398146,
398429,
398457,
399737,
403837,
406114,
432811,
468759,
1225313,
1225314,
1226358,
1226409,
1226603,
1226701,
1226722,
1226735,
1226771,
1226775,
1226791,
1226912,
1226959,
1226965,
1227070,
1227392,
1227752,
1227765,
1228089,
1228090,
1228112,
1228118,
1228121,
1228122,
1228123,
1228232,
1228275,
1228276,
1228277,
1228309,
1228310,
1228311,
1228312,
1228346,
1228434,
1228730,
1229022,
1229023,
1229025,
1229027,
1229068,
1229069,
1229070,
1229180,
1229182,
1229184,
1229259,
1229350,
1229355,
1229707,
1229738,
1230191,
1230303,
1230337,
1230348,
1230559,
1230614,
1230991,
1231205,
1231302,
1231419,
1231421,
1231422,
1231423,
1231512,
1231562,
1231563,
1231564,
1231565,
1231666,
1231728,
1231781,
1231905,
1231957,
1231958,
1231960,
1231961,
1231963,
1231973,
1231977,
1231998,
1232381,
1232583,
1232594,
1232595,
1232642,
1232805,
1232827,
1232889,
1233063,
1233068,
1233089,
1233161,
1233180,
1233279,
1233510,
1233658,
1233810,
1233811,
1233812,
1233889,
1233914,
1233961,
1234007,
1234008,
1234081,
1234198,
1234203,
1234711,
1235084,
1235085,
1235086,
1235087,
1235304,
1235697,
1235699,
1235700,
1235702,
1235800,
1235980,
1235981,
1235982,
1235983,
1235991,
1237005,
1237229,
1237243,
1237248,
1237249,
1237250,
1237296,
1237705,
1237733,
1237820,
1237841,
1237946,
1238003,
1238011,
1238148,
1238357,
1238448,
1238464,
1238690,
1238864,
1238992,
1238993,
1239055,
1239056,
1239060,
1239061,
1239064,
1239102,
1239104,
1239105,
1239165,
1239453,
1239561,
1239566,
1239624,
1239636,
1239637,
1239687,
1239690,
1239692,
1239695,
1239698,
1239808,
1240007,
1240230,
1240572,
1240825,
1241055,
1241062,
1241063,
1241071,
1241072,
1241074,
1241081,
1241258,
1241608,
1242360,
1242511,
1242516,
1242538,
1242748,
1243098,
1243099,
1243100,
1243101,
1243269,
1243645,
1243754,
1243869,
1243907,
1243954,
1244044,
1244488,
1244522,
1244938,
1245106,
1245107,
1245108,
1245109,
1245172,
1245185,
1245374,
1245451,
1245488,
1245491,
1245494,
1245512,
1245718,
1245737,
1245738,
1245739,
1245740,
1245799,
1245800,
1245801,
1245804,
1245805,
1245806,
1245807,
1245808,
1245809,
1245810,
1245811,
1245812,
1245813,
1245814,
1245815,
1245816,
1245817,
1245818,
1245819,
1245820,
1245821,
1245822,
1246063,
1246064,
1246339,
1246356,
1246533,
1246534,
1246535,
1246547,
1246624,
1246658,
1246872,
1246994,
1246995,
1246996,
1247023,
1247024,
1247277,
1247541,
1247543,
1247567,
1247680,
1248017,
1248632,
1248767,
1248779,
1248838,
1249532,
1249904,
1250022,
1250474,
1250488,
1250641,
1250643,
1250645,
1250647,
1250863,
1250946,
1251076,
1251078,
1251404,
1251648,
1251810,
1251994,
1252014,
1252015,
1252536,
1252537,
1252562,
1252563,
1252568,
1252569,
1252571,
1252573,
1252583,
1252792,
1253077,
1253955,
1253956,
1254001,
1254003,
1254005,
1254006,
1254009,
1254011,
1254012,
1254014,
1254027,
1254028,
1254029,
1254031,
1254033,
1254267,
1254862,
1254866,
1254868,
1255181,
1255458,
1255561,
1256084,
1256088,
1256094,
1256114,
1256297,
1256377,
1256513,
1256514,
1256515,
1256633,
1256634,
1256662,
1256663,
1256668,
1256670,
1256721,
1257277,
1257331,
1257568,
1257787,
1257805,
1257881,
1257899,
1258000,
1258002,
1258029,
1258059,
1258094,
1258111,
1258187,
1258249,
1258250,
1258259,
1258262,
1258387,
1258388,
1258390,
1258399,
1258477,
1258628,
1258779,
1258785,
1258791,
1258793,
1258795,
1258796,
1258855,
1258943,
1258982,
1258985,
1258999,
1259267,
1259268,
1259269,
1259385,
1259401,
1259414,
1259435,
1259473,
1259506,
1259759,
1260002,
1260014,
1260053,
1260065,
1260240,
1260391,
1260392,
1260433,
1260437,
1260438,
1260468,
1260721,
1260802,
1261054,
1261277,
1261580,
1261581,
1261646,
1261955,
1261964,
1262153,
1262259,
1262874,
1263312,
1263402,
1263418,
1263437,
1263503,
1263596,
1263609,
1264667,
1264672,
1264793,
1264907,
1265373,
1265410,
1266092,
1266114,
1266463,
1266477,
1266550,
1266552,
1266629,
1266812,
1266824,
1266990,
1268719,
1268777,
1268778,
1268779,
1268780,
1269003,
1269296,
1270183,
1270434,
1270785,
1270861,
1270971,
1271200,
1271219,
1271330,
1271345,
1271403,
1271404,
1271591,
1271845,
1272066,
1272303,
1272313,
1272619,
1272654,
1272656,
1272657,
1272659,
1272836,
1272861,
1272954,
1272964,
1273304,
1276194,
1276245,
1276251,
1276254,
1276255,
1277023,
1277435,
1277791,
1277792,
1277850,
1277977,
1278085,
1278120,
1278804,
1278900,
1279061,
1279135,
1279727,
1279733,
1279735,
1279787,
1280100,
1280635,
1281436,
1281898,
1282627,
1282657,
1282867,
1282949,
1283050,
1283784,
1284953,
1284985,
1285011,
1285047,
1285426,
1285654,
1285672,
1285674,
1285679,
1285721,
1285797,
1285806,
1285852,
1285953,
1285959,
1285960,
1285963,
1285967,
1286063,
1286067,
1286101,
1286116,
1286117,
1286157,
1286162,
1286163,
1286230,
1286256,
1286296,
1286300,
1286311,
1286346,
1286376,
1286379,
1286380,
1286382,
1286393,
1286418,
1286494,
1286507,
1286508,
1286548,
1286552,
1286558,
1286575,
1286659,
1286673,
1286692,
1286710,
1286910,
1286975,
1286977,
1287033,
1287039,
1287089,
1287103,
1287307,
1287309,
1287310,
1287341,
1287356,
1287394,
1287417,
1287418,
1287419,
1287699,
1287744,
1287748,
1287777,
1288644,
1288645,
1288650,
1288663,
1289301,
1290164,
1290455,
1290483,
1290484,
1290487,
1290948,
1290951,
1291264,
1291325,
1291422,
1291479,
1291586,
1291666,
1292284,
1292346,
1292462,
1292491,
1293283,
1293621,
1293785,
1293935,
1294045,
1294075,
1294421,
1294538,
1294758,
1295054,
1295375,
1295376,
1295733,
1297669,
1298114,
1298702,
1298703,
1298704,
1298705,
1298706,
1298708,
1298709,
1298710,
1298711,
1298712,
1299978,
1300060,
1300179,
1300182,
1300183,
1300184,
1300203,
1300315,
1300319,
1300368,
1300370,
1300632,
1300688,
1300693,
1300731,
1300758,
1300832,
1300887,
1301985,
1302386,
1303212,
1307879,
1308088,
1308098,
1308099,
1308120,
1310364,
1310368,
1310370,
1313550,
1314944,
1316979,
1316980,
1317220,
1318904,
1318906,
1320859,
1320958,
1320968,
1320988,
1327717,
1288831,
1291625,
1291626,
1291627,
1291628,
1293453,
1293625,
1301251,
1301262,
1301305,
1301321,
1301409,
1301419,
1301542,
1301545,
1301569,
1302021,
1302050,
1302164,
1302168,
1302240,
1308934,
1309753,
1310202,
},
["NOT THE FACE"] = {
258295,
258296,
259375,
272143,
},
["Call Osprey"] = {
258299,
},
["Playing Hard to Get"] = {
258301,
258330,
258331,
258332,
},
["Despawn Tika"] = {
258302,
},
["Natal'hakata's Directions"] = {
258308,
},
["Bwonsamdi Final Convo (DNT)"] = {
258311,
},
["Summon Salton"] = {
258312,
},
["Handcuff"] = {
258313,
},
["Kill Credit Loti"] = {
258314,
},
["Teleport to Scenario"] = {
258315,
304327,
},
["Hold Arm"] = {
258316,
},
["Riot Shield"] = {
258317,
},
["Opened Bwonsamdi's Gate (DNT)"] = {
258319,
313730,
},
["Hold Leg"] = {
258320,
},
["Filthy Blade"] = {
258321,
},
["Quest Credit - Jewel of the Tides - Talk to Salton"] = {
258322,
},
["Sea Shrine - Glow Effect"] = {
258325,
},
["Enraging Vapors"] = {
258329,
},
["Freehold Keyring"] = {
258333,
},
["Abandon - Remove Tracking Quests"] = {
258335,
},
["Blackout Barrel"] = {
258337,
258338,
258874,
258875,
258878,
},
["Icy  Snowball"] = {
258342,
},
["Gorilla Sleep On Spawn"] = {
258343,
},
["Event - Witch Trial Started"] = {
258345,
},
["Port to End Scene Location"] = {
258348,
},
["Teleport Despawn"] = {
258351,
},
["End Fight Conversation"] = {
258353,
},
["Despawn Tortollan Summons"] = {
258358,
},
["Throw Wood"] = {
258362,
443803,
443804,
},
["Pile o' Scrap"] = {
258365,
},
["Cosmetic Blood Horror"] = {
258367,
258368,
},
["Death Titan Test"] = {
258369,
},
["Grasp of the Unmaker"] = {
258373,
258375,
},
["Trick Shots Aimed Shot Targeting"] = {
258374,
},
["Trick Shots Rapid Fire Targeting"] = {
258376,
},
["Quest Credit - The Violet Shrine - Investigate"] = {
258377,
},
["Rakera Spotted"] = {
258380,
},
["Conversation: Rakera Spotted"] = {
258382,
},
["_JKL - Live Update Test 01"] = {
258385,
},
["Resilient Defenses"] = {
258387,
},
["Photographer State"] = {
258389,
258395,
258396,
},
["Mill Foreman"] = {
258391,
},
["Armor Scraps"] = {
258393,
258397,
261713,
},
["Kill Credit - Armor Scraps - Normal"] = {
258394,
},
["Barge Ride, Summon T-Rex"] = {
258400,
},
["Blood Barrage"] = {
258401,
258405,
323064,
323067,
323068,
323108,
323111,
323118,
323156,
323485,
},
["Wicker Man Aura"] = {
258402,
},
["_JKL - SQL - Difficulty"] = {
258407,
},
["Titan Forging"] = {
258408,
258419,
258420,
258422,
258423,
258424,
258425,
258431,
258432,
258433,
258434,
258435,
258436,
},
["General Trigger 4"] = {
258414,
321878,
},
["Primordium Key"] = {
258417,
},
["Summon Blood Troll Bat"] = {
258426,
},
["Rainbow Connection"] = {
258428,
},
["Lumberjack's Axe"] = {
258430,
259001,
289744,
290150,
},
["Trigger Talanji Take a Breather (DNT)"] = {
258438,
},
["Barge Ride, Summon Blood Witch Cazex"] = {
258439,
},
["Summon Final T-Rex"] = {
258440,
258460,
},
["Trigger Talanji Trigger Finale (DNT)"] = {
258443,
},
["Quest Backup"] = {
258444,
258445,
399651,
},
["Kill Credit - Armor Scraps - Knights"] = {
258446,
},
["Kill Credit - Armor Scraps - Riflemen"] = {
258447,
},
["Kill Credit - Armor Scraps - Harthan Lightblade"] = {
258448,
},
["Kill Credit - Armor Scraps - Delen Brightwood"] = {
258449,
},
["Escort Phase Exclusion Aura Cancel"] = {
258450,
},
["Tell Joan to Start Escort"] = {
258451,
},
["Recently Petrified"] = {
258453,
},
["Troop Production"] = {
258456,
},
["Despawn Blood Troll Ambusher Summons"] = {
258457,
},
["Despawn All Riverboat Summons"] = {
258458,
},
["Update Phase Shift - 25s Delay"] = {
258459,
},
["Quest Credit - The Storm Shrine - Investigate"] = {
258461,
},
["Akunda Freed"] = {
258462,
281152,
},
["Queue for Timewalking: Ulduar"] = {
258464,
},
["Disembodied Limb"] = {
258465,
258466,
},
["Island"] = {
258467,
},
["Remember"] = {
258470,
258471,
},
["Conversation: Rakera Remembers"] = {
258476,
},
["Northern Barrens"] = {
258477,
},
["Ashenvale"] = {
258479,
258553,
},
["Subdue Elements"] = {
258480,
},
["Stonetalon Mountains"] = {
258481,
258555,
},
["Southern Barrens"] = {
258482,
258557,
},
["Desolace"] = {
258483,
258558,
},
["Thousand Needles"] = {
258484,
258559,
},
["Feralas"] = {
258485,
258560,
},
["Dustwallow Marsh"] = {
258486,
258561,
},
["Tanaris"] = {
258487,
258562,
},
["Felwood"] = {
258488,
258563,
1288386,
},
["Winterspring"] = {
258489,
258564,
},
["Un'Goro Crater"] = {
258490,
258565,
},
["Silithus"] = {
258491,
258566,
},
["Silverpine Forest"] = {
258492,
},
["Ghostlands"] = {
258493,
},
["Hillsbrad Foothills"] = {
258495,
},
["Arathi Highlands"] = {
258497,
258567,
},
["Northern Stranglethorn"] = {
258498,
258568,
},
["Hinterlands"] = {
258499,
258569,
},
["Cape of Stranglethorn"] = {
258500,
258570,
},
["Western Plaguelands"] = {
258501,
258571,
},
["Swamp of Sorrows"] = {
258502,
258572,
},
["Badlands"] = {
258503,
258573,
},
["Searing Gorge"] = {
258504,
258574,
},
["Blasted Lands"] = {
258505,
258575,
},
["Burning Steppes"] = {
258508,
258576,
},
["Eastern Plaguelands"] = {
258509,
258577,
},
["Hellfire Peninsula"] = {
258510,
258578,
},
["Zangarmarsh"] = {
258511,
258579,
},
["Terokkar Forest"] = {
258512,
258580,
},
["Nagrand"] = {
258513,
258541,
258581,
258608,
455237,
},
["Blade's Edge Mountains"] = {
258514,
258582,
},
["Shadowmoon Valley"] = {
258516,
258584,
258604,
455234,
},
["Dragonblight"] = {
258519,
258587,
},
["Grizzly Hills"] = {
258520,
258588,
455238,
},
["Zul'Drak"] = {
258521,
258589,
},
["Mount Hyjal"] = {
258526,
258593,
455229,
},
["Vashj'ir"] = {
258527,
258594,
},
["Deepholm"] = {
258528,
258595,
},
["Uldum"] = {
258529,
258596,
455232,
},
["Twilight Highlands"] = {
258530,
258597,
300078,
300079,
455233,
1219112,
},
["Jade Forest"] = {
258531,
258598,
450734,
},
["Valley of the Four Winds"] = {
258532,
258599,
455553,
},
["Krasarang Wilds"] = {
258533,
258600,
},
["Kun-Lai Summit"] = {
258534,
258601,
451776,
},
["Townlong Steppes"] = {
258535,
258602,
},
["Dread Wastes"] = {
258536,
258603,
},
["Frostfire Ridge"] = {
258537,
},
["Gorgrond"] = {
258538,
258605,
455236,
},
["Talador"] = {
258539,
258606,
},
["Spires of Arak"] = {
258540,
258607,
},
["Necrotic Explosion"] = {
258543,
315907,
},
["Exit Barge Phase (DNT)"] = {
258545,
258547,
},
["Conversation: Jakra'zet's Plan"] = {
258546,
},
["Darkshore"] = {
258548,
285803,
285804,
285805,
288172,
288174,
290266,
290268,
},
["Westfall"] = {
258549,
},
["Loch Modan"] = {
258550,
},
["Bloodmyst Isle"] = {
258551,
},
["Redridge Mountains"] = {
258552,
},
["Duskwood"] = {
258554,
1263003,
},
["Wetlands"] = {
258556,
},
["Conscript Bell"] = {
258609,
},
["Magic Channel"] = {
258616,
},
["Quest Credit - Shrine of the Sands - Investigate"] = {
258619,
},
["Quest Credit - The Shrine of Nature - Investigate"] = {
258620,
},
["Quest Credit - The Crimson Shrine - Investigate"] = {
258621,
},
["Resonant Quake"] = {
258622,
258628,
471894,
1213143,
},
["Prisoner Intro Conversation"] = {
258623,
},
["Prisoner Outro Conversation"] = {
258624,
},
["Resonant Aftershock"] = {
258627,
},
["Glacial Dance"] = {
258636,
258637,
},
["Imbued Tidewater"] = {
258638,
},
["Sewer Trap"] = {
258639,
},
["Quest Credit - Not All That Glitters - First Objective"] = {
258641,
},
["Feedback Overload"] = {
258643,
},
["Uber Heal"] = {
258644,
},
["Rubellite - Swim Speed Bonus +5% (DNT)"] = {
258645,
},
["Release Saurolisk"] = {
258655,
},
["Sarah's Second Spell Test"] = {
258658,
},
["Fire Channel Test"] = {
258659,
1223632,
},
["Research"] = {
258665,
404647,
404658,
},
["Climbing Ring"] = {
258668,
258669,
259768,
},
["Cosmetic Red Gem - Aura"] = {
258671,
},
["Cosmetic Green Gem - Aura"] = {
258679,
},
["REUSEME"] = {
258680,
259249,
259534,
372720,
372752,
372867,
372889,
},
["Cosmetic Blue Gem - Aura"] = {
258682,
},
["Jeremy's Test Spell"] = {
258688,
258813,
},
["Spirit Twist"] = {
258689,
259075,
259228,
},
["Chopping Meat"] = {
258691,
},
["Backup Credit - Find Edwin"] = {
258692,
},
["Backup Credit - Save  Edwin"] = {
258693,
},
["Reset Ping"] = {
258694,
258708,
259789,
261929,
266062,
266138,
280243,
319442,
},
["Invigorating Ice"] = {
258697,
},
["Area Death (Non-Players)"] = {
258702,
},
["Corrupted Gold"] = {
258703,
258709,
277072,
},
["_JKL - SQL - Chain Cast 03a"] = {
258704,
},
["_JKL - SQL - Chain Cast 03b"] = {
258705,
},
["_JKL - SQL - Chain Cast 02"] = {
258706,
},
["_JKL - SQL - Chain Cast 01"] = {
258707,
},
["Backup Credit - Save  Edwin, Again"] = {
258710,
},
["Spirit Flow"] = {
258712,
},
["Aquabolt"] = {
258713,
},
["Rescue Scratchy"] = {
258717,
},
["Scratched!"] = {
258718,
},
["Giant Jewel - Cosmetic"] = {
258720,
},
["Hanging Pig Fetish"] = {
258721,
},
["Grotesque Pool"] = {
258723,
},
["Vehicle Production"] = {
258728,
},
["Background Filter"] = {
258730,
},
["Might of Sargeras"] = {
258731,
},
["Military Whistle"] = {
258737,
261734,
},
["Bandaged"] = {
258742,
},
["Lighting Charge"] = {
258746,
},
["Firelands Filter"] = {
258749,
258820,
},
["Frostmourne Filter"] = {
258750,
258818,
},
["Sha Filter"] = {
258751,
258819,
},
["Twilight Filter"] = {
258752,
258815,
},
["Sleetstorm"] = {
258754,
258755,
},
["Shoulder Check"] = {
258756,
},
["Throw Paddle"] = {
258757,
},
["Green Jewel - Bunny - Cosmetic"] = {
258759,
},
["Blue Jewel - Bunny - Cosmetic"] = {
258760,
},
["Cosmetic - Ground Smoke Blue (50% scale)"] = {
258761,
},
["Red Jewel - Bunny - Cosmetic"] = {
258762,
},
["Summon Baine"] = {
258763,
258764,
285361,
},
["Vault Gem - Blue Beam"] = {
258765,
},
["Vault Gem - Green Beam"] = {
258766,
},
["Vault Gem - Red Beam"] = {
258767,
},
["Splitting Slash"] = {
258768,
},
["Shattered Emerald"] = {
258774,
},
["Shattered Sapphire"] = {
258775,
},
["Sea Spout"] = {
258777,
258778,
258779,
},
["First 3 Shrines Complete - Samuel RP"] = {
258784,
},
["Popcorn Impact"] = {
258786,
},
["Lumberjack Outfit"] = {
258788,
259335,
259337,
259338,
},
["Summon Taelia"] = {
258789,
268414,
268418,
269760,
271253,
272200,
363882,
363883,
363889,
363892,
},
["Summon Pike"] = {
258790,
264664,
264784,
283298,
},
["Cosmetic - Reading Book, Standing"] = {
258793,
273259,
389531,
393603,
397765,
},
["Regenerative Ice Block"] = {
258794,
},
["Brightfly"] = {
258796,
258797,
},
["Design: Jewelhammer's Focus"] = {
258800,
},
["Ecto Blast"] = {
258802,
},
["Argus Filter"] = {
258803,
258811,
258817,
},
["Voodoo Fog"] = {
258806,
},
["Bubbling Cauldron"] = {
258807,
1282916,
1282918,
1282935,
1285454,
1285455,
1288464,
1288466,
1291787,
1291788,
1291790,
1291814,
},
["You have it!"] = {
258812,
},
["Da'jul's Fire Stance (DNT)"] = {
258816,
},
["Testing Testing 123"] = {
258821,
},
["Edge of Annihilation"] = {
258832,
258833,
258834,
258835,
328880,
329613,
},
["Rent Soul"] = {
258836,
258837,
258839,
258939,
260899,
},
["Soulrending Scythe"] = {
258838,
},
["Cosmetic Dead Drowned (DNT)"] = {
258840,
434531,
},
["Cosmetic Blood Melt Away (DNT)"] = {
258842,
},
["GENERIC - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
258843,
290609,
397462,
409843,
411364,
430251,
430944,
452761,
453579,
454480,
1236771,
1238692,
1245559,
1245893,
1261541,
1269821,
1288320,
1288340,
1291833,
1317512,
},
["Ruined Cauldron"] = {
258844,
},
["Nightborne Manasaber"] = {
258845,
},
["Set Threat -1 [DNT]"] = {
258847,
263146,
},
["Old Diving Helmet"] = {
258852,
},
["Clean up Ghosts"] = {
258853,
},
["Quest Credit - The Missing Chapter - Search for Clues"] = {
258856,
},
["Essence Break"] = {
258860,
320338,
1245759,
},
["Create Translation"] = {
258861,
},
["Search Shattered Construct"] = {
258862,
},
["Suppression Fire"] = {
258864,
265624,
},
["Prophet's Intervention"] = {
258870,
},
["Sit and Talk"] = {
258872,
},
["The Chief's Enforcer"] = {
258880,
258884,
},
["Trail of Ruin"] = {
258881,
258883,
},
["Mourning"] = {
258882,
},
["Gahz'rilla's Fang"] = {
258885,
},
["Cycle of Hatred"] = {
258887,
1214887,
1214890,
},
["Bite of Serra'kis"] = {
258896,
},
["Piercing Bullet"] = {
258901,
},
["POW-R Amp Platform"] = {
258902,
258910,
},
["Eggy"] = {
258904,
},
["Oops."] = {
258909,
},
["Inner Flames"] = {
258935,
258938,
329422,
329423,
},
["Summon Lt. Cleardawn"] = {
258940,
263740,
},
["Maintain Summons"] = {
258941,
263741,
263759,
263768,
274729,
275696,
283608,
298086,
305503,
305958,
325456,
343589,
1286170,
1286185,
1286422,
1286424,
1287926,
1287939,
},
["The Hand of Antu'sul"] = {
258942,
258943,
},
["Kill Credit: Entranced Soldiers rescued"] = {
258944,
},
["Ripsaw"] = {
258946,
},
["First 3 Shrines Complete - Seshuli RP (DNT)"] = {
258947,
},
["Entranced"] = {
258951,
267825,
471086,
1214598,
1253318,
},
["Mask Interact 1"] = {
258952,
258961,
},
["Mask Interact 2"] = {
258953,
258962,
},
["Darkwater Talwar"] = {
258954,
},
["Mask Interact 3"] = {
258955,
258963,
},
["Summon Brother Pike"] = {
258958,
269633,
272446,
},
["Abandon Ping"] = {
258959,
},
["Cosmetic State Effects"] = {
258964,
},
["(TEST) Legion Blacksmithing"] = {
258965,
},
["(TEST) Legion Blacksmith"] = {
258966,
},
["Glutton's Cleaver"] = {
258969,
},
["Azerite Catalyst"] = {
258971,
258973,
258983,
259022,
259023,
259327,
259533,
259787,
270028,
270037,
270042,
270065,
270067,
},
["Stinging Viper"] = {
258972,
},
["JKL - Missile Test"] = {
258975,
},
["Diabolic Skiver"] = {
258976,
},
["Cruel Blade"] = {
258978,
},
["Stink Bomb"] = {
258979,
258986,
401214,
432156,
},
["Bloodcursed Felblade"] = {
258981,
},
["Special Duty Assignment"] = {
258982,
258997,
259025,
259058,
259067,
259077,
259078,
259079,
259080,
259081,
},
["Razor Gauntlets"] = {
258984,
},
["Gatorbite Axe"] = {
258989,
},
["Claw of Celebras"] = {
259003,
},
["Princess Theradras' Scepter"] = {
259004,
},
["Blade of Eternal Darkness"] = {
259005,
},
["Venomstrike"] = {
259006,
},
["Coldrage Dagger"] = {
259007,
},
["Satyr's Lash"] = {
259008,
},
["Strike of the Hydra"] = {
259009,
},
["Broken Gate Approach Boss Whisper"] = {
259021,
},
["Ping Pike"] = {
259024,
},
["Cancel Avatar of Aggramar"] = {
259033,
},
["Cosmetic - Osprey in Mouth"] = {
259034,
},
["Pass Water Bucket"] = {
259036,
},
["Summon Corpse"] = {
259040,
347053,
356282,
},
["Place Jangalar's Voodoo Totem"] = {
259041,
},
["Teach Taxi Node: K3, Storm Peaks"] = {
259042,
},
["Ember Volley"] = {
259043,
},
["Forlorn Toll"] = {
259044,
259575,
270149,
270297,
270298,
270299,
277747,
278062,
279222,
279223,
},
["Gates Reached"] = {
259045,
},
["Carry Crate (Troll Male)"] = {
259046,
259050,
},
["Has Soul"] = {
259048,
277758,
277762,
284212,
325662,
340489,
},
["Chuck Crate"] = {
259049,
},
["Sharpen Weapon (Troll Male)"] = {
259051,
},
["Water Dissolve Out"] = {
259053,
1253646,
1291651,
},
["Water Impact"] = {
259054,
278761,
451052,
},
["Grabbing"] = {
259055,
272612,
278103,
278104,
338755,
338757,
361898,
387990,
1282839,
},
["Carry Cannon"] = {
259056,
},
["Taking"] = {
259057,
267328,
329193,
361728,
361814,
361821,
361827,
420810,
},
["Removing"] = {
259059,
306360,
417934,
432925,
434634,
453348,
464275,
1253508,
},
["Bonus Roll 3.0"] = {
259072,
},
["Summon Battalion Laborer"] = {
259073,
},
["Grab Cannon"] = {
259076,
},
["Igniting..."] = {
259082,
275677,
},
["Lumberjack"] = {
259083,
259340,
1233533,
1233534,
1233636,
1266232,
},
["Warfront NPC"] = {
259089,
265395,
265398,
265399,
265400,
266161,
277207,
277209,
277210,
277211,
277214,
279514,
},
["Zuldazar Finale"] = {
259090,
},
["Zuldazar Finale - Final Stage"] = {
259091,
},
["Kill Credit: Evidence collected"] = {
259093,
},
["Teleport to Lordaeron"] = {
259094,
},
["Set Random Health, 30-50%"] = {
259095,
},
["COSMETIC - Bonfire (DNT)"] = {
259096,
280981,
},
["Tricky Dodge"] = {
259099,
259102,
},
["Bringing Hexy Back"] = {
259103,
259107,
259108,
259109,
259112,
259113,
259114,
259115,
},
["Tiki Mask Death"] = {
259116,
},
["Conversation: Rikal Reacts"] = {
259117,
},
["Portal to Thunder Totem"] = {
259122,
},
["Fatally Corrupted"] = {
259123,
},
["Harassing"] = {
259126,
},
["Tiki Flame"] = {
259127,
259130,
},
["Heavyweight [DNT]"] = {
259134,
},
["Crystal Destruction"] = {
259135,
},
["Place Cannon"] = {
259137,
},
["DEBUG - Get Cursor Loc"] = {
259142,
},
["Growth Reversal"] = {
259143,
},
["Shrinking..."] = {
259144,
},
["Call of the Abyss"] = {
259148,
264595,
264940,
446079,
446080,
446081,
464931,
},
["Holding a Drink"] = {
259149,
},
["Unlocking..."] = {
259152,
370789,
370881,
},
["Boost 2.0 [DemonHunter|Havoc] - Set CD for Eye Beam for practice"] = {
259153,
},
["Enraging..."] = {
259154,
},
["Summon Lieutenant Bauer"] = {
259155,
},
["Summon Specialist Wembley"] = {
259156,
},
["Bauer is Near"] = {
259157,
},
["Wembley is Near"] = {
259158,
},
["Summon Allies"] = {
259159,
},
["Gore Rush"] = {
259160,
},
["Speed of Gonk"] = {
259161,
},
["Killing Bullet"] = {
259162,
},
["Explosive Landing"] = {
259163,
},
["Ready to Row"] = {
259164,
},
["Mystery-ified"] = {
259167,
259229,
281670,
},
["Credit - Witch Stuff  Destroyed"] = {
259169,
},
["Credit - Carved Stone Clue One"] = {
259170,
},
["Credit - Carved Stone Clue Two"] = {
259171,
},
["Credit - Carved Stone Clue Three"] = {
259172,
},
["Zeth'jir Harpoon"] = {
259173,
259276,
259305,
259312,
259314,
259316,
},
["Construction Table"] = {
259175,
},
["Warlord Zul-ka Slain"] = {
259177,
},
["Atal'Dazar"] = {
259178,
},
["Recruiting"] = {
259179,
275953,
276694,
351895,
351905,
},
["Boost 2.0 [DemonHunter|Havoc] - Advanced Combat B - Watcher"] = {
259181,
},
["Kill Credit: Urn"] = {
259183,
259211,
},
["Kill Credit: Potion"] = {
259184,
},
["Kill Credit: Gong"] = {
259185,
},
["Kill Credit: Urn 2"] = {
259192,
},
["Tidal Kris Looted"] = {
259193,
},
["Absorbing Fire Mojo"] = {
259194,
},
["Abyssal Beacon Looted"] = {
259196,
},
["Wavecaller's Mantle Looted"] = {
259197,
},
["Kill Credit: Kraken slain"] = {
259198,
},
["All Souls Recovered"] = {
259199,
},
["Credit - Carved Stone Clue Four"] = {
259200,
},
["Starcursed Voidstrider"] = {
259202,
1272855,
},
["Wavecaller's Mantle"] = {
259203,
259475,
},
["All Moors Destroyed"] = {
259204,
},
["Spirit of Gold"] = {
259205,
},
["Lady Stormsong Killed"] = {
259206,
},
["Soul Recovered"] = {
259207,
331146,
},
["Moor Destroyed"] = {
259208,
},
["Summon Spirit of Gold"] = {
259209,
},
["Constellar Combat Checker"] = {
259210,
},
["Admiralty Stallion"] = {
259213,
},
["Despawn Summons and Update Phase"] = {
259215,
262123,
},
["Vol'Jamba Phasing"] = {
259221,
},
["Ride Har'leena"] = {
259223,
},
["Set Health 10% (DNT)"] = {
259227,
1261556,
},
["Wavebreaker"] = {
259232,
277216,
426762,
},
["Voodoo Barrier"] = {
259233,
},
["Jin'Tiki's Fetish"] = {
259234,
},
["Stone Rune Prison"] = {
259236,
},
["Titan Keeper Malfunction (DNT)"] = {
259237,
},
["Dummy Poof"] = {
259240,
},
["8.0 Carry Barrel New Anim (Upper Body Anim Kit)"] = {
259244,
},
["_JKL - WoS Visual Test"] = {
259245,
},
["Void Rift Incoming Visual"] = {
259248,
},
["Credit - Recruit Inducted"] = {
259251,
},
["Ding!"] = {
259253,
},
["Credit - Captain Cleardawn"] = {
259256,
},
["Credit - Ensign Mace"] = {
259257,
},
["Credit - Ensign Sterntide"] = {
259258,
},
["Credit - Lieutenant Yorrick"] = {
259259,
},
["Credit - Falconter Notley"] = {
259260,
},
["Frosty Swipe"] = {
259264,
},
["Blood Absorb (DNT)"] = {
259265,
},
["Blood Infuse (DNT)"] = {
259266,
},
["It's Lit!"] = {
259267,
259287,
259289,
},
["Summon Pterrordax"] = {
259268,
},
["Clear Taxi Aura"] = {
259269,
},
["Flanking Strike"] = {
259272,
259278,
259516,
269751,
269752,
269754,
462037,
462038,
462039,
462041,
1249903,
},
["Leave Area RP"] = {
259274,
},
["PRINT ALL INCOMING SPELL DAMAGE"] = {
259280,
},
["Player Objective Advert"] = {
259286,
},
["General Trigger 7"] = {
259288,
270111,
270112,
},
["Delayed Eject"] = {
259292,
},
["Loathsome Bite"] = {
259296,
},
["Credit - Notes Taken"] = {
259297,
},
["Headcrush"] = {
259298,
},
["Handful of Quills"] = {
259300,
},
["Wide Swing"] = {
259302,
295492,
295493,
316855,
344935,
},
["Alleria Rift Beam"] = {
259307,
},
["Arcane Rift Beam"] = {
259308,
},
["Reverse Cast Ride Vigil Hill Cannon"] = {
259310,
},
["Ride Vigil Hill Cannon"] = {
259311,
},
["Gluttonous Rage"] = {
259313,
},
["Fire Rift Beam"] = {
259317,
},
["Abyssal Might"] = {
259318,
},
["Harpoon Attacks"] = {
259319,
},
["Icy Fist"] = {
259323,
},
["Azerite Cluster"] = {
259326,
},
["Gory Whirl"] = {
259328,
},
["Freezing Torrent"] = {
259329,
259352,
},
["Sand Zone"] = {
259330,
413329,
413332,
},
["Camoflauge"] = {
259332,
},
["Design: Sanguine Feather Quill of Lana'thel"] = {
259346,
},
["Samuel Noticed"] = {
259347,
},
["Orders to Samuel"] = {
259348,
},
["Send Pike Home"] = {
259351,
},
["Cancel Brother Pike"] = {
259354,
},
["Credit - Ritual Circle"] = {
259356,
},
["Proudmoore Battle Standard"] = {
259357,
259360,
},
["Sanguine Feather Quill of Lana'thel - Inventory Buff"] = {
259358,
},
["Awaken Stones"] = {
259359,
},
["Ping Raptor Baby - Discover Chief's Corpse"] = {
259371,
},
["Kill Credit - Rescue Tika"] = {
259372,
},
["Teleport: Telogrus Rift"] = {
259377,
},
["Throw Fish Head"] = {
259378,
},
["Commander's Strike"] = {
259380,
},
["Check if part 2 quests have been accepted (DNT)"] = {
259381,
},
["Shell Slash"] = {
259382,
303215,
},
["Vanquished Clutches of Yogg-Saron"] = {
259384,
282121,
},
["Tidal Wakening"] = {
259386,
259576,
},
["Mongoose Fury"] = {
259388,
282223,
1252708,
},
["Chakrams"] = {
259391,
259396,
259398,
260420,
267605,
267617,
267666,
},
["Don't See Second Titan Keeper (DNT)"] = {
259392,
},
["Cancel Don't See Second Titan Keeper (DNT)"] = {
259393,
},
["Check if part 2 quests have been completed (DNT)"] = {
259394,
},
["Shu-Zen, the Divine Sentinel"] = {
259395,
},
["Credit - Cellar Explored"] = {
259401,
},
["Spatial Rift - HIDER"] = {
259407,
},
["Galley Banquet"] = {
259409,
259418,
259419,
259420,
},
["Bountiful Captain's Feast"] = {
259410,
259421,
259422,
259423,
},
["Kul Tiramisu"] = {
259411,
259412,
259413,
},
["Honey-Glazed Haunches"] = {
259414,
259415,
259416,
},
["Ravenberry Tarts"] = {
259424,
259425,
259426,
},
["Swamp Fish 'n Chips"] = {
259427,
259428,
259429,
},
["Grilled Catfish"] = {
259430,
259431,
259432,
},
["Seasoned Loins"] = {
259433,
259434,
259435,
},
["Loa Loaf"] = {
259436,
259437,
259438,
},
["Sailor's Pie"] = {
259439,
259440,
259441,
},
["Mon'Dazi"] = {
259442,
259443,
259444,
},
["Spiced Snapper"] = {
259445,
259446,
259447,
},
["Titan Blaster"] = {
259461,
259677,
},
["T-Rex Explode"] = {
259463,
},
["T-Rex Explode - BONE MISSILE (DNT)"] = {
259464,
},
["T-Rex Explode - Spawn Bones (DNT)"] = {
259466,
},
["Gonk's Gift"] = {
259473,
},
["Searing Reagent"] = {
259474,
280497,
},
["Tidal Kris"] = {
259476,
265333,
265336,
265749,
},
["Abyssal Beacon"] = {
259477,
264859,
264864,
264868,
265601,
},
["Pa'ku's Gift"] = {
259480,
},
["Allied Captain"] = {
259481,
},
["Disguised Essence"] = {
259488,
},
["Greased Chops"] = {
259494,
259498,
},
["Wildfire Bomb"] = {
259495,
259496,
263182,
265157,
265163,
269747,
282214,
282216,
282217,
282218,
390382,
1253171,
},
["Essence Release"] = {
259497,
},
["Present Regalia"] = {
259502,
259515,
274958,
278549,
},
["SAFETY INSPECTION"] = {
259506,
},
["Titan Conversation (DNT)"] = {
259508,
},
["Make Chum"] = {
259509,
},
["Guardian of the Spring"] = {
259510,
275263,
},
["Songstone"] = {
259513,
260814,
},
["Display Songstone"] = {
259514,
259518,
},
["Bolster Portal"] = {
259517,
},
["Vile Claws"] = {
259519,
472327,
},
["The Warpack"] = {
259522,
259567,
259755,
263514,
263518,
},
["Sealing"] = {
259527,
473270,
1247800,
},
["Event - Cleardawn Leaves"] = {
259530,
},
["Spirit of the Loa"] = {
259535,
},
["Teleport In Arrival"] = {
259544,
},
["Offering..."] = {
259546,
},
["Summon Gral"] = {
259548,
},
["Harold's Fishing Chair"] = {
259549,
259566,
},
["Mighty Punch"] = {
259551,
},
["Teleport: Ghostlands"] = {
259553,
},
["Bloodbound Ledger - Kill Credit"] = {
259555,
},
["Shadowdelving"] = {
259562,
266115,
283105,
301168,
},
["Teleport to outside of Temple (DNT)"] = {
259563,
},
["Client Scene Start (DNT)"] = {
259564,
262199,
262205,
281409,
335769,
},
["Titan Keeper Shield"] = {
259570,
},
["Blood Troll Army Scene (DNT)"] = {
259571,
},
["Titan Hezrel Ride (STM)"] = {
259577,
},
["Argus Mythic Heal"] = {
259581,
},
["Parabolic Excrement"] = {
259582,
},
["Siege Setup"] = {
259585,
},
["Scorching Wildfire"] = {
259587,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Accepted"] = {
259589,
282727,
},
["Wrath of Azshara"] = {
259590,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Go Get Them!"] = {
259593,
},
["Awake!"] = {
259594,
},
["Trigger Self and Summons"] = {
259596,
},
["Man the Cannons"] = {
259605,
259607,
},
["Bloody Apocalypse"] = {
259610,
},
["Hezrel's Protection"] = {
259611,
},
["Writ of Sacrifice"] = {
259612,
259624,
259628,
},
["Prisoner's Dilemma"] = {
259614,
260263,
266463,
266465,
266472,
267601,
},
["Siege Attack"] = {
259615,
259619,
264290,
264301,
270875,
270876,
274125,
},
["Warn about Bloody Apocalypse (DNT)"] = {
259617,
},
["Gruesome Tear"] = {
259618,
},
["Boundless Rot"] = {
259621,
259727,
259830,
259845,
273055,
273056,
277732,
280567,
},
["Pengling Sledding"] = {
259622,
281133,
},
["Ateena Kill Credit (DNT)"] = {
259629,
},
["Lucky Break"] = {
259630,
},
["Penguin Slide Override"] = {
259631,
},
["Rastakhan's Favor"] = {
259654,
},
["Falloff (Dest)"] = {
259655,
259656,
},
["Featherfeet's Fun Falling"] = {
259658,
},
["Falloff (Target)"] = {
259659,
},
["Falloff (Target) Effect"] = {
259660,
},
["Meteor (Aura)"] = {
259661,
259662,
},
["Summon Guardian - Avatar of Sacrifice"] = {
259663,
},
["Avatar of Sacrifice"] = {
259664,
},
["Blood Contract: Sacrifice"] = {
259665,
259666,
},
["Summon Talanji to ride Hezrel (DNT)"] = {
259667,
},
["Spore Pod Detonation"] = {
259668,
},
["Slowed by Snow"] = {
259669,
},
["Soak (Dest)"] = {
259670,
259671,
259672,
259673,
},
["Soak (Dest) Fail"] = {
259674,
},
["Soak (Dest) Effect"] = {
259675,
},
["Soak (Dest) Missile"] = {
259676,
},
["Kite Beam (Highmountain, Triangle)"] = {
259680,
},
["Kite Beam (Highmountain, Eagle)"] = {
259681,
},
["Empowering..."] = {
259684,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["Carry Crate (Horde) With Kneeling"] = {
259686,
},
["Yeti Chase"] = {
259687,
},
["Honey Crazed"] = {
259688,
},
["Cancel Yeti Chase"] = {
259689,
},
["Gral's Blessing"] = {
259690,
262556,
299760,
299761,
299763,
299765,
299775,
299782,
},
["Toss Fruit"] = {
259698,
356403,
},
["Teleport to Pengling Sledding Start"] = {
259699,
},
["Area Denial"] = {
259700,
259701,
259702,
259704,
418218,
},
["Caravan Brutosaur"] = {
259705,
},
["Dog Ping"] = {
259713,
},
["Decaying Spores"] = {
259714,
273226,
324883,
},
["Hop Off"] = {
259715,
},
["Gral's Shiver"] = {
259722,
},
["Destroy Binding Circle"] = {
259726,
263864,
},
["Haulin'"] = {
259729,
279678,
429733,
429969,
443076,
},
["Festering Harvest"] = {
259732,
259888,
},
["Raise Berserker"] = {
259733,
},
["Jolting Leap"] = {
259734,
259736,
},
["Plugged Ears"] = {
259737,
},
["Zone Aura - Screen Effect - Pen and Ink"] = {
259738,
},
["Stone Claws"] = {
259739,
343159,
},
["Green Marsh Hopper"] = {
259740,
},
["Honeyback Harvester"] = {
259741,
},
["Scroll of Fate's Hand"] = {
259742,
259876,
263714,
},
["Black Slime - Aggro Visual"] = {
259743,
},
["Fortress Gate"] = {
259745,
},
["Uppercut of Fate"] = {
259747,
259770,
},
["Black Ink - Aggro Player"] = {
259748,
},
["Lei Shen's Legacy"] = {
259750,
259753,
},
["Fate's Rock"] = {
259752,
},
["Summon Panicked Quilboar"] = {
259757,
},
["Fate's Scissor"] = {
259759,
},
["Sharpening Stone"] = {
259761,
448794,
},
["Client Scene - Intro - Setup"] = {
259762,
},
["Fate's Paper"] = {
259764,
259818,
},
["Beckon the Hand of Fate"] = {
259769,
},
["Holy Charge"] = {
259772,
259773,
},
["Crackling Bolt"] = {
259774,
},
["Unstable Detonation"] = {
259776,
259780,
},
["Divine Strike"] = {
259777,
259778,
259782,
},
["Fate's Fortune"] = {
259779,
259781,
},
["Soulbeam"] = {
259786,
},
["Rune 01 - Cosmetic"] = {
259790,
},
["[DNT] Data Analysis"] = {
259791,
259813,
260112,
267615,
},
["Refreshment of Fate"] = {
259794,
},
["Scrub Brush"] = {
259795,
},
["Lucky (Remove Aura)"] = {
259796,
},
["Doomed (Remove Aura)"] = {
259797,
},
["Honey Soaked"] = {
259798,
},
["[DNT] Entered Central Platform"] = {
259799,
},
["Rune 02 - Cosmetic"] = {
259803,
},
["Rune 03 - Cosmetic"] = {
259804,
},
["Rune 04 - Cosmetic"] = {
259805,
},
["Vulpera Fireflask"] = {
259806,
259807,
259814,
259949,
259950,
},
["Trigger Hand of Fate to Stop (DNT)"] = {
259808,
},
["Hand of Fate Appear (DNT)"] = {
259809,
},
["Maintain Summon: Humphrey"] = {
259810,
},
["Hand of Fate Vanish (DNT)"] = {
259811,
},
["Conjured Ancient Trample (DNT)"] = {
259815,
},
["Carrying Jug"] = {
259816,
},
["Skykiller Ballista"] = {
259819,
286399,
},
["Gently Sifting"] = {
259820,
260035,
268805,
},
["Holding Jug"] = {
259822,
},
["Slashing Claw"] = {
259825,
},
["Kill Credit - Dirt Pile"] = {
259826,
},
["Ritual Complete - Kill Credit"] = {
259828,
},
["Massive Glaive"] = {
259832,
277373,
},
["Pa'ku Announcement"] = {
259834,
},
["Rezan Conversation"] = {
259835,
},
["Rune Activated"] = {
259838,
},
["Bloody Orb"] = {
259839,
},
["Making Alchemical Fire"] = {
259841,
},
["S.E.L.F.I.E Pose (Blood Elf Male)"] = {
259842,
},
["Teleport Back to Surface"] = {
259843,
},
["Flex Pose (Blood Elf Female)"] = {
259844,
},
["Dissipate (DNT)"] = {
259847,
337933,
},
["Reverberating Clap"] = {
259850,
259858,
265969,
265976,
265978,
265980,
265981,
265982,
265983,
265984,
265985,
317272,
317275,
},
["Chemical Burn"] = {
259852,
259853,
259856,
},
["Fang"] = {
259855,
389112,
},
["Summon Lyco"] = {
259860,
},
["Spore Pod hit by Boss Ability"] = {
259862,
},
["Raw Chicken"] = {
259863,
259866,
259871,
259881,
259882,
},
["Lost Confidence"] = {
259869,
322818,
},
["Trigger Remove Saltpeter"] = {
259877,
},
["Add Saltpeter"] = {
259878,
},
["Making Alchemical Fire Failed"] = {
259879,
},
["Falconhurst Alchemist Minigame Tracking Aura"] = {
259884,
},
["Buzzing Swarm"] = {
259885,
259886,
},
["Remove a Stack of Falconhurst Alchemist Minigame Tracking Aura"] = {
259887,
},
["Head Cosmetic - Idej"] = {
259889,
},
["Installing Core"] = {
259890,
473406,
1216649,
},
["Roasting Fire"] = {
259893,
259894,
259896,
259897,
273270,
},
["Noxious Gas"] = {
259898,
304769,
450128,
450131,
450133,
},
["Summon Sweeper"] = {
259901,
263033,
},
["Trigger Remove Hearthbloom"] = {
259902,
},
["Gravy Spray"] = {
259903,
259912,
},
["Add Hearthbloom"] = {
259905,
},
["Summon Penny Hardwick"] = {
259908,
},
["Escorting Penny Hardwick"] = {
259909,
},
["Trigger Remove Sulfur"] = {
259910,
},
["Add Sulfur"] = {
259914,
},
["Add Volatile Sap"] = {
259915,
},
["Trigger Remove Volatile Sap"] = {
259916,
},
["Cancel Sweeper Aura"] = {
259917,
263031,
},
["Carry Plate (Taco) With Work - Zandalari Female"] = {
259920,
},
["Carry Plate (Pepper) With Work - Zandalari Female"] = {
259922,
},
["Recruit Peons"] = {
259923,
},
["Queue for Battle of Stromgarde"] = {
259925,
275149,
},
["Cancel Escort Penny"] = {
259926,
},
["Ping Gravy Target"] = {
259927,
},
["Mixing"] = {
259929,
279940,
427179,
464885,
464887,
464889,
},
["Delicious Chicken"] = {
259932,
},
["Falconry Orders"] = {
259934,
},
["Cancel Falconry Orders"] = {
259935,
},
["Summon Delicious Chicken"] = {
259936,
},
["Summon Winston"] = {
259937,
},
["Steel Boot"] = {
259939,
},
["Propellant Blast"] = {
259940,
260103,
260154,
260669,
270075,
270099,
1217672,
1217674,
1233590,
},
["Throw Fireflask"] = {
259941,
},
["Krag'wa's Touch"] = {
259947,
},
["Void Summons (DNT)"] = {
259951,
263065,
},
["Bone Missile"] = {
259952,
},
["Completely Sated"] = {
259953,
},
["Carry Bottle (Monkey) With Work - Zandalari Female"] = {
259954,
},
["Carry Bottle (Skull) With Work - Zandalari Female"] = {
259955,
},
["BIG Spore Pod Detonation"] = {
259958,
},
["Aggro Winston"] = {
259961,
},
["Cursed Falcon Area Trigger"] = {
259962,
},
["Attack Winston"] = {
259963,
},
["Eject Falcon"] = {
259967,
},
["Spore Pod Beam"] = {
259968,
},
["Crawgling Validate"] = {
259969,
},
["Urok Fake Devour (DNT)"] = {
259970,
},
["Drum (Goblin Male)"] = {
259972,
},
["Punish"] = {
259973,
275334,
275335,
277208,
309776,
},
["Drum (Zandalari Male)"] = {
259974,
},
["Urok Chewing (DNT)"] = {
259976,
},
["No Cheating!"] = {
259977,
},
["Flaming Torrent"] = {
259978,
259981,
259985,
},
["Gryphon Summonings"] = {
259988,
},
["Dreadtick Burst (DNT)"] = {
259989,
259991,
260003,
267941,
},
["Insightful Strike"] = {
259990,
},
["Static Bolts"] = {
259993,
260015,
},
["Talon Rush"] = {
259994,
},
["Crawgling bond"] = {
259996,
},
["Call of the Sand Queen"] = {
260001,
},
["Book Binding"] = {
260002,
260004,
260358,
},
["Drum (Orc Female)"] = {
260005,
},
["Tempest Shock"] = {
260008,
},
["Befuddle"] = {
260009,
},
["Cosmetic - SitHigh and Drink Breakable (Zandalari Bottle)"] = {
260010,
265886,
},
["SI:7 Intelligence Report"] = {
260012,
},
["Vulnerable to Hungering Souls"] = {
260022,
},
["Trigger Saltpeter Visual"] = {
260027,
},
["Trigger Hearthbloom Visual"] = {
260028,
},
["Trigger Sulfur Visual"] = {
260029,
},
["Trigger Volatile Sap Visual"] = {
260030,
},
["Throw Hearthbloom Visual"] = {
260038,
},
["Don't See New Corpses - (DNT)"] = {
260041,
},
["Cancel Don't See New Corpses - (DNT)"] = {
260042,
},
["Burning Web"] = {
260043,
},
["Rebellious Roar"] = {
260047,
},
["Brush With Death - Begin Scene A"] = {
260049,
},
["Hold Palm Leaf"] = {
260050,
},
["Entropic Cascade"] = {
260051,
260056,
},
["Fel Edge"] = {
260059,
260063,
260092,
},
["Dreadtick Gasser"] = {
260060,
},
["Dreadtick Bomb (DNT)"] = {
260061,
},
["Vicious Mauling"] = {
260067,
260266,
267108,
272237,
},
["Wisdom of the Skies"] = {
260070,
},
["Throw Sulfur Visual"] = {
260071,
},
["Pa'ku's Blessing"] = {
260072,
},
["Throw Saltpeter Visual"] = {
260076,
},
["Throw Volatile Sap Visual"] = {
260077,
},
["Crawgling call"] = {
260078,
},
["Dreadtick Bomb Pull (DNT)"] = {
260080,
260081,
},
["Scalding Bolt"] = {
260089,
304821,
449824,
},
["Crossbow Bolt"] = {
260094,
260095,
260144,
},
["Targeting"] = {
260096,
278390,
288422,
293859,
},
["Cursed Crossbowman Area Trigger"] = {
260097,
},
["Tearing Rampage"] = {
260100,
260101,
},
["Charged Cannonballs"] = {
260104,
260106,
},
["Sur'jan Not Geared (DNT)"] = {
260107,
},
["Sur'jan Left Shoulder (DNT)"] = {
260108,
},
["Sur'jan Both Shoulders (DNT)"] = {
260109,
},
["Sur'jan Fully Geared (DNT)"] = {
260110,
},
["Honey-Stained Notebook"] = {
260114,
},
["Brush With Death - Cancel Scene"] = {
260115,
},
["Brush With Death - Cancel Scene - Targeted"] = {
260116,
},
["Enchanted Pen - Vehicle"] = {
260117,
},
["Brush With Death - Begin Scene C"] = {
260118,
},
["Brush With Death - Slow Speed"] = {
260119,
},
["Drustvar Intro"] = {
260120,
260121,
},
["Death Realm Phase Out"] = {
260122,
265739,
},
["Check if part 3 quests have all been accepted"] = {
260124,
},
["Gluttonous Honey Slime Credit Pulse"] = {
260125,
260126,
},
["Mead Barrel Credit"] = {
260127,
},
["Cave Warning"] = {
260128,
},
["Iridescent Pearl"] = {
260130,
299098,
},
["Hanging Man Aura"] = {
260133,
},
["Shaved"] = {
260134,
},
["Brain Rot"] = {
260145,
},
["Blemished Pearl"] = {
260146,
},
["Siege Over, Move Cleardawn to Mayor"] = {
260150,
},
["Sit and Drink"] = {
260152,
},
["Armed and Ready"] = {
260153,
260167,
276149,
},
["Check if part 2 quests have all been accepted (DNT)"] = {
260155,
},
["Tell Cleardawn to Make clone then move to Loc B"] = {
260156,
},
["Sacred Space"] = {
260157,
},
["Stop Shooting"] = {
260158,
},
["Manic Slice"] = {
260163,
},
["Dapple Gray"] = {
260172,
},
["Smoky Charger"] = {
260173,
},
["Terrified Pack Mule"] = {
260174,
},
["Goldenmane"] = {
260175,
},
["Proudmoore Horse 2"] = {
260176,
},
["Brush With Death - Rune 01 Credit"] = {
260178,
},
["Brush With Death - Rune 02 Credit"] = {
260179,
},
["Brush With Death - Rune 03 Credit"] = {
260180,
},
["Brush With Death - Begin Scene B"] = {
260181,
},
["Brush With Death - Eject Player"] = {
260187,
},
["Jambani Empowerment"] = {
260188,
263558,
},
["Configuration: Drill"] = {
260189,
},
["Configuration: Combat"] = {
260190,
},
["Void Burn"] = {
260191,
260337,
1266404,
1266413,
},
["Brush With Death - Quest Abandon"] = {
260192,
},
["Drill Smash"] = {
260193,
260194,
260202,
261657,
270926,
271456,
},
["Loa Dissolve In (DNT)"] = {
260195,
},
["Void Bite"] = {
260196,
},
["Inevitable Fate"] = {
260197,
},
["Loa Dissolve Out (DNT)"] = {
260198,
},
["Call of the Loa"] = {
260203,
271985,
271987,
274920,
},
["Summon Torga (DNT)"] = {
260204,
},
["Voodoo Gaze"] = {
260205,
},
["Tell player to summon Torga (DNT)"] = {
260206,
},
["Summon Krag'wa  (DNT)"] = {
260207,
},
["Summon Hir'eek  (DNT)"] = {
260208,
},
["Summon Bwonsamdi  (DNT)"] = {
260209,
},
["Tell player to summon Krag'wa  (DNT)"] = {
260210,
},
["Tell player to summon Hir'eek  (DNT)"] = {
260211,
},
["Tell player to summon Bwonsamdi  (DNT)"] = {
260212,
},
["Lingering Void"] = {
260215,
424961,
424966,
1270371,
1287810,
1287812,
},
["Summon Brug"] = {
260219,
},
["Guerrilla Tactics"] = {
260221,
264332,
},
["Advert"] = {
260225,
260406,
262185,
272862,
424625,
425677,
428014,
429431,
429772,
429796,
431526,
434504,
443836,
446273,
447157,
447239,
447252,
448069,
448072,
453196,
453279,
454706,
454965,
455828,
455862,
459195,
459757,
459918,
460094,
462505,
462506,
1217699,
1217843,
1217846,
1217932,
1219120,
1263664,
1263702,
},
["Volatile Mixture"] = {
260230,
},
["Precise Shots"] = {
260240,
260242,
270436,
270437,
1257703,
},
["Hydra's Bite"] = {
260241,
282907,
282908,
},
["Training Dummy - Zandalari Mask 01"] = {
260245,
},
["Bloodseeker"] = {
260248,
260249,
},
["Training Dummy - Night Elf Mask"] = {
260250,
290181,
},
["Training Dummy - Orc Mask"] = {
260251,
},
["Training Dummy - Zandalari Mask 02"] = {
260252,
},
["Training Dummy - Troll Female Mask"] = {
260253,
281565,
},
["Training Dummy - Troll Male Mask"] = {
260254,
290182,
},
["Skulking..."] = {
260255,
260261,
},
["Arcane Cosmetic"] = {
260259,
},
["Wicker Beast Vignette Start"] = {
260260,
260296,
},
["Deranged Swing"] = {
260265,
},
["Void Swipe"] = {
260269,
260270,
260272,
260273,
},
["M.O.J.O. Madness"] = {
260277,
},
["Goldfield's War Cleanup"] = {
260278,
},
["Gatling Gun"] = {
260279,
260280,
266171,
266172,
1214798,
1214809,
1214813,
1225115,
},
["Cosmetic - Sit + Sleep Zzz"] = {
260284,
},
["Tip of the Spear"] = {
260285,
260286,
381653,
381654,
381657,
460852,
471536,
1280140,
},
["Rending Cut"] = {
260291,
},
["Fan of Needles"] = {
260293,
},
["Arctic Bola"] = {
260297,
390231,
390232,
},
["Soul Weave"] = {
260300,
260301,
260302,
},
["Master Marksman"] = {
260309,
269576,
},
["Spell Training Test"] = {
260314,
},
["Alpha Cannon"] = {
260318,
260323,
1214799,
1214819,
1216794,
1216795,
},
["Wicker Beast Vignette Reset"] = {
260319,
},
["Wardruid Loti"] = {
260328,
262083,
},
["Mark of the Warpack"] = {
260329,
262084,
},
["Birds of Prey"] = {
260331,
},
["Ammunition Burnout"] = {
260335,
260336,
260338,
260339,
},
["Kill Credit: Weapon Looted"] = {
260345,
},
["Swiftwind"] = {
260347,
},
["Test Targeting Spell"] = {
260350,
},
["Summon Blood Tick"] = {
260353,
260768,
},
["Nullifying Singularity"] = {
260354,
260359,
260374,
260378,
},
["Mark of the Banshee Queen"] = {
260356,
},
["Missile Impact Effect"] = {
260357,
},
["Book of Binding Lightning Visual"] = {
260361,
},
["Binding Field"] = {
260363,
260370,
},
["Talon Lunge"] = {
260365,
260366,
265528,
},
["Streamline"] = {
260367,
342076,
},
["Summon Blood Tick - Tantrum"] = {
260368,
},
["Force Shield"] = {
260371,
260506,
300011,
},
["Buster Shot"] = {
260372,
273647,
289386,
289391,
465939,
},
["Hold Dynamite"] = {
260377,
},
["War Trike Keys"] = {
260379,
},
["Azerite  Empowerment"] = {
260380,
},
["Quickdraw"] = {
260381,
260382,
473380,
},
["Aggro Outrigger"] = {
260383,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
},
["Jump Off Ferry"] = {
260388,
},
["Summon Larva - Tantrum"] = {
260390,
},
["Summon Larva"] = {
260391,
260411,
},
["Barricade Credit"] = {
260392,
},
["Lethal Shots"] = {
260393,
260395,
269502,
},
["Lumber Credit"] = {
260394,
},
["Cosmetic - Hanging Skull"] = {
260396,
},
["Cosmetic - SitGround and Talk Breakable"] = {
260397,
},
["Cosmetic - Sit and Talk Breakable Effect"] = {
260398,
},
["Cosmetic - WASit01 and Talk Breakable"] = {
260399,
435509,
},
["Silas' Sphere of Transmutation"] = {
260403,
},
["Calling the Shots"] = {
260404,
},
["Speech Over"] = {
260408,
263478,
},
["Vinegared Batch"] = {
260410,
260428,
},
["Goblin Sapper"] = {
260413,
},
["Tell Listeners to Disperse"] = {
260417,
},
["Destroy Larva"] = {
260418,
},
["Kaboom!"] = {
260419,
407701,
407715,
407838,
407839,
419629,
419630,
419631,
419632,
},
["Auto Attack Override"] = {
260422,
305739,
305740,
308613,
354295,
355796,
390757,
390761,
471484,
},
["Chakrams Missile"] = {
260426,
267933,
279797,
},
["Frantic Charge"] = {
260430,
},
["Doppel Strike"] = {
260431,
},
["Hurl the Void"] = {
260432,
260434,
313279,
},
["Cosmetic - SitLow and Drink Breakable (Zandalari Bottle)"] = {
260433,
280988,
},
["Primal Instincts"] = {
260440,
265952,
279806,
279807,
279810,
},
["Summon Larva - Charge"] = {
260441,
},
["Primal Instinct: Ferocity"] = {
260442,
267104,
},
["Primal Instinct: Rapidity"] = {
260443,
267133,
},
["Large Fetish Credit"] = {
260444,
},
["Small Fetish Credit"] = {
260445,
281299,
},
["Summon Blood Tick - Charge"] = {
260446,
},
["Fragments of Uul"] = {
260448,
260449,
260451,
},
["Cosmetic - SitLow and Throw Seeds Breakable (Zandalari Sack)"] = {
260450,
},
["Cosmetic - Sit and Throw Seeds Breakable Effect"] = {
260452,
},
["Serrated Fangs"] = {
260455,
314870,
314871,
},
["Tendrils of Uul"] = {
260459,
260460,
260461,
260467,
},
["Touch of Uul"] = {
260463,
},
["Erupting Darkness"] = {
260464,
260465,
260468,
260479,
260481,
260504,
272021,
273363,
334051,
419685,
1214634,
1214638,
1214645,
1293962,
1293970,
1293972,
},
["Destroying Circle Credit"] = {
260469,
},
["Cosmetic - SpecialUnarmed (With Target)"] = {
260470,
},
["Cosmetic - AttackUnarmed (With Target)"] = {
260471,
340726,
},
["Scroll Shipment"] = {
260473,
},
["Summon Invulnerability Totem"] = {
260482,
},
["Summon Saurid Ward"] = {
260485,
},
["Summon Eternal Flame"] = {
260486,
},
["Summon Whispering Wisps"] = {
260487,
},
["AI Cast - Collecting"] = {
260489,
},
["That's Not Azerite!"] = {
260490,
},
["Tell Questgivers to Move"] = {
260492,
},
["Blood Tick Spawn Visual"] = {
260496,
},
["Analyze Portal"] = {
260497,
303795,
303874,
},
["Breakable WAStandEat 01"] = {
260503,
},
["Brineshot"] = {
260505,
260511,
260513,
},
["Battle of Bloodfire Ravine - Start"] = {
260507,
},
["Kill Credit: Defend the Hatching Egg"] = {
260510,
},
["Summon Concerned Child"] = {
260514,
},
["Maintain Summon: Concerned Child"] = {
260515,
},
["Cancel Summon: Concerned Child"] = {
260517,
},
["Summon Otto"] = {
260518,
},
["Otto Is Near"] = {
260519,
},
["Otto is Anxious"] = {
260523,
},
["Shocking Discharge"] = {
260527,
264012,
264013,
266778,
},
["Lightning Rod Cosmetic"] = {
260528,
},
["Target Lightning Rod"] = {
260529,
},
["Fishy Hands"] = {
260537,
},
["Touch of Gyneth"] = {
260539,
260546,
},
["Lightning Rod Controller"] = {
260540,
266513,
},
["Burning Brush"] = {
260541,
260547,
},
["Shadow Realm"] = {
260542,
441868,
1266188,
},
["Nuu"] = {
260543,
},
["Wand"] = {
260544,
},
["Crown"] = {
260545,
},
["Storm Barrier"] = {
260549,
1314519,
},
["Shadow Stomp"] = {
260550,
419624,
474206,
},
["Soul Thorns"] = {
260551,
267907,
267911,
267912,
},
["Soul Thorns (DEPRECATED)"] = {
260552,
260553,
260554,
},
["Interactible"] = {
260565,
},
["Fire Totem Transform"] = {
260571,
},
["Honey-Stained Notebook Discovered"] = {
260574,
260583,
},
["Summon Voodoo Masks"] = {
260577,
260579,
260580,
260581,
},
["Battle of Bloodfire Ravine - Start Event"] = {
260584,
},
["Pest Control"] = {
260586,
},
["Blood Glob"] = {
260587,
260588,
},
["Hymn of Binding"] = {
260589,
260595,
260596,
},
["Pilot Farmhand"] = {
260590,
},
["Ride Winston Vehicle"] = {
260591,
},
["Honey-Soaked Boot Discovered"] = {
260592,
260594,
},
["Zandalari Effigy Amulet"] = {
260593,
},
["Kill Credit: Speak with Chronicler Kugro"] = {
260597,
},
["Abyssal Wrath"] = {
260598,
},
["Cancel Summon on Creator"] = {
260600,
},
["Scouting Marker"] = {
260601,
290484,
},
["Remove Honey-Stained Notebook"] = {
260603,
},
["Reactive Catalyst"] = {
260607,
260608,
260609,
},
["Mind-numbing Extract"] = {
260616,
260617,
},
["Throw Mud"] = {
260618,
},
["Set Self to Phase"] = {
260620,
270767,
301743,
},
["Cosmetic - Parrot Pirate Hat"] = {
260621,
},
["Bile Spit"] = {
260641,
267997,
320593,
320651,
320673,
320676,
326746,
326747,
326748,
326749,
426574,
426576,
1213376,
},
["Skullsplitter"] = {
260643,
427040,
447261,
447268,
},
["Mayor Phase Exclusion Aura"] = {
260656,
},
["Mayor Phase Exclusion Aura Cancel"] = {
260657,
},
["Soul Solvent"] = {
260672,
260673,
260674,
260675,
},
["Goggles on Gorilla"] = {
260676,
},
["Tell Alchemist to Move"] = {
260680,
},
["Cosmetic Explosion - Casting the First Stone"] = {
260682,
},
["Bone Quake"] = {
260683,
},
["Noxious Mixture"] = {
260684,
315807,
},
["Taint of G'huun"] = {
260685,
},
["Battle Ping"] = {
260689,
260690,
},
["Helping"] = {
260693,
342888,
351499,
410174,
410175,
430626,
449764,
},
["Bramble Bolt"] = {
260697,
260701,
},
["Unstable Runic Mark"] = {
260702,
260703,
},
["Soul-Eater State"] = {
260704,
},
["Wave 0 Stack"] = {
260711,
},
["Spawn Wave 1"] = {
260715,
284791,
},
["Heritage of Highmountain"] = {
260718,
},
["Wave 1 Stack"] = {
260719,
},
["Spawn Wave 2"] = {
260721,
},
["Kaja'mite Empowerment"] = {
260722,
260865,
260868,
260877,
261432,
262045,
287171,
},
["Heritage of the Shal'dorei"] = {
260723,
},
["Heritage of the Ren'dorei"] = {
260724,
},
["Heritage of the Lightforged"] = {
260725,
},
["Uuna Campfire Periodic"] = {
260726,
260727,
260730,
},
["Cosmetic Explosion - Ocular Extracts"] = {
260729,
},
["Cosmetic Explosion - Changing the Scenery"] = {
260731,
},
["Release Squirrel"] = {
260732,
},
["Cosmetic Effects - Elric Whalgrene"] = {
260736,
260739,
},
["Cosmetic Effects - Smoky"] = {
260737,
},
["Azerite Residue"] = {
260738,
273413,
282921,
282980,
282981,
282982,
298499,
},
["Jagged Nettles"] = {
260741,
},
["Mod Scale 130%"] = {
260742,
},
["Mortal Shroud"] = {
260750,
265067,
281706,
},
["Enraged Hive Guardian"] = {
260751,
},
["Attack1H>Parry [DNT]"] = {
260752,
450618,
1216534,
1284955,
},
["Cosmetic - CombatAbility1H01 (Target Parry)"] = {
260754,
},
["Cosmetic - CombatAbility1H01Off (With Target)"] = {
260755,
},
["Cosmetic - CombatAbility1HBig01 (With Target)"] = {
260756,
},
["Shrubbery Bubble - Loot"] = {
260757,
},
["Jinson Rescued"] = {
260759,
260761,
},
["Metamorphosis - Stage 2"] = {
260766,
},
["Metamorphosis - Stage 3"] = {
260767,
},
["Transmute: Shrubs to Bubbles"] = {
260770,
},
["Unerring Shot"] = {
260771,
},
["Dire Ritual"] = {
260773,
},
["Despawn Globe"] = {
260774,
},
["Spirit Mark"] = {
260775,
},
["Hide Bush"] = {
260776,
},
["Hanging Spider"] = {
260777,
260778,
320532,
328118,
372846,
413182,
413184,
},
["Kill Credit: Find Jinson"] = {
260781,
260784,
},
["Swarm of Bees"] = {
260787,
},
["Summon Jinson"] = {
260788,
},
["Campfire Go Out"] = {
260794,
},
["Break Cocoon"] = {
260795,
},
["Soul Eater Actionset"] = {
260796,
261121,
},
["Free Pacifist Gorilla"] = {
260797,
262099,
},
["Starshot"] = {
260799,
282766,
},
["Honorary Queen Bee"] = {
260800,
},
["Iron Deposit - Medium"] = {
260803,
},
["Focusing Iris"] = {
260805,
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Update Phase"] = {
260807,
},
["Falloff (Aura)"] = {
260808,
260810,
},
["Summon Blood Tick - Breath"] = {
260809,
},
["Summon Larva - Breath"] = {
260812,
},
["Honorary Queen Bee No More"] = {
260818,
},
["Defender's Threat"] = {
260824,
},
["Control Panel"] = {
260832,
},
["Totem Dissolve"] = {
260833,
},
["Vigilant Strike"] = {
260834,
289642,
},
["Sweet Boots!"] = {
260841,
},
["[DND] Adventure Calls Flagging"] = {
260842,
},
["Sprinkling"] = {
260843,
},
["Channel Songstone"] = {
260844,
},
["Examine Songstone"] = {
260845,
},
["Hold Songstone"] = {
260846,
},
["Gather Deathshroom"] = {
260849,
},
["Destroy Songstone"] = {
260850,
},
["Sprinkling - Cover Spell"] = {
260851,
},
["Claim the Iris"] = {
260852,
},
["Drop the Iris"] = {
260853,
260854,
},
["Free Tsunga"] = {
260858,
},
["Bat Scene Static (DNT)"] = {
260860,
264222,
},
["Resting"] = {
260861,
421448,
1224911,
1273314,
1285174,
},
["Battle of Bloodfire Ravine - Transition Smoother"] = {
260864,
},
["Teleport: Fate's Veil Island 1"] = {
260866,
260867,
},
["Summon Lost Farmer"] = {
260869,
261841,
},
["Maintain Summon: Lost Farmer"] = {
260870,
261842,
},
["Cancel Summon: Lost Farmer"] = {
260871,
261843,
},
["Summon Miner"] = {
260872,
280496,
},
["Volcanic Rage"] = {
260876,
},
["Spirit Wolf"] = {
260878,
260881,
260882,
},
["Storm Wing"] = {
260880,
260908,
260989,
393592,
393595,
393596,
393598,
},
["Mailemental"] = {
260887,
},
["Void Suppression"] = {
260888,
470126,
},
["Creeping Rot"] = {
260889,
260891,
260894,
261496,
261497,
261498,
275062,
275063,
275068,
275103,
1293839,
},
["Unlimited Power"] = {
260895,
272737,
454391,
454394,
},
["Inspect Void Ground"] = {
260898,
},
["Soul Manipulation"] = {
260900,
260907,
260923,
260926,
},
["Slow Test"] = {
260909,
},
["Hex Grid"] = {
260911,
337355,
},
["Chill Out!"] = {
260918,
260950,
261103,
},
["Steel Tempest"] = {
260924,
},
["Candle Back"] = {
260927,
},
["Cosmetic - Penguin Sled Flurry"] = {
260945,
},
["Uuna Finale"] = {
260947,
261160,
261161,
261188,
},
["Cosmetic - Missle"] = {
260948,
},
["Iron Gaze"] = {
260953,
260954,
},
["Caster Mask"] = {
260975,
},
["Head Lantern"] = {
260980,
},
["Scuttling Charge - Engine room"] = {
260981,
},
["Wracking Fear"] = {
260982,
},
["Stinky Boot"] = {
260988,
},
["Bring the Thunder"] = {
260990,
},
["Ravasaur Riding"] = {
260992,
},
["Cosmetic - Frozen Orb"] = {
260996,
},
["Stinky Goo"] = {
261003,
},
["Nechala"] = {
261005,
261006,
},
["Ravasaur Racing - Jump Override"] = {
261019,
},
["Soul Drinker"] = {
261021,
294332,
294333,
295005,
469638,
},
["Zan'ya Attacks!"] = {
261024,
},
["Brilliantly Glowing Candle"] = {
261025,
261189,
},
["Incarnation of Pain"] = {
261026,
},
["Wondrous Whirl"] = {
261028,
},
["Summon Boot"] = {
261030,
},
["Stinkburst"] = {
261033,
261036,
},
["Annoyed"] = {
261037,
302895,
326761,
338796,
},
["The Storm Cometh"] = {
261040,
},
["Frantic Dig"] = {
261043,
261054,
},
["Distant Gaze"] = {
261055,
},
["Summon Leon"] = {
261058,
261155,
},
["Up"] = {
261065,
1240840,
},
["Down"] = {
261066,
1240841,
},
["Awful Stench"] = {
261082,
261083,
},
["Hurricane Crash"] = {
261088,
261092,
261107,
261167,
261186,
},
["The Torcanata"] = {
261089,
},
["Reach Top Deck - Stage 2"] = {
261094,
},
["Vermin Parade"] = {
261095,
261099,
},
["Summon Vermin"] = {
261096,
261098,
},
["Credit - Chest Looted"] = {
261097,
261229,
267259,
},
["Training Dummy - Ogre Male Mask"] = {
261607,
},
["Teleport To Ambush Scenario (Alliance)"] = {
261105,
},
["Hangman's Noose"] = {
261106,
261108,
261428,
},
["Spare Spears"] = {
261116,
},
["Fantastic Phantasm"] = {
261117,
},
["Scuttling Charge - Main Gun"] = {
261119,
},
["Torcanata"] = {
261133,
279269,
},
["Green"] = {
261139,
291526,
},
["Get on bat"] = {
261145,
},
["Hunting Net"] = {
261148,
261150,
},
["The Hunt Is On"] = {
261149,
},
["Deathwall"] = {
261156,
261158,
274232,
290686,
1299379,
},
["Flame of Torcali"] = {
261157,
},
["Scuttling Charge - Command"] = {
261159,
},
["Berserker Strike"] = {
261163,
},
["Gnomebliteration"] = {
261164,
261740,
},
["Bat Ride End"] = {
261176,
},
["Crackling Frost"] = {
261183,
},
["Throw Dirt"] = {
261193,
275377,
},
["Army of the Frozen Dead"] = {
261194,
261197,
},
["Hearty Grog"] = {
261196,
},
["Summon Demon Creator"] = {
261202,
},
["Shimmering Strikes"] = {
261216,
261218,
},
["Noxious Vomit"] = {
261217,
},
["Exquisite Evisceration"] = {
261219,
},
["Gob Squad, Attack!"] = {
261223,
},
["Gob Squad - Roxie"] = {
261224,
},
["Gob Squad - Bloxie"] = {
261225,
},
["Gob Squad - Loxie"] = {
261226,
},
["Hardy Pick"] = {
261227,
},
["Ghost Tracker"] = {
261228,
1290382,
},
["Grapple Rifle"] = {
261230,
261244,
},
["Grapple Rifle Cosmetic"] = {
261240,
},
["Stellar Refraction"] = {
261247,
261255,
},
["Blue Stellar Refraction"] = {
261248,
},
["Green Stellar Refraction"] = {
261249,
},
["Red Stellar Refraction"] = {
261250,
},
["Yellow Stellar Refraction"] = {
261251,
},
["Round Stellar Refractor"] = {
261252,
},
["Angular Stellar Refractor"] = {
261253,
},
["Jagged Stellar Refractor"] = {
261254,
},
["Azerite Detector"] = {
261256,
},
["Soul Armor"] = {
261264,
271590,
},
["Ironbark Shield"] = {
261265,
},
["Runic Ward"] = {
261266,
},
["Flask of Go-Go Mojo"] = {
261269,
261271,
},
["Searing Lightning"] = {
261278,
},
["Reverse General Trigger 9"] = {
261281,
289891,
291941,
},
["Success"] = {
261290,
265181,
265182,
271696,
383655,
440730,
},
["Torcanata Checkpoint 01"] = {
261300,
},
["Torcanata Checkpoint 02"] = {
261303,
},
["Torcanata Checkpoint 03"] = {
261304,
},
["Torcanata Checkpoint 04"] = {
261305,
},
["Torcanata Checkpoint 05"] = {
261306,
},
["Science Chomp"] = {
261313,
},
["TORCANATA!"] = {
261315,
},
["Uuna Light Beam"] = {
261316,
},
["Fusion Thrust"] = {
261331,
},
["Uuna Trigger"] = {
261332,
261333,
261334,
261335,
261336,
261338,
261339,
261340,
},
["Warboard"] = {
261341,
},
["Exit Fusion Core"] = {
261345,
261738,
261775,
316691,
316694,
316705,
},
["Lost Cat Toy"] = {
261361,
261362,
},
["Purring"] = {
261364,
},
["Manascratch"] = {
261365,
},
["Manakitten"] = {
261366,
261367,
261368,
261369,
},
["Ominous Orb"] = {
261370,
},
["Analysis Pulse"] = {
261378,
},
["The Hivemind"] = {
261395,
261400,
},
["Joined Hivemind"] = {
261396,
292555,
},
["Despawn Shroom"] = {
261404,
},
["Hide Shroom"] = {
261405,
},
["Hug"] = {
261407,
},
["Bag of Transmutation Stones"] = {
261416,
261594,
},
["Update Gorilla Gorge Phase"] = {
261419,
},
["Offering Meal"] = {
261420,
},
["Create Larva"] = {
261422,
},
["Spiritual Rejuvenation Potion"] = {
261423,
307194,
354568,
354706,
},
["Potion of the Hidden Spirit"] = {
261424,
},
["Love Voodoo"] = {
261425,
},
["Bloodfire Ravine Talanji"] = {
261426,
},
["Talanji at Bloodfire"] = {
261427,
},
["Silver Bolt"] = {
261429,
1248605,
1248694,
1248695,
1283542,
1283576,
1283577,
1283578,
1289561,
1289579,
1289613,
1297726,
1327403,
1327458,
},
["Crawg Validation"] = {
261430,
},
["Vicious War Basilisk"] = {
261433,
261434,
},
["Love Voodoo Cover Spell"] = {
261436,
},
["Mecha-Mogul Mk2"] = {
261437,
274621,
},
["Wasting Strike"] = {
261438,
},
["Virulent Pathogen"] = {
261439,
261440,
261441,
},
["Silver Inlay"] = {
261442,
},
["Silvered Strike"] = {
261443,
},
["Cosmetic - SitGround and Drink Breakable (Tankard)"] = {
261444,
},
["Wracking Bolt"] = {
261445,
268281,
},
["Vitality Transfer"] = {
261446,
267953,
},
["Putrid Vitality"] = {
261447,
},
["Cosmetic Spark"] = {
261457,
261458,
},
["Cosmetic Resonance"] = {
261459,
261460,
261489,
},
["Cosmetic Transformation"] = {
261461,
},
["Create Area Trigger - Transformation Credit"] = {
261462,
261566,
},
["Recipe: Silas' Sphere of Transmutation"] = {
261463,
},
["First Kaja'mite Steam Vent"] = {
261469,
},
["Witchrend"] = {
261479,
262094,
},
["Silver Shrapnel"] = {
261482,
261483,
263231,
},
["Falconhurst Storytime Aura"] = {
261484,
},
["Summon Talanji - Harbor Tour"] = {
261485,
},
["Talanji is Near"] = {
261486,
},
["Ride Mine Cart"] = {
261487,
},
["General Trigger 6 to Self"] = {
261490,
},
["Blessing of Devotion"] = {
261492,
},
["Ask for Help"] = {
261499,
},
["Q: 50138 Ping Talanji - 3"] = {
261500,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Q: 50138 Ping Talanji - 2"] = {
261503,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
},
["Q: 50138 Ping Talanji - 1"] = {
261505,
},
["Big Shot"] = {
261507,
261787,
},
["Clutch"] = {
261509,
261512,
281472,
335962,
345955,
},
["Blood Troll Rope Beam"] = {
261513,
},
["Rock-It! Turret"] = {
261516,
},
["Cage Drop"] = {
261520,
},
["Rock-It! Strike"] = {
261526,
},
["Heal Bot"] = {
261531,
},
["Gently Scraping"] = {
261533,
261534,
},
["Throw Barrel (Zandalari)"] = {
261535,
},
["Trigger Mead Barrel"] = {
261537,
},
["Carry Barrel (Zandalari)"] = {
261538,
},
["Talanji Exposition"] = {
261541,
261549,
265711,
},
["Minty-Fresh Breath"] = {
261542,
},
["Create Empty Vial"] = {
261543,
},
["Destroy Empty Vial"] = {
261544,
},
["Collect Slime"] = {
261545,
335123,
},
["Collect Slime Activation"] = {
261546,
},
["Mental Silence"] = {
261547,
},
["Terror Wail"] = {
261552,
261560,
261718,
},
["Bubblin'"] = {
261553,
},
["Collecting Foam"] = {
261554,
261555,
},
["Grav-O-Bomb 3000"] = {
261556,
261561,
261562,
261623,
261788,
},
["Cosmetic - SitHigh and Talk Breakable"] = {
261557,
},
["Summon Hulk Wave"] = {
261559,
},
["Ping Villager"] = {
261569,
263649,
},
["Clear Tracking Quests"] = {
261573,
261643,
271851,
273248,
273885,
273886,
273888,
273938,
273939,
273940,
326081,
},
["Coalesced Essence"] = {
261575,
261597,
261600,
278224,
278225,
},
["Carrying Water Bucket"] = {
261577,
417326,
},
["toy on golem"] = {
261590,
},
["Cosmetic Despawn"] = {
261596,
},
["Simple 200 Threat"] = {
261599,
262207,
},
["Stampwhistle"] = {
261602,
},
["Outhouse Fire"] = {
261603,
},
["Consuming Spirits"] = {
261605,
261630,
261632,
},
["Cage Break"] = {
261606,
},
["Exploding Shell"] = {
261608,
261609,
261611,
},
["You're Doing Great!"] = {
261613,
357646,
},
["Post-Haste"] = {
261616,
390599,
1230335,
},
["Stampwhistle Check"] = {
261617,
},
["Cosmetic - Reading Pandaren Book (Zandalari)"] = {
261619,
},
["Honey Buzzed"] = {
261620,
},
["Hologram-ify (Purple, 90% Alpha, No Fade In)"] = {
261627,
},
["Twilight's Grasp"] = {
261629,
},
["Cutting Beam"] = {
261631,
261789,
291626,
291914,
295904,
295912,
295914,
296331,
1226680,
},
["Seeker Shot"] = {
261634,
261640,
261649,
},
["Stoneshield Potion"] = {
261635,
},
["Feed Pterrordax"] = {
261639,
261647,
},
["Arachnobomb 2.0"] = {
261648,
261790,
},
["Warboard - Alliance"] = {
261654,
},
["Warboard - Horde"] = {
261655,
},
["Amative Philter"] = {
261656,
},
["Viscous Resin"] = {
261658,
261660,
261662,
},
["Sethrak Ritual"] = {
261661,
},
["Create Stolen Azerite"] = {
261663,
},
["Wood"] = {
261665,
269789,
282590,
},
["Void Suppression 2"] = {
261666,
},
["Skyscorcher Smashed"] = {
261668,
},
["Dark Swell"] = {
261669,
261670,
261672,
261674,
261675,
},
["Artillery Burst"] = {
261676,
261690,
},
["Earthshatter"] = {
261677,
263114,
270411,
270414,
319292,
443499,
443500,
456254,
456256,
468626,
},
["Stygian Maelstrom"] = {
261679,
261680,
261681,
},
["Throw Smoke Grenade"] = {
261695,
},
["Airship Cannon Blast Cosmetic Effect"] = {
261696,
},
["Cascading Lightning Pulse"] = {
261697,
261793,
},
["Validated Completion Event"] = {
261698,
},
["Prickly Fruit"] = {
261699,
},
["Cosmetic Stun"] = {
261700,
},
["Choking Vortex"] = {
261701,
261770,
261771,
},
["Mail Sorting Credit Small"] = {
261702,
},
["Mail Sorting Credit Large"] = {
261703,
},
["Meat Cart"] = {
261705,
},
["Zandalari Spear Throw"] = {
261709,
},
["Head Slam"] = {
261711,
264587,
264596,
},
["Blight Canister"] = {
261723,
261724,
},
["Bee Enlargement Field"] = {
261727,
261733,
261800,
},
["Setting Signal Flare"] = {
261729,
261736,
},
["Shovel Slice"] = {
261730,
},
["Buzz SAW"] = {
261731,
},
["Blinding Sand"] = {
261732,
263914,
269970,
271457,
271777,
273704,
275192,
300474,
389364,
432150,
},
["Scouring Sand"] = {
261735,
272655,
274207,
278711,
387217,
1299241,
1310302,
},
["Xplodium Charge"] = {
261739,
261741,
261743,
},
["Shifting Tide"] = {
261742,
},
["Tempest Conduit"] = {
261746,
261747,
},
["Cala Strategize Kill Credit"] = {
261749,
},
["Jangalar Strategize Kill Credit"] = {
261750,
},
["Deth Lazor"] = {
261752,
},
["Poor Defenseless Person"] = {
261754,
261757,
},
["Silithid Mini-Tank"] = {
261755,
},
["Sitting + Fishing"] = {
261761,
266042,
281526,
1282907,
},
["Track Warboards"] = {
261764,
},
["Inner Strength"] = {
261767,
261769,
272347,
},
["Veil of the Loa"] = {
261768,
},
["Kill Credit - Essence of Storms - POI Boss"] = {
261781,
},
["Serpentstalker Guise"] = {
261782,
},
["[PH] Temporary Boss Emote"] = {
261784,
407193,
1237119,
1237183,
},
["Motivate Prospector"] = {
261785,
},
["Toxic Fang"] = {
261798,
},
["Summon Lesser Air Elemental"] = {
261799,
},
["Cosmetic - Water Splash on Landing Interrupt (Large)"] = {
261802,
},
["Hir'eek - Switch to Seat 3"] = {
261803,
},
["Hir'eek's Throw"] = {
261805,
},
["Evacuate!"] = {
261807,
261808,
283805,
283970,
308046,
},
["The Falconer's Pact"] = {
261809,
},
["Extracting Strike"] = {
261811,
},
["Call Leonard"] = {
261812,
},
["Summon Major Air Elemental"] = {
261813,
},
["Summon Greater Air Elemental"] = {
261814,
},
["Summon Lesser Sand Elemental"] = {
261815,
},
["Summon Major Sand Elemental"] = {
261816,
},
["Summon Greater Sand Elemental"] = {
261817,
},
["Eye of Aman'thul Credit"] = {
261818,
},
["I'm Wearing an Amulet proc"] = {
261819,
},
["I'm Wearing an Amulet Aura"] = {
261820,
},
["Saber Slice"] = {
261827,
277399,
},
["Strong Guard"] = {
261828,
},
["Green Orb State"] = {
261831,
},
["Falcon's Grace"] = {
261834,
},
["Give Whistle"] = {
261837,
},
["Winston Injured"] = {
261839,
},
["Charged Strike"] = {
261840,
359203,
365572,
},
["Scouting Complete"] = {
261844,
},
["Queen Bee Dead"] = {
261847,
},
["Barricades Destroyed"] = {
261849,
},
["Mail Sorting Credit Mythic"] = {
261855,
},
["Windcalling"] = {
261858,
},
["Song of Fate"] = {
261859,
},
["Carving Blow"] = {
261861,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Outside City"] = {
261862,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Inside City"] = {
261863,
},
["Fungal Breath"] = {
261864,
415253,
},
["Raging Rush"] = {
261867,
},
["Give Small Donation"] = {
261869,
},
["Give Medium Donation"] = {
261870,
},
["Give Large Donation"] = {
261871,
},
["Throw Trap"] = {
261874,
261878,
276006,
287210,
377852,
},
["AI Cast - Small Donation"] = {
261875,
},
["AI Cast - Medium Donation"] = {
261876,
},
["AI Cast - Large Donation"] = {
261877,
},
["Steel Jaw Trap"] = {
261882,
},
["Cage Open Credit"] = {
261885,
},
["Gently Squeezing"] = {
261890,
261891,
},
["Abrasion"] = {
261894,
},
["Encased in Honey"] = {
261895,
},
["Faking Injury"] = {
261896,
},
["Shatter Honey"] = {
261898,
},
["Voodoo Aggression Formula"] = {
261899,
},
["Key Obtained Credit"] = {
261903,
},
["Reinforce Carapace"] = {
261904,
},
["Cosmetic - Crawg Sleep"] = {
261905,
},
["Bestial Claws"] = {
261907,
261924,
},
["Create Honey Slime Vial"] = {
261908,
},
["Cutting Slash"] = {
261910,
},
["Azeroth Scaling Aura"] = {
261912,
},
["Sharp Reflexes"] = {
261917,
},
["Cosmetic - Stage Fire"] = {
261918,
},
["Cosmetic - Stage Spotlight"] = {
261923,
},
["Enraging with voodoo..."] = {
261926,
},
["Summon Huiteco"] = {
261930,
261937,
},
["Clear Huiteco"] = {
261931,
},
["Cancel Huiteco Aura"] = {
261933,
},
["Trial of Style Dance Floor"] = {
261935,
},
["Trial of Style Spotlight"] = {
261938,
},
["Trial of Style Flames"] = {
261939,
},
["Jump Charge Point"] = {
261940,
272747,
},
["Rotten Meat"] = {
261942,
261945,
384953,
384961,
384974,
},
["Cosmetic - SitGround - Lower Body Anim Kit - Breakable"] = {
261943,
},
["Credit - Ballaster Rescued"] = {
261946,
},
["Fist of the White Tiger"] = {
261947,
261977,
261978,
},
["Silithid Charge"] = {
261949,
261950,
261958,
261959,
},
["Crawg Poison"] = {
261951,
},
["Scoop up Spitzy"] = {
261952,
},
["Brutal Whirlwind"] = {
261962,
},
["Cosmetic - In Love Heart State (No Sound)"] = {
261964,
},
["Cosmetic - ArtBowLoop - Full Body No Head Anim Kit - Breakable"] = {
261965,
},
["Cosmetic - SitMed and Laugh Breakable"] = {
261969,
},
["Cosmetic - Sit and Laugh Breakable Effect"] = {
261970,
},
["Give Gear"] = {
261972,
},
["Wild Swipes"] = {
261973,
},
["Jagged Mandible"] = {
261976,
264209,
264210,
},
["Spitzy"] = {
261981,
1224434,
},
["Ferocity of the Pack"] = {
261983,
},
["Blacksmith Working"] = {
261985,
},
["Ping Elsie"] = {
261987,
},
["The Beauty of Marketing Fail Conversation"] = {
261990,
},
["Player Advert"] = {
261992,
},
["Silithus Airships Quest Invisibility 27"] = {
261999,
},
["Cunning of the Pack"] = {
262001,
},
["Chum in the Water"] = {
262003,
},
["Cancel Soothe"] = {
262005,
},
["Full of Harpoons"] = {
262008,
},
["Summon Hostile Citizen"] = {
262010,
},
["Boots Obtained Credit"] = {
262012,
},
["Gauntlet Obtained Credit"] = {
262013,
},
["Sword Obtained Credit"] = {
262015,
},
["Grease Gun"] = {
262019,
267980,
280455,
463777,
463780,
},
["Curiass Obtained Credit"] = {
262020,
},
["Hold Witchrend"] = {
262021,
},
["Dread Gladiator's Proto-Drake"] = {
262022,
},
["Sinister Gladiator's Proto-Drake"] = {
262023,
},
["Notorious Gladiator's Proto-Drake"] = {
262024,
},
["Pale Gladiator's Proto-Drake"] = {
262025,
},
["Green Gladiator's Proto-Drake"] = {
262026,
},
["Corrupted Gladiator's Proto-Drake"] = {
262027,
},
["Gold Gladiator's Proto-Drake"] = {
262028,
},
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Kaja'mite Withdrawl"] = {
262036,
},
["Credit - Gun Looted"] = {
262037,
},
["Despawn Taelia Clone"] = {
262039,
},
["8.0 Carry Hay"] = {
262042,
},
["Tectonic Readjustment"] = {
262047,
},
["Kick Catfish"] = {
262049,
},
["Event Delay"] = {
262050,
262051,
262052,
262053,
},
["Hand Cannon"] = {
262058,
271440,
277290,
398632,
},
["Freshwater Hermit Tracking Aura"] = {
262059,
},
["Caught a Fish"] = {
262060,
},
["Nightborne"] = {
262061,
},
["Highmountain Tauren"] = {
262063,
},
["Lightforged Draenei"] = {
262064,
},
["Charged Shield"] = {
262066,
263628,
1227275,
},
["Locomotion via Ballistic Trajectory"] = {
262069,
262070,
},
["Nosebleed"] = {
262076,
},
["Placing Head"] = {
262077,
},
["Totem Link"] = {
262081,
},
["Corporeal Reconstruction"] = {
262082,
},
["Uncharted Territory"] = {
262086,
262087,
262088,
262141,
284674,
292374,
292375,
},
["Leave POW-R Amp Platform"] = {
262091,
},
["Inhale Vapors"] = {
262092,
},
["Butcher Meat"] = {
262093,
262095,
},
["Essence of Storms"] = {
262103,
287111,
},
["Take Heart"] = {
262104,
},
["Ping Allies"] = {
262106,
},
["Death Realm Banish"] = {
262109,
262148,
},
["Mastery: Deep Wounds"] = {
262111,
},
["Calling the Storm"] = {
262113,
262116,
262184,
},
["Bee Seeing You Quest Complete"] = {
262118,
},
["Rich Illusion Dust"] = {
262119,
},
["Light Illusion Dust"] = {
262120,
},
["Tied Together"] = {
262121,
},
["Cosmetic - Love Brutosaur"] = {
262124,
},
["Murloc Prod"] = {
262126,
},
["Ember Burst"] = {
262127,
},
["Crawg Growl"] = {
262129,
},
["Crawg Reposition 1"] = {
262130,
},
["Death Rattle"] = {
262131,
1299053,
1299080,
},
["Amaka Eaten"] = {
262132,
},
["Crawg Leap Boss"] = {
262133,
262134,
262135,
262137,
},
["Break Crawgs Free"] = {
262136,
},
["Ravenous Claws"] = {
262142,
262143,
1306333,
1306335,
1306338,
1306341,
1306342,
},
["Dreadnaught"] = {
262150,
315961,
315962,
},
["Exit Conversation"] = {
262160,
},
["See Other"] = {
262163,
},
["Summon Bloodswarmer"] = {
262167,
},
["Spectral Wolfbite"] = {
262168,
277059,
},
["Blood Terror"] = {
262171,
},
["No Mana Regen"] = {
262173,
1226737,
},
["Servitor Break"] = {
262175,
},
["Into the Storm"] = {
262177,
},
["Tophat"] = {
262182,
262273,
},
["Jani Cache 01 - Wrap Up 01"] = {
262193,
262961,
266145,
},
["Scroll of Healing"] = {
262194,
},
["Boots of Speed"] = {
262195,
},
["Tenacity of the Pack"] = {
262197,
},
["Hammers - Forgemaster Zak'aal"] = {
262201,
},
["Amorous Very Large"] = {
262204,
},
["Interact Toggle"] = {
262209,
},
["Wrath of Rezan"] = {
262210,
},
["Blood Summons"] = {
262212,
262214,
262215,
},
["Crushing Tendrils"] = {
262216,
},
["Remove"] = {
262217,
262218,
276923,
449262,
1237887,
},
["Blood Command"] = {
262219,
},
["Talanji Phase Toggle"] = {
262223,
262224,
},
["Mindsteal Curse"] = {
262229,
},
["Under Assault"] = {
262230,
274901,
282669,
288752,
},
["War Machine"] = {
262231,
262232,
},
["Blinded by the Light"] = {
262250,
1230926,
},
["Thrashing Terror"] = {
262255,
262256,
},
["Cooked Meat"] = {
262257,
},
["Transfiguration Serum"] = {
262259,
263066,
466901,
},
["Honey Elemenetal"] = {
262261,
},
["Volatile Blood"] = {
262263,
273652,
274413,
1225044,
1225046,
1226528,
},
["Cosmetic - Cowering with Seagull on Head"] = {
262264,
262267,
},
["Caustic Compound"] = {
262266,
262268,
262270,
1214735,
1214736,
1214737,
},
["Alleria Creates Rift"] = {
262272,
},
["Terrible Thrash"] = {
262274,
262277,
},
["What I Think of You"] = {
262275,
},
["Tidal Vitality"] = {
262276,
},
["Hexed"] = {
262278,
264840,
272229,
},
["Stromgarde Mortar"] = {
262279,
262884,
275761,
},
["Concussion Charge"] = {
262282,
262284,
262287,
281621,
463785,
463786,
463790,
463796,
},
["Shockwave Stomp"] = {
262288,
},
["Rotting Regurgitation"] = {
262291,
262292,
},
["Chimaera Energy Controller"] = {
262293,
},
["Credit: First Statue"] = {
262294,
},
["Credit: Second Statue"] = {
262295,
},
["Credit: Third Statue"] = {
262296,
},
["Pack Crawg"] = {
262297,
},
["Cosmetic - Alpha State 75% (Allow While Dead)"] = {
262298,
},
["Credit: First Statue Totem"] = {
262299,
},
["Credit: Second Statue Totem"] = {
262300,
},
["Credit: Third Statue Totem"] = {
262301,
},
["Cosmetic - Explode, then Burn (Small)"] = {
262302,
},
["Credit - Flask of Viscous Mojo"] = {
262306,
},
["Teleport to Seeker's Outpost"] = {
262312,
},
["Malodorous Miasma"] = {
262313,
274408,
274409,
},
["Putrid Paroxysm"] = {
262314,
274417,
},
["Filthy Blades"] = {
262316,
262326,
277223,
277224,
},
["Push Skyraptor Feather"] = {
262320,
},
["Push Deer Hide"] = {
262321,
},
["Ritual  Fetish Credit One"] = {
262322,
},
["Ritual  Fetish Credit Two"] = {
262323,
},
["Part-Time Storm Caller"] = {
262324,
},
["Ritual  Fetish Credit Three"] = {
262325,
},
["Talanji Credit"] = {
262328,
},
["The Storm Fades"] = {
262329,
},
["Stormstruck"] = {
262330,
},
["Baine's Helm"] = {
262331,
},
["Trespass"] = {
262334,
},
["Bloodstalk"] = {
262336,
262343,
},
["Final Question - Hammering Out Information"] = {
262344,
},
["Static Pulse"] = {
262347,
300494,
434604,
434611,
434612,
},
["Mine Blast"] = {
262348,
275096,
279826,
463740,
470687,
},
["Corrupting Totem"] = {
262351,
},
["Skydive Blackout Area Trigger Marker"] = {
262358,
},
["No Falling Damage"] = {
262359,
284310,
},
["Enticing Essence"] = {
262364,
},
["Search for Ripe Pods"] = {
262368,
},
["Consume Corruption"] = {
262370,
},
["Mine Detection - Fixating"] = {
262372,
275097,
},
["Summon Pillar Fragments"] = {
262373,
},
["Pillar Fragment Missile"] = {
262374,
},
["Ride Demolisher"] = {
262376,
265117,
},
["Fetid Frenzy"] = {
262378,
},
["Mine Detection - Emerge"] = {
262380,
463696,
},
["Despawn Fragments"] = {
262381,
},
["Deploy Crawler Mine"] = {
262382,
262383,
262384,
},
["Azerite Knockback"] = {
262385,
},
["Grotesque Feast"] = {
262390,
262393,
262411,
},
["Shadow Channelling V2"] = {
262394,
275020,
286727,
},
["Give Ashton Potion Credit"] = {
262403,
},
["Gaze of Disruption"] = {
262407,
262408,
},
["Thumper Thump - Small Add"] = {
262415,
},
["Earthen Thumper"] = {
262420,
},
["Cosmetic - Spellcast (With Target)"] = {
262427,
},
["Cosmetic - MountSpecial (With Target)"] = {
262428,
1299097,
},
["Mead Beam"] = {
262429,
267465,
},
["Jump Jet"] = {
262430,
262435,
262436,
},
["Ensemble: Mindwrack Raiment"] = {
262431,
},
["Ensemble: Tundraspite Armor"] = {
262432,
},
["Ensemble: Crimson Sentinel Garb"] = {
262433,
},
["Ensemble: Goldspine Plate"] = {
262434,
},
["JKL - Overwrite test"] = {
262437,
},
["Language Shalassian"] = {
262439,
},
["Hop on Zandalari Boat Service"] = {
262441,
},
["The Postmaster's Office"] = {
262442,
},
["Thumper Thump"] = {
262444,
},
["Carrying Stink Bombs"] = {
262445,
},
["Voodoo Cauldron"] = {
262446,
},
["Voodoo Cauldron Kill Credit"] = {
262447,
},
["Targeting Circle"] = {
262448,
},
["Despawn Rastakhan"] = {
262450,
262598,
},
["Rastakhan Area Trigger"] = {
262451,
262599,
},
["Language Thalassian Alliance"] = {
262454,
},
["Thumper Thump - Despawn Bunny"] = {
262455,
},
["Air Supplies Drop Airplane Sound"] = {
262457,
},
["Dead"] = {
262458,
265629,
405307,
408284,
415697,
440307,
456679,
},
["Big Hunter Mon Wrap Up"] = {
262459,
262460,
},
["Rastakhan Vis Aura"] = {
262461,
},
["Cancel Rastakhan Vis Aura"] = {
262462,
},
["FLAME THROWER!"] = {
262463,
262471,
},
["Blast-O-Matic Frag Bomb"] = {
262464,
262469,
262470,
},
["Bug Zapper"] = {
262465,
269305,
},
["Roughrider Portable Bunker"] = {
262467,
262578,
262585,
},
["Summon Small Worm"] = {
262468,
},
["Worm Spawn"] = {
262474,
262475,
},
["Calling... Dreadpearl"] = {
262476,
278239,
},
["Calling... The Mugambala"] = {
262477,
278394,
},
["Bunny Dust Cosmetic"] = {
262478,
},
["Validate Dreadpearl"] = {
262479,
},
["Validate Rastari"] = {
262480,
},
["Exit Rastari"] = {
262481,
},
["Exit Dreadpearl"] = {
262482,
},
["Jarkadiax's Gaze"] = {
262492,
262549,
},
["Cosmetic - Stink Bomb 30 sec (RMV)"] = {
262495,
},
["Sur'jan's Sacred Armor"] = {
262496,
},
["Sur'jan's Ritual Dagger"] = {
262498,
262519,
},
["Cacophonous Roar"] = {
262503,
335250,
382954,
},
["Azerite Captured - Alliance Cosmetic FX"] = {
262508,
},
["Azerite Heartseeker"] = {
262510,
262513,
262515,
262516,
281534,
},
["Azerite Captured - Horde Cosmetic FX"] = {
262512,
},
["Experienced Lookout"] = {
262518,
},
["Ping Slum Dweller"] = {
262520,
},
["Automatic Explosive Ejector"] = {
262523,
},
["Eject Explosive"] = {
262524,
296959,
296973,
},
["Summon Slum Dweller"] = {
262527,
},
["[NOT USED] AI Cast - Summon Gonk Vehicle - In Lair of Gonk"] = {
262528,
},
["[NOT USED] Accompany Gonk"] = {
262529,
262842,
},
["Launch Falcon"] = {
262530,
262553,
263339,
263340,
263355,
},
["Hold Falcon"] = {
262531,
262532,
262626,
263337,
263342,
},
["_JKL - Revert Test"] = {
262533,
},
["Blackhole Bomb"] = {
262534,
262535,
262536,
262601,
},
["Summon Falcon"] = {
262550,
313620,
},
["Ankylodon Form"] = {
262551,
},
["Sabertusk Form"] = {
262552,
287362,
},
["Summon Rastakhan"] = {
262555,
274243,
279795,
279796,
279808,
},
["Purge Corruption"] = {
262558,
269373,
269406,
},
["Taunting Stance"] = {
262560,
},
["Gral Departs"] = {
262562,
},
["Bubble Hover"] = {
262566,
},
["Troll Merchant's Hat"] = {
262567,
262583,
},
["Deadliest Cache: Summon Hook"] = {
262570,
262651,
262704,
278520,
},
["Summon Bailey"] = {
262572,
},
["Cancel Rope"] = {
262576,
453125,
},
["Toss Rabbit"] = {
262579,
262584,
262586,
},
["Duel Start!"] = {
262581,
262754,
},
["Spirit Heal Channel - Seething Shore"] = {
262582,
},
["Leave Roughrider Portable Bunker"] = {
262587,
},
["Bite Caravan Brutosaur"] = {
262592,
},
["Hanging Hare"] = {
262595,
},
["Ping Units 03"] = {
262596,
},
["Sundered Armor"] = {
262600,
},
["Holding the Upper Spar"] = {
262602,
},
["Cancel Duel Aura"] = {
262603,
},
["Zephyrium Beam"] = {
262607,
262616,
},
["Extinguishing..."] = {
262609,
},
["Weighted Net"] = {
262610,
276096,
358642,
},
["Oil Bomb"] = {
262611,
262615,
},
["Crusader's Shield"] = {
262617,
},
["Zephyr Blast"] = {
262619,
262621,
},
["Maintain Summon: Mankrik"] = {
262620,
},
["Cancel Summon: Mankrik"] = {
262623,
},
["Elemental Spirits"] = {
262624,
262629,
262717,
},
["Acid Vial"] = {
262625,
284273,
},
["Summon 'Twin'"] = {
262633,
},
["Silithus Epilogue Alliance"] = {
262638,
},
["Silithus Epilogue Horde"] = {
262640,
},
["Dump Off Passenger"] = {
262643,
},
["Initial Duel Set Up"] = {
262645,
},
["Steal Merchant's Hat"] = {
262646,
},
["Bubble Visual"] = {
262650,
},
["Deadliest Cache: Desummon Hook"] = {
262654,
},
["Pterrordax Form"] = {
262657,
265524,
},
["The Great Hat Robbery Wrap Up"] = {
262659,
262660,
},
["Summon Hank"] = {
262662,
262864,
},
["Pushed Back"] = {
262664,
262726,
},
["Bellow"] = {
262668,
274299,
316853,
466716,
},
["Keelhaul"] = {
262673,
262674,
262677,
262678,
278540,
},
["Psychic Torment"] = {
262682,
262685,
262693,
},
["Reckless Blow"] = {
262684,
},
["BomBot 9000"] = {
262688,
262702,
},
["Grand Finale"] = {
262695,
262853,
472293,
472294,
},
["IGC - Suppress Transform Test"] = {
262698,
},
["Hank is Near"] = {
262705,
},
["Barrel is Near"] = {
262706,
},
["Dizzy's Decoy Disengage"] = {
262707,
},
["Deadliest Cache: Summon Line"] = {
262709,
262710,
278521,
},
["[NOT USED] Summon Gonk"] = {
262711,
},
["Go Fishin' Credit"] = {
262712,
},
["Ormhun Captured - Cosmetic Aura"] = {
262715,
},
["Summon Child of Gonk 1"] = {
262716,
},
["Summon Child of Gonk 2"] = {
262718,
},
["Tenebrous Onslaught"] = {
262719,
277468,
277523,
},
["Ping Duelist"] = {
262720,
},
["Anvil Captured - Cosmetic Aura"] = {
262721,
},
["Zephyrium Static Chain"] = {
262722,
262725,
},
["Deadliest Cache: Desummon Line"] = {
262724,
275262,
},
["Remembering"] = {
262729,
262730,
283185,
283803,
},
["Detect Quilboar"] = {
262731,
},
["Kill Credit: Vajera the Huntress"] = {
262734,
},
["Cosmetic - Sleep - Lower Body Anim Kit - Breakable"] = {
262738,
},
["Repair Demolisher"] = {
262740,
262747,
},
["[NOT USED] Summon Blessed Hatchling 1"] = {
262741,
},
["[NOT USED] Summon Blessed Hatchling 2"] = {
262742,
},
["[NOT USED] Summon Blessed Hatchling 3"] = {
262743,
},
["Kill Credit: Place Egg"] = {
262745,
262795,
},
["[NOT USED] Raptors Defend Zajera"] = {
262746,
},
["Plucking"] = {
262751,
},
["Big Wrench"] = {
262753,
262781,
285196,
285197,
},
["Generic - Heart over Head Cast"] = {
262755,
},
["No Experience"] = {
262759,
292242,
},
["Miner's Cap"] = {
262763,
},
["Screeching Pterrordax"] = {
262764,
},
["Cancel Aura - Pterrordax Hatchling"] = {
262765,
262821,
},
["Pick Up"] = {
262767,
262820,
312244,
312290,
312291,
312292,
312293,
312294,
312295,
312296,
312297,
312298,
312299,
312300,
312301,
312302,
312303,
312304,
312305,
312306,
312307,
312308,
338268,
342833,
343139,
346732,
365920,
365938,
365945,
439016,
439017,
1217707,
1217820,
1231621,
1240806,
1241211,
1253756,
1286986,
1290975,
},
["Alert The Denizens"] = {
262768,
},
["Ping Hatchling"] = {
262770,
265947,
},
["Enslave Blood Troll War Slaves"] = {
262776,
},
["Unbalanced!"] = {
262777,
},
["Final Seat Ping"] = {
262778,
},
["Equip Rifle"] = {
262784,
1220876,
},
["[NOT USED] Ping Gonk - Time To Rampage"] = {
262786,
},
["Mountain of Fish Created Credit"] = {
262787,
},
["Diving Helm"] = {
262788,
276114,
},
["Bubble Head"] = {
262790,
},
["Polymorphing"] = {
262793,
},
["Mind Lash"] = {
262794,
1215916,
},
["Ormhun Chosen"] = {
262796,
},
["Gonk Buff + Vehicle Area Trigger"] = {
262797,
},
["Anvil Chosen"] = {
262798,
},
["Leech Globule"] = {
262804,
262811,
262908,
262937,
262940,
268884,
},
["Gonk Knockback"] = {
262805,
},
["Acolyte Mali"] = {
262806,
262807,
},
["Lonely: Return to Nest"] = {
262808,
},
["Summon Hareth"] = {
262812,
},
["Kill Credit: Invading Headhunter"] = {
262813,
},
["Summon Barry"] = {
262814,
},
["Summon Saraleigh"] = {
262815,
},
["Feed Dino"] = {
262816,
266016,
266089,
},
["Summon Fishfood"] = {
262817,
},
["Summon Guardsman"] = {
262825,
269454,
},
["Ping Guardsman"] = {
262826,
262830,
},
["Rain of Fish"] = {
262827,
262828,
},
["Ping Duelist for Finale"] = {
262829,
},
["Mankrik Witnesses Pooka"] = {
262831,
},
["The Great Hat Robbery Abandon"] = {
262832,
},
["Rescue Pa'ku"] = {
262834,
},
["Trigger Mankrik Travel"] = {
262836,
},
["[NOT USED] Ping Gonk - Boss is Dead"] = {
262843,
},
["General Trigger to Rain of Fish"] = {
262844,
},
["Summon Book-nado"] = {
262855,
},
["Order Whirlwind Movement"] = {
262857,
262873,
262874,
267072,
},
["Alliance Wins Point FX"] = {
262858,
311051,
},
["Horde Wins Point FX"] = {
262859,
311040,
},
["Improved Smite"] = {
262861,
},
["Hold Food and Drink"] = {
262862,
},
["Update Phases On Expire"] = {
262867,
},
["Colossus Spawn"] = {
262868,
262870,
},
["Papercut"] = {
262875,
},
["Kill Credit Delay"] = {
262877,
262882,
387268,
},
["Cast the Line"] = {
262883,
275232,
275733,
275735,
275749,
},
["Fiendish Hide"] = {
262885,
},
["Seal the Deal"] = {
262887,
262909,
275235,
},
["Quill Throw"] = {
262890,
},
["Anvil Chosen - Quest Complete"] = {
262891,
},
["Anvil Chosen - Clear Quest"] = {
262893,
},
["Paper Throw"] = {
262894,
},
["Deadliest Cache: Summon Sinker"] = {
262895,
262914,
278522,
},
["Ready to Jump"] = {
262896,
},
["Mph"] = {
262897,
262913,
},
["Deadliest Cache: Desummon Sinker"] = {
262899,
275603,
278774,
281336,
},
["Mph Mph"] = {
262900,
262901,
},
["Ping Bee Farm Guardian on Death"] = {
262915,
},
["Jani Cache 04 - Wrap Up 01"] = {
262922,
},
["No Movement Spell Aura"] = {
262923,
},
["Ping Ancel on Farm Discovery"] = {
262927,
},
["Carry Rocks"] = {
262928,
263662,
267664,
1229416,
},
["Regenerative Scales"] = {
262929,
},
["Jani Cache 05 - Wrap Up 01"] = {
262936,
},
["Toxic Pounce"] = {
262938,
262939,
},
["Toxic Dregs"] = {
262941,
262942,
},
["No Arc Blade Spell Aura"] = {
262943,
},
["Thump"] = {
262944,
},
["Call the Tide"] = {
262945,
262953,
262957,
262959,
},
["Synthesize Legendary"] = {
262946,
},
["Azerite Injection"] = {
262947,
},
["Touch"] = {
262948,
},
["Phase Shift - Shrine of Shadra - Clean Up"] = {
262949,
},
["Yazma Stage"] = {
262950,
},
["Deathrattle of Shadra"] = {
262951,
262952,
},
["Bilewing Kiss"] = {
262960,
},
["Cosmetic - Explosive Timer"] = {
262967,
},
["Cosmetic - Dynamite Fuse"] = {
262969,
},
["Jani Cache 02 - Wrap Up 01"] = {
262975,
266170,
},
["Blood Barrier"] = {
262980,
269185,
269281,
322759,
322766,
322773,
323482,
329840,
329849,
329852,
373724,
},
["Jani Cache 03 - Wrap Up 01"] = {
262982,
266199,
},
["Conjure Lightning"] = {
262983,
309717,
309727,
},
["Summon Antagonistic Encyclopedia"] = {
262985,
},
["Summon Animated Spellbook"] = {
262986,
},
["Cosmetic - Grilling"] = {
262988,
},
["Azerite-Infused Dynamite"] = {
262990,
263796,
},
["Burning Torch"] = {
262991,
262992,
268808,
280141,
},
["Page Whirlwind"] = {
262994,
},
["Animated Spellbook - Totem - Aura"] = {
262996,
},
["Gift from Below"] = {
262997,
303587,
},
["Ping Ancel on Gluttonous Slime"] = {
263001,
},
["Classic Blacksmithing"] = {
263004,
},
["Outland Blacksmithing"] = {
263005,
264436,
264437,
},
["Northrend Blacksmithing"] = {
263006,
264438,
264439,
},
["Cataclysm Blacksmithing"] = {
263007,
264440,
264441,
},
["Pandaria Blacksmithing"] = {
263008,
264442,
264443,
},
["Legion Blacksmithing"] = {
263010,
264446,
264447,
},
["Listen to Ashton Credit"] = {
263011,
},
["Tell Baby Torga to Despawn (DNT)"] = {
263012,
},
["Holding Baby Torga (DNT)"] = {
263013,
289936,
},
["Carrying Coin"] = {
263014,
},
["Training Dummy - Darkspear Troll Mask 01"] = {
263015,
},
["Training Dummy - Darkspear Troll Mask 02"] = {
263016,
},
["Training Dummy - Darkspear Troll Mask 03"] = {
263017,
},
["Prison Ingenuity"] = {
263022,
},
["Animated Spellbook - Whirlwind - Area Trigger"] = {
263023,
},
["Remove Carrying Coin"] = {
263024,
},
["Taking the Loa Road Wrap Up"] = {
263025,
263026,
},
["Doom Gaze"] = {
263027,
312118,
},
["Sarah Buff Test"] = {
263028,
},
["Conversation: First Dirt Pile Removed"] = {
263034,
268806,
},
["Cosmetic - MountSpecial (With AOE Target)"] = {
263035,
},
["Whistlebloom Hive Breaks"] = {
263036,
},
["Feed Bloodlasher"] = {
263042,
},
["Remove Stink Bombs"] = {
263050,
},
["Void Summon (DNT)"] = {
263051,
},
["Void Dissolve Out W/ Special Script to make invis (DNT)"] = {
263054,
},
["Cosmetic - Plant in Mouth"] = {
263057,
},
["Explosive Wrath Totem"] = {
263067,
263083,
},
["Cosmetic Teleport"] = {
263071,
263072,
},
["Void Pull (DNT)"] = {
263075,
},
["Carry Shield"] = {
263076,
},
["Mind Slave"] = {
263077,
277498,
},
["Cosmetic Spirit Channel"] = {
263078,
263079,
263081,
263121,
},
["Lasher Toxin"] = {
263080,
389033,
425528,
},
["Cosmetic Boss Channel"] = {
263082,
},
["Channel Fire Beam"] = {
263084,
},
["Alchemical Experimentation"] = {
263086,
264309,
},
["Titan Manipulator"] = {
263088,
},
["Carrying Boot"] = {
263090,
},
["Bootless"] = {
263097,
},
["Create Scene"] = {
263099,
263101,
344604,
344826,
344940,
345167,
345177,
},
["Blowtorch"] = {
263103,
263105,
466906,
466907,
},
["Steal Nesingwary's Boots"] = {
263104,
},
["Grimoire of the Other Side"] = {
263111,
},
["Carry Scrolls"] = {
263118,
310753,
328845,
},
["Cosmetic - Unarmed Drumming - Breakable"] = {
263119,
},
["Hunter Spear"] = {
263120,
},
["Sandfury Spear Throw"] = {
263122,
},
["Call Tentacle"] = {
263123,
263124,
},
["Surging Darkness"] = {
263127,
265451,
265452,
265454,
265530,
265558,
265559,
265560,
267350,
268916,
271030,
271032,
271035,
274730,
275084,
275925,
297822,
297872,
297875,
297880,
306765,
306766,
306767,
},
["[NOT USED] Summon Rhan'ka"] = {
263130,
},
["Hezrel's mount ride (DNT)"] = {
263133,
267567,
},
["Mastery: Spirit Bond"] = {
263135,
459722,
459726,
},
["Giant Banana (Right Hand)"] = {
263136,
},
["Zulsan's Skull (Head)"] = {
263137,
},
["Hezrel Slam Onto Ground (DNT)"] = {
263147,
},
["Release Fettered Spirit"] = {
263158,
},
["Stonespike Totem"] = {
263173,
263174,
},
["Big Hunter Mon Abandon"] = {
263175,
},
["Stonespike"] = {
263180,
263185,
263189,
},
["Carry Stone"] = {
263184,
263203,
282906,
298319,
409788,
},
["Flanker's Advantage [NYI]"] = {
263186,
},
["Enter Briarback Kraul Credit"] = {
263192,
},
["Entangled"] = {
263196,
265277,
408556,
408777,
412051,
440179,
463278,
1237380,
1247202,
1252101,
1259356,
1303827,
},
["Mining Flurry"] = {
263199,
263211,
},
["Rock Lance"] = {
263202,
271579,
1215934,
1215943,
},
["Spiritual Awakening"] = {
263204,
392051,
392066,
1270375,
},
["Denied Entry"] = {
263205,
},
["Numbing Dart"] = {
263206,
277356,
},
["[NOT USED] Ping Rhan'ka Guardian"] = {
263210,
263273,
},
["Ride Goblin Pummeler (DNT)"] = {
263213,
},
["Order Blast"] = {
263214,
264648,
},
["Tectonic Barrier"] = {
263215,
},
["Cursed Coin Prison"] = {
263219,
},
["Mark of the Blood God"] = {
263224,
},
["Putrid Blood"] = {
263225,
263227,
263334,
269301,
269303,
300965,
},
["Sandstinger Hive Breaks"] = {
263232,
},
["Arcing Blade"] = {
263234,
},
["Floating Scroll"] = {
263241,
},
["Push Keepsake"] = {
263251,
},
["The Stormwind Extraction Scenario Launch"] = {
263252,
342623,
},
["Conduction"] = {
263256,
263371,
263374,
},
["Shale Spit"] = {
263262,
},
["Hunker Down"] = {
263272,
1235022,
},
["Drust King's Shadow kill credit"] = {
263279,
},
["Cosmetic - Cower Breakable"] = {
263280,
},
["Borrowing"] = {
263282,
},
["Blood Might"] = {
263284,
},
["Phoenix Burst"] = {
263285,
264404,
},
["Hold Palm Frond"] = {
263286,
},
["Spirit Released"] = {
263291,
},
["Summon Wicker Beast"] = {
263293,
263294,
263299,
},
["Order Blast (DNT)"] = {
263301,
263306,
264650,
284391,
288100,
289154,
289158,
338000,
},
["Leave A.M.O.D"] = {
263302,
},
["Leave Mech"] = {
263303,
264649,
264744,
},
["Conversation: Desert History"] = {
263305,
},
["Mind-Numbing Chatter"] = {
263307,
},
["Credit - Cage Opened"] = {
263308,
},
["Send Event - Rhan'ka Jump Out of Hiding"] = {
263311,
},
["Ride Eagle"] = {
263312,
273183,
1258004,
},
["Undulating Mass"] = {
263320,
263321,
263326,
271953,
},
["Tell South Forest Questgivers to Move"] = {
263322,
},
["Honey Shattered"] = {
263324,
},
["Conversation: Temple Spotted"] = {
263327,
},
["Free Sam Robinson"] = {
263329,
},
["Tethered"] = {
263330,
333229,
337114,
337727,
347929,
347930,
1312429,
1312464,
1312486,
1312488,
},
["Summon Fettered Deluge"] = {
263331,
},
["Death Realm Phase In"] = {
263332,
263802,
},
["Falconry"] = {
263343,
},
["Dark Void"] = {
263346,
391450,
},
["Alarm Bot Location Ping location"] = {
263348,
},
["Witch Curse"] = {
263352,
},
["Firing..."] = {
263353,
},
["Signal the Cannons"] = {
263356,
},
["Circle of Elements"] = {
263357,
275109,
},
["Heat Visual"] = {
263359,
},
["General Trigger 3 to Current Target"] = {
263363,
},
["General Trigger 6 to Current Target"] = {
263364,
},
["A Peal of Thunder"] = {
263365,
},
["Send Event - Spawn Spirits"] = {
263366,
},
["Ghastly Regurgitation"] = {
263367,
263380,
263384,
},
["Resource"] = {
263369,
1284946,
},
["Taking a Break"] = {
263370,
},
["Power Matrix"] = {
263372,
263418,
263420,
263426,
263433,
274174,
274559,
274566,
},
["Deposit Power Matrix"] = {
263373,
},
["Breakable Standing Scrubbing 01"] = {
263379,
},
["Alarmbot Alarm Pulse"] = {
263381,
266996,
},
["Kill Credit: Padlock"] = {
263382,
},
["Teleport: Stockades"] = {
263386,
269934,
},
["Arc Dash"] = {
263389,
263391,
263424,
263425,
263432,
263751,
274322,
274342,
},
["Water Channel"] = {
263390,
269328,
269330,
269346,
269386,
271314,
277994,
299063,
},
["Kill Credit: Gate"] = {
263392,
},
["Horn Throw"] = {
263398,
},
["Read More"] = {
263400,
},
["Firestick"] = {
263401,
267517,
},
["Credit - Cannon Fired"] = {
263402,
},
["Firestick Impact"] = {
263403,
},
["Standby"] = {
263404,
},
["Gelatinous Cocoon - Deprecated"] = {
263407,
},
["Cosmetic - Hold Mug Kul Tiras Tankard"] = {
263410,
369877,
},
["Tan Stone"] = {
263411,
},
["Throw Power Matrix"] = {
263416,
},
["Locust Swarm Player Counter"] = {
263422,
},
["Lock Jaw"] = {
263423,
},
["Generate Locusts"] = {
263428,
263430,
263431,
},
["Cosmetic - Drink Bamboo Mug"] = {
263434,
},
["Imperfect Physiology"] = {
263436,
273214,
},
["Cosmetic - Eat Sethrak Kebab (Worm)"] = {
263438,
},
["Burning Up"] = {
263439,
},
["Electric Core"] = {
263445,
263448,
},
["Cosmetic - WAHang01 Breakable - With Dead"] = {
263460,
},
["Chain Beam + Shackles"] = {
263464,
},
["Quest Spell"] = {
263465,
},
["Grant Wrex Found Credit"] = {
263466,
},
["Sacrificed Soul"] = {
263469,
},
["Summon Wrex"] = {
263470,
},
["Water Shield (DNT)"] = {
263479,
},
["Summon Creature"] = {
263480,
263486,
},
["Reorigination Blast"] = {
263482,
263503,
263504,
267761,
269439,
273251,
281444,
},
["Summon Critter (Rabbit)"] = {
263488,
},
["Summon Monster (Honey Slime)"] = {
263490,
},
["Mod Scale -60%"] = {
263498,
},
["Activate Conduit"] = {
263499,
},
["Shadowell Visual"] = {
263500,
},
["Collect Intelligence"] = {
263505,
},
["Wavebending"] = {
263509,
},
["6FX Small Fire Purple (Base)"] = {
263515,
},
["Screen Shake + Knockdown"] = {
263516,
},
["Kill Credit + Update Interactions"] = {
263517,
},
["Rocket Impact"] = {
263519,
263520,
263521,
},
["Sewer Pipe Interact"] = {
263522,
263523,
263524,
},
["City of Gold"] = {
263525,
263526,
291619,
},
["Curve Ball (DNT)"] = {
263528,
},
["Curve Ball"] = {
263529,
},
["Bot AI Follow Advert"] = {
263532,
305743,
306160,
307245,
413569,
422131,
422354,
422355,
422356,
422357,
422358,
422359,
422360,
422361,
422362,
423677,
423678,
423679,
424126,
424127,
424129,
424130,
424131,
424133,
424134,
424135,
424533,
424561,
427219,
427220,
427221,
427257,
427562,
429401,
433117,
447082,
454720,
460984,
463694,
1232482,
1241150,
1243920,
1243927,
1244327,
1249713,
1268838,
},
["Darting Charge"] = {
263533,
},
["Bolstering Current"] = {
263534,
263541,
269641,
269642,
},
["Soul Ward"] = {
263535,
310588,
364591,
1250096,
},
["Collect Ink"] = {
263538,
263543,
},
["Water Form"] = {
263545,
},
["Direhorn Training Course Bystanders"] = {
263547,
},
["Collect Ink Grip"] = {
263548,
},
["Summon Blood Mask Pet"] = {
263549,
},
["Mod Scale -75%"] = {
263551,
},
["Jellyfish Despawn"] = {
263559,
},
["Swift Steed"] = {
263560,
},
["Can Be Pulled"] = {
263568,
},
["Unkillable"] = {
263570,
263572,
},
["Carry a Sign"] = {
263582,
},
["Grab Food"] = {
263584,
420252,
420315,
},
["Crushing Stampede"] = {
263588,
270823,
},
["Rotten Food"] = {
263592,
268287,
356482,
359222,
},
["Cursed Swipe"] = {
263596,
},
["Desperate Measures"] = {
263601,
300088,
458718,
},
["Hexcrush"] = {
263604,
},
["Mount Kodo"] = {
263606,
},
["Ambush!"] = {
263608,
322055,
322056,
322058,
322059,
332414,
332416,
332417,
1272296,
},
["Summon War Kodo"] = {
263609,
},
["Anim Override"] = {
263611,
263612,
342429,
360249,
360250,
376629,
},
["King's Prerogative"] = {
263613,
263615,
},
["Conversation: Raal v Loti"] = {
263614,
263625,
},
["Mad Wolf"] = {
263616,
263618,
263620,
},
["Restoring Skycaller Gem"] = {
263619,
267376,
},
["Ashes of Theramore"] = {
263623,
},
["Mask Death"] = {
263624,
},
["Icy Glare"] = {
263626,
},
["Update Phase Shift and Zone Aura"] = {
263631,
344473,
},
["Excavating"] = {
263632,
267499,
267500,
291447,
315350,
403456,
408911,
411817,
413411,
413542,
421122,
421310,
432613,
432620,
457514,
457517,
457518,
457695,
457705,
457709,
457716,
457738,
457739,
457744,
457745,
457746,
457747,
457748,
457749,
457750,
457751,
457752,
457753,
457802,
464613,
464631,
467704,
},
["Avatar of the Desert"] = {
263633,
263851,
},
["Drop Food"] = {
263634,
},
["Clothesline"] = {
263635,
263636,
263637,
},
["General Defensive Passive - Cloth"] = {
263643,
281832,
288257,
290092,
451472,
456228,
},
["General Defensive Passive - Plate"] = {
263644,
281825,
288261,
290476,
290533,
413766,
463152,
1223210,
1226381,
},
["Clear Rotten Food"] = {
263645,
},
["Witch's Curse: Newt"] = {
263652,
},
["Roiling Blood"] = {
263657,
263659,
263667,
263669,
263688,
265385,
277155,
},
["Kill Credit: Gem Collected"] = {
263663,
},
["Witch's Boon: Excellence"] = {
263664,
264815,
},
["Create Totem + Kill Credit"] = {
263666,
},
["Ventilator"] = {
263673,
},
["Sulthis Tablet #1"] = {
263674,
},
["Nutrients"] = {
263675,
},
["Sulthis Tablet #2"] = {
263676,
},
["Sulthis Tablet #3"] = {
263677,
},
["Sulthis Tablet #4"] = {
263678,
},
["Sulthis' Tablet"] = {
263680,
},
["Herbal Remedy"] = {
263681,
},
["Clear Quests"] = {
263683,
284187,
311763,
323458,
},
["Banana Launch Pattern Alpha"] = {
263684,
},
["Choking Poison"] = {
263685,
},
["Wasting Disease"] = {
263690,
},
["Gorilla Science"] = {
263696,
263699,
263702,
},
["Create Whistle + Kill Credit"] = {
263697,
},
["Zandalari Direhorn"] = {
263707,
},
["Witch's Boon: Fortitude"] = {
263708,
264811,
},
["Leave Canals"] = {
263709,
},
["Cancel Scroll of Fate"] = {
263710,
},
["Witch's Curse: Inebriation"] = {
263721,
264812,
},
["Summon Enraged Water Elemental (DNT)"] = {
263730,
},
["Summon Tortollan Monster  (DNT)"] = {
263733,
},
["Poke Tortollan Summoner (DNT)"] = {
263734,
},
["Smoke Plume"] = {
263744,
},
["Cancel Check if all quests are accepted (DNT)"] = {
263747,
263749,
},
["Spawn Missile"] = {
263748,
263755,
311348,
311349,
},
["Talanji's Barrier"] = {
263750,
},
["Spawn Trash"] = {
263753,
},
["Summon Master Ashton"] = {
263760,
},
["Inoculation Dart"] = {
263762,
},
["Summon Apprentice Marten Webb"] = {
263767,
},
["Rotating Ring"] = {
263769,
},
["Ring Head"] = {
263770,
},
["Holding Crate"] = {
263771,
299356,
407149,
},
["Intimidating Presence"] = {
263781,
288641,
288642,
288644,
288653,
288654,
310392,
},
["AI Cast - Sethrak Cannon"] = {
263782,
},
["General Defensive Passive - Mail"] = {
263784,
281829,
284216,
290393,
295529,
456227,
},
["Ominous Roar"] = {
263789,
},
["Ancestral Reach"] = {
263790,
382732,
},
["Lightningburn"] = {
263792,
},
["Honey Bear Vignette Chest Credit"] = {
263793,
},
["Storm's Eye"] = {
263795,
372963,
387620,
1235836,
1235840,
1239315,
},
["Control Demolisher Kill Credit"] = {
263798,
},
["Bloodfeast"] = {
263801,
},
["Create Dart + Kill Credit"] = {
263810,
264406,
},
["Medicinal Poultice"] = {
263811,
},
["Arrowstorm"] = {
263814,
},
["Durability Loss Reduction"] = {
263815,
},
["Noodle No More"] = {
263816,
},
["Vigorous Wings"] = {
263818,
},
["Summon War Trike"] = {
263820,
},
["Incapacitated"] = {
263822,
329508,
465696,
1225131,
1225842,
1301391,
},
["Bloated Explosion"] = {
263824,
},
["AI Cast - Sethrak Banner (DNT)"] = {
263825,
},
["Burn War Banner"] = {
263827,
},
["Dorp - Visual Passive"] = {
263828,
},
["Azerite  Beam Channel"] = {
263830,
},
["Witch's Boon: Rage"] = {
263831,
264814,
},
["Witch's Boon: Extra Pep"] = {
263833,
264813,
},
["Deathspeaker Spawn"] = {
263835,
},
["Furious Bite"] = {
263840,
303183,
},
["Credit - Journal Read"] = {
263842,
263849,
},
["General Defensive Passive - Leather"] = {
263843,
281831,
288254,
288259,
288260,
290270,
456226,
},
["Wicker Servitor Ground Trap"] = {
263844,
},
["AI Cast - Sethrak Supplies (DNT)"] = {
263847,
},
["Toxic Sting"] = {
263858,
},
["Scale Shield"] = {
263865,
},
["Obsidian Skin"] = {
263867,
306005,
306070,
314803,
314907,
315198,
316651,
},
["Bristle"] = {
263869,
},
["Will of the Queen"] = {
263872,
},
["AI Cast - Krolusk Feed"] = {
263875,
},
["Collecting NOT USED"] = {
263876,
},
["Dragon's Guile"] = {
263887,
},
["Frenzied Thrash"] = {
263889,
263893,
},
["Holding Down"] = {
263894,
272896,
272897,
},
["Cleansing Infection"] = {
263895,
},
["Woodchuck"] = {
263897,
},
["Cancel Holding Down (DNT)"] = {
263898,
},
["Jagged Scratch"] = {
263899,
},
["Serpent's Swiftness"] = {
263904,
},
["Marking Cleave"] = {
263905,
},
["Terror of the Kraul"] = {
263906,
},
["Cosmetic - ChannelCastDirected Breakable"] = {
263907,
},
["Azerite-Dusted Blade"] = {
263909,
263919,
},
["Kill Credit - Writings"] = {
263913,
},
["Feather Flurry"] = {
263916,
},
["Blight Visual 1"] = {
263918,
},
["Gruff"] = {
263920,
263921,
},
["Wicker Servitor Standby  Trap"] = {
263923,
},
["Standing By"] = {
263924,
},
["Thick Fur"] = {
263926,
263934,
},
["Cursed Grip"] = {
263928,
},
["Barbed Roots"] = {
263929,
263930,
263931,
263932,
},
["Send Event: Stage Complete"] = {
263935,
263936,
},
["Silverback"] = {
263938,
263939,
},
["Living Waters"] = {
263944,
},
["Summon Webbed Lumberjack"] = {
263955,
},
["Unstable Energies"] = {
263956,
},
["Hadotoxin"] = {
263957,
},
["A Knot of Snakes"] = {
263958,
263964,
1290029,
1290030,
1290031,
},
["Soul Volley"] = {
263959,
335783,
},
["Warding Candles"] = {
263961,
264027,
},
["Resounding Protection"] = {
263962,
269279,
270568,
},
["Healing Zalu'To (DNT)"] = {
263967,
},
["Zalu'To Injured (DNT)"] = {
263969,
},
["Summon O'no"] = {
263973,
},
["Despawn O'no"] = {
263974,
},
["Latent Fire Power (DNT)"] = {
263976,
},
["Azerite Empowered"] = {
263978,
270813,
271993,
275765,
295050,
296706,
298725,
298732,
302866,
},
["Coalescence"] = {
263980,
450529,
452058,
452168,
469101,
1257987,
1277686,
1292919,
1292922,
},
["Venom Wave"] = {
263982,
263983,
263985,
263986,
263988,
1287330,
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
["Elemental Whirl"] = {
263984,
268953,
268954,
268955,
268956,
270667,
},
["Heed My Call"] = {
263987,
271681,
271685,
271686,
443444,
},
["Summoning Her Wrath"] = {
263990,
},
["Theoretical Mathematics"] = {
263991,
},
["Relocate"] = {
263992,
263997,
264298,
264300,
347427,
353219,
354263,
354264,
367351,
417944,
417952,
417954,
418020,
418021,
418022,
427812,
1252702,
},
["Credit - East Gate Opened"] = {
263993,
},
["Credit - South Gate Opened"] = {
263994,
},
["Credit - West Gate Opened"] = {
263995,
},
["Busy"] = {
263998,
273302,
286945,
286975,
},
["Creeping Death"] = {
264000,
},
["Francois"] = {
264001,
},
["Cosmetic - UseStanding (Sethrak Crystal) Breakable"] = {
264005,
},
["Dark Gift"] = {
264006,
},
["Soul Jaunt"] = {
264007,
},
["Zandalar Finale Scenario Launch"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
264097,
},
["Waterfall"] = {
264014,
375250,
375274,
375275,
403529,
456274,
456277,
456280,
458452,
},
["Coursing Torrent"] = {
264015,
264016,
454526,
454528,
454529,
454530,
454531,
},
["Apply Boots"] = {
264018,
},
["Ride Raptor"] = {
264019,
267373,
285742,
285743,
286011,
286012,
286020,
286025,
286138,
286139,
286580,
286588,
286971,
},
["Summon Zul'Ajin (DNT)"] = {
264020,
264021,
264231,
},
["Niuzao's Fortitude"] = {
264022,
264023,
},
["Tidal Pod"] = {
264025,
268280,
},
["Maintain Summon - O'no"] = {
264030,
},
["Medic Bot"] = {
264031,
},
["Crawling Swarm"] = {
264032,
264033,
264039,
279732,
},
["Ride Winston"] = {
264036,
},
["Reverse Cast Ride Winston"] = {
264037,
},
["Uprooted Thorns"] = {
264040,
},
["Shadowy Decoy Disengage"] = {
264045,
},
["Stabilize Magma Elemental"] = {
264046,
},
["Check"] = {
264048,
304378,
326953,
327044,
327861,
355690,
383378,
444765,
444766,
1262934,
1262938,
},
["Infected Thorn"] = {
264050,
},
["Dismiss Magma Elemental"] = {
264051,
},
["AI Cast - Spy on Korthek"] = {
264054,
},
["Mighty Caravan Brutosaur"] = {
264058,
},
["8.0 PH Reputation - Nazmir"] = {
264060,
},
["8.0 PH Reputation - Zuldazar - FIX FACTION"] = {
264061,
},
["8.0 PH Reputation - Vol'dun"] = {
264062,
},
["8.0 PH Reputation - Tiragarde"] = {
264063,
},
["Grant Clue Credit"] = {
264065,
},
["8.0 PH Reputation - Drustvar"] = {
264066,
},
["King Freeze State"] = {
264068,
},
["8.0 PH Reputation - Stormsong"] = {
264069,
},
["Axe Frenzy"] = {
264070,
264074,
264075,
},
["8.0 PH Reputation - Tortollan"] = {
264072,
},
["8.0 PH Reputation - Magni"] = {
264073,
},
["8.0 PH Reputation - War Effort - Horde"] = {
264076,
},
["8.0 PH Reputation - War Effort - Alliance"] = {
264077,
},
["Dreadlash"] = {
264078,
},
["Cosmetic - Thorn State"] = {
264079,
},
["Mysterious Scroll"] = {
264081,
265708,
},
["Horn Slash"] = {
264084,
},
["Raise Hell"] = {
264090,
264275,
},
["Overtuned Corgi Goggles"] = {
264091,
},
["Kill Credit: Korthek Meeting"] = {
264093,
},
["Weapon Specialist"] = {
264096,
},
["Powerful  Headbutt"] = {
264098,
},
["Wave of Fire"] = {
264099,
264282,
395557,
395558,
},
["Speed + Transform"] = {
264100,
},
["Surging Rush"] = {
264101,
264102,
264155,
274260,
274261,
313169,
313170,
318068,
462234,
462235,
462236,
462237,
},
["Fire Empowered Fetish"] = {
264107,
264120,
264142,
},
["Darkened Blade"] = {
264110,
264111,
},
["Flames of the Forefathers"] = {
264113,
},
["Summon Vilefiend"] = {
264119,
474408,
1251778,
1251781,
},
["Electropotence"] = {
264121,
},
["I'm a Cobra"] = {
264124,
},
["Enthrall"] = {
264127,
264204,
},
["Event - First Witch"] = {
264128,
},
["Kill Witch"] = {
264132,
264133,
},
["Event - Second Witch"] = {
264134,
},
["Arc"] = {
264135,
264138,
264151,
264162,
264163,
267792,
},
["Event - Third Witch"] = {
264136,
},
["In Combat With Players"] = {
264139,
},
["Direhorn Defeated"] = {
264143,
264157,
},
["Abyssal Binding"] = {
264147,
264148,
},
["Scroll of Recording"] = {
264149,
},
["_JKL - Scaling Damage Test"] = {
264154,
},
["Decaying Breath"] = {
264159,
1215738,
},
["(TEST) Legion Engineering"] = {
264160,
264161,
},
["Dinomancy: Direhorn"] = {
264164,
},
["Despawn Personal Clones"] = {
264165,
},
["Burnt (DNT)"] = {
264167,
},
["Undead  Transform (DNT)"] = {
264168,
},
["Courtyard Scene"] = {
264169,
264171,
},
["Burned Soul"] = {
264170,
},
["Demonic Core"] = {
264173,
267102,
270171,
270176,
},
["Fatal Witchbolt"] = {
264174,
},
["Summon Jin'Tiki  (DNT)"] = {
264175,
},
["Summon Zalu'To (DNT)"] = {
264176,
264228,
},
["Summon Jin'Tiki (DNT)"] = {
264179,
264229,
},
["Summon Zalu'To  (DNT)"] = {
264180,
},
["Out of Juice"] = {
264181,
},
["Corrosive Waters"] = {
264187,
},
["Blessing of Kimbul"] = {
264189,
},
["(TEST) Pandaria Engineering"] = {
264190,
264191,
},
["Ride Raptor (DNT)"] = {
264193,
},
["Rotting Jaws"] = {
264195,
},
["In The Rhythm"] = {
264198,
272733,
},
["Whirling Rebound"] = {
264199,
},
["Ping Lumberjack"] = {
264203,
},
["Zandalar Finale Ambient Scene"] = {
264207,
},
["Outland Alchemy"] = {
264213,
264214,
},
["Weakening Potion"] = {
264216,
264217,
264218,
},
["Northrend Alchemy"] = {
264220,
264221,
},
["Ride Old K'zlotech"] = {
264223,
264839,
},
["Wild Fire Blast"] = {
264224,
264225,
264226,
},
["Cancel All Summons (DNT)"] = {
264227,
264237,
264242,
267568,
270574,
271803,
283180,
283262,
283342,
283400,
283402,
283897,
284756,
285234,
285748,
286111,
287859,
287864,
287867,
288233,
288252,
288255,
288355,
288628,
288664,
288707,
289173,
289969,
289970,
292635,
294028,
298000,
298005,
300729,
305071,
321993,
321994,
322077,
344257,
345379,
345380,
350842,
376336,
376337,
377403,
1226349,
1230294,
},
["[NOT USED] NYI Sethrin Saps OOC Target"] = {
264230,
},
["Attack mode"] = {
264232,
},
["Cataclysm Alchemy"] = {
264243,
264244,
},
["Pandaria Alchemy"] = {
264245,
264246,
},
["Draenor Alchemy"] = {
264247,
264248,
},
["Legion Alchemy"] = {
264250,
264251,
},
["Kul Tiran Alchemy"] = {
264255,
264256,
},
["Slimy Detonation"] = {
264257,
},
["Potion of Combat Acumen"] = {
264276,
},
["Cosmetic - Combat Attack 2HL 02"] = {
264278,
},
["Cosmetic - Sethrak Cleave 2HL - With Impact"] = {
264279,
},
["Force Player Into Seat 4 (DNT)"] = {
264287,
283230,
},
["Force Player Into Seat 1 (DNT)"] = {
264289,
},
["Conversation: Julwaba Found"] = {
264295,
},
["Cosmetic - Sleep"] = {
264296,
1225513,
},
["Attack Command"] = {
264302,
},
["Boar Taxi"] = {
264303,
},
["Savage Backhand"] = {
264305,
},
["Conversation: Unlikely Allies"] = {
264308,
},
["Placing Distraction"] = {
264310,
},
["Lethal Deduction"] = {
264311,
},
["Horde Assassin"] = {
264314,
},
["Board Vehicle"] = {
264319,
270271,
272961,
286659,
},
["Ping Raimond on Quest Complete"] = {
264322,
},
["Prickly Ice"] = {
264324,
},
["Summon Invisible Bunny (DNT)"] = {
264329,
},
["Turtle Slam"] = {
264333,
},
["Put Out"] = {
264334,
},
["Maimed"] = {
264335,
},
["Cosmetic - Attack1H (Target CombatWound)"] = {
264336,
},
["Cosmetic - Attack2H (Target CombatWound)"] = {
264337,
},
["Cosmetic - SitGround and Use - Breakable"] = {
264338,
281130,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Right Hand)"] = {
264339,
},
["Teleport: Start Loc"] = {
264340,
},
["Ping Prisoner"] = {
264341,
271978,
272022,
},
["Sethrak Carry Sack"] = {
264342,
},
["Kill Credit: Korthek Market"] = {
264347,
},
["Tiger Tail Sweep"] = {
264348,
},
["Equipoise"] = {
264351,
264352,
264353,
286027,
},
["Thrakne Guardian Spawn - Give Staff to Self"] = {
264356,
},
["[NOT USED] Ping Rak'jani Hatchling Guardian"] = {
264357,
},
["Inora Talking Head"] = {
264358,
},
["Moving Barrier"] = {
264359,
},
["Winged Agility"] = {
264360,
},
["Embers"] = {
264364,
407314,
407315,
456311,
1278780,
1291113,
},
["Burning Ember"] = {
264365,
346135,
347798,
374855,
377469,
377473,
377477,
377519,
377531,
456312,
},
["Wisp Credit"] = {
264366,
},
["Clutch Empathy"] = {
264368,
},
["Client Scene Start: Korthek Floating"] = {
264370,
},
["Kill Credit: Korthek Spire"] = {
264373,
},
["Kill Credit: West Spire"] = {
264374,
},
["Fragment Soul"] = {
264378,
},
["Blazing Sconce"] = {
264379,
264389,
},
["Kill Credit: East Spire"] = {
264380,
},
["Consume Fragments"] = {
264384,
264385,
},
["Vulnerable(+200%) to Commander Abilities (Encounter 3; Hidden)"] = {
264386,
},
["Consumed Soul Fragment"] = {
264387,
},
["Hoppy Finish"] = {
264394,
264398,
264399,
264403,
},
["Spectral Talisman"] = {
264396,
},
["Forceful Siphoning"] = {
264397,
},
["Shell Slam"] = {
264400,
363729,
},
["Barrel Aged"] = {
264401,
264465,
308346,
},
["Poison Dart"] = {
264402,
265651,
273119,
327539,
330037,
},
["West Spire Lightning"] = {
264405,
},
["Soldier of the Horde"] = {
264408,
},
["Tracking Explosive"] = {
264411,
264456,
264476,
},
["Alliance Assassin"] = {
264415,
},
["Soldier of the Alliance"] = {
264420,
},
["Cancel Aura: Nullification Barrier"] = {
264423,
},
["East Spire Lightning"] = {
264426,
},
["Qiraji Warrior Fixate Controller"] = {
264428,
264570,
264701,
},
["Attack Spell"] = {
264429,
},
["Monelite Armor"] = {
264430,
264519,
},
["Monelite Weapons"] = {
264431,
264514,
},
["Kul Tiran Blacksmithing"] = {
264448,
264449,
},
["Storm Silver Weapons"] = {
264450,
264513,
},
["Storm Silver Armor"] = {
264451,
264517,
},
["Platinum Armor"] = {
264452,
264516,
},
["Platinum Weapons"] = {
264453,
264515,
},
["Outland Enchanting"] = {
264460,
264461,
},
["Northrend Enchanting"] = {
264462,
264463,
},
["Cataclysm Enchanting"] = {
264464,
264466,
},
["Pandaria Enchanting"] = {
264467,
264468,
},
["Draenor Enchanting"] = {
264469,
264470,
},
["Legion Enchanting"] = {
264471,
264472,
},
["Kul Tiran Enchanting"] = {
264473,
264474,
},
["Grasp from the Depths"] = {
264477,
264522,
264526,
},
["Outland Engineering"] = {
264479,
264480,
},
["Northrend Engineering"] = {
264481,
264482,
},
["Cataclysm Engineering"] = {
264483,
264484,
},
["Pandaria Engineering"] = {
264485,
264486,
},
["Draenor Engineering"] = {
264487,
264488,
},
["Release Malak"] = {
264489,
},
["Legion Engineering"] = {
264490,
264491,
},
["Kul Tiran Engineering"] = {
264492,
264493,
},
["Outland Inscription"] = {
264496,
264497,
},
["Northrend Inscription"] = {
264498,
264499,
},
["Cataclysm Inscription"] = {
264500,
264501,
},
["Pandaria Inscription"] = {
264502,
264503,
},
["Draenor Inscription"] = {
264504,
264505,
},
["Legion Inscription"] = {
264506,
264507,
},
["Kul Tiran Inscription"] = {
264508,
264509,
},
["Irregular Feedback"] = {
264511,
264512,
},
["[NOT USED] Ping Sethrin + Thrakne Guardians"] = {
264518,
},
["Severing Serpent"] = {
264520,
},
["Ping Raimond on Quest Start"] = {
264523,
},
["Disembodied Red Ocular Nightvision Extender"] = {
264524,
},
["Shrapnel Trap"] = {
264525,
264527,
264529,
264531,
},
["Creep Tendrils"] = {
264528,
264530,
264552,
268165,
268166,
268168,
},
["Outland Jewelcrafting"] = {
264534,
264535,
},
["Northrend Jewelcrafting"] = {
264537,
264538,
},
["Cataclysm Jewelcrafting"] = {
264539,
264541,
},
["Pandaria Jewelcrafting"] = {
264542,
264543,
},
["Legion Jewelcrafting"] = {
264546,
264547,
},
["Kul Tiran Jewelcrafting"] = {
264548,
264549,
},
["Shattering Shard"] = {
264550,
264551,
},
["Attack1H>CombatWound [DNT]"] = {
264554,
391582,
1262593,
},
["Sethrak - 1h Combat Ready (DNT)"] = {
264555,
},
["Tearing Strike"] = {
264556,
},
["Feed Baby"] = {
264559,
},
["Choking Brine"] = {
264560,
264703,
264714,
264773,
266920,
268194,
268196,
},
["Town Crier"] = {
264567,
},
["Sethrak Cannon Aura"] = {
264575,
},
["Outland Leatherworking"] = {
264579,
264580,
},
["Northrend Leatherworking"] = {
264581,
264582,
},
["Cataclysm Leatherworking"] = {
264583,
264584,
},
["Pandaria Leatherworking"] = {
264585,
264586,
},
["Legion Leatherworking"] = {
264590,
264591,
},
["Kul Tiran Leatherworking"] = {
264592,
264593,
},
["Flashfire Explosion"] = {
264598,
},
["Tending Bar"] = {
264605,
},
["Invigorating Freehold Brew"] = {
264608,
264715,
265056,
},
["Ride Old K'zlotec"] = {
264610,
},
["Blind Eye"] = {
264611,
264612,
264614,
},
["Ping Event"] = {
264615,
265378,
317720,
},
["Outland Tailoring"] = {
264618,
264619,
},
["Northrend Tailoring"] = {
264620,
264621,
},
["Cataclysm Tailoring"] = {
264622,
264623,
},
["Pandaria Tailoring"] = {
264624,
264625,
},
["Legion Tailoring"] = {
264628,
264629,
},
["Kul Tiran Tailoring"] = {
264630,
264631,
},
["Classic Cooking"] = {
264632,
},
["Outland Cooking"] = {
264634,
264635,
},
["Northrend Cooking"] = {
264636,
264637,
},
["Cataclysm Cooking"] = {
264638,
264639,
},
["Pandaria Cooking"] = {
264640,
264641,
},
["Draenor Cooking"] = {
264642,
264643,
},
["Legion Cooking"] = {
264644,
264645,
},
["Kul Tiran Cooking"] = {
264646,
264647,
},
["Client Scene - Spire Lightning"] = {
264653,
},
["Withering Glob"] = {
264655,
},
["Crushing Tides"] = {
264657,
264658,
1287508,
1287513,
1287520,
1287522,
1287552,
},
["Ships Enters Dungeon"] = {
264659,
},
["Rotten Bandages"] = {
264660,
264661,
},
["Predator's Thirst"] = {
264663,
284301,
1213511,
1215617,
1220714,
},
["Heart of the Woods"] = {
264665,
264666,
},
["Circle of Life"] = {
264668,
387228,
},
["Fetid Mandibles"] = {
264669,
264670,
},
["Don't Fixate Me Aura"] = {
264671,
},
["Ancient Arcana"] = {
264672,
264673,
304048,
},
["Client Scene Start: Korthek Fall"] = {
264674,
},
["Fireseeker"] = {
264675,
264676,
},
["Unleashed Justice"] = {
264677,
264685,
264687,
},
["Ship Enters Dungeon"] = {
264678,
},
["Shadow-Touched"] = {
264679,
264680,
284556,
},
["Hefty Stomp"] = {
264686,
},
["Goring Tusk"] = {
264688,
},
["8.0 Town Crier - Offhand Goblin Wanted Poster"] = {
264692,
},
["Rotten Expulsion"] = {
264693,
264694,
264697,
264698,
264712,
268231,
},
["Timer Bar"] = {
264699,
},
["Adapt"] = {
264702,
274072,
274073,
274075,
274076,
274079,
},
["Toughened Scales"] = {
264705,
},
["Reflective Scales"] = {
264706,
},
["Growth Event"] = {
264708,
},
["Krag'wa"] = {
264709,
274970,
},
["Toxic Claws"] = {
264711,
264713,
},
["Armor Visual - Grunt - Rank 1"] = {
264720,
},
["Consume All"] = {
264730,
264734,
},
["Charged Glaive"] = {
264736,
264745,
},
["Eye Beam Stalker Transform"] = {
264738,
264865,
},
["Wartime Ability"] = {
264739,
},
["Ride AFMOD (DNT)"] = {
264743,
},
["Sanguine Feast"] = {
264747,
264753,
264757,
},
["Channel Lightning From Staff - DO NOT USE"] = {
264748,
},
["A.F.M.O.D Healing Salve"] = {
264754,
},
["Cut Down"] = {
264755,
},
["Event - Inquisitors Charge"] = {
264758,
},
["War-Scroll of Intellect"] = {
264760,
264766,
},
["War-Scroll of Battle Shout"] = {
264761,
264767,
},
["Incendiary Ammunition"] = {
264762,
265092,
265097,
265098,
265099,
},
["Spark Step"] = {
264763,
264765,
267287,
},
["War-Scroll of Fortitude"] = {
264764,
264769,
},
["Genn Arrives"] = {
264770,
264771,
264772,
},
["Ultramarine Ink"] = {
264776,
},
["Crimson Ink"] = {
264777,
},
["Viridescent Ink"] = {
264778,
},
["Blessing of Akunda"] = {
264780,
265774,
265775,
265776,
272329,
},
["Swallow Hole"] = {
264794,
},
["Ping Drone"] = {
264806,
318297,
},
["Leave A.F.M.O.D"] = {
264810,
},
["General Proc Aura"] = {
264817,
281826,
},
["Witch's Boon: All Stat Buff Picker"] = {
264819,
},
["Witch's Boon: Extra Pep Buff Picker"] = {
264821,
},
["Witch's Curse: Damage Buff Picker"] = {
264823,
},
["Ensemble: Sha'tari Defender's Plate"] = {
264826,
},
["Witch's Curse: Sluggish Rage Buff Picker"] = {
264827,
},
["Witch's Curse: Inebriation Buff Picker"] = {
264828,
},
["Armor Visual - Grunt - Rank 2"] = {
264832,
},
["Armor Visual - Grunt - Rank 3"] = {
264833,
},
["Kill Credit: Krag'wa"] = {
264834,
},
["Ensemble: Battlegear of the Frostwolves"] = {
264835,
},
["Binding Talisman"] = {
264836,
264860,
},
["Ensemble: Ceremonial Karabor Finery"] = {
264837,
},
["Combat Player Damage Check"] = {
264841,
},
["Ride Pa'ku"] = {
264845,
},
["West Spire Active"] = {
264861,
},
["East Spire Active"] = {
264862,
},
["Lightning Dissolve In"] = {
264866,
},
["Holding A Foul-Smelling Potion"] = {
264870,
},
["Testing Gunpowder (DNT)"] = {
264872,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Crow's Nest Scope (DND)"] = {
264876,
},
["Crow's Nest Scope"] = {
264877,
264878,
264960,
264961,
264962,
},
["Bone Horrorr Construction"] = {
264879,
},
["Static Death"] = {
264881,
},
["Dummy Aura: Small Fire"] = {
264882,
},
["Lesser Healing Potion (Not For Combat)"] = {
264883,
},
["Dummy Aura: Medium Fire"] = {
264884,
},
["Dummy Aura: Short Vertical Fire"] = {
264885,
},
["Summon Lorash"] = {
264886,
264887,
275297,
},
["Brutal Liquidation"] = {
264893,
264906,
264907,
},
["Magnet Coin Collector"] = {
264894,
},
["Bone Horror"] = {
264895,
},
["Horrifying Visage"] = {
264896,
1255584,
},
["Really Ornery"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Erupting Waters"] = {
264903,
264911,
264912,
264913,
264941,
264943,
265030,
},
["Summon Bone Horror"] = {
264905,
},
["Frozen Assets"] = {
264909,
},
["Drop Piglet"] = {
264910,
},
["Trigger Raimond Conversation"] = {
264914,
264915,
},
["Spiral Lightning"] = {
264917,
},
["Punching"] = {
264918,
},
["Rescued"] = {
264920,
},
["Talanji's Vision Mojo"] = {
264922,
},
["Blood Mojo"] = {
264924,
},
["Summon Moxi Lockspinner"] = {
264925,
264926,
},
["Water Dissolve In"] = {
264929,
},
["Destroy Tentacle"] = {
264930,
},
["Call Servant"] = {
264931,
264936,
},
["Don't Stalk me - Complete"] = {
264935,
267122,
},
["Cosmetic - Dragon Stomp"] = {
264937,
},
["AI Aggro VO Tag"] = {
264939,
},
["Sethrak Bow"] = {
264946,
},
["Gruesome Slash"] = {
264947,
},
["Consume Servant Ping"] = {
264948,
},
["Cosmetic Titan Spark"] = {
264950,
},
["Titan Spark"] = {
264954,
265061,
266470,
267019,
},
["Monelite Scope of Alacrity"] = {
264957,
264959,
264964,
264966,
264967,
},
["Monelite Scope of Alacrity (DND)"] = {
264958,
},
["Order Vehicle to Eject All Passengers"] = {
264963,
},
["Ping Flynn Guardian 3"] = {
264965,
},
["Suppress Pain"] = {
264968,
},
["Old God FX"] = {
264974,
264976,
269587,
269618,
274647,
},
["Flashback Effect"] = {
264975,
265459,
},
["Soldier's Assistance"] = {
264982,
},
["Human Corpse Visual"] = {
264983,
265068,
},
["Loa's Prayer: Barrier"] = {
264994,
283977,
287465,
287466,
287581,
},
["Fiery War Axe"] = {
265000,
},
["Sea Blast"] = {
265001,
},
["Consume Servant"] = {
265002,
},
["Duskwood Staff"] = {
265003,
},
["Well-Fed"] = {
265005,
},
["Signal Gryphons Credit"] = {
265008,
},
["Geyser Cosmetic"] = {
265012,
},
["Blood Harvest"] = {
265015,
265016,
},
["Armor Visual - Axe Thrower - Rank 3"] = {
265017,
},
["Armor Visual - Axe Thrower - Rank 2"] = {
265022,
},
["Archeus"] = {
265025,
},
["Armor Visual - Axe Thrower - Rank 1"] = {
265026,
},
["Phytoblade"] = {
265027,
},
["Armor Visual - Tauren Warrior - Rank 1"] = {
265033,
},
["Runic Darkblade"] = {
265034,
},
["Brewing Potion"] = {
265035,
265063,
},
["Claw of the Shadowmancer"] = {
265036,
},
["Armor Visual - Tauren Warrior - Rank 2"] = {
265038,
},
["Armor Visual - Tauren Warrior - Rank 3"] = {
265039,
},
["Focus Fire Target"] = {
265040,
},
["Blood Sacrifice"] = {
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
["Call Crustacean"] = {
265044,
265048,
265050,
},
["Blistering Orbs"] = {
265045,
265047,
265049,
},
["Seaglide"] = {
265051,
},
["Bot Leader Designation"] = {
265053,
},
["Hold Flowers"] = {
265055,
},
["Bleeding Crescent"] = {
265057,
},
["Brew Potion"] = {
265060,
265064,
},
["Talisman of Servitude"] = {
265062,
},
["Grimclaw"] = {
265066,
},
["Black Menace"] = {
265071,
},
["The Ziggler"] = {
265072,
},
["Silithid Ripper"] = {
265073,
},
["Whispers from Below"] = {
265077,
},
["Shoni's Disarming Tool"] = {
265078,
},
["Gryphon Rider's Stormhammer"] = {
265079,
},
["Linken's Sword of Mastery"] = {
265082,
},
["Confidence-Boosting Freehold Brew"] = {
265085,
265086,
265088,
},
["Incendiary Ammunition (DND)"] = {
265090,
},
["Gift of G'huun"] = {
265091,
265160,
},
["Flames of the Dark Prophet"] = {
265093,
265115,
265120,
265121,
265122,
},
["Frost-Laced Ammunition (DND)"] = {
265094,
},
["Frost-Laced Ammunition"] = {
265095,
265096,
265100,
265101,
265102,
},
["Enchanted Twilight Wand"] = {
265105,
},
["Enchanter's Umbral Wand"] = {
265106,
},
["Enchanter's Sorcerous Scepter"] = {
265110,
265111,
265112,
},
["World PvP Currency"] = {
265114,
},
["Unstable Temporal Time Shifter"] = {
265116,
283914,
283915,
283916,
348479,
},
["RP Trigger"] = {
265118,
},
["Poison-Tipped Blade"] = {
265119,
1239237,
},
["Pillar FX"] = {
265123,
},
["Coin Missile 3"] = {
265125,
474131,
474135,
},
["Lingering Infection"] = {
265127,
281080,
},
["Omega Vector"] = {
265129,
265130,
265140,
265143,
267158,
267160,
267161,
267162,
267163,
267164,
267165,
267166,
267167,
267168,
267261,
276439,
277764,
277767,
},
["Explode!"] = {
265131,
},
["Armed to Explode"] = {
265132,
},
["Moxi Bomb Comment"] = {
265134,
},
["Teleport: Brennadam"] = {
265136,
},
["Earl-E Investigate Mode"] = {
265141,
},
["Cosmetic - Mine Armed"] = {
265142,
},
["Wintry Blast"] = {
265146,
396447,
},
["Constricting Coils"] = {
265150,
},
["Heartless"] = {
265152,
},
["Francesco Test - Aura"] = {
265156,
},
["Doombringer"] = {
265162,
},
["Add Warp In Cosmetic"] = {
265164,
},
["Charging Gore"] = {
265165,
265166,
},
["Caustic Freehold Brew"] = {
265168,
265171,
278467,
},
["Darrowspike"] = {
265174,
},
["Bonechill Hammer"] = {
265176,
},
["Evolving Affliction"] = {
265178,
},
["Summon Demonic Tyrant"] = {
265187,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["[DNT] Send Event - RTC Complete"] = {
265191,
},
["Clear Weapons"] = {
265195,
},
["Summon Blood Orb"] = {
265196,
},
["Normalcy"] = {
265197,
},
["Periodic Shield Beam"] = {
265198,
},
["Use Remedy"] = {
265199,
},
["Dummy Aura: Large Fire"] = {
265200,
},
["Dummy Aura: Smoke Cloud"] = {
265201,
},
["Holy Word: Salvation"] = {
265202,
},
["Kill Credit Rock Wall"] = {
265203,
},
["Moxi's Explosives"] = {
265204,
},
["Immunosuppression"] = {
265206,
},
["Stormwind Burning"] = {
265207,
},
["Gestate"] = {
265208,
265209,
265212,
265215,
266077,
},
["Pa'ku Flight"] = {
265210,
},
["Stage 5 Conversation"] = {
265213,
},
["Stage 7 Conversation"] = {
265214,
},
["Zandalar Finale Scenario - Opening Scene"] = {
265216,
},
["Liquefy"] = {
265217,
277765,
321786,
321813,
321814,
321815,
436799,
436800,
436801,
440883,
440885,
440899,
440900,
450518,
452395,
453608,
453609,
},
["Summon AlarmBot"] = {
265218,
265411,
},
["Pick me Up Potion"] = {
265219,
},
["Drust King's Might"] = {
265220,
},
["Fireblood"] = {
265221,
265226,
273104,
},
["Mass Production"] = {
265222,
},
["Dungeon Delver"] = {
265223,
},
["Forged in Flames"] = {
265224,
},
["Whisper Threat List Points0"] = {
265228,
},
["Shimmering Platinum Warhammer"] = {
265230,
},
["Gutwrencher"] = {
265233,
},
["Hameya's Slayer"] = {
265234,
},
["Ichor Spitter"] = {
265238,
},
["Throw the Bones"] = {
265241,
},
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Stage 1"] = {
265244,
},
["Teleport: Stormsong Valley"] = {
265247,
},
["Teleport - Fallhaven"] = {
265251,
},
["Quel'Serrar"] = {
265255,
},
["Moxi Magnet comment"] = {
265257,
},
["Rescue Grubby Beard"] = {
265262,
},
["AI Cast - Pterrodax Egg"] = {
265263,
},
["Sprinter's Sword"] = {
265266,
},
["Blood Transfusion"] = {
265267,
272463,
1301672,
1301677,
},
["Sewer Slime"] = {
265271,
},
["Demonfire Blast"] = {
265279,
},
["Blood Geyser"] = {
265281,
265370,
265928,
277438,
},
["Infinity Blade"] = {
265285,
},
["Helm Visual"] = {
265286,
265289,
},
["Wind Rider"] = {
265288,
265290,
376246,
},
["Liquefy Cancel Cosmetic"] = {
265291,
281103,
},
["[NOT USED] Summon Kiro Guardian"] = {
265298,
265505,
265526,
},
["[NOT USED] Summon Nisha Guardian"] = {
265302,
265500,
},
["Summon Seedling"] = {
265304,
},
["Summon Bad Plant"] = {
265305,
},
["Singed Vis'kag the Bloodletter"] = {
265310,
},
["Berserker"] = {
265311,
},
["Dread Pirate's Hat"] = {
265313,
},
["Gleaming Quel'Serrar"] = {
265317,
},
["Burnished Quel'Serrar"] = {
265327,
},
["Wrath of Azshara Object"] = {
265329,
},
["Reading Dismissal Orders"] = {
265330,
},
["Tempered Vis'kag the Bloodletter"] = {
265331,
},
["Snout Smack"] = {
265337,
},
["Imp Swarm"] = {
265339,
434474,
434476,
434479,
},
["Tainted Burial"] = {
265342,
},
["Toad Blight"] = {
265352,
265354,
},
["Summon K'thir"] = {
265355,
},
["Cleanse Underrot Taint"] = {
265356,
},
["Roiling Deceit"] = {
265358,
265360,
265361,
265363,
265369,
265402,
265437,
281473,
},
["Blighted Lick"] = {
265364,
},
["Doomed Slash"] = {
265365,
},
["Sandblasting"] = {
265367,
275364,
279464,
279465,
},
["Spirited Defense"] = {
265368,
},
["Released"] = {
265373,
272117,
289188,
302489,
},
["Rake of Kimbul"] = {
265375,
},
["Hooked Snare"] = {
265377,
1266374,
1266378,
1266381,
},
["Over Here!"] = {
265379,
},
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Marching Death Trigger"] = {
265381,
},
["Loa's Prayer: Regeneration"] = {
265382,
265647,
},
["Winds of Winter"] = {
265383,
355724,
355733,
355735,
357348,
359387,
359423,
359424,
359425,
},
["From Death Comes Life"] = {
265384,
},
["Pain Zone"] = {
265386,
},
["Ritual Sacrifice"] = {
265387,
279966,
279968,
279972,
279974,
1259785,
1259786,
1259789,
1259794,
1265767,
1270245,
},
["Sacrificial Stance"] = {
265389,
},
["Throw Scrap"] = {
265390,
461315,
474438,
},
["Meaty Rampage"] = {
265391,
265392,
265393,
},
["Freezing Traps"] = {
265394,
},
["Petrified Willow"] = {
265409,
265413,
292823,
292824,
},
["Blackhand Doomcutter"] = {
265414,
292975,
},
["Blackhand Doomsaw"] = {
265416,
},
["Hunting Naga"] = {
265417,
265564,
268597,
273574,
},
["Bleakblade of Shahram"] = {
265419,
292991,
},
["Dripping Willow"] = {
265420,
265421,
},
["Plans Acquired"] = {
265424,
},
["Shark Attack"] = {
265430,
},
["Add Shield Block Flat"] = {
265432,
},
["Withering Curse"] = {
265433,
265468,
},
["Roiling Deceit Stalker Transform"] = {
265434,
265435,
},
["Kiro Complete"] = {
265436,
},
["Stinky Meat"] = {
265438,
},
["Tincture of Fractional Power"] = {
265440,
},
["Scatter Shot Protection Aura"] = {
265441,
},
["Tincture of the Currents"] = {
265442,
},
["Tincture of Endless Fathoms"] = {
265443,
},
["Tincture of the Vast Horizon"] = {
265444,
},
["Tincture of the Undertow"] = {
265446,
},
["Snake Charming"] = {
265447,
},
["Permanent Feign Death On Spawn"] = {
265448,
},
["Clone Kid"] = {
265453,
},
["Credit - Ring Looted"] = {
265457,
},
["Language Gnomish Binary"] = {
265460,
},
["Language Goblin Binary"] = {
265461,
},
["Language Kalimag"] = {
265462,
},
["Language Moonkin"] = {
265463,
},
["Language Murloc"] = {
265464,
},
["Language Shath'Yar"] = {
265465,
},
["Language Sprite"] = {
265466,
},
["Language Zombie"] = {
265467,
},
["Rak'jan Ride (DNT)"] = {
265471,
265472,
265548,
273976,
273985,
},
["Mod Language Shath'Yar"] = {
265473,
},
["Lightning Enchanted"] = {
265475,
265480,
},
["Big Knock Back"] = {
265481,
},
["Kid Run Away"] = {
265483,
},
["Moxi's Explosion"] = {
265484,
},
["Button Trigger"] = {
265485,
268867,
340508,
362860,
},
["Kid Perimeter"] = {
265486,
280904,
},
["Despawn Kid Ping"] = {
265492,
},
["Ping Trigger Target"] = {
265494,
268863,
},
["Fire Crossbow"] = {
265499,
329020,
376942,
},
["Thornshape"] = {
265501,
},
["[NOT USED] Summon Vorrik Guardian"] = {
265507,
},
["Caustic Rage Vapors"] = {
265508,
},
["Eat Trash"] = {
265509,
},
["Administer Antivenom"] = {
265510,
},
["Credit - Ceremony Observed"] = {
265513,
},
["To Zandalar"] = {
265516,
265517,
},
["Grasp of the Abyss"] = {
265518,
265520,
265521,
},
["Raptor Form"] = {
265522,
271899,
283966,
285889,
},
["Summon Spirit Drain Totem"] = {
265523,
},
["Direhorn Form"] = {
265527,
284018,
},
["Run"] = {
265531,
286061,
286062,
1254165,
1254166,
1254167,
286032,
},
["Blood Maw"] = {
265533,
},
["Rotten Bile"] = {
265537,
265538,
265540,
265542,
},
["Stab1"] = {
265545,
},
["Stab2"] = {
265546,
},
["HitReact1"] = {
265547,
},
["Rak'jan Ride, Clear (DNT)"] = {
265549,
273981,
},
["Ping Summons (DNT)"] = {
265550,
284557,
1226332,
},
["Vorrik's Barrage"] = {
265551,
},
["Electric Rush"] = {
265552,
265553,
265555,
},
["Summon Hatchling Questgiver [NOT USED]"] = {
265565,
},
["Crashing Charge"] = {
265566,
368032,
368034,
368048,
368060,
},
["Dark Omen"] = {
265568,
265625,
},
["HitReact2"] = {
265571,
},
["AttackMelee1"] = {
265572,
},
["AttackCast1"] = {
265573,
},
["Reveal Past"] = {
265576,
},
["Bubble Bolt"] = {
265581,
440501,
440502,
},
["Bubble Barrage"] = {
265582,
440506,
440508,
440509,
445412,
445415,
456780,
456783,
456784,
1243790,
1243792,
1243794,
},
["Grasping Claw"] = {
265583,
},
["Chameleon Skin"] = {
265585,
},
["Placeholder IGC"] = {
265586,
265587,
},
["Abandon WQ"] = {
265588,
265589,
265590,
265592,
},
["Target Painter"] = {
265593,
},
["Scenario Start FTB"] = {
265595,
342622,
},
["Conversation: Temple Arrival"] = {
265599,
},
["Cosmetic: Reclaiming Spear"] = {
265600,
},
["Akunda"] = {
265605,
265623,
272212,
272214,
272215,
},
["Credit - Carved Stone Clue Five"] = {
265606,
},
["Call Young"] = {
265613,
265616,
},
["Icy Charge"] = {
265614,
265615,
},
["Jagged Sweep"] = {
265618,
},
["Drowning Pool"] = {
265621,
265634,
265681,
},
["Water Missiles"] = {
265626,
},
["Summon Vorrik (DNT)"] = {
265628,
},
["Mastiff Disease"] = {
265630,
},
["Victory1"] = {
265631,
},
["Rak'jan Ride, Clear, No teleport  (DNT)"] = {
265632,
},
["Corpse Transform"] = {
265635,
},
["Bone-breaking Thrash"] = {
265636,
265638,
},
["Victory2"] = {
265637,
},
["Dissolve Corpse"] = {
265640,
},
["Summon Cleaner"] = {
265641,
},
["Diseased Crunch"] = {
265642,
},
["Maokka Chest Interac"] = {
265643,
},
["Kill Credit: Ask Pa'ku for Help"] = {
265645,
},
["Will of the Corruptor"] = {
265646,
},
["Code Phrase"] = {
265652,
265756,
},
["Drain Target"] = {
265653,
},
["Negation Gasp"] = {
265654,
265667,
},
["Power of Krag'wa"] = {
265655,
265657,
},
["Summon Spy"] = {
265659,
307330,
},
["Corruptor's Pact"] = {
265662,
},
["Foul Sludge"] = {
265663,
265665,
},
["Cleaner incoming!"] = {
265671,
},
["Orb of Corruption Area Trigger"] = {
265672,
},
["Growth Bar"] = {
265674,
265746,
265762,
265768,
268244,
275583,
275593,
275605,
},
["Varigg - Visual Passive"] = {
265675,
},
["[DNT] WQ: 50786 General Trigger 3"] = {
265676,
},
["Darting Daggers"] = {
265679,
329916,
389245,
},
["Noxious Fog"] = {
265680,
265682,
325836,
326574,
326629,
327100,
},
["Flag Quest and Add Rep"] = {
265692,
265710,
},
["Pokin' Stick"] = {
265699,
},
["Azerite Energy"] = {
265701,
265702,
265703,
267276,
298757,
298758,
298759,
298761,
299677,
299678,
299679,
299680,
300061,
300062,
300063,
300064,
302923,
302924,
302926,
302927,
},
["Blocker Aura"] = {
265714,
280066,
314028,
314986,
330360,
345050,
351822,
352921,
354327,
356509,
362592,
362595,
362596,
362597,
368394,
374966,
375608,
383482,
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
["Tideblood Impact"] = {
265717,
},
["7.3.5 Boost 110 - Artifact Quest Credit Per Spec [DNT]"] = {
265719,
265727,
265996,
282728,
},
["Nether Test"] = {
265728,
},
["Grenade Flurry"] = {
265729,
265730,
265733,
265734,
265744,
},
["Mod Scale 115%"] = {
265731,
},
["Vorrik Mount"] = {
265732,
},
["Corruption Pulse"] = {
265736,
265738,
265740,
429028,
},
["Drain Soul Essence"] = {
265741,
},
["Scrapping"] = {
265742,
291207,
},
["Drain Goliath Essence"] = {
265743,
},
["_JKL - item expansion test"] = {
265745,
},
["[DNT] WQ: 50613 General Trigger 1"] = {
265747,
},
["Devastator Cannon"] = {
265751,
265752,
267172,
279516,
279517,
280324,
280325,
288289,
288327,
},
["Reclaimed Orb"] = {
265755,
},
["Spit Gold"] = {
265773,
290421,
1306736,
1312104,
},
["Goliath Drain Flavor"] = {
265777,
265778,
265779,
},
["Skitter"] = {
265780,
448836,
448838,
},
["Serpentine Gust"] = {
265781,
1296536,
1311987,
1311988,
},
["Azerite Presence"] = {
265782,
288187,
},
["Unlock Makeshift Cage"] = {
265784,
},
["Ping Crestfallen Villager"] = {
265785,
},
["Ping Nisha Guardian"] = {
265786,
},
["Zandalari Alchemy"] = {
265787,
265788,
},
["Awaken Stones creature"] = {
265790,
},
["Blue Sandstorm"] = {
265794,
},
["Captured Villager Channeled Beam"] = {
265797,
},
["Dissolve the Storm"] = {
265801,
},
["Zandalari Blacksmithing"] = {
265803,
265804,
},
["Zandalari Enchanting"] = {
265805,
265806,
},
["Zandalari Engineering"] = {
265807,
265808,
},
["Zandalari Inscription"] = {
265809,
265810,
},
["Zandalari Jewelcrafting"] = {
265811,
265812,
},
["Zandalari Leatherworking"] = {
265813,
265814,
},
["Zandalari Tailoring"] = {
265815,
265816,
},
["Zandalari Cooking"] = {
265817,
265818,
},
["Outland Herbalism"] = {
265822,
},
["Northrend Herbalism"] = {
265824,
},
["Cataclysm Herbalism"] = {
265826,
},
["Pandaria Herbalism"] = {
265828,
},
["Draenor Herbalism"] = {
265830,
},
["Zandalari Herbalism"] = {
265836,
267458,
},
["Outland Mining"] = {
265840,
},
["Northrend Mining"] = {
265842,
},
["Cataclysm Mining"] = {
265844,
},
["Pandaria Mining"] = {
265846,
},
["Draenor Mining"] = {
265848,
},
["Zandalari Mining"] = {
265854,
267482,
},
["Outland Skinning"] = {
265858,
},
["Northrend Skinning"] = {
265860,
},
["Cataclysm Skinning"] = {
265862,
},
["Pandaria Skinning"] = {
265864,
},
["Draenor Skinning"] = {
265866,
},
["Zandalari Skinning"] = {
265872,
267486,
},
["Generic - Spawn Alpha (10%)"] = {
265873,
},
["Empower Captain"] = {
265874,
},
["Spy Transform"] = {
265875,
},
["Mortar Setup"] = {
265884,
},
["Torch Strike"] = {
265889,
},
["Zeth'jir Cannon Aura"] = {
265890,
},
["Gored to Death"] = {
265891,
},
["Korthek Finale Scene (DNT)"] = {
265894,
},
["Blood Stain Credit"] = {
265897,
},
["Instantly Despawn Personal Phase (DNT)"] = {
265899,
},
["Tether"] = {
265901,
265994,
267300,
267302,
268629,
268643,
268645,
},
["Teleport for Korthek Scene (DNT)"] = {
265902,
},
["Board"] = {
265904,
269221,
273850,
277194,
278047,
283196,
286328,
289785,
},
["Emote to Player: Stand var 1"] = {
265907,
},
["Release Charge"] = {
265911,
1293475,
},
["Accumulate Charge"] = {
265912,
1293464,
1310739,
},
["Client Scene: Exposing Ashvane"] = {
265916,
},
["Client Scene Complete/Cancel"] = {
265917,
},
["Lucre's Call"] = {
265923,
},
["Vulpera Banner"] = {
265929,
},
["Hooded Lantern"] = {
265934,
},
["Create Xiwyllag ATV"] = {
265935,
},
["Offer Fish"] = {
265936,
},
["Monelite Reinforced Chassis"] = {
265937,
},
["9.0 Blacksmithing - Crafted Reagent 05"] = {
265938,
},
["9.0 Blacksmithing - Crafted Reagent 06"] = {
265939,
},
["Crippling Chill"] = {
265942,
},
["Credit - Flowers Placed"] = {
265944,
},
["Ritual Wraps"] = {
265946,
},
["Denticulated"] = {
265948,
},
["Serrated Devilsaur Teeth"] = {
265950,
},
["Credit - Speak to Lord Waycrest"] = {
265951,
},
["Touch of Gold"] = {
265953,
265954,
},
["Ping Roarke on Quest Accept"] = {
265955,
},
["Out in the Open"] = {
265960,
},
["Cosmetic - Attack2H (Target CombatWound - Emote)"] = {
265961,
},
["Energy Level"] = {
265970,
265971,
265972,
366484,
},
["Induction"] = {
265974,
265975,
1290531,
1291817,
1309525,
},
["Lightning Spire"] = {
265977,
265979,
265986,
265988,
265990,
274006,
1290367,
1290370,
1290378,
1290405,
1290442,
1291597,
1291598,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Galvanize"] = {
265987,
1284525,
1284526,
1284527,
1284528,
1284529,
1284530,
1284532,
1284533,
1287199,
1287201,
1290862,
},
["Energy Core"] = {
265989,
313104,
313106,
313107,
},
["Luster"] = {
265991,
},
["Absorbing Lifeforce (DNT)"] = {
265993,
},
["Spawn Maggots"] = {
265997,
266003,
278437,
278438,
},
["Stolen Thunder"] = {
266000,
},
["Charging..."] = {
266002,
},
["Spray Filth"] = {
266004,
266006,
},
["Azerite Test Missile Chest"] = {
266007,
},
["Digging..."] = {
266014,
},
["Fountain"] = {
266017,
428001,
},
["Touch of the Voodoo"] = {
266018,
280926,
},
["Chaotic Spark"] = {
266022,
325427,
326386,
},
["Slime Explosion"] = {
266023,
},
["Disgusting Smell"] = {
266033,
},
["Hanging Corpse Visual"] = {
266038,
},
["Sewage Eruption"] = {
266039,
266043,
266044,
},
["Motivating Howl"] = {
266047,
},
["Hanging Corpse Rope Visual"] = {
266051,
},
["Turtle Cry"] = {
266052,
},
["Decaying Corpse Visual"] = {
266057,
266084,
},
["Tomb Stalker"] = {
266058,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Small Knock Back"] = {
266061,
352831,
},
["Shadowy Image"] = {
266073,
},
["Place Fish"] = {
266075,
},
["Summon Scrap Metal"] = {
266078,
},
["Credit - Lady Waycrest Found"] = {
266085,
},
["Holding a Skull"] = {
266088,
},
["Spawn Corpse Worms"] = {
266090,
},
["Current Eat Target Tracker"] = {
266092,
},
["Jump Nearby Random"] = {
266093,
},
["Add 700 Rep"] = {
266094,
},
["Tell Attackers to Disperse"] = {
266096,
},
["Destroy Smoking Payload"] = {
266098,
},
["Ping Barricade Guard"] = {
266100,
},
["Hammock Sleeping"] = {
266101,
},
["Thirst For Blood"] = {
266107,
266108,
266109,
266124,
},
["Taxi to the Golden Throne"] = {
266110,
},
["Weapon Collect"] = {
266111,
},
["Soapy Bubbles"] = {
266112,
},
["Whispering Horror Spawn Cosmetics"] = {
266113,
},
["Stone Spit"] = {
266114,
266965,
},
["Extra-Hot Torch"] = {
266117,
},
["Vortex Barrier"] = {
266119,
266290,
266292,
},
["Distracting Whispers"] = {
266127,
},
["Regurgitate Shadows"] = {
266130,
},
["Credit - Assassin Boss Killed"] = {
266131,
},
["Burn It!"] = {
266132,
},
["Tend to Egg"] = {
266133,
},
["Cosmetic - Goblin with a Flamethrower"] = {
266140,
},
["Warchanter"] = {
266143,
},
["Rope Channel (current target, Chest caster, base target)"] = {
266148,
},
["Azerite Test Missile Bar"] = {
266149,
},
["Haunted Beam"] = {
266150,
},
["Breaking Chains"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Bristling Power"] = {
266163,
279634,
281853,
282474,
284517,
284518,
},
["Clearing Snow"] = {
266169,
},
["Dread Essence"] = {
266181,
266184,
272829,
},
["Crossfire Missiles"] = {
266182,
266186,
284269,
284270,
},
["Alchemical Fire"] = {
266188,
266198,
266211,
},
["Crossfire Missiles Protection Aura"] = {
266193,
},
["Rope Channel (current target, Chest caster, Chest target)"] = {
266195,
},
["Rope Aura (current target, Chest caster, Chest target)"] = {
266197,
},
["AI Cast - Vorrik Release"] = {
266202,
},
["Kul Tiras: Tiragarde Sound; Region: Prison - Sodden Depths - Bloody Explosion Breath"] = {
266205,
},
["Wicked Frenzy"] = {
266209,
},
["Summon Juvenile"] = {
266212,
},
["Provide Alchemical Fire"] = {
266214,
266217,
266219,
},
["Clear All"] = {
266215,
266218,
266272,
266274,
267092,
267095,
267097,
267098,
267100,
267145,
267146,
277171,
},
["Ping Juvie"] = {
266221,
},
["Positive Ping"] = {
266222,
267086,
},
["Avatar of Sethraliss"] = {
266223,
1301347,
1302942,
},
["Teleport Back to Roost"] = {
266224,
267094,
},
["Darkened Lightning"] = {
266225,
270464,
},
["Dueler's Guild"] = {
266226,
266242,
266243,
272354,
272410,
273777,
},
["Area Trigger Visual - Positive 1"] = {
266227,
},
["Area Trigger Visual - Positive 2"] = {
266228,
},
["Zany Zombified Raptor"] = {
266229,
},
["Severing Axe"] = {
266231,
},
["Duelers Guild"] = {
266236,
266239,
273180,
273386,
},
["Debilitating Backhand"] = {
266237,
266240,
266241,
},
["Disturb Graves"] = {
266244,
266247,
266250,
266251,
},
["Completion Ping"] = {
266246,
266254,
267173,
272583,
},
["Forgotten Beacon"] = {
266249,
},
["Periodic Energize"] = {
266255,
415092,
1233969,
},
["Summon Deathtouched Slaver"] = {
266258,
266260,
266264,
266266,
},
["Trust Issues"] = {
266259,
},
["Rough Air"] = {
266261,
},
["Negative Area Trigger Visual"] = {
266262,
},
["Drust King Portal Visual"] = {
266263,
},
["Wicked Embrace"] = {
266265,
},
["Ping Pterro"] = {
266268,
266270,
267088,
267091,
},
["Farming Stimulator Cleanup"] = {
266271,
},
["Friendly Unit Monitor"] = {
266282,
},
["Webbing Charge"] = {
266287,
266289,
266293,
},
["Keeper's End"] = {
266294,
},
["Cosmetic - Goblin Supply Pile"] = {
266295,
},
["Back to Start"] = {
266296,
266297,
267113,
267114,
274187,
},
["Saurid Surprise Abandon"] = {
266303,
},
["Tell Cleardawn and Webb to Move to Ashton"] = {
266305,
},
["Warn Players of Alchemical Fire"] = {
266307,
},
["Bilgewater Patented Flamethrower"] = {
266310,
266313,
},
["Depleted Soul"] = {
266316,
},
["Arc Field"] = {
266318,
},
["Restrain"] = {
266319,
334533,
},
["Deathtouched"] = {
266453,
},
["Throwing Flames"] = {
266455,
},
["Acquire Alchemist Phase Exclusion Aura"] = {
266456,
},
["Deathtouched Strike"] = {
266457,
},
["Acquire Alchemist Phase Exclusion Aura Cancel"] = {
266458,
},
["Azerite Absorption"] = {
266461,
267655,
267656,
268340,
270330,
278126,
284976,
284977,
284978,
284979,
},
["Ping Sezahjin"] = {
266462,
},
["Cannon Bash"] = {
266464,
},
["Summon Bone Growth"] = {
266468,
},
["Death Lens"] = {
266474,
266475,
266478,
266482,
266485,
266489,
266724,
268202,
268203,
},
["Summon Swarm"] = {
266476,
266477,
},
["Summon Swarm Ability"] = {
266481,
},
["Steal Chef's Hat"] = {
266484,
},
["Infusion: Battle"] = {
266486,
},
["Explain to Ashton Credit"] = {
266487,
},
["Infusion: Intellect"] = {
266488,
},
["Infusion: Fortitude"] = {
266490,
},
["Essence of Storm"] = {
266491,
},
["Ashton spoken to Credit"] = {
266492,
},
["Stomp Out"] = {
266495,
},
["Infusion: Wisdom"] = {
266496,
},
["Wisp Visual"] = {
266497,
},
["Empowered Soul Shard"] = {
266504,
},
["Rending Claw"] = {
266505,
289848,
374865,
396476,
1258136,
},
["Reset Soul Shard"] = {
266507,
},
["Consume Charge"] = {
266512,
},
["Coordinated Assault"] = {
266779,
360952,
360969,
361735,
361736,
361738,
377572,
1249769,
1249986,
1249989,
},
["Spawn Silithid Warrior"] = {
266913,
},
["Summon Proudmoore Charger"] = {
266914,
},
["Saurid Surprise Wrap Up"] = {
266915,
266916,
},
["Doug Test - Rep Bar"] = {
266919,
},
["Born To Be Wild"] = {
266921,
},
["Subadult Mount"] = {
266922,
},
["Galvanized"] = {
266923,
},
["Siltwing Albatross"] = {
266925,
},
["Electroshock Overcharge"] = {
266927,
},
["Cannot Mark Benjin"] = {
266928,
},
["Totem Tell Player To Create Area Trigger"] = {
266930,
},
["Woah!"] = {
266931,
},
["Azerite Globules"] = {
266936,
279955,
279956,
279958,
},
["Sniffed Out!"] = {
266938,
},
["Barrel Through"] = {
266939,
266940,
266941,
266951,
267494,
429117,
429120,
429124,
429128,
429930,
1305749,
1305752,
1310760,
1310761,
},
["Stolen Lightning"] = {
266945,
},
["Vicious Lunge"] = {
266946,
266947,
334939,
334942,
334945,
334953,
389054,
389055,
},
["Blacktooth Regalia"] = {
266950,
},
["Bilge Rat Regalia"] = {
266952,
},
["Carrying Criminal"] = {
266955,
},
["Tell Cleardawn to go back to Mayor"] = {
266956,
},
["Blood Gate Cinematic"] = {
266958,
266959,
},
["Making Alchemical Fire Failed: Jumping"] = {
266960,
},
["Saurid Quest Invisibility 1"] = {
266961,
},
["Scent Vial"] = {
266966,
267232,
},
["Storm Infused"] = {
266980,
278583,
},
["Summon Gore"] = {
266983,
},
["Pulling Rope"] = {
266984,
421505,
421507,
421514,
421517,
421518,
421537,
421538,
},
["Collect Water"] = {
266986,
431693,
},
["Statue Toppled"] = {
266987,
266997,
},
["Statue Beam"] = {
266990,
},
["Reverse Cast Statue Beam"] = {
266991,
},
["Brawl Intro Conversation"] = {
266995,
281338,
},
["Fist Blast"] = {
267000,
267001,
},
["Rift Blade"] = {
267005,
},
["Cosmetic - SitGround and Cry Breakable"] = {
267006,
},
["Cry (Upper Body) Breakable Effect"] = {
267007,
},
["Slow Horse"] = {
267011,
},
["Statue Impact"] = {
267012,
},
["Feign Death With Reverse Death AnimKit After"] = {
267016,
},
["Event - Treadward Appears"] = {
267017,
268000,
},
["Power Bar Test"] = {
267021,
},
["Stranglevines"] = {
267024,
267039,
},
["Animal Trap"] = {
267025,
267042,
},
["Giant Flower"] = {
267026,
267043,
},
["Bright Lantern"] = {
267028,
267044,
},
["Glowing Seed"] = {
267029,
267040,
},
["Heavy Crate"] = {
267030,
267041,
286791,
},
["Gutted"] = {
267032,
},
["Whispers of Power"] = {
267034,
267037,
},
["Expectorate"] = {
267035,
},
["Door Knocked"] = {
267036,
267073,
267074,
267075,
267076,
267078,
267679,
267681,
},
["Summon Subadult"] = {
267046,
},
["Rift Shard"] = {
267052,
},
["Shadowy Sabers"] = {
267054,
270565,
},
["Shadowy Sabers - Visual"] = {
267056,
},
["Void Creature - Whirlwind - Area Trigger"] = {
267061,
},
["Failure: Aura Removal Delay"] = {
267062,
},
["Failure: Aura Cancellation"] = {
267063,
},
["Summon Voidling"] = {
267065,
},
["Open Unstable Rift"] = {
267067,
},
["Heart of Azeroth Scene (DNT)"] = {
267070,
268798,
},
["Blight of G'huun"] = {
267080,
267103,
274723,
274725,
},
["Tides Deck"] = {
267081,
276135,
},
["Move to Arena"] = {
267082,
},
["Squalls Deck"] = {
267083,
276123,
},
["Minigame Failure Visual"] = {
267084,
},
["Fathoms Deck"] = {
267085,
276176,
},
["Blockades Deck"] = {
267087,
276202,
},
["Ping Sub"] = {
267093,
},
["Ping Vulpera Boss Fight Allies - End Fight"] = {
267106,
},
["Power Restored"] = {
267107,
},
["Create Garrison: Zandalar"] = {
267109,
},
["Flashover"] = {
267115,
},
["Footsteps"] = {
267119,
},
["Closer"] = {
267128,
},
["Hold Hammer"] = {
267132,
279952,
1265374,
1312024,
},
["Kick Bottle"] = {
267135,
},
["Summon Mechanostrider"] = {
267136,
},
["Coin Spray"] = {
267138,
},
["Armoring"] = {
267140,
267141,
},
["Summon Ptero Vehicle"] = {
267142,
},
["Summon Raal and Ata"] = {
267143,
},
["Raal Aura"] = {
267147,
267148,
267149,
},
["Defector Found"] = {
267150,
},
["Dark Inspiration"] = {
267157,
274264,
},
["Wicked Maw"] = {
267170,
270569,
},
["Demonic Strength"] = {
267171,
},
["Shark Dead"] = {
267174,
},
["Tortollan Child Reaction"] = {
267175,
},
["SCS - SQL"] = {
267176,
},
["Tiny Elemental in a Jar"] = {
267177,
},
["Place Incense"] = {
267184,
355202,
400696,
},
["Coin Spray Missle"] = {
267185,
},
["Tiger's Wrath"] = {
267188,
267254,
},
["Anub'ar Caster Summon Cosmetic Beam"] = {
267191,
},
["Spawn Nerubian Caster"] = {
267192,
278194,
278196,
},
["Exploding Red Barrel"] = {
267193,
272708,
},
["Tidespray Linen Bandage"] = {
267201,
},
["Deep Sea Bandage"] = {
267202,
},
["Bilescourge Bombers"] = {
267211,
267212,
267213,
282248,
},
["Sacrificed Souls"] = {
267214,
272591,
},
["Demonic Consumption"] = {
267215,
267971,
267972,
},
["Validate Isle 1 Complete"] = {
267219,
},
["Kneel/Use Standing Channel"] = {
267221,
},
["Calming Charm"] = {
267223,
267224,
267225,
},
["N'Zoth Stalker Transform"] = {
267236,
},
["N'Zoth Ability Stalker Transform"] = {
267238,
},
["Collect Scroll"] = {
267240,
},
["8.0 Carry Planks"] = {
267243,
},
["Zandalar Forever - Closing Scene"] = {
267245,
267247,
283883,
289366,
},
["Despawn Silithid Warrior"] = {
267249,
},
["Air Ship Bombardment"] = {
267250,
267289,
267378,
},
["Toss Azerite"] = {
267252,
},
["Earthwall"] = {
267256,
},
["Hold Plunder"] = {
267263,
},
["Drop Plunder"] = {
267265,
},
["Kua'fon"] = {
267270,
301841,
},
["Jani Whisper"] = {
267272,
},
["Mag'har Direwolf"] = {
267274,
},
["Cart Obstacle"] = {
267281,
281615,
},
["Obstacle Hit"] = {
267286,
},
["Teleport to Start"] = {
267294,
342669,
},
["Summon Ghost Dog"] = {
267296,
},
["FTB"] = {
267297,
},
["Fleet Return"] = {
267298,
},
["Call the Abyss"] = {
267299,
267304,
267306,
},
["Plank Obstacle"] = {
267307,
},
["Abyssal Eruption"] = {
267310,
267311,
},
["Might of the Void"] = {
267312,
1241715,
},
["Mastery: Highlord's Judgment"] = {
267316,
},
["Nazmir Template Fix"] = {
267317,
267673,
},
["Kul Tiran Barge"] = {
267320,
},
["Wood Pile Obstacle"] = {
267323,
},
["Loaded Die - Mastery"] = {
267325,
267326,
},
["Loaded Die - Haste"] = {
267327,
267329,
},
["Loaded Die - Critical Strike"] = {
267330,
267331,
},
["Sweete's Sweet Dice"] = {
267337,
274835,
},
["Cancel Scroll of Combustion"] = {
267338,
},
["Priscilla Shoot"] = {
267339,
},
["Vorrik's Bulwark"] = {
267347,
},
["Vorrik's Wrath"] = {
267349,
},
["Bilge Rat Brew"] = {
267351,
281357,
},
["Keg Obstacle"] = {
267355,
281617,
},
["Bilge Rat Party Animals"] = {
267358,
},
["Grasp of the Sunken City"] = {
267360,
267425,
267442,
267444,
267542,
274556,
278209,
},
["Vorrik's Recharge"] = {
267361,
},
["Veiled Communion"] = {
267362,
},
["[NOT USED] Lightning Orb Collector"] = {
267366,
},
["Silence of the Loa"] = {
267369,
},
["Forest's Embrace"] = {
267374,
},
["Sticky Honey"] = {
267375,
267379,
267399,
438980,
438997,
439003,
439005,
},
["Zuldazar Hearthstone"] = {
267381,
},
["Image of Lord Stormsong"] = {
267384,
},
["Interact (Summon Korthek's Krolusk)"] = {
267386,
},
["Hold Beggar Mug"] = {
267387,
},
["Witch Doctor Summon Visual"] = {
267388,
},
["Time to Fight!"] = {
267389,
},
["Headhunter Summon Visual"] = {
267394,
},
["Berserker Summon Visual"] = {
267395,
},
["Cosmetic Pistol"] = {
267396,
},
["Pavise (DNT)"] = {
267400,
},
["Highlander (DNT)"] = {
267401,
},
["Noxious Venom Gland"] = {
267402,
},
["AOE Knockback + Eject All Passengers"] = {
267403,
},
["Haymaker  (DNT)"] = {
267405,
},
["AOE Knockback"] = {
267411,
279950,
301880,
316883,
},
["Cosmetic Missile Transform"] = {
267413,
267669,
},
["Kill Credit to Tap List"] = {
267416,
},
["Wheelbarrow of Cabbages"] = {
267417,
281626,
},
["Kill Credit AOE"] = {
267420,
},
["Summon Jangalar's Projection Ben'jin"] = {
267421,
},
["Boss 1 Assist"] = {
267422,
},
["Cradle Baby"] = {
267424,
},
["Cradle Cat"] = {
267426,
269579,
},
["Cradle Basket"] = {
267429,
268034,
268057,
268058,
268060,
268083,
},
["Brutosaur Channelling"] = {
267431,
},
["Activate Mech"] = {
267433,
1213893,
},
["Send Witches on their way"] = {
267436,
},
["Boss 2 Assist"] = {
267437,
},
["Summon Jangalar's Projection Maka'fon"] = {
267440,
269497,
},
["Serrated Axe"] = {
267441,
407120,
456653,
},
["Ride Mech"] = {
267443,
},
["Waycrest Manor - Horde Intro RP"] = {
267446,
},
["JKL - Grow"] = {
267450,
},
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Battle Krolusk"] = {
267456,
272731,
},
["Waycrest Manor - Alliance Intro RP Part 01"] = {
267460,
},
["Light of the Protector"] = {
267461,
},
["Decaying Eruption"] = {
267462,
},
["Electrocuted to Death"] = {
267463,
},
["Waycrest Manor - Alliance Intro RP Part 02"] = {
267469,
},
["Loose Sparks"] = {
267473,
267483,
267484,
267493,
268598,
271297,
273233,
273234,
273235,
273240,
274564,
274568,
281428,
1225638,
},
["Summon Debris Pile (PH)"] = {
267475,
},
["'X' Marks the Spot"] = {
267481,
},
["Destruction FX"] = {
267485,
},
["Icy Reflection"] = {
267487,
267488,
},
["Zandalari Surveying"] = {
267490,
},
["Berserker Assist Teleport"] = {
267491,
273051,
},
["Mead Blast"] = {
267492,
267507,
},
["Directing"] = {
267497,
324798,
324800,
},
["Zandalari Crafting"] = {
267498,
},
["Cancel Elemental Aura"] = {
267502,
},
["Give Weapon"] = {
267503,
267577,
267594,
326069,
329920,
},
["Thousand Maws"] = {
267509,
278827,
278830,
278834,
},
["Waycrest Manor - First Boss Defeated (Alliance)"] = {
267510,
},
["Waycrest Manor - First Boss Defeated (Horde)"] = {
267512,
},
["Waycrest Manor - Second Boss Defeated (Alliance)"] = {
267514,
},
["Waycrest Manor - Second Boss Defeated (Horde)"] = {
267516,
},
["Waycrest Manor - Third Boss Defeated (Alliance)"] = {
267518,
},
["Witchdoctor Assist Teleport"] = {
267519,
273050,
},
["Waycrest Manor - Third Boss Defeated (Both)"] = {
267520,
},
["Cutting Surge"] = {
267522,
267523,
},
["The Sunken City"] = {
267524,
267525,
},
["Cosmetic - WABound01 (With Shackles) Breakable"] = {
267527,
462839,
},
["Apply Charge"] = {
267529,
},
["Nature's Blessing"] = {
267530,
343043,
343047,
343048,
},
["Whirlpool of Blades"] = {
267531,
267533,
272374,
272377,
272397,
},
["Honey Claws"] = {
267532,
},
["Stupefied"] = {
267534,
},
["Korthek's Lightning Aura"] = {
267536,
},
["Check Progress"] = {
267538,
},
["Kill Credit to Player"] = {
267539,
267540,
275739,
275750,
278461,
327938,
327939,
340862,
345221,
1242144,
1242145,
},
["Kul Tiran Cannon Visual"] = {
267541,
},
["Pony Up"] = {
267546,
},
["Insufficient Funds"] = {
267547,
},
["Leviathan's Wake"] = {
267548,
},
["Hornet Swarm"] = {
267550,
},
["Disturbingly Divine Presence"] = {
267552,
268275,
},
["Pollen Frenzy"] = {
267553,
},
["_JKL - Item Enchantment Test"] = {
267554,
},
["_JKL - Item Enchantment Test - Enchantment A"] = {
267555,
},
["Shredder"] = {
267562,
351976,
},
["Medic Camp"] = {
267563,
},
["Gnome Mage"] = {
267564,
},
["Cannonballs"] = {
267565,
},
["Shredder Credit"] = {
267566,
},
["Waycrest Manor - Waycrests Defeated (Horde)"] = {
267595,
267609,
},
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Waycrest Manor - Waycrests Defeated (Alliance)"] = {
267597,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["Rejuvenating"] = {
267608,
300409,
330615,
},
["Achievement Success"] = {
267613,
270325,
333096,
1276229,
},
["Empowering Branch"] = {
267614,
},
["Scouring Slime"] = {
267616,
},
["Drain Fluids"] = {
267618,
334748,
334749,
338690,
},
["Teleport: Silithus"] = {
267619,
269799,
453374,
},
["Divine Vengeance"] = {
267620,
267621,
267975,
},
["AI Cast - Destroy Suppression Gate"] = {
267623,
},
["Destroy Suppression Gate"] = {
267624,
},
["Surging Darkness Energy Bar"] = {
267625,
267629,
},
["Mark of Ash"] = {
267627,
},
["Waycrest Manor - Gorak Tul Approach"] = {
267628,
},
["Magni World Quests"] = {
267630,
},
["Kill Credit: Iron"] = {
267632,
275921,
},
["Strip"] = {
267633,
},
["Brined Shell"] = {
267634,
},
["Nazmir Intro Done"] = {
267635,
},
["Storm Ritual"] = {
267636,
267640,
267644,
271037,
},
["Shadowy Portal - Visual"] = {
267638,
},
["Burn Corruption"] = {
267639,
1311956,
},
["Summon Shadowy Rift"] = {
267641,
},
["Organ Missiles"] = {
267643,
267646,
},
["Shadowy Shard"] = {
267645,
},
["Absorbing Azerite"] = {
267647,
268335,
269702,
269704,
277418,
284236,
},
["Knollden Joins the Fight"] = {
267651,
267652,
},
["Grix Working At Forge"] = {
267653,
},
["Fungalmancer Death"] = {
267654,
},
["Unclean Contagion"] = {
267657,
267659,
267660,
},
["Grix Working At Anvil"] = {
267658,
281608,
},
["Calling Peon"] = {
267661,
},
["Iron Deposits"] = {
267662,
},
["Portal: Zuldazar"] = {
267663,
268778,
271204,
299895,
},
["Lifespeed"] = {
267665,
},
["Knollden's Charge"] = {
267668,
267670,
},
["Winds of War"] = {
267671,
269214,
270675,
},
["Claws of Thorns"] = {
267676,
},
["Blinding Mists"] = {
267682,
},
["Azerite Veins"] = {
267683,
270673,
270674,
283311,
},
["Chase End Conversation"] = {
267689,
},
["Giant Shambles"] = {
267690,
},
["Priscilla Talking Head 1"] = {
267691,
},
["Priscilla Talking Head 2"] = {
267692,
},
["Priscilla Talking Head 3"] = {
267693,
},
["Waycrest Manor - Lady Waycrest Approach Conversation"] = {
267694,
},
["Carry Cannonballs"] = {
267695,
273601,
275815,
},
["Waycrest Manor - Gorak Tul Defeated"] = {
267696,
},
["Arena Leash Area Trigger 100 yds / 80 yds"] = {
267699,
},
["Gaze of G'huun"] = {
267700,
275160,
},
["Leash Protection"] = {
267701,
},
["Clonk Credit"] = {
267703,
},
["Fixi Credit"] = {
267704,
},
["Kane Credit"] = {
267705,
},
["Klause Credit"] = {
267706,
},
["Open Coffin"] = {
267758,
271290,
1316958,
1316960,
},
["Taint"] = {
267759,
273677,
},
["Warning Ranged Protection"] = {
267760,
},
["Dreadful Axe"] = {
267762,
},
["Wretched Discharge"] = {
267763,
},
["Struggle"] = {
267764,
},
["Teach Taxi Node: Ferry - Eastpoint Station"] = {
267765,
},
["Brackish Void Base Cosmetic"] = {
267766,
},
["Mummification Ritual"] = {
267770,
267834,
},
["Iron Stores"] = {
267773,
282551,
},
["Shadow Nova Add Timer"] = {
267776,
267777,
},
["Arena Leash Area Trigger 70 yds / 50 yds"] = {
267779,
},
["Arcane Haste Missile"] = {
267780,
},
["Xun Xun Question Credit"] = {
267781,
},
["Bristling with the Essence"] = {
267784,
281186,
},
["Dreadful Shot"] = {
267786,
},
["Sanitizing Strike"] = {
267787,
},
["Azerite Corruption"] = {
267788,
267921,
268351,
271960,
272044,
272174,
275981,
276067,
},
["Kul Tiran Rowboat"] = {
267794,
270468,
271202,
277551,
},
["Fiery Shot"] = {
267796,
},
["Self Destruct Warning"] = {
267804,
},
["Bot AI Regroup Advert"] = {
267808,
},
["Defense Grid"] = {
267810,
267821,
267831,
267832,
267833,
279687,
279692,
},
["Cosmetic Dark Etching"] = {
267811,
267812,
},
["Blood Host"] = {
267813,
268099,
268103,
},
["1st Room Occupant"] = {
267814,
},
["Dark Purpose"] = {
267815,
267816,
268074,
269507,
},
["2nd Room Occupant"] = {
267817,
},
["Slicing Blast"] = {
267818,
},
["3rd Room Occupant"] = {
267819,
},
["Nahjeen's Song"] = {
267822,
},
["Azerite Wound"] = {
267823,
285629,
},
["Scar Soul"] = {
267824,
},
["Cosmetic - WAHang01 (With Shackles) Breakable"] = {
267827,
},
["Zauljin Bottle"] = {
267828,
},
["Blessing of the Tempest"] = {
267830,
},
["Set Keystone Map: Darkheart Thicket"] = {
267835,
1237297,
},
["Cave Knockback"] = {
267837,
},
["Mark as Bad"] = {
267843,
1316988,
},
["Set Keystone Map: Black Rook Hold"] = {
267846,
},
["Set Keystone Map: Cathedral of Eternal Night"] = {
267847,
},
["Set Keystone Map: Court of Stars"] = {
267848,
},
["Set Keystone Map: Eye of Azshara"] = {
267849,
},
["Set Keystone Map: Halls of Valor"] = {
267850,
},
["Set Keystone Map: Maw of Souls"] = {
267851,
},
["Set Keystone Map: Lower Karazhan"] = {
267852,
},
["Set Keystone Map: Upper Karazhan"] = {
267853,
},
["Set Keystone Map: Seat of the Triumvirate"] = {
267854,
},
["Set Keystone Map: The Arcway"] = {
267855,
},
["Set Keystone Map: Vault of the Wardens"] = {
267856,
},
["Set Keystone Level: 15"] = {
267857,
},
["Set Keystone Level: 16"] = {
267858,
},
["Set Keystone Level: 17"] = {
267860,
},
["Set Keystone Level: 18"] = {
267861,
},
["Set Keystone Level: 19"] = {
267862,
},
["Set Keystone Level: 20"] = {
267863,
},
["Set Keystone Level: 21"] = {
267864,
},
["Set Keystone Level: 22"] = {
267865,
},
["Set Keystone Level: 23"] = {
267866,
},
["Set Keystone Level: 24"] = {
267867,
},
["Set Keystone Level: 25"] = {
267868,
},
["Set Keystone Level: 26"] = {
267869,
},
["Set Keystone Level: 27"] = {
267870,
},
["Set Keystone Level: 28"] = {
267871,
},
["Set Keystone Level: 29"] = {
267872,
},
["Set Keystone Level: 30"] = {
267873,
},
["Salvaged Helmet"] = {
267876,
},
["Portal: Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["On My Way"] = {
267879,
},
["Woundbinder"] = {
267880,
269085,
270677,
},
["Concentrated Mending"] = {
267882,
272258,
272260,
},
["Savior"] = {
267883,
269108,
270679,
441149,
441150,
441151,
},
["Bracing Chill"] = {
267884,
272275,
272276,
272428,
272436,
},
["Ephemeral Recovery"] = {
267886,
272570,
272572,
289362,
},
["Swiftness Ward"] = {
267888,
267890,
267891,
267902,
},
["Blessed Portents"] = {
267889,
271818,
271843,
280052,
},
["Synergistic Growth"] = {
267892,
272087,
272089,
272090,
272091,
272092,
272093,
272094,
272095,
},
["Ping Bilgewater"] = {
267893,
},
["Toss Dynamite"] = {
267895,
273385,
},
["Hindering Cleave"] = {
267899,
},
["Dynamite Trigger"] = {
267900,
},
["Blessing of Ironsides"] = {
267901,
},
["Reinforcing Ward"] = {
267903,
267904,
267905,
267952,
268186,
272001,
272002,
},
["Zombie Appear (DNT)"] = {
267906,
267908,
267909,
267910,
},
["Heart of Azeroth"] = {
267913,
268338,
271170,
271184,
271378,
275824,
275825,
275828,
277253,
277282,
277286,
277287,
277293,
277336,
277384,
277412,
277413,
277419,
277442,
280027,
283189,
285628,
285630,
285649,
285651,
285657,
292125,
292126,
292136,
295053,
296709,
301991,
302869,
302908,
305260,
305270,
311981,
471443,
1264161,
1264163,
},
["Siphon Quilljet"] = {
267917,
267918,
},
["Eternal Guardian"] = {
267922,
267923,
269351,
269361,
},
["Eternal Rest"] = {
267924,
},
["Leatherback Scroll"] = {
267925,
},
["Eat Me!"] = {
267926,
267929,
435132,
435134,
1282210,
},
["Alpha Flagging Area Trigger Script"] = {
267927,
},
["Staff"] = {
267928,
},
["Defensive Wards"] = {
267931,
},
["Ferry Departure"] = {
267932,
},
["Summon  Mole Machine"] = {
267936,
},
["Cosmetic Lord Waycrest Knockdown"] = {
267937,
},
["Ping Miranda"] = {
267939,
},
["Urok Dreadtick Burst (DNT)"] = {
267940,
},
["Restart Defenses"] = {
267957,
},
["Next Wind Tunnel: East"] = {
267967,
},
["Next Wind Tunnel: West"] = {
267968,
},
["Intertwined Essence"] = {
267979,
},
["Protective Aura"] = {
267981,
},
["Protective Gaze"] = {
267982,
},
["Summon Prince Malchezaar"] = {
267986,
},
["Summon Illidari Satyr"] = {
267987,
},
["Summon Vicious Hellhound"] = {
267988,
},
["Summon Eyes of Gul'dan"] = {
267989,
},
["Summon Void Terror"] = {
267991,
},
["Summon Bilescourge"] = {
267992,
},
["Summon Darkhound"] = {
267996,
},
["Nether Portal Dissolve"] = {
268002,
272443,
281311,
},
["Climb Wall"] = {
268003,
},
["Rending Strike"] = {
268007,
303501,
375937,
442442,
},
["Snake Charm"] = {
268008,
},
["Electrocuted"] = {
268021,
396553,
396556,
413567,
},
["Iron Stores - Can Collect"] = {
268026,
282550,
},
["Mending Rapids"] = {
268030,
},
["Abandon Krag'wa the Terrible."] = {
268032,
},
["Lingering Spore Pods"] = {
268035,
268062,
268068,
278708,
},
["Add Keystone Affix: Tyrannical"] = {
268036,
},
["Add Keystone Affix: Fortified"] = {
268037,
},
["Add Keystone Affix: Teeming"] = {
268038,
},
["Add Keystone Affix: Volcanic"] = {
268039,
},
["Add Keystone Affix: Skittish"] = {
268040,
},
["Add Keystone Affix: Raging"] = {
268041,
},
["Add Keystone Affix: Necrotic"] = {
268042,
},
["Burning Souls"] = {
268045,
268047,
},
["Add Keystone Affix: Bolstering"] = {
268049,
},
["Anchor of Binding"] = {
268050,
268059,
},
["Add Keystone Affix: Grievous"] = {
268051,
},
["Add Keystone Affix: Sanguine"] = {
268052,
},
["Add Keystone Affix: Quaking"] = {
268053,
},
["Add Keystone Affix: Explosive"] = {
268055,
},
["Add Keystone Affix: Bursting"] = {
268056,
},
["Teleport to Nazmir"] = {
268064,
274186,
},
["Cancel Summons (DNT)"] = {
268066,
284562,
284607,
287445,
287452,
},
["Maintaining Torga's Spirit"] = {
268069,
},
["Tell Cesi to Move into Cove"] = {
268073,
},
["Aura of Apathy"] = {
268077,
268080,
},
["Cleansing Purge"] = {
268089,
268095,
269051,
269057,
279200,
},
["Commune"] = {
268094,
424689,
424696,
424748,
424749,
424884,
424885,
427386,
427396,
430931,
436699,
},
["Error - Too Much Iron"] = {
268096,
},
["Error - No Iron to Collect"] = {
268101,
},
["Aura of Thorns"] = {
268122,
268125,
268126,
},
["X-P100D"] = {
268128,
268282,
},
["Kaja'Cola Refresher"] = {
268129,
268130,
},
["Shrunken"] = {
268131,
},
["Waning Strength"] = {
268140,
268144,
},
["Cleanup Rope Cannnon"] = {
268153,
},
["Carry Treasure Chest (Zandalari, Iron)"] = {
268158,
},
["Rope Cannon"] = {
268167,
},
["Ritual Tormenting"] = {
268170,
268672,
},
["Tormenting Ritual"] = {
268171,
268673,
},
["Carry Gold Nugget (Large)"] = {
268172,
},
["Tendrils of Corruption"] = {
268174,
},
["Void Reaver"] = {
268175,
},
["Windblast"] = {
268177,
},
["Carry Statue (Mogu Golden)"] = {
268179,
},
["Minor Swiftness Ward"] = {
268183,
268184,
},
["Iced Spritzer"] = {
268185,
280604,
1214776,
},
["Briny Barnacle"] = {
268191,
},
["Wind Ritual"] = {
268195,
274440,
297981,
298006,
},
["Briny Cascade"] = {
268197,
},
["Clinging Corruption"] = {
268198,
},
["Hatch Green Eggs"] = {
268199,
},
["Hatch Brown Eggs"] = {
268200,
},
["Read Scrolls"] = {
268205,
},
["Grim Portal"] = {
268208,
},
["Witness Vision of the Past"] = {
268209,
268369,
268370,
268371,
},
["Minor Reinforcing Ward"] = {
268211,
268212,
},
["General Trigger 'A\" (Self and Summons - 50 Yds)"] = {
268213,
},
["Rockchain"] = {
268215,
},
["Dig in Sand"] = {
268225,
},
["Carry Treasure Chest (Zandalari, Gold)"] = {
268227,
},
["Crimson Swipe"] = {
268230,
},
["Recording Location"] = {
268232,
},
["Electrifying Shock"] = {
268233,
},
["Bile Explosion"] = {
268234,
},
["Nazmani Messenger Bat"] = {
268235,
268410,
},
["Shipbreaker Storm"] = {
268236,
268239,
268242,
},
["Shout Down"] = {
268240,
1214144,
1214213,
},
["First Mate Jamboya"] = {
268241,
},
["Uldir Defensive Beam"] = {
268245,
268253,
269827,
274921,
275228,
275432,
275441,
275445,
277717,
277742,
277961,
277973,
280436,
281412,
281642,
281644,
284631,
284632,
284633,
},
["Outside Arena"] = {
268247,
268269,
},
["Summon Stalker that Pings Summoner"] = {
268249,
},
["Phase 2"] = {
268251,
1224404,
1224405,
},
["Summon Spawn of G'huun"] = {
268262,
268266,
268268,
271813,
},
["Large Azerite Wound"] = {
268267,
},
["Wracking Chord"] = {
268271,
268278,
},
["Wracking Bolt Ping"] = {
268272,
},
["Deep Smash"] = {
268273,
268276,
268279,
},
["Throw Rotten Food"] = {
268274,
},
["Strength of Purity"] = {
268286,
},
["Recovering Dog Tags"] = {
268295,
},
["Bite Quartermaster"] = {
268297,
},
["Start Wave Event"] = {
268302,
},
["Shoo!"] = {
268303,
407808,
445247,
},
["Dropping"] = {
268304,
},
["Discordant Cadenza"] = {
268306,
268307,
268308,
},
["Unending Darkness"] = {
268309,
},
["Galecaller's Boon"] = {
268311,
268314,
281651,
},
["Shifting Guise"] = {
268312,
274305,
},
["Raptor Devour"] = {
268313,
},
["Honey Burst"] = {
268316,
},
["Rip Mind"] = {
268317,
},
["Touch of the Drowned"] = {
268322,
312537,
},
["Flight of the Bumblebees"] = {
268330,
268331,
268333,
268334,
},
["Cosmetic - WAHang01 (With Shackles + Chain) Breakable"] = {
268342,
},
["Crystalline Stasis"] = {
268343,
},
["Azerite Suppression"] = {
268345,
},
["Bounding Retreat"] = {
268346,
269036,
272418,
},
["Tape"] = {
268349,
},
["Fury of the Sea"] = {
268350,
},
["NLC Game Object Test"] = {
268360,
},
["Mining Charge"] = {
268361,
268362,
268363,
268364,
268365,
280454,
418807,
418808,
},
["Flying?"] = {
268372,
},
["Flying is Hard"] = {
268374,
},
["Detect Thoughts"] = {
268375,
},
["Dark Young Summon Cosmetics"] = {
268381,
},
["Tentacle  Summon Cosmetics"] = {
268382,
},
["Ping Dread Captain"] = {
268383,
},
["Abandon Quest: Out Like Flynn"] = {
268384,
},
["Contagious Remnants"] = {
268385,
268387,
},
["Activate Extractor"] = {
268389,
285835,
285853,
},
["Cleanup Water Bucket"] = {
268390,
417331,
},
["Mental Assault"] = {
268391,
296537,
},
["Sandfishing"] = {
268395,
},
["Reverse Cast Ride Vehicle, Seat 3"] = {
268396,
},
["Template Secondary Stat Proc"] = {
268399,
},
["Template Secondary Stat Buff"] = {
268400,
},
["Template Primary Stat Proc"] = {
268401,
},
["Template Primary Stat Buff"] = {
268402,
},
["Ride Landing Craft"] = {
268407,
272323,
},
["Shrinking-Shot Hand Cannon"] = {
268409,
},
["Shrinking-Shot"] = {
268411,
},
["Power Through"] = {
268415,
268417,
473214,
},
["Sand Blaster"] = {
268422,
},
["Landing Craft - Eject"] = {
268425,
},
["Vehicle - Switch to Seat 7"] = {
268426,
},
["Summon Victoria"] = {
268430,
},
["Azerite Fortification"] = {
268435,
270658,
270659,
},
["Stormstriker's Crossbow"] = {
268436,
},
["Impassive Visage"] = {
268437,
270117,
270654,
},
["Beneficial Vibrations"] = {
268439,
},
["Resonating Elemental Heart"] = {
268441,
},
["Range Check Prevention"] = {
268442,
},
["Dread Volley"] = {
268443,
268927,
268928,
268933,
268940,
268944,
273557,
273558,
273560,
273561,
273660,
273661,
273662,
273663,
279568,
281393,
324417,
339162,
},
["Emergency Repair Protocol"] = {
268444,
1214708,
},
["Lingering Blight"] = {
268450,
},
["Wave 1 Start"] = {
268451,
},
["Shrapnel Ping"] = {
268457,
272604,
},
["Thirst for Adventure"] = {
268462,
},
["Thirst for Treasure"] = {
268464,
},
["Possession Bolt"] = {
268465,
268470,
268486,
},
["Thirst for Brew"] = {
268468,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 01"] = {
268471,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 01"] = {
268472,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 02"] = {
268476,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 02"] = {
268477,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 03"] = {
268478,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 03"] = {
268479,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 04"] = {
268480,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 04"] = {
268481,
},
["Summon Escortees"] = {
268482,
},
["Throw Log"] = {
268483,
},
["Equip Mask"] = {
268485,
},
["Ol' Bonebite"] = {
268490,
},
["Volatile Potion"] = {
268494,
284059,
},
["Pickaxe"] = {
268499,
277865,
},
["Viper's Venom"] = {
268501,
268552,
},
["Elder's Stormseed"] = {
268503,
273936,
},
["Tea Time!"] = {
268504,
},
["Galewind Chimes"] = {
268506,
268518,
},
["Bargain For Power"] = {
268507,
268519,
},
["Relic of the Makers"] = {
268508,
268520,
},
["Mud Dive"] = {
268509,
268526,
},
["Siren's Melody"] = {
268512,
268528,
},
["Civil Servant"] = {
268514,
},
["Dread Spore"] = {
268516,
268524,
},
["Troll Intimidator"] = {
268521,
},
["Primalist's Kelpling"] = {
268522,
325687,
},
["Sound Barrier"] = {
268531,
268532,
314323,
314332,
314384,
},
["Want For Nothing"] = {
268533,
268534,
},
["Best In Show"] = {
268535,
268536,
},
["Azerite Empowerment"] = {
268539,
268632,
275507,
275511,
280769,
},
["Bottled Lightning"] = {
268544,
},
["Exposure"] = {
268546,
268547,
347142,
},
["Gryphon's Pride"] = {
268550,
},
["Living Oil Canister"] = {
268553,
},
["Living Oil Cannister"] = {
268554,
},
["Luminous Honey Jar"] = {
268557,
268558,
},
["Rikal's Ritual Beads"] = {
268566,
268567,
},
["Prevent Fleeing"] = {
268582,
},
["Interactable Info"] = {
268585,
},
["Blade Combo"] = {
268586,
268587,
268589,
268590,
268591,
269503,
1303205,
},
["Longstrider"] = {
268594,
270621,
270653,
},
["Bulwark of the Masses"] = {
268595,
270655,
270656,
270657,
309366,
},
["Gemhide"] = {
268596,
270576,
270579,
},
["Vampiric Speed"] = {
268599,
269238,
269239,
270652,
434028,
434029,
},
["Self Reliance"] = {
268600,
270660,
270661,
309352,
},
["Master's Sight"] = {
268602,
268603,
},
["Goblin Catalyzer"] = {
268607,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Potency Manipulator"] = {
268609,
268610,
},
["Bilefang Poison"] = {
268611,
},
["Dozebug Curse"] = {
268612,
},
["Parafly Magic"] = {
268613,
},
["Swell of Voodoo"] = {
268616,
268617,
},
["Heavily Injured"] = {
268618,
},
["Diemetradon Frenzy"] = {
268619,
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
268622,
},
["Shark's Bite"] = {
268623,
268624,
},
["1st Room Occupant Smoke Bomb"] = {
268625,
},
["Summon Driller"] = {
268626,
},
["Red Queen - Room One"] = {
268631,
284585,
},
["2nd Room Occupant Smoke Bomb"] = {
268634,
},
["3rd Room Occupant Smoke Bomb"] = {
268636,
},
["Red Queen - Room Two"] = {
268637,
284587,
},
["Red Queen - Room Three"] = {
268638,
284592,
},
["Combat Check Fail"] = {
268639,
},
["Combat Check"] = {
268640,
},
["Ranishu Swarmshooter"] = {
268642,
269038,
},
["Combat Check Pass"] = {
268644,
},
["Wave 2 Start"] = {
268646,
},
["Ranishu Swarm"] = {
268647,
},
["Flame Light"] = {
268648,
},
["Wrath of Storms"] = {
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
["Burn Canoe"] = {
268666,
},
["Portal to Beyond"] = {
268674,
268685,
},
["Wave 3 Start"] = {
268675,
},
["Sansfishing Pole"] = {
268692,
},
["Zul Reveal"] = {
268693,
268738,
},
["Summon Black Sheep"] = {
268694,
},
["Feed Hyena"] = {
268695,
268802,
},
["Offer Treat"] = {
268696,
354098,
417648,
},
["Cancel Summon: Black Sheep"] = {
268697,
},
["Spawn Gunpowder"] = {
268698,
},
["Hub Tour Conversation 04"] = {
268699,
},
["Furious Quake"] = {
268702,
268704,
},
["Trigger Dive Bomb"] = {
268711,
},
["Bag of Bombs"] = {
268712,
268713,
271171,
},
["Ride Jamboya's Boat"] = {
268716,
268881,
},
["NOT USED"] = {
268719,
272714,
276704,
276706,
306207,
319936,
319939,
323410,
325023,
327888,
327890,
327892,
327894,
330020,
330061,
330074,
332167,
333908,
339972,
340112,
340116,
423037,
438768,
460616,
},
["Jamboya's Boat"] = {
268720,
},
["Seat 1 Jamboya's Boat"] = {
268726,
268729,
},
["Summon First Mate Jamboya Guardian"] = {
268731,
},
["Send Event - Pirates Swim to Boat"] = {
268733,
},
["Horde Attack"] = {
268750,
275098,
},
["Despawn Victoria"] = {
268751,
},
["Dead Ahead"] = {
268756,
268758,
268769,
},
["Conversation: Enter Harbormaster's Office"] = {
268759,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Whirling Torrent"] = {
268768,
268779,
},
["Jump off Ship"] = {
268770,
},
["Dread Captain's Spyglass"] = {
268771,
},
["Despawn Victoria & Taelia"] = {
268773,
},
["Unstable Ordnance"] = {
268774,
268963,
268976,
268986,
268995,
269015,
},
["Amani Battle Armor"] = {
268776,
},
["Portal: Hall of Communion"] = {
268780,
},
["Scooping"] = {
268782,
},
["Eject Captain From Ship"] = {
268784,
},
["Transmute: Enemy to Goo"] = {
268791,
268797,
},
["Launch  Spear"] = {
268794,
},
["Carry Grain Sack"] = {
268799,
279563,
1232067,
},
["Sharp Fang"] = {
268803,
268816,
},
["Spiritual Hammer"] = {
268807,
268809,
268813,
268825,
},
["Unstable Mutation"] = {
268810,
408788,
409876,
},
["Drustvar Dungeon WQ Controller"] = {
268814,
},
["Azerite-Enriched Blood"] = {
268815,
},
["Azerite Channel"] = {
268817,
},
["Quick Slash"] = {
268818,
},
["Fearful Aura"] = {
268819,
},
["Waycrest Manor - WQ Conversation 01 (Alliance)"] = {
268823,
},
["Waycrest Manor - WQ Conversation 02 (Alliance)"] = {
268824,
},
["Rejuvenating Breath"] = {
268826,
268848,
269498,
},
["Waycrest Manor - WQ Conversation 03 (Alliance)"] = {
268827,
},
["Blood of My Enemies"] = {
268828,
268836,
},
["Waycrest Manor - WQ Conversation 01 (Horde)"] = {
268829,
},
["Collecting Milk"] = {
268830,
276716,
},
["Waycrest Manor - WQ Conversation 02 (Horde)"] = {
268832,
},
["Conversation: Cyrus Scene"] = {
268834,
},
["Waycrest Manor - WQ Conversation 03 (Horde)"] = {
268835,
},
["Dark Ailment"] = {
268837,
},
["Dynamite Backpack"] = {
268838,
},
["Milked"] = {
268840,
},
["Temp Phase Aura (DNT)"] = {
268841,
},
["Wrong Goat!"] = {
268845,
},
["Echo Blade"] = {
268846,
473261,
},
["Despawn Taelia"] = {
268847,
},
["Versatile Navigation"] = {
268852,
268854,
268855,
268856,
268878,
268879,
},
["Corrupted Blood Clone"] = {
268853,
268871,
268875,
279675,
279694,
},
["Swift Wing"] = {
268857,
268873,
},
["Waycrest Manor - WQ Conversation 03 Outro (Horde)"] = {
268859,
},
["Waycrest Manor - WQ Conversation 03 Outro (Alliance)"] = {
268860,
},
["Visual Test Dummy"] = {
268862,
},
["Waycrest Manor - WQ Conversation 02 Outro (Horde)"] = {
268864,
},
["Force Cannon"] = {
268865,
268872,
},
["Waycrest Manor - WQ Conversation 02 Outro (Alliance)"] = {
268866,
},
["Ping Jamboya Guardian"] = {
268868,
},
["Waycrest Manor - WQ Conversation 01 Outro (Horde)"] = {
268869,
},
["Waycrest Manor - WQ Conversation 01 Outro (Alliance)"] = {
268870,
},
["Bridge FX"] = {
268874,
},
["Bridge"] = {
268876,
},
["Stimulated Mind"] = {
268880,
},
["Jamboya's Treasure (On Boat)"] = {
268882,
},
["Flute Playing"] = {
268883,
268885,
333270,
409872,
},
["Bone Chilling Roar"] = {
268886,
},
["Quick Navigation"] = {
268887,
268888,
268893,
268894,
268895,
268897,
},
["Marie's Package Collected"] = {
268889,
},
["Masterful Navigation"] = {
268898,
268899,
268900,
268901,
268902,
268903,
},
["Deadly Navigation"] = {
268904,
268905,
268906,
268907,
268908,
268909,
},
["Stalwart Navigation"] = {
268910,
268911,
268912,
268913,
268914,
268915,
},
["Summon First Mate Jamboya"] = {
268920,
274170,
},
["Pick Up Treasure"] = {
268929,
},
["Quaking Leap"] = {
268932,
268936,
390826,
392087,
392088,
435454,
435455,
435461,
435510,
435511,
435512,
435729,
435731,
435733,
435757,
435758,
435762,
1303323,
1303324,
1303325,
1303326,
1303327,
1303328,
},
["First Mate Jamboya Spawn - Treasure Check"] = {
268937,
},
["Quartermaster Tulmac Spawn - Treasure Check"] = {
268939,
},
["Jukanga the Snitch Spawn - Treasure Check"] = {
268941,
},
["Gunner Bosanya Spawn - Treasure Check"] = {
268943,
},
["Summon Quartermaster Tulmac"] = {
268946,
274181,
},
["Defend Rear"] = {
268947,
},
["Summon Gunner Bosanya"] = {
268957,
274185,
},
["Summon Jukanga the Snitch"] = {
268961,
274183,
},
["Planting Seeds"] = {
268962,
398599,
418615,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Tidespray Linen Net"] = {
268965,
268982,
},
["Hooked Deep Sea Net"] = {
268966,
268983,
},
["Earthen Claw"] = {
268967,
268970,
268974,
},
["Carry Gold Nugget (Large) - Anim Kit Upper Body"] = {
268968,
},
["Soulreaping Totem Periodic"] = {
268977,
269074,
},
["Soulreaping Totem"] = {
268980,
269060,
269084,
},
["Cannon Sequence"] = {
268981,
286326,
286387,
},
["Meatification Potion"] = {
268985,
},
["Camp Lastwind Entrance"] = {
268992,
},
["Skeletons Join Vulpera"] = {
268997,
},
["Kindled Soul"] = {
268998,
},
["Balefire Branch"] = {
268999,
},
["Defend Left"] = {
269000,
},
["Defend Right"] = {
269004,
},
["Controlling Cannon"] = {
269008,
},
["Electric Crowd Prod"] = {
269009,
},
["Shocked Wave"] = {
269011,
},
["Summon Meat"] = {
269013,
269018,
269019,
269020,
269024,
269025,
269026,
269027,
},
["Defend Active Aura"] = {
269016,
},
["Crystallized Honey"] = {
269017,
},
["Waken the Void"] = {
269021,
269094,
269095,
269097,
},
["Raptor Spawn Splash"] = {
269023,
},
["Cyrus Guardian Aura"] = {
269028,
},
["Clear the Deck"] = {
269029,
281579,
},
["Genn Guardian Aura"] = {
269030,
},
["Heavy Ordnance"] = {
269040,
273322,
273710,
273715,
273716,
273718,
273720,
273721,
277965,
280933,
280934,
441960,
441990,
442362,
442421,
442440,
442452,
442531,
464212,
},
["Player Clone"] = {
269041,
269042,
361669,
},
["Claimed"] = {
269043,
269626,
272575,
273024,
},
["Experimental Concoction"] = {
269045,
376193,
},
["Blazing Toss"] = {
269047,
269048,
269052,
269053,
269061,
269070,
},
["Sand Explosion"] = {
269049,
296432,
},
["Find Cyrus Objective Complete"] = {
269054,
},
["Dazar Pre-fight Visual"] = {
269055,
},
["Zul Shadowform"] = {
269058,
},
["Jamboya's Treasure (On Land)"] = {
269059,
},
["Monelite Skeleton Key"] = {
269062,
269064,
},
["Scroll of Unlocking"] = {
269063,
269065,
280493,
},
["Gold-Dipped Mummy"] = {
269066,
},
["Bomb-samdi Mojo Bomb"] = {
269068,
269069,
},
["Spirit Mummy"] = {
269071,
269075,
},
["Viq'Goth's Wrath"] = {
269073,
277527,
277528,
277529,
277534,
277535,
},
["Zul->Dazar Shadow Channel"] = {
269077,
},
["Enlisted"] = {
269083,
282559,
289954,
},
["Void Lash Missile"] = {
269098,
},
["Rod of Tides"] = {
269101,
269102,
269277,
269307,
276701,
278788,
},
["Explosive Void"] = {
269104,
314612,
},
["Quest Bang - Zone Choice Map"] = {
269105,
274053,
1235365,
},
["Scouting Map - Choice Complete"] = {
269106,
},
["Kick Nest"] = {
269109,
367358,
367407,
367408,
367409,
},
["Orb of Corruption Soak Visual"] = {
269113,
269114,
269117,
},
["Cosmetic Missile Transform (Lady Waycrest)"] = {
269118,
},
["Miniaturized Plasma Shield"] = {
269120,
},
["Cosmetic Beguiled"] = {
269121,
},
["Belt Enchant: Miniaturized Plasma Shield"] = {
269123,
269126,
},
["Throw Pickaxe"] = {
269125,
269127,
460288,
460289,
460290,
},
["Cosmetic Beguiling Villager Channel"] = {
269128,
},
["Accumulated Charge"] = {
269129,
1215774,
},
["Ancient Mindbender"] = {
269131,
269309,
},
["Bonebeak Egg Trigger"] = {
269141,
},
["Adam's Clone Test"] = {
269147,
},
["Call of the Stromgarde Fallen"] = {
269148,
269152,
269161,
269165,
269166,
269167,
269171,
269173,
269280,
269283,
269284,
269285,
269286,
269287,
269288,
269322,
},
["Carry Hay Bale"] = {
269149,
},
["Cosmetic - Lloyd with Leonard"] = {
269150,
},
["Cosmetic Witch Frog Usage"] = {
269151,
},
["Travel to Vol'dun"] = {
269154,
273827,
},
["Fire Puddle"] = {
269155,
269402,
},
["Rope Sea Mine"] = {
269156,
},
["Zul Animate State"] = {
269157,
},
["Summon Slide Bunny"] = {
269160,
},
["Jagged Hew"] = {
269169,
293089,
},
["Cosmetic - Osprey Take-Off"] = {
269175,
},
["Ping Eggs"] = {
269178,
},
["Portal Effect: Zuldazar"] = {
269181,
271203,
292890,
},
["Titan Translocator"] = {
269183,
295439,
318381,
318384,
},
["Holographic Horror Projector"] = {
269186,
},
["Client Scene: A Nation Divided"] = {
269191,
},
["Summon Grunt"] = {
269197,
},
["Summon Axe Thrower"] = {
269198,
},
["Summon Shaman"] = {
269199,
278964,
},
["Summon Wolf Raider"] = {
269200,
},
["Create Beetle"] = {
269202,
},
["Fire Sprayer"] = {
269206,
269486,
},
["Cosmetic Cut Up"] = {
269213,
},
["Abandon - 51170"] = {
269215,
},
["Cosmetic Cooking Fire"] = {
269216,
},
["Feed Rakataka"] = {
269219,
269223,
},
["Summon Gallywix"] = {
269224,
},
["Smoldering Star Moss"] = {
269229,
271196,
},
["Hunting Leap"] = {
269230,
269231,
269232,
270500,
270502,
270503,
277802,
277804,
277805,
1303039,
1303155,
1310473,
1314883,
1314884,
1314885,
},
["Imbue Lightning"] = {
269234,
269237,
},
["Rowing (Right)"] = {
269236,
269240,
},
["Surrender to the Void"] = {
269242,
1261423,
1261442,
},
["Righteous Bastion"] = {
269245,
},
["Andre Zaren"] = {
269263,
},
["Andre Zaren Cancel"] = {
269264,
},
["Vantus Rune: Taloc"] = {
269268,
269276,
},
["Vantus Rune: MOTHER"] = {
269269,
269405,
},
["Vantus Rune: Zek'voz"] = {
269270,
269407,
},
["Vantus Rune: Fetid Devourer"] = {
269271,
269408,
},
["Vantus Rune: Vectis"] = {
269272,
269409,
},
["Vantus Rune: Zul"] = {
269273,
269411,
},
["Vantus Rune: Mythrax"] = {
269274,
269412,
},
["Vantus Rune: G'huun"] = {
269275,
269413,
},
["Disciple of the Vol'zith"] = {
269289,
},
["Caught in a Bear Trap"] = {
269290,
},
["Blood Visages"] = {
269291,
269292,
},
["Cosmetic - Trap Armed"] = {
269294,
},
["Shared Event"] = {
269296,
},
["Swashbuckler"] = {
269297,
438036,
},
["Oil Spray"] = {
269304,
269306,
331140,
331143,
331158,
331159,
},
["Contaminant"] = {
269308,
270627,
},
["Keula's Farewell"] = {
269311,
},
["Final Blast"] = {
269313,
269314,
269315,
},
["Horse"] = {
269316,
},
["Summon Riding Wolf"] = {
269317,
},
["Covered in Oil"] = {
269319,
292860,
346523,
},
["Flight to Altar of Rot"] = {
269323,
},
["Quest Credit AOE Backup"] = {
269326,
269327,
},
["Water  Channel"] = {
269329,
},
["Harvesting Timber"] = {
269331,
},
["Summon Treant"] = {
269333,
},
["Doug Test - Client Scene Test"] = {
269337,
},
["Cancel - Keula's Helper"] = {
269339,
},
["Dissolving Spittle"] = {
269340,
},
["Seize the Initiative"] = {
269343,
},
["Summon Trike"] = {
269348,
},
["Summon All"] = {
269350,
},
["Brazier"] = {
269353,
},
["Trike Guardian Aura"] = {
269354,
},
["Eitrigg Guardian Aura"] = {
269356,
},
["Gallywix Guardian Aura"] = {
269358,
},
["Acid Breath Death"] = {
269359,
},
["Floor FX"] = {
269362,
269363,
},
["Cosmetic Rotten Feast"] = {
269364,
},
["Devour Feast"] = {
269367,
},
["Deathly Roar"] = {
269369,
334708,
},
["Knife Juggling"] = {
269370,
},
["Feast Pings Raal"] = {
269371,
},
["Witch Boss Dead Phase Exclusion Aura Cancel"] = {
269374,
},
["Witch Boss Dead Phase Exclusion Aura"] = {
269375,
},
["Spike Pattern Controller"] = {
269377,
},
["Long Night"] = {
269379,
269380,
270611,
389781,
},
["Bridge Creation FX"] = {
269388,
},
["Covered in Flames"] = {
269397,
390914,
},
["Carrying Feast"] = {
269398,
},
["Yawning Gate"] = {
269399,
269419,
},
["Place Feast"] = {
269400,
},
["Manning a Cannon"] = {
269403,
283765,
},
["Feast Ping Revelers"] = {
269404,
},
["Cleanup Event"] = {
269410,
},
["Steam Hiss"] = {
269417,
},
["Purge Corrupted"] = {
269418,
},
["Honorable Combatant's Plate Gauntlets"] = {
269421,
269422,
269423,
},
["Honorable Combatant's Plate Boots"] = {
269424,
269425,
269426,
},
["Vacuum Swirl"] = {
269427,
},
["Fire Puddle - UNUSED"] = {
269428,
},
["Gryphon Ride Periodic Energize Trigger"] = {
269436,
},
["Gryphon Grip Periodic Controller Aura"] = {
269437,
},
["Gryphon Ride Grip Aura"] = {
269438,
},
["Fire Starter"] = {
269440,
309983,
},
["Eye of Sethraliss"] = {
269443,
1225647,
1225650,
1225651,
},
["Honorable Combatant's Plate Greaves"] = {
269444,
269446,
269447,
},
["Gryphon Buck"] = {
269445,
},
["Honorable Combatant's Plate Waistguard"] = {
269448,
269449,
269450,
},
["Honorable Combatant's Plate Armguards"] = {
269451,
269452,
269453,
},
["Collect Power Matrix"] = {
269455,
},
["Honorable Combatant's Shield"] = {
269458,
269459,
269460,
},
["Honorable Combatant's Cutlass"] = {
269464,
269465,
269466,
},
["Honorable Combatant's Deckpounder"] = {
269470,
269471,
269472,
},
["Honorable Combatant's Shanker"] = {
269476,
269477,
269478,
},
["Honorable Combatant's Polearm"] = {
269479,
269480,
269481,
},
["Flutterby Catcher"] = {
269482,
277376,
277396,
277402,
277433,
278562,
},
["Hearth"] = {
269483,
},
["Polymorph: Plant"] = {
269485,
271013,
},
["Bronc Buster"] = {
269491,
},
["Pull the Reins"] = {
269492,
368621,
},
["Cannon Destroyed"] = {
269494,
},
["Jungle Web Victim Freed"] = {
269499,
},
["Conversation and Summons"] = {
269500,
},
["Volatile Rat"] = {
269501,
},
["Honorable Combatant's Leather Treads"] = {
269516,
269517,
269518,
},
["Honorable Combatant's Leather Gauntlets"] = {
269519,
269520,
269521,
},
["Honorable Combatant's Leather Leggings"] = {
269522,
269523,
269524,
},
["Honorable Combatant's Leather Waistguard"] = {
269525,
269526,
269527,
},
["Honorable Combatant's Leather Armguards"] = {
269528,
269529,
269530,
},
["Honorable Combatant's Mail Treads"] = {
269531,
269532,
269533,
},
["Honorable Combatant's Mail Gauntlets"] = {
269534,
269535,
269536,
},
["Honorable Combatant's Mail Leggings"] = {
269537,
269538,
269539,
},
["Honorable Combatant's Mail Waistguard"] = {
269540,
269541,
269542,
},
["Honorable Combatant's Mail Armguards"] = {
269543,
269544,
269545,
},
["Honorable Combatant's Bow"] = {
269552,
269553,
269554,
},
["Torment of Torments"] = {
269555,
},
["Shout out"] = {
269557,
},
["Feathery Spellthread"] = {
269558,
279184,
},
["Discreet Spellthread"] = {
269559,
279183,
},
["Landmine Explosion"] = {
269560,
306209,
313667,
390578,
},
["Bindings of Fate"] = {
269561,
270649,
270650,
},
["Teleport to Gorak Tul"] = {
269562,
},
["Dazar Health Percentages"] = {
269563,
},
["War Trike"] = {
269564,
269868,
},
["Healing Way"] = {
269567,
},
["Striker's Grace"] = {
269570,
},
["Drink Kul Tiran Cup"] = {
269572,
281876,
},
["Teleport to Organ Room"] = {
269573,
},
["Abandon Q:51229"] = {
269574,
},
["Summon Dark Iron Elementalist"] = {
269575,
},
["Anchors Aweigh!"] = {
269580,
},
["Kill Credit: Report to Anduin"] = {
269581,
},
["Placeholder: Vision of Sailor's Memory"] = {
269582,
},
["Summon Goblin"] = {
269584,
},
["Grub Stomp"] = {
269586,
269589,
274726,
274727,
},
["Repair Parts"] = {
269588,
269948,
},
["Meteoric Flare"] = {
269590,
269594,
270647,
},
["Honorable Combatant's Satin Cloak"] = {
269596,
269597,
269598,
},
["Honorable Combatant's Satin Boots"] = {
269599,
269600,
269601,
},
["Honorable Combatant's Satin Mittens"] = {
269602,
269603,
269604,
},
["Honorable Combatant's Satin Pants"] = {
269605,
269606,
269607,
},
["Honorable Combatant's Satin Belt"] = {
269608,
269609,
269610,
},
["Honorable Combatant's Satin Bracers"] = {
269611,
269612,
269613,
},
["Wind's Redemption Abandoned"] = {
269614,
},
["Hexing"] = {
269615,
},
["Zul Summon Visual"] = {
269619,
269623,
},
["Pick Onion"] = {
269620,
},
["Invigorating Brew"] = {
269621,
269622,
270639,
},
["Azerite Blast"] = {
269630,
269631,
272032,
272033,
272343,
272735,
272736,
274734,
281441,
281442,
281451,
281458,
281459,
282694,
283211,
283362,
283363,
283367,
283384,
283405,
298207,
},
["Twisted Polymorph"] = {
269643,
269645,
},
["Weighing Anchor"] = {
269646,
},
["Tell Cleardawn and Webb to go into the Woods"] = {
269653,
},
["Fresh Cookies"] = {
269654,
270676,
},
["Pathogen Bomb"] = {
269676,
},
["Crack"] = {
269677,
270539,
},
["Azerite - Poor Loot"] = {
269685,
283255,
},
["Player Force Cast - Azerite Poor Loot"] = {
269687,
270333,
},
["Rain of Toads"] = {
269688,
269689,
1257155,
1257156,
1257158,
1257160,
},
["Mind Thrall"] = {
269691,
273401,
},
["Fatal Link"] = {
269692,
},
["Azerite - Rare Loot"] = {
269694,
},
["Azerite - Poor Loot, Current Target"] = {
269695,
},
["Azerite - Uncommon Loot"] = {
269697,
},
["Oil Alert"] = {
269699,
},
["Ping Golems"] = {
269705,
281046,
281047,
},
["Stonestorm"] = {
269706,
269711,
},
["Azerite - Common Loot, Current Target"] = {
269707,
},
["\"Magic\" Dust"] = {
269708,
},
["Azerite - Uncommon Loot, Current Target"] = {
269709,
},
["Azerite - Rare Loot, Current Target"] = {
269710,
},
["Basement Sanctuary"] = {
269714,
},
["Honorable Combatant's Sorcerous Scepter"] = {
269715,
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269717,
269718,
},
["Honorable Combatant's Discombobulator"] = {
269724,
269725,
269726,
},
["Honorable Combatant's Stormsteel Destroyer"] = {
269727,
269728,
269729,
},
["Teleport to Drustvar"] = {
269730,
},
["Honorable Combatant's Intuitive Staff"] = {
269734,
269735,
269736,
},
["Alpha Predator"] = {
269737,
},
["Event - Spawn Villagers"] = {
269738,
},
["Honorable Combatant's Etched Vessel"] = {
269740,
269741,
269742,
},
["Cleaning"] = {
269743,
303509,
355046,
404056,
406949,
406951,
419747,
420363,
430976,
445071,
446761,
467219,
1271602,
},
["Summon Bees!"] = {
269749,
},
["Aromatic Pollen - Dummy Kill Credit"] = {
269750,
},
["Oily Pickup"] = {
269758,
},
["Chilling Flurry"] = {
269763,
269764,
269768,
},
["Summon Samuel Williams"] = {
269765,
272447,
},
["Armed Escort"] = {
269772,
},
["Teleport Off Ship"] = {
269775,
281460,
},
["Infesting Injection"] = {
269780,
},
["Kaja'mite Boost"] = {
269783,
},
["Blood Wave"] = {
269796,
274040,
274050,
274206,
462268,
1225117,
1225146,
1225156,
1226527,
},
["Soul-Piercing Gaze"] = {
269797,
269798,
278665,
278795,
},
["Blighted Rouse"] = {
269800,
},
["Oily Sandbill Piper"] = {
269801,
},
["No Wildfire Cooldown"] = {
269802,
},
["No Wildfire Cooldown Proc Trigger"] = {
269804,
},
["Explosive Corruption"] = {
269805,
272504,
272505,
272506,
272508,
274262,
277082,
277083,
277088,
},
["Fungal Infection"] = {
269806,
269809,
269830,
446405,
446406,
1258406,
},
["Leave for Lordaeron Queue"] = {
269807,
},
["Portal: Siege of Lordaeron"] = {
269811,
},
["Wicker Army Client Scene Aura"] = {
269812,
},
["Cancel Grip Checker"] = {
269814,
},
["Turtle Bubble"] = {
269815,
270826,
},
["Thunderous Smash"] = {
269816,
},
["Azerite Empowerment - Finish"] = {
269818,
},
["Periodic Vomit"] = {
269819,
},
["Player Force Cast - Azerite Poor Loot, Demon Creator"] = {
269820,
},
["Azerite - Poor Loot from Empowerment"] = {
269821,
},
["Blast Potion"] = {
269825,
},
["Conversation: Nisha's Bargain"] = {
269826,
},
["Teleport: Thalyssra"] = {
269829,
276290,
},
["Toxic Sludge"] = {
269831,
458835,
},
["Shadowburst Skeleton"] = {
269832,
},
["Cancel Grip Bar"] = {
269835,
},
["Darting Shank"] = {
269837,
},
["Cookie Quest Started"] = {
269839,
},
["Hold Cookies"] = {
269841,
},
["Hardened Iron"] = {
269851,
},
["Blessing of the Deep"] = {
269854,
},
["Scrap Helper (DO NOT DISPLAY)"] = {
269857,
},
["Scrapper Attunement"] = {
269858,
},
["Teleport to Jaina"] = {
269865,
288627,
},
["Summon Wicker Dog"] = {
269867,
},
["Cosmetic - Vulpera Mining"] = {
269870,
},
["Poison Spores"] = {
269871,
269879,
269894,
},
["Modify Keystone: Time Trial 3"] = {
269873,
},
["Modify Keystone: Time Trial 2"] = {
269874,
},
["Modify Keystone: Time Trial 1"] = {
269875,
},
["Set Keystone Map: Neltharion's Lair"] = {
269876,
},
["Azerite Empowerment - Finish, Cosmetic Only"] = {
269877,
},
["Frigid Spores"] = {
269878,
269881,
269892,
},
["Overpowering Strike"] = {
269882,
274511,
},
["Unbound Power of Zem'lan"] = {
269883,
269884,
},
["Residual Viciousness"] = {
269885,
269886,
},
["Boiling Time"] = {
269887,
269888,
},
["Flailing Punch"] = {
269890,
},
["Spore Cast Picker"] = {
269895,
},
["Embryonic Vigor"] = {
269896,
},
["Rotten Bolt"] = {
269897,
273514,
339934,
414945,
1221970,
},
["Nourishing Roots"] = {
269902,
},
["Polymorph Beam"] = {
269903,
},
["One with the Sea"] = {
269904,
},
["Zul Trash Event State"] = {
269905,
},
["Fungal Bloom"] = {
269906,
287543,
287545,
287546,
287549,
317501,
317502,
320156,
320164,
320254,
339935,
415250,
415251,
415297,
415368,
415369,
1221637,
1222473,
1271870,
},
["Decaying Mushroom"] = {
269909,
269913,
269915,
},
["Frozen Keekers"] = {
269910,
269912,
},
["Drink Warm Milk"] = {
269920,
270466,
},
["Vertical Displacement"] = {
269925,
276722,
},
["Vigilant Defense"] = {
269928,
1257546,
},
["MOTHER's Mayhem"] = {
269929,
280982,
},
["Summon Direflame Elemental"] = {
269930,
},
["Gust Slash"] = {
269931,
269932,
1296541,
},
["Brennadam Square Phasing"] = {
269933,
},
["Bound by Shadow"] = {
269935,
273432,
},
["Direflame"] = {
269939,
269940,
},
["Fish on a Stick"] = {
269944,
},
["Ping Hartman"] = {
269946,
},
["Send General Trigger 90"] = {
269953,
270109,
},
["Guise of Horror"] = {
269957,
273433,
},
["Hut A Credit"] = {
269959,
},
["Hut B Credit"] = {
269961,
},
["Hut C Credit"] = {
269962,
},
["Hut D Credit"] = {
269963,
},
["Hut E Credit"] = {
269964,
},
["Pit of Despair"] = {
269965,
273434,
276031,
},
["Assemble Telescope"] = {
269971,
},
["Hex Volley"] = {
269972,
},
["Gripping Repair Parts"] = {
269974,
},
["Destroy Boat Ping"] = {
269982,
},
["Release Repair Parts"] = {
269983,
},
["Kyanite-Laser Embiggener"] = {
269985,
269987,
269989,
269991,
269992,
},
["Standing"] = {
269988,
269990,
},
["Gripping Cannon"] = {
269993,
},
["Release Cannon"] = {
269995,
269997,
},
["Suppression Slam"] = {
270002,
270003,
},
["Fixate on Kisha"] = {
270004,
},
["Sea Stalk Stem"] = {
270011,
},
["Defense Barrage"] = {
270012,
282755,
288753,
},
["Teleport to Zuldazar"] = {
270014,
275049,
279510,
285575,
1321389,
},
["Dust Devils"] = {
270015,
270018,
},
["Released Inihibitors"] = {
270016,
},
["Enforcing Strike"] = {
270017,
},
["Combustion Scroll"] = {
270019,
},
["Flour Bomb"] = {
270020,
},
["Ice Eruption"] = {
270023,
},
["Psionic Pulse"] = {
270024,
426905,
},
["Witch FX"] = {
270027,
270401,
},
["Beat the Drum"] = {
270031,
270077,
270082,
270093,
270095,
270096,
270097,
270098,
270102,
270105,
270106,
270134,
},
["Spark Trail"] = {
270039,
1222936,
},
["Trampling Leap"] = {
270040,
270043,
275374,
275375,
},
["Summon Spark Bunny"] = {
270041,
},
["Abandon Quest: Lady Katherine's Court"] = {
270046,
},
["Cannon Count"] = {
270048,
},
["Summon Abomination"] = {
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
},
["AI Cast - Give Shield"] = {
270055,
},
["Battle-Scarred Augmentation"] = {
270058,
317065,
},
["Has Shield"] = {
270060,
},
["Hidden Blades"] = {
270061,
270070,
280718,
},
["Kill Credit: Helmet Found"] = {
270072,
},
["Kill Credit: Banner Found"] = {
270074,
},
["Kill Credit: Shield Found"] = {
270076,
},
["Wake Up in Tol Dagor"] = {
270081,
281057,
281332,
},
["Jagged Axes"] = {
270084,
},
["Right-Click"] = {
270101,
},
["Rotting Spore Spawn"] = {
270104,
},
["Rotting Spore Fixate"] = {
270107,
},
["Rotting Spore"] = {
270108,
},
["Cosmetic - SitMed and Drink Breakable (Zandalari Bottle)"] = {
270114,
},
["Dead Ringer Cooldown"] = {
270115,
},
["Rotting  Death"] = {
270116,
},
["Smarter than Average"] = {
270118,
},
["Rummage"] = {
270119,
473996,
473997,
},
["Off with their head!"] = {
270124,
},
["Leaden Blast"] = {
270125,
},
["Heavy Backhand"] = {
270132,
271448,
277295,
},
["Overwhelming Charge"] = {
270137,
},
["Keen Eye"] = {
270143,
},
["General PVP Damaged Aura"] = {
270144,
},
["Ping Raven"] = {
270147,
},
["Dread Growth"] = {
270148,
},
["Door FX"] = {
270154,
},
["Withering Heart"] = {
270157,
272468,
},
["Soul Pillar"] = {
270158,
270159,
},
["Unpack Rats"] = {
270163,
},
["The Siren's Call: Teleport 1"] = {
270164,
},
["Summon Ravenous Grouper"] = {
270172,
},
["Umbral Blast"] = {
270173,
316578,
340519,
340524,
340526,
340527,
340750,
},
["The Siren's Call: Play Scene"] = {
270175,
280060,
},
["Magni Teleport In"] = {
270180,
},
["Fire Ignitor"] = {
270188,
},
["One Hundred Strikes"] = {
270190,
270191,
},
["Portal Effect: Silithus"] = {
270192,
278490,
},
["Portal: Silithus"] = {
270193,
305296,
},
["Gale Eruption"] = {
270194,
},
["Bubble Totem"] = {
270195,
270366,
297723,
297742,
297902,
},
["Elemental Bindings"] = {
270196,
297713,
},
["GG-118 Micro-Jetpack"] = {
270198,
296420,
296426,
},
["Wind Force"] = {
270203,
},
["Miniaturizer"] = {
270209,
428792,
},
["Fear of Rats"] = {
270211,
},
["No NPC Damage Below 75%"] = {
270214,
},
["No NPC Damage Below 50%"] = {
270216,
},
["No NPC Damage Below 25%"] = {
270217,
1299008,
},
["Blood Dissolve"] = {
270218,
281563,
},
["Double Jab"] = {
270219,
270220,
},
["No NPC Damage Below 5%"] = {
270221,
281961,
},
["Shadows of Death"] = {
270223,
},
["Blood Ravager"] = {
270225,
270321,
270326,
270337,
307521,
307523,
307526,
},
["Trigger Conversation Bunny"] = {
270226,
},
["Ping Nisha"] = {
270228,
},
["Ride Wagon"] = {
270229,
319356,
375603,
1235621,
},
["Magni Communication"] = {
270230,
},
["Vile Ward"] = {
270235,
270236,
298020,
},
["Desummon Sam Williams"] = {
270240,
},
["Desummon Taelia"] = {
270242,
},
["Desummon Brother Pike"] = {
270243,
},
["Shadowrend"] = {
270244,
},
["Riding a Drill"] = {
270268,
},
["Deployable Attire Rearranger Cosmetic"] = {
270274,
},
["Conversation: Friends in Strange Places"] = {
270275,
},
["Purification Beam"] = {
270284,
270289,
},
["Blighted Ground"] = {
270286,
270287,
},
["Blood Storm"] = {
270288,
270290,
1330867,
1331075,
},
["Witch Ground FX"] = {
270291,
},
["Purification Strike"] = {
270293,
},
["Stabbed, Ghostly"] = {
270294,
},
["Interdimensional Companion Repository Cosmetic"] = {
270307,
},
["Summon Holographic Bear"] = {
270309,
},
["Stand Loop"] = {
270311,
},
["Azerite Missile"] = {
270313,
},
["Azerite Precast"] = {
270314,
},
["Quill Rain"] = {
270316,
270435,
},
["Summon Sea Mine"] = {
270317,
270319,
},
["Pheromone Bomb"] = {
270323,
270327,
270329,
270332,
271015,
},
["Snake Eater"] = {
270324,
1287653,
1287677,
1287680,
1287681,
},
["Lingering Azerite Credit"] = {
270328,
},
["Summon Holographic Cat"] = {
270344,
},
["Summon Holographic Wolf"] = {
270345,
},
["Summon Holographic Raptor"] = {
270346,
},
["Summon Holographic Chicken Mech"] = {
270347,
},
["Destroy Dead Ringer"] = {
270350,
},
["Akunda's Bite Shock"] = {
270357,
},
["Distancing Strike"] = {
270358,
270359,
},
["Swing Drill"] = {
270364,
},
["Scorching Force"] = {
270367,
},
["Fiery Punch"] = {
270371,
},
["Pineapple Pizza"] = {
270372,
},
["Goblin Grinder"] = {
270375,
270376,
},
["Sundering Strike"] = {
270378,
307577,
316859,
372158,
376429,
377900,
390548,
390718,
390720,
390721,
390724,
411439,
},
["Whirling Pick"] = {
270379,
271441,
},
["Zul Pre Boss 2 Convo"] = {
270382,
},
["Summon Ai'twen"] = {
270384,
270389,
},
["Lightcrystal"] = {
270387,
270390,
297224,
297227,
297259,
},
["Summon Ai'twen, Reset"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Thornberry"] = {
270394,
270395,
},
["Prisoner Wagon Visual"] = {
270396,
},
["Spirit Waters"] = {
270397,
270398,
297862,
297873,
297903,
},
["Unleashed Roots"] = {
270399,
297595,
},
["Amber Vial"] = {
270402,
270403,
},
["Bladed Leaves"] = {
270404,
},
["Dark Mirror"] = {
270413,
},
["Arcane Mirror"] = {
270417,
},
["Fire Grenade"] = {
270418,
270423,
},
["Stone Shot"] = {
270419,
},
["Temple Defense Started"] = {
270420,
},
["On Land"] = {
270426,
},
["Death Phase"] = {
270429,
297169,
},
["Summon Thrasher"] = {
270432,
270433,
},
["Explosive Mixture"] = {
270439,
271844,
},
["Winter's Kiss - Quest Kill Credit"] = {
270441,
},
["Nourishing Mixture"] = {
270442,
277288,
},
["Corrupting Bite"] = {
270443,
270454,
},
["Kill Credit: Speak to James"] = {
270446,
},
["Growing Corruption"] = {
270447,
},
["Inquisitor's Strike"] = {
270448,
},
["Plasma Discharge"] = {
270449,
271222,
271224,
271225,
278887,
278888,
278889,
},
["Dread Cleave"] = {
270451,
278935,
},
["Hag Channel Omni"] = {
270452,
},
["Rending Thrust"] = {
270458,
},
["Stone Eruption"] = {
270460,
273772,
273773,
273774,
369368,
377394,
387045,
},
["Seismic Force"] = {
270461,
375011,
375015,
378053,
378058,
},
["Rimed Fangs"] = {
270465,
},
["Frosty Howl"] = {
270467,
275040,
},
["Decrepit Touch"] = {
270469,
},
["Zul'jin Statue Spell"] = {
270470,
},
["Summon Footman"] = {
270472,
},
["Serrated Arrows"] = {
270473,
418009,
},
["Spirit Missile"] = {
270475,
270476,
1214659,
1214661,
1214671,
1214788,
1214824,
1214825,
1214856,
1214858,
1214859,
1214881,
1214888,
1214901,
1214978,
1214979,
1214981,
1214982,
1215035,
1215038,
1219156,
1219159,
1219160,
1219168,
1219169,
1219170,
},
["Warbanner"] = {
270477,
},
["Mighty Strike"] = {
270478,
},
["Demonfire"] = {
270481,
1232612,
1232640,
1232641,
1232701,
1232704,
},
["Violent Lunge"] = {
270482,
270485,
},
["Serrated Steel"] = {
270486,
},
["Severing Blade"] = {
270487,
},
["Dead Fish"] = {
270491,
},
["Winter's Kiss - Switch"] = {
270512,
},
["Azerite Effusion"] = {
270513,
302799,
302800,
},
["Seismic Upheaval"] = {
270514,
334338,
334498,
334500,
337595,
342569,
460364,
},
["Azerite Barrage"] = {
270515,
271707,
271933,
271934,
456896,
456897,
456977,
457044,
},
["Quest Start"] = {
270517,
416858,
426093,
426129,
426140,
426165,
432022,
433233,
436876,
},
["Paratrooper Spawn"] = {
270518,
},
["Move Ashton to proper phase"] = {
270519,
},
["Akunda's Bite - Switch"] = {
270521,
},
["Akunda's Bite - Quest Kill Credit"] = {
270522,
},
["51402 Outro"] = {
270523,
},
["Head Chop"] = {
270524,
},
["Gary's Hearthstone"] = {
270525,
},
["Portal Effect: Kul'tiras"] = {
270530,
},
["Magni Intro"] = {
270534,
270541,
274757,
},
["Azeroth Stabbed"] = {
270537,
},
["Book-nado"] = {
270540,
277520,
},
["Cursed Bite"] = {
270546,
},
["Vicious War Clefthoof"] = {
270560,
},
["Summon Darkforge Ram"] = {
270562,
},
["Tentacle Emerge"] = {
270563,
308349,
316347,
316348,
},
["Summon Dawnforge Ram"] = {
270564,
},
["Fading Veil"] = {
270566,
270567,
},
["Bot Buster Bomb Combine"] = {
270570,
},
["Zandalar Foothold Zone Choice"] = {
270571,
},
["Sea Mine Toss"] = {
270572,
},
["Maintain Summon Talanji's Ride (DNT)"] = {
270573,
},
["Wolfercycle"] = {
270575,
},
["Winter's Kiss Freeze"] = {
270577,
},
["Bubbles Under Water"] = {
270578,
},
["Ping Gryphon for Ride"] = {
270580,
},
["Wide Chomp"] = {
270582,
},
["Champion of Azeroth"] = {
270583,
270584,
270586,
270643,
280710,
280712,
280713,
},
["Plant Akunda's Bite Sapling"] = {
270585,
},
["Time Left to Defend"] = {
270587,
},
["Void Wail"] = {
270589,
},
["Hull Cracker"] = {
270590,
},
["Blighted Discharge"] = {
270593,
},
["Spiny Leaves"] = {
270594,
},
["Darkened Fangs"] = {
270597,
305469,
},
["Toxic Maw"] = {
270598,
270600,
},
["Giving Back to Nature: Summon Starving Hornet"] = {
270602,
},
["Summon Demolisher"] = {
270605,
277454,
279586,
300735,
},
["Play Scene: Jaina Procession"] = {
270608,
},
["Death's Reaping"] = {
270609,
},
["Toki Talk Intro"] = {
270612,
},
["Storm's Wake"] = {
270616,
289354,
},
["Psionic Blast"] = {
270620,
},
["Crushing Embrace"] = {
270623,
270624,
270626,
280485,
328429,
328431,
328432,
329197,
329201,
329220,
329222,
329223,
329224,
329225,
329226,
329227,
329228,
334290,
335090,
345429,
},
["Terror from Below"] = {
270625,
279901,
1234397,
1234398,
1234399,
1234400,
1234401,
},
["Summon Ai'twen Spell U.I."] = {
270629,
},
["Global - 2h Ready"] = {
270630,
},
["Embedded Crystals"] = {
270631,
},
["Embedded Crystal"] = {
270632,
270633,
},
["Summon Ai'twen's Full Gear"] = {
270636,
},
["Foul Tidewater"] = {
270644,
270645,
270646,
},
["Summon Ai'twen's Half Gear"] = {
270664,
},
["Arcane Pummeling"] = {
270669,
270670,
270671,
},
["Hag Ritual"] = {
270672,
},
["Read Scroll + Talk"] = {
270680,
},
["Calling... Atal'Gral"] = {
270681,
},
["Calling... Harbor"] = {
270683,
},
["Azerite Shard"] = {
270684,
},
["Typhus"] = {
270686,
},
["Entrance Teleport"] = {
270687,
},
["Elevator Teleport"] = {
270688,
},
["Mythrax Teleport"] = {
270689,
},
["G'huun Teleport"] = {
270690,
},
["Friendly Troll Spirit Spawn"] = {
270691,
},
["Zul Despawn Cosmetic Trash"] = {
270692,
},
["Venomous Shiv"] = {
270698,
271329,
},
["Summoned Horror"] = {
270700,
},
["Spirit Whirl"] = {
270704,
270718,
},
["Frozen Wave"] = {
270705,
288504,
},
["Soul-Bonded Army"] = {
270707,
270708,
270709,
},
["Curse-bound Soul Cosmetic"] = {
270710,
},
["Ravenous Buzzards"] = {
270711,
},
["Summon Buzzard"] = {
270713,
270714,
},
["Will of the Corruptor Beam"] = {
270717,
},
["On Boat"] = {
270719,
},
["Shadow Orb"] = {
270720,
429937,
1222895,
1222896,
1238920,
},
["Teleport to Xibala"] = {
270721,
275287,
280214,
},
["Ping Buzzards"] = {
270724,
},
["Camp Goods"] = {
270727,
},
["Negation Orb"] = {
270756,
},
["Soul-Bonded"] = {
270785,
},
["Webweaver's Soul Gem"] = {
270809,
270810,
270812,
270827,
270867,
},
["Hydro Eruption"] = {
270814,
},
["Wave Force"] = {
270815,
},
["Squall Slash"] = {
270816,
},
["Pirate Garb"] = {
270820,
},
["Cutwater Corsair"] = {
270824,
},
["Drawn to Death"] = {
270829,
},
["Venomous Barb"] = {
270831,
},
["Turtle Bubble Explosion"] = {
270832,
},
["Zealous Strike"] = {
270833,
},
["Ride Minecart"] = {
270834,
},
["Sharp Fangs"] = {
270836,
},
["Bilge Rat"] = {
270837,
},
["Dissolve FX"] = {
270841,
},
["Cart Crash"] = {
270842,
459589,
},
["Pearl FX"] = {
270843,
},
["Irontide Raider"] = {
270844,
},
["Venomdrip Spear"] = {
270865,
},
["Jeweled Pincher"] = {
270866,
},
["Lingering Poison"] = {
270868,
270869,
},
["Bejeweled"] = {
270870,
},
["Eroded Crust"] = {
270871,
270877,
270879,
},
["Caster Cosmetic"] = {
270873,
},
["Bombard Stromgarde"] = {
270874,
},
["Ferocious Gore"] = {
270878,
279136,
},
["Blacktooth Brawler"] = {
270881,
},
["Akunda's Bite Charged"] = {
270885,
},
["Channel Lightning"] = {
270890,
},
["Summon Flock"] = {
270899,
270902,
270903,
270904,
270905,
270960,
270961,
270962,
270963,
270964,
},
["Dead Ringer Text Cooldown"] = {
270900,
},
["Unholy Mending"] = {
270901,
},
["Hadal's Nautilus"] = {
270908,
270910,
270921,
},
["Bind Soul"] = {
270920,
330810,
},
["Briny Seashell"] = {
270933,
},
["Sea Weed Offering"] = {
270934,
},
["Big Bada Boom"] = {
270935,
},
["Near Cave"] = {
270936,
},
["R.A.D.A.R."] = {
270938,
270939,
270949,
},
["Hide Door"] = {
270953,
},
["Nisha"] = {
270955,
},
["Phasing: Broken Tusk"] = {
270966,
},
["Birthed in Flame"] = {
270969,
},
["Vine Blast"] = {
270970,
1290485,
},
["Trident Throw"] = {
270972,
},
["Manic Cackle"] = {
270975,
},
["Rotten Discharge"] = {
270977,
270978,
},
["Dragonhawk Flames"] = {
270980,
270981,
},
["Kodo War Beast"] = {
270983,
270984,
},
["Boomerang Test"] = {
270985,
},
["Call the Beast"] = {
270987,
},
["Echo of the Call"] = {
270991,
},
["Pirate Up"] = {
270994,
},
["Oil Leak"] = {
270996,
},
["Venture Co. Sea Mine Chain"] = {
271000,
},
["Poisoned Axe"] = {
271001,
},
["Bot Cluster Bomb"] = {
271002,
271011,
},
["Rocket Landing Scene"] = {
271003,
},
["Rocket Landing Scene Teleport"] = {
271004,
},
["Rejuvenating Torrent"] = {
271006,
271010,
},
["Shadow Whirl"] = {
271007,
271008,
},
["Blightcaller's Easy Death"] = {
271012,
271018,
279403,
},
["Threatening"] = {
271017,
},
["Summon Wasps!"] = {
271019,
},
["Kill Credit: Loot Potion"] = {
271021,
},
["Change Seats"] = {
271022,
285924,
286475,
287043,
287348,
287834,
322434,
322448,
322456,
322739,
322747,
322748,
333256,
348940,
348944,
348949,
1238809,
1238813,
1238828,
1238829,
1238830,
1238831,
1238832,
1238833,
1238835,
1238837,
},
["Spirit of the Lynx"] = {
271024,
},
["Healing Totem"] = {
271026,
},
["Lynx Fury"] = {
271036,
271043,
},
["Teleport to Gorak Tul Area Trigger"] = {
271039,
},
["Teleport to Basement Area Trigger"] = {
271040,
},
["Sea Mine Activated"] = {
271041,
},
["Eat Standing"] = {
271042,
},
["Passenger"] = {
271044,
},
["Secret Tunnel"] = {
271051,
271056,
},
["Fangs of Intertwined Essence"] = {
271054,
271058,
},
["Credit - Cairn Kill"] = {
271062,
},
["Carry Scroll Case"] = {
271063,
},
["Cosmetic Crossbow Shot"] = {
271068,
},
["Near Wagon"] = {
271069,
},
["Conch of Dark Whispers"] = {
271071,
271072,
},
["Salted Wound"] = {
271077,
},
["Flame Exhausts"] = {
271078,
271120,
277587,
277594,
277598,
},
["Cosmetic Focusing Iris Look"] = {
271079,
},
["Cosmetic Organ Missile Transform"] = {
271080,
},
["Stormsong's Decree"] = {
271083,
},
["Cosmetic - Human Male Kul Tiran Spyglass"] = {
271087,
},
["Cleansing Font"] = {
271094,
},
["Mythic Summon Adds"] = {
271099,
},
["Rezan's Gleaming Eye"] = {
271102,
271103,
},
["Butcher's Eye"] = {
271104,
271105,
},
["Golden Luster"] = {
271107,
},
["Spiking"] = {
271108,
271114,
271186,
272378,
},
["Ignition Mage's Fuse"] = {
271115,
271117,
},
["Boulder Drop"] = {
271138,
},
["Curse of the Drust"] = {
271144,
},
["Escorting Roughneck"] = {
271157,
},
["Shattering Pulse"] = {
271163,
286388,
},
["Corrupting Spray"] = {
271172,
},
["Retch"] = {
271174,
360092,
360093,
360448,
360449,
360450,
360451,
364906,
366086,
366087,
},
["Ravaging Leap"] = {
271175,
271178,
313733,
313734,
333739,
333742,
442592,
},
["Turtle Drift"] = {
271177,
271179,
},
["Pirate Captain (Green)"] = {
271188,
},
["Pirate Captain (Grey)"] = {
271189,
},
["Kul Tiran Cannonball Runner"] = {
271190,
271191,
271194,
271197,
},
["Unspeakable Presence"] = {
271193,
275724,
},
["Carry Book Stack"] = {
271195,
370041,
1271439,
},
["Explosion Large"] = {
271199,
348750,
397440,
411092,
463024,
},
["Pirate Master Quartermaster/Bos'n"] = {
271200,
},
["Pirate Master Gunner"] = {
271201,
},
["System Override"] = {
271207,
},
["Portal Effect: Kul Tiras"] = {
271208,
},
["Pirate Crew (Bandana, Red)"] = {
271209,
},
["Portal: Kul Tiras"] = {
271210,
282609,
},
["Pirate Crew (Bandana, Black)"] = {
271212,
},
["Full Refill Fuel"] = {
271218,
},
["Dont Interupt Me"] = {
271221,
},
["Siege Up"] = {
271223,
},
["Talanji Dispels Barrier"] = {
271226,
},
["Pirate Crew (Bandana, Blue)"] = {
271228,
},
["Cleansing Chant"] = {
271229,
},
["Footlocker"] = {
271230,
},
["Touch of Death Amplifier"] = {
271232,
271233,
},
["Client Scene: Cyrus and Genn"] = {
271234,
},
["Effigy Credit"] = {
271248,
272430,
},
["Master Hex"] = {
271249,
},
["Kill Credit + Knockback Explosion"] = {
271251,
},
["Beastly Ritual"] = {
271255,
},
["Uncertainty"] = {
271258,
271260,
271263,
271266,
271267,
},
["Template Stacking Azerite Power"] = {
271259,
271261,
271262,
},
["AI Cast - Ringing"] = {
271264,
317241,
},
["Trolling"] = {
271265,
277350,
277351,
277354,
277355,
},
["Serrated Strike"] = {
271272,
315711,
1247058,
},
["Tell Zallestrasza to Begin"] = {
271275,
},
["Water Barrier"] = {
271276,
277769,
391793,
400077,
},
["QA Visual Debug Enchant"] = {
271277,
},
["Everybody Out!"] = {
271280,
271284,
271311,
271312,
271860,
271861,
271862,
271863,
},
["Lost Relic"] = {
271281,
},
["Cursed Swing"] = {
271283,
},
["Golden Strike"] = {
271285,
},
["Treasured Bash"] = {
271286,
},
["Summon Ravenous Crab"] = {
271289,
},
["Flowing Currents"] = {
271293,
271294,
271330,
},
["Cudgel of Gore"] = {
271296,
271519,
271636,
271714,
271811,
},
["Teleport to Stormsong"] = {
271304,
},
["Cosmetic - SitGround and Drink Breakable (Zandalari Bottle)"] = {
271307,
},
["Flowing Current"] = {
271313,
},
["Cosmetic - Teaching from a Book"] = {
271317,
272187,
292924,
},
["Assault Trooper Collar"] = {
271318,
},
["Get going!"] = {
271320,
},
["Jump 01"] = {
271321,
271322,
271323,
271324,
},
["Jump 02"] = {
271325,
271326,
271327,
271328,
},
["Shadowy Ghost Visual - Sound"] = {
271331,
},
["Rounded Slash"] = {
271332,
},
["Cosmetic - Taking Notes"] = {
271334,
397499,
424726,
},
["Tentacle Spike"] = {
271335,
271336,
271339,
271481,
},
["Cosmetic - Reading over Table"] = {
271364,
},
["Safe Hearthing"] = {
271365,
271366,
},
["Cancel Aura: Blind Eye"] = {
271368,
},
["Hearth Shield"] = {
271370,
292182,
},
["Malfunction!"] = {
271372,
271380,
271382,
271385,
271390,
271786,
271787,
271801,
299436,
1213474,
},
["Razdunk's Big Red Button"] = {
271374,
271376,
286603,
358833,
},
["Gate Open"] = {
271375,
},
["Bouquet"] = {
271377,
},
["Shell Game"] = {
271379,
},
["Kill Credit: Question Sister Adrianna"] = {
271383,
},
["Kill Credit: Question Brother Darrel"] = {
271386,
},
["Kill Credit: Question Sister Celicia"] = {
271387,
},
["Kill Credit: Question Brother Alen"] = {
271388,
},
["Horrid Expulsion"] = {
271389,
271392,
},
["Travel to Monastery Kill Credit"] = {
271391,
},
["Sprinkling Powder"] = {
271399,
},
["PvP Supply Drop Open"] = {
271400,
},
["Travel to Stormsong Kill Credit"] = {
271402,
},
["Wedding Gift Credit"] = {
271403,
},
["PvP Supply Drop Open - Alliance Wins (Drustvar)"] = {
271404,
},
["Dialog"] = {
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
["Torrential Downpour"] = {
271409,
271410,
271412,
271416,
},
["PvP Supply Drop Open - Horde Wins (Drustvar)"] = {
271427,
},
["Energy Lash"] = {
271428,
},
["Spawn Neutral Crate On Ground"] = {
271429,
},
["Cooled Hearthing"] = {
271431,
271433,
},
["Tick, Tick, Tick"] = {
271435,
289033,
392434,
},
["Spawn Air Drop (Crate with Parachute)"] = {
271436,
},
["Bomb Drop"] = {
271439,
282730,
282731,
286616,
286617,
},
["Shovel Smack"] = {
271442,
273604,
},
["Mining Laser"] = {
271445,
},
["Downward Crash"] = {
271449,
277294,
},
["Select"] = {
271450,
},
["Credit - All Offerings"] = {
271461,
},
["Rotcrusted Voodoo Doll"] = {
271462,
271465,
271468,
},
["Place Offering Marker"] = {
271463,
},
["Luminous Barrier"] = {
271466,
},
["Shoot Hand Cannon"] = {
271480,
271766,
},
["Overseer's Torch"] = {
271488,
},
["Discomforting Gaze"] = {
271489,
},
["Create Bot Buster Bomb"] = {
271490,
},
["Create Item: Pendant"] = {
271499,
274735,
},
["Use"] = {
271500,
332130,
366784,
},
["Harvest Slash"] = {
271508,
},
["Scaling By Player Count"] = {
271511,
271533,
271620,
},
["Cosmetic - Carry Sail Canvas"] = {
271518,
},
["Shul-Nagruth Tentacle Visuals"] = {
271520,
},
["Fly to Stormsong Valley"] = {
271530,
},
["Mastery: Grace"] = {
271534,
},
["Breaking Sea Mine Chains"] = {
271535,
},
["Crystalline Carapace"] = {
271536,
271537,
271538,
271539,
},
["Ablative Shielding"] = {
271540,
271542,
271543,
271544,
},
["Blight Resistant Gas Mask"] = {
271541,
},
["Kill Credit: Blockade Cleared"] = {
271549,
},
["Shimmering Haven"] = {
271557,
271559,
},
["Upwelling"] = {
271558,
271560,
274963,
274964,
},
["Wail of Mourning"] = {
271561,
271562,
},
["Embalming Fluid"] = {
271563,
1306083,
},
["Lingering Fluid"] = {
271564,
},
["Splash Fluid"] = {
271565,
271566,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
