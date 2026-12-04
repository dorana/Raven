local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Fight For Your Life"] = {
116504,
116506,
},
["Energized Tiles"] = {
116505,
116507,
116509,
116541,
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
["Troll Explosives"] = {
116545,
},
["Energy Conduit"] = {
116546,
116598,
116604,
116661,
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
116606,
116607,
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
116633,
120199,
120200,
120202,
120559,
126824,
126826,
126827,
126828,
126829,
126830,
126831,
126837,
129244,
133556,
133557,
148301,
148302,
148310,
148311,
165855,
165857,
165858,
178103,
265918,
265919,
265921,
265922,
265925,
265926,
265930,
267271,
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
275668,
275669,
279616,
279617,
280631,
285826,
285827,
285828,
286279,
286281,
286292,
286299,
286300,
286329,
286360,
286362,
286383,
286384,
286385,
289779,
290030,
290233,
290236,
290237,
290239,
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
116670,
157851,
242693,
242694,
283006,
283775,
290817,
458601,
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
116805,
117734,
117735,
117766,
127758,
176794,
177478,
},
["Energy Cascade Targeting"] = {
116674,
},
["Shark Ride Periodic Energize Trigger"] = {
116679,
},
["Thunder Focus Tea"] = {
116680,
231876,
},
["Shark Grip Periodic Controller Aura"] = {
116682,
},
["Push Daisy"] = {
116683,
},
["Push Daisy Aura"] = {
116684,
},
["Keg Bob-Omb!: Treelauncher Spear Cosmetic"] = {
116687,
},
["Water Spout Warning"] = {
116695,
118029,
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
116763,
},
["Scavenger's Emblem"] = {
116721,
116764,
},
["Scavenger's Medal"] = {
116722,
116765,
},
["Scavenger's Insignia"] = {
116723,
116766,
},
["Scavenger's Badge"] = {
116724,
116767,
},
["Lightning Crash"] = {
116725,
123795,
123798,
127252,
127467,
127552,
138271,
138272,
138273,
229471,
229479,
242284,
274085,
330757,
373487,
373494,
373535,
373555,
373557,
373565,
375451,
390361,
397358,
400635,
427514,
427515,
427516,
427517,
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
["Titan Gas"] = {
116779,
116782,
116803,
118320,
118327,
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
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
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
116816,
116817,
116821,
116927,
116929,
116940,
271014,
271615,
460198,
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
["Conduit to the Spirit Realm"] = {
116827,
122180,
122181,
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
171199,
171201,
244818,
248445,
250853,
250897,
254735,
269022,
272181,
274382,
274385,
274390,
274632,
303076,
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
1289512,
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
["Ring of Peace"] = {
116844,
142895,
237371,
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
116847,
148187,
163316,
163317,
237618,
261715,
281955,
443626,
451505,
},
["Delivering a Keg Bomb"] = {
116848,
},
["Life Cocoon"] = {
116849,
165128,
209194,
343744,
},
["Negative Shark Grip Boss Emote"] = {
116861,
},
["Kafa Rush"] = {
116863,
116958,
117164,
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
["Shroud of Purgatory"] = {
116888,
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
119722,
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
334932,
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
396827,
419254,
},
["Trigger Ji Guardian Exit"] = {
116992,
},
["Onyx Flames"] = {
116996,
},
["Go Shadow"] = {
116999,
},
["Become Boss Shadow"] = {
117001,
},
["Tap into the Spirit World"] = {
117002,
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
["Advanced Deepdive Helm"] = {
117053,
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
117716,
117717,
117736,
117740,
117744,
117754,
117763,
117781,
118071,
118384,
118523,
121296,
},
["Right Cross"] = {
117215,
},
["Critical Mass"] = {
117216,
201668,
231630,
276900,
278407,
304841,
},
["Sweeping Kick"] = {
117222,
},
["Void Reflexes"] = {
117225,
},
["Tempered Fury"] = {
117275,
},
["Tiger Bomb: EXPLODE!"] = {
117279,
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
117353,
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
["Dojani Eel Zap"] = {
117434,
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
["Pandaren Healing Draught"] = {
117472,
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
117529,
250502,
250503,
},
["Xiao Li Healing Tracker Proc"] = {
117505,
},
["Xiao Heal Tracker Dummy"] = {
117508,
},
["Touch of Sha"] = {
117510,
117519,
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
117558,
117590,
391242,
391243,
391244,
},
["Xiao Follower Summon"] = {
117542,
},
["Spiritual Innervation"] = {
117543,
117544,
117545,
117546,
117547,
117548,
117549,
117687,
117688,
121068,
121070,
121071,
121072,
121089,
121091,
121111,
121112,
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
117659,
},
["Quest - Kun-Lai Summit - Emergency Care: Despawn Summons"] = {
117662,
},
["Summon Seedlings"] = {
117664,
119093,
131110,
},
["Bounds of Reality"] = {
117665,
131498,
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
["Murkscale Venom"] = {
117681,
},
["Murksweats"] = {
117682,
},
["Charged Shadows"] = {
117684,
117685,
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
["Jade Crystal Fragment"] = {
117702,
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
213306,
213392,
236747,
248211,
250264,
257823,
258168,
258270,
267631,
270392,
276030,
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
181500,
181502,
181503,
212103,
},
["Maddening Shout"] = {
117708,
},
["Crush Trigger"] = {
117709,
},
["Energy Vortex"] = {
117713,
129472,
129473,
132233,
},
["Maul of Desperation"] = {
117715,
},
["Frail Soul"] = {
117723,
},
["Charge Vortex"] = {
117727,
118965,
118983,
},
["Cross Through"] = {
117730,
},
["Leader of the Pack"] = {
117738,
117760,
202626,
202636,
289241,
317110,
345115,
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
272019,
292178,
375846,
375886,
1218068,
1277187,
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
144569,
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
["Cosmetic - Fireball to Random Loc"] = {
117822,
},
["Throw Brew"] = {
117830,
276213,
1238359,
},
["Crazy Thought"] = {
117833,
},
["Delirious"] = {
117837,
295850,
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
["Shadow Kick"] = {
117851,
117852,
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
["Champion of the Light"] = {
117866,
120268,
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
["Belly Expelly"] = {
117880,
117881,
},
["Summon Shadow Kick"] = {
117883,
117884,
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
270400,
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
117912,
},
["Total Annihilation"] = {
117914,
129711,
132232,
},
["Overhand Strike"] = {
117917,
117918,
342570,
357932,
},
["Arcing Energy"] = {
117919,
117944,
117945,
258220,
258226,
1221483,
1221484,
},
["Massive Attacks"] = {
117920,
175745,
},
["Massive Attack"] = {
117921,
175756,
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
["Mud Breath"] = {
117931,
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
117955,
144480,
144547,
145134,
370023,
370024,
370025,
},
["Cosmetic - Grummlecrate"] = {
117947,
},
["Closed Circuit"] = {
117949,
117951,
},
["Fighting Healer Rescued Aura"] = {
117950,
},
["Crackling Jade Lightning"] = {
117952,
117953,
117959,
123333,
131576,
172724,
209181,
390255,
},
["Materialize Protector"] = {
117954,
117958,
},
["Disarm Trap"] = {
117956,
},
["Celestial Breath"] = {
117960,
124947,
199640,
199641,
199656,
214411,
325210,
325212,
325213,
},
["Impervious Shield"] = {
117961,
},
["Crackling Jade Shock"] = {
117962,
449891,
},
["Quest - Start Funeral Event"] = {
117963,
},
["Wall of Light"] = {
117964,
117999,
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
258165,
258177,
258190,
258194,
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
["Troll Door Smasher Recoil"] = {
117985,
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
118299,
136692,
136935,
137166,
137172,
138820,
139398,
139399,
161629,
223579,
260262,
260267,
261714,
283005,
291540,
299986,
314357,
332196,
344334,
368956,
404188,
1278010,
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
["Fever Bite"] = {
118043,
},
["Pillage"] = {
118045,
118047,
118049,
131190,
151797,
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
["Voodoo Damage"] = {
118058,
118059,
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
["Azure Water Strider"] = {
118089,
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
["Set Fire"] = {
118103,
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
174637,
219287,
219288,
219289,
219291,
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
330111,
330112,
384476,
384477,
384479,
384866,
432239,
432353,
438965,
439559,
440021,
440032,
453258,
453261,
453264,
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
127768,
127772,
},
["Drifting Vapors of the Snow Lily"] = {
118132,
},
["Incense: Snow Lily"] = {
118133,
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
295108,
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
259523,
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
["Greater Essence of Fear"] = {
118186,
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
118194,
118304,
},
["Reversal: Flaming Spear"] = {
118197,
118308,
},
["Essence of Fear"] = {
118198,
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
["Throw Pearl"] = {
118222,
},
["Consuming Mists"] = {
118223,
},
["Pool of Harmony"] = {
118224,
118321,
118369,
},
["Weapon Throw"] = {
118225,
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
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Summon Yalia"] = {
118246,
},
["Troll Scene - Reclaiming Thunder God"] = {
118249,
},
["The Steamer"] = {
118251,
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
145226,
145227,
145571,
145573,
145613,
},
["Steaming Puddle"] = {
118260,
},
["Bitter Brew Aura"] = {
118262,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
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
["Attention Span Lost"] = {
118274,
},
["Grandy"] = {
118276,
},
["Seeker's Folly Weather - Heavy Snow"] = {
118277,
},
["Water Fight"] = {
118279,
},
["Primal Fire Elemental"] = {
118291,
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
118313,
118992,
122741,
},
["Mogu Shield"] = {
118314,
121242,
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
128182,
},
["Place Totem of Harmony"] = {
118330,
118527,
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
["Snow Boulder"] = {
118338,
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
["Burst of Hatred"] = {
118349,
124257,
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
["Scent Mark"] = {
118383,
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
118389,
118464,
118465,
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
398296,
398298,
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
["Escape Claws"] = {
118400,
},
["Boogaloo Boom"] = {
118401,
140890,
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
["Porcupette"] = {
118414,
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
325069,
325381,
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
118441,
136260,
192033,
192037,
192038,
192052,
327364,
327478,
375654,
382103,
382106,
1216953,
1247554,
},
["Seething Hatred Guardian Aura"] = {
118439,
},
["Boxed Boom Boom"] = {
118440,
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
["Blessing of the Great Mother"] = {
118454,
},
["Final Destination"] = {
118469,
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
138170,
173930,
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
1216734,
1216735,
1216743,
1216747,
1244098,
},
["Sha Inspiration"] = {
118507,
},
["Evil Eye"] = {
118509,
118510,
161940,
1264005,
1276730,
},
["Cannoneer Spawn"] = {
118511,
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
["Spit Silk"] = {
118518,
129916,
},
["Silk Wrap"] = {
118519,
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
["Elemental Blast: Critical Strike"] = {
118522,
},
["Crash of Rage"] = {
118525,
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
["Spirit Bolt"] = {
118530,
121224,
136509,
151253,
154450,
294453,
322767,
323057,
326319,
341084,
348020,
417310,
1216135,
1270408,
1299464,
1299465,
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
118629,
130061,
130062,
130063,
130065,
130066,
130069,
133558,
133559,
133566,
133567,
133570,
135300,
395869,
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
193090,
193109,
307345,
333431,
1238623,
1250178,
1259830,
},
["Serpent Wave Summon (N)"] = {
118549,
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
127249,
129782,
203685,
250499,
300722,
309055,
314587,
314589,
314591,
319602,
319603,
327411,
328206,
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
1323192,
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
118616,
},
["Bluetip Medallion"] = {
118607,
118617,
},
["Badger Medallion"] = {
118608,
118618,
},
["Mauler Medallion"] = {
118609,
118619,
},
["Glade Singer Medallion"] = {
118610,
118620,
},
["Silkspawn Carving"] = {
118611,
118621,
},
["Archivist's Emblem"] = {
118612,
118622,
},
["Carp Hunter Feather"] = {
118613,
118623,
},
["Glade Pincher Feather"] = {
118614,
118624,
},
["Jungle Huntress Idol"] = {
118615,
118625,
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
["Jungle Remedy"] = {
118634,
},
["Wrath Shield"] = {
118638,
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
["Giant Growth - 500%"] = {
118652,
141920,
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
118737,
130985,
247124,
283673,
},
["Frenzied Hop"] = {
118748,
118749,
},
["Faded Forest Medallion"] = {
118750,
118762,
},
["Faded Forest Emblem"] = {
118751,
118763,
},
["Faded Forest Medal"] = {
118752,
118764,
},
["Faded Forest Insignia"] = {
118753,
118765,
},
["Faded Forest Badge"] = {
118754,
118766,
},
["Ride Caravan"] = {
118767,
268492,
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
["Resin Burst"] = {
118787,
},
["Eject Passengers 1-4"] = {
118792,
},
["Delayed Activating Rod"] = {
118794,
119497,
},
["Resin Residue"] = {
118795,
},
["Achievement Complete"] = {
118797,
240382,
},
["Conjured Items"] = {
118812,
},
["Pollen Puff"] = {
118819,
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
118876,
},
["Maizer Leaf"] = {
118867,
118877,
},
["Shadow Fox Tail"] = {
118868,
118878,
},
["Mushan Horn"] = {
118869,
118879,
},
["Longfang Tooth"] = {
118870,
118880,
},
["Silkspawn Wing"] = {
118871,
118881,
},
["Plainshawk Feather"] = {
118872,
118882,
},
["Lucky \"Rabbit's\" Foot"] = {
118873,
118883,
},
["Viseclaw Carapace"] = {
118874,
118884,
},
["Tawnyhide Antler"] = {
118875,
118885,
},
["Caravan Visual"] = {
118891,
},
["Steal Essence"] = {
118894,
137799,
167844,
167845,
347045,
355646,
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
["Hex of Lethargy"] = {
118903,
284470,
},
["Capacitor Totem"] = {
118905,
125720,
135622,
192058,
292164,
362919,
397230,
397231,
397232,
},
["Reclaim Strength"] = {
118906,
118907,
129046,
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
["Dark Bolt"] = {
118917,
125238,
242471,
252438,
253932,
274102,
277189,
317956,
324141,
326712,
328411,
337616,
339904,
341131,
342159,
343287,
345552,
346843,
473715,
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
["Spirit Talking"] = {
118927,
},
["Kill Credit - The Wrestler"] = {
118928,
},
["Blinded by Rage"] = {
118937,
},
["Blind Rage Trap"] = {
118938,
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
["Commanders' Might"] = {
118982,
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
119033,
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
["Storm Stout"] = {
119070,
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
["Still Waters Run Deep"] = {
119078,
132225,
},
["Dark Bulwark"] = {
119083,
149601,
248804,
},
["Penetrating Bolt"] = {
119086,
129075,
129077,
},
["Volatile Greenstone Brew"] = {
119090,
119091,
},
["Conjure Terror Spawns"] = {
119108,
119312,
119317,
119370,
119371,
119372,
},
["Standard Protocol Explosion Aura"] = {
119295,
},
["Pandaren Mug"] = {
119296,
},
["Inferno Charge"] = {
119299,
119405,
},
["Twisted Elements"] = {
119300,
142296,
},
["Reckless Roundhouse"] = {
119301,
},
["Fel Meteor"] = {
119302,
169008,
169276,
169277,
169300,
178624,
178669,
182577,
186471,
186472,
187121,
187129,
199031,
199036,
199044,
199049,
212379,
214048,
214052,
214054,
214057,
214060,
218962,
218966,
218969,
222325,
1322286,
1322288,
1322290,
},
["Challenger's Torch"] = {
119303,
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
["Giant Cave Bat Cosmetic"] = {
119319,
},
["Glintrok Treasure - Goblet"] = {
119341,
},
["Bombs"] = {
119342,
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
1227331,
1227384,
1227470,
1227472,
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
["Sik'thik Strike"] = {
119354,
},
["Focus Power"] = {
119358,
304951,
},
["Jade Statue"] = {
119364,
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
["Breath of Fear"] = {
119414,
125786,
129098,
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
["Shado-Pan Flare"] = {
119431,
119432,
123193,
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
119446,
119586,
119587,
119592,
202296,
280283,
456105,
456106,
456107,
456108,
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
["Activate a Clan Leader"] = {
119475,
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
["Unleashed Wrath"] = {
119488,
119489,
334938,
456281,
456283,
},
["Energize -1/s"] = {
119490,
},
["Eerie Skull"] = {
119495,
119519,
119534,
},
["Paw Punch"] = {
119496,
},
["Initialize Clan Leaders Encounter"] = {
119501,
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
["Attack Rival Clan"] = {
119533,
},
["Sunflare Kick"] = {
119535,
119536,
},
["Create Chaos"] = {
119537,
119679,
},
["Sunstrike"] = {
119538,
153828,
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
["Overwhelming Sadness"] = {
119556,
},
["Ping Zin'Jun's Left Hand"] = {
119562,
},
["Quest - Kun-Lai Summit - Loremaster Staff Bunny Visual"] = {
119563,
},
["Super Bandage"] = {
119564,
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
["Ominous Cackle"] = {
119593,
119692,
119693,
129147,
129234,
129235,
129236,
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
["Aggressive Behavior"] = {
119626,
456291,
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
["It Takes A Village Quest Credit"] = {
119636,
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
["Shield of Protection"] = {
119661,
422943,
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
119667,
120309,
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
["Sonic Spike"] = {
119688,
119694,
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
["Pot of Fire"] = {
119743,
},
["Taoshi Guardian Aura"] = {
119744,
129110,
},
["Lift Loose Brick"] = {
119746,
},
["Lightning Trap"] = {
119747,
119748,
120354,
266483,
},
["Quest - Kun-Lai Summit - Accept Waterspeaker's Staff"] = {
119753,
},
["Reaching Attack"] = {
119775,
144774,
290437,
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
["Tower Interact"] = {
119854,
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
119875,
179417,
179514,
188369,
192234,
199920,
199948,
200198,
210770,
210774,
210822,
210838,
272331,
274435,
274437,
274438,
386024,
386025,
418784,
452201,
454009,
454015,
466921,
466931,
466940,
466947,
466950,
1223147,
1241106,
1287059,
1287072,
1287073,
1287078,
1287083,
1307324,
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
["Yak's Milk"] = {
119892,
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
119899,
137179,
159017,
},
["Summon Pet Fish"] = {
119900,
119926,
},
["Corrupted Lava Burst"] = {
119903,
},
["Override Command Demon"] = {
119904,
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
119920,
119921,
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
258478,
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
429437,
430246,
452748,
469817,
469819,
469821,
1217453,
1217493,
1225808,
1244250,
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
120593,
123112,
},
["Sap Residue"] = {
119941,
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
["Arcing Light"] = {
119952,
158409,
158410,
},
["Summon Ruthers"] = {
119953,
120108,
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
119983,
119985,
120047,
},
["Quilen Pounce Targeting"] = {
119957,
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
119981,
119982,
120063,
121251,
121252,
135696,
261506,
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
["Whilrling Dervish"] = {
119994,
},
["Transcendence: Transfer"] = {
119996,
434766,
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
272433,
272434,
274018,
297746,
297747,
308454,
308455,
308463,
374073,
374075,
407502,
407503,
408543,
408544,
409397,
409438,
409601,
450183,
1276317,
1276320,
1276323,
1276863,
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
["Jeweled Onyx Panther"] = {
120043,
120045,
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
120066,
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
["Yak Lasso"] = {
120084,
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
["Corrupted Strike"] = {
120096,
206727,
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
["Potion of Overwhelming Strength"] = {
120127,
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
["Ancient Teleport: Dalaran"] = {
120145,
},
["Ancient Portal: Dalaran"] = {
120146,
121848,
221237,
228508,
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
120181,
},
["Coin of Serendipity"] = {
120172,
120182,
},
["Coin of Luck"] = {
120173,
120183,
},
["Coin of Good Fortune"] = {
120174,
120184,
},
["Luckydo Coin"] = {
120175,
120185,
},
["Lorewalker's Mark"] = {
120176,
120186,
},
["Lorewalker's Emblem"] = {
120177,
120187,
},
["Lorewalker's Sigil"] = {
120178,
120188,
},
["Lorewalker's Medallion"] = {
120179,
120189,
},
["Lorewalker's Insignia"] = {
120180,
120190,
},
["Dragon Cannon"] = {
120205,
120232,
120706,
120707,
125644,
125646,
},
["Deathforce"] = {
120215,
120783,
},
["Pure Light Visual"] = {
120216,
},
["Breath of Hate"] = {
120222,
120223,
120929,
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
120259,
},
["Mountainscaler Medal"] = {
120255,
120260,
},
["Mountainscaler Emblem"] = {
120256,
120261,
},
["Mountainscaler Insignia"] = {
120257,
120262,
},
["Mountainscaler Badge"] = {
120258,
120263,
},
["Conqueror's Flames"] = {
120266,
},
["Caustic Tar"] = {
120269,
120778,
128359,
},
["Slowed"] = {
120270,
128358,
206826,
212600,
239448,
255304,
288560,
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
204504,
204506,
260477,
269781,
310620,
328418,
434500,
452250,
1245672,
1245742,
1271961,
1292236,
1296338,
1296341,
1296345,
1296346,
},
["Transfer Light"] = {
120285,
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
["Spawn of Hatred"] = {
120298,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Bind Spirit"] = {
120300,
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
["Voodoo Dolls Recast"] = {
120323,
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
["Voodoo Doll Manager"] = {
120357,
},
["Barrage"] = {
120360,
120361,
150881,
150884,
173273,
173300,
185281,
185282,
185284,
186274,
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
350108,
358306,
358308,
358312,
358317,
358318,
363350,
363351,
364374,
364375,
459796,
1258489,
1258495,
1258499,
1260642,
1260643,
1260648,
1260701,
1290573,
1299830,
},
["Quest - Kun-Lai Summit - Light Incense Kill Credit"] = {
120362,
},
["Pure Light"] = {
120363,
120366,
442960,
442961,
454653,
},
["Knockback Trap"] = {
120365,
137744,
149489,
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
["Wild Magics"] = {
120373,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Trigger Guards to Jump"] = {
120376,
},
["Spirit Assault"] = {
120377,
129095,
246884,
246889,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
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
120394,
120406,
201153,
201172,
227179,
307048,
307533,
307540,
307547,
307808,
307809,
428266,
428267,
428276,
428283,
},
["Green Dragon Turtle"] = {
120395,
},
["Trigger Guard 4"] = {
120396,
},
["Dread Spawn Visual"] = {
120397,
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
120416,
120429,
120430,
120495,
128184,
128219,
128225,
},
["Reverse General Trigger 3"] = {
120417,
},
["Varian's Phase/Invis Aura"] = {
120418,
},
["Interact Transition"] = {
120419,
},
["Throw Shado-Pan Sword"] = {
120431,
120432,
},
["Shadowflay"] = {
120435,
},
["Sha Spine"] = {
120438,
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
120448,
120462,
120474,
},
["Ran Dry"] = {
120450,
},
["Looney Toons Smoke Combat"] = {
120452,
},
["Conjure Dread Spawn"] = {
120453,
132018,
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
["Pick Shockwave Target"] = {
120499,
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
["Sapphire Cub"] = {
120507,
131898,
},
["Cleansing"] = {
120509,
190608,
225790,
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
["Cintron-Infused Bandage"] = {
120573,
},
["Lorewalker Story Actor"] = {
120576,
},
["Storytime: The Humble Grummle"] = {
120580,
},
["Glyph of the Heavens"] = {
120581,
124433,
124466,
},
["Forcecast The Humble Grummle"] = {
120582,
},
["Sap Spray"] = {
120586,
},
["Elemental Blast Overload"] = {
120588,
429697,
},
["Storytime"] = {
120589,
1298009,
1301003,
},
["Resin Weave Cosmetic"] = {
120596,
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
["Huddle in Terror"] = {
120629,
132608,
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
1254431,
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
["Implacable Strike"] = {
120672,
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
120679,
120694,
121118,
122802,
122804,
122806,
122807,
122809,
122811,
126213,
126214,
126215,
126216,
132764,
138574,
138580,
139226,
139227,
149365,
170357,
170358,
170359,
170360,
170361,
170362,
170363,
170364,
191184,
204397,
204409,
204410,
204411,
204412,
204413,
204415,
204416,
204417,
204418,
204419,
204420,
204422,
204423,
204424,
204425,
204426,
204427,
204428,
204429,
204430,
204431,
204432,
204433,
204434,
204480,
204494,
204507,
204512,
204514,
204516,
204518,
204520,
204521,
204522,
204523,
204524,
204525,
204526,
204527,
204528,
204530,
204532,
204533,
204534,
204546,
204548,
204550,
204552,
204554,
204555,
204556,
204557,
204558,
204560,
204561,
204565,
204568,
204569,
204571,
204572,
204583,
204584,
204585,
204614,
204619,
204621,
204622,
204623,
204627,
204629,
204630,
204632,
204633,
204636,
212381,
212382,
212386,
212388,
212389,
212396,
212397,
215778,
219199,
224573,
224574,
224575,
224576,
224577,
224578,
255283,
281036,
290138,
290139,
290140,
290141,
290142,
290143,
290144,
290145,
290146,
290148,
304051,
306229,
306230,
347914,
347915,
347916,
347917,
347918,
347919,
347920,
347921,
459556,
459562,
459566,
459569,
459884,
1283814,
1283816,
1283817,
1283818,
1306960,
1308188,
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
["Throw Explosive Mixture"] = {
120688,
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
["Return Soul"] = {
120715,
364263,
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
["Shado-Pan Dragon Gun"] = {
120751,
120754,
120876,
120964,
129115,
129116,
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
1295048,
1295060,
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
146051,
179934,
236628,
},
["Incantation of Amber"] = {
120766,
120814,
},
["Needles"] = {
120769,
120770,
244829,
244830,
340666,
340668,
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
120786,
120840,
121135,
121146,
121148,
127628,
127630,
127631,
127632,
260883,
260884,
260885,
260886,
277190,
277191,
277192,
277197,
},
["Nope: Dragon Gun Area Flames"] = {
120796,
},
["Inflict Torment"] = {
120810,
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
336128,
391755,
393895,
},
["Great Red Dragon Turtle"] = {
120822,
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
["Ping Aura"] = {
120915,
121256,
133481,
144354,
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
["Exploding Hatred"] = {
120932,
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
["Burning Strike"] = {
120939,
402793,
402795,
414489,
},
["Residue Aura"] = {
120940,
},
["Floor Tile"] = {
120941,
},
["Sha"] = {
120944,
148071,
},
["Moo Juice"] = {
120945,
},
["Resin Shell"] = {
120946,
120955,
121095,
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
["Air Vent"] = {
121029,
},
["Mana Attunement"] = {
121039,
},
["Overwhelming Fury"] = {
121073,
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
["Resin Weaving"] = {
121114,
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
["Erupting Flame"] = {
121174,
},
["Summon Gu'jaw"] = {
121178,
},
["Summon Gor'jaw"] = {
121179,
},
["Contemplation"] = {
121183,
342175,
},
["Quest - Kun-Lai Summit - Summon Ban Guardian"] = {
121187,
},
["Summon Spawn of Gu'jaw"] = {
121191,
},
["Greater Tiger Fang Inscription"] = {
121192,
126997,
},
["Greater Tiger Claw Inscription"] = {
121193,
126996,
},
["Greater Ox Horn Inscription"] = {
121194,
126994,
},
["Greater Crane Wing Inscription"] = {
121195,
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
["Lesser Spirit Bolt"] = {
121229,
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
333069,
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
202482,
202484,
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
["Malleable Resin"] = {
121421,
121422,
},
["Caustic Pitch"] = {
121440,
121441,
121442,
121443,
126336,
},
["Furious Blow"] = {
121445,
},
["Quick-Dry Resin"] = {
121447,
122063,
},
["Shadow Blade"] = {
121473,
200647,
200662,
274061,
277524,
},
["Shadow Blade Off-hand"] = {
121474,
},
["Blessing of the Waterspeaker"] = {
121483,
},
["Ook'em"] = {
121484,
},
["Klaxxi Tuning Fork"] = {
121490,
121527,
122779,
122796,
126372,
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
["Angelic Feather"] = {
121536,
121557,
158624,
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
121600,
121605,
121607,
121608,
121609,
121610,
121611,
121613,
127529,
127530,
127531,
142058,
148159,
156128,
156129,
168129,
168148,
168384,
168385,
168390,
168511,
168514,
168515,
168537,
168539,
168540,
168541,
168552,
168820,
168822,
168927,
168929,
169079,
172593,
172594,
172596,
172597,
173470,
173477,
173479,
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
257304,
257305,
257309,
257310,
257453,
257540,
257583,
257585,
257753,
257962,
257963,
257964,
257965,
258850,
259301,
260283,
260341,
260343,
260956,
274421,
274488,
274490,
275883,
280673,
280674,
280676,
280677,
280678,
280679,
281591,
281926,
282363,
282377,
282378,
284820,
286290,
347370,
433047,
1312590,
1312593,
1312594,
},
["Malevolence"] = {
121580,
154439,
154440,
154442,
154922,
226447,
342377,
350427,
350469,
355151,
355166,
356521,
356523,
430014,
442708,
442726,
443371,
446285,
474724,
},
["Rage Bolt"] = {
121596,
357135,
},
["Sapfly Bite"] = {
121602,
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
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
121724,
},
["Grunt Aura - Ranged"] = {
121662,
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
["Socks"] = {
121717,
},
["Mount/Morph World Impact Only"] = {
121720,
},
["Grunt Aura - Periodically Check for Players"] = {
121746,
},
["Grunt Aura - Periodic Check for Players"] = {
121748,
},
["Grunt Aura - Player Jump Charge"] = {
121752,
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
["Obsidian Nightwing"] = {
121820,
},
["Shado-Pan Rope Aura"] = {
121831,
},
["Socket Klaxxi Resonating Crystal"] = {
121833,
},
["Sapphire Panther"] = {
121836,
121842,
},
["Jade Panther"] = {
121837,
121844,
},
["Ruby Panther"] = {
121838,
121841,
},
["Sunstone Panther"] = {
121839,
121843,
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
127266,
129078,
417736,
417759,
417778,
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
["BA-BAM!"] = {
121879,
121918,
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
["Mug Collected"] = {
121906,
},
["Keg Collected"] = {
121907,
131760,
},
["Eating the Orange"] = {
121909,
},
["Scurvy"] = {
121910,
121914,
141962,
},
["Calling the Birds"] = {
121911,
},
["Vitamin C"] = {
121913,
141517,
142132,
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
["Angry Monkey Stare"] = {
121937,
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
["Bo's Refreshment"] = {
121941,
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
121949,
122359,
123227,
123265,
123278,
123279,
123280,
123409,
123410,
123411,
123412,
123413,
123414,
123415,
124366,
124367,
124374,
124376,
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
121958,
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
["Jungle Bomber"] = {
121965,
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
121981,
121982,
121984,
128303,
128322,
128324,
128325,
128326,
329521,
329836,
329858,
424077,
424195,
},
["Enchant Weapon - Magic Weapon"] = {
121988,
},
["Magic Weapon (DND)"] = {
121992,
},
["Amber Scalpel"] = {
121994,
121995,
},
["Molten Amber"] = {
122004,
122005,
},
["Enchantment Passive Test"] = {
122008,
},
["Throw Flaming Mug"] = {
122010,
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
122064,
122123,
128425,
128427,
128428,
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
["Copy Health"] = {
122074,
},
["Proc on Any Harmful Hit"] = {
122077,
},
["Fear of Death"] = {
122078,
296810,
},
["Bomb Runner"] = {
122079,
},
["Beach Bomb"] = {
122080,
},
["The Klaxxi Council: Trigger Set 01"] = {
122084,
},
["The Klaxxi Council: Trigger Kil'ruk 01"] = {
122085,
},
["Beach Bomb Kaboom"] = {
122087,
},
["Escort In Progress"] = {
122088,
122089,
},
["Fiery Aura LARGE"] = {
122091,
},
["Bamboozled"] = {
122099,
307819,
},
["Cannon Flare"] = {
122101,
},
["Cannon Impact"] = {
122103,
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
["Fear of Abandonment"] = {
122119,
},
["Fear of Heights"] = {
122120,
1301304,
1301323,
1301325,
1301327,
1301329,
1302835,
1313538,
1321888,
1329772,
},
["Very Bad Yak"] = {
122124,
},
["Corrosive Resin Pool"] = {
122125,
},
["Throw Keg Visual"] = {
122129,
},
["Free Serpent"] = {
122132,
},
["Timberhusk"] = {
122134,
},
["Summon Ghosts from Urns - Summons"] = {
122137,
},
["Summon Unga Ambusher"] = {
122148,
},
["Quickening"] = {
122149,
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
["Support of Rikkitun"] = {
122153,
},
["Kil'ruk Misdirection"] = {
122156,
},
["Steel Claws"] = {
122157,
},
["Angel of Death"] = {
122158,
123075,
131767,
141859,
148652,
},
["Pandaren Brewpack"] = {
122159,
},
["Bomb's Away!"] = {
122160,
122207,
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
157742,
157744,
157756,
449248,
449276,
449277,
449279,
1222466,
1222468,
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
["Ancient Hozen Remedy"] = {
122190,
},
["Bo's Rejuvenating Mist"] = {
122192,
122194,
123898,
123908,
126667,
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
["Jade Burn"] = {
122211,
},
["Jade Blaze Periodic (DNT)"] = {
122212,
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
["Scan for Cannonneers"] = {
122247,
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
122273,
},
["Wasteland Sigil"] = {
122267,
122274,
},
["Wasteland Emblem"] = {
122268,
122275,
},
["Wasteland Insignia"] = {
122269,
122276,
},
["Wasteland Badge"] = {
122270,
122277,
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
122281,
427296,
428439,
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
["Psyfiend Visual"] = {
122300,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts"] = {
122308,
},
["Mark of the Catacombs"] = {
122309,
122319,
},
["Sigil of the Catacombs"] = {
122310,
122320,
},
["Emblem of the Catacombs"] = {
122311,
122321,
},
["Medallion of the Catacombs"] = {
122312,
122322,
},
["Symbol of the Catacombs"] = {
122313,
122323,
},
["Sigil of Compassion"] = {
122314,
122324,
},
["Sigil of Fidelity"] = {
122315,
122325,
},
["Sigil of Grace"] = {
122316,
122326,
},
["Sigil of Patience"] = {
122317,
122327,
},
["Sigil of Devotion"] = {
122318,
122328,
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
["Sonic Ring Visual [DNT]"] = {
122334,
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
["Corrosive Aura"] = {
122348,
122349,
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
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Clear Barrel Delivery"] = {
122363,
},
["Death Plane"] = {
122364,
140833,
140834,
140835,
140836,
140837,
140838,
157359,
415821,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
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
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Barrel Drop"] = {
122376,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Zhu's Despair: Quintessence Repo Yi-Mo"] = {
122384,
},
["Forcecast Barrel Drop"] = {
122385,
},
["Ironscale Leg Armor"] = {
122386,
124128,
},
["Shadowleather Leg Armor"] = {
122387,
124129,
},
["Angerhide Leg Armor"] = {
122388,
124127,
},
["Amber Strike"] = {
122389,
},
["Shoot Crossbow"] = {
122391,
165426,
182106,
276657,
377722,
},
["Greater Cerulean Spellthread"] = {
122392,
125555,
},
["Greater Pearlescent Spellthread"] = {
122393,
125554,
},
["Struggle for Control"] = {
122395,
},
["Fire the Defender"] = {
122397,
},
["Amber Explosion"] = {
122398,
122402,
133603,
143967,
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
239081,
239082,
239083,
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
359951,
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
["Pitch-tipped Arrow"] = {
122423,
126328,
129119,
},
["Lit Brew Fire"] = {
122424,
},
["Summon Sonic Rings - Zig Zag - Leg B"] = {
122426,
},
["Summon Sonic Rings - Zag Zig - Leg B"] = {
122427,
},
["Summon Sonic Rings - Zig Zag - Leg C"] = {
122428,
},
["Summon Sonic Rings - Zag Zig - Leg C"] = {
122429,
},
["Summon Sonic Rings - Zig Zag - Leg D"] = {
122430,
},
["Summon Sonic Rings - Zag Zig - Leg D"] = {
122431,
},
["Summon Sonic Rings - 72 Left"] = {
122432,
},
["Summon Sonic Rings - 72 Right"] = {
122433,
},
["Summon Sonic Rings - 90 Left"] = {
122434,
},
["Summon Sonic Rings - 90 Right"] = {
122435,
},
["Popped Cork"] = {
122436,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Sha Active"] = {
122438,
},
["Attenuation"] = {
122440,
122444,
122448,
122454,
122474,
122479,
122496,
122497,
122513,
122514,
123721,
123722,
127834,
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
122466,
122469,
},
["Dematerialize"] = {
122464,
122465,
353361,
353362,
357819,
360560,
453199,
461456,
461498,
1235581,
1239327,
},
["Touch of Karma"] = {
122470,
124280,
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
204593,
204597,
},
["Aspect of the Cheetah"] = {
122489,
186257,
186258,
186283,
203233,
263829,
343241,
356781,
391082,
391337,
},
["Aspect of the Pack"] = {
122490,
},
["Summon Sonic Rings - Five Spokes"] = {
122491,
},
["Summon Sonic Rings - 144 Left"] = {
122494,
},
["Summon Sonic Rings - 144 Right"] = {
122495,
},
["Cosmetic Shadow Channel"] = {
122499,
177757,
184330,
184801,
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
122504,
123020,
},
["Generic - Unregister with Demon Creator as Health Listener"] = {
122505,
},
["Trigger Lao-Chin Holdout Finished Line"] = {
122508,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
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
["Burn Mantid Corpse"] = {
122523,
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
["Amber Carapace"] = {
122540,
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
["Concentrated Mutation"] = {
122556,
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
["Masterwork Spiritguard Helm"] = {
122592,
},
["Masterwork Spiritguard Shoulders"] = {
122593,
},
["Masterwork Spiritguard Breastplate"] = {
122594,
},
["Masterwork Spiritguard Gauntlets"] = {
122595,
},
["Masterwork Spiritguard Legplates"] = {
122596,
},
["Masterwork Spiritguard Bracers"] = {
122597,
},
["Masterwork Spiritguard Boots"] = {
122598,
},
["Masterwork Spiritguard Belt"] = {
122599,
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
["Contender's Revenant Helm"] = {
122616,
},
["Contender's Revenant Shoulders"] = {
122617,
},
["Contender's Revenant Breastplate"] = {
122618,
},
["Contender's Revenant Gauntlets"] = {
122619,
},
["Contender's Revenant Legplates"] = {
122620,
},
["Contender's Revenant Bracers"] = {
122621,
},
["Contender's Revenant Boots"] = {
122622,
},
["Contender's Revenant Belt"] = {
122623,
},
["Contender's Spirit Helm"] = {
122624,
},
["Contender's Spirit Shoulders"] = {
122625,
},
["Contender's Spirit Breastplate"] = {
122626,
},
["Contender's Spirit Gauntlets"] = {
122627,
},
["Contender's Spirit Legplates"] = {
122628,
},
["Contender's Spirit Bracers"] = {
122629,
},
["Contender's Spirit Boots"] = {
122630,
},
["Contender's Spirit Belt"] = {
122631,
},
["Living Steel Belt Buckle"] = {
122632,
131467,
},
["Ghostly Skeleton Key"] = {
122633,
130100,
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
["Masterwork Lightsteel Shield"] = {
122642,
},
["Masterwork Spiritguard Shield"] = {
122643,
},
["Masterwork Forgewire Axe"] = {
122644,
},
["Masterwork Ghost-Forged Blade"] = {
122645,
},
["Masterwork Phantasmal Hammer"] = {
122646,
},
["Masterwork Spiritblade Decimator"] = {
122647,
},
["Masterwork Ghost Shard"] = {
122648,
},
["Ghost Reaver's Breastplate"] = {
122649,
},
["Ghost Reaver's Gauntlets"] = {
122650,
},
["Living Steel Breastplate"] = {
122651,
},
["Living Steel Gauntlets"] = {
122652,
},
["Breastplate of Ancient Steel"] = {
122653,
},
["Gauntlets of Ancient Steel"] = {
122654,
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
122696,
},
["Charm of Ten Songs"] = {
122687,
122697,
},
["Braid of Ten Songs"] = {
122688,
122698,
},
["Knot of Ten Songs"] = {
122689,
122699,
},
["Fearwurm Badge"] = {
122690,
122700,
},
["Relic of Kypari Zar"] = {
122691,
122701,
},
["Sigil of Kypari Zar"] = {
122692,
122702,
},
["Emblem of Kypari Zar"] = {
122693,
122703,
},
["Insignia of Kypari Zar"] = {
122694,
122704,
},
["Badge of Kypari Zar"] = {
122695,
122705,
},
["Noise Cancelling"] = {
122706,
122707,
},
["Grand Expedition Yak"] = {
122708,
122729,
},
["Force and Verve"] = {
122713,
122718,
314333,
314385,
314431,
314432,
},
["Lorewalkers' Alacrity"] = {
122714,
},
["Portal Effect: Shado-Pan Garrison"] = {
122716,
138816,
138819,
},
["Portal: Shado-Pan Garrison"] = {
122717,
138818,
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
["Portal: Shan'ze Dao"] = {
122726,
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
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Jade Raccoon Despawn"] = {
122733,
},
["Cones Broken"] = {
122737,
},
["Convert"] = {
122740,
123119,
308380,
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
["Fishy"] = {
122748,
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
122761,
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
122768,
125843,
},
["Forcecast Ping Fighter"] = {
122772,
},
["Ping Fighter"] = {
122776,
},
["Diffuse Magic"] = {
122783,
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
122824,
147984,
},
["Shado-Pan Bandage"] = {
122829,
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
122853,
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
["Sun Breath"] = {
122855,
123105,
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
["QA Test Stun"] = {
122865,
},
["QA Test Root"] = {
122866,
},
["QA Test Proc Root"] = {
122867,
},
["QA Test Proc Stun"] = {
122868,
},
["QA Test Fear"] = {
122869,
},
["QA Test Horror"] = {
122870,
},
["Dog Taunt"] = {
122875,
},
["QA Test Disarm"] = {
122876,
},
["QA Test Cyclone"] = {
122878,
},
["QA Test Incapacitate (Mez DR)"] = {
122879,
122880,
},
["Unstable Bolt"] = {
122881,
122907,
122938,
},
["QA Test Silence"] = {
122882,
},
["QA Test Charm"] = {
122883,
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
["QA Test Damage Absorb"] = {
122892,
},
["QA Test Heal Absorb"] = {
122893,
},
["Skittering Relic"] = {
122896,
122901,
},
["Skittering Sigil"] = {
122897,
122902,
},
["Skittering Emblem"] = {
122898,
122903,
},
["Skittering Insignia"] = {
122899,
122904,
},
["Skittering Badge"] = {
122900,
122905,
},
["QA Test -100% Energy Regen"] = {
122906,
},
["QA Test Cast 50% Speed Reduction"] = {
122909,
},
["QA Test Cast 100% Speed Reduction"] = {
122910,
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
122922,
},
["Golden Dream Sigil"] = {
122918,
122923,
},
["Golden Dream Emblem"] = {
122919,
122924,
},
["Golden Dream Insignia"] = {
122920,
122925,
},
["Golden Dream Badge"] = {
122921,
122926,
},
["Dog Leap Boss"] = {
122927,
122929,
122932,
},
["Clear Throat"] = {
122933,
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
["Attenuating"] = {
122970,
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
1251392,
1251393,
1285978,
},
["Celestial Storm"] = {
122976,
123013,
138634,
138637,
198053,
1234752,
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
210086,
1235476,
1257704,
1302361,
},
["Terrorize"] = {
123011,
123012,
123018,
434779,
434808,
},
["Volatile Amber"] = {
123014,
123198,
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
123364,
123366,
},
["Mantid Barrel Interact"] = {
123035,
},
["Fright"] = {
123036,
},
["Player Throw Barrel"] = {
123039,
},
["Mindbender"] = {
123040,
132604,
200174,
284485,
292573,
382109,
1230339,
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
["Power Leech"] = {
123050,
200010,
262484,
262485,
284621,
284622,
343727,
},
["Kaz'tik Emerges Ground Effect"] = {
123053,
},
["Summon Stunned Whitepetal Carp"] = {
123056,
},
["Destabilize"] = {
123059,
157657,
163466,
263902,
334688,
334695,
351091,
351092,
352886,
359688,
372632,
408805,
413070,
},
["Break Free"] = {
123060,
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
["Pungency"] = {
123081,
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
123121,
123249,
141355,
141415,
141426,
141492,
141493,
141494,
160932,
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
["CK TEST STATE FX"] = {
123131,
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
["Dreadbrew"] = {
123145,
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
123155,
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
["Crimson Riding Crane"] = {
123160,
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
["Kafa Yak"] = {
123182,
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
["Sun Breath Trigger"] = {
123185,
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
["Toss Explosive Barrel"] = {
123199,
},
["Preserved in Amber: Summon Bunny"] = {
123200,
},
["Transform: Kil'ruk the Wind-Reaver"] = {
123202,
},
["Summon Dominated Saurok"] = {
123203,
},
["Shao-Tien Domination"] = {
123205,
125156,
},
["Mogu'shan Palace - Loot Jade Quilen"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilen Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilen Summon"] = {
123208,
},
["Referee Aura"] = {
123209,
},
["Worldstate Update"] = {
123210,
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
["Summon Jade Quilen for Looting"] = {
123224,
},
["Ruining Fork"] = {
123226,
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
["Summon Dominated Saurok Boss"] = {
123247,
},
["Protect"] = {
123250,
123493,
123494,
123505,
130589,
130590,
130592,
221521,
221524,
221528,
},
["Quarrel"] = {
123251,
123253,
},
["Dread Shadows Cancel"] = {
123252,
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
["Burn Shao-Tien Banner"] = {
123301,
},
["Uncage Pet"] = {
123302,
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
["Night Sky"] = {
123318,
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
["Ambush Quest Credit"] = {
123337,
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
243156,
244118,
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
272922,
273311,
275035,
275474,
277759,
280397,
280399,
280558,
280603,
281453,
285941,
293061,
296353,
298547,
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
1231769,
1259611,
},
["Player Farm - Summon Bursting Juicycrunch Carrot"] = {
123360,
},
["Plant Juicycrunch Carrot"] = {
123361,
},
["Throw Juicycrunch Carrot Seeds"] = {
123362,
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
["Plant Scallions"] = {
123388,
},
["Throw Scallion Seeds"] = {
123389,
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
["Spinning Fire Blossom"] = {
123407,
202077,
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
["Vital Strikes"] = {
123421,
},
["Arterial Bleeding"] = {
123422,
},
["Ride Vehicle (Front Right Leg)"] = {
123430,
},
["Ride Vehicle (Front Left Leg)"] = {
123431,
},
["Ride Vehicle (Back Left Leg)"] = {
123432,
},
["Ride Vehicle (Back Right Leg)"] = {
123433,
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
123467,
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
123456,
134816,
142210,
149025,
155568,
161360,
163570,
182000,
185404,
186282,
186284,
187976,
194066,
199479,
199480,
199482,
200030,
202362,
210215,
220836,
222594,
226756,
227504,
235657,
235830,
236758,
241920,
243439,
249913,
250927,
255919,
258652,
263427,
264927,
269299,
275510,
276648,
277254,
288816,
293513,
295015,
295219,
297248,
297250,
297251,
300587,
303089,
303094,
303927,
306308,
307209,
307415,
308568,
309861,
311287,
316514,
321184,
324310,
344828,
361906,
361907,
361908,
395073,
395384,
400000,
413223,
416075,
416106,
425698,
427825,
429238,
430146,
434267,
436653,
436685,
437545,
438951,
452025,
453352,
453789,
453795,
453805,
453806,
456678,
462293,
469729,
1213284,
1225971,
1226643,
1232551,
1233431,
1241798,
1256372,
1260213,
1272354,
1274960,
1290539,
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
252331,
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
["Plant Mogu Pumpkin"] = {
123485,
},
["Throw Mogu Pumpkin Seeds"] = {
123486,
},
["Jawbone Slam"] = {
123490,
},
["Cyclone Armor"] = {
123491,
},
["Mend Leg"] = {
123495,
123796,
},
["Lightning Shielded"] = {
123496,
},
["Gale Force Winds"] = {
123497,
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
1306116,
},
["Living Amber"] = {
123498,
123501,
291556,
},
["Windburst"] = {
123499,
153719,
204147,
204475,
204477,
214812,
223114,
226872,
385098,
385106,
},
["Undying Devotion"] = {
123502,
1291727,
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
["Summon Dominated Pandaren"] = {
123511,
125149,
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
["Plant Red Blossom Leek"] = {
123535,
},
["Throw Red Blossom Leek Seeds"] = {
123537,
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
["Plant Pink Turnip"] = {
123565,
},
["Throw Pink Turnip Seeds"] = {
123566,
},
["Throw White Turnip Seeds"] = {
123567,
},
["Plant White Turnip"] = {
123568,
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
123599,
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
124305,
124324,
124783,
124785,
130908,
1252373,
1252413,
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
["Final Moments"] = {
123619,
},
["Clouded Reflection"] = {
123620,
},
["Zealous Rush"] = {
123622,
123626,
123638,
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
293986,
300628,
},
["Scary Fog"] = {
123705,
123712,
123797,
},
["Eyes of the Empress"] = {
123707,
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
["Servant of the Empress"] = {
123713,
123723,
},
["The Light of Day"] = {
123716,
123717,
123816,
131988,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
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
248831,
466063,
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
["Plant Snakeroot Seed"] = {
123773,
},
["Plant Enigma Seed"] = {
123774,
},
["Plant Magebulb Seed"] = {
123775,
},
["Plant Soybean Seed"] = {
123776,
},
["Plant Ominous Seed"] = {
123777,
},
["Terrible Turnip"] = {
123778,
},
["Glyph of the Blazing Trail"] = {
123779,
123781,
},
["Blazing Trail"] = {
123780,
197521,
231911,
231912,
376754,
376756,
388728,
388759,
},
["Plant Autumn Blossom Tree"] = {
123782,
},
["Kegs on a Boat"] = {
123783,
},
["Red Cricket"] = {
123784,
},
["Break Amber: Summon Amber"] = {
123785,
124105,
},
["Cry of Terror"] = {
123788,
123792,
282690,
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
314306,
},
["Trigger Lightning Trap"] = {
123800,
},
["The Spring Drifter"] = {
123806,
125019,
},
["Pheromones of Zeal"] = {
123811,
123812,
123833,
124018,
},
["Sha Energy"] = {
123819,
125296,
125464,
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
123845,
123846,
125638,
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
344951,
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
436271,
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
["Immolate Visual Silent"] = {
123853,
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
123873,
123878,
123879,
123881,
},
["Farm Magic Dust Poof"] = {
123880,
},
["Amber Scorpion"] = {
123886,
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
["Plant Spring Blossom Tree"] = {
123890,
},
["Plant Winter Blossom Tree"] = {
123891,
},
["Plant Autumn Blossom Sapling"] = {
123892,
},
["Plant Spring Blossom Seed"] = {
123893,
},
["Plant Winter Blossom Sapling"] = {
123894,
},
["Plant Kyparite Seed"] = {
123895,
},
["Summon Shomi (Balloon Ride)"] = {
123896,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Trigger Shomi Ruins Response"] = {
123899,
},
["Invoke Xuen, the White Tiger"] = {
123904,
331643,
358518,
},
["Sprite Sit"] = {
123906,
},
["Statue Frozen SitGround"] = {
123907,
},
["Face Snake"] = {
123909,
},
["Achievement Updater"] = {
123910,
123912,
},
["Face-Eating Snake Trap"] = {
123913,
},
["Treant's Rage"] = {
123914,
},
["Feeling Laid Back"] = {
123915,
},
["Seed of Doubt"] = {
123916,
123944,
126149,
322892,
324001,
335907,
},
["Lazy Fume Trap"] = {
123917,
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
255363,
279777,
280093,
298707,
302648,
311190,
312451,
312461,
316844,
317008,
322350,
359936,
367764,
377990,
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
["Fear Self Forever"] = {
123954,
},
["Flameline"] = {
123959,
123960,
},
["Cosmetic - Kneel and Use"] = {
123964,
230497,
281448,
},
["Trailblaze"] = {
123968,
123969,
123970,
123971,
123972,
123973,
123975,
123976,
123977,
},
["Mod Scale 95-120%"] = {
123978,
127595,
127596,
191450,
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
1328164,
1328184,
1328197,
1328199,
1328202,
1328204,
1328250,
},
["Hozen Faction Set"] = {
123984,
124141,
},
["Chi Burst"] = {
123986,
125817,
130654,
148135,
148729,
207533,
260535,
261682,
353938,
460485,
460490,
461404,
},
["AI Cast Hozen Faction"] = {
123989,
},
["Garalon Cosmetic Intro"] = {
123991,
},
["Azure Cloud Serpent"] = {
123992,
},
["Golden Cloud Serpent"] = {
123993,
},
["Crackling Tiger Lightning"] = {
123996,
125930,
125932,
},
["Wild Cleave"] = {
123997,
123998,
369563,
395753,
},
["Crackling Tiger Lightning Driver"] = {
123999,
360832,
},
["Tiny Goldfish"] = {
124000,
},
["Hozen-Slayer"] = {
124001,
124013,
},
["Frantic"] = {
124004,
1243765,
1243948,
1287366,
},
["Solid Footing"] = {
124005,
},
["Test - Holy Avenger Cosmetic"] = {
124006,
},
["Tiger Leap"] = {
124007,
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
151548,
172623,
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
124028,
124030,
124139,
124140,
124793,
150997,
150999,
151000,
},
["Viseclaw Soup"] = {
124029,
},
["Krasarang Fritters"] = {
124032,
},
["+8 Fishing"] = {
124034,
},
["Rafting Visual, Fishing Barrel"] = {
124035,
},
["Anglers Fishing Raft"] = {
124036,
},
["Quest - Kun-Lai - Move Player Back to Start Point (halfway)"] = {
124037,
},
["Agitate Pool"] = {
124039,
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
124072,
171180,
171183,
259343,
259344,
263775,
269901,
271147,
272456,
278667,
278668,
377383,
450507,
1260682,
1260683,
1260684,
1288455,
1288457,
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
124081,
198487,
388609,
388668,
405426,
405430,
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
124091,
124628,
},
["Sticky Resin"] = {
124092,
124095,
124097,
124310,
124695,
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
124116,
124125,
},
["Sha Can Awe: Despawn Anduin Guardian"] = {
124117,
},
["Sha-Touched Leg Armor"] = {
124118,
124124,
},
["Brutal Leg Armor"] = {
124119,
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
124152,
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
124172,
124173,
},
["Burn Shao-Tien Tent"] = {
124174,
},
["Spearthrower Cosmetic"] = {
124177,
},
["Unlocking Shao-Tien Cage"] = {
124178,
},
["Trigger Shomi Ruins Response 01"] = {
124179,
},
["+4 Skinning"] = {
124181,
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
["Venom Bomb"] = {
124201,
124205,
303382,
303384,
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
124284,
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
["Store Transformation"] = {
124281,
},
["Drink Vial"] = {
124282,
124298,
124299,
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
["Place Gas Bomb"] = {
124301,
},
["Hui Knuckle"] = {
124303,
},
["He's Poison Trap"] = {
124308,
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
["Gather Eye"] = {
124323,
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
["Dragon Gun Flames"] = {
124347,
},
["Amber Stream"] = {
124348,
},
["+4 Mining Skill"] = {
124349,
},
["+3 Mining, Skinning, and Herbalism"] = {
124351,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["+4 Herbalism"] = {
124353,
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
["Thundering Jade Cloud Serpent"] = {
124408,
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
["Fel Incinerate"] = {
124472,
128658,
179096,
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
124507,
178173,
213458,
213460,
213464,
213816,
214416,
214417,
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
["Douse Brazier Fires"] = {
124528,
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
["Cataclysmic Gladiator's Twilight Drake"] = {
124550,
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
["Contender's Wyrmhide Helm"] = {
124587,
},
["Contender's Wyrmhide Shoulders"] = {
124588,
},
["Contender's Wyrmhide Chestguard"] = {
124589,
},
["Contender's Wyrmhide Gloves"] = {
124590,
},
["Contender's Wyrmhide Leggings"] = {
124591,
},
["Contender's Wyrmhide Bracers"] = {
124592,
},
["Contender's Wyrmhide Boots"] = {
124593,
},
["Contender's Wyrmhide Belt"] = {
124594,
},
["Contender's Scale Helm"] = {
124595,
},
["Contender's Scale Shoulders"] = {
124596,
},
["Contender's Scale Chestguard"] = {
124597,
},
["Contender's Scale Gloves"] = {
124598,
},
["Contender's Scale Leggings"] = {
124599,
},
["Contender's Scale Bracers"] = {
124600,
},
["Contender's Scale Boots"] = {
124601,
},
["Contender's Scale Belt"] = {
124602,
},
["Contender's Leather Helm"] = {
124603,
},
["Contender's Leather Shoulders"] = {
124604,
},
["Contender's Leather Chestguard"] = {
124605,
},
["Contender's Leather Gloves"] = {
124606,
},
["Contender's Leather Leggings"] = {
124607,
},
["Contender's Leather Bracers"] = {
124608,
},
["Contender's Leather Boots"] = {
124609,
},
["Contender's Leather Belt"] = {
124610,
},
["Contender's Dragonscale Helm"] = {
124611,
},
["Contender's Dragonscale Shoulders"] = {
124612,
},
["Contender's Dragonscale Chestguard"] = {
124613,
},
["Contender's Dragonscale Gloves"] = {
124614,
},
["Contender's Dragonscale Leggings"] = {
124615,
},
["Contender's Dragonscale Bracers"] = {
124616,
},
["Contender's Dragonscale Boots"] = {
124617,
},
["Contender's Dragonscale Belt"] = {
124618,
},
["Greyshadow Chestguard"] = {
124619,
},
["Greyshadow Gloves"] = {
124620,
},
["Wildblood Vest"] = {
124621,
},
["Wildblood Gloves"] = {
124622,
},
["Lifekeeper's Robe"] = {
124623,
},
["Lifekeeper's Gloves"] = {
124624,
},
["Chestguard of Earthen Harmony"] = {
124625,
},
["Gloves of Earthen Harmony"] = {
124626,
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
["Chestguard of Nemeses"] = {
124638,
},
["Murderer's Gloves"] = {
124639,
},
["Nightfire Robe"] = {
124640,
},
["Liferuned Leather Gloves"] = {
124641,
},
["Stormbreaker Chestguard"] = {
124642,
},
["Fists of Lightning"] = {
124643,
},
["Raiment of Blood and Bone"] = {
124644,
},
["Raven Lord's Gloves"] = {
124645,
},
["Quest - General Trigger 1 to Farmhand QG"] = {
124646,
},
["Great Wall Corner B Destroyed"] = {
124656,
},
["Potion of Mazu's Breath"] = {
124657,
},
["Imperial Quilen"] = {
124659,
},
["Lucky Quilen Cub"] = {
124660,
},
["Mogu Prison Rune"] = {
124665,
129579,
},
["Sonic Pulse Visual"] = {
124668,
},
["Summon Sonic Pulse"] = {
124669,
},
["Spiteful End"] = {
124674,
131409,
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
["Amber Extract"] = {
124679,
},
["Enveloping Mist"] = {
124682,
209193,
212414,
227345,
231605,
274062,
317602,
344008,
344240,
},
["Consuming Hate"] = {
124683,
124685,
},
["Infected"] = {
124689,
124696,
166628,
182098,
202167,
266008,
388461,
},
["Pure Hate"] = {
124690,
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
["Disabling Poison"] = {
124715,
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
["Sonic Emission"] = {
124729,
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
124781,
124788,
126739,
},
["Krasarang Wild Brew"] = {
124782,
124791,
124792,
124853,
},
["Double Phase Update! What does it mean?!"] = {
124784,
},
["Shadow Detonation"] = {
124797,
124956,
124975,
232512,
232513,
232514,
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
["Poison-Drenched Armor"] = {
124821,
},
["Destroy Will"] = {
124824,
},
["Brew Strike"] = {
124825,
124828,
124830,
124831,
124834,
124848,
125263,
},
["Kaz'tik Force Cast on Player"] = {
124826,
},
["Poison Fumes"] = {
124827,
},
["Staggering Strike"] = {
124829,
},
["Ankle  Bite"] = {
124832,
},
["Imbued Poison"] = {
124833,
},
["Claw Attack"] = {
124839,
},
["Enrage Hatchling"] = {
124840,
},
["Amassing Darkness"] = {
124842,
124843,
124844,
},
["Summon Coldbite Hatchlings"] = {
124846,
},
["Consuming Terror"] = {
124847,
124849,
125459,
},
["By The Sea Abandon Clean Up Master"] = {
124852,
},
["Barrel of Fireworks"] = {
124858,
124901,
125035,
443461,
443465,
443475,
443478,
447369,
},
["Corrosive Sting"] = {
124859,
384474,
},
["Rain Dance"] = {
124860,
124864,
124866,
124867,
290250,
1264306,
1264316,
1264317,
1264318,
},
["Visions of Demise"] = {
124862,
124863,
124868,
140115,
140385,
154635,
154636,
},
["Setup Barrel of Fireworks"] = {
124870,
124871,
124900,
},
["NEW The Mission: Summon Stealth Bomber 1"] = {
124898,
},
["Fireworks Explosion"] = {
124904,
},
["Sha of Fear"] = {
124905,
},
["Shao-Tien Torch"] = {
124906,
},
["Douse Roof Fire"] = {
124907,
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
124911,
124914,
124970,
125267,
125337,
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
124950,
131798,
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
["Mist-Hopper Emergency Buoy"] = {
124960,
},
["Summon Spittle Puddle"] = {
124962,
},
["Mortar Blast"] = {
124963,
144315,
144316,
144556,
145407,
146027,
148869,
148870,
148871,
148872,
156531,
159112,
159307,
160191,
},
["Give Ancient Pandaren Fishing Pole"] = {
124964,
124973,
},
["Quest - Shadow Detonation Targetting"] = {
124965,
},
["Nature's Vigil"] = {
124974,
124988,
124991,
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
["Great Wall Corner A Destroyed"] = {
124995,
},
["Rescue Cornerered Villager Ping"] = {
124996,
},
["Great Wall Corner C Destroyed"] = {
124999,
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
125011,
211012,
233696,
},
["Snapclaw Snack"] = {
125016,
},
["Gift of Amber"] = {
125021,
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
125027,
125029,
125284,
},
["Quest - Deep Breath Targetting"] = {
125031,
},
["Pulse Wave"] = {
125032,
125034,
},
["Shield Bearer"] = {
125037,
125285,
157945,
},
["Deep Breath Effect"] = {
125040,
},
["Defense Location"] = {
125041,
},
["Fetch"] = {
125048,
125050,
125056,
159192,
159193,
159194,
},
["Pull Thresher Teeth"] = {
125055,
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
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Waking Kovok"] = {
125066,
125636,
},
["Perfectly Cooked Instant Noodles"] = {
125067,
},
["Amber Spew"] = {
125069,
125072,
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
172775,
},
["Net Launcher Periodic"] = {
125083,
},
["Invading Your Mind"] = {
125088,
},
["Amber Spray"] = {
125093,
131655,
},
["Retreat"] = {
125098,
125100,
125119,
191441,
226361,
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
125125,
125128,
125272,
167732,
214921,
},
["Spicy Salmon"] = {
125120,
},
["Wildfowl Ginseng Soup"] = {
125121,
},
["Rice Pudding"] = {
125122,
},
["Spicy Vegetable Chips"] = {
125123,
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
125141,
126492,
126532,
},
["Great Banquet of the Grill"] = {
125142,
126494,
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
["Rising Tiger Kick"] = {
125152,
},
["Pandaren Gem Mining"] = {
125153,
},
["Carrying Grouper"] = {
125157,
333952,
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
["Ancient Pandaren Fishing Charm"] = {
125167,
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
125180,
250030,
250043,
250048,
250467,
254269,
274149,
278891,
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
["Writ of Venom"] = {
125185,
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
["Spirit Sting"] = {
125236,
},
["Terrified Grummle"] = {
125239,
},
["Tear through reality"] = {
125240,
},
["Voidcloud"] = {
125241,
},
["Harpoon Cannon"] = {
125243,
474540,
474544,
474548,
474550,
474634,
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
["Rons's Test Misc"] = {
125255,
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
["Writ of Dispersion"] = {
125274,
},
["Censure of Agony"] = {
125278,
},
["Throw Nets"] = {
125281,
},
["Kafa Boost"] = {
125282,
450669,
1289374,
},
["Double-Blade Lunge"] = {
125286,
125288,
},
["Leeching Fingers"] = {
125290,
},
["Flame Shell"] = {
125292,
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
["Instakill Defense"] = {
125320,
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
["Quilen Reaction - Melee"] = {
125332,
},
["Quilen Aura - Melee"] = {
125333,
},
["Quilen Aura - Periodic Check for Players"] = {
125334,
},
["Quilen Aura - Periodically Check for Players"] = {
125335,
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
125375,
},
["Spitballing"] = {
125358,
},
["Mind Weakening"] = {
125360,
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
["Raggis Ride Vehicle"] = {
125386,
},
["Fire Line"] = {
125391,
125392,
125399,
133606,
133607,
133609,
185886,
185897,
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
["Burrow Charge - Pick a Target"] = {
125400,
},
["Fire Lines"] = {
125404,
125405,
133610,
133611,
133614,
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
459679,
459683,
459685,
468129,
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
125429,
},
["Slice Bone"] = {
125431,
125436,
},
["Amber Infusion"] = {
125432,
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
133994,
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
221873,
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
["Ignitable Oil"] = {
125477,
},
["Pick Marsh Lily"] = {
125479,
},
["Searing Slash"] = {
125480,
246444,
},
["Lightweave"] = {
125487,
},
["Darkglow"] = {
125488,
},
["Burning Sting"] = {
125490,
},
["Shield Breaker"] = {
125492,
125493,
125506,
125507,
},
["Frying Pan Strike"] = {
125494,
},
["Amber Globule"] = {
125498,
125501,
142189,
142190,
},
["Amber Beacon"] = {
125502,
},
["Spin of the Stars"] = {
125504,
},
["Ambergeddon"] = {
125508,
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
["Contender's Silk Cowl"] = {
125531,
},
["Contender's Silk Amice"] = {
125532,
},
["Contender's Silk Raiment"] = {
125533,
},
["Contender's Silk Handwraps"] = {
125534,
},
["Contender's Silk Pants"] = {
125535,
},
["Contender's Silk Cuffs"] = {
125536,
},
["Contender's Silk Footwraps"] = {
125537,
},
["Contender's Silk Belt"] = {
125538,
},
["Contender's Satin Cowl"] = {
125539,
},
["Contender's Satin Amice"] = {
125540,
},
["Contender's Satin Raiment"] = {
125541,
},
["Contender's Satin Handwraps"] = {
125542,
},
["Contender's Satin Pants"] = {
125543,
},
["Contender's Satin Cuffs"] = {
125544,
},
["Contender's Satin Footwraps"] = {
125545,
},
["Contender's Satin Belt"] = {
125546,
},
["Spelltwister's Grand Robe"] = {
125547,
},
["Spelltwister's Gloves"] = {
125548,
},
["Robes of Creation"] = {
125549,
},
["Gloves of Creation"] = {
125550,
},
["Bolt of Windwool Cloth"] = {
125551,
},
["Pearlescent Spellthread"] = {
125552,
131863,
},
["Cerulean Spellthread"] = {
125553,
131862,
},
["Royal Satchel"] = {
125556,
},
["Imperial Silk"] = {
125557,
},
["Robe of Eternal Rule"] = {
125558,
},
["Imperial Silk Gloves"] = {
125559,
},
["Legacy of the Emperor"] = {
125560,
},
["Touch of the Light"] = {
125561,
},
["Saurok Waterfall"] = {
125563,
},
["Cosmetic - Sleep Zzz - Small Zs"] = {
125567,
189742,
},
["Crashing Slash"] = {
125568,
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
282205,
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
125594,
126495,
126541,
},
["Great Banquet of the Wok"] = {
125595,
126496,
},
["Banquet of the Pot"] = {
125596,
126497,
126542,
},
["Great Banquet of the Pot"] = {
125597,
126498,
},
["Banquet of the Steamer"] = {
125598,
126499,
126543,
},
["Great Banquet of the Steamer"] = {
125599,
126500,
},
["Banquet of the Oven"] = {
125600,
126501,
126544,
},
["Great Banquet of the Oven"] = {
125601,
126502,
},
["Banquet of the Brew"] = {
125602,
126503,
126545,
},
["Great Banquet of the Brew"] = {
125603,
126504,
},
["Heavy Rain"] = {
125605,
246795,
},
["Aim!"] = {
125609,
},
["Ruk-Ruk Rocket"] = {
125612,
},
["Ruk-Ruk's Rocket"] = {
125613,
},
["Kill Credit - Heal Battle Pets Quest"] = {
125614,
},
["Cart Control Capture Point Unit East"] = {
125620,
430211,
},
["Jade Lightning Strike"] = {
125626,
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
["Call for Nomi"] = {
125634,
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
125989,
},
["Kovok Force Cast Summon"] = {
125642,
},
["Arcane Unmaking"] = {
125645,
},
["Parasitic Clutch"] = {
125652,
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
["Banana Infused Rum"] = {
125686,
126655,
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
125887,
},
["Cho's Fireworks"] = {
125700,
125923,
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
125716,
126419,
126421,
126426,
131594,
131595,
131596,
276901,
304167,
385315,
385711,
385716,
385719,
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
["Venomsting"] = {
125722,
},
["Venomsting Cloud"] = {
125723,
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
279843,
443622,
1222737,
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
["Honorable Bow"] = {
125735,
},
["Night Terrors"] = {
125736,
125745,
277953,
1301313,
},
["Nazgrim Kill Credit Strip See Invis"] = {
125737,
},
["Swamp Rodent Surprise"] = {
125738,
125749,
},
["Honor"] = {
125739,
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
["Sheep Disguise"] = {
125748,
},
["The Mariner's Revenge"] = {
125750,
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
125758,
1304046,
1304047,
1308669,
},
["test"] = {
125761,
127469,
162941,
163001,
244059,
456471,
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
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Zealous Parasite"] = {
125785,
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
["Healing Mists"] = {
125802,
130770,
148728,
239765,
263496,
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
125845,
276890,
276898,
},
["Mazu Bust"] = {
125828,
},
["Caustic Residue"] = {
125830,
1296602,
1296667,
1306721,
},
["A Toast To You"] = {
125836,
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
125865,
125866,
125875,
125876,
125908,
},
["High As A Kite"] = {
125868,
},
["Toxic Spew"] = {
125870,
125871,
137735,
137736,
259500,
373051,
1250937,
},
["Fighting Pose"] = {
125874,
},
["Fresh Bread"] = {
125879,
},
["Warm and Toasty"] = {
125880,
},
["Zen Flight"] = {
125883,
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
125889,
125890,
},
["Release Sha of Hatred"] = {
125891,
},
["Summon Nurong for Fight"] = {
125897,
},
["Journeyman Cookbook"] = {
125898,
},
["Sha Cosmetic Smoke"] = {
125904,
},
["Cry Havoc"] = {
125907,
238110,
243011,
387522,
387547,
},
["Summon Barrel of Bitter Brew"] = {
125911,
},
["Ride Barrel of Bitter Brew"] = {
125912,
125913,
},
["Demolisher Shot"] = {
125914,
125915,
133432,
165980,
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
125929,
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
["Slimy Feet"] = {
125946,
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
["Ground Pummel"] = {
125971,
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
["Water Blossom"] = {
125980,
125981,
125982,
125984,
147439,
147440,
147441,
147442,
},
["Whirling Flame"] = {
125985,
125999,
126004,
1279180,
1279181,
},
["Cinder Blade"] = {
125987,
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
["Lightning Pool"] = {
126006,
128141,
128142,
129655,
129657,
129695,
132020,
309667,
309668,
309669,
},
["Burst Keg"] = {
126010,
126521,
130834,
},
["Air Raid"] = {
126011,
126013,
126017,
},
["Activate Artifact"] = {
126022,
},
["Doused"] = {
126025,
},
["Sticky Goo"] = {
126026,
265569,
265574,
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
219060,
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
128853,
128854,
},
["Sound Effect: Stag Form"] = {
126056,
},
["Pheromone Trail Test"] = {
126057,
},
["Delicious Filet!"] = {
126058,
},
["Misty Bellow"] = {
126061,
},
["Scorching Sun"] = {
126064,
},
["Consuming Rune"] = {
126065,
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
["Dispel Magic Test"] = {
126070,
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
["Healing Rune"] = {
126085,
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
["Distracting Coin"] = {
126109,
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
["Dart of Lethargy"] = {
126118,
},
["Corrupted Dissonance Field"] = {
126121,
126122,
},
["Confession"] = {
126123,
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
126130,
398300,
398301,
},
["Bird Perch"] = {
126129,
},
["Lightwell"] = {
126135,
126141,
372835,
372838,
439820,
440616,
},
["Bind Lightning"] = {
126136,
},
["Lightspring Trigger"] = {
126137,
},
["Lightspring Driver"] = {
126138,
},
["Sha Bolt"] = {
126139,
128872,
131376,
134826,
143290,
143293,
143295,
},
["Growing Doubt"] = {
126143,
126147,
},
["Four Senses Brew"] = {
126144,
126654,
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
["Overpowering Doubt"] = {
126151,
},
["Talking Skull: Skull State Visual"] = {
126155,
},
["Unerring Blades"] = {
126156,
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
126177,
126189,
126194,
169117,
169119,
},
["Fuse Skyshards"] = {
126180,
},
["Overpowering Strength"] = {
126181,
},
["Remove Protections"] = {
126182,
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
["Call Enslaved Soul"] = {
126185,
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
["Unseen Force"] = {
126196,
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
126230,
126231,
249921,
249923,
249924,
259145,
259182,
259186,
259187,
259190,
259191,
346330,
},
["Severed Soul"] = {
126200,
126228,
206506,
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
126202,
126203,
126206,
126390,
155008,
183132,
216387,
216391,
224541,
224542,
238144,
242834,
},
["Ten Thunders Shock"] = {
126205,
},
["Hammer of Ten Thunders"] = {
126207,
},
["Jade Infused Blade"] = {
126208,
},
["Yaungol Fire"] = {
126211,
126212,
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
["Celestial Experience MASTER"] = {
126238,
},
["Greater Shao-Tien Domination"] = {
126245,
},
["Hopling"] = {
126247,
},
["Clear Tracking Quests - A Celestial Experience ABANDON"] = {
126248,
},
["Aqua Strider"] = {
126249,
},
["Storytime Over"] = {
126250,
},
["Grinder"] = {
126251,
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
["Heart of Fire"] = {
126260,
},
["Unleash Souls"] = {
126263,
126264,
126265,
126299,
},
["Impale Flesh"] = {
126269,
},
["Vial of Ichorous Blood"] = {
126270,
},
["Summon Event Bunny 00"] = {
126273,
},
["Crackling Shadows"] = {
126274,
},
["Sting of the Corpse-Reaver"] = {
126275,
126563,
},
["Forceful Kick"] = {
126277,
},
["Summon Freezing Water Area Trigger"] = {
126280,
},
["Elemental Destruction"] = {
126281,
126282,
126284,
168038,
},
["Freezing Water"] = {
126285,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Smoldering Ruin"] = {
126287,
126289,
126296,
},
["Goblin Dragon Gun, Mark II"] = {
126293,
126294,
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
127498,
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
["Paralyzing Serum"] = {
126308,
126310,
},
["Surface Trot"] = {
126311,
},
["Corrosive Injection"] = {
126312,
},
["Corrosive Cloud"] = {
126313,
},
["Quest - Townlong Steppes - Shado-Pan Stealth Daily Started"] = {
126314,
},
["Green Mantid Wings"] = {
126316,
},
["Horn Blast"] = {
126318,
197828,
240288,
},
["Frozen Arrow"] = {
126321,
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
["Master Forager"] = {
126342,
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
251096,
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
126379,
126394,
126399,
126424,
1276366,
1276367,
1276370,
1276371,
1276374,
1276375,
1276376,
1276915,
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
126389,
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
["Flaming Paw"] = {
126416,
},
["Fragment"] = {
126417,
126418,
126422,
194325,
194327,
194344,
194345,
194375,
194381,
194847,
198551,
225482,
250193,
260258,
302447,
302448,
302449,
302451,
302461,
302463,
303176,
303177,
448610,
},
["Flagquest Anger Kill"] = {
126425,
},
["Theramore Fire Bunny Visual A"] = {
126427,
},
["Flag Tracking for Hisek"] = {
126428,
},
["Theramore Fire Bunny Visual B"] = {
126431,
},
["Theramore Fire Bunny Visual C"] = {
126432,
},
["Tushui Champion"] = {
126434,
},
["Huojin Champion"] = {
126436,
},
["Corrosive Gas"] = {
126437,
126441,
126442,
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
126448,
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
["Mist-Piercing"] = {
126457,
},
["Blingtron 4000"] = {
126459,
127129,
},
["Pandaren Uprising"] = {
126460,
},
["Thermal Anvil"] = {
126462,
127131,
},
["Summon Hisek (Version 2)"] = {
126464,
},
["Spirit Cage"] = {
126466,
126485,
126486,
126510,
},
["Energize Mana"] = {
126467,
},
["Price of Progress - Item - Proc Mana Energize"] = {
126468,
},
["Oppress the Weak"] = {
126471,
126479,
},
["Predation"] = {
126473,
126476,
447061,
447066,
447068,
447076,
447085,
447091,
447111,
447140,
447207,
447208,
447231,
455191,
459932,
459936,
465050,
},
["Flashfreeze"] = {
126478,
245518,
},
["See the Truth"] = {
126481,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Windswept Pages"] = {
126483,
},
["Flashing Steel"] = {
126484,
245998,
1276630,
},
["Theramore Embers Bunny Visual"] = {
126488,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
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
126507,
127138,
},
["Geosynchronous World Spinner"] = {
126508,
127139,
},
["Kunchong Charge"] = {
126512,
126515,
126517,
126518,
126560,
},
["Poised to Strike"] = {
126513,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lessons of the Darkmaster"] = {
126519,
250047,
},
["Poison Drip"] = {
126523,
126527,
126529,
126574,
259146,
},
["Sha Fight 03 MASTER"] = {
126530,
},
["Perpetual Leftovers"] = {
126546,
126547,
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
["Yaungol Wind Chime"] = {
126555,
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
126589,
161986,
296255,
},
["Summon Fiery Familiar"] = {
126569,
126587,
},
["Summon Icy Familiar"] = {
126570,
126586,
},
["Burning!"] = {
126573,
293593,
312466,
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
["Conjure Familiar"] = {
126578,
},
["Item - Periodics Proc Int"] = {
126579,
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
["Hellfire Arrow"] = {
126581,
},
["Unwavering Might"] = {
126582,
},
["Sticky Webs"] = {
126584,
434096,
436072,
436073,
436075,
439780,
},
["Arcane Secrets"] = {
126588,
},
["Item - Heals Proc Int"] = {
126590,
146315,
146321,
148912,
},
["Flagquest Hatred Kill"] = {
126592,
},
["Precision Cleave"] = {
126596,
},
["Jade Warlord Figurine"] = {
126597,
},
["Traitors Mark"] = {
126598,
},
["Sword Charge"] = {
126601,
},
["Blossom"] = {
126605,
},
["Scroll of Revered Ancestors"] = {
126606,
},
["Quest - Townlong Steppes - Summon N Shado-Pan Trainee"] = {
126607,
},
["Quest - Townlong Steppes - Summon C Shado-Pan Trainee"] = {
126609,
},
["Nettleskin"] = {
126615,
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
["Hated Blast"] = {
126628,
},
["Whirlwind of Anger"] = {
126632,
126633,
},
["Poison-Tipped Fangs"] = {
126634,
126636,
129462,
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
["Item - Heals Proc Versatility"] = {
126641,
},
["Cosmetic Flame"] = {
126642,
126645,
},
["War Wagon Burst"] = {
126643,
},
["Untouchable"] = {
126646,
295277,
295278,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Unrelenting Attacks"] = {
126649,
},
["Item - Hits Proc Critical Strike"] = {
126650,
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
318892,
339992,
374267,
1231608,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Quickened Tongues"] = {
126659,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Warrior Charge Drop Fire Periodic"] = {
126661,
},
["Create Resonating Crystal"] = {
126662,
},
["Venomous Spit"] = {
126669,
258945,
270479,
272699,
277201,
377335,
438618,
1249712,
1250640,
1268707,
1268804,
1300393,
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
["Thornskin"] = {
126675,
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
["The Val'kyr"] = {
126695,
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
126733,
126738,
185916,
194249,
218413,
227386,
228260,
228264,
250844,
284508,
1223398,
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
146606,
216510,
224459,
396475,
},
["Glyph of Shadowy Friends"] = {
126745,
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
["Faerie Swarm"] = {
126753,
209749,
},
["Pool of Flame"] = {
126754,
},
["Wormhole: Pandaria"] = {
126755,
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
371236,
371237,
372178,
373674,
404214,
404265,
405938,
411438,
418635,
438699,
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
1259832,
1259834,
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
["Blades of the Anointed"] = {
126787,
126843,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Corpse Spell Focus"] = {
126789,
},
["Sha Spit"] = {
126790,
126792,
130914,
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
["Shadowy Friends"] = {
126797,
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
181697,
224507,
337107,
351907,
352492,
352891,
357157,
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
126813,
181702,
211020,
235891,
235946,
357160,
},
["Dampening Field"] = {
126816,
407428,
},
["Statue Frozen Slam Prep"] = {
126817,
139778,
288983,
},
["Deafening Howl"] = {
126818,
214431,
296523,
318995,
},
["Jade Smash"] = {
126822,
},
["Calling for Air Support"] = {
126823,
},
["Sonic Disruption"] = {
126825,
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
["Sample Shek'zeer Sap"] = {
126845,
},
["Ritual of Purification"] = {
126848,
},
["Unyielding Bloodplate"] = {
126850,
},
["Gauntlets of Battle Command"] = {
126851,
},
["Ornate Battleplate of the Master"] = {
126852,
},
["Bloodforged Warfists"] = {
126853,
},
["Chestplate of Limitless Faith"] = {
126854,
},
["Gauntlets of Unbound Devotion"] = {
126855,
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
126872,
147853,
222183,
452733,
1250129,
1250130,
1250131,
1250132,
1250133,
},
["Pheromone Mine"] = {
126873,
126875,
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
["The Thunder King's Might"] = {
126881,
126883,
},
["Drone Taunt"] = {
126882,
},
["Drone Cleanup"] = {
126884,
},
["Mechanical Pandaren Dragonling"] = {
126885,
127135,
},
["Side Slash"] = {
126887,
},
["Wing-breaker"] = {
126889,
},
["Ancient Teachings of the Monastery"] = {
126890,
337172,
347553,
347572,
},
["Zen Pilgrimage"] = {
126892,
194004,
194011,
200617,
239211,
293866,
},
["Zen Pilgrimage/Death Gate/Moonglade Storage Aura I"] = {
126893,
},
["Zen Pilgrimage: Return"] = {
126895,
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
["Shadow's Fury"] = {
126911,
126914,
126916,
224529,
224530,
},
["Thunder's Call"] = {
126913,
126915,
126917,
224523,
224524,
},
["Mind Spike"] = {
126919,
145550,
154415,
157043,
171852,
175812,
194519,
194527,
201038,
201039,
204028,
235825,
},
["Shield of Souls"] = {
126920,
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
["Crate Restored Artifact"] = {
126935,
196451,
196452,
},
["Reclaimed Magic"] = {
126936,
126940,
},
["Amber Volley"] = {
126937,
126938,
126939,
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
311192,
311197,
311198,
311201,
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
126956,
126993,
},
["Lorewalker's Map"] = {
126957,
126992,
},
["Touch of Nalak'sha"] = {
126958,
126966,
},
["Net Ropes"] = {
126964,
},
["Gift of Power"] = {
126967,
126972,
126974,
212718,
1290972,
1290973,
},
["Lamplighter Aura"] = {
126968,
126986,
},
["Warden's Fury"] = {
126970,
},
["Raw Energy"] = {
126973,
},
["Liquid Jade"] = {
126975,
126976,
},
["Enhanced Reconstruction"] = {
126978,
126980,
},
["Incomplete Reconstruction"] = {
126979,
},
["Reconstructing"] = {
126985,
},
["Ella's Brew"] = {
126987,
127141,
},
["Origami Crane"] = {
126988,
126990,
130918,
},
["Origami Frog"] = {
126989,
126991,
130957,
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
127006,
127007,
},
["Chi-Ji Kite"] = {
127008,
},
["Chi-ji Kite"] = {
127009,
},
["Ox Horn Inscription"] = {
127012,
127019,
},
["Crane Wing Inscription"] = {
127013,
127018,
},
["Tiger Claw Inscription"] = {
127014,
127017,
},
["Tiger Fang Inscription"] = {
127015,
127016,
},
["Bundle Groceries"] = {
127025,
127026,
127027,
127028,
127029,
127030,
127031,
127032,
127033,
127034,
127035,
127036,
127037,
127038,
127039,
127040,
127041,
127042,
127043,
127044,
127045,
127046,
127047,
127049,
127050,
127051,
127052,
127053,
127054,
127055,
127056,
127057,
127058,
127059,
127060,
127061,
127062,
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
127145,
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
["Onyx Cloud Serpent"] = {
127154,
},
["Crimson Cloud Serpent"] = {
127156,
},
["Heavenly Onyx Cloud Serpent"] = {
127158,
},
["Disorient"] = {
127159,
156266,
},
["Teleport Out Of Pool"] = {
127160,
},
["Heavenly Crimson Cloud Serpent"] = {
127161,
},
["Heavenly Golden Cloud Serpent"] = {
127164,
},
["Yu'lei, Daughter of Jade"] = {
127165,
},
["Heavenly Azure Cloud Serpent"] = {
127169,
},
["Astral Cloud Serpent"] = {
127170,
},
["Ancient Guo-Lai Cache Reputation"] = {
127172,
},
["Unlocking Ancient Guo-Lai Cache"] = {
127173,
},
["Azure Riding Crane"] = {
127174,
},
["I has a bomb!"] = {
127175,
127226,
127231,
127232,
127235,
127242,
},
["Golden Riding Crane"] = {
127176,
},
["Regal Riding Crane"] = {
127177,
},
["Jungle Riding Crane"] = {
127178,
},
["Albino Riding Crane"] = {
127180,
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
127207,
129571,
},
["Black Riding Yak"] = {
127209,
},
["Modest Expedition Yak"] = {
127213,
},
["Grey Riding Yak"] = {
127216,
},
["Blonde Riding Yak"] = {
127220,
},
["Visions of Insanity"] = {
127230,
},
["Release Puppies"] = {
127233,
234639,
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
["Summon Terracotta Warrior"] = {
127247,
},
["Ancient Knowledge"] = {
127250,
221646,
221648,
},
["Lightning Vortex"] = {
127251,
189063,
},
["Lightning Sweep"] = {
127253,
},
["Thunderous Roar"] = {
127254,
384318,
397364,
},
["Jade Crash"] = {
127258,
},
["Jade Stomp"] = {
127259,
},
["Stonebinding"] = {
127261,
},
["Pain Sticks"] = {
127262,
},
["Ancient Ritual"] = {
127263,
129861,
334280,
341387,
},
["Pain"] = {
127264,
185244,
187724,
249194,
350766,
},
["Summon Whirlwind of Blades"] = {
127265,
},
["Everlasting Frenzy"] = {
127269,
},
["Shock Therapy"] = {
127270,
},
["Crimson Water Strider"] = {
127271,
},
["Orange Water Strider"] = {
127272,
},
["Jade Water Strider"] = {
127274,
},
["Marked for Execution"] = {
127275,
1263355,
},
["[PH] Mogu Pain Barrier Periodic"] = {
127277,
},
["Golden Water Strider"] = {
127278,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Viletongue Sting"] = {
127280,
},
["Pilfered Magic"] = {
127281,
},
["Unleash Tornado"] = {
127282,
},
["Storm Frenzy"] = {
127283,
399052,
399053,
462695,
},
["Symbiotic Growth"] = {
127284,
129712,
129713,
129714,
129715,
129716,
129717,
129718,
129719,
129720,
129721,
},
["Shimmering Water"] = {
127285,
},
["Black Dragon Turtle"] = {
127286,
},
["Blue Dragon Turtle"] = {
127287,
},
["Brown Dragon Turtle"] = {
127288,
},
["Purple Dragon Turtle"] = {
127289,
},
["Red Dragon Turtle"] = {
127290,
},
["Droplet"] = {
127291,
},
["Watersight"] = {
127292,
196963,
},
["Great Green Dragon Turtle"] = {
127293,
},
["Lorewalker Zap"] = {
127294,
},
["Great Black Dragon Turtle"] = {
127295,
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
["Unstoppable Might"] = {
127299,
},
["RP Event Spell 04"] = {
127300,
},
["RP Event Spell 05"] = {
127301,
},
["Great Blue Dragon Turtle"] = {
127302,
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
["Great Brown Dragon Turtle"] = {
127308,
},
["Pilfered Trinket"] = {
127309,
127312,
127317,
},
["Great Purple Dragon Turtle"] = {
127310,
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
129803,
},
["Nature's Swiftness"] = {
127316,
132158,
378081,
448898,
},
["Gentle Breeze"] = {
127318,
129659,
185224,
185227,
},
["Spirit of the Vale"] = {
127319,
},
["Magic Banana"] = {
127320,
129618,
129620,
},
["Offering of Peace"] = {
127322,
},
["Beach Bum"] = {
127323,
130157,
130158,
},
["Summon Helpful Wikky"] = {
127325,
130195,
},
["Summon Feverbite Hatchlings"] = {
127326,
},
["Trigger Scenario Achievement 01"] = {
127327,
},
["Shroud of the Wu Kao"] = {
127330,
},
["Wave of Pain"] = {
127332,
1248191,
},
["Painful Jolt"] = {
127333,
},
["Summon Wave of Pain"] = {
127334,
},
["Sha Burst"] = {
127335,
127707,
128017,
128200,
131532,
131580,
131584,
},
["Sha Vortex"] = {
127336,
146024,
146029,
146034,
146037,
149142,
149220,
149221,
},
["Sha Crash"] = {
127337,
134829,
134831,
},
["Awaken Vestiges of Hatred"] = {
127338,
},
["Sha of Lance"] = {
127339,
},
["Enraged Fixation"] = {
127340,
},
["Catastrophic Anomaly"] = {
127341,
132256,
},
["Pool of Bile"] = {
127343,
},
["Corpse Exploder"] = {
127344,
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
127350,
146996,
},
["Master of Puppets"] = {
127351,
127355,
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
["Stone of the Water Strider"] = {
127354,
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
1215357,
1217689,
1219526,
1219528,
1219538,
},
["Dread Might"] = {
127360,
},
["Grasping Energy Tendrils"] = {
127362,
127364,
127366,
127367,
127369,
129724,
},
["Healing Shower"] = {
127363,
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
127767,
170308,
170320,
170336,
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
["Pick Someone to Heal"] = {
127383,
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
["Shado-Pan Explosive"] = {
127396,
},
["Delayed Clusterbomb"] = {
127397,
127851,
},
["Break Mantid Cage"] = {
127400,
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
264955,
264970,
468988,
},
["Hurl Fire"] = {
127409,
141403,
141405,
},
["Don't Shake the Keg Achievement"] = {
127410,
},
["Party of Six Achievement"] = {
127411,
},
["Primal Call"] = {
127414,
},
["Door Breach"] = {
127417,
},
["Breach Door"] = {
127418,
127419,
127420,
127421,
},
["Aura of Frenzied Assault"] = {
127423,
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
["Jade Strength"] = {
127462,
},
["Icy Destruction"] = {
127463,
},
["Summon Martar"] = {
127464,
},
["Freezing Solid"] = {
127465,
},
["Ancient Magic"] = {
127466,
},
["Unleash Hate"] = {
127474,
},
["Incarnadine Ink"] = {
127475,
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
["Torture Mind"] = {
127483,
},
["Succumb to Shadows"] = {
127484,
},
["Shadow Empowerment"] = {
127485,
127486,
170579,
},
["Rain of Shadow"] = {
127487,
127488,
},
["Command Presence"] = {
127489,
127490,
127491,
},
["Echo of Zor'lok"] = {
127496,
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
["Korven's Experimental Grenade"] = {
127506,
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
["Echoing"] = {
127545,
},
["Munificence"] = {
127549,
},
["Shared Fate"] = {
127557,
179907,
179908,
179909,
179910,
179914,
179924,
181085,
185053,
187859,
387467,
387471,
387477,
449704,
450591,
450593,
450630,
1226830,
1226842,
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
173897,
258398,
},
["Mogu Runes (Pitch Forward 120) DNT"] = {
127566,
},
["Mogu Runes (Pitch Forward 180) DNT"] = {
127567,
},
["Gleaming"] = {
127569,
},
["Whisper of Spirits"] = {
127570,
177592,
},
["Karma"] = {
127572,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfection"] = {
127575,
},
["Parting Smoke"] = {
127576,
},
["Final Word"] = {
127577,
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
325070,
325374,
325601,
325612,
325613,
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
["Ancestral Brewmaster Cosmetic (Male Pandaren)"] = {
127600,
},
["Freeze Battle Helm"] = {
127602,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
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
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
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
["Breath of Hatred"] = {
127706,
},
["Terracotta Army Force Into Arena Spell"] = {
127708,
127712,
},
["Poison Splash"] = {
127714,
178123,
178125,
1225921,
1225955,
1226031,
1226120,
1226139,
1247395,
1247396,
1271339,
1288115,
1300351,
},
["Watermelon Bomb"] = {
127721,
128519,
128520,
},
["Covered In Watermelon"] = {
127723,
},
["Cosmetic Lightning Spell"] = {
127732,
},
["Generic - 3 Sec. Dummy Aura (Self)"] = {
127736,
},
["Hex Sphere"] = {
127737,
127741,
},
["Matriarch Injection"] = {
127742,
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
["Charm Woodland Creature"] = {
127757,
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
127763,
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
["Keenbean Kafa Boost"] = {
127770,
},
["Acclimation"] = {
127773,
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
["Brewmoon Festival Heal"] = {
127782,
},
["Spawn Flash 2 Periodic"] = {
127783,
},
["Grummlecake"] = {
127784,
127843,
},
["Spawn Flash 1 Periodic"] = {
127785,
},
["Flamelager's Summer Brew"] = {
127787,
127788,
127791,
127844,
128444,
},
["Flamelager's Summer Keg"] = {
127789,
},
["Infinite Energy Transform"] = {
127790,
},
["Orange Painted Turnip"] = {
127792,
127821,
},
["Alerage's Reserve Keg"] = {
127793,
},
["Iron Jump"] = {
127798,
},
["Jeremy's Animkit Bug"] = {
127799,
},
["Turnip Punching Bag"] = {
127800,
},
["Composting"] = {
127801,
},
["Turnip Paint Gun"] = {
127803,
},
["Jadeform"] = {
127804,
},
["Elegon Spawn Cosmetic"] = {
127808,
},
["Thundering Serpent Hatchling"] = {
127813,
},
["Singing Cricket"] = {
127815,
},
["Jade Crane Chick"] = {
127816,
},
["Summon Roll Club Vehicle, Great Wall"] = {
127817,
},
["Painted Turnip"] = {
127819,
127820,
128521,
128522,
},
["Packer's Resolve"] = {
127825,
},
["Equip Puntable Marmot"] = {
127826,
},
["Puntable Marmot"] = {
127829,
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
["Thaumaturgist's Aura"] = {
127850,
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
127858,
142262,
146981,
149330,
149338,
156283,
246893,
1232846,
},
["Kickable Keg"] = {
127863,
127864,
},
["Flying Kick Dummy"] = {
127866,
},
["Volatile Keg"] = {
127868,
288240,
463218,
463220,
463223,
},
["Shushen's Spittoon"] = {
127871,
127874,
},
["Borrowed Time (DND)"] = {
127873,
},
["Squirmy Feeling"] = {
127881,
},
["Squirmy Delight"] = {
127882,
},
["Classy Marmot"] = {
127888,
},
["1001 Needles"] = {
127889,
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
128018,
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
336068,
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
["Phosphorescence"] = {
127907,
127913,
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
["Gale Torrent"] = {
127948,
127950,
},
["Hunter Fireworks Yellow Rose (DND)"] = {
127951,
},
["Blinding Dust"] = {
127952,
353202,
},
["Jiao Corruption"] = {
127954,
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
["Symbiotic Subsistence"] = {
128023,
},
["Dread Claw"] = {
128026,
},
["Befouled Waters"] = {
128027,
128028,
},
["Summon Dream Brew Bunny"] = {
128029,
},
["Imperial Strike"] = {
128031,
},
["Resin Spit"] = {
128032,
},
["Rename Fel Imp"] = {
128036,
},
["Alliance Hub Swap Cancel"] = {
128037,
},
["Rename Voidlord"] = {
128038,
},
["Rename Shivarra"] = {
128039,
},
["Alliance Hub Swap Complete"] = {
128040,
},
["Rename Observer"] = {
128041,
},
["Rename Wrathguard"] = {
128042,
},
["Rapid Strikes"] = {
128046,
128047,
},
["Create Gap Jump Area Trigger"] = {
128048,
},
["Black Fog"] = {
128049,
},
["Piercing Gaze"] = {
128056,
183135,
297003,
297053,
297057,
300768,
300784,
300785,
336497,
},
["Forcecast Mouthwatering Brew"] = {
128060,
},
["Muck and Mire"] = {
128061,
128063,
},
["Create Tar Pool Area Trigger"] = {
128062,
},
["Stinging Venom"] = {
128064,
257892,
257893,
275836,
},
["Tar Pool!"] = {
128065,
},
["Stinky"] = {
128066,
128083,
331462,
},
["Groundbreaker"] = {
128067,
389113,
389117,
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
128076,
},
["Dread Webbing"] = {
128079,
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
128101,
128102,
154612,
154613,
154615,
},
["Venomous Toxin"] = {
128103,
},
["Cry of the Sky"] = {
128105,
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
129023,
129027,
},
["Mire"] = {
128124,
},
["Raise Earth Targeting"] = {
128126,
128127,
},
["Slough"] = {
128128,
128129,
},
["Sonic Whispers"] = {
128133,
},
["Burst of Air"] = {
128134,
153517,
153518,
158459,
215297,
256066,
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
128149,
128154,
},
["Gokk'lok Shell"] = {
128150,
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
["Memorial Tree"] = {
128165,
},
["Seed of Despair"] = {
128166,
},
["Kunchong Trap"] = {
128167,
128172,
},
["Void of Despair"] = {
128170,
},
["Snowball Toss"] = {
128173,
175261,
175262,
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
["Totem of Harmony"] = {
128180,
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
["Nurong's Gun Blast"] = {
128191,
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
["Dodge Test"] = {
128215,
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
128227,
128262,
146641,
},
["Grand Celebration Firework"] = {
128228,
128261,
146642,
},
["Celestial Firework"] = {
128229,
128260,
146640,
1246888,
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
242391,
},
["Dance Party Animkit"] = {
128271,
},
["Tiger Pounce"] = {
128272,
128273,
},
["Explosive Keg"] = {
128274,
},
["Cremate"] = {
128275,
201079,
257200,
268811,
351649,
470203,
470356,
},
["Mutate"] = {
128276,
128284,
143336,
143337,
187153,
310092,
310118,
310119,
310120,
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
428774,
439521,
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
["Living Steel Weapon Chain"] = {
128286,
131929,
},
["Wasting Dread"] = {
128287,
204729,
204731,
},
["Achievement Stone Guard Kill"] = {
128288,
},
["Pandaren Picnic"] = {
128289,
128321,
},
["Wicked Wikket"] = {
128290,
},
["Anxious Rush"] = {
128291,
},
["Waters of Life"] = {
128292,
},
["Sha-Empowered Mantid"] = {
128293,
},
["Triple-Distilled Brew"] = {
128295,
},
["Egg Clutch"] = {
128296,
},
["Crippling Terror"] = {
128297,
},
["Jin Warmkeg's Brew"] = {
128298,
128301,
128320,
},
["Power of Dread"] = {
128299,
},
["Dreadful Strikes"] = {
128300,
},
["Size Anxiety"] = {
128302,
},
["[DNT] Roundhouse Picker"] = {
128306,
},
["Bubbling Beverage"] = {
128307,
},
["Sparkling Water"] = {
128308,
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
["Throw Iron Belly Spirits"] = {
128327,
},
["Ken-Ken's Mask"] = {
128328,
},
["Summon Tuskarr Fishing Spear"] = {
128329,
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
["Cup of Kafa"] = {
128337,
},
["Reach Through the Void"] = {
128339,
128340,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Void Energy"] = {
128343,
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
1225836,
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
1247040,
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
410496,
412479,
1299744,
},
["[DNT] Summon Mini Storm"] = {
128362,
},
["Stuffed Wolf"] = {
128363,
},
["Stuffed Fox"] = {
128364,
},
["Ban's Bomb"] = {
128365,
},
["Nat's Fishing Journal"] = {
128366,
},
["Chao Cookies"] = {
128367,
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
["Mantid Poison"] = {
128386,
128387,
},
["Vegetron 4000"] = {
128389,
128390,
128507,
},
["Sunshiney Day"] = {
128393,
128394,
128396,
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
["Poisoned Barb"] = {
128407,
277248,
},
["Contender's Defense"] = {
128410,
128411,
},
["Trash Advance"] = {
128412,
},
["Hozen Shock"] = {
128413,
},
["Display of Fury"] = {
128414,
128416,
},
["Shadow Geyser"] = {
128417,
128421,
},
["Shadow Geyser [DNT]"] = {
128420,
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
128443,
242580,
242581,
373272,
375698,
397625,
397626,
397627,
397628,
397629,
397630,
410843,
410865,
410867,
410869,
},
["Relic of Xuen"] = {
128445,
128989,
},
["Theramore Explosion Scene"] = {
128446,
},
["Deathknell - Monk Intro Trigger"] = {
128447,
},
["Phlogiston"] = {
128448,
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
306453,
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
128517,
128518,
128540,
128541,
128542,
128543,
132661,
132662,
132663,
132664,
132665,
132666,
463487,
463488,
463489,
463490,
463492,
},
["Mothallus' Spinneret"] = {
128524,
128525,
},
["Northern Winds"] = {
128527,
128528,
128532,
131742,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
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
171631,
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
128620,
246724,
260231,
403694,
403845,
450664,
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
["Cosmetic - Green Ghost Aura"] = {
128665,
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
438517,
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
128716,
128717,
393809,
393812,
393819,
393823,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["Captor Nuke"] = {
128724,
},
["Lonesome Marmot"] = {
128725,
128727,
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
["Flip It"] = {
128783,
128855,
128857,
128876,
128877,
128878,
128879,
129338,
129339,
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
["Summon Zeppy"] = {
128791,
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
["Summon Foxicopter"] = {
128797,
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
144358,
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
1243418,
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
128869,
188375,
188398,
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
["Swarmkeeper's Speed"] = {
128882,
128887,
},
["Ancient Awakening"] = {
128884,
128891,
128900,
128901,
211943,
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
["Bloodseeker's Fury"] = {
128896,
128897,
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
["Opening Ancient Vault"] = {
128908,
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
["Tigersblood Tincture"] = {
128940,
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
419127,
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
128962,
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
["Protection of the Celestials"] = {
128988,
},
["Relic of Yu'lon"] = {
128990,
},
["Relic of Chi Ji"] = {
128991,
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
["Zijin Sting"] = {
129007,
},
["Sonic Tower Fire"] = {
129008,
},
["Hopping Ghost"] = {
129010,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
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
129024,
129031,
129942,
},
["Uncontrolled Anger"] = {
129025,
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
["Mogu Rune Prison"] = {
129039,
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
412455,
412457,
412461,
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
["Measure Sha Level"] = {
129089,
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
["Drink Health Potion"] = {
129130,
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
129167,
},
["Sha Globe"] = {
129178,
129183,
129187,
129189,
129190,
132214,
132220,
},
["Sha Energy Low Visual PH"] = {
129185,
},
["Klaxxi Mind Meld"] = {
129204,
129226,
129231,
130281,
},
["Dark Archangel"] = {
129208,
197871,
197874,
1218211,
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
["Klaxxi Mind Meld Periodic 03"] = {
129233,
},
["Sweet as Honey: Force Reaction"] = {
129237,
},
["Klaxxi Mind Meld Periodic"] = {
129238,
},
["Klaxxi Mind Meld Preiodic"] = {
129239,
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
129312,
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
["Lightning Storm Visual 1"] = {
129326,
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
["Summon Race Flag"] = {
129336,
129435,
},
["Summon Race Finish Line"] = {
129337,
129436,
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
["Place Honey"] = {
129350,
},
["Create Spirit of Harmony"] = {
129352,
},
["[DNT] Kick Players into Play"] = {
129353,
129354,
},
["[DNT] Jump into Play"] = {
129355,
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
["Place Wu Kao Explosive"] = {
129362,
},
["Summon Seething Sha Trigger"] = {
129364,
},
["Summon Seething Sha"] = {
129365,
129366,
},
["Wu Kao Bomb Explosion"] = {
129367,
},
["Lei's Hope"] = {
129368,
},
["Blessing of the Black Ox"] = {
129369,
},
["Fuse Sound"] = {
129370,
},
["Blessing of the Jade Serpent"] = {
129371,
},
["Blessing of the White Tiger"] = {
129372,
},
["Blessing of the Red Crane"] = {
129374,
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
["Surging Light Visual"] = {
129392,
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
["Celestalon"] = {
129408,
148625,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["To Bridge Earth and Sky: Abandon Cleanup"] = {
129416,
},
["Chain Pet Leash"] = {
129417,
},
["Dread Resonance"] = {
129419,
},
["Dread Mind Beam"] = {
129420,
},
["Dread Communication"] = {
129421,
},
["Dread Mind Meld Sonic Missile"] = {
129422,
},
["Cobalt Mine"] = {
129424,
129425,
129426,
129428,
129455,
129460,
},
["Rage of Elders"] = {
129427,
},
["Hiss and Spit"] = {
129437,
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
1230144,
1231195,
1242095,
1242096,
1242097,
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
["Caustic Scent"] = {
129488,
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
["Restorative Amber"] = {
129498,
},
["Far Reaching Fear"] = {
129499,
},
["Fearsome Howl"] = {
129502,
176603,
183303,
184076,
217462,
297018,
298844,
320600,
330438,
355212,
455013,
1258624,
},
["What Lurks Beneath"] = {
129504,
129510,
},
["Zouchin Invasion"] = {
129506,
},
["Zouchin Invasion Clean-UP"] = {
129509,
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
["Player Farm - Plot 8 Harvest Cooldown"] = {
129524,
},
["Player Farm - Plot 9 Harvest Cooldown"] = {
129525,
},
["Player Farm - Plot 10 Harvest Cooldown"] = {
129526,
},
["Player Farm - Plot 11 Harvest Cooldown"] = {
129527,
},
["Player Farm - Plot 12 Harvest Cooldown"] = {
129528,
},
["Player Farm - Plot 13 Harvest Cooldown"] = {
129529,
},
["Player Farm - Plot 14 Harvest Cooldown"] = {
129530,
},
["Hurt You!"] = {
129531,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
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
["Crimson Pandaren Phoenix"] = {
129552,
},
["Mogu Rune of Paralysis"] = {
129554,
},
["Hot Foot!"] = {
129555,
129556,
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
244899,
326455,
},
["Taxi Spline - Isle of Reckoning -> Zouchin"] = {
129565,
},
["Burst of Flame"] = {
129567,
213760,
213761,
},
["Has Head"] = {
129573,
},
["Summon Golden Lotus Defender"] = {
129574,
139730,
},
["Chains of Torture"] = {
129575,
129577,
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
173490,
},
["Cart Cargo Vehicle Record"] = {
129585,
},
["Fireworks Launcher"] = {
129586,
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
["Plant Windshear Cactus Seed"] = {
129623,
},
["Theramore Banner"] = {
129624,
},
["Zasha's Stew - Splash"] = {
129625,
},
["Race Flag 1"] = {
129627,
},
["Plant Raptorleaf Seed"] = {
129628,
},
["Has Water Buckets"] = {
129629,
130837,
136008,
},
["Mini Mana Bomb"] = {
129635,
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
["Calming Song of the Singer"] = {
129656,
133073,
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
129694,
131984,
},
["Zen Healing"] = {
129700,
},
["Creeping Fog"] = {
129701,
129729,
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
129727,
129730,
244476,
244477,
244497,
244504,
244505,
244517,
244518,
245184,
356472,
356845,
356846,
359514,
409320,
422604,
},
["Corrupted Tower Visual"] = {
129728,
},
["Golden Fleece Main"] = {
129737,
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
129756,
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
["Languor"] = {
129793,
},
["Hopeful Vigor"] = {
129794,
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
129812,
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
["Panflute Melody"] = {
129836,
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
["Plant Songbell Seed"] = {
129863,
},
["Salyin Distraction"] = {
129864,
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
["Breakable Wooden Boards"] = {
129892,
},
["Breakable Bamboo Boards"] = {
129893,
},
["Stack of Breakable Blocks"] = {
129894,
},
["PvP Power 300"] = {
129895,
},
["Resilience 600"] = {
129896,
},
["PvP Power 400"] = {
129897,
},
["PvP Power 1000"] = {
129898,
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
["Wrath of Chi-Ji"] = {
129917,
},
["Thundering August Cloud Serpent"] = {
129918,
},
["Blessing of Chi-Ji"] = {
129919,
},
["Create Mogu Rune Red Area Trigger"] = {
129920,
},
["Torrent of Despair"] = {
129921,
129930,
},
["Poison Sting"] = {
129922,
293054,
298528,
313622,
},
["Sha Transform FX Base"] = {
129925,
130458,
133945,
135634,
},
["Gift of Chi-Ji"] = {
129926,
129929,
159931,
},
["Starting Camera"] = {
129931,
},
["Green Shado-Pan Riding Tiger"] = {
129932,
},
["Sha Transform FX Right Arm"] = {
129933,
130459,
135490,
},
["Blue Shado-Pan Riding Tiger"] = {
129934,
},
["Red Shado-Pan Riding Tiger"] = {
129935,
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
139798,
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
["Flux"] = {
129960,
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
["Plant Witchberries"] = {
129974,
},
["Last Gasp"] = {
129975,
356241,
},
["Plant Jade Squash"] = {
129976,
},
["Plant Striped Melon"] = {
129978,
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
["Unleashed Sha Explosion"] = {
130008,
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
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Terracotta Warrior Despawn"] = {
130068,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Whirlwind of Blades Despawn"] = {
130071,
},
["Fiery Keg Smash"] = {
130073,
131120,
131453,
131664,
131831,
131832,
131833,
},
["Stand On Balance Pole"] = {
130074,
130076,
131163,
},
["Thunder King Resurrection 1"] = {
130075,
},
["Char Burst"] = {
130080,
},
["Stolen Emergency Diving Helmet"] = {
130082,
},
["Fiery Destruction"] = {
130083,
418217,
},
["Meditating"] = {
130084,
131604,
131769,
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
["Conjure Image"] = {
130085,
},
["Brown Riding Goat"] = {
130086,
},
["Add Counter"] = {
130090,
273990,
},
["Red Flying Cloud"] = {
130092,
},
["Ominous Seedling State"] = {
130093,
},
["Remove Add Counter"] = {
130094,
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
["Martar Despawn Aura"] = {
130108,
},
["Harvest Terrible Turnip"] = {
130109,
},
["Player Farm - Summon Terrible Turnip"] = {
130110,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Feverbite Despawn"] = {
130113,
},
["Grip of Fear"] = {
130115,
},
["Shovel Slam"] = {
130116,
},
["Kidnapped Puppies Despawn"] = {
130118,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
},
["Unleashed Terror"] = {
130120,
},
["Scotty's Lucky Coin"] = {
130121,
},
["White Riding Goat"] = {
130137,
},
["Black Riding Goat"] = {
130138,
},
["Launch Wasps"] = {
130139,
130161,
},
["Harvest Autumn Blossom Tree"] = {
130140,
},
["Sha Breath"] = {
130142,
131027,
131627,
131631,
},
["Player Farm - Summon Autumn Blossom Tree"] = {
130143,
},
["Infest Spiders"] = {
130144,
},
["+10 Pandaria Cooking"] = {
130145,
130147,
130704,
},
["Summon Tranquil Sprout"] = {
130146,
},
["Player Farm - Summon Autumn Blossom Sapling"] = {
130148,
},
["Summon Master Disarm"] = {
130152,
},
["Wave of Despair"] = {
130153,
},
["Tranquil Sprout Despawn"] = {
130155,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Fae Touch"] = {
130159,
},
["Luckydo"] = {
130160,
130165,
130166,
130169,
130180,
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
["Plant Spring Blossom Sapling"] = {
130170,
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
["Madcap Mayhem"] = {
130178,
},
["Launch Wasp Martyrs"] = {
130179,
},
["Spritely"] = {
130181,
130184,
},
["Sugar Rupture"] = {
130183,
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
["Cannon Explosion Trigger"] = {
130234,
},
["Pulse Wave Emitter 1"] = {
130235,
},
["Snow Pile Aggro Trigger"] = {
130236,
},
["Cannon Explosion"] = {
130237,
132807,
274338,
276291,
286505,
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
["Barrel Explosion Trigger"] = {
130247,
},
["Shadow Blink"] = {
130249,
130260,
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
313189,
329438,
401492,
443438,
448562,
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
["Gloom Whirl"] = {
130288,
130289,
},
["Surge of Despair"] = {
130292,
130293,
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
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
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
130313,
},
["Dirtball"] = {
130310,
},
["Empowering Flames"] = {
130317,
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
130373,
275356,
275357,
275387,
275426,
275427,
275438,
275449,
},
["Paint Target"] = {
130374,
130375,
130376,
130377,
170526,
466882,
},
["Spit Hot Fire"] = {
130389,
},
["Jasper Chains"] = {
130395,
130403,
130404,
},
["Torpedo Rocket"] = {
130396,
130721,
131284,
131458,
133728,
133730,
133941,
157601,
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
370545,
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
["Nazgrim's Flare Gun"] = {
130415,
130871,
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
["Calm Reflection"] = {
130436,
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
["Sully's Flaregun"] = {
130469,
130546,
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
["Quilen Statuette Despawn Aura"] = {
130484,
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
130495,
130496,
130497,
285669,
285670,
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
296260,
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
130528,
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
276266,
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
407189,
407351,
407426,
407437,
411940,
411947,
411950,
411964,
411965,
411966,
412049,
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
["Immolate - Self"] = {
130585,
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
["[DNT] Dummy Heal"] = {
130612,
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
["Life Spirit"] = {
130649,
},
["Water Spirit"] = {
130650,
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
["Unruly Behemoth"] = {
130678,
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
["Portal: Honydew Village"] = {
130696,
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
355841,
355849,
355855,
},
["Destructive Influence"] = {
130701,
145075,
},
["Portal: Paw'don Village"] = {
130702,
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
["Jade Tentacle"] = {
130726,
},
["Kafa-Crazed Goat"] = {
130730,
},
["Spyro-Rockets"] = {
130731,
},
["Corrupt Swarmborn"] = {
130744,
},
["Trying to Equip Bag"] = {
130747,
},
["Exceptional Strength (Scaling)"] = {
130749,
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
["Greater Parry"] = {
130758,
},
["Venus"] = {
130759,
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
258814,
278366,
417330,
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
["Sloppy"] = {
130836,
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
130848,
130849,
130850,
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
["Turnip Splat"] = {
130878,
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
["Rampaging Yak"] = {
130895,
},
["Fel Blast"] = {
130900,
174422,
174729,
181131,
181132,
181134,
181871,
183868,
186820,
193545,
195884,
200582,
215848,
215849,
217522,
217523,
217524,
217525,
217802,
229056,
230484,
230487,
236566,
238489,
238490,
240381,
241688,
241689,
241690,
241691,
248624,
248626,
249887,
254147,
389277,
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
130906,
130910,
130911,
130912,
259868,
},
["Envoy of the Alliance: Ping Teng 02"] = {
130907,
},
["Envoy of the Alliance: Ping Sunke Khang 02"] = {
130909,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Rejection"] = {
130925,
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
["Demonic Gateway Teleport"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["Gunship Crash Movie"] = {
130937,
},
["Bramble Snatch"] = {
130939,
},
["flight"] = {
130941,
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
["Son of Galleon"] = {
130965,
},
["Dispel 2"] = {
130967,
},
["Rappelling Rope Aura"] = {
130970,
131992,
261744,
},
["Powder Round"] = {
130973,
130994,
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
131012,
},
["Egg Sac Splat"] = {
131013,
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
131032,
},
["Echoweb Toxin"] = {
131033,
},
["[DNT] Make Player Vehicle"] = {
131035,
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
289937,
369703,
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
["Holding Vintage Bug Sprayer"] = {
131063,
},
["Holding Watering Can"] = {
131064,
163424,
},
["Holding Plow"] = {
131065,
},
["Strongarm Punch"] = {
131066,
313795,
339926,
352322,
},
["Inject Toxin"] = {
131067,
131068,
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
131072,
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
["Chill Breath"] = {
131084,
386992,
392281,
},
["Amber Corrosion"] = {
131085,
},
["Throw Witchberry Seeds"] = {
131093,
},
["Throw Jade Squash Seeds"] = {
131094,
},
["Throw Striped Melon Seeds"] = {
131095,
},
["Crushing Doubt"] = {
131097,
131098,
282432,
282437,
287762,
322262,
327474,
336581,
1271463,
},
["Summon Master Ox"] = {
131102,
},
["Creeping Doubt"] = {
131105,
131106,
131107,
},
["Shark Bite"] = {
131109,
142293,
223968,
},
["[DNT] Shark Attack"] = {
131111,
},
["Keg Slam"] = {
131124,
},
["Brew Bubble"] = {
131127,
131143,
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
268605,
378063,
},
["Mark of the Cheetah"] = {
131151,
},
["Glyph of the Cheetah"] = {
131152,
},
["Poking Stick"] = {
131154,
},
["Mount Pole Dummy"] = {
131158,
},
["Brew Bubble Instakill"] = {
131161,
},
["Dread Calling"] = {
131164,
131167,
387391,
387392,
387393,
},
["Knock on Wood: Force Reaction"] = {
131165,
},
["Pandaren Scarecrow"] = {
131171,
},
["Horrorscale Venom"] = {
131173,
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
["Clear Crop"] = {
131187,
},
["Holding Shovel"] = {
131188,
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
405668,
418062,
424419,
426035,
448384,
448399,
1241562,
1275878,
1295161,
},
["Howl of the Den Mother"] = {
131199,
},
["Jade Blossom Firework"] = {
131200,
131258,
146649,
},
["Zor'lok's Shout"] = {
131201,
},
["Path of the Jade Serpent"] = {
131204,
},
["Path of the Stout Brew"] = {
131205,
},
["Path of the Shado-Pan"] = {
131206,
},
["Cosmetic Fire"] = {
131207,
},
["Mournful"] = {
131208,
},
["Autumn Flower Firework"] = {
131210,
131256,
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
["Zen Teleportation"] = {
131220,
},
["Zen"] = {
131221,
},
["Path of the Mogu King"] = {
131222,
},
["Runty Visual: Witchberries"] = {
131224,
},
["Path of the Setting Sun"] = {
131225,
},
["Runty Visual: Striped Melon"] = {
131227,
},
["Path of the Black Ox"] = {
131228,
},
["Path of the Scarlet Mitre"] = {
131229,
},
["Collect Thousand-Year Water"] = {
131230,
},
["Path of the Scarlet Blade"] = {
131231,
},
["Path of the Necromancer"] = {
131232,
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
176519,
176521,
176522,
183666,
183789,
197414,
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
["Challenger's Path"] = {
131245,
131246,
131247,
131248,
131249,
131250,
131251,
131252,
131253,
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
131263,
131265,
131277,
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
131274,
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
["Death Protection"] = {
131288,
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
["Magical Mini-Treat"] = {
131307,
},
["Filled with Doubt"] = {
131308,
131812,
},
["Brew Splash"] = {
131309,
},
["Spew Water"] = {
131315,
},
["Spilled Brew"] = {
131316,
},
["Alliance Firework"] = {
131317,
171072,
},
["Horde Firework"] = {
131318,
171073,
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
131340,
},
["Brawl Sound - Alliance, Fight (DNT)"] = {
131338,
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
131344,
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
["Congealed Terror Visual"] = {
131348,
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
["Congealed Terror"] = {
131356,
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
["Initiate Tour"] = {
131367,
},
["Summon Gina"] = {
131373,
},
["Summon Nana"] = {
131374,
},
["Lash Out In Fear"] = {
131375,
},
["Story Time"] = {
131378,
433172,
441492,
441793,
451240,
},
["Curse of Ga'trul"] = {
131379,
131380,
},
["Nazgrim Sha Effects"] = {
131382,
},
["Pool of Pheromones"] = {
131383,
131384,
},
["Shower of Pheromones"] = {
131386,
},
["Aftershock"] = {
131388,
131389,
131393,
143712,
157853,
164933,
193167,
193171,
210712,
273221,
362025,
369650,
369651,
373500,
386398,
386400,
395667,
395668,
395669,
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
["Ga'trul's Doom"] = {
131391,
131392,
},
["Swarming Insects"] = {
131394,
251730,
251735,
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
["Amber Spike"] = {
131407,
131408,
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
["Fel Energies"] = {
131446,
},
["Fel Storm"] = {
131447,
181862,
181863,
187086,
206363,
206558,
206564,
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
442949,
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
131464,
131465,
131928,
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
131485,
183751,
},
["Enticing"] = {
131486,
187725,
},
["B.F.F."] = {
131493,
},
["Player Farm - Initial Critiera Setup"] = {
131494,
},
["Pink Bow Cosmetic"] = {
131495,
},
["Jump To Wall"] = {
131496,
},
["Jump To Wal"] = {
131497,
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
["Try To Ride Vehicle"] = {
131507,
},
["Uncontrolled Banish"] = {
131510,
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
["Potion of Crazy Speed"] = {
131520,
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
131545,
131546,
375876,
375877,
375878,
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
["Heat Lightning"] = {
131553,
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
["Ice Column"] = {
131559,
},
["Slap n' Chop"] = {
131560,
131568,
131569,
131571,
131585,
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
142978,
375618,
},
["Poisoned Knife Throw"] = {
131565,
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
["Clamshell Band"] = {
131582,
},
["Summon the Clawlord"] = {
131583,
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
143376,
143377,
144276,
144277,
167119,
259408,
260635,
261886,
267545,
270828,
275080,
275171,
316360,
},
["Pandaren Water Spirit"] = {
131590,
},
["River's Heart"] = {
131593,
},
["[DNT] Sha Transform FX Both Weapons (Until Cancelled)"] = {
131598,
},
["Sha-Induced Frenzy"] = {
131601,
131602,
},
["Amber Eruption"] = {
131614,
131620,
131622,
276871,
276930,
276931,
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
["Cosmetic Shield"] = {
131628,
131629,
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
131634,
384392,
1253598,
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
289741,
459759,
459760,
1232993,
},
["Rain of Sha"] = {
131640,
131641,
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
["Focused Corruption"] = {
131653,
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
131687,
243755,
261129,
291520,
309971,
466243,
},
["Wild Jade"] = {
131688,
},
["Spectral Claw"] = {
131689,
},
["Vermilion Onyx"] = {
131690,
},
["Imperial Amethyst"] = {
131691,
},
["Rune of Shadows"] = {
131696,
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
["Dust Nova"] = {
131721,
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
131726,
135728,
135807,
},
["Reeltime Strategy: Ju Lien's Catch"] = {
131728,
},
["Consuming Hatred"] = {
131729,
135776,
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
["Poison Strike"] = {
131743,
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
["Serpent's Eye"] = {
131776,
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
131785,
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
["Pandaren Brew Toss"] = {
131806,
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
131830,
131835,
131836,
131842,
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
["Dynamite Blast"] = {
131838,
133215,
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
470373,
470376,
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
["Glob of Sticky Goo"] = {
131940,
131941,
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
131972,
414607,
414609,
414610,
414614,
414615,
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
["Web Spew"] = {
131986,
},
["Summon Feast Visual"] = {
131989,
},
["Healing Song of the Singer"] = {
131990,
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
132019,
235019,
235021,
288329,
288391,
390421,
},
["Become Tapped by Target's Passed GUID (1 dmg) - Current Target"] = {
132033,
},
["Thundering Ruby Cloud Serpent"] = {
132036,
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
["Congealed Despair"] = {
132093,
},
["Congealed Despair Visual"] = {
132094,
},
["Cry Out In Despair"] = {
132095,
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
132103,
133249,
298013,
368860,
406304,
412754,
433412,
434396,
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
["Ashen Pandaren Phoenix"] = {
132117,
},
["Emerald Pandaren Phoenix"] = {
132118,
},
["Violet Pandaren Phoenix"] = {
132119,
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
["Destabilizing Energies"] = {
132222,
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
1219731,
1245292,
1264427,
1264431,
1265412,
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
["[DNT] Summon Sonic Rings - 45 Left"] = {
132238,
},
["[DNT] Summon Sonic Rings - 45 Right"] = {
132239,
},
["[DNT] Summon Sonic Rings - 30 Left"] = {
132241,
},
["[DNT] Summon Sonic Rings - 30 Right"] = {
132242,
},
["[DNT] Summon Sonic Rings - 23 Right"] = {
132248,
},
["[DNT] Summon Sonic Rings - 23 Left"] = {
132249,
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
132275,
187893,
207256,
212497,
231255,
231257,
254353,
281238,
281327,
},
["Relic of Guo-Lai"] = {
132278,
},
["Relic of the Thunder King"] = {
132279,
},
["Teleport Alliance"] = {
132290,
},
["Reversal: Shadowburn"] = {
132292,
132296,
},
["Reversal: Lightning Lash"] = {
132293,
132297,
},
["Reversal: Arcane Shock"] = {
132294,
132298,
},
["Dummy Nothing"] = {
132304,
132394,
132395,
132396,
132397,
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
["Sun-Lute's Song"] = {
132452,
},
["Reverse Cast Ride Seat 3 (DEMON CREATOR)[INTERNAL ONLY]"] = {
132470,
},
["Throw Pigskin"] = {
132480,
},
["Return Pigskin"] = {
132483,
},
["Summon Transition Cho - Clean Up"] = {
132562,
},
["Kick Foot Ball"] = {
132563,
1221338,
},
["Return Foot Ball"] = {
132564,
},
["Blow Darkmoon Whistle"] = {
132568,
},
["Imperial Moth"] = {
132574,
},
["Invoke Niuzao, the Black Ox"] = {
132578,
196729,
331642,
358520,
395267,
},
["Silkworm Cocoon"] = {
132579,
},
["Imperial Silkworm"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Summon Rainbow Target"] = {
132601,
},
["Sha-dowfiend"] = {
132602,
},
["The Dissector Wakens: Rik'kal Guardian Aura"] = {
132611,
},
["Paragon 04 -  Force Cast Summon"] = {
132617,
},
["Portal: Vale of Eternal Blossoms"] = {
132620,
132622,
132624,
132626,
},
["Teleport: Vale of Eternal Blossoms"] = {
132621,
132627,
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
["Lightning Flurry"] = {
132673,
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
132690,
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
["WoW's 9th Anniversary"] = {
132700,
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
["Creeping Horror"] = {
132704,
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
132744,
139249,
274151,
354341,
354343,
354344,
354347,
354348,
1241959,
1241961,
1241964,
1241969,
},
["Ancient Rite"] = {
132753,
},
["Spectral Cub"] = {
132759,
},
["Darkmoon Hatchling"] = {
132762,
132783,
132784,
},
["Blacksmith Anvil"] = {
132772,
132774,
},
["Sharpened Blades"] = {
132775,
272911,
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
["Darkmoon Glowfly"] = {
132785,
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
["Cannon!"] = {
132808,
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
["Summon Ogudei"] = {
132826,
},
["Summon Rowboat"] = {
132828,
217902,
284776,
},
["Cannoneer's Torch"] = {
132830,
132831,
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
["Cooldown Reset"] = {
132953,
134001,
138997,
138998,
},
["Quiver of Mining Picks"] = {
132954,
},
["Anti-Gravity Well"] = {
132970,
},
["Sail Fire"] = {
132973,
},
["Empty"] = {
132976,
294152,
325967,
},
["Priming"] = {
132977,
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
["Bomb!"] = {
132991,
132993,
133923,
133925,
208004,
208006,
412273,
412274,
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
132998,
132999,
141674,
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
["Jade Pandaren Kite"] = {
133023,
},
["Snap Root Tuber"] = {
133024,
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
["Plant Unstable Portal Shard"] = {
133036,
},
["Zot!"] = {
133038,
160184,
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
133049,
133051,
133054,
133055,
247637,
247641,
248224,
326271,
326272,
326274,
326275,
326302,
326303,
342920,
362857,
362882,
362883,
362884,
362885,
362892,
362894,
362895,
363687,
364993,
365006,
365014,
403570,
1294835,
1294839,
},
["Colossal Carapace"] = {
133058,
133060,
},
["Burst Fire"] = {
133059,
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
133156,
133159,
160197,
},
["Engineer/Sapper Kit"] = {
133067,
},
["Deafening Song of the Singer"] = {
133068,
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
["Summon Adds Dummy"] = {
133091,
},
["Send Trigger to Vol'jin"] = {
133092,
},
["Player Farm - Summon Portal Shard"] = {
133094,
},
["Five-Shot"] = {
133095,
},
["Force Vol'jin Reactions"] = {
133102,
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
133121,
221706,
},
["Haphazard Health Link"] = {
133124,
133125,
133304,
},
["Special Ability Dummy"] = {
133126,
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
253564,
272894,
285602,
287203,
287216,
287518,
289182,
305926,
307822,
329173,
330635,
332278,
334589,
346027,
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
["Leperous Spew"] = {
133157,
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
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Wounded Alliance Healing Tracker Proc"] = {
133175,
},
["Trap Crab Event (H)"] = {
133177,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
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
133199,
169903,
170918,
211776,
211777,
211778,
219426,
253634,
253640,
253644,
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
133211,
},
["Goblin Rocket Barrage"] = {
133212,
133223,
133225,
133226,
133228,
133229,
133234,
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
1259736,
1259780,
},
["Goblin Device"] = {
133227,
},
["Ground Bash"] = {
133238,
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
136259,
},
["Stand Variation 1 Loop"] = {
133252,
},
["Collision"] = {
133254,
133255,
234501,
293544,
293545,
293720,
1228292,
1247198,
},
["Hop Back"] = {
133256,
},
["Blue Crush"] = {
133262,
133263,
1279412,
},
["Stormwind Portal Shard"] = {
133266,
136258,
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
136257,
},
["Undercity Portal Shard"] = {
133272,
136256,
},
["Silvermoon Portal Shard"] = {
133273,
136253,
},
["Ironforge Portal Shard"] = {
133274,
136255,
},
["Darnassus Portal Shard"] = {
133275,
136254,
},
["Exodar Portal Shard"] = {
133276,
136252,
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
["Heated Pokers"] = {
133286,
133287,
},
["Naughty Secrets"] = {
133288,
},
["Flames of Fallen Glory"] = {
133289,
133292,
},
["Breath of Fallen Glory"] = {
133290,
133310,
133334,
},
["Volatile Flames"] = {
133294,
133299,
133303,
133430,
133531,
134740,
134744,
1309931,
1309932,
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
133332,
443584,
},
["Summon Ba-bomb"] = {
133340,
133367,
},
["Shadowy Doom"] = {
133341,
},
["Eminent Kerplosion"] = {
133342,
},
["Vile Shock"] = {
133345,
},
["Darkzone"] = {
133346,
133349,
},
["Terracotta Warden Death"] = {
133353,
},
["Photoplasm Buster Ray"] = {
133357,
133361,
},
["Enraging Flames"] = {
133359,
134543,
134545,
134717,
134718,
},
["Megafantastic Discombobumorphanator"] = {
133362,
},
["Electric Dynamite"] = {
133363,
133576,
1264968,
},
["Stackable Stag"] = {
133370,
136136,
},
["Summon Stackable Stag"] = {
133371,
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
139368,
171480,
197432,
206623,
206657,
206658,
206664,
206665,
206668,
211927,
219823,
221655,
221656,
228770,
237139,
282914,
320780,
320782,
320785,
320786,
329605,
329607,
329831,
336225,
342359,
350146,
351064,
351086,
351108,
387279,
387283,
422594,
1225802,
},
["Training Bell Pole Exit Exclusion Aura"] = {
133381,
},
["Well Supplied"] = {
133383,
134104,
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
["Gunpowder Blast"] = {
133395,
},
["Summon Power Crystals"] = {
133398,
133399,
133639,
133648,
},
["Power Blast"] = {
133400,
},
["Clear Player Auras"] = {
133401,
},
["Destroy Horde Supplies"] = {
133402,
},
["Burning Supplies"] = {
133403,
171861,
},
["Horde Supplies"] = {
133404,
},
["Mechanics Spark"] = {
133405,
},
["Burn Supplies"] = {
133406,
254450,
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
255805,
464998,
464999,
1272599,
1272601,
1272602,
1272611,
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
["Explosion Overload"] = {
133458,
133459,
},
["Hero of Azeroth"] = {
133460,
},
["Crate Smash"] = {
133462,
},
["Exploding Rocket"] = {
133463,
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
["Mogu Power"] = {
133468,
133475,
133869,
138013,
138017,
},
["Trade Prince Holoprojector"] = {
133469,
},
["Mogu Rune Powerup"] = {
133471,
},
["Corrupted Mogu Power"] = {
133472,
133477,
134037,
134038,
136265,
},
["Flaming Spear Gun"] = {
133473,
},
["Flame Spear Impact"] = {
133474,
},
["Overriden Excavationbot"] = {
133476,
},
["Spawn Corrupted Swarmlings"] = {
133478,
133490,
},
["The Spy Stinker"] = {
133479,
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
["Explodable Wyvern"] = {
133502,
},
["Transform Paratrooper"] = {
133503,
},
["Explodable Wyvern Plushie"] = {
133504,
},
["The Bilgewater Molotov"] = {
133505,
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
["Volatile Armor"] = {
133527,
133532,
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
344266,
464277,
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
["Hire Mage"] = {
133574,
133781,
},
["Hire Paladin"] = {
133575,
133782,
},
["Hire Priest"] = {
133577,
133783,
},
["Fill Fel: Forcecast"] = {
133578,
},
["Hire Druid"] = {
133579,
133784,
},
["Hire Warrior"] = {
133580,
133785,
},
["Hire Rogue"] = {
133581,
133786,
},
["Hire Shaman"] = {
133582,
133787,
},
["Warboat Wake"] = {
133583,
},
["Fuel Portal: Sparkrocket Outpost"] = {
133584,
},
["Fuel Portal: Orgrimmar"] = {
133585,
},
["Fuel Portal: Shrine of Two Moons"] = {
133586,
},
["Cast Water Walking on Self"] = {
133589,
},
["Domination Point Banquet"] = {
133590,
133591,
},
["Dark Parasite"] = {
133597,
},
["Gathering Iron"] = {
133599,
},
["Shanked"] = {
133600,
},
["Durumu Debuff 2A"] = {
133601,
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
283876,
283899,
},
["Cosmetic - Large Puff Of Smoke"] = {
133616,
},
["Egg Hatch Trigger"] = {
133620,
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
["Domination Aura"] = {
133629,
},
["Exquisite Proficiency"] = {
133630,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Manual Labor"] = {
133632,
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
["Reduce Vol'jin Threat"] = {
133647,
},
["Dooooooom!"] = {
133649,
133650,
133651,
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
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Blue Rays"] = {
133672,
133675,
133677,
133678,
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
["Hire Guards"] = {
133695,
133696,
133697,
133698,
134404,
134405,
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
133791,
},
["Infrared Light"] = {
133731,
133732,
133733,
133734,
134123,
136120,
139128,
},
["Bright Light"] = {
133737,
133738,
133739,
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
175275,
183653,
183656,
207980,
207981,
310341,
310347,
1215481,
1215488,
1215517,
1236979,
},
["Conjure Portal: Skyfire"] = {
133788,
},
["Conjure Portal: Shrine of Seven Stars"] = {
133789,
},
["Conjure Portal: Stormwind"] = {
133790,
},
["Lingering Gaze"] = {
133792,
133793,
134040,
134626,
138467,
140495,
194942,
194945,
194946,
196460,
196502,
196503,
196504,
201395,
201396,
392193,
1215490,
1215494,
1215585,
1296964,
1296965,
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
152517,
152519,
152770,
152772,
189266,
189267,
448416,
},
["Death Nova"] = {
133804,
318900,
344875,
456346,
1215096,
},
["Burn Banner"] = {
133805,
255736,
},
["Unlock Tome"] = {
133806,
},
["Mercury Splash"] = {
133809,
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
["Hekima's Scorn"] = {
133837,
142623,
434884,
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
["Medi-Beam"] = {
133889,
},
["Protection Field"] = {
133890,
285339,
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
133922,
277459,
277462,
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
133937,
133938,
},
["Furious Stone Breath"] = {
133939,
133946,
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
["Universal Remote-Explode"] = {
133955,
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
["Memory of Shadowmoon"] = {
134013,
140217,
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
338697,
440263,
440283,
},
["Mortar Controller Aura"] = {
134022,
},
["Memory of Blade's Edge"] = {
134023,
140216,
},
["Vol'jin's Hearthstone"] = {
134026,
},
["Sumon Bat"] = {
134027,
},
["Gaze"] = {
134029,
195503,
},
["Kick Shell"] = {
134030,
134031,
134073,
},
["Brew Fortitude"] = {
134033,
},
["Memory of Netherstorm"] = {
134039,
140215,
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
["Riding the Tempest"] = {
134048,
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
134141,
},
["Rodent Crate"] = {
134132,
134137,
134142,
134148,
},
["Obelisk of Deception"] = {
134133,
134138,
134143,
134149,
},
["Mind Vision Altar"] = {
134134,
134139,
134144,
134150,
},
["Overridden Excavationbots"] = {
134135,
134140,
134146,
134151,
},
["Alliance Banners"] = {
134136,
134147,
},
["Airship Teleport"] = {
134152,
},
["Supply Ammunition"] = {
134153,
267561,
},
["Loaded for Bear"] = {
134155,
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
246158,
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
137750,
137751,
137752,
137753,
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
["Sunreaver Mana Mine"] = {
134181,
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
["Summon Hungering Soul Fragment"] = {
134207,
},
["Soulrift"] = {
134208,
},
["Memory of the Reliquary"] = {
134210,
},
["Spawn the Reliquary"] = {
134211,
},
["Mana Flux"] = {
134212,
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
["Set Health Relative to Master"] = {
134246,
},
["Thundrous Sweep"] = {
134249,
},
["Insane Crash"] = {
134250,
134478,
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
134256,
138309,
153413,
228650,
325994,
326437,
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
134313,
134315,
134316,
134318,
134319,
134984,
205021,
208141,
269748,
377112,
377114,
377115,
377116,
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
134337,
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
134341,
134694,
139875,
139877,
139909,
139922,
216310,
372053,
372055,
372545,
374466,
385169,
388175,
394783,
395317,
},
["Akama's Trust"] = {
134342,
},
["Acid Glob"] = {
134343,
134344,
},
["Spawn - Ride Demon Creator Vehicle"] = {
134348,
},
["Nether Bomb"] = {
134349,
134350,
134351,
134373,
},
["Sky Golem"] = {
134359,
139192,
},
["Rockfall"] = {
134364,
134365,
134475,
134476,
134539,
134849,
134915,
140431,
208294,
208295,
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
214340,
214342,
215024,
220855,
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
["Snickleblast"] = {
134387,
},
["Horde Exit Plane Teleport"] = {
134388,
},
["Cinder"] = {
134389,
134390,
134391,
},
["Slime Trail"] = {
134397,
134398,
142466,
196237,
196238,
320305,
344001,
363080,
363084,
363194,
364004,
399692,
412424,
412425,
441855,
441856,
446252,
446253,
474153,
474154,
474155,
1217746,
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
1252049,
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
["Flawless Elemental Battle-Stone"] = {
134448,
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
134472,
139536,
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
["Flawless Beast Battle-Stone"] = {
134482,
},
["Corpse Spider Web Spawn"] = {
134483,
},
["Flawless Critter Battle-Stone"] = {
134484,
},
["Flawless Flying Battle-Stone"] = {
134486,
},
["Flawless Magic Battle-Stone"] = {
134487,
},
["Flawless Aquatic Battle-Stone"] = {
134488,
},
["Flawless Mechanical Battle-Stone"] = {
134489,
},
["Flawless Undead Battle-Stone"] = {
134490,
},
["Flawless Humanoid Battle-Stone"] = {
134491,
},
["Flawless Dragonkin Battle-Stone"] = {
134492,
},
["Complete Heart Of The Alliance"] = {
134493,
},
["Polished Elemental Battle-Stone"] = {
134494,
},
["Polished Beast Battle-Stone"] = {
134495,
},
["Polished Battle-Stone"] = {
134496,
},
["Polished Flying Battle-Stone"] = {
134497,
},
["Polished Magic Battle-Stone"] = {
134498,
},
["Polished Aquatic Battle-Stone"] = {
134499,
},
["Head Recently Cast"] = {
134500,
},
["Polished Mechanical Battle-Stone"] = {
134501,
},
["Polished Undead Battle-Stone"] = {
134502,
},
["Polished Humanoid Battle-Stone"] = {
134503,
},
["Polished Dragonkin Battle-Stone"] = {
134504,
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
280619,
},
["Cinder Kitten"] = {
134538,
},
["Acidic Mucus"] = {
134540,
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
["Swift Windsteed"] = {
134573,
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
["Filling Keg"] = {
134641,
},
["Hair of the Dog"] = {
134642,
134701,
},
["Destroy Misplaced Keg"] = {
134643,
},
["Flawless Battle-Stone"] = {
134644,
},
["Perfect Battle-Stone"] = {
134645,
},
["Burning Cinders"] = {
134648,
134756,
134758,
135052,
136330,
137668,
162476,
162477,
162478,
162498,
162558,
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
381410,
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
["Supply Cauldron"] = {
134673,
134684,
134923,
},
["Summon Large Sha"] = {
134675,
},
["Destroy Liquid Fire"] = {
134676,
},
["Summon Sentry"] = {
134677,
213210,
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
["Create Kor'kron Disguise"] = {
134731,
},
["Battle Fatigue"] = {
134732,
206868,
207650,
},
["Kor'kron Disguise"] = {
134733,
134734,
134736,
141886,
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
134755,
140502,
196306,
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
229967,
229968,
247330,
247332,
247358,
247360,
253703,
1249587,
},
["Eye Sentry Pattern"] = {
134757,
196303,
},
["Proc Test"] = {
134760,
381462,
},
["Polished Critter Battle-Stone"] = {
134761,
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
["Chains of Faith"] = {
134767,
},
["Wrath of the Light"] = {
134768,
},
["Mortal Throw"] = {
134771,
},
["Get Off!"] = {
134772,
},
["Begin Day E Questing pt. 2"] = {
134773,
},
["Drain"] = {
134776,
180424,
180425,
180445,
180446,
187340,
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
247739,
247742,
266173,
267237,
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
134808,
},
["Begin Day E Questing pt. 4"] = {
134801,
},
["Swarm Mentality"] = {
134805,
},
["Clear Death Beam Visual"] = {
134806,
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
134821,
137446,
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
134832,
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
["Time Field: Slow"] = {
134858,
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
["Memory Wine Scene: Init"] = {
134868,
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
["Sha Bolts"] = {
134878,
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
["Grummle Disguise"] = {
134886,
},
["Dragon Cannon Fire"] = {
134890,
},
["Pandaren Fire Spirit"] = {
134892,
},
["Pandaren Air Spirit"] = {
134894,
},
["Pandaren Earth Spirit"] = {
134895,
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
["Teleport: Bort's Place"] = {
134917,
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
["Footman's Resolve"] = {
134944,
},
["SI:7 Training"] = {
134945,
},
["Supremacy of the Alliance"] = {
134946,
},
["Howling Winds"] = {
134947,
136569,
143929,
143937,
288099,
288169,
288199,
289861,
289866,
290053,
290284,
290535,
341355,
341459,
341509,
341510,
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
["Grunt's Tenacity"] = {
134953,
},
["Kor'kron Elite"] = {
134954,
},
["Supremacy of the Horde"] = {
134956,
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
["Cleverly Disguised Bug"] = {
134970,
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
["Potion of Brawler's Might"] = {
134986,
},
["Potion of Brawler's Cunning"] = {
134987,
},
["A King Among Men: Trigger Lynna Salute"] = {
134988,
},
["Potion of Brawler's Deftness"] = {
134989,
},
["Decoding"] = {
134993,
167981,
303556,
},
["Meet the Scout: Summon Hilda Actor"] = {
134996,
},
["The Nose Knows"] = {
134997,
},
["Brawler's Healing Potion"] = {
134998,
},
["Three-Quarters Pie"] = {
134999,
196307,
},
["Incomplete Incorporeality Initiator"] = {
135002,
},
["Ray of Frost Cleanup"] = {
135010,
},
["Helix's Acceleration Chemical Kafa Solution"] = {
135011,
},
["Ping Nero"] = {
135012,
},
["Jade Warlord Defeated"] = {
135013,
},
["Throw Rotten Fruit"] = {
135014,
},
["Garrosh Kick"] = {
135020,
},
["Agent Townsley Credit"] = {
135021,
},
["Carousel Dragon"] = {
135022,
},
["Carousel Gryphon"] = {
135023,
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
["Carousel Murloc"] = {
135025,
},
["Carousel Rocket"] = {
135026,
},
["Carousel Wyvern"] = {
135027,
},
["Clear Shan Kien Aura"] = {
135028,
},
["Arcane Cast Visual - Instant"] = {
135030,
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
["Brawler's Mega-Potent Healing Potion"] = {
135081,
},
["Friendly Favor"] = {
135082,
},
["The Harmonic Mallet"] = {
135087,
},
["Attack Prediction Algorithm Generator"] = {
135088,
},
["The Harmonic Mallet - Clean-up"] = {
135089,
},
["Thunderstruck"] = {
135091,
135095,
135096,
135098,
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
135110,
217111,
217112,
217113,
217136,
},
["Draw Spear"] = {
135111,
},
["Flame Extension"] = {
135112,
136309,
},
["Summon Sha from Energized Iron pt. 1"] = {
135113,
},
["Summon Sha from Rock pt. 2"] = {
135117,
},
["Summon Sarannha"] = {
135119,
135126,
135198,
135208,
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
["Summon Avartu"] = {
135135,
},
["Bolstered Ego"] = {
135137,
},
["Instance Portal Dummy"] = {
135139,
135209,
},
["Frozen Resilience"] = {
135142,
135144,
},
["Crashing Thunder"] = {
135143,
135150,
135151,
135153,
396423,
397110,
436707,
1214324,
1214325,
1214326,
},
["Dead Zone"] = {
135147,
137226,
137227,
137228,
137229,
137230,
137231,
137232,
159952,
},
["External Combustion Engine"] = {
135148,
135149,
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
["Clock'em"] = {
135156,
},
["Stealth Field"] = {
135157,
156136,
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
["Summon Darnassian Mage"] = {
135168,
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
["Throw Potions"] = {
135175,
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
["Dead Zone: Left"] = {
135199,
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
["Summon Ishi"] = {
135212,
135214,
},
["Summon Orestes Area Aura"] = {
135215,
},
["Summon Aenea Area Aura"] = {
135216,
},
["Reaver Bombs"] = {
135219,
135222,
},
["Enchanted Shot"] = {
135220,
138781,
},
["Dead Zone: Right"] = {
135223,
},
["Handy-Dandy Bug Off Sprayer"] = {
135224,
},
["Dead Zone: Back"] = {
135225,
159723,
},
["Summon Shale Shards"] = {
135226,
},
["Adverse Reaction"] = {
135227,
1286134,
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
["Giant Bone Spider"] = {
135254,
},
["Fungal Abomination"] = {
135255,
},
["Mr. Bigglesworth"] = {
135256,
},
["Stitched Pup"] = {
135257,
},
["Harbinger of Flame"] = {
135258,
},
["Corefire Imp"] = {
135259,
},
["Night Elf Construction Progress"] = {
135260,
},
["Ashstone Core"] = {
135261,
},
["Untamed Hatchling"] = {
135263,
},
["Chrominius"] = {
135264,
},
["Death Talon Whelpguard"] = {
135265,
},
["Viscidus Globule"] = {
135266,
},
["Anubisath Idol"] = {
135267,
},
["Mini Mindslayer"] = {
135268,
},
["Fire a Volley"] = {
135269,
161447,
},
["Ram Rod"] = {
135271,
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
135289,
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
135299,
187698,
187699,
187700,
256678,
256679,
256682,
256688,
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
["Powder Fire"] = {
135314,
},
["Riding Wyvern"] = {
135316,
274103,
306164,
},
["Fill Bucket"] = {
135317,
},
["Powder Burn"] = {
135318,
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
135327,
255827,
284983,
1297914,
1297915,
},
["Tear of the Sin'dorei"] = {
135330,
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
["Dead Zone: Front"] = {
135361,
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
["Bottled"] = {
135376,
},
["Summon Fennie's Kite C"] = {
135380,
},
["Rabble Rouse"] = {
135387,
294312,
},
["Enchanted Sleeping Dust"] = {
135388,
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
["Cannonball Impact"] = {
135400,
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
["Summon Wild Vine"] = {
135410,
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
["Grand Armored Gryphon"] = {
135416,
},
["Chaingun"] = {
135417,
135465,
135466,
135467,
135468,
135469,
135470,
},
["Grand Armored Wyvern"] = {
135418,
},
["Lorewalker Stage Effect - Light Beam: Feralas Green"] = {
135419,
},
["Brutal Charge"] = {
135421,
135427,
135429,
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
["Re-Configured Remote Shock"] = {
135422,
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
135445,
454496,
454709,
454710,
},
["Throw Rotten Watermelon"] = {
135446,
},
["Throw Rotten Banana"] = {
135447,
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
307434,
308244,
308582,
309575,
316947,
317238,
327357,
327358,
327361,
345528,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
353440,
1266314,
},
["Throwing Unstable Explosive"] = {
135458,
},
["Update Phases"] = {
135460,
143944,
155164,
190978,
284644,
291217,
294488,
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
368681,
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
135500,
142994,
184464,
188476,
200781,
200786,
200789,
208504,
208505,
219583,
219598,
221303,
221304,
253679,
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
["Mind Games"] = {
135507,
},
["Ancient Roots"] = {
135508,
},
["Tormented Thoughts"] = {
135510,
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
["Reforged Body"] = {
135529,
},
["Quarrypounder Ejector Seat Landing"] = {
135530,
},
["Reforged Soul"] = {
135531,
},
["Reforged Mind"] = {
135532,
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
135570,
135583,
136161,
136574,
136590,
136591,
136592,
136596,
137654,
137656,
137710,
137711,
376346,
382118,
383871,
384910,
384935,
384940,
384946,
385154,
467341,
1254670,
},
["Summon Wild Treants"] = {
135571,
},
["Portable Wormhole"] = {
135572,
},
["Wormhole Pull Target"] = {
135573,
136095,
136096,
136097,
136308,
},
["Cluster Rocket"] = {
135574,
136109,
136110,
136284,
136297,
},
["War Boat Cosmetics"] = {
135575,
},
["Extra Action Button Cover Spell"] = {
135576,
},
["Transform - Cosmetic Visual"] = {
135586,
},
["Grenade"] = {
135592,
273918,
273919,
},
["Lightning Bomb"] = {
135594,
136023,
136307,
257531,
257663,
257664,
257665,
257666,
257667,
265488,
265489,
265490,
272301,
273978,
},
["River of Pain"] = {
135595,
},
["Stage 2 - Boss Emote"] = {
135598,
},
["Portable Land Mine"] = {
135599,
136106,
136107,
},
["Deploy Exploding Sheep"] = {
135604,
},
["Detonate Sheep"] = {
135605,
},
["Undying Secrets"] = {
135607,
},
["Breathing Fire"] = {
135612,
135613,
},
["Kindle Flame"] = {
135614,
},
["Pierre"] = {
135615,
138824,
139196,
},
["Artillery Shot"] = {
135616,
285928,
},
["Charge Momentum"] = {
135617,
},
["Winning Strike"] = {
135619,
},
["Great Hex"] = {
135625,
135626,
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
["Charm Amber"] = {
135641,
},
["Charm Mishka"] = {
135642,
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
["Charm Sully"] = {
135653,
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
135991,
135992,
135993,
135994,
},
["Bouncing Bolt"] = {
135683,
136361,
136366,
136372,
136391,
136395,
138706,
389675,
389678,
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
["Anglers Grand Commendation"] = {
135704,
},
["Prevention Aura - Laborer's Tool"] = {
135706,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Summon Fetching Stick"] = {
135709,
},
["Operation: Shieldwall Grand Commendation"] = {
135710,
},
["Dominance Offensive Grand Commendation"] = {
135711,
},
["The Lorewalkers Grand Commendation"] = {
135712,
},
["Order of the Cloud Serpent Grand Commendation"] = {
135713,
},
["The Tillers Grand Commendation"] = {
135714,
},
["Shado-Pan Grand Commendation"] = {
135715,
},
["August Celestials Grand Commendation"] = {
135716,
},
["Golden Lotus Grand Commendation"] = {
135717,
},
["Ride Vehicle - Lt Ethan Jacobson"] = {
135718,
},
["Klaxxi Grand Commendation"] = {
135719,
275036,
},
["Ride Vehicle - Sunny"] = {
135720,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Prevention Aura - Battle Rations"] = {
135722,
},
["A King Among Men: Complete"] = {
135723,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Prevention Aura - Brittle Roots"] = {
135725,
},
["Cosmetic - Lightning State"] = {
135727,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Prevention Aura - Jungle Hops"] = {
135730,
},
["Forcecast Summon Conversation Stalker"] = {
135735,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Prevention Aura - Krasari Iron"] = {
135737,
},
["Sha Blaze"] = {
135738,
135750,
135753,
135766,
135767,
},
["Blademaster's Charge"] = {
135739,
135749,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Prevention Aura - Liquid Fire"] = {
135741,
},
["Shredding Spin"] = {
135742,
135743,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Prevention Aura - Meaty Haunch"] = {
135745,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Prevention Aura - Misplaced Keg"] = {
135748,
},
["Snake Oil Boss Emote"] = {
135751,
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
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Prevention Aura - Spirit-Kissed Water"] = {
135757,
},
["Summon Conversation Stalker 2"] = {
135758,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Prevention Aura - Unexploded Cannonball"] = {
135762,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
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
["Consuming Doubt"] = {
135773,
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
135784,
135811,
},
["Infinite Nightmares"] = {
135780,
135809,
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
135833,
135834,
135835,
135836,
135837,
135838,
},
["Utter Despair"] = {
135839,
135841,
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
135847,
135848,
},
["Daytime"] = {
135850,
},
["Forboding"] = {
135852,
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
248606,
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
["Summon Portal to Darnassus"] = {
135888,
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
["Summon Fennie"] = {
135912,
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
["Holy Word: Punishment"] = {
135925,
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
135931,
136038,
206477,
229511,
232697,
277340,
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
["Ella's Critter Snack"] = {
135935,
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
["DLA Hotfix 000"] = {
135948,
},
["DLA Hotfix 001"] = {
135949,
},
["DLA Hotfix 002"] = {
135950,
},
["DLA Hotfix 003"] = {
135951,
},
["DLA Hotfix 004"] = {
135952,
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
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
["JLR Hotfix 003"] = {
135959,
},
["JLR Hotfix 004"] = {
135960,
},
["JLR Hotfix 005"] = {
135961,
},
["JLR Hotfix 006"] = {
135962,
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
["Beam Rifle"] = {
135967,
},
["Charm Kromthar"] = {
135968,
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
["Malformed Blood"] = {
136050,
},
["Congeal Blood"] = {
136051,
273451,
278548,
278550,
278553,
278557,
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
["Charm Rivett"] = {
136078,
},
["Charm Kiryn"] = {
136079,
},
["Charm Shokia"] = {
136080,
},
["Woundripper"] = {
136081,
},
["Needle and Thread"] = {
136083,
},
["Sense for Weakness"] = {
136084,
},
["Vapor Lock"] = {
136085,
},
["Archer's Grace"] = {
136086,
},
["Heartwarmer"] = {
136087,
},
["Deadeye"] = {
136088,
174410,
175633,
256037,
256038,
256039,
256044,
321460,
},
["Arcane Sight"] = {
136089,
180443,
227080,
305022,
},
["Mender's Charm"] = {
136090,
},
["Knightly Valor"] = {
136091,
},
["Superior Durability"] = {
136092,
},
["Scrutiny"] = {
136102,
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
["Crimson Bloom"] = {
136122,
},
["Burst of Amber"] = {
136123,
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
["Blood-Soaked Invitation"] = {
136149,
},
["Freeze Cyclone"] = {
136153,
},
["Caustic Spike"] = {
136154,
},
["Ignite Cyclone"] = {
136159,
},
["Grand Gryphon"] = {
136163,
},
["Grand Wyvern"] = {
136164,
},
["Happiness Cosmetic"] = {
136169,
},
["Amber Armor"] = {
136174,
},
["Amber Retaliation"] = {
136175,
},
["Mutation"] = {
136178,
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
136189,
136190,
138739,
138740,
141264,
258139,
261920,
418605,
418607,
},
["Trigger Creature Despawn Actions [NO NOT LOCALIZE]"] = {
136191,
},
["Arcing Lightning"] = {
136193,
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
136211,
},
["Wrathion - OCL - Add Prismatic Socket Dummy"] = {
136212,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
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
["Caustic Gas"] = {
136216,
},
["Acidic Spines"] = {
136218,
},
["Acidic Explosion"] = {
136219,
136220,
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
136231,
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
["Pustule Eruption"] = {
136247,
136248,
136249,
140499,
351094,
352095,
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
["Brawl Sound - Alliance, Pre-Fight (DNT)"] = {
136328,
},
["Brawl Sound - Horde, Fight (DNT)"] = {
136329,
},
["Arc Nova"] = {
136338,
149180,
},
["Stormcloud"] = {
136340,
136345,
139900,
139901,
},
["Static Shield"] = {
136341,
136342,
136343,
},
["Unlock Gate"] = {
136344,
},
["Flaming Head Visuals"] = {
136354,
},
["Flaming Head Explode"] = {
136356,
136365,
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
["Touch of the Ritual Blade"] = {
136377,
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
["Armored Skyscreamer"] = {
136400,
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
["Polymorph: Goat"] = {
136426,
136794,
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
["Empowered Shock"] = {
136438,
136607,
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
136452,
136520,
137664,
295795,
},
["Skin of the Saurok"] = {
136461,
138496,
},
["Spawn of Horridon"] = {
136471,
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
136475,
447395,
},
["Fusion Slash"] = {
136478,
},
["Twisted Spirit Summon"] = {
136481,
},
["Calling the Beast"] = {
136483,
136776,
137428,
},
["Gusting Grimoire"] = {
136484,
},
["Twisted Spirit Charge at Summoner"] = {
136485,
},
["Spirit Detonate"] = {
136486,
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
["Ghastly Charger"] = {
136505,
},
["Spirit Twisting"] = {
136506,
140433,
},
["Dark Portal"] = {
136508,
1266028,
},
["Freedom!"] = {
136510,
170624,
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
["Conflagrated Weapon"] = {
136528,
136538,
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
["Summon Ball Lightning"] = {
136543,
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
136573,
},
["Spirit Spire"] = {
136578,
},
["Soul Shred"] = {
136579,
152979,
},
["Soul Beam"] = {
136580,
136924,
192474,
231203,
232216,
232239,
232645,
245286,
250751,
},
["Soul Shock"] = {
136581,
},
["Darkmoon Top Hat"] = {
136583,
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
["Darkmoon Fishing Cap"] = {
136600,
},
["Drop Flag"] = {
136601,
},
["Arise"] = {
136602,
},
["Stern Gaze"] = {
136603,
136616,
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
136646,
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
["QA Test - Push Loot - Force Mailer"] = {
136651,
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
["Electrified Chains"] = {
136695,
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
["Deadly Plague"] = {
136710,
},
["Summon Risen Ancestors"] = {
136715,
},
["Ghastly Roar"] = {
136716,
},
["Blazing Sunlight"] = {
136719,
},
["Slumber Spores"] = {
136722,
1292223,
},
["Frighten Skyscreamer"] = {
136726,
},
["Ghost Stampede"] = {
136727,
136736,
},
["Lightning Elemental Cosmetic"] = {
136731,
140753,
},
["Cosmetic - Freeze Legs (no anim)"] = {
136732,
140658,
},
["Ghost Dinosaur Stampede"] = {
136733,
136734,
136745,
},
["Smash Zandalari Offering"] = {
136735,
},
["Rune of the Storm"] = {
136737,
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
251022,
251023,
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
136752,
136768,
137164,
137749,
1260286,
1260290,
1260301,
1260306,
1260741,
1263393,
1263614,
1263632,
},
["Slashing Talons"] = {
136753,
259597,
265529,
278397,
465829,
},
["Soulsteal"] = {
136754,
136756,
136757,
136758,
160590,
257226,
1297627,
1297628,
1297629,
},
["God-Hulk Death"] = {
136755,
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
["Spirit Link Idol"] = {
136764,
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
["Weak Spot"] = {
136780,
136781,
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
334568,
378241,
421740,
},
["Arcane Emancipation"] = {
136792,
136798,
136804,
},
["Dino-Mending"] = {
136797,
138770,
259417,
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
["Charm Skyscreamer"] = {
136810,
},
["Summon Basilisk"] = {
136811,
217612,
361074,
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
["Withered Will"] = {
136822,
},
["Lightning Lance"] = {
136828,
},
["SPLASH!"] = {
136831,
},
["Saurid Venom"] = {
136832,
271876,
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
["Ooze Explosion"] = {
136841,
193938,
},
["Mighty Crash"] = {
136844,
},
["Lightning Whip"] = {
136845,
136846,
136850,
137499,
201097,
201099,
201100,
201101,
201308,
212014,
212015,
},
["Quicksilver Area Trigger"] = {
136849,
},
["Death Stare"] = {
136854,
},
["Entrapped"] = {
136857,
},
["Summon Saurok Add"] = {
136858,
},
["Fortified"] = {
136864,
157252,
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
136889,
},
["Mighty Shield"] = {
136868,
},
["Tail Slam"] = {
136870,
1283467,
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
["Ensnared"] = {
136878,
204195,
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
["Call Lightning (Cosmetic, 4.0 scale)"] = {
136891,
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
["Frigid Assault"] = {
136903,
136904,
136910,
136911,
},
["Whirling Attack"] = {
136905,
136906,
},
["Create Shockwave - Left"] = {
136907,
},
["Create Shockwave - Right"] = {
136908,
},
["Incantation of Gura"] = {
136909,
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
["Frostbite Screen Effect"] = {
136926,
},
["Clear Tombs"] = {
136927,
},
["Soul Shift"] = {
136930,
136947,
},
["Nearby Players"] = {
136936,
},
["Soul Capture"] = {
136945,
},
["Being Eaten"] = {
136946,
},
["Displace"] = {
136948,
139110,
139214,
140583,
1266107,
},
["HMC Dummy Effect Demon Creator 2"] = {
136949,
},
["Toss the Creeper"] = {
136950,
},
["Anima Ring"] = {
136954,
136955,
136956,
136957,
136958,
136959,
136960,
136962,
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
["Resonance Siphon"] = {
136970,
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
252215,
1293969,
1298484,
},
["Moon"] = {
136982,
},
["Blood Bolt"] = {
136985,
165122,
174574,
256099,
260879,
263502,
264737,
264741,
265084,
274017,
274284,
274992,
274993,
276435,
276436,
277643,
278963,
288962,
308355,
453874,
455588,
1214362,
1301762,
1301764,
},
["Infusing with Loa"] = {
136988,
},
["Shadow Heal"] = {
136993,
310842,
},
["Summon Disabled Construct"] = {
136994,
137688,
},
["Deadly Mutagen"] = {
136995,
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
137045,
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
256466,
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
137093,
137094,
146317,
467006,
467224,
468414,
1215055,
},
["Pierce the Veil"] = {
137095,
341274,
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
137104,
137152,
},
["IoTK - Mines/Forge - Itoka Encounter - Ball Lightning - Create Area Trigger (NLC)"] = {
137109,
},
["Grip of the Grave"] = {
137110,
137111,
137112,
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
137139,
},
["Drain Spirit"] = {
137125,
137128,
138872,
310163,
319310,
},
["Cosmetic Black Cloud"] = {
137126,
},
["Summon Draining Spirit"] = {
137127,
},
["Crashing Star"] = {
137129,
137130,
139561,
139565,
408310,
468978,
468981,
},
["Column of Thunder"] = {
137132,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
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
["Spirit Slash"] = {
137140,
137560,
},
["Starry Sky"] = {
137141,
137193,
},
["Ring of Thunder"] = {
137142,
224862,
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
137176,
140210,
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
137167,
137173,
137175,
137180,
137370,
137371,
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
194445,
197716,
251580,
427601,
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
137423,
137425,
137429,
137437,
139203,
139206,
139209,
139210,
139233,
193611,
193617,
201297,
201301,
215630,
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
137203,
137287,
},
["Blessed Time Out Visual"] = {
137204,
},
["Fire and Brimstone"] = {
137209,
196408,
348519,
348528,
348532,
348539,
351808,
351810,
351811,
351824,
351833,
},
["Assemble the Statue"] = {
137217,
},
["Ride Flying Pterodactyl"] = {
137218,
},
["Molten Overload"] = {
137221,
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
245469,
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
301410,
},
["Charged Moganite"] = {
137257,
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
["Voice of the Thunder King"] = {
137270,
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
["Buried Alive!"] = {
137280,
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
1251622,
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
137345,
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
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Spirit Barrier"] = {
137329,
273040,
},
["Beast of Nightmares"] = {
137332,
137341,
137375,
},
["Summon Mogu Warrior Spirit"] = {
137333,
},
["Rage of Kros"] = {
137334,
},
["Saurok Death Trigger"] = {
137335,
},
["Tactical Mana Bomb Explosion"] = {
137337,
137486,
137488,
},
["Thunderstorm - Test"] = {
137343,
},
["Wrath of the Loa"] = {
137344,
137347,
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
137350,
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
["Cosmetic - Turn Invisible"] = {
137358,
},
["Marked Soul"] = {
137359,
450629,
},
["Pickup Items"] = {
137373,
},
["Focused Lightning Detonation"] = {
137374,
139211,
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
["Cosmetic - Soul Harvest"] = {
137383,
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
["Shadowed Gift"] = {
137390,
137407,
},
["Awaken Lurkers"] = {
137394,
},
["Darken Lurkers"] = {
137396,
},
["Spirit's Wrath"] = {
137397,
137400,
137402,
1308093,
1308125,
1308437,
1308479,
1308639,
},
["Shadowed Time Out Visual"] = {
137398,
},
["Light of Day"] = {
137401,
137403,
137432,
137493,
137494,
138801,
138803,
138804,
138822,
138823,
},
["Tears of the Sun"] = {
137404,
137405,
138744,
138745,
138746,
},
["Expose Lurkers"] = {
137406,
140128,
},
["Fan of Flames"] = {
137408,
137409,
},
["Blazing Radiance"] = {
137410,
137411,
137474,
137475,
139412,
155277,
155382,
155484,
},
["Flames of Passion"] = {
137412,
137414,
137415,
137416,
137417,
},
["Ice Comet"] = {
137418,
137419,
137420,
137495,
137722,
137723,
137739,
138795,
138797,
138798,
138799,
140855,
170032,
231413,
231414,
231419,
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
137440,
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
137463,
137578,
},
["Wrath of the Direhorn"] = {
137464,
137518,
},
["Waves of the Hydra"] = {
137465,
},
["Gusts of the Hawk"] = {
137466,
137537,
137539,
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
137485,
139464,
139467,
139468,
140031,
},
["Wall Explosion Scene"] = {
137490,
},
["Nuclear Inferno"] = {
137491,
137492,
137524,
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
["Frill Blast"] = {
137505,
254970,
},
["Spiritfire Beam"] = {
137508,
137511,
139895,
254971,
254979,
255007,
255008,
265455,
265456,
267305,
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
1292904,
},
["Feed Young"] = {
137528,
},
["Focused Lightning Conduction"] = {
137530,
},
["Tidal Force"] = {
137531,
137715,
137716,
137717,
137718,
138688,
138689,
140863,
220628,
220636,
220638,
246729,
277044,
277045,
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
137542,
162257,
162261,
162263,
220569,
220581,
220597,
259744,
266056,
288128,
288129,
303607,
368294,
1237033,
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
["Will to Live"] = {
137551,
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
["Red Panda"] = {
137568,
},
["Intro Scene Completion"] = {
137571,
},
["Disrupt"] = {
137574,
183752,
183781,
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
["Tempus Repit"] = {
137590,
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
137596,
266511,
306873,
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
155201,
161769,
268020,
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
362970,
398760,
1215071,
1215089,
1215124,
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
277473,
277474,
460582,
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
137639,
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
231627,
411102,
},
["Shadowed Soul"] = {
137650,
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
137703,
176760,
281925,
298902,
298903,
299281,
338439,
377365,
377366,
377934,
428521,
1295681,
},
["Flame Barrage"] = {
137704,
137705,
455933,
455935,
455936,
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
["Frost Spew"] = {
137733,
137734,
},
["Light of Day Controller"] = {
137738,
},
["Kill Credit: Scout Captain Daelin"] = {
137741,
},
["Arcane Spew"] = {
137742,
137743,
},
["Consuming Magic"] = {
137746,
},
["Elixir of the Jade Moon"] = {
137755,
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
191716,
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
295644,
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
137972,
137975,
137986,
},
["Lightning Diffusion"] = {
137905,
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
["Cosmetic - Health Equalize"] = {
137970,
},
["Concealing Fog"] = {
137973,
288812,
336556,
},
["Living Sandling"] = {
137977,
},
["Toxic Blood"] = {
137980,
169218,
169267,
170759,
210504,
210505,
395997,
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
137984,
137997,
260068,
263540,
263544,
263563,
263600,
263603,
},
["Static Electricity"] = {
137985,
212190,
258886,
258888,
381965,
},
["Trigger Ritual Lightning"] = {
137992,
137993,
},
["Long-Range Ritual Lightning"] = {
137994,
},
["Short-Range Ritual Lightning"] = {
137995,
},
["Focused Blast"] = {
137996,
138000,
181912,
181913,
181927,
188043,
204468,
204471,
204483,
209932,
237353,
330755,
},
["Fireball Trap"] = {
138001,
},
["Fluidity"] = {
138002,
},
["Nullify Magic"] = {
138004,
176476,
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
["Dispel Trap"] = {
138005,
},
["Electrified Waters"] = {
138006,
},
["Lightning Empowerment"] = {
138016,
222041,
},
["Golem Reset"] = {
138020,
},
["Teleport: Isle of the Thunder King"] = {
138021,
138023,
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
313746,
366302,
366303,
},
["Horrific Visage"] = {
138040,
140480,
216881,
216882,
216884,
228555,
264407,
408817,
410294,
},
["Meteor Shower"] = {
138042,
138045,
138107,
139248,
165864,
214553,
214560,
214561,
214564,
214565,
284408,
1264126,
1264128,
1264129,
1264130,
1288400,
1291767,
1291769,
1291770,
1291771,
},
["Vengeful Spirit"] = {
138043,
139003,
245383,
250501,
255482,
},
["Thunder Crush"] = {
138044,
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
423935,
423936,
423937,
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
["Amplifier"] = {
138070,
},
["Green Shadowy"] = {
138071,
},
["Crystal Siphon"] = {
138072,
},
["Mantle of the Thunder King"] = {
138073,
138079,
},
["Crystal Siphon - Award Item"] = {
138075,
},
["Active Tile"] = {
138076,
},
["Sunreaver Micro-Sentry"] = {
138082,
},
["Zandalari Kneebiter"] = {
138087,
},
["Summon Lor'Themar"] = {
138088,
138097,
139721,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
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
326190,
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
["Summon Saurok"] = {
138101,
138115,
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
["Incantation of Haqin"] = {
138110,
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
255575,
255577,
255835,
255836,
256958,
260665,
260666,
260667,
260668,
274795,
274797,
274806,
288977,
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
["Lightning Fissure Conduction"] = {
138133,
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
["Electric Frenzy"] = {
138154,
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
["Son of Animus"] = {
138161,
},
["Item - Paladin T15 Retribution 4P Bonus"] = {
138164,
},
["Pool of Goo"] = {
138171,
138173,
},
["Thunder Trap"] = {
138172,
138178,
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
138190,
138191,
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
["Lei Shen's Gift"] = {
138201,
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
138215,
138243,
},
["Drop Feed Pool"] = {
138209,
},
["Runic Power"] = {
138214,
189096,
195191,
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
["Deep Rage"] = {
138225,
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
["Electro Pulse"] = {
138235,
138239,
},
["Item - Monk T15 Brewmaster 4P Bonus"] = {
138236,
},
["Purifier"] = {
138237,
300963,
300990,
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
["Electro Wave"] = {
138270,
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
["Spectral Porcupette"] = {
138285,
},
["Item - Druid T15 Restoration 4P Bonus"] = {
138286,
},
["Stunted Direhorn"] = {
138287,
},
["Unstable Anima"] = {
138288,
138294,
138295,
338730,
338739,
338783,
1236512,
1236513,
1236514,
1236515,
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
["Anima Explosion"] = {
138296,
140998,
},
["Unstable Vita"] = {
138297,
138308,
138370,
138371,
306202,
306211,
306257,
306273,
306798,
316003,
316005,
},
["Fortitude of the Ox"] = {
138298,
138300,
},
["Item - Priest T15 Healer 4P Bonus"] = {
138301,
},
["Golden Apparition"] = {
138302,
},
["Item - Shaman T15 Restoration 2P Bonus"] = {
138303,
},
["Item - Shaman T15 Restoration 4P Bonus"] = {
138305,
},
["Serpent's Vitality"] = {
138306,
},
["Energy Sphere"] = {
138310,
138311,
140674,
327565,
},
["Crane Rush"] = {
138314,
138318,
144470,
144495,
436852,
436855,
436865,
},
["Item - Monk T15 Windwalker 4P Bonus"] = {
138315,
},
["Item - Mage T15 2P Bonus"] = {
138316,
},
["Feed Pool"] = {
138319,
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
["Draw Vita"] = {
138328,
306090,
},
["Unleashed Anima"] = {
138329,
323011,
323060,
327274,
327275,
},
["Unleashed Vita"] = {
138330,
306115,
},
["Imbued with Anima"] = {
138331,
},
["Imbued with Vita"] = {
138332,
},
["Murderous Strike"] = {
138333,
},
["Bubbling Anima"] = {
138335,
138336,
},
["Cauterizing Flare"] = {
138337,
306877,
},
["Summon Sanguine Horror"] = {
138338,
},
["Summon Crackling Stalker"] = {
138339,
},
["Crackle"] = {
138340,
192637,
199805,
199807,
199808,
199818,
355577,
355579,
355581,
428609,
428610,
428611,
428612,
1235052,
1235058,
},
["Sanguine Volley"] = {
138341,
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
["Static Wound"] = {
138349,
138389,
},
["Item - Druid T15 Balance 4P Bonus"] = {
138350,
},
["Nature's Grace"] = {
138351,
344352,
393958,
393959,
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
["Lightning Arrow"] = {
138366,
},
["Item - Hunter T15 4P Bonus"] = {
138367,
},
["Plant Mogu Weapon"] = {
138368,
},
["Alter Item Test"] = {
138369,
},
["Vita Sensitivity"] = {
138372,
},
["Item - Mage T15 4P Bonus"] = {
138376,
},
["Attack Unarmed"] = {
138377,
},
["Sunfur Panda"] = {
138380,
},
["Snowy Panda"] = {
138381,
},
["Mountain Panda"] = {
138382,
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
170922,
170923,
170924,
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
["Vertex Color Gray (100%)"] = {
138394,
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
["Stolen Shado-Pan Insignia"] = {
138417,
},
["Stolen Klaxxi Insignia"] = {
138418,
},
["Stolen Celestial Insignia"] = {
138419,
},
["Stolen Golden Lotus Insignia"] = {
138420,
},
["Confidence of Kros"] = {
138422,
},
["Cobalt Primordial Direhorn"] = {
138423,
},
["Amber Primordial Direhorn"] = {
138424,
},
["Slate Primordial Direhorn"] = {
138425,
},
["Jade Primordial Direhorn"] = {
138426,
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
["Ancient Zandalari Knowledge"] = {
138430,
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
["Blooming Breath"] = {
138443,
146446,
},
["Bop Barrage"] = {
138444,
138445,
},
["Podling Carry Meat"] = {
138446,
},
["Lingering Energies"] = {
138450,
309755,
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
144399,
},
["Forge Fire Summon Controller"] = {
138456,
},
["Forge Fire Wave Summon"] = {
138457,
},
["Forge Fire Wave Summon (N)"] = {
138458,
},
["Forge Fire Wave Summon (E)"] = {
138459,
},
["Forge Fire Wave Summon (S)"] = {
138460,
},
["Forge Fire Wave Summon (W)"] = {
138461,
},
["Forge Fire Wave Visual"] = {
138462,
},
["Forge Fire Wave Periodic"] = {
138463,
},
["Forge Fire Wave"] = {
138465,
},
["Forge Fire Wave Stalker Periodic"] = {
138466,
},
["Forge Fire"] = {
138468,
138469,
210347,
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
["Barbed Needle"] = {
138478,
},
["Flurry of Teeth"] = {
138479,
138481,
},
["Crimson Wake"] = {
138480,
138485,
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
["Incantation of Deng"] = {
138487,
},
["Sand Channeling"] = {
138488,
},
["Devouring Plague"] = {
138490,
369128,
},
["Saur-Blast"] = {
138492,
},
["Power Word: Dinosaur"] = {
138493,
165169,
},
["Sand Ground"] = {
138495,
},
["Volt Fissure"] = {
138507,
138508,
138512,
},
["Internal Maze Test Slice 11 [DNT]"] = {
138520,
},
["Stormbreath"] = {
138539,
138573,
138583,
139605,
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
["Rare Drop Tracking Quest"] = {
138545,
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
138556,
245402,
246985,
295443,
310681,
},
["Burning Embers"] = {
138557,
142298,
142692,
250128,
250691,
387028,
387036,
397376,
1243630,
1243631,
1243632,
1243633,
1243634,
},
["Curse of Ultimate Doom"] = {
138558,
},
["Excruciating Agony"] = {
138560,
340588,
340589,
},
["Aura of Omnipotence"] = {
138563,
},
["Explosive Slam"] = {
138569,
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
["Seed of Terrible Destruction"] = {
138587,
138588,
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
["Sunreaver's Wisdom"] = {
138606,
},
["Matter Swap"] = {
138609,
138613,
138615,
138618,
},
["Fiery Core"] = {
138610,
},
["Annoying Imp"] = {
138621,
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
138629,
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
["Bone-White Primal Raptor"] = {
138640,
},
["Red Primal Raptor"] = {
138641,
},
["Black Primal Raptor"] = {
138642,
},
["Green Primal Raptor"] = {
138643,
},
["Siphon Anima"] = {
138644,
315393,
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
328684,
329391,
334256,
350074,
351938,
352908,
355554,
},
["Xuen's Blessed Alacrity"] = {
138645,
138855,
},
["Lightning Steel Ingot"] = {
138646,
},
["Resurrect Nalak"] = {
138648,
},
["Launch Riding Quest"] = {
138654,
},
["Touch of the Animus"] = {
138659,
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
["Frost Bulwark"] = {
138668,
},
["Divine Renewal"] = {
138669,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Dark Sunder"] = {
138677,
},
["Glacial Freeze"] = {
138678,
138687,
142321,
142322,
},
["Despawn Ice Comet"] = {
138679,
},
["Place Empowered Soulcore"] = {
138680,
},
["Summon Wild Imps"] = {
138685,
138748,
},
["Direhorn Disguise"] = {
138686,
},
["Glacial Freeze Totem"] = {
138690,
142320,
},
["Anima Font"] = {
138691,
138694,
138697,
138707,
339331,
339332,
339333,
339334,
343394,
343395,
343396,
344414,
},
["Small Sha Fixate"] = {
138692,
},
["Earth Blast"] = {
138696,
148105,
177158,
270459,
},
["Superluminal"] = {
138699,
},
["Acceleration"] = {
138703,
143411,
214120,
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
["Lightning Chase"] = {
138721,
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
138724,
274418,
274419,
274420,
295078,
295117,
295132,
295137,
295165,
295166,
298627,
299333,
305694,
386646,
386647,
1264296,
1264304,
},
["Point of Light Visual"] = {
138725,
},
["Shadowy Minion Controller Spawn"] = {
138726,
},
["Change of Tactics"] = {
138728,
},
["FULL POWER"] = {
138729,
138734,
138738,
138749,
339315,
339317,
339318,
339319,
},
["Summon Shadowy Minions"] = {
138730,
},
["Ionization"] = {
138732,
138733,
1219039,
},
["Blades"] = {
138737,
},
["Choking Sands"] = {
138742,
},
["Ionization Conduction"] = {
138743,
},
["Summon Felhunters"] = {
138751,
138752,
237855,
},
["Summon Doom Lord"] = {
138754,
138755,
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
["Interrupting Jolt"] = {
138763,
139867,
139869,
339311,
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
["Summon Pit Lord"] = {
138787,
138789,
434400,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Forgemaster's Axe"] = {
138791,
},
["Generic Test Spell (DLA)"] = {
138800,
},
["Point of Light"] = {
138802,
},
["Anvil Click Dummy"] = {
138805,
},
["Brilliant Light Visual"] = {
138807,
},
["Summon Avenging Angel"] = {
138808,
138810,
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
298247,
310986,
401089,
1277013,
},
["Fel Flame Breath"] = {
138813,
138814,
186884,
1216512,
1216514,
},
["Teleport: Shado-Pan Garrison"] = {
138815,
},
["Skycall"] = {
138817,
},
["Pygmy Direhorn"] = {
138825,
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
["Lightning Smash"] = {
138831,
138832,
204991,
},
["Clinging Mist"] = {
138833,
},
["Thunder Surge"] = {
138834,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Feed Pool Spawn Spell"] = {
138854,
139284,
},
["Spotted!"] = {
138857,
138954,
139809,
168455,
201935,
213044,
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
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Devil's Blood Elixir"] = {
138866,
},
["Strike Anvil Cosmetic"] = {
138875,
},
["The Planar Edge, Reborn"] = {
138876,
},
["Lunar Crescent, Reborn"] = {
138877,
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
["Drakefist Hammer, Reborn"] = {
138882,
},
["Thunder, Reborn"] = {
138883,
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
["Fireguard, Reborn"] = {
138888,
},
["Lionheart Blade, Reborn"] = {
138889,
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
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Breath of Many Minds"] = {
138898,
},
["Silver Covenant's Wisdom"] = {
138899,
},
["Divine Bulwark"] = {
138901,
138902,
160638,
160644,
394101,
},
["Feed Jumps Down to Hatchling"] = {
138904,
},
["Jump to Target Above Hatchling, Drop"] = {
138907,
},
["Spawn of G'nathus"] = {
138913,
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
["Item - Proc Absorb"] = {
138924,
},
["Zandalari Warding"] = {
138925,
},
["Burning Essence"] = {
138927,
160211,
},
["Spec Test"] = {
138928,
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
["Juju Madness"] = {
138938,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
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
["Absorb Evil"] = {
138950,
},
["Float"] = {
138951,
297892,
429472,
429473,
1230623,
},
["Attacked Player"] = {
138952,
},
["Taunt Targetting"] = {
138953,
},
["AI Reaction Aura"] = {
138955,
},
["Dark Bite"] = {
138956,
331412,
357124,
388743,
394463,
440266,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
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
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Blessing of Zuldazar"] = {
138967,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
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
["Impending Gust"] = {
138976,
},
["Soul Barrier"] = {
138979,
187603,
263648,
333856,
333857,
333878,
333879,
336350,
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
138985,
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
["Focused Lightning Violent Detonation"] = {
138990,
},
["Forged in Thunder"] = {
138991,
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
["Darkest Darkness"] = {
139010,
245386,
},
["Crouch"] = {
139014,
},
["Blessing of Thunder"] = {
139015,
},
["Storm-Stave of Antonidas"] = {
139030,
},
["Violets and Blueberries"] = {
139031,
139033,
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
["Devour Enslavement"] = {
139060,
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
139074,
142401,
142403,
142447,
142448,
211383,
279947,
279948,
309852,
309854,
350447,
351228,
355540,
355545,
355546,
355587,
355588,
387103,
},
["Twisted Anima"] = {
139075,
},
["Twisted Vita"] = {
139078,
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
["Ruin Bolt"] = {
139087,
179101,
336630,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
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
["Cosmetic Teleport (E)"] = {
139102,
},
["Cosmetic Teleport (N)"] = {
139103,
},
["Cosmetic Teleport (W)"] = {
139104,
},
["Cosmetic Teleport (S)"] = {
139105,
},
["Mind Daggers"] = {
139107,
139108,
},
["Bloody Chomp"] = {
139113,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Re-Origination"] = {
139117,
139120,
139121,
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
139133,
391151,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Electrical Storm Pre-Target"] = {
139137,
},
["Annihilate Demons"] = {
139141,
},
["Demonic Grasp"] = {
139142,
183872,
},
["Orange Fog Beast Invisibility"] = {
139143,
},
["Thunderwing Captured Tracking Quest"] = {
139145,
},
["Unleash Blood"] = {
139146,
},
["Mutagenic Burst"] = {
139147,
139169,
},
["Ji-Kun Hatchling"] = {
139148,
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
["Direhorn Runt"] = {
139153,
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
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Frost Spike"] = {
139174,
139177,
139180,
139181,
283889,
283891,
283892,
372314,
372315,
},
["Anduin's Broken Leg"] = {
139175,
},
["Jard's Peculiar Energy Source"] = {
139176,
143743,
},
["Bell Shake"] = {
139179,
},
["Pass"] = {
139183,
289552,
},
["Crystalline Shield"] = {
139184,
300620,
},
["Lightning Pole"] = {
139185,
139187,
},
["Eternal Banishment"] = {
139186,
139388,
215976,
215977,
215987,
216007,
228196,
},
["The Power of the Storm"] = {
139188,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Air Jump"] = {
139191,
139194,
},
["Reception"] = {
139193,
289549,
},
["Restoration of the Infinite"] = {
139195,
},
["Advanced Refrigeration Unit"] = {
139197,
},
["5.2 Treasure Room Access"] = {
139199,
},
["Drain Fel Energy"] = {
139200,
},
["Blue Ray Tracking"] = {
139202,
},
["Infrared Tracking"] = {
139204,
},
["Visions of Grandeur"] = {
139205,
},
["Seal of the Loa"] = {
139212,
295973,
},
["Mark of the Loa"] = {
139213,
},
["Storm Weapon"] = {
139218,
139220,
139319,
139320,
},
["Blood Pool"] = {
139219,
146012,
151080,
153018,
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
["Judgment of the Loa"] = {
139223,
271689,
287882,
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
139228,
271668,
271670,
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
["Omen"] = {
139250,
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
["Reliquary Pick"] = {
139267,
},
["Prevent Fall Damage Area Trigger"] = {
139268,
},
["Skyforged Hammers"] = {
139269,
139270,
},
["Gatekeeper's Orb"] = {
139274,
140690,
},
["Kneeling Cosmetic"] = {
139276,
},
["Force Field"] = {
139277,
360403,
360404,
367354,
367356,
},
["Join Player Party"] = {
139282,
144416,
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
["Meteor Targetting"] = {
139301,
},
["Lightning Strike Targetting"] = {
139302,
},
["Tenwu Exit Triggered Credit"] = {
139303,
},
["Summon Silver Covenant Hippogryph"] = {
139308,
},
["Muck Spit"] = {
139309,
},
["Foul Venom"] = {
139310,
1262707,
},
["Frenzied Consumption"] = {
139311,
139313,
},
["Rot"] = {
139315,
159228,
163240,
163241,
203095,
203096,
203097,
203535,
203536,
1244332,
1244334,
1245051,
1245055,
1253222,
},
["Putrify"] = {
139316,
139317,
},
["Anima Sensitivity"] = {
139318,
},
["Storm Energy"] = {
139321,
139322,
139559,
395549,
395550,
},
["Squint"] = {
139327,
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
["Extermination Beam"] = {
139355,
139356,
},
["Thunder Smash Dummy"] = {
139357,
},
["Shadow Crash Targeting"] = {
139360,
199919,
288899,
288911,
312685,
},
["Tiny Red Carp"] = {
139361,
},
["Tiny Blue Carp"] = {
139362,
},
["Tiny Green Carp"] = {
139363,
},
["Spirit Lantern"] = {
139364,
},
["Tiny White Carp"] = {
139365,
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
139425,
139427,
139456,
},
["Malevolent Gladiator's Cloud Serpent"] = {
139407,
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
["Portal: Violet Rise"] = {
139429,
},
["Teleport: Brawl'gar Arena"] = {
139432,
},
["Wild Fire Balls"] = {
139433,
},
["Portal: Dawnseeker Promontory"] = {
139434,
},
["Wild Fire Balls Impact"] = {
139435,
},
["Portal Effect: Dawnseeker Promontory"] = {
139436,
},
["Teleport: Bizmo's Brewpub"] = {
139437,
},
["Dark Reprisal"] = {
139438,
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
["Thundering Cobalt Cloud Serpent"] = {
139442,
},
["Meteor Storm"] = {
139443,
139445,
139447,
139602,
139658,
179215,
179217,
215534,
215555,
238537,
238538,
248333,
248334,
248335,
248336,
255965,
255969,
255973,
284912,
432402,
432424,
432425,
432426,
433358,
447491,
1240262,
},
["Sha Boss Cosmetic Spawn"] = {
139444,
},
["Summon Wu Kao Ambusher"] = {
139446,
},
["Clutch of Ji-Kun"] = {
139448,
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
["Arcane Propellant"] = {
139459,
},
["Ride Dinosaur"] = {
139460,
},
["Spirit Light"] = {
139461,
140444,
},
["Soul Spark"] = {
139462,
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
139499,
139535,
140781,
167884,
167885,
176238,
176250,
177131,
177494,
254249,
254251,
254252,
254253,
},
["Thunder-Blessed Weapon"] = {
139487,
},
["Sleep Dust"] = {
139488,
173590,
173591,
312637,
},
["Unlocking Ancient Gate"] = {
139489,
},
["Frost Rune Trap"] = {
139490,
},
["Potion of Light Steps"] = {
139492,
},
["A Common Rock"] = {
139495,
},
["Wild Frost Directed Channel"] = {
139500,
},
["Wild Frost Ready Directed Channel"] = {
139501,
},
["Interrupt Shield"] = {
139503,
140021,
},
["Wild Poison Balls"] = {
139504,
},
["Skumblade Spear Fishing"] = {
139505,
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
["Gurrggggle"] = {
139525,
139526,
},
["Swishhhh"] = {
139527,
139528,
},
["Shpshhh"] = {
139529,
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
["Teleport to Za'Tual"] = {
139553,
139984,
},
["Teleport to the Seabolt"] = {
139554,
},
["Hekima's Brand"] = {
139555,
},
["Teleport to Court of Bones"] = {
139556,
139987,
},
["Teleport to the Crimson Treader"] = {
139557,
},
["Al'Chukla Lightning Ball"] = {
139562,
},
["Face Vehicle"] = {
139563,
},
["Fail Trigger Aura"] = {
139564,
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
["Armored Bloodwing"] = {
139595,
},
["Destroy Sunreaver Mana Collector"] = {
139603,
},
["Meteor Storm Player Targeting"] = {
139606,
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
["Enchant Weapon - Glorious Tyranny"] = {
139631,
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
1292452,
},
["Al'Chukla Lightning Hand"] = {
139644,
},
["Thermal Collapse"] = {
139645,
139911,
139970,
},
["Incantation of Vu"] = {
139657,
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
139683,
139923,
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
["Missile Shield"] = {
139718,
},
["Summon Vereesa"] = {
139722,
139725,
},
["Arcane Slam"] = {
139724,
139862,
139863,
139864,
139887,
139898,
167279,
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
["Destroy Kirin Tor Mana Focus"] = {
139736,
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
["Megaera's Rage"] = {
139758,
139765,
139816,
139817,
139818,
139819,
139820,
139821,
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
1239675,
},
["Toss Fishy Potion"] = {
139768,
},
["Opening Stormy Chest"] = {
139770,
},
["Cosmic Strike"] = {
139772,
139774,
139788,
139789,
139790,
139791,
364902,
},
["Banner of the Mantid Empire"] = {
139773,
139775,
139776,
},
["Stone Smash"] = {
139777,
213577,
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
139799,
250450,
250452,
298301,
},
["Cloud Tile"] = {
139800,
250459,
250460,
330751,
464063,
},
["Lightning Tile"] = {
139801,
250456,
250457,
298303,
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
139822,
139834,
139835,
139836,
169012,
222572,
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
141036,
},
["Frozen Fist"] = {
139837,
},
["Arctic Freeze"] = {
139841,
139842,
139843,
139844,
},
["Toss Money"] = {
139849,
},
["Teleport All to Depths"] = {
139852,
},
["Torrent of Ice"] = {
139857,
139866,
139870,
139889,
139890,
140213,
},
["Stormbringing"] = {
139871,
139874,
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
["Ancient Venom"] = {
139888,
140441,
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
["Sha Boss Cosmetic Missile"] = {
139907,
},
["Sha Boss Stalker Cosmetic"] = {
139908,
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
139921,
139971,
},
["[DND] Pierre 1"] = {
139918,
},
["Targeted: Matter Swap"] = {
139919,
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
["Zandalari Anklerender"] = {
139932,
},
["Zandalari Footslasher"] = {
139933,
},
["Zandalari Toenibbler"] = {
139934,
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
181614,
181615,
181616,
252909,
353040,
353491,
359932,
1286258,
1286263,
1286264,
},
["Throw Songbell Seeds"] = {
139975,
},
["Throw Snakeroot Seeds"] = {
139977,
},
["Throw Enigma Seeds"] = {
139978,
},
["Throw Magebulb Seeds"] = {
139981,
},
["Throw Windshear Cactus Seeds"] = {
139983,
},
["Dest Facing Targeting Primer"] = {
139985,
},
["Throw Raptorleaf Seeds"] = {
139986,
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
["Diffusion"] = {
139991,
139992,
139993,
139994,
209725,
209831,
209832,
209838,
209841,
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
["Charged Beam"] = {
140018,
},
["Charged Beam (Right Hand)"] = {
140020,
},
["Activate All Anvils"] = {
140027,
},
["Arcane Amplifier Visual"] = {
140028,
},
["Hydra Scale"] = {
140029,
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
["Malfunctioning Arcane Amplifier Visual"] = {
140039,
},
["Magnificence of Leather"] = {
140040,
},
["Magnificence of Scales"] = {
140041,
},
["Malfunctioning Arcane Amplifier"] = {
140042,
140045,
},
["Lightning Tree Strike"] = {
140043,
},
["Serpent's Heart"] = {
140050,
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
["Primal Diamond"] = {
140060,
},
["Electric Discharge Visual"] = {
140061,
},
["Celestial Restoration"] = {
140065,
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
140092,
140094,
158498,
167571,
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
["Teleport to Diremoor"] = {
140099,
140756,
},
["Thunder Forged Spear Cosmetic (Lightning Strikes)"] = {
140100,
},
["Lightning Strike (Cosmetic)"] = {
140101,
140507,
140527,
140540,
140678,
140681,
140857,
},
["See Anduin Upstairs"] = {
140104,
},
["Rage of the Zandalari"] = {
140108,
},
["Activate Random Anvil"] = {
140111,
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
["Defender Self Stun DND"] = {
140120,
},
["Expose Self"] = {
140131,
140133,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Zanza's Spark of Life"] = {
140142,
},
["Sunreaver Offensive Insignia"] = {
140143,
},
["Greater Sunreaver Offensive Insignia"] = {
140144,
},
["Kirin Tor Offensive Insignia"] = {
140145,
},
["Greater Kirin Tor Offensive Insignia"] = {
140147,
},
["Nether Wyrm Spawn"] = {
140151,
},
["Shado-Pan Assault Insignia"] = {
140152,
},
["Summon Zandalari Rider"] = {
140153,
},
["Sorrowpetal Poison"] = {
140154,
},
["Force Cast - Summon Zandalari Rider"] = {
140155,
},
["Unlocking Lei Shen's Burial Trove"] = {
140156,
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
140178,
203593,
211476,
211478,
246090,
246091,
246092,
},
["Gripping Storm"] = {
140180,
},
["Magnificent Hide Pack"] = {
140185,
},
["Bridge Event"] = {
140186,
},
["Summon Image of Wrathion"] = {
140195,
},
["Wrathion's Wings"] = {
140197,
140520,
},
["Curse of Stone"] = {
140207,
182131,
224563,
259817,
369365,
},
["Windburn"] = {
140208,
1246227,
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
["Grand Commendation of the Kirin Tor Offensive"] = {
140226,
},
["Sunreaver Onslaught Grand Commendation"] = {
140228,
},
["Shado-Pan Assault Grand Commendation"] = {
140235,
},
["Lightning Crack"] = {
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
["Eternal Spirit"] = {
140247,
},
["Golden Primal Direhorn"] = {
140249,
},
["Crimson Primal Direhorn"] = {
140250,
},
["Wave of Might"] = {
140254,
140256,
140257,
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
["Extract Blood"] = {
140278,
},
["Blood Diffusion"] = {
140279,
},
["Player Targeted Fire Balls"] = {
140280,
},
["Fountain of Skulls"] = {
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
["Mend Bones"] = {
140290,
},
["Strengthen Bones"] = {
140291,
},
["Kirin Tor Beacon"] = {
140292,
140294,
140295,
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
["Conductive Shield"] = {
140296,
},
["Sunreaver Beacon"] = {
140297,
140298,
140300,
},
["Zapped"] = {
140301,
372980,
442324,
444247,
1231544,
1238947,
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
156220,
156883,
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
["Hymn of Silence"] = {
140315,
},
["Electric Smash"] = {
140316,
},
["Spirit Gaze"] = {
140322,
140669,
140675,
},
["Arcanital's Spark"] = {
140324,
},
["Gaseous Eruption"] = {
140325,
140326,
140336,
},
["Waves of Light"] = {
140327,
140330,
},
["Wings of Vengeance"] = {
140331,
},
["Water Splash (Self) - Aura"] = {
140332,
},
["Thunder Forge Charging"] = {
140334,
140487,
},
["Brew Barrel"] = {
140335,
422465,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Holding the Heart"] = {
140338,
},
["Grasp of Dread"] = {
140340,
140341,
140342,
140344,
},
["Activate Closest Anvil"] = {
140343,
},
["Summon Taoshi's Bomb"] = {
140345,
},
["Moon Slash"] = {
140346,
},
["Force Projection"] = {
140347,
},
["Valorous Spin"] = {
140349,
},
["Deactivate All Anvils"] = {
140350,
140545,
},
["Unberserk"] = {
140352,
},
["Fire Spouts"] = {
140354,
140357,
140358,
140373,
},
["Shellwind"] = {
140356,
140372,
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
["Kirin Tor Offensive Banner"] = {
140365,
},
["Sunreaver Onslaught Banner"] = {
140370,
},
["Glacial Spike"] = {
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
["Blazing Thrust"] = {
140378,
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
146217,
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
["Mark of the Prophet"] = {
140400,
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
140424,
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
["Vile Spit"] = {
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
["Smoke Bombs"] = {
140467,
140625,
},
["Summon Channel Target"] = {
140473,
},
["Target Channel Target"] = {
140477,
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
["Stone's Bane"] = {
140486,
},
["Summon Portal to Thunder Isle"] = {
140491,
140492,
},
["Curse of Babbling Tongues"] = {
140496,
},
["Legacy of Blood"] = {
140497,
140498,
},
["Deactivate Force Field"] = {
140500,
},
["Malaise"] = {
140501,
140503,
},
["Volatile Pool"] = {
140506,
},
["Volatile Mutation"] = {
140508,
141094,
374365,
374372,
376199,
376212,
376278,
},
["Volatile Mutate Primordius"] = {
140509,
},
["Cease"] = {
140511,
140513,
140514,
140515,
140517,
140519,
},
["Cease Teleport"] = {
140512,
},
["Spirit Mask Death"] = {
140518,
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
["Enchanted Venom"] = {
140541,
223101,
1316541,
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
140598,
415345,
415356,
},
["Sonic Call"] = {
140600,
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
["Moira's Mending"] = {
140614,
448092,
448093,
448531,
},
["Shale Shards"] = {
140616,
},
["Disappear"] = {
140617,
141024,
149501,
149502,
209026,
},
["Crystal Barbs"] = {
140619,
},
["Fungi Spores"] = {
140620,
140621,
},
["Activate Bell"] = {
140627,
},
["Eternal Prison"] = {
140629,
},
["Brown Mantid Wings"] = {
140633,
},
["Conjure Elementals"] = {
140634,
140635,
140636,
},
["Arcanital's Barrier"] = {
140661,
140662,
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
["Tremor Stomp"] = {
140676,
},
["Throw Stalactite"] = {
140677,
},
["Choking Mists"] = {
140682,
186338,
186339,
186347,
241182,
241183,
241184,
},
["Corrosive Breath"] = {
140684,
140685,
140686,
162236,
162238,
174453,
283578,
283621,
283623,
385172,
1296957,
1301491,
1301493,
1303103,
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
["Titan's Fire"] = {
140746,
140747,
},
["Titan's Glare"] = {
140748,
140750,
},
["Titan's Wrath"] = {
140751,
140752,
223132,
223911,
390524,
},
["Titan's Gaze"] = {
140754,
140755,
},
["Ball Target"] = {
140770,
140771,
465285,
},
["Ping Quilen Statue Mount Bunny"] = {
140773,
},
["Helm of Command Protection"] = {
140782,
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
141001,
141002,
141007,
141012,
},
["Dreadful Poison Explosion"] = {
140832,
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
["Improved Boxed Boom Boom"] = {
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
["Grummlepack Explosion"] = {
140950,
298063,
},
["Luckydoom"] = {
140954,
},
["Good Luckydo"] = {
140955,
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
["Song of Floot"] = {
140982,
},
["Cantata of Flooting"] = {
140983,
},
["Aria of Bad Luckydo"] = {
140986,
},
["Throw Lucky Floot"] = {
140988,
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
141038,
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
["Leave Player Party"] = {
141057,
144417,
221181,
},
["Overcharged!"] = {
141059,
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
["Fuse Visual"] = {
141068,
141075,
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
["Activate Random Barrel"] = {
141099,
141847,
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
["Electric P.E.C.K."] = {
141129,
},
["Far Sight Totem"] = {
141130,
155101,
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
["Vase Artifact"] = {
141163,
},
["Book Artifact (Creature Visual)"] = {
141164,
},
["Book Artifact (Create Area Trigger)"] = {
141165,
},
["Book Artifact"] = {
141166,
},
["Scroll Artifact"] = {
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
433030,
442915,
1315471,
},
["Blind Cleave"] = {
141192,
442919,
},
["Crate of Artifacts"] = {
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
200947,
327384,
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
443900,
455177,
455182,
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
["Paper Covered"] = {
141249,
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
["Bombs Away Targetting"] = {
141263,
141443,
142859,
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
["Reverse Cast Give Credit 1"] = {
141272,
},
["Princess Hat"] = {
141273,
},
["Reverse Cast Give Credit 2"] = {
141275,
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
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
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
["Reverse Cast Give Credit 3"] = {
141297,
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
142151,
},
["Volatile Explosion"] = {
141326,
195712,
234707,
300095,
333225,
333253,
333255,
424913,
1290650,
},
["Volatile Concoction"] = {
141327,
183005,
184836,
184837,
208007,
350901,
441362,
441368,
441375,
441379,
443003,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
