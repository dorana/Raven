local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Dark Surge"] = {
65769,
254194,
254200,
254202,
254204,
270340,
270341,
361633,
1295603,
1295606,
},
["Summon Ashenvale Guardian 00"] = {
65770,
},
["Thunderhead Summit Quest Start"] = {
65771,
},
["Thunderhead Summit Quest Credit"] = {
65773,
},
["Swarm Scarab"] = {
65774,
},
["Acid-Drenched Mandibles"] = {
65775,
},
["Pink Gumball"] = {
65780,
},
["Pink Gumball Effect"] = {
65781,
},
["Create Pink Gumball"] = {
65782,
},
["Ogre Pinata"] = {
65783,
},
["On Route"] = {
65784,
},
["Generic Eject All Passengers"] = {
65785,
},
["Throw Sawblade"] = {
65786,
67212,
},
["Pile of Candy"] = {
65788,
1262890,
},
["Light Ball Passive"] = {
65794,
66312,
},
["Unleashed Light"] = {
65795,
68997,
68999,
177264,
264652,
264654,
334447,
},
["Dark Ball Passive"] = {
65796,
66314,
},
["Shredder Stun"] = {
65803,
},
["Plant Horde Banner"] = {
65804,
248105,
},
["Summon Ashenvale Archers 00"] = {
65805,
},
["Ashenvale Archer Bowshot"] = {
65806,
},
["Unleashed Dark"] = {
65808,
},
["Light Essence Effect 2"] = {
65811,
},
["Starfall Effect"] = {
65822,
},
["Summon Ashenvale Archers 01"] = {
65823,
},
["Summon Ashenvale Archers 02"] = {
65824,
},
["Airport Banner Neutral Click"] = {
65825,
},
["Docks Banner Neutral Click"] = {
65826,
},
["Dark Essence Effect 2"] = {
65827,
},
["Surge of Speed"] = {
65828,
},
["Summon Ashenvale Guardian 01"] = {
65829,
},
["Summon Ashenvale Archers 03"] = {
65830,
},
["Bomb Condition: Excellent"] = {
65831,
65898,
},
["Bomb Condition: 80%"] = {
65832,
},
["Bomb Condition: 60%"] = {
65833,
},
["Bomb Condition: 40%"] = {
65834,
},
["Bomb Condition: Critical"] = {
65835,
},
["Repurposed Shredder Exit Spell"] = {
65836,
},
["Vine Lash"] = {
65837,
231454,
362934,
},
["Master Dummy 80%"] = {
65838,
},
["Master Dummy 60%"] = {
65839,
},
["Master Dummy 40%"] = {
65840,
},
["Master Dummy 20%"] = {
65841,
},
["Disgusting Spores"] = {
65842,
},
["Summon Ashenvale Archers 04"] = {
65844,
},
["Summon Ashenvale Archers 05"] = {
65845,
},
["Summon Ashenvale Guardian 02"] = {
65846,
},
["Summon Ashenvale Guardian 03"] = {
65847,
},
["Summon Ashenvale Guardian 04"] = {
65848,
},
["Plant Fungal Culture"] = {
65849,
},
["Summon Ashenvale Archers 06"] = {
65850,
},
["Summon Ashenvale Archers 07"] = {
65851,
},
["Summon Ashenvale Guardian 05"] = {
65852,
},
["Summon Ashenvale Guardian 06"] = {
65853,
},
["Insect Swarm"] = {
65855,
83017,
114506,
114515,
118073,
125010,
165154,
182907,
210507,
215169,
247076,
353652,
415462,
},
["Shield of Lights"] = {
65858,
},
["Permafrost"] = {
65872,
65882,
66185,
66193,
68786,
70326,
86081,
86082,
207200,
341932,
341933,
372736,
372739,
421173,
461089,
},
["Knockback Self"] = {
65873,
105528,
117525,
287141,
348481,
},
["Shield of Darkness"] = {
65874,
117697,
219646,
1302825,
},
["Twin's Pact"] = {
65875,
65876,
},
["Power of the Twins"] = {
65879,
65916,
},
["Frost Trap"] = {
65880,
72215,
72216,
80018,
128951,
165769,
245459,
},
["Heal Bomb"] = {
65886,
69361,
69554,
88394,
88395,
},
["Repair Bomb"] = {
65887,
},
["Summon Ashenvale Archers 08"] = {
65888,
},
["Summon Ashenvale Archers 09"] = {
65889,
},
["Summon Ashenvale Archers 10"] = {
65890,
},
["Summon Ashenvale Archers 11"] = {
65891,
},
["Summon Ashenvale Archers 12"] = {
65892,
},
["Summon Ashenvale Archers 13"] = {
65893,
},
["Summon Ashenvale Guardian 07"] = {
65894,
},
["Summon Ashenvale Guardian 08"] = {
65895,
},
["Summon Ashenvale Guardian 09"] = {
65896,
},
["Summon Ashenvale Guardian 10"] = {
65897,
},
["Master Dummy Healed"] = {
65899,
},
["Summon Ashenvale Guardian 11"] = {
65900,
},
["Summon Ashenvale Guardian 12"] = {
65901,
},
["Summon Ashenvale Guardian 13"] = {
65902,
},
["Summon Ashenvale Guardian 14"] = {
65903,
},
["Summon Ashenvale Archers 14"] = {
65904,
},
["Summon Ashenvale Archers 15"] = {
65905,
},
["Summon Ashenvale Archers 16"] = {
65906,
},
["Summon Ashenvale Guardian 15"] = {
65907,
},
["Summon Ashenvale Guardian 16"] = {
65908,
},
["Summon Ashenvale Guardian 17"] = {
65909,
},
["Summon Ashenvale Guardian 18"] = {
65910,
},
["Enable Vehicle Abilities"] = {
65911,
},
["Moonlight"] = {
65912,
66164,
102479,
260478,
299283,
425004,
425006,
},
["Disable Shredder"] = {
65914,
281974,
},
["Remove Player Aura"] = {
65915,
},
["Magic Rooster"] = {
65917,
66122,
66123,
66124,
},
["Pursuing Spikes"] = {
65920,
65921,
65922,
65923,
66169,
66170,
66181,
67470,
},
["Unrelenting Assault"] = {
65925,
278662,
278670,
},
["Charge Stun"] = {
65929,
},
["Face Nearest Player 2"] = {
65933,
},
["Creature - Emote - Belch"] = {
65937,
},
["Zoom 15"] = {
65942,
},
["Shadowbolt"] = {
65943,
125212,
133655,
150243,
151389,
237890,
368823,
368824,
468597,
470213,
472722,
1270464,
1277182,
},
["Zoom 30"] = {
65944,
},
["Zoom 5"] = {
65945,
},
["Val'kyr Quickness"] = {
65949,
},
["Touch of Light"] = {
65950,
385349,
385352,
385354,
},
["Summon Gilnean Bloodhound"] = {
65953,
},
["Experience"] = {
65964,
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
372463,
372464,
372466,
372924,
373417,
373418,
373419,
373420,
386816,
1270182,
},
["Cower + Fear"] = {
65965,
},
["Bamm Megabomb: Shooting - Cosmetic"] = {
65977,
},
["Flametongue Weapon"] = {
65979,
78150,
78273,
160098,
160099,
318038,
319778,
334294,
420257,
420281,
1265363,
},
["Submerge Anub'arak"] = {
65981,
},
["Tidal Pull"] = {
65984,
286991,
},
["Permanent Feign Death (Root Silence Pacify)"] = {
65985,
},
["Maelstrom Weapon"] = {
65986,
65988,
78152,
78153,
159513,
187880,
187881,
187890,
295547,
295548,
344179,
412692,
420263,
420266,
467442,
1219440,
},
["Samophlange Destruction"] = {
65996,
},
["VOLUNTARY Exit Spell"] = {
65999,
},
["People-Ported"] = {
66002,
},
["Hand of Protection"] = {
66009,
87772,
150630,
151703,
},
["Freezing Slash"] = {
66012,
},
["Penetrating Cold"] = {
66013,
},
["Absorb Corruption"] = {
66015,
},
["Explode Shredder Mine"] = {
66016,
},
["Exploding Death"] = {
66022,
},
["Net Shredder"] = {
66024,
},
["Exploding Death Aura"] = {
66025,
},
["Burn Net"] = {
66026,
},
["Forcecast Vengeance of Elune"] = {
66027,
},
["Grunty"] = {
66030,
67370,
},
["Knockback Self 5"] = {
66033,
301642,
399938,
},
["Unlocking Ban'ethil Barrow den Door"] = {
66039,
},
["Forcecast Summon Gilnean Bloodhound"] = {
66040,
},
["Light Vortex"] = {
66046,
66048,
},
["Cosmetic - Fire Breath"] = {
66049,
},
["Fresh Dwarven Hops"] = {
66050,
},
["Fresh Goblin Hops"] = {
66051,
},
["Fresh Brewfest Hops"] = {
66052,
},
["Dark Vortex"] = {
66058,
66059,
341363,
341461,
341523,
341524,
},
["Creature Special 2 Dummy Cooldown"] = {
66061,
},
["Twin Spike"] = {
66069,
66075,
},
["Nature's Grasp"] = {
66071,
170856,
247563,
},
["Val'kyr Twins Hittin' Ya"] = {
66072,
66073,
},
["Portal Effect: Hellfire Peninsula - Fail - Too Low Level"] = {
66074,
},
["Bullet Summon Trigger"] = {
66077,
},
["Light Bullet Summon Effect"] = {
66078,
},
["Huntress Guardian Aura"] = {
66080,
},
["Huntress Guardian Effect"] = {
66082,
},
["Lightning Arrows"] = {
66083,
66084,
66085,
66095,
},
["Silver Covenant Hippogryph"] = {
66087,
},
["Sunreaver Dragonhawk"] = {
66088,
},
["Quel'dorei Steed"] = {
66090,
},
["Sunreaver Hawkstrider"] = {
66091,
},
["Shimmering Wyrmling"] = {
66096,
66101,
66102,
},
["Rocket Scouting: Summon Short Range Goblin Probe"] = {
66106,
},
["Dark Bullet Summon Effect"] = {
66107,
},
["Riding Short Range Goblin Probe"] = {
66108,
},
["Rocket Scouting: Rocket Blast"] = {
66110,
},
["Hand of Freedom"] = {
66115,
},
["Hold Key"] = {
66119,
},
["Create Warsong Mark of Honor (Tie)"] = {
66126,
},
["Up, Up & Away!: Kill Credit + Explosion"] = {
66127,
},
["Spider Frenzy"] = {
66128,
66129,
},
["Forcecast Summon Sentinel Huntress"] = {
66130,
},
["Twin Empathy"] = {
66132,
66133,
},
["Goblin Escape Pods: Summons Controller"] = {
66136,
},
["Goblin Escape Pods: Summon Live Goblin Survivor"] = {
66137,
},
["Goblin Escape Pods: Summon Dead Goblin Survivor"] = {
66138,
},
["Creature - Ogre - Wear Pirate Hat (DGK)"] = {
66139,
},
["Light Bullet Summon Trigger"] = {
66140,
},
["Dark Bullet Summon Trigger"] = {
66141,
},
["Bomb-Throwing Monkey: Cosmetic Throw Bomb"] = {
66142,
},
["Do it Yourself: Cat's Mark - Sudsy"] = {
66146,
},
["Bullet Controller Periodic"] = {
66149,
},
["Bullet Controller Summon Periodicc Effect Light"] = {
66150,
},
["Bullet Controller Summon Effect Dark"] = {
66151,
},
["Bullet Controller Summon Periodic Trigger Light"] = {
66152,
},
["Bullet Controller Summon Periodic Trigger Dark"] = {
66153,
},
["Create Ship Schematics"] = {
66155,
},
["Honorable Defender"] = {
66157,
68652,
},
["Vengeance of Elune Water Visual"] = {
66163,
},
["Plant Limpet Mine"] = {
66165,
},
["Cancel Vengeance of Elune"] = {
66166,
},
["Macabre Marionette"] = {
66175,
},
["Break Manacles"] = {
66176,
},
["Constant Rune"] = {
66187,
},
["Death Strike Off-Hand"] = {
66188,
283547,
},
["Pre Strike"] = {
66189,
},
["Activation Trigger"] = {
66194,
},
["Frost Strike Off-Hand"] = {
66196,
283530,
},
["Legion Flame"] = {
66197,
66199,
66200,
66201,
66877,
184289,
184290,
457430,
457431,
},
["Obliterate Off-Hand"] = {
66198,
283522,
1264083,
},
["Blow Pirate Signal Horn"] = {
66204,
},
["Immunity Trigger"] = {
66205,
},
["Level"] = {
66208,
},
["Touch of Jaraxxus"] = {
66209,
},
["Curse of the Nether"] = {
66210,
66211,
},
["Frostwolf Insignia"] = {
66213,
66214,
},
["Summon Tree Fire"] = {
66219,
66225,
},
["Jinx Timer"] = {
66220,
},
["Jinx Reset"] = {
66221,
},
["Fizzle"] = {
66222,
319125,
319717,
352780,
390302,
411568,
411569,
},
["Mutiny Complete"] = {
66226,
},
["See Fire Pillar Portal"] = {
66234,
},
["Incinerate Flesh"] = {
66237,
66243,
},
["Teleport: Argent Tournament"] = {
66238,
},
["Argent Crusader's Banner"] = {
66241,
},
["Burning Inferno"] = {
66242,
},
["Boulder Fragments"] = {
66247,
},
["Boulder Bash"] = {
66249,
145519,
},
["Pass The Turkey"] = {
66250,
},
["Infernal Eruption"] = {
66252,
66253,
66255,
66258,
100749,
207881,
207883,
207887,
211457,
248253,
410020,
411647,
},
["Summon Fire Cyclone"] = {
66254,
},
["Eye Channel"] = {
66256,
},
["Bowshot"] = {
66257,
},
["Pass The Stuffing"] = {
66259,
},
["Pass The Pie"] = {
66260,
},
["Pass The Cranberries"] = {
66261,
},
["Pass The Sweet Potatoes"] = {
66262,
},
["Nether Portal"] = {
66263,
66264,
66269,
104625,
104648,
150795,
150796,
150797,
155062,
186951,
224363,
233246,
233247,
267217,
267218,
303980,
303981,
303982,
303986,
303987,
418544,
1245168,
1251809,
1251814,
1256205,
},
["Seaforium Bombs"] = {
66265,
},
["Auto Speed Boost"] = {
66267,
},
["Place Seaforium Bomb"] = {
66268,
},
["Pwacing Waptor Twap"] = {
66280,
},
["Spinning Pain Spike"] = {
66281,
66283,
66285,
66316,
68727,
},
["Waptor Twap Scweech"] = {
66282,
},
["Fill the Waptor Twap"] = {
66286,
},
["Mistress of Pain Ride Vehicle"] = {
66287,
},
["Stuffed with Turkey"] = {
66291,
},
["Stuffed with Sweet Potatoes"] = {
66292,
},
["Stuffed with Stuffing"] = {
66293,
},
["Stuffed with Pie"] = {
66294,
},
["Stuffed with Cranberries"] = {
66295,
},
["Shadow Veil"] = {
66296,
66305,
307202,
362264,
362265,
362266,
1250738,
1250833,
},
["Honk Horn"] = {
66298,
},
["Radio"] = {
66299,
},
["Punch It"] = {
66300,
},
["Rolling with my Homies: Hot Rod - Knockback"] = {
66301,
},
["Pilgrim Costume"] = {
66303,
},
["Pilgrim's Hat"] = {
66304,
},
["Goblin All-In-1-Der Belt Shocker"] = {
66306,
},
["Recently Awakened"] = {
66311,
},
["[DND] Spawn Grow"] = {
66321,
102754,
},
["Fourth and Goal: Summon Deathwing"] = {
66322,
},
["Nerubian Burrow"] = {
66324,
},
["Lord Jaraxxus Hittin' Ya Effect"] = {
66326,
},
["Lord Jaraxxus Hittin' Ya"] = {
66327,
},
["Send Local Event 21959 to Stonetalon Spider"] = {
66329,
},
["Staggering Stomp"] = {
66330,
},
["Nerubian Burrower"] = {
66332,
66333,
},
["Mistress' Kiss"] = {
66334,
66335,
66336,
66359,
66425,
},
["Regal Eye of Zul"] = {
66338,
},
["Summon Scarab"] = {
66339,
66340,
310660,
},
["Jump to Hand"] = {
66342,
},
["Spectator - Force Chant"] = {
66345,
66348,
66349,
66350,
66352,
66353,
66354,
66355,
66356,
66357,
},
["Silvermoon Pennant"] = {
66360,
},
["Argent Crusade Pennant"] = {
66361,
},
["Exodar Pennant"] = {
66362,
},
["Ironforge Pennant"] = {
66363,
},
["Ebon Blade Pennant"] = {
66364,
},
["Undercity Pennant"] = {
66365,
},
["Gnomeregan Pennant"] = {
66366,
},
["Stormwind Pennant"] = {
66367,
},
["Darnassus Pennant"] = {
66368,
},
["Orgrimmar Pennant"] = {
66369,
},
["Thunder Bluff Pennant"] = {
66370,
},
["Sen'jin Pennant"] = {
66371,
},
["[DND] Pass The Cranberries Achievement"] = {
66372,
},
["[DND] Pass The Turkey Achievement"] = {
66373,
},
["[DND] Pass The Pie Achievement"] = {
66374,
},
["[DND] Pass The Stuffing Achievement"] = {
66375,
},
["[DND] Pass The Sweet Potatoes Achievement"] = {
66376,
},
["Shivan Slash"] = {
66378,
},
["[DND] Argent Raid - Spectator - Force Response - Salute"] = {
66382,
66383,
},
["[DND] Argent Raid - Spectator - Force Response - Cheer"] = {
66384,
66385,
},
["[DND] Argent Raid - Spectator - Force Response - Rude"] = {
66386,
66387,
},
["Read Last Rites"] = {
66390,
},
["Spectator - FX - Trigger - Fireworks - Orc"] = {
66391,
},
["Hot Rod"] = {
66392,
},
["Rolling with my Homies: Summon Hot Rod"] = {
66393,
},
["Argent Raid - Fireworks - Red"] = {
66400,
},
["Spectator - FX - Trigger - Fireworks - Human"] = {
66401,
},
["Argent Raid - Fireworks - Blue"] = {
66402,
},
["Rolling with my Homies: Invisibility 01 - \"Ace\""] = {
66403,
},
["Rolling with my Homies: Invisibility 02 - \"Gobber\""] = {
66404,
},
["Rolling with my Homies: Invisibility 03 - \"Izzy\""] = {
66405,
},
["Snobolled!"] = {
66406,
},
["Batter"] = {
66408,
},
["Argent Raid - Spectator - Master - FX - Fireworks"] = {
66409,
},
["Argent Raid - Spectator - Master - FX - Cheer"] = {
66410,
},
["Summon Tualiq Proxy"] = {
66411,
},
["Summon Tualiq Spirit"] = {
66412,
},
["Summon Tournament Argent Grypon"] = {
66413,
},
["Attack Me Periodic Aura"] = {
66416,
96781,
115599,
154970,
156403,
},
["Argent Raid - Spectator - Master - FX - Salute"] = {
66417,
},
["Argent Raid - Spectator - Master - FX - Rude"] = {
66420,
},
["Attack Me Cue"] = {
66421,
96780,
115598,
154969,
156402,
},
["Argent Raid - Spectator - Master - FX - Chant"] = {
66423,
66457,
66677,
},
["Just Got Mounted"] = {
66424,
96809,
115633,
},
["Attacker Just Left"] = {
66426,
96779,
115634,
},
["Steady Eye of Zul"] = {
66428,
},
["Nimble Eye of Zul"] = {
66429,
},
["Jagged Eye of Zul"] = {
66431,
},
["Timeless Dreadstone"] = {
66432,
},
["Forceful Eye of Zul"] = {
66434,
},
["Misty Eye of Zul"] = {
66435,
},
["Lightning Eye of Zul"] = {
66439,
},
["Radiant Eye of Zul"] = {
66441,
},
["Energized Eye of Zul"] = {
66442,
},
["Shattered Eye of Zul"] = {
66443,
},
["Turbid Eye of Zul"] = {
66445,
},
["Brilliant Cardinal Ruby"] = {
66446,
},
["Bold Cardinal Ruby"] = {
66447,
},
["Delicate Cardinal Ruby"] = {
66448,
},
["Precise Cardinal Ruby"] = {
66450,
},
["Subtle King's Amber"] = {
66452,
},
["Flashing Cardinal Ruby"] = {
66453,
},
["Argent Raid - Spectator - Master - FX - Confetti"] = {
66460,
},
["Argent Raid - Spectator - Master - FX - Random All"] = {
66461,
},
["Throw Net"] = {
66474,
133308,
274502,
298559,
343565,
373484,
374860,
385850,
385851,
390883,
390888,
399228,
401380,
},
["Player On Tournament Flying Mount"] = {
66475,
},
["Bountiful Feast"] = {
66476,
66486,
},
["Feast"] = {
66477,
115642,
115643,
159953,
159954,
160744,
175216,
201599,
201600,
207073,
236497,
236574,
236575,
259451,
259459,
289535,
290464,
297058,
298777,
300661,
300663,
308457,
308460,
313309,
313312,
377897,
437093,
450523,
451937,
455403,
455404,
1217241,
1217247,
1217252,
1262511,
1269223,
},
["Summon Stormforged Marauder"] = {
66491,
},
["Stormforged Mole Machine"] = {
66492,
},
["Fel Streak"] = {
66493,
66494,
66519,
84390,
84391,
84392,
181188,
181190,
181193,
186554,
190080,
190081,
190083,
190086,
},
["Fel Inferno"] = {
66495,
66496,
189813,
189814,
189815,
213860,
213861,
213862,
371761,
371762,
1223720,
1223725,
1225567,
1228238,
1228242,
1228243,
1228278,
1233007,
1233008,
1233009,
1233010,
1239260,
1239269,
1245384,
},
["Solid Majestic Zircon"] = {
66497,
},
["Sparkling Majestic Zircon"] = {
66498,
},
["Stormy Majestic Zircon"] = {
66499,
},
["Rigid Majestic Zircon"] = {
66501,
},
["Smooth King's Amber"] = {
66502,
},
["Mystic King's Amber"] = {
66505,
},
["Quick King's Amber"] = {
66506,
},
["Kraken Spawn Count"] = {
66507,
},
["Reset Cleanup"] = {
66508,
},
["Summon Deep Jormungar"] = {
66510,
},
["Pound Drum"] = {
66512,
},
["Fel Inferno Trigger"] = {
66517,
},
["Airship Cannon"] = {
66518,
66529,
66655,
},
["Jade Tiger"] = {
66520,
},
["See Alliance Snow Mounds"] = {
66522,
},
["See Horde Snow Mounds"] = {
66523,
},
["Open Black Cage"] = {
66531,
},
["Fel Shock"] = {
66533,
187459,
220187,
222265,
238645,
242730,
},
["Incendiary Rocket"] = {
66541,
66542,
246445,
246446,
273727,
273728,
},
["Summon Memory"] = {
66543,
66545,
66691,
66692,
66694,
66695,
66696,
66697,
66698,
66699,
66700,
66701,
66702,
66703,
66704,
66705,
66706,
66707,
66708,
66709,
66710,
66711,
66712,
66713,
66714,
66715,
},
["Yellow Aura"] = {
66544,
344829,
},
["Confess"] = {
66547,
66680,
233652,
233679,
234364,
},
["Waking Nightmare"] = {
66552,
96757,
183404,
200243,
210068,
221057,
313274,
1253461,
1253462,
1253488,
1253491,
1254168,
},
["Sovereign Dreadstone"] = {
66554,
},
["Purified Dreadstone"] = {
66556,
},
["Shifting Dreadstone"] = {
66557,
},
["Defender's Dreadstone"] = {
66560,
},
["Guardian's Dreadstone"] = {
66561,
},
["Mysterious Dreadstone"] = {
66562,
},
["Inscribed Ametrine"] = {
66567,
},
["Deadly Ametrine"] = {
66568,
},
["Potent Ametrine"] = {
66569,
},
["Veiled Dreadstone"] = {
66570,
},
["Willful Ametrine"] = {
66571,
},
["Etched Dreadstone"] = {
66572,
},
["Glinting Dreadstone"] = {
66573,
},
["Reckless Ametrine"] = {
66574,
},
["Accurate Dreadstone"] = {
66576,
},
["Champion's Ametrine"] = {
66579,
},
["Stalwart Ametrine"] = {
66581,
},
["Resplendent Ametrine"] = {
66582,
},
["Fierce Ametrine"] = {
66583,
},
["Deft Ametrine"] = {
66584,
},
["Lucent Ametrine"] = {
66585,
},
["Resolute Ametrine"] = {
66586,
},
["Flaming Spear"] = {
66588,
75314,
99695,
116942,
225912,
277939,
},
["Create Item - Synthebrew Goggles"] = {
66592,
},
["Rolling with my Homies: Summon Ace"] = {
66597,
},
["Kraken Death Tooth Explosion"] = {
66598,
},
["Rolling with my Homies: Summon Gobber"] = {
66599,
},
["Rolling with my Homies: Summon Izzy"] = {
66600,
},
["Blue Aura"] = {
66601,
103053,
1216797,
},
["Red Aura"] = {
66602,
1216796,
},
["Gossip NPC Appearance - All, Argent Raid Spectator, Crusader"] = {
66603,
},
["Bilgewater Buccaneer"] = {
66606,
70016,
70065,
},
["Argent Raid - Spectator - NPC Pennant"] = {
66608,
},
["Rolling with my Homies: Hot Rod - Exit Spell"] = {
66611,
},
["Shadows of the Past"] = {
66619,
},
["Old Wounds"] = {
66620,
},
["Summon the Mistcaller"] = {
66621,
},
["Cloud Aura"] = {
66625,
},
["Alliance Gunship Portal Click"] = {
66629,
},
["Alliance Gunship Portal"] = {
66630,
66634,
},
["Rising Anger"] = {
66636,
136323,
136324,
},
["Horde Gunship Portal"] = {
66637,
66640,
},
["Horde Gunship Portal Click"] = {
66638,
},
["Knock on Door"] = {
66639,
},
["Kvaldir War Horn"] = {
66642,
},
["Rolling with my Homies: Resummon Ace"] = {
66644,
},
["Rolling with my Homies: Resummon Gobber"] = {
66645,
},
["Rolling with my Homies: Resummon Izzy"] = {
66646,
},
["Argent Dungeon - Summon Champion - 01"] = {
66654,
},
["Transmute: Ametrine"] = {
66658,
66891,
},
["Transmute: Cardinal Ruby"] = {
66659,
66887,
},
["Transmute: King's Amber"] = {
66660,
66892,
},
["Display Captured Banner"] = {
66661,
},
["Transmute: Dreadstone"] = {
66662,
66890,
},
["Transmute: Majestic Zircon"] = {
66663,
66888,
},
["Transmute: Eye of Zul"] = {
66664,
66784,
},
["Burning Breath"] = {
66665,
66670,
166040,
166041,
233163,
294914,
294915,
316781,
382566,
392091,
392390,
},
["Huge Seaforium Bomb"] = {
66669,
},
["Argent Dungeon - Summon Champion - 02"] = {
66671,
},
["Huge Seaforium Blast"] = {
66672,
},
["Argent Dungeon - Summon Champion - 03"] = {
66673,
},
["Place Huge Seaforium Bomb"] = {
66674,
},
["Memory Spawn Effect"] = {
66675,
},
["Flaming Cinder"] = {
66681,
66682,
66684,
66690,
},
["Massive Crash"] = {
66683,
88253,
88287,
182359,
235581,
271832,
},
["Quarry Banner Neutral Click"] = {
66686,
},
["Oil Rig Banner Neutral Click"] = {
66687,
},
["Arctic Breath"] = {
66688,
66689,
72847,
72848,
},
["Argent Raid - HERALD - Announce Player"] = {
66716,
},
["Kraken Spear Quest Credit"] = {
66717,
},
["Argent Raid - HERALD - Pulse"] = {
66718,
},
["Blessing of Peace"] = {
66719,
},
["Burning Fury"] = {
66721,
66895,
147703,
195813,
390404,
417561,
417633,
},
["Trading Up: Summon Spiny Raptor Egg - Master"] = {
66723,
},
["Sassy's Driving"] = {
66724,
},
["Meteor Fists"] = {
66725,
66765,
66808,
66809,
},
["Trading Up: Summon Spiny Raptor Egg"] = {
66726,
},
["Cluster Cluck: Wild Clucker Loot FX"] = {
66727,
},
["Circle the Wagons, Er... Boats: Fire Cannon - Effect"] = {
66728,
},
["Frostburn"] = {
66731,
431103,
},
["Jump Back"] = {
66733,
},
["Summon Angry Kvaldir"] = {
66737,
},
["Summon North Sea Mako"] = {
66738,
},
["Summon North Sea Thresher"] = {
66739,
},
["Summon North Sea Blue Shark"] = {
66740,
},
["Chum the Water"] = {
66741,
456116,
},
["Take Chum"] = {
66742,
},
["Frost Burst"] = {
66743,
69168,
69169,
161816,
224692,
381588,
1313450,
},
["Make Player Destroy Totems"] = {
66744,
},
["Summon Frost Burst Bunny"] = {
66746,
},
["Totem of the Earthen Ring"] = {
66747,
},
["Frostburn Aura"] = {
66748,
},
["Chilled Ground"] = {
66757,
},
["Staggered Daze"] = {
66758,
},
["Frothing Rage"] = {
66759,
86872,
182666,
228174,
278143,
},
["Black Knight Shield"] = {
66763,
},
["Eye of Frost Beam Dummy 01"] = {
66764,
},
["Unleashed Magic"] = {
66769,
93556,
204204,
},
["Ferocious Butt"] = {
66770,
},
["Earthquake Camera Shake"] = {
66772,
73238,
211965,
245935,
246247,
248719,
},
["Make Player Summon Shredder"] = {
66775,
},
["Reprogramming"] = {
66778,
},
["The New You: Create Macaroons"] = {
66779,
},
["The New You: Create Shiny Bling"] = {
66780,
},
["The New You: Create Hip New Outfit"] = {
66781,
},
["The New You: Create Cool Shades"] = {
66782,
},
["Black Knight's Grave Credit"] = {
66785,
},
["Pilot a Shredder"] = {
66787,
},
["Fire Spit"] = {
66796,
70356,
90076,
90077,
413692,
413693,
1216848,
1249236,
1249237,
1249238,
1256811,
1264136,
1266739,
1266745,
1294633,
},
["Death's Push"] = {
66797,
},
["Death's Respite"] = {
66798,
67731,
67745,
},
["[DND] Argent Dungeon - Attack Herald - 03 - Feign Death"] = {
66804,
},
["Argent Raid - Spectator - Master - FX - Bunny - Random Target, Spell"] = {
66810,
},
["Buzzsaw"] = {
66811,
83825,
130778,
},
["Argent Raid - Spectator - Master - FX - Bunny Aura - Random Target, Spell"] = {
66812,
},
["Acidic Spew"] = {
66818,
66819,
166381,
166382,
},
["Molten Spew"] = {
66820,
66821,
98032,
98043,
387960,
},
["Summon Sniper"] = {
66822,
},
["Paralytic Toxin"] = {
66823,
},
["Paralytic Bite"] = {
66824,
162986,
},
["Arcane Portal"] = {
66827,
215317,
215654,
215684,
215696,
215700,
215888,
215889,
215890,
215893,
215895,
305030,
387427,
387452,
387463,
387465,
387487,
387501,
400934,
},
["Uber Spell Controller"] = {
66829,
},
["Summon Ravenous Worgen"] = {
66836,
},
["Call of the Elements"] = {
66842,
89631,
147815,
172830,
267060,
383011,
},
["Call of the Ancestors"] = {
66843,
443450,
445624,
447206,
447244,
449468,
450511,
451031,
451137,
467646,
1238269,
},
["Call of the Spirits"] = {
66844,
},
["Ochre Skeletal Warhorse"] = {
66846,
},
["Striped Dawnsaber"] = {
66847,
},
["Summon Ravenous Worgen (Alternate Side)"] = {
66849,
},
["Enable Blades Cue"] = {
66852,
},
["Gilneas Prison - Periodic Dummy"] = {
66853,
},
["Close Escort: Summon Stone Trogg Rockmagus"] = {
66854,
},
["See Alliance Snow Mounds 2"] = {
66855,
},
["Channel Summon Kraken"] = {
66857,
},
["Fourth and Goal: Deathwing's Attack"] = {
66858,
},
["Quest Start Cue"] = {
66859,
66898,
66939,
},
["Energy Jump"] = {
66860,
},
["Forcecast Energy Jump"] = {
66861,
},
["Radiance"] = {
66862,
66935,
126640,
129981,
129982,
443534,
454785,
455393,
1282458,
1296323,
1296324,
1296325,
1296326,
1296327,
1296328,
1296331,
1296332,
1296333,
1296334,
1296361,
1296362,
1296363,
1296398,
1333182,
},
["Fling Blade"] = {
66868,
},
["Burning Bile"] = {
66869,
66870,
1294163,
1294177,
1294178,
1294182,
1294185,
1294187,
1294191,
1294192,
1295950,
},
["Burning Bite"] = {
66879,
239523,
270280,
289484,
329424,
1290218,
},
["Slime Pool"] = {
66881,
66882,
66883,
223571,
223574,
223601,
226205,
404837,
404838,
404839,
406561,
406657,
406670,
406685,
406692,
406723,
411457,
413660,
432913,
},
["Quest Phase - Defend the Gates"] = {
66886,
},
["Grenade Launcher"] = {
66893,
280359,
280361,
280362,
},
["Gilneas Prison Periodic"] = {
66894,
},
["Grenade Damage"] = {
66896,
},
["Enable Grenades Cue"] = {
66897,
},
["Gunship Portal Click"] = {
66899,
131469,
131603,
346250,
},
["Paralytic Spray"] = {
66901,
},
["Burning Spray"] = {
66902,
},
["Argent Charger"] = {
66906,
},
["Argent Warhorse"] = {
66907,
67466,
},
["Awesome Party Ensemble"] = {
66908,
},
["Bubbly"] = {
66909,
75042,
168831,
301975,
415131,
424674,
},
["Bucket"] = {
66910,
75044,
93236,
},
["Dance"] = {
66911,
75046,
146573,
195831,
241843,
433086,
1266758,
},
["Fireworks"] = {
66912,
75048,
100817,
124556,
127933,
146574,
146577,
146578,
234725,
249874,
268127,
347905,
347906,
347907,
347908,
347909,
469313,
470907,
1252111,
1279934,
1284966,
1305730,
},
["Hors D'oeuvres"] = {
66913,
75050,
},
["Gilneas - Quest - Gilneas Prison Periodic Forcecast"] = {
66914,
},
["Skin of His Teeth Complete"] = {
66915,
},
["Happy Partygoer"] = {
66916,
},
["Life Of The Party: Fireworks - Blue"] = {
66917,
},
["Life of the Party: Fireworks - Green"] = {
66918,
},
["Life of the Party: Fireworks - Red"] = {
66919,
},
["Venomhide Hatchling On Spawn"] = {
66924,
},
["Summon Ravenous Worgen (Alternate Side 2)"] = {
66925,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Life Of The Party: Outfit - Female"] = {
66927,
},
["Life of the Party: Outfit - Male"] = {
66928,
},
["Life of the Party: Paparazzi"] = {
66929,
},
["Life of the Party: Summon Disco Ball"] = {
66930,
},
["Life of the Party: Summon Bucket"] = {
66931,
},
["Remove Aura"] = {
66932,
151821,
154357,
156202,
},
["Enable Heal Cue"] = {
66938,
},
["Check Questgiver State"] = {
66942,
96109,
},
["Check Questgiver Periodic"] = {
66943,
96021,
},
["Acidic Strike"] = {
66954,
},
["Alliance Keep Banner Neutral Click"] = {
66955,
},
["Horde Keep Banner Neutral Click"] = {
66957,
},
["Churning Ground Visual"] = {
66969,
68302,
},
["Life of the Party: Outfit - Secondary"] = {
66985,
},
["Argent Dungeon - Get Player Count"] = {
66986,
},
["Pygmy Helmet"] = {
66987,
},
["Quest Phase - Victory Aura"] = {
66993,
},
["Kraken Death Tooth Explosion - Create Tooth"] = {
66994,
},
["Waltz Right In: Beam to Right Hand"] = {
66999,
},
["Summon Crowley's Horse"] = {
67001,
82992,
},
["Crowley Summon Initialize"] = {
67002,
},
["Summon Crowley (Mounted)"] = {
67003,
},
["Crowley Force Summon"] = {
67004,
},
["Summon Shade"] = {
67005,
},
["Spell Steal Bug"] = {
67007,
},
["Flask of the North"] = {
67019,
105618,
},
["Throw Super-Splody Cocktail"] = {
67020,
},
["Stonified"] = {
67021,
67023,
67024,
},
["Lugging a Goblin"] = {
67032,
69619,
91695,
},
["Complete Isle of Conquest Daily quest"] = {
67033,
},
["Trigger 1"] = {
67036,
},
["Argent Squire/Gruntling - Mounting Check - Aura"] = {
67039,
},
["Dark Ritualist Channel"] = {
67040,
},
["Robbing Hoods: Create Stolen Loot"] = {
67041,
},
["Pick Up or Chuck"] = {
67053,
},
["Ride Furien's Mount Aura"] = {
67054,
},
["Summon Furien's Mount"] = {
67055,
},
["Apply Argent Pony"] = {
67056,
},
["Force Master Ride Furien's Mount"] = {
67058,
},
["Ride Furien's Mount"] = {
67062,
},
["Royal Moonshroud Robe"] = {
67064,
67144,
},
["Royal Moonshroud Bracers"] = {
67065,
67147,
},
["Merlin's Robe"] = {
67066,
67146,
},
["Bejeweled Wizard's Bracers"] = {
67079,
67145,
},
["Ensorcelled Nerubian Breastplate"] = {
67080,
67136,
},
["Black Chitin Bracers"] = {
67081,
67137,
},
["Crusader's Dragonscale Breastplate"] = {
67082,
67138,
},
["Crusader's Dragonscale Bracers"] = {
67083,
67143,
},
["Lunar Eclipse Robes"] = {
67084,
67140,
},
["Moonshadow Armguards"] = {
67085,
67141,
},
["Knightbane Carapace"] = {
67086,
67142,
},
["Bracers of Swift Death"] = {
67087,
67139,
},
["Breastplate of the White Knight"] = {
67091,
67130,
},
["Saronite Swordbreakers"] = {
67092,
67131,
},
["Titanium Razorplate"] = {
67093,
67132,
},
["Titanium Spikeguards"] = {
67094,
67133,
},
["Sunforged Breastplate"] = {
67095,
67134,
},
["Sunforged Bracers"] = {
67096,
67135,
},
["Cosmetic - Immolation (Area)"] = {
67112,
},
["Item - Death Knight T9 Melee 2P Bonus"] = {
67115,
},
["Unholy Might"] = {
67117,
91107,
316977,
316978,
},
["Item - Death Knight T9 Melee 4P Bonus"] = {
67118,
},
["Item - Death Knight T9 Tank 2P Bonus"] = {
67119,
},
["Item - Death Knight T9 Tank 4P Bonus"] = {
67120,
},
["Item - Druid T9 Feral 2P Bonus"] = {
67121,
},
["Firework Effect 1"] = {
67122,
},
["Item - Druid T9 Feral 4P Bonus"] = {
67123,
},
["Explosives Firework 2"] = {
67124,
},
["Item - Druid T9 Balance 2P Bonus (Moonfire)"] = {
67125,
},
["Item - Druid T9 Balance 4P Bonus (Starfire)"] = {
67126,
},
["Item - Druid T9 Restoration 2P Bonus (Healing Touch)"] = {
67127,
},
["Item - Druid T9 Restoration 4P Bonus (Rejuvenation)"] = {
67128,
},
["Item - Hunter T9 2P Bonus"] = {
67150,
},
["Item - Hunter T9 4P Bonus (Steady Shot)"] = {
67151,
},
["Item - Mage T9 2P Bonus"] = {
67164,
},
["Item - Mage T9 4P Bonus (Fireball, Frostbolt, Frostfire Bolt, and Arcane Blast)"] = {
67185,
},
["Item - Paladin T9 Tank 2P Bonus"] = {
67186,
},
["Item - Paladin T9 Tank 4P Bonus"] = {
67187,
},
["Item - Paladin T9 Retribution 2P Bonus (Righteous Vengeance)"] = {
67188,
},
["Item - Paladin T9 Retribution 4P Bonus (Judgment)"] = {
67189,
},
["Item - Paladin T9 Holy 2P Bonus (Avenging Wrath)"] = {
67190,
},
["Item - Paladin T9 Holy 4P Bonus (Flash of Light)"] = {
67191,
},
["Item - Priest T9 Shadow 2P Bonus (Vampiric Touch)"] = {
67193,
},
["Fountain of Light"] = {
67194,
71864,
71866,
102405,
},
["Blade Salvo"] = {
67195,
67199,
67200,
77744,
77745,
77751,
148962,
148963,
214164,
214165,
214166,
},
["Light Rain"] = {
67196,
67197,
102406,
102407,
125604,
246794,
},
["Item - Priest T9 Shadow 4P Bonus (Mind Flay)"] = {
67198,
},
["Item - Priest T9 Healing 2P Bonus (Prayer of Mending)"] = {
67201,
},
["Item - Priest T9 Healing 4P Bonus (Divine Aegis and Empowered Renew)"] = {
67202,
},
["Item - Rogue T9 2P Bonus (Rupture)"] = {
67209,
},
["Item - Rogue T9 4P Bonus (Hemorrhage, Sinister Strike, Backstab, and Mutilate)"] = {
67211,
},
["Explosive Punch"] = {
67219,
},
["Item - Shaman T9 Enhancement 2P Bonus (Stormstrike)"] = {
67220,
},
["Item - Shaman T9 Enhancment 4P Bonus (Stormstrike)"] = {
67221,
},
["Item - Shaman T9 Restoration 2P Bonus (Riptide)"] = {
67225,
},
["Item - Shaman T9 Restoration 4P Bonus (Chain Heal)"] = {
67226,
},
["Item - Shaman T9 Elemental 2P Bonus (Flame Shock)"] = {
67227,
},
["Item - Shaman T9 Elemental 4P Bonus (Lava Burst)"] = {
67228,
},
["Item - Warlock T9 2P Bonus"] = {
67230,
},
["Item - Warlock T9 4P Bonus (Immolate, Corruption, and Unstable Affliction)"] = {
67231,
},
["Playing"] = {
67232,
342222,
342568,
419974,
423134,
465639,
},
["Flurry of Blows"] = {
67233,
76729,
76730,
},
["Item - Warrior T9 Melee 2P Bonus (Berserker Stance and Battle Stance)"] = {
67234,
},
["Blazing Light"] = {
67247,
67254,
413403,
},
["Un-Root"] = {
67252,
},
["Create The Violet Hold Key"] = {
67253,
},
["Final Meditation"] = {
67255,
},
["Item - Warrior T9 Melee 4P Bonus (Bonus Crit)"] = {
67268,
},
["Item - Warrior T9 Tank 2P Bonus (Taunt)"] = {
67269,
},
["Item - Warrior T9 Tank 4P Bonus (Shield Block)"] = {
67273,
},
["Summon Furien's Mount II"] = {
67277,
},
["Rebel Cannon Effect"] = {
67278,
},
["Rebel Cannon"] = {
67279,
},
["Dagger Throw"] = {
67280,
177093,
369781,
},
["Suicide Dummy Spell"] = {
67285,
},
["Inside the Strip Mine"] = {
67286,
},
["Notify Explosives"] = {
67287,
},
["Summon Dragonhawk II Aura"] = {
67293,
},
["Shoot Me Cue"] = {
67294,
},
["Argent Dungeon - Summon Champion Retainer Wave"] = {
67295,
},
["Boat Fire"] = {
67302,
},
["Force Master Ride Furien's Mount II"] = {
67321,
},
["Goblin Beam Welder"] = {
67324,
67325,
67326,
},
["Tired"] = {
67334,
67401,
68852,
283321,
1287968,
},
["Gunship Fall Teleport"] = {
67335,
},
["Relentless Gladiator's Frost Wyrm"] = {
67336,
},
["Elune Cathedral Kill Credit"] = {
67342,
},
["Elune Temple Kill Credit"] = {
67343,
},
["Elune Sanctuary Kill Credit"] = {
67344,
},
["Argent Dungeon - Champion - NPC Pennant Selector"] = {
67347,
},
["Stay Put"] = {
67348,
},
["Get Shot"] = {
67349,
},
["Summon Josiah"] = {
67350,
},
["Focused Eyebeam Dummy Buff"] = {
67351,
},
["Force Cast Summon Josiah"] = {
67352,
},
["Pull-to"] = {
67357,
99020,
},
["Door Fire"] = {
67359,
},
["Refleshification"] = {
67362,
},
["C-14 Gauss Rifle"] = {
67366,
},
["Refleshified"] = {
67367,
},
["Bank Errand"] = {
67368,
68849,
},
["Grunty Focus"] = {
67369,
},
["Grab Pyrite"] = {
67372,
},
["Squire Stabling"] = {
67374,
},
["Squire Postman"] = {
67376,
},
["Squire Shop"] = {
67377,
},
["Eject Passenger"] = {
67393,
78643,
},
["Argent Dungeon - Summon Boss 4"] = {
67396,
},
["Zergling Rush"] = {
67397,
1224657,
1224666,
1224667,
},
["Zergling Periodic"] = {
67398,
1224658,
1224660,
1224664,
},
["Zergling Passive"] = {
67399,
1224659,
1224661,
1224663,
},
["Zergling Attack"] = {
67400,
1224656,
1224665,
},
["Squeeze Melons"] = {
67402,
},
["Elune's Reflection"] = {
67404,
68708,
},
["Elune Palace Kill Credit"] = {
67405,
},
["Disciple of Elune Invisibility Q1"] = {
67406,
},
["Bloodfang Lurker - Jump"] = {
67408,
},
["Wispy Vortex"] = {
67409,
},
["Summon Wispy Vortex"] = {
67410,
},
["Spirit Siphon"] = {
67411,
1239739,
1239740,
1299316,
1299317,
},
["Gusty Vortex"] = {
67412,
},
["Darting Hatchling"] = {
67413,
},
["Deviate Hatchling"] = {
67414,
},
["Gundrak Hatchling"] = {
67415,
},
["Leaping Hatchling"] = {
67416,
},
["Obsidian Hatchling"] = {
67417,
},
["Ravasaur Hatchling"] = {
67418,
},
["Razormaw Hatchling"] = {
67419,
},
["Razzashi Hatchling"] = {
67420,
},
["Stormy Vortex"] = {
67421,
},
["Blustering Vortex"] = {
67422,
},
["Surging Vortex"] = {
67423,
},
["Raptor Pet"] = {
67424,
67426,
},
["Seething Vortex"] = {
67425,
},
["Leaping Hatchling Jump"] = {
67427,
},
["Leaping Hatchling Periodic"] = {
67428,
},
["Leaping Hatchling Wander"] = {
67429,
},
["Leaping Hatchling Jump to Master"] = {
67430,
},
["Quest Kill Credit"] = {
67431,
},
["Create Vortex Gem"] = {
67432,
},
["Goblin Escape Pods: Trade Prince Controller Aura"] = {
67433,
},
["Leash"] = {
67434,
75237,
234094,
240111,
},
["Hobart's Ingenious Cap of Mook Foolery"] = {
67435,
},
["Explosives Sabotage"] = {
67438,
},
["Iron Ingot Cleanup"] = {
67464,
},
["Iron Ingot Cleanup Master"] = {
67465,
},
["Force Player to Get Rid of Ingots"] = {
67467,
},
["Drunken Vomit"] = {
67468,
},
["Black Knight Invis"] = {
67469,
},
["See Black Knight Invis"] = {
67471,
},
["Vault Cracking Toolset"] = {
67476,
},
["[DND] Herald Face Black Knight"] = {
67482,
},
["The Great Bank Heist: Summon Bunny Vehicle"] = {
67488,
},
["Vault Cracked!"] = {
67492,
},
["The Great Bank Heist: Power Correct"] = {
67493,
},
["The Great Bank Heist: Power Incorrect"] = {
67494,
},
["The Great Bank Heist: Bunny - Drill Aura"] = {
67495,
},
["The Great Bank Heist: Bunny - Explosives Aura"] = {
67496,
},
["The Great Bank Heist: Bunny - Listen Aura"] = {
67497,
},
["The Great Bank Heist: Bunny - Lockpick Aura"] = {
67498,
},
["The Great Bank Heist: Bunny - G-Ray Aura"] = {
67499,
},
["Create Raging Vortex Gem"] = {
67500,
},
["Summon Raging Vortex"] = {
67501,
},
["Timer"] = {
67502,
104949,
104981,
105130,
105279,
105596,
114428,
116423,
125753,
128422,
128423,
141557,
141577,
141578,
141579,
141580,
141581,
141582,
141583,
141584,
141585,
141586,
141588,
141589,
141590,
142039,
142087,
142088,
153405,
154131,
167159,
224614,
317440,
319124,
319862,
332919,
333212,
355879,
356896,
356900,
358558,
373661,
373670,
373671,
373672,
373845,
376975,
376981,
412302,
412303,
412304,
412305,
412306,
412307,
412308,
412309,
412412,
412673,
468673,
1250658,
},
["Rebel Valor"] = {
67503,
},
["Summon Raging Vortex Vehicle"] = {
67504,
},
["Raging Vortex"] = {
67505,
},
["Timed Out!"] = {
67506,
},
["Blastcrackers"] = {
67508,
},
["Force Master Ride Raging Vortex"] = {
67509,
},
["Ride Raging Vortex"] = {
67510,
},
["Kaja'mite Drill"] = {
67522,
},
["Flashfire"] = {
67523,
101476,
101477,
392451,
392452,
392457,
},
["Ear-O-Scope"] = {
67524,
},
["Infinifold Lockpick"] = {
67525,
},
["Amazing G-Ray"] = {
67526,
},
["Onyx Panther"] = {
67527,
},
["Hex of Mending"] = {
67534,
67535,
},
["Find Kalytha's Ring"] = {
67536,
},
["Restore Ammo"] = {
67538,
},
["Frost Sphere"] = {
67539,
},
["Rolling Throw"] = {
67546,
67550,
67560,
67730,
67821,
},
["Clear Val'kyr Essence"] = {
67547,
},
["Black Hole State (Black Knight grave)"] = {
67549,
},
["Argent Raid - Spectator - Master - FX - Salute (Random Player)"] = {
67551,
},
["Cascade of Petals"] = {
67554,
},
["The Great Bank Heist: Vault Interact"] = {
67555,
},
["Chef's Hat"] = {
67556,
91154,
266304,
266454,
275060,
321173,
409057,
},
["Disabled Argent Teleport"] = {
67565,
67566,
},
["Summon Goblin Surveyor"] = {
67569,
},
["Escorting a Surveyor"] = {
67570,
},
["Survey the Land Quest Start"] = {
67571,
},
["Vortex End"] = {
67572,
},
["Pursued by Anub'arak"] = {
67574,
},
["Spirit Drain"] = {
67576,
265511,
337705,
337709,
1294760,
},
["Flash Grenade"] = {
67578,
},
["The Great Bank Heist: Vehicle Exit Spell"] = {
67579,
},
["Summon Shade of Hate"] = {
67581,
},
["North Survey"] = {
67582,
},
["West Survey"] = {
67583,
},
["East Survey"] = {
67584,
},
["North Survey Complete"] = {
67585,
},
["West Survey Complete"] = {
67586,
},
["East Survey Complete"] = {
67587,
},
["Surveying"] = {
67588,
339962,
339985,
344039,
344050,
371888,
456829,
456848,
456852,
},
["Survey Pulse"] = {
67589,
},
["Powering Up"] = {
67590,
152188,
152189,
152191,
152192,
152194,
152198,
152200,
152201,
152202,
152203,
395625,
},
["Riplash Blessing"] = {
67591,
},
["Poison Bottle"] = {
67594,
67701,
78704,
78705,
146307,
},
["Knockback Periodic"] = {
67601,
99908,
351069,
},
["Raging Vortex Knockback"] = {
67605,
},
["Coliseum 5 Tank Trinket"] = {
67653,
},
["Mana Mana"] = {
67666,
},
["Coliseum 5 Healer Trinket"] = {
67667,
},
["Elusive Power"] = {
67669,
71579,
},
["Coliseum 5 CasterTrinket"] = {
67670,
},
["Coliseum 5 Melee Trinket"] = {
67672,
},
["Gate Phase"] = {
67673,
},
["Kablooey Bombs"] = {
67682,
},
["Celerity"] = {
67683,
91173,
115173,
166354,
174440,
186138,
209534,
340087,
383032,
},
["Hospitality"] = {
67684,
311316,
317040,
},
["Mechanical Difficulties"] = {
67685,
},
["He slimed me"] = {
67687,
},
["Tinkering"] = {
67688,
208428,
210922,
},
["Ghostly Backfire"] = {
67689,
},
["Smoke (scale x2.00)"] = {
67690,
},
["Calm the Storm"] = {
67692,
},
["Black Knight Res"] = {
67693,
},
["Defensive Tactics"] = {
67694,
},
["Replace Phase Mod"] = {
67697,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Paragon"] = {
67703,
67708,
67772,
67773,
219882,
219883,
219884,
},
["Memories of the Dead"] = {
67704,
},
["Raise Dead Arelas Brightstar"] = {
67705,
},
["Regenerate Vortex"] = {
67707,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Mote of Flame"] = {
67713,
343230,
},
["Pillar of Flame"] = {
67714,
67760,
77970,
77971,
77973,
77995,
77998,
78006,
78010,
78017,
},
["Raise Dead Jaeren Sunsworn"] = {
67715,
},
["Attuned to Kalytha"] = {
67717,
},
["Escalation"] = {
67723,
67739,
},
["Escalating Power"] = {
67726,
67740,
},
["Hardening Armor"] = {
67728,
67742,
},
["Destroy all Frost Patches"] = {
67732,
},
["Offer Sacrifice"] = {
67733,
},
["Cosmetic - Blue Beam Channel"] = {
67734,
},
["Volatility"] = {
67735,
67743,
325959,
325961,
369089,
369090,
369091,
},
["Volatile Power"] = {
67736,
67744,
1270343,
},
["Risen Fury"] = {
67737,
67746,
1271799,
},
["Rising Fury"] = {
67738,
67747,
167148,
195944,
195945,
1271687,
1271783,
1271788,
1271796,
},
["Destroy Vehicle"] = {
67748,
},
["Ghoul Explode"] = {
67751,
67754,
70787,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Shard of Flame"] = {
67759,
430346,
},
["Force Cast - Summon Crowley's Horse"] = {
67766,
},
["Divine Endowment"] = {
67768,
},
["Elune's Brazier Smoke"] = {
67770,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Dimensional Folder: K3"] = {
67775,
67790,
},
["Crowley's Detect Invisibility"] = {
67784,
},
["Elune's Ritual of War"] = {
67785,
},
["Satyr Saber Offering"] = {
67786,
},
["Elune's Bolt"] = {
67787,
},
["Elune's Missile Impact"] = {
67788,
},
["Phase - Quest Zone-Specific 04"] = {
67789,
},
["Polymorph Insect"] = {
67794,
},
["Gravity Belt"] = {
67795,
},
["Bug Stomp"] = {
67800,
},
["Desecration Arm"] = {
67802,
67803,
196179,
},
["Attack Lurker"] = {
67805,
},
["Mental Combat"] = {
67806,
},
["Summon Gilnean Mastiff"] = {
67807,
},
["Death's Bite"] = {
67808,
67820,
},
["Dullard"] = {
67809,
},
["Mental Battle"] = {
67810,
79674,
79675,
},
["Dino Meat Credit"] = {
67817,
},
["Silithid Meat Credit"] = {
67818,
},
["Silithid Egg Credit"] = {
67819,
},
["Summon Cockroach"] = {
67822,
},
["Marked For Death"] = {
67823,
},
["Gnomish Thinking Cap"] = {
67824,
},
["Jeeves"] = {
67826,
68067,
},
["Dummy Riding Aura"] = {
67828,
},
["Summoning Ritual"] = {
67829,
74793,
202604,
306801,
1250707,
1250762,
1250805,
1250842,
},
["Bleached Skull Missile"] = {
67831,
},
["Summon Swoop Nest"] = {
67832,
},
["Wormhole"] = {
67833,
163830,
},
["Borean Tundra"] = {
67834,
258517,
258585,
},
["Sholazar Basin"] = {
67835,
258522,
258590,
},
["Icecrown"] = {
67836,
258524,
258592,
385135,
455239,
},
["Storm Peaks"] = {
67837,
258523,
258591,
},
["Howling Fjord"] = {
67838,
258518,
258586,
},
["Mind Control Helm"] = {
67840,
},
["Spirit Beam"] = {
67841,
248039,
248041,
248042,
248043,
283417,
1304586,
},
["Summon Personal Arcane Assistant"] = {
67842,
},
["Forcecast Summon Personal Arcane Assistant"] = {
67843,
},
["Goblin Escape Pods: Summon Trade Prince Gallywix"] = {
67845,
},
["[DND] Salute Trag"] = {
67846,
},
["Quest Phase 01"] = {
67851,
},
["Quest Phase 02"] = {
67852,
},
["Quest Phase 03"] = {
67853,
},
["Quest Phase 04"] = {
67854,
},
["Trampled"] = {
67867,
67868,
123847,
173349,
289212,
369074,
374122,
1246151,
1249135,
1254942,
},
["Knocking"] = {
67869,
430982,
431653,
431656,
431658,
},
["Living Ire"] = {
67887,
},
["Place Swoop Egg"] = {
67893,
94215,
},
["Summon Swoop Egg"] = {
67894,
},
["Despawn Early Adoption Bunny"] = {
67895,
},
["Despawn Player KC Bunny"] = {
67897,
},
["Summon Swoop"] = {
67904,
},
["Complete Early Adoption"] = {
67911,
},
["Early Adoption Kill Credit"] = {
67912,
},
["Summon Snapjaw Basilisk"] = {
67913,
},
["Summon Mortar bunny"] = {
67914,
},
["Mortar Missile"] = {
67916,
},
["Nitro-Potassium Bananas"] = {
67917,
},
["[DND] NPC - Check Target Aura"] = {
67918,
},
["Exploding Bananas"] = {
67919,
},
["Wormhole Generator: Northrend"] = {
67920,
},
["Summon Arcane Charge"] = {
67922,
},
["Target Mortar Barrage"] = {
67923,
},
["Cosmetic - Enslave Chains Self New (Lord Jaraxxus)"] = {
67924,
},
["Arcane Detection Pulse"] = {
67926,
},
["Smouldering Stone"] = {
67927,
},
["Mortar Damage"] = {
67928,
},
["Summon Animate Besalt Chunk"] = {
67950,
},
["Summon Besalt Bunny"] = {
67960,
67961,
67962,
},
["Desperate Stand"] = {
67963,
},
["Besalt Bunny Spell Spawner"] = {
67964,
},
["Airdrop a Priest"] = {
68007,
},
["Summon Spotlight"] = {
68041,
},
["Begin Korrah's Tour"] = {
68045,
},
["Summon Korrah's Hippogryph"] = {
68046,
},
["Evol Fingers: Shadow Bolt - Cosmetic"] = {
68047,
},
["Persistent Dirt"] = {
68048,
},
["Force Master Ride Korrah's Mount"] = {
68049,
},
["Ride Korrah's Mount"] = {
68050,
},
["Jeeves Goodbye"] = {
68052,
},
["Fizz Lighter: Fireball - Cosmetic"] = {
68053,
},
["Pressing Engagement"] = {
68054,
},
["Swift Horde Wolf"] = {
68056,
},
["Swift Alliance Steed"] = {
68057,
},
["Summon Famished Bonepaw"] = {
68058,
},
["Miner Troubles: Summon Frightened Miner"] = {
68059,
},
["Miner Troubles: Despawn Frightened Miner"] = {
68060,
},
["Miner Troubles: Quest Accept"] = {
68061,
},
["Miner Troubles: Frightened Miner Controller Aura"] = {
68062,
},
["Miner Troubles: Quest Complete"] = {
68063,
},
["Miner Troubles: Summon Ore Cart"] = {
68064,
},
["Miner Troubles: Ore Cart Transform"] = {
68065,
},
["Miner Troubles: New Miner from Gossip"] = {
68069,
},
["Summon Citizen and Worgen"] = {
68070,
80281,
},
["Miner Troubles: Whisper to Controller on Combat Return"] = {
68071,
},
["Miner Troubles: Summon Chunk of Kaja'mite"] = {
68072,
},
["Miner Troubles: Chunk of Kaja'mite Ride Ore Cart on Spawn"] = {
68074,
},
["Repair Cannon"] = {
68077,
68078,
124801,
124810,
},
["Create Naga Costume"] = {
68079,
},
["Anomaly"] = {
68080,
378966,
1263441,
},
["Underground"] = {
68081,
},
["Fire Mortar!"] = {
68083,
},
["Clear Val'kyr Touch of Light/Dark"] = {
68084,
},
["Naga Disguise"] = {
68086,
68165,
68167,
},
["Just Citizen"] = {
68087,
},
["Naga Breath"] = {
68121,
},
["Miner Troubles: Ore Cart Chain"] = {
68122,
},
["Summon Shipwrecker"] = {
68129,
},
["Thunder Strike"] = {
68163,
374185,
374214,
374215,
374216,
374217,
374218,
374219,
374220,
374761,
374767,
374772,
376668,
376669,
376829,
377078,
377080,
397923,
},
["Glyph of Thunder Strike"] = {
68164,
68166,
115942,
},
["Slitherblade Trident Aura"] = {
68171,
},
["Throw Trident"] = {
68173,
179335,
202206,
210248,
267800,
284702,
297951,
299791,
302912,
398784,
399979,
455021,
},
["Neptulon's Blessing"] = {
68174,
},
["Servant Kill Credit"] = {
68175,
},
["Servant Kill Credit - Female"] = {
68176,
},
["Touch of the Naga"] = {
68177,
},
["Class Training Credit Effect"] = {
68179,
},
["Class Training Credit Periodic"] = {
68180,
},
["Slitherblade Staff Aura"] = {
68181,
},
["Shatter Rubble"] = {
68182,
},
["Stormward"] = {
68185,
},
["Anub'arak Scarab Achievement 10"] = {
68186,
},
["Crusader's White Warhorse"] = {
68187,
},
["Crusader's Black Warhorse"] = {
68188,
},
["Essence of Ice"] = {
68189,
},
["Rubble Explosion"] = {
68191,
},
["Rubble Frag 00"] = {
68192,
},
["Destroy Floor Knockup"] = {
68193,
},
["Eadric Achievement"] = {
68197,
},
["Rubble Frag 01"] = {
68199,
},
["Rubble Frag 02"] = {
68200,
},
["Create Neptulon's Tablet"] = {
68201,
},
["Summon Tablet Fragment 01"] = {
68202,
},
["Summon Tablet Fragment 02"] = {
68203,
},
["Summon Tablet Fragment 03"] = {
68204,
},
["Summon Tablet Fragment 04"] = {
68205,
},
["Confessor Achievement"] = {
68206,
},
["Strip Naga Disguise"] = {
68210,
},
["Weed Whacker"] = {
68211,
68212,
68213,
68824,
},
["Weed Whacker: Channel Beam"] = {
68214,
},
["Weed Whacker: Despawn Weed Whacker Channel Bunny"] = {
68215,
},
["Weed Whacker: Summon Weed Whacker Channel Bunny"] = {
68216,
},
["Weed Whacker: Weed Whacker Channel Bunny Ride Character on Spawn"] = {
68217,
},
["By the Skin of His Teeth"] = {
68218,
},
["Rescue Krennan"] = {
68219,
68228,
},
["Mount Hydronis"] = {
68220,
},
["Summon Greymane's Horse"] = {
68221,
},
["Summon Hydronis"] = {
68222,
},
["Vehicle Enter Dummy - LAB"] = {
68223,
},
["Force Master Ride Lord Hydronis"] = {
68224,
},
["Ride Lord Hydronis"] = {
68225,
},
["Weed Whacker: Plant Burst"] = {
68226,
},
["Weed Whacker: Plant Burst Controller"] = {
68227,
},
["Quest Invisibility Detection 1"] = {
68229,
89366,
},
["Capturing The Unknown: Bunny 1 Invis & State Visual"] = {
68231,
},
["Forcecast Summon Greymane's Horse"] = {
68232,
},
["Summon Weeping Soul"] = {
68233,
},
["Forcecast Mastiff"] = {
68234,
},
["Commandeered Cannon Effect"] = {
68236,
},
["Cosmetic - Caster Dummy Attack 1H"] = {
68241,
},
["Phase - Quest Zone-Specific 1"] = {
68243,
70889,
},
["Idle .5 sec"] = {
68245,
},
["De-leet Naga"] = {
68247,
},
["Water Missile"] = {
68250,
396783,
},
["+10 All Stats"] = {
68251,
},
["Nightmare Tear"] = {
68253,
},
["Mana Regen"] = {
68254,
228582,
},
["Goblin Escape Pods: Thermohydratic Flippers Visual"] = {
68256,
},
["Don't Go Into The Light!: Dummy back to the Doc"] = {
68257,
},
["Thermohydratic Flippers"] = {
68258,
},
["Attack 1H plus Aggro"] = {
68259,
68262,
},
["Script Invis Detect"] = {
68261,
},
["Strangle Vine: Strangle Cover"] = {
68264,
},
["Strangle"] = {
68265,
91791,
155614,
155615,
155618,
187749,
},
["Strangle Vine: Strangle Ride Vehicle"] = {
68267,
},
["Cosmetic - Arcane Force Shield (Green)"] = {
68268,
},
["Burnination"] = {
68277,
73671,
134907,
},
["Fire Bad"] = {
68278,
},
["Capturing The Unknown: AICast to Player"] = {
68279,
},
["KTC Snapflash"] = {
68280,
68281,
},
["Weed Whacker: Summon Orc Hunter 01"] = {
68286,
},
["Weed Whacker: Summon Orc Hunter 02"] = {
68287,
},
["Weed Whacker: Quest Complete"] = {
68289,
},
["Leech Infestation"] = {
68290,
},
["Create Blood-filled Leech"] = {
68291,
},
["Summon Blood-filled Leech"] = {
68292,
},
["Bloody Leech Cover"] = {
68293,
},
["Strangle Vine: Entangling Roots Visual"] = {
68295,
},
["Capturing The Unknown: KTC Snapflash Effect"] = {
68296,
},
["Summon Kodo Concoction"] = {
68304,
},
["Infrared = Infradead: SI:7 Assassin Aura"] = {
68322,
},
["Attract Enraged Kodo"] = {
68324,
},
["Transform Recovering Kodo"] = {
68325,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (80%)"] = {
68327,
},
["Portal to Dalaran"] = {
68328,
71512,
181008,
200186,
209812,
215151,
230156,
396418,
},
["DanTeleport"] = {
68329,
},
["Unlearn Gnomish Engineering"] = {
68333,
},
["Unlearn Goblin Engineering"] = {
68334,
},
["Infrared = Infradead: Summon Orc Scout"] = {
68336,
},
["Infrared = Infradead: Despawn Orc Scout"] = {
68337,
},
["Orc Scout"] = {
68338,
},
["Infrared = Infradead: Quest Accept"] = {
68344,
},
["Infrared = Infradead: Quest Complete"] = {
68345,
},
["Infrared = Infradead: New Orc Scout from Gossip"] = {
68346,
},
["Summon Automated Lab Transport"] = {
68348,
},
["Capturing The Unknown: Remove See Invis 1"] = {
68349,
},
["Cast Venomhide Counter"] = {
68350,
},
["Deep Twilight Serpent"] = {
68351,
},
["Summon Fertile Mound"] = {
68353,
},
["Summon Fertile Mound Focus"] = {
68354,
},
["Core Flush"] = {
68356,
},
["Destroyed Vehicle Achievement"] = {
68357,
},
["Feed Meat Visual"] = {
68358,
95967,
},
["Feed Silithid Egg Visual"] = {
68359,
},
["Feed Silithid Meat Visual"] = {
68360,
},
["Driving Credit"] = {
68362,
68363,
68364,
68365,
},
["Bomb Credit"] = {
68366,
68367,
},
["Turn On Lights"] = {
68368,
},
["Summon Azsharite Core"] = {
68370,
},
["Infrared = Infradead: Orc Scout on Despawn or Death"] = {
68371,
},
["Summon Hobgoblin Pusher"] = {
68374,
},
["Push Me"] = {
68375,
},
["Infrared Heat Focals"] = {
68376,
69303,
77396,
77397,
78049,
78050,
396079,
},
["Carrying Huge Seaforium"] = {
68377,
},
["Core Delivery Quest Credit"] = {
68379,
},
["Overheating"] = {
68380,
466753,
},
["Summon Kolkar Centaur Mount"] = {
68381,
},
["Summon Kolkar Centaur"] = {
68382,
},
["Force Master Ride Kolkar Centaur"] = {
68383,
},
["Ride Kolkar Centaur"] = {
68384,
},
["Place Spear"] = {
68385,
386825,
},
["Precious Cargo: Quest Accept"] = {
68386,
},
["Gyrochoppa!"] = {
68387,
},
["Astranaar Thrower"] = {
68388,
},
["Periodic Overheat"] = {
68389,
},
["I sploded"] = {
68393,
},
["Submerge Burrower"] = {
68394,
},
["Instakill Dark Val'kyr"] = {
68400,
},
["Instakill Light Val'kyr"] = {
68401,
},
["Aura State Vulnerable"] = {
68402,
},
["Aura State Raid Encounter"] = {
68403,
},
["Meet Me Up Top: Quest Accept"] = {
68407,
},
["Warchief's Revenge: Quest Accept"] = {
68408,
},
["Warchief's Revenge: To the Wild Overlook Aura"] = {
68409,
},
["Absorb Water Elemental"] = {
68411,
},
["Absorb Water Elemental Credit"] = {
68412,
},
["Spongy!"] = {
68413,
},
["Spear Kill Credit"] = {
68414,
},
["Corrupted Rage"] = {
68415,
1309670,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Absorb Water Elemental Channel"] = {
68419,
},
["Force Reaction Magram"] = {
68420,
},
["Meet Me Up Top: Quest Phase Controller Aura"] = {
68421,
},
["Summon Scalding Water Lord"] = {
68422,
},
["Wilfred Portal"] = {
68424,
},
["Meet Me Up Top: Quest Complete"] = {
68425,
},
["Cyclone of the Elements"] = {
68436,
},
["Warchief's Revenge: On Quest Abandon"] = {
68438,
},
["Warchief's Revenge: On NPC Goal Complete"] = {
68439,
},
["Kneel"] = {
68442,
101394,
114045,
115368,
120415,
125920,
142479,
152029,
153964,
185585,
194836,
216481,
234219,
234220,
234221,
311758,
312008,
313220,
317228,
317229,
325061,
343497,
343499,
350625,
350627,
429175,
1235420,
1264544,
1279134,
},
["Drunken Evasiveness"] = {
68443,
101293,
127967,
},
["Spirit of the Storm"] = {
68451,
},
["Spirit of the Sea"] = {
68452,
},
["Cataclysm Tremors"] = {
68454,
},
["Force Reaction Gelkis"] = {
68455,
},
["Keep Cannon"] = {
68458,
},
["Lurking Spider Forcecast"] = {
68468,
},
["Summon Lurking Spider"] = {
68469,
},
["[ph] Looking for Love"] = {
68470,
68471,
},
["[ph] Perfume In Love"] = {
68472,
},
["Remove Lance"] = {
68474,
},
["Force Reaction Gelkis 4"] = {
68475,
},
["Maraudon Quest Invisibility Detection 1"] = {
68477,
},
["Perfume Periodic Aura"] = {
68478,
},
["Cologne Periodic Aura"] = {
68479,
},
["Phase - Quest Zone-Specific 05"] = {
68480,
},
["Phase - Quest Zone-Specific 06"] = {
68481,
},
["Phase - Quest Zone-Specific 07"] = {
68482,
},
["Phase - Quest Zone-Specific 08"] = {
68483,
},
["Warchief's Revenge: Rope Ladder A"] = {
68488,
},
["Warchief's Revenge: Rope Ladder B"] = {
68489,
},
["Destroy Defiled Relics"] = {
68490,
},
["Summon Forsaken Assassin"] = {
68491,
},
["Forcecast Summon Forsaken Assassin"] = {
68492,
},
["[ph] Exotic Perfume"] = {
68494,
},
["Bullet Aggro"] = {
68497,
},
["OOX Lift Off"] = {
68499,
},
["Back Door Job"] = {
68502,
},
["[ph] Exotic Cologne"] = {
68513,
},
["Anub'arak Scarab Achievement 25"] = {
68515,
},
["[DND] Summon Bunny"] = {
68516,
},
["Dominate Demon"] = {
68524,
213463,
225561,
},
["Charm Lord Azrethoc"] = {
68525,
},
["Perfume Immune"] = {
68529,
},
["Cologne Immune"] = {
68530,
},
["Dingy Wizard Hat"] = {
68531,
},
["Dressed to Impress Credit Force Cast"] = {
68536,
},
["Dressed to Impress Credit"] = {
68537,
},
["Dressed to Impress Force Cast Aura"] = {
68543,
},
["Lord Azrethoc's Bellow"] = {
68545,
},
["Shadow Torch"] = {
68548,
232504,
},
["Shadow Torch Effect"] = {
68549,
},
["Dan's Clear Vehicle"] = {
68550,
},
["Dan's Avenger's Shield"] = {
68551,
},
["Ride Karnum's Mount Aura"] = {
68553,
},
["Summon Karnum's Mount"] = {
68554,
},
["Keg Placed"] = {
68555,
},
["Force Master Ride Karnum's Mount"] = {
68556,
},
["Ride Karnum's Mount"] = {
68557,
},
["Gilneas - Quest - Abomination Kill Me"] = {
68558,
},
["Gilneas - Horrid Abomination Explosion"] = {
68560,
},
["Generic Dummy  - (Infinite) - LAB"] = {
68561,
},
["Throw Concoction"] = {
68564,
338147,
338148,
},
["Concoction Impact"] = {
68568,
},
["Siren Kill Credit"] = {
68570,
},
["Cosmetic - Green Radiation (Whole Body)"] = {
68571,
},
["Fly Home"] = {
68577,
199465,
199466,
},
["Strength of Rye"] = {
68578,
},
["Karnum's Mount Bombing Aura"] = {
68579,
},
["Energy Jump 2"] = {
68583,
},
["Forcecast Energy Jump 2"] = {
68584,
},
["Sea Giant Explosion"] = {
68585,
},
["Alluring Perfume"] = {
68589,
68641,
},
["Champion's Aegis"] = {
68595,
},
["Gilneas - Quest - Save James"] = {
68596,
},
["Gilneas - Quest - Save Cynthia"] = {
68597,
},
["Gilneas - Quest - Save Ashley"] = {
68598,
},
["Vehicle Exit Dummy (Seat 2) - LAB"] = {
68599,
},
["Knockout Machinist"] = {
68600,
},
["Summon Arcane Detonation"] = {
68601,
},
["Arcane Detonation Aura"] = {
68603,
},
["Arcane Detonation Trigger"] = {
68606,
},
["Alluring Perfume Spray"] = {
68607,
},
["[DND] Summon Love is in the Air Add"] = {
68610,
},
["Arcane Detonation Targetting"] = {
68612,
},
["Concentrated Irresistible Cologne Spill"] = {
68614,
68934,
},
["Argent Raid - Spectator - Alliance Cheer"] = {
68616,
},
["Argent Raid - Spectator - Horde Cheer"] = {
68617,
},
["Remove Naga Disguise"] = {
68619,
},
["Curse of the Worgen"] = {
68630,
68631,
69123,
69587,
},
["Summon Personal Godfrey"] = {
68632,
},
["Summon Personal Krennan"] = {
68633,
},
["Summon Personal Greymane"] = {
68634,
},
["Forcecast Summon Personal Godfrey"] = {
68635,
},
["Forcecast Summon Personal Greymane"] = {
68636,
},
["Forcecast Summon Personal Krennan"] = {
68637,
},
["Worgen Intro Completion"] = {
68638,
68643,
},
["Forcecast Worgen Intro Completion"] = {
68639,
},
["Immune Shackle/Stun"] = {
68642,
},
["[DND] Love is in the Air Boss Validate Area"] = {
68644,
},
["Rocket Pack"] = {
68645,
68721,
69188,
69193,
72359,
73077,
77814,
77816,
110054,
269585,
287989,
1213208,
},
["Fire Puzzle Credit"] = {
68648,
},
["Frost Puzzle Credit"] = {
68649,
},
["Arcane Puzzle Credit"] = {
68650,
},
["Shadow Puzzle Credit"] = {
68651,
},
["See Quest Invis 1"] = {
68653,
69723,
69949,
73147,
75577,
77639,
77650,
77667,
78038,
78526,
78944,
78946,
79771,
80438,
80759,
80831,
80915,
81802,
82210,
82225,
83303,
83723,
83850,
84021,
84347,
84435,
84595,
84637,
84892,
84893,
85001,
85002,
85087,
86637,
88176,
88507,
88583,
89974,
92359,
92430,
92896,
97741,
98536,
98605,
98675,
99150,
100709,
102868,
102869,
103398,
103974,
104018,
104334,
105001,
105025,
105525,
106035,
106101,
107496,
109268,
113193,
119404,
},
["Mound o' Meat Eaten"] = {
68654,
},
["Force Player to Get Rid of Meat"] = {
68655,
},
["Secret of Azsharite Kill Credit"] = {
68656,
},
["Netgun Blast"] = {
68658,
},
["Zap Me"] = {
68661,
},
["Zapper Gun"] = {
68664,
},
["Destabilization"] = {
68665,
394644,
394648,
},
["Forcecast Energized"] = {
68666,
},
["Surge of Adrenaline"] = {
68667,
344782,
1265359,
1265560,
},
["Call for Reinforcements"] = {
68668,
158701,
},
["Summon Mauler"] = {
68673,
68674,
68679,
},
["Summon Windchaser"] = {
68675,
},
["Return Order"] = {
68676,
},
["Summon Centaur Commander"] = {
68677,
},
["Request Healing"] = {
68680,
},
["Arcane Puzzle Credit Forcecast"] = {
68681,
},
["Call Attack Mastiffs"] = {
68682,
},
["Frost Stone Aura"] = {
68688,
},
["Ride Jankie's Mount Aura"] = {
68689,
},
["Fire Stone Aura"] = {
68690,
},
["Shadow Stone Aura"] = {
68691,
},
["Summon Jankie's Mount"] = {
68693,
},
["See Shadow Portal"] = {
68694,
},
["See Fire Portal"] = {
68695,
},
["See Frost Portal"] = {
68696,
},
["Frost Portal"] = {
68697,
},
["Fire Portal"] = {
68698,
1301470,
},
["Force Master Ride Jankie's Mount"] = {
68700,
},
["Ride Jankie's Mount"] = {
68701,
},
["Lingering Fumes"] = {
68704,
},
["Azsharite Experiment 01 Kill Credit"] = {
68705,
},
["Melkins' Dummy"] = {
68706,
},
["Forcecast Cataclysm I"] = {
68709,
69027,
},
["Shrunkified"] = {
68710,
},
["Force Reaction Magram 4"] = {
68713,
},
["Force Reaction Magram Zone"] = {
68714,
},
["Force Reaction Magram 4 Zone"] = {
68715,
},
["Oil Refinery"] = {
68719,
68722,
},
["Quarry"] = {
68720,
68723,
},
["Force Reaction Gelkis Zone"] = {
68724,
},
["Force Reaction Gelkis 4 Zone"] = {
68725,
},
["Riding a Rat"] = {
68726,
},
["Scurry"] = {
68728,
},
["Summon Centaur Aura"] = {
68729,
},
["Drowning"] = {
68730,
89662,
235866,
241362,
264427,
428171,
},
["Rescue Drowning Victim Dummy"] = {
68731,
},
["Agogridon Kill Credit"] = {
68734,
},
["Rescue Drowning Watchman"] = {
68735,
},
["Rescue Drowning Militia"] = {
68736,
},
["Save Drowning Militia Effect"] = {
68737,
68738,
},
["Drowning Militia Dummy"] = {
68739,
},
["Drowning Vehicle Exit Dummy"] = {
68740,
68741,
},
["Interact Dummy"] = {
68742,
68743,
142439,
443158,
1259454,
1291131,
},
["Fall to Death Portal"] = {
68744,
},
["De-Shrunk"] = {
68745,
},
["Giant Stomp"] = {
68746,
144596,
388844,
388857,
469303,
1214690,
},
["Giant Forcecast"] = {
68747,
},
["Forcecast Unleashed Magic"] = {
68748,
},
["Quest Phase 05"] = {
68750,
},
["[PH] Love is in the Air Boss Perfume Periodic"] = {
68751,
},
["Ring Buzzer"] = {
68752,
},
["Buzzer Forcecast"] = {
68765,
},
["Tuskarr Kite"] = {
68767,
},
["Little White Stallion"] = {
68768,
},
["Little Ivory Raptor"] = {
68769,
},
["Death to Agogridon Complete"] = {
68770,
},
["Forge Frozen Blade"] = {
68774,
},
["Chilling Wave"] = {
68778,
405412,
405415,
405416,
},
["Raptor Vocalization Helmet"] = {
68779,
},
["Frozen Visage"] = {
68780,
68781,
},
["Forge Frostborn Mace"] = {
68785,
},
["Summon Reclaimed Thunderstrike"] = {
68787,
},
["Throw Saronite"] = {
68788,
68789,
1261281,
1261282,
1261286,
1261292,
1261294,
1261295,
1261299,
1261335,
1262049,
1272183,
1272761,
1272776,
1278303,
},
["Saronite Rock"] = {
68792,
68794,
68795,
},
["Magic's Bane"] = {
68793,
},
["Player Opens Raptor Cage"] = {
68796,
},
["Soulguard Channel"] = {
68797,
},
["Concentrated Alluring Perfume Spill"] = {
68798,
68927,
},
["Throw Perfume"] = {
68799,
},
["Deep Breath Timer"] = {
68800,
},
["Raptor Cage: Cue from Player"] = {
68801,
},
["Up, Up & Away!: Summon Sling Rocket - Character"] = {
68804,
},
["Sling Rocket"] = {
68805,
},
["Up, Up & Away!: Force Cast from Rocket Sling"] = {
68806,
},
["Spectral Tiger Cub"] = {
68810,
},
["Up, Up & Away!: Force Cast from Sling Rocket"] = {
68813,
},
["Up, Up & Away!: Quest Accept"] = {
68815,
},
["Periodically Spew Blood from Mouth"] = {
68816,
},
["Up, Up & Away!: Summon Sling Rocket - Trade Prince Gallywix"] = {
68817,
},
["Up, Up & Away!: Force Cast from Trade Prince Gallywix"] = {
68819,
},
["Well of Souls"] = {
68820,
68853,
68854,
68863,
158798,
182149,
195092,
206507,
206939,
208536,
208803,
227719,
296956,
296961,
1250543,
1250544,
1250545,
1250969,
1250980,
1251600,
},
["Chain Reaction"] = {
68821,
195418,
195419,
278309,
278310,
},
["Cue from Rocket to Player"] = {
68822,
},
["Cue from Player to Raptors"] = {
68823,
},
["Orc Scout: Threat"] = {
68830,
},
["Soulguard Channel Beam02"] = {
68834,
},
["Unstable Searing Totem"] = {
68835,
},
["Cancel Player Vehicle Aura"] = {
68836,
},
["Soul Channeling Impact"] = {
68837,
},
["Warchief's Revenge: Rope Ladder A - Cover"] = {
68838,
},
["Corrupt Soul"] = {
68839,
200674,
296295,
387121,
387130,
392269,
392305,
},
["Warchief's Revenge: Rope Ladder B - Cover"] = {
68840,
},
["Throw Cologne"] = {
68841,
},
["Unstable Elemental Unleashed!"] = {
68842,
68880,
68901,
68919,
},
["Unstable Fire Retribution"] = {
68843,
},
["Periodically Play Attack Anim"] = {
68845,
},
["Draw Corrupted Soul"] = {
68846,
},
["Unstable Fire Nova"] = {
68847,
},
["Knockdown Stun"] = {
68848,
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
["Gruntling Postman"] = {
68850,
},
["Gruntling Shop"] = {
68851,
},
["Well of Souls Soul Visual"] = {
68855,
126262,
200521,
},
["Summon Mini Elemental - Fire"] = {
68856,
},
["Well of Souls Periodic Visual Effect"] = {
68857,
68859,
68860,
200522,
200523,
200524,
},
["Purple Banish Visual"] = {
68862,
},
["Restitching"] = {
68864,
},
["Light this candle"] = {
68865,
},
["Soulstorm"] = {
68870,
68872,
68886,
68896,
68897,
68898,
68904,
68905,
68906,
68907,
68921,
68925,
69008,
330716,
330720,
341913,
341914,
357986,
357987,
1303552,
1303554,
1303555,
},
["Wailing Souls"] = {
68871,
68873,
68875,
68876,
68899,
68912,
236072,
236075,
242609,
},
["Unstable Healing Stream Totem"] = {
68874,
},
["Summon Mini Elemental - Air"] = {
68877,
},
["Summon Mini Elemental - Water"] = {
68878,
},
["Unstable Water Retribution"] = {
68879,
},
["Unstable Water Nova"] = {
68881,
},
["Silence Fool"] = {
68884,
},
["Pity the Fool"] = {
68885,
},
["Summon Night Elf Mohawk"] = {
68887,
},
["Unstable Stoneskin Totem"] = {
68891,
},
["Maximum Mohawk"] = {
68892,
},
["Summon Mini Elemental - Earth"] = {
68894,
},
["Unstable Earth Retribution"] = {
68900,
},
["Unstable Earth Nova"] = {
68902,
},
["Round Up Horse"] = {
68903,
},
["Rope in Horse"] = {
68908,
},
["Unstable Wrath of Air Totem"] = {
68910,
},
["Summon Gurgll"] = {
68911,
},
["Unstable Air Retribution"] = {
68915,
},
["Mountain Horse Dummy"] = {
68916,
},
["Mountain Horse Credit"] = {
68917,
},
["Forcecast Player to Taunt Bulldozer"] = {
68918,
},
["Capturing The Unknown: See Invis Area Master"] = {
68920,
},
["Unstable Air Nova"] = {
68922,
},
["Anger the Dozer"] = {
68923,
},
["Druid Morph"] = {
68929,
},
["Brood of Onyxia"] = {
68930,
},
["Druid Morph Periodic Trigger"] = {
68931,
68977,
},
["Wrath of Air Totem"] = {
68933,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 1"] = {
68935,
},
["Capturing The Unknown: Remove See Invis 2"] = {
68936,
},
["Capturing The Unknown: Remove See Invis 4"] = {
68937,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Cover"] = {
68938,
},
["Unleashed Souls"] = {
68939,
68967,
68979,
},
["Rope Channel"] = {
68940,
108102,
},
["Capturing The Unknown: Remove See Invis 3"] = {
68943,
},
["Bulldozer Exorcism Kill Credit"] = {
68944,
},
["Return to Camp"] = {
68945,
312372,
},
["Irresistible Cologne"] = {
68946,
68947,
},
["Irresistible Cologne Spray"] = {
68948,
},
["Cataclysm Forcecast"] = {
68954,
},
["Unstable Reaction"] = {
68957,
461763,
461766,
},
["Ignite Weapon"] = {
68959,
68960,
124086,
124090,
},
["[DND] Lingering Fumes Targetting (starter)"] = {
68965,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny"] = {
68966,
},
["Summon Lair Guard"] = {
68968,
},
["Argent Tournament Alliance Event Counter"] = {
68971,
},
["To The Cliffs: Quest Accept"] = {
68973,
},
["Riding Bastia"] = {
68974,
73531,
},
["Viciousness"] = {
68975,
},
["Aberration"] = {
68976,
},
["Flayer"] = {
68978,
},
["Remorseless Winter"] = {
68981,
68983,
69780,
69781,
72259,
163326,
163327,
184637,
184639,
196770,
196771,
211793,
283559,
283560,
283561,
284349,
284352,
316794,
362542,
362543,
362545,
391934,
391946,
417338,
417350,
417411,
417416,
417419,
459189,
459190,
459191,
1233152,
1240264,
1240265,
1240266,
1243159,
},
["Phantom Blast"] = {
68982,
},
["Summon Arcane Construct"] = {
68990,
109367,
220981,
223651,
},
["Darkflight"] = {
68992,
279042,
},
["Unstable Lightwell"] = {
68993,
},
["Flayed Alive"] = {
68995,
84560,
},
["Two Forms"] = {
68996,
},
["Arcane Chaos"] = {
68998,
371688,
384249,
398939,
398940,
398977,
406854,
406858,
406859,
406860,
406862,
406864,
406865,
},
["Argent Tournament Horde Event Counter"] = {
69000,
},
["Onyxian Whelpling"] = {
69002,
69004,
69005,
69006,
},
["[DND] Argent Tournament - Event Controller - Alliance"] = {
69003,
},
["[DND] Argent Tournament - Event Controller - Horde"] = {
69007,
},
["Explosive Barrage"] = {
69009,
69011,
69012,
69015,
69019,
69263,
79567,
79655,
432332,
432333,
432334,
432419,
433361,
1252410,
},
["Near Death!"] = {
69010,
},
["Don't Go Into The Light!: Quest Complete"] = {
69013,
},
["Corpse Teleport"] = {
69016,
},
["Exploding Orb"] = {
69017,
},
["Don't Go Into The Light!: Summon Doc Zapnozzle"] = {
69018,
},
["Mighty Kick"] = {
69021,
},
["Jumper Cables"] = {
69022,
},
["Mirrored Soul"] = {
69023,
69034,
69048,
69051,
},
["Toxic Waste"] = {
69024,
70274,
83019,
315900,
315904,
316247,
316249,
316252,
316253,
},
["Eye of Frost Beam Dummy 02"] = {
69025,
},
["Eye of Frost Beam Dummy 03"] = {
69026,
},
["Pursuit Confusion"] = {
69029,
},
["Val'kyr Target Search"] = {
69030,
},
["Eye of Frost Beam Aura 01"] = {
69032,
},
["Eye of Frost Beam Aura 02"] = {
69033,
},
["Eye of Frost Beam Aura 03"] = {
69036,
},
["Summon Val'kyr"] = {
69037,
71843,
71844,
84162,
198179,
198526,
198527,
198528,
198530,
274599,
355051,
459155,
459156,
459157,
459179,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny B"] = {
69038,
},
["[DND] Holiday - Love is in the Air Boss - Bunny Lockdown"] = {
69039,
},
["Don't Go Into The Light!: Initial Placement Teleport"] = {
69040,
},
["Rocket Barrage"] = {
69041,
72587,
81529,
84763,
87226,
121961,
153251,
153253,
176624,
188719,
197016,
197017,
212772,
223431,
223432,
271731,
271732,
271734,
271737,
271763,
280154,
294103,
294111,
294112,
294128,
301517,
301526,
301532,
301549,
301550,
466421,
466434,
466437,
466438,
470977,
470978,
472867,
473277,
473279,
473550,
473553,
473556,
473557,
473558,
474052,
474064,
1216113,
1216416,
1216417,
1216455,
1216460,
1216525,
1216526,
1216531,
1216661,
1220490,
1286917,
},
["Time is Money"] = {
69042,
1225537,
1225540,
1225542,
},
["Don't Go Into The Light!: Despawn Doc Zapnozzle"] = {
69043,
},
["Best Deals Anywhere"] = {
69044,
},
["Better Living Through Chemistry"] = {
69045,
},
["Pack Hobgoblin"] = {
69046,
77534,
},
["Ambassador Disguise"] = {
69054,
},
["Bone Slice"] = {
69055,
85736,
},
["Shroud of Runes"] = {
69056,
},
["Bone Spike Graveyard"] = {
69057,
73142,
165842,
273088,
273089,
273090,
},
["Shadowfrost Bolt"] = {
69058,
1294811,
1294815,
},
["Friend of the Blackmaw"] = {
69059,
},
["Cancel Friend Aura"] = {
69064,
},
["Impaled"] = {
69065,
156743,
166765,
175020,
262285,
282772,
283073,
294571,
350940,
384260,
436348,
445864,
449857,
450172,
451572,
1253879,
1265842,
1266621,
},
["Shield of Bones"] = {
69069,
69642,
91629,
91631,
140524,
140525,
},
["Bone Storm"] = {
69075,
69076,
170775,
306141,
306513,
329865,
1256874,
1256876,
},
["Phase - Quest Zone-Specific 09"] = {
69077,
},
["Phase - Quest Zone-Specific 10"] = {
69078,
},
["Meet Me Up Top: Summon The Warchief"] = {
69079,
},
["Bone Volley"] = {
69080,
96871,
96874,
96875,
},
["Precious Cargo: Force Cast from Gyrochoppa"] = {
69081,
},
["Essence of Ice Removal"] = {
69084,
},
["Don't Go Into The Light!: Force Cast from Doc to Character"] = {
69085,
},
["Don't Go Into The Light!: Dummy from Character to Geargrinder Fajardo"] = {
69086,
},
["Ice Sphere"] = {
69090,
},
["Ice Pulse"] = {
69091,
69092,
69099,
},
["Toss Keg"] = {
69094,
},
["[DND] Argent Tournament - Event Controller Tirion - Alliance"] = {
69095,
},
["[DND] Argent Tournament - Event Controller Tirion - Horde"] = {
69096,
},
["[DND] Love is in the Air Boss Register Aggro"] = {
69097,
},
["[DND] Love is in the Air Boss Remove Aggro"] = {
69098,
},
["[DND] Love is in the Air Boss Trigger Add Spawn"] = {
69101,
},
["Summon Ice Sphere"] = {
69103,
69104,
},
["Soul Horror Visual"] = {
69105,
69663,
},
["Killing Spree Aura"] = {
69106,
77546,
},
["Killing Spree Invis Aura"] = {
69107,
},
["Ice Burst"] = {
69108,
},
["Ice Burst Target Search"] = {
69109,
69110,
},
["Greymane's Rescued Watchman Drown"] = {
69112,
},
["Flame Burst Trigger"] = {
69114,
},
["Idle .25 sec - Explode"] = {
69118,
},
["Idle .75 sec - Explode"] = {
69119,
69302,
},
["Idle 1 sec - Explode"] = {
69120,
71428,
},
["Idle .5 sec - Explode"] = {
69122,
69301,
},
["Seeping Darkness"] = {
69124,
},
["Gaseous Blight"] = {
69125,
69126,
69152,
69154,
69157,
69159,
69161,
69162,
69163,
69164,
},
["Chill of the Throne"] = {
69127,
},
["Blasted"] = {
69129,
173032,
193219,
},
["Soul Sickness"] = {
69131,
},
["Lethargy"] = {
69133,
81075,
138949,
181494,
181495,
243398,
248320,
265427,
287825,
326868,
},
["Twilight Barrier"] = {
69135,
1237105,
1252788,
1266578,
1287957,
},
["Spiteful Apparition Visual"] = {
69136,
69658,
},
["See Quest Invis 2"] = {
69141,
69948,
73148,
75344,
77640,
77652,
77668,
78039,
79772,
81803,
82272,
83306,
83823,
83882,
84909,
85015,
87403,
88474,
88585,
89011,
92431,
92897,
94554,
97742,
98537,
98728,
99151,
100710,
102870,
103796,
103980,
104028,
104564,
105026,
106109,
106114,
106244,
106394,
106858,
107497,
108822,
108931,
110026,
113392,
127447,
165879,
196902,
},
["Summon Malicion"] = {
69143,
},
["Lightning Channeling"] = {
69149,
71043,
74742,
82872,
220594,
237593,
},
["Frost Breath Aura"] = {
69150,
},
["Forceful Smash"] = {
69155,
},
["Inhale Blight"] = {
69165,
},
["Inhaled Blight"] = {
69166,
},
["Unholy Power"] = {
69167,
93686,
93730,
1250742,
},
["Frost Burst Aura"] = {
69170,
},
["Low Plague Blight Visual Cancel"] = {
69171,
},
["Overlord's Brand"] = {
69172,
69189,
69190,
},
["Reflection Window Beam Visual"] = {
69174,
},
["Tighten Cord 01"] = {
69177,
},
["Summon Kalecgos"] = {
69178,
98069,
98435,
98573,
99884,
},
["Ice Spikes"] = {
69184,
76876,
132980,
141416,
},
["Grappling Gun"] = {
69185,
181349,
181351,
181364,
181369,
181453,
182292,
182293,
182295,
182297,
182298,
182467,
182469,
182470,
182471,
182478,
182487,
182488,
182489,
182490,
182491,
182492,
182546,
182547,
182548,
182549,
182550,
182551,
182648,
182649,
182650,
182651,
182652,
182653,
182941,
182943,
183015,
215225,
215226,
215227,
215228,
232931,
324297,
324298,
347339,
},
["Curling Black Cord"] = {
69186,
},
["Frost Spiked Armor"] = {
69187,
},
["I am a Spear"] = {
69191,
},
["Rocket Burst"] = {
69192,
},
["Force Player to Tighten Grapple Cable"] = {
69194,
},
["Pungent Blight"] = {
69195,
},
["In Stocks"] = {
69196,
143975,
163149,
},
["Raging Spirit Visual"] = {
69197,
69198,
},
["Ice Spikes Trigger"] = {
69199,
},
["Raging Spirit"] = {
69200,
69201,
},
["Cryomatic 16 Freeze Lens"] = {
69202,
69230,
},
["Sleepy Pet"] = {
69204,
69205,
79328,
184620,
},
["Rappel Up Building"] = {
69213,
69214,
69215,
},
["[DND] Holdiay - Love is in the Air - Boss - Table Appear"] = {
69216,
},
["Unlocking Twilight Cage"] = {
69217,
},
["[DND] Holiday - Love is in the Air - Summon Table"] = {
69218,
},
["Twilight Prisoner: Dummy from Player"] = {
69219,
},
["Twilight Prisoner: Force Cast from Cage"] = {
69220,
},
["Summon Reflections"] = {
69223,
},
["Force Player to Tower 01"] = {
69224,
},
["Force Player to Tower 02"] = {
69225,
},
["Force Player to Tower 03"] = {
69226,
},
["Icy Blast"] = {
69232,
69233,
69238,
71376,
71377,
71380,
160085,
160089,
160090,
1271074,
},
["Thrall Vision Aura 00"] = {
69236,
},
["Vile Gas"] = {
69240,
69244,
69248,
71307,
72270,
72272,
72274,
72276,
212338,
282161,
318913,
318919,
323750,
},
["Soul Shriek"] = {
69242,
},
["Create Mohawk Grenade"] = {
69243,
},
["Hoarfrost"] = {
69245,
69246,
312839,
},
["Thrall Vision Teleport"] = {
69247,
},
["Tighten Cord 02"] = {
69249,
},
["Force Player to Launch Grapple Sequence"] = {
69250,
},
["Curse of the Worgen Master"] = {
69251,
},
["Frost Explosion"] = {
69252,
153618,
},
["Summon Sparkles"] = {
69253,
},
["Carriage Ride"] = {
69254,
317513,
},
["Summon Swift Mountain Horse"] = {
69255,
},
["Forcecast Summon Swift Mountain Horse"] = {
69256,
},
["Gilneas Test Telescope"] = {
69257,
},
["Forcecast Gilneas Telescope"] = {
69258,
},
["Thrall Vision Aura 02"] = {
69259,
},
["Thrall Vision Aura 01"] = {
69260,
},
["Forceitem Military Supplies"] = {
69261,
},
["Military Supplies Cover"] = {
69262,
},
["Arm Explosives"] = {
69265,
},
["Summon Vision Vehicle"] = {
69266,
77379,
},
["Force Master Ride Bunny"] = {
69267,
77418,
},
["Strip Vision Auras"] = {
69268,
77405,
},
["Language Goblin"] = {
69269,
},
["Language Gilnean"] = {
69270,
},
["Thrall Vision Teleport Return"] = {
69271,
},
["Ready Parachute"] = {
69272,
},
["Mark of Rimefang"] = {
69275,
},
["Gas Spore"] = {
69278,
69279,
},
["Mortar Round"] = {
69280,
},
["Mortar Impact"] = {
69281,
},
["Geronimo!"] = {
69282,
},
["Don't Go Into The Light!: Master"] = {
69283,
},
["Invisible Beam"] = {
69289,
86341,
86424,
86822,
91553,
93476,
},
["Blighted Spores"] = {
69290,
},
["Inoculated"] = {
69291,
81227,
403021,
},
["Player AI Cast Beam"] = {
69292,
},
["Jump from Tower"] = {
69295,
},
["Invasion Camera"] = {
69296,
69297,
},
["Cancel Resistant to Blight"] = {
69298,
},
["Frozen Prison Shatter"] = {
69299,
},
["Make Lucius Vulnerable"] = {
69300,
},
["Master Send Event 01"] = {
69306,
},
["Send Event 01"] = {
69307,
},
["Summon Grit"] = {
69309,
69598,
88384,
},
["Gob Squad Flare"] = {
69310,
},
["Summon Patch"] = {
69311,
69596,
88382,
},
["Summon Newt"] = {
69312,
69597,
88383,
156846,
245677,
},
["Summon Volt"] = {
69313,
69595,
88380,
},
["Summon Ticker"] = {
69314,
69594,
88381,
157191,
245931,
},
["Die in a Fire"] = {
69315,
},
["Grit: Rifle Ready"] = {
69317,
88397,
},
["Grit: Rifle Unready"] = {
69318,
88396,
},
["Health to Half"] = {
69319,
},
["Patch: Rifle Ready"] = {
69320,
88390,
},
["Patch: Rifle Unready"] = {
69321,
88389,
},
["Gob Squad: Rifle Hold"] = {
69322,
88403,
},
["Gob Squad: Rifle Unready"] = {
69323,
88402,
},
["Spirit Form"] = {
69324,
96568,
96642,
180665,
180822,
349869,
352446,
352749,
353232,
355708,
355789,
360799,
360907,
},
["Lay Waste"] = {
69325,
69326,
371034,
},
["Mounting"] = {
69328,
75935,
75943,
294913,
312098,
363912,
368518,
369169,
},
["Flying a Wind Rider"] = {
69329,
},
["Master Send Event 02"] = {
69331,
},
["Send Event 02"] = {
69332,
},
["Send Event 03"] = {
69333,
},
["Send Event 04"] = {
69334,
},
["Send Event 05"] = {
69335,
},
["Gob Squad Spell Override"] = {
69336,
},
["Master Send Event 03"] = {
69337,
},
["Master Send Event 04"] = {
69338,
},
["Master Send Event 05"] = {
69339,
},
["Summon Eagle Spirit"] = {
69340,
},
["Love Boat"] = {
69341,
227150,
227155,
394194,
},
["Send Event 06"] = {
69343,
},
["Master Send Event 06"] = {
69344,
},
["Thrall Channel"] = {
69345,
},
["Random Idle Trigger"] = {
69346,
88387,
},
["Necromantic Power"] = {
69347,
69753,
},
["\"Go For Cover\" Trigger"] = {
69348,
88400,
},
["\"Fall In\" Trigger"] = {
69349,
88404,
},
["Romantic"] = {
69352,
},
["Taking Cover!"] = {
69353,
88379,
},
["Focus Fire!"] = {
69354,
88843,
},
["Holding a Bomb"] = {
69356,
},
["Bomb Toss"] = {
69367,
69435,
180034,
180035,
180037,
180094,
184542,
184745,
184746,
194441,
274201,
282710,
465750,
1250502,
},
["Azsharite Grenade"] = {
69368,
88408,
},
["Love Boat Summon"] = {
69371,
70846,
70863,
},
["Path Picker"] = {
69372,
},
["Lob Fire"] = {
69375,
88392,
},
["Smoke Pellet"] = {
69376,
88385,
},
["Blessing of Forgotten Kings"] = {
69378,
72586,
},
["Random Agro Trigger"] = {
69379,
88388,
},
["Ticker Bomb Event Trigger"] = {
69380,
},
["Light's Favor"] = {
69382,
166781,
},
["Dark Hunger"] = {
69383,
69384,
217138,
},
["Runescroll of Fortitude"] = {
69385,
},
["Drums of Forgotten Kings"] = {
69386,
},
["Drums of the Wild"] = {
69388,
78164,
},
["Summon Wolf Spirit"] = {
69390,
},
["Dark Blessing"] = {
69391,
76061,
150244,
150265,
},
["Tentacle vs. Grembul"] = {
69394,
},
["Onyxian Drake"] = {
69395,
},
["Ride Tentacle A"] = {
69396,
},
["Soul Rip"] = {
69397,
69398,
190670,
220893,
410598,
410615,
410616,
},
["Incinerating Blast"] = {
69401,
69402,
70174,
70175,
202290,
233220,
254256,
270370,
423467,
},
["Ride Tentacle B"] = {
69407,
},
["Tentacle vs. Belindah"] = {
69408,
},
["Soul Reaper"] = {
69409,
69410,
154514,
343294,
343295,
362771,
362772,
362773,
362774,
362775,
362777,
448229,
459495,
459496,
469180,
1241521,
},
["Summon Naga Attacker"] = {
69411,
},
["Abyssal Shatter"] = {
69412,
1246803,
},
["Strangulating"] = {
69413,
70569,
},
["Tentacle Knockback"] = {
69414,
84566,
},
["Tentacle Slam"] = {
69415,
228731,
231295,
231296,
231298,
267364,
267382,
267385,
271487,
271491,
271596,
277249,
303831,
303832,
304076,
304077,
304079,
304083,
313363,
341839,
343435,
406057,
406058,
456879,
456880,
456884,
1213426,
1213427,
1227280,
1227621,
1243723,
},
["Exploding Runestone"] = {
69417,
392393,
},
["Runestone Remains Aura"] = {
69418,
},
["Summon Reinforced Thunderstrike"] = {
69419,
},
["Spitelash Runestone Credit"] = {
69432,
},
["Ride Forsaekn Catapult"] = {
69434,
},
["Heart of Arkkoroc"] = {
69437,
},
["Sample Satisfaction"] = {
69438,
},
["Carry Heart of Arkkoroc Cancel"] = {
69440,
},
["Perfume Spritz"] = {
69445,
},
["Core Hound Pup"] = {
69452,
},
["Soothe Earth Spirit"] = {
69453,
},
["Subjugation"] = {
69456,
77653,
248040,
254731,
1239762,
1255671,
1255672,
},
["Player Cast Tentacle Summon"] = {
69457,
},
["Summon Tentacle"] = {
69459,
104972,
105535,
},
["Player Ride Tentacle"] = {
69460,
},
["Create Impaling Spine"] = {
69465,
},
["Heat Drain"] = {
69470,
69471,
},
["Impaling Spine Impact"] = {
69481,
},
["Dark Reckoning"] = {
69482,
69483,
},
["Phase - Quest Zone-Specific 11"] = {
69484,
},
["Phase - Quest Zone-Specific 12"] = {
69485,
},
["Phase - Quest Zone-Specific 13"] = {
69486,
},
["Overheat"] = {
69487,
69488,
86633,
218228,
218229,
412636,
},
["Chocolate Sample"] = {
69489,
},
["Aura of Darkness"] = {
69490,
69491,
71110,
93717,
93718,
93719,
},
["Cosmetic - Billowing Smoke Cloud"] = {
69494,
},
["Charm Collector"] = {
69510,
},
["Lucky Charm"] = {
69511,
},
["Loaned Flying Mound Linked Aura (DND)"] = {
69512,
},
["Final Confrontation: Out of Bounds Exit Controller"] = {
69513,
},
["Summon Undead"] = {
69516,
},
["Tentacle Entry Spell"] = {
69518,
},
["Saronite"] = {
69521,
},
["Summon Submerge Bunny"] = {
69522,
},
["Ride Submerge Bunny"] = {
69523,
},
["Submerge Bunny Phase - Alliance"] = {
69524,
},
["Empowered Shadow Bolt"] = {
69528,
},
["Grom's Blood Elf Tribute"] = {
69530,
},
["Create Lovely Charm Bracelet"] = {
69531,
},
["Uther's Draenei Tribute"] = {
69533,
},
["Summon mount"] = {
69534,
},
["Gryphon Hatchling"] = {
69535,
},
["Wind Rider Cub"] = {
69536,
},
["Small Ooze Combine"] = {
69537,
69538,
},
["Zipao Tiger"] = {
69539,
},
["Summon Large Ooze"] = {
69540,
},
["Pandaren Monk"] = {
69541,
69800,
},
["Trigger Throw Pants"] = {
69542,
},
["Trigger Throw Shirt"] = {
69543,
},
["Trigger Throw Unmentionables"] = {
69544,
},
["Man Down Trigger"] = {
69546,
},
["Trigger Throw Water"] = {
69548,
},
["Teleport to Master"] = {
69550,
88378,
},
["Teleport to Master (Min Range)"] = {
69551,
},
["Large Ooze Combine"] = {
69552,
69553,
},
["Gob Squad Master Heartbeat"] = {
69555,
88401,
},
["Despawn Trigger"] = {
69556,
88406,
128058,
},
["Despawn Trigger from Master"] = {
69557,
88405,
},
["Unstable Ooze"] = {
69558,
},
["Cologne Spritz"] = {
69563,
},
["Shovelled!"] = {
69572,
},
["Arcing Slice"] = {
69579,
},
["Pustulant Flesh"] = {
69581,
198547,
},
["Teleport to Valormok"] = {
69588,
},
["Summon Andorel's Image"] = {
69589,
},
["Force Player to Summon Andorel"] = {
69590,
},
["Hurl Spear"] = {
69592,
71466,
99978,
100002,
100031,
116685,
215194,
215195,
255309,
255310,
255311,
447266,
447270,
447272,
1214509,
},
["Toss Shirt"] = {
69593,
},
["Increase Spell Dam 222"] = {
69599,
},
["Toss Pants"] = {
69600,
},
["Toss Unmentionables"] = {
69601,
},
["Frozen Position"] = {
69609,
},
["Large Ooze Buff Combine"] = {
69610,
69611,
69617,
},
["Surface to Surface Detonation"] = {
69612,
},
["Toss Water"] = {
69614,
},
["Bombing Explosion"] = {
69618,
196034,
},
["Boulder Crash"] = {
69620,
},
["Goblin Shatter Cue"] = {
69621,
},
["Player Voluntarily Ejects From Craft"] = {
69623,
},
["Summon Airborne Priest"] = {
69624,
},
["Taste of Blood"] = {
69634,
73858,
213738,
372011,
372012,
},
["Fire Extinguisher Aura"] = {
69635,
},
["Raging Ghoul Spawn"] = {
69636,
},
["Risen Witch Doctor Spawn"] = {
69639,
},
["Gryphon/Wyvern Pet - Mounting Check Aura"] = {
69641,
368791,
1310138,
1310261,
1310294,
},
["Unstable Ooze Trigger"] = {
69644,
},
["Desperate Resolve"] = {
69647,
},
["Claim Beach Side Real Estate"] = {
69648,
},
["Water Splash (Self)"] = {
69657,
188229,
},
["Evocation (Visual Only)"] = {
69659,
377714,
},
["Burning Pitch"] = {
69660,
70374,
70383,
70397,
70403,
71030,
71335,
71339,
122259,
148181,
148184,
148208,
155426,
191678,
191684,
191687,
205420,
206280,
206281,
206307,
206350,
206376,
215944,
215985,
266279,
266280,
266281,
377824,
377825,
1259257,
},
["Force Player to Summon Labgoblin"] = {
69661,
},
["Aquanos Laundry"] = {
69664,
377715,
},
["Sunreaver Disguise"] = {
69672,
70973,
70974,
},
["Silver Covenant Disguise"] = {
69673,
70971,
70972,
},
["Mutated Infection"] = {
69674,
69706,
70003,
70004,
70005,
70006,
70090,
},
["Cosmetic - Alpha State 50%"] = {
69676,
},
["Lil' K.T."] = {
69677,
},
["Rocket Artillery"] = {
69678,
69679,
70609,
71371,
},
["Lil' Frost Blast"] = {
69681,
},
["Lil' K.T. Focus"] = {
69682,
},
["Lil' K.T. Passive"] = {
69683,
},
["Phase Shift 1: Forlorn Ridge"] = {
69684,
},
["Forcecast Phase Shift 1: Forlorn Ridge"] = {
69685,
},
["Babysitting Raptors"] = {
69704,
},
["Below Zero"] = {
69705,
},
["Unleash the Raptor"] = {
69707,
},
["Increase Spell Dam 250"] = {
69709,
},
["Mulgore Quilboar Cage Invisibility Cancel"] = {
69721,
},
["Create Ancient Dragonforged Blades"] = {
69722,
},
["Lich Pet Aura OnKill"] = {
69731,
},
["Lich Pet Aura"] = {
69732,
},
["Cauterizing Heal"] = {
69733,
69734,
284973,
285026,
405116,
},
["Lich Pet OnSummon"] = {
69735,
},
["Lich Pet Aura Remove"] = {
69736,
},
["Shiny Shard of the Scale - Equip Effect"] = {
69739,
},
["SFG"] = {
69743,
},
["Stealth Field Generator"] = {
69744,
135158,
},
["General Trigger 2 to Vehicle"] = {
69745,
},
["General Trigger 1 From Passenger 2"] = {
69748,
},
["Shiny Shard of the Scale Heal Targeter"] = {
69749,
},
["Weak Radiating Ooze"] = {
69750,
69751,
},
["See Quest Invis 3"] = {
69752,
69915,
73205,
75334,
77669,
77698,
77933,
78040,
82335,
83906,
85077,
88514,
88653,
88703,
90907,
92479,
92901,
97743,
100467,
100711,
102871,
103797,
104161,
104565,
105095,
105110,
106110,
106278,
106622,
107833,
108823,
110052,
113700,
127450,
173258,
},
["Purified Shard of the Scale Heal Targeter"] = {
69754,
},
["Purified Shard of the Scale - Equip Effect"] = {
69755,
},
["War Harness"] = {
69756,
146989,
190732,
193918,
244142,
},
["Sons of Hodir Commendation Badge"] = {
69757,
},
["Radiating Ooze"] = {
69760,
69761,
},
["Unchained Magic"] = {
69762,
},
["Stun Break"] = {
69763,
69764,
69765,
70200,
},
["Summon Ice Wall"] = {
69767,
69768,
},
["Create Perpetual Purple Firework"] = {
69773,
},
["Create Carved Ogre Idol"] = {
69777,
},
["Ooze Flood"] = {
69782,
69783,
69785,
69788,
69789,
69796,
69797,
69798,
69799,
69801,
69802,
},
["Destroy Wall"] = {
69784,
70224,
70225,
137517,
},
["Southern Rocketway Exchange to Goblin City Taxi Spell"] = {
69791,
},
["Force Player Ride Submerge Bunny"] = {
69792,
},
["Force Cast Ride Gyrocopter"] = {
69793,
},
["Summon Gyrocopter"] = {
69794,
92676,
93054,
157260,
157876,
276249,
277238,
280606,
299855,
383484,
383741,
},
["Ooze Flood Trigger"] = {
69795,
},
["Twilight Dragon Trigger"] = {
69803,
},
["Forcecast Twilight Dragon Trigger"] = {
69804,
},
["Skybreaker Battle Standard"] = {
69808,
},
["Kor'kron Battle Standard"] = {
69809,
141394,
},
["Summon Skybreaker Battle Standard"] = {
69810,
},
["Summon Kor'kron Battle Standard"] = {
69811,
},
["Death?"] = {
69812,
},
["Gas Fighter: Gas Stream"] = {
69813,
},
["Forcecast Fall to Death Port"] = {
69814,
},
["Summon Raging Ghoul"] = {
69817,
69818,
},
["Summon Sunwalker Kodo"] = {
69820,
},
["Gas Fighter: Gas Hose"] = {
69821,
},
["Cancel Fake Death"] = {
69825,
},
["Summon Great Sunwalker Kodo"] = {
69826,
},
["Grimtotem Ambush!"] = {
69827,
69834,
},
["Halls of Reflection Clone"] = {
69828,
69837,
},
["Unstable Ooze Explosion"] = {
69832,
69833,
69839,
},
["Summon Lumbering Abomination"] = {
69835,
},
["Summon Risen Witch Doctor"] = {
69836,
},
["Re-forge Quel'Delar"] = {
69838,
},
["Unstable Ooze Explosion Summon"] = {
69840,
},
["Frostfire Breath"] = {
69841,
150101,
150102,
284911,
},
["Halls of Reflection Targeting"] = {
69843,
},
["Vertex Color Bright Red"] = {
69844,
},
["Club"] = {
69851,
115028,
257088,
},
["Kalecgos to Kalec Transform"] = {
69852,
234026,
},
["Malicion Kill Credit"] = {
69853,
},
["Summon Swamp Crocolisk"] = {
69854,
},
["Heal Wounded Mountaineer"] = {
69855,
},
["Taunt Arthas"] = {
69857,
},
["Koroth's Banner Swiped"] = {
69858,
},
["Crucible of Souls Visual"] = {
69859,
},
["Halls of Reflection Ghost Visual"] = {
69861,
},
["Shadow Bait"] = {
69862,
},
["Under the Looming Shadow"] = {
69863,
},
["Barrens Bloom"] = {
69867,
},
["Ride Vehicle [TEST]"] = {
69870,
},
["Plague Stream"] = {
69871,
},
["Forcecast Shadow Summoning"] = {
69872,
},
["Cosmetic - Combat Attack 1H (Impact)"] = {
69873,
},
["Reclaimed"] = {
69874,
},
["Warbringer NPC Appearance - Orgrimmar"] = {
69875,
},
["Greater Invis"] = {
69876,
69918,
},
["Alliance Brigadier General Transform (Stormwind)"] = {
69877,
},
["Summon Vine"] = {
69878,
154810,
},
["Summon Weeping Soul Missile"] = {
69881,
},
["Consume Shadow"] = {
69883,
},
["Consume Shadow Aura"] = {
69884,
},
["Enervated"] = {
69885,
346361,
1221402,
},
["Jump to Unit"] = {
69886,
82435,
},
["Cancel Frost Credit Application"] = {
69888,
},
["Copy Weapon (No Threat)"] = {
69891,
69893,
153698,
},
["Copy Off-hand Weapon (No Threat)"] = {
69892,
},
["Copy Offhand Weapon (No Threat)"] = {
69896,
},
["Throw Priceless Artifact"] = {
69897,
104959,
201175,
201176,
434659,
434661,
434662,
},
["Spell Reflect"] = {
69901,
},
["Arcane Chain Channel"] = {
69907,
},
["Suicide (No Log) - Halls of Reflection"] = {
69908,
},
["Temper Quel'Delar"] = {
69922,
},
["Nonsense Trigger"] = {
69928,
88391,
},
["Spirit Stream"] = {
69929,
},
["Baleful Strike"] = {
69933,
},
["Forcecast Nonsense Trigger"] = {
69935,
},
["Mirror Image Visual"] = {
69940,
},
["Phase Normal + Dungeon Encounter 1"] = {
69942,
108333,
},
["Forcecast Summon Gurgll"] = {
69943,
},
["Create Gob Squad Flare"] = {
69944,
},
["Forcecast Gob Squad Flare"] = {
69945,
},
["Summon Military Gyrocopter"] = {
69946,
},
["Summon Basalt Rockling"] = {
69947,
},
["\"VICTORY\" Perfume"] = {
70233,
},
["Forcecast Ruins of Nordressa Invs Update"] = {
69950,
},
["Arcane Assistant Heartbeat"] = {
69951,
},
["See Tower Portal"] = {
69952,
93380,
},
["Tower Portal"] = {
69953,
},
["Open Mage Portal"] = {
69954,
168623,
196603,
},
["Despawn Weeking Souls"] = {
69955,
},
["Return Tempered Quel'Delar"] = {
69956,
},
["Glyph of Scourge Strike"] = {
69961,
},
["Summon Evil Quel'Delar"] = {
69966,
},
["Necessary Roughness: Summon Steamwheedle Shark 000"] = {
69971,
},
["Necessary Roughness: Summon Steamwheedle Shark 001"] = {
69976,
},
["Necessary Roughness: Summon Steamwheedle Shark 002"] = {
69977,
},
["Necessary Roughness: Summon Steamwheedle Shark 003"] = {
69978,
},
["Necessary Roughness: Summon Steamwheedle Shark 004"] = {
69979,
},
["Necessary Roughness: Summon Steamwheedle Shark 005"] = {
69980,
},
["Necessary Roughness: Summon Steamwheedle Shark 006"] = {
69981,
},
["Necessary Roughness: Summon Steamwheedle Shark 007"] = {
69982,
},
["Necessary Roughness: Despawn Summoned Steamwheedle Sharks"] = {
69987,
},
["Fourth and Goal: Deathwing Sound 4"] = {
69988,
},
["Necessary Roughness: On Quest Aura"] = {
69990,
},
["Trolling for Information: Troll Trigger Aura"] = {
69991,
},
["Throw Footbomb"] = {
69992,
69993,
},
["Brilliance"] = {
69994,
429007,
444109,
453445,
},
["Trolling for Information: Frostmane Soothsayer Speech Trigger"] = {
69995,
},
["Runescroll of Brilliance"] = {
69996,
},
["Green Abomination Hittin' Ya Proc"] = {
70001,
},
["Green Abomination Hittin' Ya Effect"] = {
70002,
},
["Soothsayer Kill Credit SE"] = {
70007,
},
["Soothsayer Kill Credit SW"] = {
70008,
},
["Soothsayer Kill Credit W"] = {
70009,
},
["Give Confiscated Arms"] = {
70011,
},
["Redeemed"] = {
70012,
290792,
},
["Quel'Delar's Compulsion"] = {
70013,
},
["Necessary Roughness: Summon Bilgewater Buccaneer"] = {
70015,
},
["Gunship Cannon Fire"] = {
70017,
70021,
70246,
110254,
110255,
},
["Scale the Hill"] = {
70018,
70019,
70020,
70024,
70025,
70026,
},
["Frost Bomb Targeting Visual"] = {
70022,
},
["Sharkblade"] = {
70027,
},
["Pack Your Bags - Quest Complete"] = {
70032,
},
["Pack Your Bags: Summon Milo's Gyrocopter"] = {
70035,
},
["Riding Milo's Gyro"] = {
70036,
},
["Grand War Harness"] = {
70038,
},
["See Coldridge Tunnel Rocks - See Quest Invis 1"] = {
70042,
},
["See Milo Geartwinge - See Quest Invis 2"] = {
70044,
},
["Milo Geartwinge Invisibility - Quest Invis 2"] = {
70045,
},
["A Trip to Ironforge - Quest Complete"] = {
70046,
},
["Follow That Gyro-Copter - Quest Start"] = {
70047,
},
["[DND] Lich Pet"] = {
70049,
70050,
},
["Kick Footbomb"] = {
70051,
70052,
},
["Revive Champion"] = {
70053,
},
["Faction ID: Horde"] = {
70056,
70059,
70060,
},
["Faction ID: Alliance"] = {
70057,
70058,
70061,
1219330,
},
["Fourth And Goal: Signal Back to Shredder"] = {
70062,
},
["Fury of Frostmourne"] = {
70063,
72350,
72351,
},
["Bramble Kill"] = {
70064,
},
["Bramblescar Growth Summon"] = {
70066,
},
["Ooze Flood Periodic Trigger"] = {
70069,
},
["Trolling for Information: Quest Complete"] = {
70071,
},
["Trolling for Information: Quest Start"] = {
70072,
},
["Spray Chemical"] = {
70074,
227376,
},
["Fourth and Goal: Summon Bilgewater Buccaneer"] = {
70075,
},
["Caress of Death"] = {
70078,
285213,
288415,
},
["Ooze Flood Periodic Trigger Cancel"] = {
70079,
},
["Fire Cyclone"] = {
70085,
87508,
237591,
428986,
},
["Fourth and Goal: Cat's Mark Aura & Invis"] = {
70086,
},
["SetHealth (100%)"] = {
70088,
},
["Undeath"] = {
70089,
444633,
444634,
},
["Fire Cyclone Effect"] = {
70091,
},
["Slave Trigger"] = {
70098,
},
["Slave Trigger Aura"] = {
70099,
},
["Slave Formation Trigger"] = {
70100,
},
["Fire Cyclone Summon"] = {
70101,
},
["Fire Cyclone Fear"] = {
70102,
},
["Teleport to Enemy Ship"] = {
70104,
},
["Phase - Quest Zone-Specific 05 - BS"] = {
70105,
},
["Chilled to the Bone"] = {
70106,
137085,
144216,
200202,
210268,
342736,
342744,
386855,
},
["Permeating Chill"] = {
70107,
70109,
370898,
381773,
431145,
},
["Acid Ground Cloud Visual (Purple)"] = {
70108,
},
["Mistress Kiss Script Effect"] = {
70110,
},
["Dusty Aura"] = {
70111,
337583,
},
["Permanent Feign Death (On Fire)"] = {
70112,
},
["Sprint - No Visual"] = {
70113,
314103,
},
["Threat (5k) - player only"] = {
70114,
79246,
},
["1% Threat Aura"] = {
70115,
74500,
79233,
},
["Icy Grip"] = {
70117,
70122,
160332,
},
["AFK Check"] = {
70119,
},
["On Skybreaker Deck"] = {
70120,
},
["On Orgrim's Hammer Deck"] = {
70121,
},
["Blistering Cold"] = {
70123,
},
["Giraffe Hunt"] = {
70124,
},
["Frost Beacon"] = {
70126,
92307,
},
["Mystic Buffet"] = {
70127,
70128,
},
["Prey Hunt"] = {
70129,
},
["Empowered Blizzard"] = {
70130,
70131,
70132,
},
["Poisoned Blade"] = {
70133,
164460,
412236,
412245,
},
["Vehicle Test"] = {
70143,
},
["Class Credit Effect"] = {
70146,
},
["Dun Morogh - Coldridge Valley - Class Credit Periodic"] = {
70147,
},
["Dun Morogh - Coldridge Valley - Class Credit Forcecast"] = {
70148,
},
["Player Opens Bristleback Cage"] = {
70149,
},
["Throw Torch (Attack 1H)"] = {
70152,
124200,
},
["Riding Battleboar"] = {
70154,
},
["Blow Horn of Challenge"] = {
70155,
},
["Summon Bristleback Arsonist"] = {
70156,
},
["Green Bottle"] = {
70158,
71630,
71702,
71826,
},
["Orange Bottle"] = {
70160,
71627,
71703,
71827,
},
["Hurl Axe"] = {
70161,
159318,
237870,
237879,
237880,
237881,
237882,
237886,
244206,
252324,
262152,
262153,
},
["MINOR DEFENSE"] = {
70163,
},
["Summon Bristleback Assault Boar"] = {
70165,
},
["Impenetrable Shield Wall"] = {
70166,
},
["Force Player to Summon Boar"] = {
70167,
},
["Vomit Spray"] = {
70169,
70176,
},
["[DND] Dustfall"] = {
70179,
},
["Friendly NPC Defensive Spell"] = {
70187,
},
["Fragrant Air Analysis"] = {
70192,
},
["Quel'Delar Phase Shift"] = {
70193,
},
["Dark Binding"] = {
70194,
139358,
183194,
274646,
289165,
289168,
329326,
329431,
1223253,
},
["[PH] Portable Hole"] = {
70195,
},
["Impaling Spear"] = {
70196,
71443,
122220,
122224,
126415,
191927,
191946,
191975,
191977,
192094,
193183,
268796,
1302943,
1302944,
1302945,
1302946,
1302948,
},
["447: Force Cast Overloaded Generator Master"] = {
70197,
},
["447: Summon Overloaded Generator"] = {
70198,
},
["Blinding Retreat"] = {
70199,
},
["Is Val'kyr"] = {
70203,
},
["Tame Boar"] = {
70214,
},
["Gaseous Bloat"] = {
70215,
70672,
},
["Tame Boar Trigger"] = {
70216,
},
["Tame Boar Stun"] = {
70217,
},
["Boar Net"] = {
70218,
},
["Melee Targeting"] = {
70219,
70222,
70294,
70295,
},
["447: Despawn Overloaded Generator"] = {
70220,
},
["Summon Razormane Boar"] = {
70221,
},
["447: Overloaded Generator Master"] = {
70223,
},
["447: Overloaded Generator Visual"] = {
70226,
},
["Empowered Blood"] = {
70227,
70232,
70304,
70320,
70711,
141484,
141504,
},
["\"Enchantress\" Perfume"] = {
70234,
},
["\"Forever\" Perfume"] = {
70235,
},
["447: Stove Leak Visual"] = {
70236,
},
["447: Force Cast Stove Leak Master"] = {
70238,
},
["447: Stove Leak Master"] = {
70239,
},
["447: Despawn Stove Leak"] = {
70240,
},
["447: Summon Stove Leak"] = {
70241,
},
["\"Bravado\" Cologne"] = {
70242,
},
["\"STALWART\" Cologne"] = {
70243,
},
["\"Wizardry\" Cologne"] = {
70244,
},
["447: Force Cast Smoldering Precast Bed Master"] = {
70245,
},
["447: Smoldering Bed Master"] = {
70247,
},
["447: Despawn Smoldering Bed"] = {
70248,
},
["447: Summon Smoldering Bed"] = {
70249,
},
["447: Smoldering Bed Visual"] = {
70250,
},
["447: Smoldering Bed Precast Master"] = {
70251,
},
["447: Summon Gasbot"] = {
70252,
},
["447: AICast Gasbot Master"] = {
70253,
},
["447: Gasbot Master"] = {
70254,
},
["447: Despawn Gasbot"] = {
70255,
},
["447: Gasbot Gas Stream"] = {
70256,
},
["447: Gasbot Explosion"] = {
70259,
},
["447: Gasbot Scriptcast to Character"] = {
70260,
},
["Validation"] = {
70261,
70364,
70505,
73301,
73328,
73329,
},
["447: Explosion + Fire"] = {
70262,
},
["Flag Capture"] = {
70263,
70365,
70506,
401576,
},
["Thalorien Dawnseeker Credit"] = {
70265,
},
["Taunt Ghoul Invaders"] = {
70266,
},
["Taunt Crypt Raiders"] = {
70267,
},
["447: Claims Adjuster Quest Invis 1"] = {
70268,
},
["Snagglebolt's Cloak"] = {
70287,
},
["Level Up Effect - Red"] = {
70288,
},
["Crown Thug Repel Trap"] = {
70289,
},
["Crown Thug Repel Call"] = {
70290,
},
["Frostblade"] = {
70291,
70305,
70306,
71323,
71325,
},
["Glacial Strike"] = {
70292,
71316,
},
["Orb Controller - Activate"] = {
70293,
},
["Caught!"] = {
70296,
70344,
70355,
352160,
353109,
353229,
353480,
370823,
424061,
},
["Defending the Point"] = {
70297,
73321,
350088,
},
["Whirlwind Visual (Quel'Delar)"] = {
70300,
},
["Summon Alliance"] = {
70301,
180924,
181906,
181909,
},
["Blinding Dirt"] = {
70302,
},
["Attack Me"] = {
70303,
73317,
115532,
116344,
116418,
116458,
136411,
146539,
150425,
153324,
183507,
209879,
211013,
234280,
240004,
247133,
319546,
447441,
},
["Summon 4 Alliance"] = {
70307,
},
["Mutated Transformation"] = {
70308,
70311,
70402,
70405,
71503,
},
["Rending Throw"] = {
70309,
174500,
204201,
204207,
204209,
214433,
},
["Horde Defense Credit"] = {
70310,
},
["Recapturing"] = {
70312,
70315,
},
["Braincage"] = {
70313,
},
["Go Away"] = {
70314,
73316,
},
["Life Savings: Hand Over the Keys"] = {
70318,
},
["Life Savings: Force Cast Summon the Hot Rod"] = {
70319,
},
["Life Savings: Summon the Hot Rod"] = {
70321,
},
["Life Savings: Hot Rod Skid"] = {
70325,
},
["Life Savings: Hot Rod - Knockback Trigger"] = {
70329,
},
["Life Savings: Hot Rod - Knockback"] = {
70330,
},
["Necrotic Plague"] = {
70337,
70338,
},
["Friendly Boss Damage Mod"] = {
70339,
},
["Lion's Fury"] = {
70340,
},
["Slime Puddle"] = {
70341,
70342,
70343,
70346,
160343,
160348,
221115,
221116,
221119,
221121,
331083,
},
["Grow Stacker"] = {
70345,
91861,
94639,
119937,
143463,
},
["Rocket Pack Useable"] = {
70348,
},
["Summon Barrel"] = {
70349,
122167,
262672,
369354,
},
["Barrel Carry"] = {
70350,
},
["Unstable Experiment"] = {
70351,
},
["Ooze Variable"] = {
70352,
},
["Gas Variable"] = {
70353,
},
["Rescue Enslaved Villager"] = {
70354,
},
["Fire Spit Effect"] = {
70357,
},
["Summon Drudge Ghouls"] = {
70358,
},
["Summon Drudge Ghouls Effect"] = {
70359,
},
["Eat Ooze"] = {
70360,
},
["Mograine Forge"] = {
70366,
},
["Forge Flame Blue"] = {
70367,
},
["Underwater Walking Effect"] = {
70368,
},
["Summon Shambling Horror"] = {
70372,
191759,
},
["Abomination Vehicle Power Drain"] = {
70385,
},
["Life Savings: Rope Ladder - Cover"] = {
70389,
},
["Life Savings: Rope Ladder"] = {
70390,
},
["Black Brand"] = {
70392,
},
["Ghoul Slash"] = {
70396,
},
["Hellcaller's Corruption"] = {
70401,
70424,
},
["Precious's Ribbon"] = {
70404,
72968,
},
["Gates of Mulgore Kill Credit"] = {
70406,
},
["Polymorph: Spider"] = {
70410,
72106,
},
["Eagle-Eye View"] = {
70411,
},
["Skyrocket"] = {
70413,
},
["Transform Invisible"] = {
70414,
282527,
430713,
},
["Cosmetic - Flame Patch 0.5 (WhileDead)"] = {
70415,
},
["The New You: Create Shiny Bling Cover"] = {
70417,
},
["Ranged Targeting"] = {
70418,
70419,
},
["Create Spirit of the Tauren"] = {
70420,
},
["Vampiric Curse"] = {
70423,
},
["Nightmare Crawler"] = {
70427,
},
["Blood Sap"] = {
70432,
},
["Unholy Strike"] = {
70437,
},
["Mutated Transformation Raid Whisper"] = {
70438,
},
["Adder Subtraction: Create Enervated Adder Cover"] = {
70441,
},
["Create Enervated Adder"] = {
70442,
},
["Teleport Players on Reset"] = {
70446,
71284,
},
["Volatile Ooze Adhesive"] = {
70447,
},
["Vampire Rush"] = {
70449,
},
["Frost Cast"] = {
70452,
},
["Ooze Eruption Linked Aura"] = {
70453,
},
["The New You: Create Cool Shades Cover"] = {
70454,
},
["The New You: Create Hip New Outfit Cover"] = {
70455,
},
["Ooze Eruption Search Periodic"] = {
70457,
},
["Soothing Seeds"] = {
70458,
},
["Ooze Eruption Search Effect"] = {
70459,
},
["Coldflame Jets"] = {
70460,
99286,
},
["Coldflame Trap"] = {
70461,
},
["Cosmetic - Owlkin Frenzy"] = {
70462,
},
["Ice Lance Volley"] = {
70464,
},
["Sunwell Light Ray"] = {
70466,
},
["Mograine Forge Beam"] = {
70471,
},
["A Bazillion Macaroons?!: Fiery Boulder"] = {
70472,
},
["A Bazillion Macaroons?!: Summon Fiery Boulder Caster"] = {
70473,
},
["Sunwell Light Ray Aura"] = {
70474,
},
["Giant Insect Swarm"] = {
70475,
},
["Funeral Rites"] = {
70476,
},
["Cleanse Quel'Delar"] = {
70477,
70548,
},
["Kaja'Cola"] = {
70478,
70483,
165312,
165334,
201134,
462426,
466393,
466394,
466396,
},
["Spirit Release"] = {
70479,
70480,
70481,
70482,
134229,
257922,
257923,
257924,
262189,
},
["Summon Plagued Insects"] = {
70484,
},
["Leap to a Random Location"] = {
70485,
},
["Kaja'Cola: Toss Empty"] = {
70486,
},
["Sacred Shield Visual"] = {
70491,
},
["Ooze Eruption"] = {
70492,
},
["Quel'Delar's Wrath"] = {
70493,
},
["Cosmetic - Explosion, Shadow"] = {
70494,
74348,
},
["Summon Vile Spirits Effect"] = {
70497,
70499,
},
["Vile Spirits"] = {
70498,
},
["Summon Vile Spirits Visual Periodic"] = {
70500,
},
["Vile Spirit Move Target Search"] = {
70501,
},
["Vile Spirit Damage Target Search"] = {
70502,
70534,
},
["Shadow's Edge Aura"] = {
70504,
},
["Summon Shadow's Edge Bunny"] = {
70508,
},
["Blue Explosion"] = {
70509,
},
["Frozen Aftermath"] = {
70518,
},
["Frozen Aftermath 2"] = {
70520,
},
["Darkmoon Dizzy"] = {
70523,
},
["Jaina's Call"] = {
70525,
70527,
70623,
},
["Summon Axe Bunny"] = {
70526,
},
["Master Summon Axe"] = {
70528,
},
["Summon Shadow's Edge Axe"] = {
70529,
},
["Volatile Ooze Beam Protection"] = {
70530,
},
["Summon Bloodhilt's Mount"] = {
70531,
},
["Summon Bloodhilt's Vanguard (Front)"] = {
70532,
},
["Summon Bloodhilt's Vanguard (Rear)"] = {
70533,
},
["Horde Banner"] = {
70535,
79064,
81679,
82259,
86591,
87093,
133801,
134106,
135871,
178685,
178687,
178688,
178689,
193926,
270445,
1246072,
},
["Spirit Alarm"] = {
70536,
70545,
70546,
70547,
},
["Rejuvenation Avoidance"] = {
70538,
},
["Regurgitated Ooze"] = {
70539,
},
["Icy Prison"] = {
70540,
383075,
383149,
},
["Infest"] = {
70541,
170139,
170155,
170156,
170193,
170194,
170195,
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
["Mutated Slash"] = {
70542,
},
["Flower Footprints"] = {
70544,
},
["Leggings of Woven Death"] = {
70550,
},
["Deathfrost Boots"] = {
70551,
},
["Lightweave Leggings"] = {
70552,
},
["Sandals of Consecration"] = {
70553,
},
["Legwraps of Unleashed Nature"] = {
70554,
},
["Blessed Cenarion Boots"] = {
70555,
},
["Bladeborn Leggings"] = {
70556,
},
["Footpads of Impending Death"] = {
70557,
},
["Lightning-Infused Leggings"] = {
70558,
},
["Earthsoul Boots"] = {
70559,
},
["Draconic Bonesplinter Legguards"] = {
70560,
},
["Rock-Steady Treads"] = {
70561,
},
["Puresteel Legplates"] = {
70562,
},
["Protectors of Life"] = {
70563,
},
["Legplates of Painful Death"] = {
70565,
},
["Hellfrozen Bonegrinders"] = {
70566,
},
["Pillars of Might"] = {
70567,
},
["Boots of Kingly Upheaval"] = {
70568,
},
["Force Player to Summon Wolf"] = {
70570,
},
["Holy Zone Visual"] = {
70571,
},
["Grip of Agony"] = {
70572,
133325,
191030,
},
["Heart Candy"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Lich King Stun"] = {
70583,
},
["Throw Event"] = {
70585,
70587,
},
["Throw Quel'Delar"] = {
70586,
70700,
},
["Lich King Repel Hammer"] = {
70590,
},
["Nightmare Scar"] = {
70593,
},
["Deathchill Bolt"] = {
70594,
70599,
},
["Light's Vengeance Throw"] = {
70595,
},
["Failed Fireball"] = {
70597,
},
["Sindragosa's Fury"] = {
70598,
70608,
171686,
190778,
224399,
},
["Summon Light's Vengeance"] = {
70603,
},
["Light's Vengeance"] = {
70606,
251079,
251080,
288631,
1251666,
1251667,
1251669,
1251670,
1251671,
1253867,
1253868,
1253869,
1253870,
1253871,
},
["Failed Teleport"] = {
70607,
},
["Periodic Event Fail Check"] = {
70610,
},
["Event Fail Check"] = {
70611,
},
["Perky Pug"] = {
70613,
},
["AoD Special"] = {
70614,
},
["Failed Invis"] = {
70621,
},
["Gar'dul is in Command"] = {
70622,
},
["Bloodhilt is in Command"] = {
70624,
},
["Frozen Aftermath - Feign Death"] = {
70630,
},
["Swing Torch"] = {
70631,
424546,
},
["Gut Spray"] = {
70633,
},
["Call of Sylvanas"] = {
70636,
70638,
70639,
70642,
},
["Make Uninteractible"] = {
70637,
},
["Capturing The Unknown: Player's Bind Sight"] = {
70641,
},
["Zap Vegard Bunny"] = {
70643,
},
["Summon Vegard"] = {
70644,
},
["Chains of Shadow"] = {
70645,
118783,
},
["Love - Create Snivel's Ledger"] = {
70646,
},
["Create Lovely Charm Collector's Kit"] = {
70648,
},
["Capturing The Unknown: Player's Screen Effect"] = {
70649,
},
["Item - Death Knight T10 Tank 2P Bonus"] = {
70650,
},
["Fire Portal Beam"] = {
70651,
},
["Item - Death Knight T10 Tank 4P Bonus"] = {
70652,
},
["Lich King Zap Player"] = {
70653,
},
["Item - Death Knight T10 Melee 2P Bonus"] = {
70655,
},
["Item - Death Knight T10 Melee 4P Bonus"] = {
70656,
},
["Advantage"] = {
70657,
353566,
385380,
385382,
386611,
},
["Item - Druid T10 Restoration 2P Bonus"] = {
70658,
},
["Gnomish Pleasure Device"] = {
70660,
},
["Capturing The Unknown: See Invis Target Bunny 1"] = {
70661,
},
["Cosmetic - Portal, Shadow"] = {
70662,
},
["Item - Druid T10 Restoration 4P Bonus (Rejuvenation)"] = {
70664,
},
["Soul Spawn"] = {
70665,
},
["Imprisoned Soul"] = {
70666,
72611,
},
["Frostmourne Spawn Sound"] = {
70667,
},
["Rot Worm Spawn"] = {
70668,
},
["Leeching Rot"] = {
70671,
70710,
},
["Lich King Despawn"] = {
70673,
},
["Vampiric Might"] = {
70674,
70677,
},
["Rot Worm Spawner"] = {
70675,
70676,
},
["Capturing The Unknown: See Invis Target Bunny 2"] = {
70678,
},
["Soul Despawn"] = {
70679,
},
["Capturing The Unknown: See Invis Target Bunny 3"] = {
70680,
},
["Capturing The Unknown: See Invis Target Bunny 4"] = {
70681,
},
["Crucible of Souls Missile"] = {
70682,
},
["Frost Portal Beam"] = {
70684,
},
["Shadow Portal Beam"] = {
70685,
},
["Capturing The Unknown: Bunny 2 Invis & State Visual"] = {
70686,
},
["Capturing The Unknown: Bunny 3 Invis & State Visual"] = {
70687,
},
["Capturing The Unknown: Bunny 4 Invis & State Visual"] = {
70688,
},
["Soul Despawn Aura"] = {
70689,
},
["Shield of the Lich King"] = {
70692,
},
["Uther Despawn"] = {
70693,
},
["Battlescar Dominance"] = {
70694,
70697,
},
["Phase - Quest Zone-Specific 14"] = {
70695,
},
["Phase - Quest Zone-Specific 15"] = {
70696,
},
["Quel'Delar's Will"] = {
70698,
},
["Cosmetic Drowned State (Drowned Anim)"] = {
70699,
},
["Expunged Gas"] = {
70701,
},
["Column of Frost"] = {
70702,
70704,
70715,
},
["Set Quel'Delar World State"] = {
70703,
},
["Burning Blade Banner"] = {
70705,
162270,
},
["Level Up Effect - Red - Giant"] = {
70706,
},
["Windfury Visual"] = {
70707,
},
["Level Up Effect - Blue - Giant"] = {
70708,
},
["Remove Rocket Packs"] = {
70713,
},
["Icebound Armor"] = {
70714,
},
["Flaming Boulder"] = {
70717,
},
["Item - Druid T10 Balance 2P Bonus"] = {
70718,
},
["Essence of the Captured"] = {
70719,
70720,
73035,
73036,
},
["Omen of Doom"] = {
70721,
},
["Item - Druid T10 Balance 4P Bonus"] = {
70723,
},
["Item - Druid T10 Feral 2P Bonus"] = {
70724,
},
["Item - Druid T10 Feral 4P Bonus"] = {
70726,
},
["Item - Hunter T10 2P Bonus"] = {
70727,
},
["Item - Hunter T10 4P Bonus"] = {
70730,
},
["Vegard Shield 2"] = {
70731,
},
["Glaive Barrage"] = {
70732,
},
["Launch Glaive"] = {
70735,
70736,
70741,
70742,
84875,
84876,
135491,
},
["Vegard Summon Ghouls"] = {
70737,
},
["Geist Alarm"] = {
70739,
70740,
},
["AoD Special - Vegard"] = {
70743,
},
["Acid Burst"] = {
70744,
158807,
158834,
160255,
160256,
},
["Ping Ghoul Summoner"] = {
70745,
},
["Teleport Into Sunwell"] = {
70746,
},
["Quad Core"] = {
70747,
},
["Item - Mage T10 4P Bonus"] = {
70748,
},
["Item - Mage T10 2P Bonus"] = {
70752,
},
["Item - Paladin T10 Holy 2P Bonus"] = {
70755,
},
["Item - Paladin T10 Holy 4P Bonus"] = {
70756,
},
["Holiness"] = {
70757,
},
["Item - Paladin T10 Protection 2P Bonus"] = {
70758,
},
["Deliverance"] = {
70760,
196633,
399291,
441163,
441164,
441165,
441166,
},
["Item - Paladin T10 Protection 4P Bonus"] = {
70761,
},
["Item - Paladin T10 Retribution 4P Bonus"] = {
70762,
},
["Dream Portal Visual"] = {
70763,
71304,
},
["Citizen Costume"] = {
70764,
71084,
71315,
71368,
73104,
73809,
73810,
73811,
73812,
73813,
73814,
73815,
73922,
73923,
73924,
73925,
73927,
73928,
73929,
73930,
73931,
73932,
73933,
73934,
73935,
73936,
73937,
73938,
73939,
73940,
73941,
73942,
},
["Item - Paladin T10 Retribution 2P Bonus"] = {
70765,
},
["Dream State"] = {
70766,
},
["Shroud of the Occult"] = {
70768,
},
["Divine Storm!"] = {
70769,
},
["Item - Priest T10 Healer 2P Bonus"] = {
70770,
},
["Lovely Card"] = {
70771,
70774,
70777,
70779,
},
["Blessed Healing"] = {
70772,
},
["Light's Hammer Teleport"] = {
70781,
},
["Ghoul's Touch"] = {
70782,
},
["Ping Light's Vengeance"] = {
70784,
},
["Holy Bomb Visual"] = {
70785,
},
["Holy Bomb Explosion"] = {
70786,
},
["Holy Aura"] = {
70788,
},
["Zap Ghouls Aura"] = {
70789,
},
["Zap Ghouls"] = {
70790,
},
["Holy Aura Timer"] = {
70791,
},
["Kill Vegard"] = {
70792,
},
["Force Reaction 0 to Friendly, Force Reaction"] = {
70793,
},
["Freezing Trap Effect"] = {
70794,
},
["Summon Dark Scout"] = {
70795,
},
["Belysra's Talisman"] = {
70797,
},
["Item - Priest T10 Healer 4P Bonus"] = {
70798,
},
["Item - Priest T10 Shadow 2P Bonus"] = {
70800,
},
["Item - Priest T10 Shadow 4P Bonus"] = {
70801,
},
["Mayhem"] = {
70802,
308618,
350960,
387506,
394087,
},
["Item - Rogue T10 4P Bonus"] = {
70803,
},
["Item - Rogue T10 2P Bonus"] = {
70805,
},
["Rapid Currents"] = {
70806,
},
["Item - Shaman T10 Restoration 2P Bonus"] = {
70807,
},
["Item - Shaman T10 Restoration 4P Bonus"] = {
70808,
},
["Chained Heal"] = {
70809,
},
["Item - Shaman T10 Elemental 2P Bonus"] = {
70811,
},
["Gaseous Bloat Protection"] = {
70812,
},
["Dismembering"] = {
70813,
},
["Item - Shaman T10 Elemental 4P Bonus"] = {
70817,
},
["Vegard Death"] = {
70822,
},
["Summon Remains"] = {
70828,
307761,
},
["Elemental Rage"] = {
70829,
400473,
},
["Item - Shaman T10 Enhancement 2P Bonus"] = {
70830,
},
["Maelstrom Power"] = {
70831,
},
["Item - Shaman T10 Enhancement 4P Bonus"] = {
70832,
},
["Dark Scout Safeguard"] = {
70833,
},
["Item - Warlock T10 2P Bonus"] = {
70839,
},
["Devious Minds"] = {
70840,
},
["Item - Warlock T10 4P Bonus"] = {
70841,
},
["Mana Barrier"] = {
70842,
87299,
104221,
190472,
},
["Item - Warrior T10 Protection 2P Bonus"] = {
70843,
},
["Item - Warrior T10 Protection 4P Bonus"] = {
70844,
},
["Item - Warrior T10 Melee 4P Bonus"] = {
70847,
},
["Quel'Delar Missile"] = {
70848,
},
["Extra Charge!"] = {
70849,
},
["Malleable Goo"] = {
70852,
70853,
72295,
72296,
72297,
341879,
341880,
341881,
},
["Item - Warrior T10 Melee 2P Bonus"] = {
70854,
},
["Blood Drinker"] = {
70855,
214976,
},
["Oratory of the Damned Teleport"] = {
70856,
},
["Rampart of Skulls Teleport"] = {
70857,
},
["Deathbringer's Rise Teleport"] = {
70858,
},
["Upper Spire Teleport"] = {
70859,
},
["Frozen Throne Teleport"] = {
70860,
},
["Sindragosa's Lair Teleport"] = {
70861,
},
["Summon Vegard Skeleton"] = {
70862,
},
["Vegard's Vengeance"] = {
70864,
},
["Essence of the Blood Queen"] = {
70867,
70871,
70872,
70879,
70949,
70950,
433925,
},
["Hammer Throw"] = {
70870,
175668,
189076,
189917,
329089,
332968,
340659,
472465,
},
["Emerald Vigor"] = {
70873,
},
["Bloodtalon Whistle"] = {
70874,
},
["Bloodtalon Hatchling Aura"] = {
70875,
},
["Dream Cloud"] = {
70876,
},
["Frenzied Bloodthirst"] = {
70877,
72151,
72649,
202792,
205175,
434075,
},
["Face Ooze Spray Stalker"] = {
70881,
},
["Slime Spray Summon Trigger"] = {
70882,
},
["Slime Spray Summon"] = {
70883,
},
["Pet School"] = {
70884,
},
["Hook Shot"] = {
70885,
87937,
195155,
256597,
},
["Vegard's Thirst"] = {
70886,
},
["Force Player to Cast Chain"] = {
70887,
},
["Hook Shot Chains"] = {
70888,
},
["Summon Troll Companion"] = {
70892,
},
["Summon Light's Vengeance II"] = {
70894,
},
["Dark Empowerment"] = {
70896,
70901,
93747,
185448,
209323,
209329,
211947,
227731,
251321,
252596,
272279,
427151,
427152,
},
["Dark Martyrdom"] = {
70897,
70903,
71236,
},
["Summon Named Raptor"] = {
70898,
},
["Named Raptor Guardian Aura"] = {
70899,
},
["Summon Named Raptor Aura"] = {
70902,
},
["Deathchill Blast"] = {
70905,
70906,
357652,
357653,
},
["Rough Landing"] = {
70910,
122457,
156537,
198150,
199242,
231977,
275777,
371315,
},
["Unbound Plague"] = {
70911,
},
["Summon Timer: Suppresser"] = {
70912,
},
["Summon Timer: Blazing Skeleton"] = {
70913,
},
["Summon Timer: Blistering Zombie"] = {
70914,
},
["Summon Timer: Gluttonous Abomination"] = {
70915,
},
["Summon Timer: Risen Archmage"] = {
70916,
},
["Unbound Plague Search Periodic"] = {
70917,
},
["Raptor Rope Throw"] = {
70918,
},
["Raptor Rope Tighten"] = {
70919,
},
["Unbound Plague Search Effect"] = {
70920,
},
["Summon Gluttonous Abomination"] = {
70921,
70922,
},
["Uncontrollable Frenzy"] = {
70923,
70924,
202804,
},
["Ride Named Raptor"] = {
70925,
},
["Forcecast Ride Named Raptor"] = {
70926,
},
["Raptor Rope"] = {
70927,
},
["Blood Queen Lana'thel - Mind Control Me"] = {
70931,
},
["Summon Blazing Skeleton"] = {
70932,
70933,
},
["Invocation of Blood"] = {
70934,
70952,
70981,
70982,
70983,
71582,
71596,
},
["Summon Suppresser"] = {
70935,
70936,
},
["Clear All Status Ailments"] = {
70939,
88067,
92594,
105560,
118444,
130421,
132215,
132245,
},
["Raptor Turn-in Credit"] = {
70941,
},
["Lava Burst Man"] = {
70942,
},
["Raptor Lasso Credit"] = {
70943,
},
["Forcecast Raptor Summon Aura"] = {
70944,
},
["Vampiric Bite"] = {
70946,
71726,
71837,
202805,
258825,
367375,
474237,
},
["Cosmetic - Flies (Chest)"] = {
70951,
},
["Plague Sickness"] = {
70953,
},
["Cosmetic - Flies (Head)"] = {
70954,
},
["Unbound Plague Bounce Protection"] = {
70955,
},
["Cosmetic - Flies (Chest & Head)"] = {
70956,
},
["Mahka"] = {
70957,
},
["Summon Reanimated Fanatic"] = {
70958,
},
["Chewing Blood Splatters"] = {
70959,
},
["Bone Flurry"] = {
70960,
91419,
91420,
},
["Shattered Bones"] = {
70961,
70963,
},
["Summon Reanimated Adherent"] = {
70962,
},
["Knockback 50 No Log"] = {
70966,
},
["Summon Light's Vengeance III"] = {
70967,
},
["Love Scene Trigger 01"] = {
70968,
},
["Hammer Shield"] = {
70970,
},
["Force Player to Summon Mahka"] = {
70976,
},
["Summon Mankrik"] = {
70977,
96590,
262622,
},
["Force Player to Summon Mankrik"] = {
70978,
},
["Shroud of Sorrow"] = {
70985,
70986,
203033,
203035,
203057,
1256683,
},
["Kalecgos Transform"] = {
70993,
98612,
382168,
382169,
382172,
382175,
1238361,
},
["Presence of the Darkfallen"] = {
70994,
70995,
71952,
},
["Sample Quest Credit"] = {
71002,
},
["Vegard's Touch"] = {
71003,
71040,
},
["Create Perfume Sprayer"] = {
71004,
},
["Create Cologne Sprayer"] = {
71005,
},
["Create Chocolate Sampler"] = {
71006,
},
["Stinger"] = {
71007,
313608,
},
["Summon Tal'doren Tracker"] = {
71008,
},
["Forcecast Summon Tal'doren Tracker"] = {
71011,
},
["Love Scene Start Trigger"] = {
71016,
},
["Force Player to Start Love Scene"] = {
71017,
},
["Retreat Trackers"] = {
71018,
},
["Languish"] = {
71023,
142989,
143919,
259921,
259928,
},
["Talent Tree Rank 1"] = {
71026,
},
["Talent Tree Rank 2"] = {
71027,
},
["Talent Tree Rank 3"] = {
71028,
},
["Glacial Blast"] = {
71029,
368640,
369017,
369018,
424120,
},
["Summon Blistering Zombie"] = {
71031,
71032,
},
["Calm of the Novice"] = {
71033,
},
["Troll Introduction Tracking Quest"] = {
71035,
},
["Summon Tobias"] = {
71036,
72470,
},
["Zuni Lvl 1 Trigger"] = {
71037,
},
["Tank Marker"] = {
71038,
71039,
},
["Dungeon Deserter"] = {
71041,
144075,
},
["Forcecast Summon Tobias"] = {
71042,
72471,
},
["Summon Silithid Swarmer"] = {
71059,
},
["Horn of Tal'doren"] = {
71061,
},
["Force Player to Summon Silithid Swarmer"] = {
71062,
},
["Force Player to Summon Silithid Grub"] = {
71063,
},
["Tiki Target Visual 1"] = {
71064,
},
["Tiki Target Visual 2"] = {
71065,
},
["Tiki Target Visual 3"] = {
71066,
},
["Reforged Saronite"] = {
71067,
},
["Execute GCD Reduced"] = {
71069,
},
["Invocation of Blood (V) Missile"] = {
71070,
},
["Slam GCD Reduced"] = {
71072,
},
["Invocation of Blood (V) Move"] = {
71075,
},
["Summon Risen Archmage"] = {
71076,
71078,
},
["Tail Smash"] = {
71077,
},
["Invocation of Blood (K) Move"] = {
71079,
},
["Invocation of Blood (K) Missile"] = {
71080,
},
["Invocation of Blood (T) Missile"] = {
71081,
},
["Invocation of Blood (T) Move"] = {
71082,
},
["Mana Void"] = {
71085,
71086,
71179,
105034,
105505,
105530,
105534,
105536,
108222,
108223,
108224,
388863,
388866,
388868,
},
["Lovely Rose"] = {
71087,
275539,
},
["Bubbling Pus"] = {
71089,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 2"] = {
71091,
},
["Ezra Grimm's Barely Bigger Beer"] = {
71092,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 01"] = {
71093,
},
["It's A Town-In-A-Box: Dalaran ForgeArms SmokeFX"] = {
71094,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 02"] = {
71095,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 03"] = {
71096,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 04"] = {
71097,
},
["Combobulating Spray"] = {
71103,
},
["Awaken Plagued Zombies"] = {
71159,
},
["Plague Stench"] = {
71160,
71805,
},
["Divine Illumination"] = {
71166,
269243,
},
["Unsated Craving"] = {
71168,
},
["Shadow's Fate"] = {
71169,
},
["Remote Control Fireworks"] = {
71170,
},
["Sunwell Model"] = {
71171,
},
["Make me a Tankard"] = {
71185,
},
["Experienced"] = {
71188,
163079,
},
["Dreamwalker's Rage"] = {
71189,
},
["Veteran"] = {
71193,
84655,
163080,
},
["Elite"] = {
71195,
396395,
},
["Dream Slip"] = {
71196,
},
["Tal'doren Well"] = {
71200,
},
["Battle Experience"] = {
71201,
},
["Touch of Insignificance"] = {
71204,
},
["Spawn Chest"] = {
71207,
},
["Sabotage"] = {
71225,
107093,
107094,
107119,
107268,
107291,
113645,
142565,
158148,
184565,
194808,
194809,
282358,
283320,
283376,
284061,
286402,
288860,
288864,
431845,
439981,
440060,
440061,
440062,
440064,
440066,
440067,
440068,
},
["Cheese Head"] = {
71230,
},
["Mograine Forge Gossip"] = {
71231,
},
["Wild Pounce"] = {
71232,
},
["Adherent's Determination"] = {
71234,
},
["Fanatic's Determination"] = {
71235,
},
["Curse of Torpor"] = {
71237,
},
["Ride Glaive Thrower"] = {
71238,
},
["Ancestral Mementos"] = {
71239,
},
["Tiki Target Death"] = {
71240,
},
["Summon Zuni (Lvl 1)"] = {
71241,
91404,
},
["Warlord's Presence"] = {
71244,
},
["Suppress Whispers"] = {
71248,
},
["Choking Gas Bomb"] = {
71255,
},
["Barbaric Strike"] = {
71257,
},
["Choking Gas Bomb Periodic Trigger"] = {
71259,
},
["Swarming Shadows"] = {
71264,
71265,
71266,
71267,
71268,
71277,
71861,
72985,
182801,
238501,
},
["Arctic Chill"] = {
71270,
71271,
},
["Choking Gas Bomb Summon (Dest)"] = {
71273,
},
["Frozen Orb"] = {
71274,
71285,
71286,
72067,
72068,
72081,
72082,
72091,
72092,
72093,
72094,
82736,
84714,
84721,
92267,
92269,
92270,
92302,
92303,
95883,
99250,
136564,
165443,
165501,
195643,
198149,
250440,
250441,
289308,
327137,
361372,
362625,
397645,
397646,
397709,
397710,
397711,
397712,
1322163,
1322164,
},
["Choking Gas Bomb Summon (East)"] = {
71275,
},
["Choking Gas Bomb Summon (West)"] = {
71276,
},
["Choking Gas"] = {
71278,
139469,
139470,
139477,
279195,
279196,
279197,
302139,
325526,
368858,
368859,
369762,
369763,
},
["Choking Gas Explosion"] = {
71279,
},
["Choking Gas Bomb Periodic Explosion Trigger"] = {
71280,
},
["Slave Trigger Closest"] = {
71281,
},
["Forcecaster Slave Trigger"] = {
71291,
},
["Summon Dream Portal"] = {
71301,
71305,
72220,
72223,
72224,
72225,
},
["Awaken Ymirjar Fallen"] = {
71302,
},
["Summon Ymirjar"] = {
71303,
},
["Twisted Winds"] = {
71306,
},
["Krick Kill Credit"] = {
71308,
},
["Pull Shadow's Edge"] = {
71310,
},
["Caladis Brightspear Invisibility"] = {
71311,
},
["Myralion Sunblaze Invisibility"] = {
71312,
},
["See Caladis Brightspear Invis"] = {
71313,
},
["See Myralion Sunblaze Invis"] = {
71314,
},
["Dungeon Cooldown"] = {
71328,
},
["Cosmetic - Blacksmith Smoke (World)"] = {
71333,
},
["Spawn Lasher Seed"] = {
71334,
},
["Pact of the Darkfallen"] = {
71336,
71340,
71341,
71390,
},
["Concussive Shock"] = {
71337,
1243018,
1243063,
},
["X-45 Heartbreaker"] = {
71342,
},
["Capture Lasher Seed"] = {
71349,
},
["Start Halls of Reflection Quest"] = {
71351,
71542,
},
["Escaping Arthas Kill Credit"] = {
71352,
},
["Capture Lasher Seed Effect"] = {
71353,
},
["Heirloom Experience Bonus +5%"] = {
71354,
},
["Trading Up: Wild Clucker Egg Visual"] = {
71355,
},
["Order Whelp"] = {
71357,
},
["Summon Juvenile Bloodpetals"] = {
71358,
},
["Invisible Channel Beam"] = {
71359,
74345,
76883,
156095,
224413,
269162,
390451,
423227,
},
["Un'Goro Lasher Death Effect"] = {
71360,
},
["Lasher Pack Death Effect"] = {
71364,
},
["Freeze Guards"] = {
71365,
},
["Swimming in Tar"] = {
71366,
},
["Lakkari Tar Pit Slow Swim Trigger Aura"] = {
71374,
},
["Gaseous Blight Spigot Visual"] = {
71379,
},
["Mograine Axe Timer Aura"] = {
71385,
},
["Rapier of the Gilnean Patriots"] = {
71388,
},
["Disarm Mograine"] = {
71389,
},
["Lich King Whisper Event"] = {
71391,
},
["LK Whisper Suppression Aura"] = {
71392,
},
["Rage of the Fallen"] = {
71396,
216272,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Escortee Speed 6->10"] = {
71398,
},
["Escortee Speed 6->13"] = {
71399,
},
["Icy Rage"] = {
71401,
71541,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Fatal Flaws"] = {
71403,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Shadow Lance"] = {
71405,
139465,
341890,
1279666,
1279667,
},
["Anger Capacitor"] = {
71406,
71545,
348249,
},
["A-Me Select and Run To Nearest Gorilla"] = {
71407,
},
["Cosmetic - Conjure Item Visual State"] = {
71408,
},
["Cosmetic - Deterrence Visual State"] = {
71409,
},
["Cosmetic - Steam Tank Idle Sound"] = {
71411,
},
["Green Ooze Summon"] = {
71412,
71413,
},
["Orange Ooze Summon"] = {
71414,
71415,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Trigger"] = {
71416,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Effect"] = {
71417,
},
["Escortee Speed 6->6"] = {
71418,
},
["Cosmetic - Fel Reaver Idle Sound"] = {
71419,
},
["Crack Coconut"] = {
71421,
},
["The Biggest Egg Ever: Summon The Biggest Egg Ever Visual Bunny"] = {
71422,
},
["The Biggest Egg Ever: Mechachicken Overload"] = {
71423,
},
["Slime Puddle Trigger"] = {
71424,
},
["Slime Puddle Summon Trigger 1"] = {
71425,
},
["Energized Beam"] = {
71431,
},
["Mote of Anger"] = {
71432,
348251,
},
["Manifest Anger"] = {
71433,
71434,
348252,
},
["+10 Fishing"] = {
71435,
95243,
128586,
174472,
},
["Teleport: Booty Bay"] = {
71436,
},
["Level Up Effect - Red - Big"] = {
71437,
},
["Unstable Ooze Explosion Suicide Trigger"] = {
71441,
},
["Summon Squawky"] = {
71442,
},
["Twilight Bloodbolt"] = {
71445,
71446,
71471,
71818,
341878,
},
["Bloodbolt Splash"] = {
71447,
341877,
},
["Force Player to Summon Druid Trainer"] = {
71448,
},
["Summon Druid Trainer"] = {
71449,
},
["Crown Parcel Service Uniform"] = {
71450,
},
["Damsel Finder Pulse Spell"] = {
71452,
},
["Saving Damsels: Quest Accept"] = {
71453,
},
["Forcecast Class Credit Aura"] = {
71454,
79137,
},
["Run for It!"] = {
71455,
},
["Damsel Vision - See Invis 1"] = {
71456,
},
["Damsel Invisibility - Quest Invis 1"] = {
71457,
},
["Summon Maximillian 1"] = {
71458,
},
["Crown Chemical Co. Contraband"] = {
71459,
},
["Killing Dragons: Quest Accept"] = {
71460,
},
["Praying to the Spirits: Quest Accept"] = {
71461,
},
["Remove Spear"] = {
71462,
117924,
330307,
401004,
401006,
401007,
401012,
401034,
406814,
},
["Aether Shield"] = {
71463,
316869,
},
["Divine Surge"] = {
71464,
71465,
},
["Aether Burst"] = {
71468,
},
["Damsel Finder Aura"] = {
71470,
},
["Summon View Vehicle"] = {
71472,
},
["Strength of the Taunka"] = {
71484,
71561,
},
["Agility of the Vrykul"] = {
71485,
71556,
},
["Power of the Taunka"] = {
71486,
71558,
449281,
},
["Aim of the Iron Dwarves"] = {
71491,
71559,
449282,
},
["Speed of the Vrykul"] = {
71492,
71560,
449278,
},
["Summon Tara and Doreen"] = {
71493,
},
["Vengeful Blast"] = {
71494,
71544,
131034,
258441,
258442,
},
["Force Player to Summon Explosion View"] = {
71496,
},
["Teleport and Remove Aura"] = {
71497,
},
["See Maximillian - See Quest Invis 2"] = {
71498,
},
["Maximillian Invisiblity - Quest Invis 2"] = {
71499,
},
["Un'Goro Maximillian Guardian Aura"] = {
71502,
},
["Mirror Image Aura"] = {
71505,
76757,
79483,
84259,
84286,
85912,
86270,
86784,
87671,
88630,
90746,
91428,
91712,
93996,
97283,
97579,
97651,
98067,
98581,
100856,
111232,
147365,
179401,
179402,
179403,
207669,
287843,
310787,
},
["Summon Doppleganger"] = {
71506,
},
["Heavily Perfumed"] = {
71507,
},
["Recently Analyzed"] = {
71508,
},
["Soldier of the Battle for Gilneas City"] = {
71511,
72069,
309714,
},
["Force Player to Cast Mirror Image"] = {
71513,
74317,
88631,
100857,
},
["Unholy Infusion Credit"] = {
71518,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Heavily Perfumed Pulse"] = {
71520,
},
["Crown Chemical Co. Supplies"] = {
71522,
71539,
},
["Plague Barrel Launch"] = {
71526,
71804,
71867,
219983,
220849,
},
["Finding Sylvanas Credit"] = {
71536,
},
["Finding Jaina Credit"] = {
71538,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Slap Ringo"] = {
71543,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Deadly Precision"] = {
71563,
71564,
381542,
},
["Replenished"] = {
71566,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Urgency"] = {
71568,
431045,
},
["Increased Fortitude"] = {
71569,
},
["Cultivated Power"] = {
71570,
71572,
},
["Item - Icecrown 10 Normal Caster Trinket"] = {
71571,
},
["Item - Icecrown 10 Heroic Caster Trinket"] = {
71573,
},
["Item - Icecrown 10 Normal Tank Trinket"] = {
71576,
},
["Item - Icecrown 10 Heroic Tank Trinket"] = {
71578,
},
["Icecrown - Reputation Ring - Caster Path"] = {
71581,
},
["Icecrown - Reputation Ring - Caster Path - Clear Others"] = {
71583,
},
["Revitalized"] = {
71584,
},
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Plaguethrower Backpack"] = {
71589,
71856,
71869,
89285,
89286,
250088,
},
["Cosmetic - Explosion (Chemical Wagon)"] = {
71599,
},
["Surging Power"] = {
71600,
71643,
250245,
353234,
353237,
353279,
353280,
356972,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Mutated Strength"] = {
71603,
71604,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Release of Light"] = {
71607,
71646,
},
["The Biggest Egg Ever: Egg Fountain"] = {
71608,
},
["Echoes of Light"] = {
71610,
71641,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
},
["Summon Vision of Charlga"] = {
71612,
},
["Tear Gas"] = {
71615,
71617,
71618,
257363,
257371,
257398,
268022,
271269,
271270,
463554,
463939,
472041,
1213476,
1217282,
1217283,
},
["Nightmare Scar Criteria Done"] = {
71619,
},
["Tear Gas Cancel"] = {
71620,
},
["Create Concoction"] = {
71621,
71704,
},
["Delirious Slash"] = {
71623,
72261,
72264,
},
["Damsel by the Shore Kill Credit"] = {
71629,
},
["Destroy Blood Elf's Belongings"] = {
71632,
},
["Item - Icecrown 25 Normal Tank Trinket 1"] = {
71634,
},
["Aegis of Dalaran"] = {
71635,
71638,
},
["Item - Icecrown 25 Heroic Caster Trinket 2"] = {
71637,
},
["Item - Icecrown 25 Heroic Tank Trinket 1"] = {
71640,
},
["Item - Icecrown 25 Heroic Healer Trinket 2"] = {
71642,
},
["Item - Icecrown 25 Heroic Caster Trinket 1 Base"] = {
71645,
},
["Mechashark X-Steam"] = {
71648,
71661,
},
["Damsel in the Cliffs Kill Credit"] = {
71649,
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Melee Path - Clear Others"] = {
71651,
},
["Icecrown - Reputation Ring - Tank Path - Clear Others"] = {
71652,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path - Clear Others"] = {
71654,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["Talked to Mankrik"] = {
71656,
},
["Deadly Egg Barrage"] = {
71657,
},
["Egg-splosive Barrage"] = {
71658,
},
["Freakin' Laser Beam"] = {
71659,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam Controller"] = {
71662,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Visual Aura"] = {
71663,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Above Water Controller"] = {
71664,
},
["Asphyxiation"] = {
71665,
},
["Kill Squawky"] = {
71682,
},
["Damsel of the North Kill Credit"] = {
71683,
},
["Fossil Finder 3000"] = {
71684,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Effect"] = {
71685,
},
["Generic Quest Invisibility 1 Cancel (SELF)"] = {
71689,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Master"] = {
71690,
},
["Angler"] = {
71692,
},
["Cleanse Mutation"] = {
71693,
},
["Cleanse Mutation Raid Whisper"] = {
71694,
},
["Nightmare Mass Kill Tracker"] = {
71695,
},
["Nightmare Mass Killed Aura"] = {
71696,
},
["Dig Up Enormous Dinosaur Bone"] = {
71697,
},
["Nightmare Mass Aura Cancel"] = {
71701,
},
["Summon Warhawk"] = {
71705,
},
["Ball of Flames Visual"] = {
71706,
},
["Empowered Flare"] = {
71708,
245364,
245392,
245415,
245416,
245417,
246037,
246051,
246052,
246053,
246054,
246055,
246056,
},
["Ball of Flames Periodic"] = {
71709,
},
["Summon Maximillian 2"] = {
71710,
},
["Summon Gray's Abomination"] = {
71711,
},
["Summon Snivel"] = {
71712,
71744,
71751,
71762,
71763,
71765,
},
["Searching the Bank"] = {
71713,
71759,
},
["Ball of Flames"] = {
71714,
},
["Snivel's Rocket"] = {
71715,
},
["Steam Fury Finder Pulse Spell"] = {
71716,
},
["Steam Fury Finder Aura"] = {
71717,
},
["Conjure Flame"] = {
71718,
},
["Ball of Flames Summon"] = {
71719,
72041,
},
["Steam Fury Prayer Kill Credit"] = {
71720,
},
["Root Master"] = {
71722,
},
["Tauren Prisoner Trigger"] = {
71724,
},
["Forsaken Plague Cloud"] = {
71732,
},
["Searched the Bank"] = {
71734,
},
["A Goblin In Shark's Clothing: Don't Jump"] = {
71735,
},
["Searched the Auction House"] = {
71739,
},
["Searched the Barber"] = {
71742,
},
["Searching the Auction House"] = {
71745,
71760,
},
["A Goblin In Shark's Clothing: Leaving Dire Strait Warning"] = {
71749,
},
["Blind!"] = {
71750,
},
["Searching the Barber Shop"] = {
71752,
71758,
},
["Shattered Will"] = {
71753,
71754,
150813,
225003,
},
["Crafty Bomb"] = {
71755,
},
["Ball of Flames Proc"] = {
71756,
},
["Diseased"] = {
71764,
101864,
215406,
386720,
},
["Phase Shift 1: Echo Isles"] = {
71768,
},
["Ooze Spell Tank Protection"] = {
71770,
},
["Un'Goro Pit Bunny - Instakill Dinosaur"] = {
71771,
},
["Bloodbolt Whirl"] = {
71772,
71899,
},
["Light's Blessing"] = {
71773,
71797,
182235,
182236,
241712,
286551,
334943,
1263768,
1278136,
1303796,
},
["Throw Meat"] = {
71775,
143825,
145860,
213137,
245489,
},
["Snivel Rustrocket Invisibility"] = {
71776,
},
["See Snivel Rustrocket Invis"] = {
71777,
},
["Hammer of Betrayal"] = {
71784,
},
["Fledgling Colossus Teleport"] = {
71790,
},
["Poison Explosion"] = {
71791,
97516,
166066,
},
["Gorishi Fledgling Colossus Transform"] = {
71794,
},
["Gorishi Fledgling Colossus Kill Credit"] = {
71795,
},
["Maximillian's Dragon Search"] = {
71798,
},
["Maximillian's Charge"] = {
71799,
},
["Maximillian's Dragon Finder Aura"] = {
71800,
},
["Vashj'elan Siren: Water Cosmetic"] = {
71802,
},
["Glittering Sparks"] = {
71806,
71807,
341957,
341958,
},
["Slime Spigot"] = {
71808,
},
["Wrathful Gladiator's Frost Wyrm"] = {
71810,
},
["Strange Tentacle: Constrict Ride Vehicle"] = {
71813,
},
["Strange Tentacle: Constrict Cover"] = {
71814,
},
["Empowered Shadow Lance"] = {
71815,
},
["Phase Transition Cosmetic Beam Orange"] = {
71823,
},
["Phase Transition Cosmetic Beam Green"] = {
71825,
},
["Plague Barrel Transform"] = {
71830,
},
["Image of Nozdormu Transform (DO NOT TRANSLATE)"] = {
71832,
},
["Illusory Diemetradon Aura 2"] = {
71833,
},
["Item - Icecrown 25 Normal Ranged Weapon Proc"] = {
71835,
},
["Item - Icecrown 25 Heroic Ranged Weapon Proc"] = {
71836,
},
["Toxic Wasteling"] = {
71840,
},
["Item - Icecrown 25 Normal Caster Weapon Proc"] = {
71845,
},
["Item - Icecrown 25 Heroic Caster Weapon Proc"] = {
71846,
},
["Critter-Killer Attack"] = {
71847,
},
["Critter-Killer"] = {
71849,
},
["Increase Spell Power"] = {
71851,
71852,
71853,
71860,
},
["Toxic Wasteling Grow"] = {
71854,
},
["Bilgewater Cartel Represent: Force Cast"] = {
71855,
},
["Bilgewater Cartel Banner"] = {
71857,
1218159,
},
["Attack Power 150"] = {
71858,
},
["Disabled Icecrown Teleport"] = {
71862,
71863,
},
["Item - Icecrown 25 Normal Healer Weapon Proc"] = {
71865,
},
["Item - Icecrown 25 Heroic Healer Weapon Proc"] = {
71868,
},
["Item - Icecrown 25 Normal Tank Weapon Proc"] = {
71871,
},
["Item - Icecrown 25 Heroic Tank Weapon Proc"] = {
71873,
},
["Toxic Wasteling Devour"] = {
71874,
},
["Necrotic Touch"] = {
71875,
71877,
71879,
309566,
309567,
315088,
322879,
360261,
},
["Item - Icecrown 25 Normal Slow Melee Weapon Proc"] = {
71876,
},
["Item - Icecrown 25 Heroic Slow Melee Weapon Proc"] = {
71878,
},
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Guzzle Potions"] = {
71893,
},
["Plague Barrel Transform Visual"] = {
71895,
},
["Funeral Offering"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Chaos Bane"] = {
71904,
73422,
355829,
356043,
356046,
357349,
359396,
359435,
359436,
359437,
},
["Soul Fragment"] = {
71905,
82224,
96962,
97131,
137641,
137643,
137645,
137670,
184178,
190257,
203795,
204062,
204255,
204256,
216195,
219712,
219724,
219739,
219741,
264944,
265024,
296967,
296981,
297017,
328957,
345802,
345803,
356042,
421879,
421977,
422427,
1222385,
1223412,
1225208,
1231086,
1286765,
1286772,
1286774,
1286839,
1297886,
1309400,
},
["Strange Tentacle: Base Effect"] = {
71910,
},
["Irresistible Pool Pony"] = {
71914,
},
["Summon Honor's Stand Lumberjack"] = {
71915,
},
["Irresistible Pool Pony: Naga Hatchling Proximity Control - Master"] = {
71917,
},
["Irresistible Pool Pony: Summon Naga Hatchling 02"] = {
71918,
},
["Irresistible Pool Pony: Summon Naga Hatchling 01"] = {
71919,
},
["Feral Leap"] = {
71921,
82828,
100872,
236448,
},
["Talked to Mankrik Cancel"] = {
71922,
},
["Nightmare Cloud"] = {
71939,
71970,
373370,
373371,
373380,
373388,
},
["Twisted Nightmares"] = {
71940,
71941,
},
["Shock Vortex"] = {
71944,
71945,
72037,
72633,
},
["Nightmares"] = {
71946,
122770,
122775,
122777,
191641,
191642,
193069,
200177,
205661,
205662,
209709,
209905,
214712,
221791,
224502,
311124,
311772,
331902,
331903,
},
["Gas Mask Visual (Purple)"] = {
71947,
},
["Copy Damage"] = {
71948,
87230,
125458,
130211,
179505,
180331,
180563,
},
["Frenzied Bloodthirst Visual"] = {
71949,
},
["Radiance Aura"] = {
71953,
288541,
288543,
},
["Holy Champion"] = {
71954,
},
["Focused Attacks"] = {
71955,
},
["Replenishing Rains"] = {
71956,
},
["Scrape Sticky Tar"] = {
71969,
71978,
},
["Hittin' Ya Proc"] = {
71971,
},
["Hittin' Ya Effect"] = {
71972,
},
["Serpent Spit"] = {
71973,
142772,
},
["Serpent Ward"] = {
71974,
142770,
210856,
247568,
247570,
258215,
344727,
344729,
1292499,
1297029,
1297030,
1317601,
},
["Summon Nightmare Portal"] = {
71977,
71987,
72480,
72481,
72482,
72483,
},
["Nightmare Portal Visual (Pre-effect)"] = {
71986,
},
["Vile Fumes"] = {
71988,
},
["Un'Goro Pit Bunny Aura"] = {
71989,
},
["Shadowy Affinity"] = {
71990,
},
["Un'Goro Pit Bunny - Quest Credit"] = {
71991,
},
["Force Player to Summon Lumberjack"] = {
71992,
},
["Frozen Mallet"] = {
71993,
72122,
},
["Nightmare Portal Visual"] = {
71994,
76714,
},
["Summon Manifestation"] = {
71996,
},
["Force Player Add Summons"] = {
71997,
},
["Ruins of Vashj'elan: See Ace Quest Invis 1"] = {
71999,
},
["Player Fortress"] = {
72000,
},
["Surrender Or Else!: Quest Accept"] = {
72001,
},
["Emberstone Cannon Effect"] = {
72009,
},
["Emberstone Cannon"] = {
72013,
},
["Whiteout"] = {
72034,
278541,
372452,
},
["Surrender Or Else!: Kill Credit"] = {
72035,
},
["Whiteout Visual"] = {
72036,
},
["Empowered Shock Vortex"] = {
72038,
72039,
},
["Conjure Empowered Flame"] = {
72040,
},
["Summon Suspicious Mound of Dirt"] = {
72042,
},
["Deluge of Shadow"] = {
72044,
},
["Frozen Torrent"] = {
72045,
},
["Summon Channel Bunny"] = {
72046,
},
["Kinetic Bomb"] = {
72052,
72053,
72080,
},
["Kinetic Bomb Visual"] = {
72054,
},
["Absorption Shield"] = {
72055,
},
["Summon Manifestation AICast"] = {
72056,
},
["Surrender Or Else!: Summon Ace"] = {
72058,
},
["Unstable"] = {
72059,
130977,
133096,
145951,
171937,
172383,
236496,
244638,
264869,
288014,
375509,
474006,
1256785,
1256786,
1290225,
},
["Shroud of Protection"] = {
72065,
},
["Shroud of Spell Warding"] = {
72066,
},
["Place Territorial Fetish"] = {
72070,
},
["Territorial Fetish"] = {
72072,
},
["Surrender Or Else!: Summon Naga Hatchlings"] = {
72073,
},
["Surrender Or Else!: Faceless of the Deep - Beam Effect"] = {
72076,
},
["Surrender Or Else!: Goblin Banner Aura"] = {
72077,
},
["BFGC Cleanup"] = {
72078,
},
["Frozen Orb Health Periodic"] = {
72079,
},
["Random Aggro"] = {
72084,
83878,
},
["Surrender Or Else!: Despawn Summons"] = {
72085,
},
["Surrender Or Else!: Summons Master"] = {
72086,
},
["Kinetic Bomb Knockback"] = {
72087,
},
["Freezing Ground"] = {
72090,
335960,
336389,
345631,
},
["Blood Orb Cast Visual"] = {
72099,
},
["Blood Orb State Visual"] = {
72100,
},
["Genn Vs Sylvanas"] = {
72107,
},
["Banshee's Shield"] = {
72112,
},
["Banshee Queen's Wail"] = {
72113,
},
["Liam Sylvanas Dummy"] = {
72115,
},
["Shoot Liam"] = {
72116,
},
["Un'Goro Pylon Beam Effect - West"] = {
72117,
},
["Surrender Or Else!: Faceless of the Deep - Freeze Anim"] = {
72126,
},
["Un'Goro: Titan Vision (See Invis 03)"] = {
72127,
},
["Un'Goro: Titan Vision (See Invis 03) (5 sec duration)"] = {
72128,
},
["Un'Goro: Titan Invisibility (Invis 03)"] = {
72129,
},
["Spirit Activate Visual"] = {
72130,
},
["Remove Empowered Blood"] = {
72131,
},
["Pain and Suffering"] = {
72133,
74115,
74116,
74117,
93581,
93605,
93608,
93609,
390689,
1215094,
},
["Gorerot Threat"] = {
72135,
},
["Gorerot Periodic"] = {
72136,
},
["Un'Goro Pylon Cosmetic - West"] = {
72138,
},
["Un'Goro Pylon Cosmetic - North"] = {
72139,
},
["Un'Goro Pylon Beam Effect - North"] = {
72140,
},
["Un'Goro Pylon Beam Effect - East"] = {
72141,
},
["Un'Goro Pylon Cosmetic - East"] = {
72142,
},
["Orange Blight Residue"] = {
72144,
},
["Green Blight Residue"] = {
72145,
},
["Quest - J.D. Collie - Any Pylon Quest Completed"] = {
72150,
},
["Quest - J.D. Collie - Any Pylon Quest Completed Forcecast"] = {
72152,
},
["Thirst Quenched"] = {
72154,
},
["Harvest Blight Specimen"] = {
72155,
},
["Illusory Bloodpetal"] = {
72156,
},
["Quest Phase 06"] = {
72157,
},
["The Shaper's Terrace - Portal to Terrace Effect"] = {
72158,
},
["The Shaper's Terrace - Portal to Terrace"] = {
72159,
},
["The Shaper's Terrace - Portal to Marshal's Stand Effect"] = {
72160,
},
["The Shaper's Terrace - Portal to Marshal's Stand"] = {
72161,
},
["Return to Nablya"] = {
72165,
},
["Ever Watching From Above - Bloodpetal Aura"] = {
72168,
},
["Call Blood Beast"] = {
72172,
72173,
72356,
72357,
72358,
},
["Illusory Pterrordax"] = {
72174,
},
["Ever Watching From Above - Pterrordax Teleport Effect"] = {
72175,
},
["Blood Link"] = {
72176,
72178,
72195,
72202,
276091,
355761,
355767,
355768,
355769,
355804,
357347,
359395,
359420,
359421,
359422,
},
["Pterrordash"] = {
72177,
},
["Ever Watching From Above - Pterrordax Aura"] = {
72179,
},
["Aggro Nearest Slave"] = {
72180,
},
["Illusory Gorilla"] = {
72181,
},
["Ever Watching From Above - Gorilla Teleport Effect"] = {
72182,
},
["Gorilla Knowledge"] = {
72183,
},
["Stomper Knowledge"] = {
72184,
},
["Thunderer Knowledge"] = {
72185,
},
["Ever Watching From Above - Gorilla Kill Credit"] = {
72186,
},
["Ever Watching From Above - Gorilla Aura"] = {
72187,
},
["Illusory Diemetradon"] = {
72189,
},
["Humanoid Bites"] = {
72190,
},
["Ever Watching From Above - Diemetradon Teleport Effect"] = {
72191,
},
["Ever Watching From Above - Diemetradon Kill Credit"] = {
72192,
},
["Ever Watching From Above - Pterrordax Kill Credit"] = {
72193,
},
["Ever Watching From Above - Diemetradon Aura"] = {
72197,
},
["Tortured Enrage"] = {
72203,
},
["Jump Charge Unit"] = {
72204,
82101,
86212,
124388,
124497,
305768,
},
["Mograine Forge Beam II"] = {
72209,
},
["Bony Armor"] = {
72210,
},
["Summon Shadowmourne Bunny"] = {
72212,
},
["Summon Shadowmourne Axe"] = {
72213,
},
["Gastric Bloat"] = {
72214,
72219,
72231,
212383,
},
["Frost Trap Aura"] = {
72217,
80019,
},
["Luck of the Draw"] = {
72221,
},
["Cursed Arrow"] = {
72222,
},
["Gastric Explosion"] = {
72227,
},
["Weakened Spirit"] = {
72232,
191995,
},
["Summon General Warhowl"] = {
72236,
},
["Ever Watching From Above - Bloodpetal Objective Complete Effect"] = {
72237,
},
["Summon Sylvanas"] = {
72238,
85150,
186524,
186551,
186563,
366540,
},
["Summon Master"] = {
72239,
167419,
},
["B.C. Eliminator"] = {
72240,
},
["Ever Watching From Above - Bloodpetal Teleport Effect"] = {
72241,
},
["Zero Energy + Zero Regen"] = {
72242,
},
["Free The Captives: Summon Oomlot Shaman"] = {
72243,
},
["Ithis' Twister"] = {
72244,
},
["Summon Crenshaw"] = {
72245,
},
["Iron Bomb"] = {
72246,
72247,
159386,
168404,
168406,
},
["Discarded Supplies Call For Help Forcecast"] = {
72248,
},
["Fire of the Seas"] = {
72250,
},
["Mark of the Fallen Champion"] = {
72254,
72255,
72256,
72260,
72293,
},
["Remove Marks of the Fallen Champion"] = {
72257,
},
["Ice Shot"] = {
72268,
},
["Vile Gas Trigger"] = {
72285,
},
["Invincible"] = {
72286,
},
["Vile Gas Trigger Summon"] = {
72287,
},
["Frost Infusion Quest Credit"] = {
72289,
},
["Frost-Imbued Blade"] = {
72290,
},
["Frost Infusion"] = {
72292,
371887,
372565,
372568,
373727,
386046,
1308625,
},
["Eating Refugees"] = {
72294,
},
["Malleable Goo Summon"] = {
72298,
},
["Malleable Goo Summon Trigger"] = {
72299,
},
["Blood Beam Visual RLeg"] = {
72301,
},
["Blood Beam Visual LLeg"] = {
72302,
},
["Blood Beam Visual LHand"] = {
72303,
},
["Blood Beam Visual RHand"] = {
72304,
},
["Soul Barrage"] = {
72305,
255982,
271031,
271033,
271034,
271038,
275448,
287535,
287548,
287556,
1277099,
1280307,
1292384,
1292391,
},
["Twilight Bloodbolt Visual"] = {
72313,
},
["Circle of Destruction"] = {
72320,
},
["BFGC - Attempt to Start"] = {
72328,
},
["Envenomed Dagger Throw"] = {
72333,
},
["Rocket Delivery Impact"] = {
72337,
},
["Launch Life Rocket"] = {
72339,
},
["Teleport Players on Victory"] = {
72340,
186426,
},
["Hallucinatory Creature"] = {
72341,
},
["Hallucination"] = {
72342,
72343,
72344,
150693,
150694,
150695,
150696,
154137,
154219,
154260,
154280,
188821,
188828,
188879,
188880,
188882,
201765,
203140,
220140,
400160,
},
["Lock Players and Tap Chest"] = {
72346,
72347,
},
["Summon Rocket Rescue Boat"] = {
72348,
},
["BFGC Complete"] = {
72349,
},
["Liam Slain Dummy"] = {
72361,
},
["Well of Corruption"] = {
72362,
},
["Corrupted Flesh"] = {
72363,
},
["Rocket Rescue Pack Blastoff"] = {
72364,
75710,
},
["Blood Power"] = {
72370,
72371,
},
["Terenas Menethil"] = {
72372,
},
["Rocket Pack Ignited"] = {
72374,
},
["Call Out Target"] = {
72375,
},
["Blood Nova"] = {
72378,
72379,
72380,
257252,
323544,
332335,
454008,
1277694,
},
["Turtle Power"] = {
72381,
125343,
125349,
},
["Turtle Power Channel"] = {
72382,
},
["Corrupted Touch"] = {
72383,
149207,
149209,
185494,
206019,
206020,
318785,
318788,
318875,
318880,
},
["Despawn Forsaken"] = {
72384,
},
["Banshee Threat"] = {
72386,
},
["Banshee Periodic"] = {
72387,
},
["On Viewing Platform"] = {
72388,
},
["Hopelessness"] = {
72390,
72391,
72393,
72395,
72396,
72397,
237725,
237728,
297574,
297582,
297593,
297598,
361993,
365958,
365962,
365966,
365971,
368660,
},
["Reverse Cast Turtle Ride"] = {
72394,
},
["Broken Frostmourne"] = {
72398,
72399,
72405,
},
["Mutated Transformation Mirror Name"] = {
72401,
72402,
},
["Summon Broken Frostmourne"] = {
72406,
72407,
73017,
73021,
74081,
},
["Rune of Blood"] = {
72408,
72409,
72410,
},
["Shadowmourne Quest Accept"] = {
72411,
},
["Frostforged Champion"] = {
72412,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Frostforged Defender"] = {
72414,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Frostforged Sage"] = {
72416,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Chilling Knowledge"] = {
72418,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Summon Terenas"] = {
72420,
},
["Quivering Strike"] = {
72422,
},
["Mass Resurrection"] = {
72423,
72429,
113134,
151170,
212036,
360447,
398418,
398427,
461532,
1215250,
},
["Life Infusion"] = {
72424,
72465,
315603,
315668,
326683,
356188,
385940,
397354,
},
["Impending Despair"] = {
72426,
119583,
},
["Despair Stricken"] = {
72428,
119584,
},
["Defiling Horror"] = {
72435,
341945,
},
["Gaseous Bloat Dummy Targeted"] = {
72437,
},
["Mutated Plague"] = {
72451,
72454,
72745,
},
["Soul Preservation"] = {
72466,
},
["Summon Alexandros"] = {
72468,
},
["Alexandros Spawn"] = {
72469,
},
["Captured Riding Bat"] = {
72472,
},
["Fly Back"] = {
72473,
72849,
},
["HFS General Dummy"] = {
72474,
},
["HFS General Dummy Forcecast"] = {
72475,
},
["AI Cast HFS Master"] = {
72476,
},
["Summon Spirits"] = {
72478,
115148,
},
["Summon A-Me 01 Slow"] = {
72514,
},
["A-Me 01 Escort Quest Credit"] = {
72515,
},
["Summon A-Me 01 Med"] = {
72516,
},
["Summon A-Me 01 Fast"] = {
72517,
},
["Discarded Supplies Call For Help"] = {
72519,
},
["Throw Burning Rum"] = {
72520,
},
["Shadowmourne Visual Low"] = {
72521,
},
["Shadowmourne Visual High"] = {
72523,
},
["Summon Pimento Vehicle"] = {
72524,
},
["Killing Ice"] = {
72531,
},
["Semaphore Officer's Flags"] = {
72534,
},
["Call Megs"] = {
72547,
},
["Terenas Loses Inside"] = {
72572,
},
["Free The Captives: Dummy to Goblin On Death"] = {
72580,
},
["Body And Soul: Summon Yngwie's Corpse"] = {
72592,
},
["Restore Soul"] = {
72595,
73650,
256949,
256950,
257246,
},
["Summon Northwatch Gryphon"] = {
72596,
72609,
},
["Dragging Yngwie's Body"] = {
72599,
},
["Force Cast Summon Gryphon"] = {
72600,
72610,
},
["Summon Devilsaur Queen"] = {
72601,
},
["Rocket Barrage Periodic Trigger"] = {
72602,
},
["Body And Soul: Send Spawn Event"] = {
72604,
},
["Body And Soul: AICast Throw Yngwie's Body"] = {
72605,
},
["Give Armor"] = {
72612,
},
["Naxxramas Teleport - Sapphiron Exit"] = {
72613,
},
["Body And Soul: Blue Flame"] = {
72614,
},
["Throw Maximillian's Armor"] = {
72616,
},
["Naxxramas Teleport - Sapphiron Entry"] = {
72617,
},
["Mutated Plague Clear"] = {
72618,
},
["Update Pimento's Spells"] = {
72626,
},
["Anti-Magic Zone (Small)"] = {
72628,
},
["Well of Souls (Small)"] = {
72630,
},
["Body And Soul: Yngwie's Body Dragging Aura"] = {
72631,
},
["Body And Soul: Yngwie's Body Dragging Trigger"] = {
72632,
},
["Body And Soul: Yngwie's Body Dragging Aura Offtime"] = {
72634,
},
["Body And Soul: Throw Yngwie's Body"] = {
72642,
},
["Body And Soul: AICast Send Spawn Event"] = {
72643,
},
["Body And Soul: Yngwie's Body Transform"] = {
72646,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Saw Barrage Periodic Trigger"] = {
72653,
},
["Saw Barrage"] = {
72654,
},
["Body And Soul: Despawn Summons"] = {
72655,
},
["Body And Soul: Character Force Cast From Gossip"] = {
72656,
},
["Body And Soul: Create Yngwie's Body"] = {
72658,
},
["Throw Hyena Chunk"] = {
72659,
},
["Burning Pirates"] = {
72660,
},
["Silithid Bait Spawns"] = {
72661,
},
["Quest Phase 07"] = {
72676,
},
["Summon Wrangled Silithid"] = {
72677,
},
["Force Player to Summon Captured Silithid"] = {
72678,
},
["Harvested Soul"] = {
72679,
73028,
209087,
},
["Wrangling a Silithid"] = {
72681,
},
["Update Cathedral Auras"] = {
72683,
},
["Cannon Fodder Kill"] = {
72685,
},
["Rope Ladder - Port Side - Forcecast"] = {
72686,
80692,
},
["Rope Ladder - Port Side"] = {
72689,
80693,
},
["Rope Ladder - Starboard Side - Forcecast"] = {
72690,
},
["Rope Ladder - Starboard Side"] = {
72691,
},
["I Am a Rowboat (Breath)"] = {
72692,
},
["Town-In-A-Box: Under Attack: Fire Cannon - NPC"] = {
72695,
},
["I Am a Rowboat (Head)"] = {
72697,
},
["Charge Target Dest (No Log)"] = {
72700,
107981,
183537,
},
["Summon Tidecrusher"] = {
72707,
},
["Tidecrusher Jumpcharge"] = {
72709,
},
["Rowboat Sinks"] = {
72710,
},
["Summon Souls"] = {
72711,
273081,
273082,
273083,
273084,
273085,
1289040,
},
["Falric/Marwyn Spawn Aura"] = {
72712,
},
["Resistant Skin"] = {
72723,
},
["Valithria Immunities"] = {
72724,
},
["Frostmourne Despawn"] = {
72726,
},
["Cosmetic - Plague Strike State - Green"] = {
72727,
},
["Frostmourne Equip"] = {
72729,
},
["Control Swarmer"] = {
72736,
},
["Fire the Battery"] = {
72741,
},
["Will of the Forsaken Cooldown Trigger"] = {
72752,
},
["Northwatch Battery Impact"] = {
72755,
},
["PvP - Racial + PvP Trinket Shared Trigger (DPS + Tanks)"] = {
72757,
},
["Force Player to Ride Rocket Rescue Vehicle"] = {
72759,
},
["General Trigger 1 (Target Summoner)"] = {
72760,
},
["Gilneas - Carriage Ride"] = {
72761,
},
["Rocket Rescue Boat Entry Trigger"] = {
72765,
},
["Pheromone Trail"] = {
72766,
123106,
123120,
},
["Summon Carriage"] = {
72767,
},
["Scent of Blood"] = {
72769,
72771,
81690,
123857,
124389,
124390,
124434,
125478,
126063,
169752,
193532,
196801,
196828,
196838,
198800,
210663,
210664,
213887,
213888,
270588,
277679,
277731,
285564,
285646,
322871,
342794,
381799,
394080,
1265355,
1265399,
1310378,
1310428,
1310433,
1310434,
},
["Abracadaver!"] = {
72770,
},
["Summon Stout Mountain Horse"] = {
72772,
},
["Forcecast Summon Stout Mountain Horse"] = {
72773,
},
["Gilneas - Tal'doren - Summon Lorna"] = {
72774,
},
["Gilneas - Tal'doren - Summon Godfrey"] = {
72775,
},
["Gilneas - Tal'doren - Summon Greymane"] = {
72776,
},
["Tal'doren Master"] = {
72777,
},
["Cosmetic - Plague Strike State - Red"] = {
72778,
},
["Last Stand Complete"] = {
72788,
72799,
},
["Learn Worgen Racials 1"] = {
72792,
},
["Transforming"] = {
72794,
350175,
418584,
},
["Icebound Frostbrood Vanquisher"] = {
72807,
},
["Bloodbathed Frostbrood Vanquisher"] = {
72808,
},
["Tal'doren Event Cleanup"] = {
72818,
},
["Lorna Pings Crowley"] = {
72819,
},
["Forcecast Lorna Pings Crowley"] = {
72820,
},
["Godfrey Pings Crowley"] = {
72821,
},
["Forcecast Godfrey Pings Crowley"] = {
72822,
},
["Greymane Pings Crowley"] = {
72823,
},
["Forcecast Greymane Pings Crowley"] = {
72824,
},
["Forcecast Tal'doren Cleanup"] = {
72825,
},
["Forcecast Tal'doren Master"] = {
72829,
},
["Volatile Experiment"] = {
72840,
},
["B.C. Eliminator: Fire Cannon - Cover"] = {
72844,
},
["Plague Avoidance"] = {
72846,
},
["Place Blessed Offerings"] = {
72853,
},
["Learn Two Forms"] = {
72857,
},
["Cosmetic - Stun (no Head Swirl)"] = {
72866,
388097,
},
["Worgen Bite"] = {
72870,
},
["Flags"] = {
72880,
},
["Recently Infected"] = {
72884,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Trigger"] = {
72885,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Effect"] = {
72886,
},
["Super Booster Rocket Boots"] = {
72887,
72891,
},
["Zombies vs. Super Booster Rocket Boots: Summon Spell"] = {
72889,
},
["Paxton's Field Gun"] = {
72894,
},
["Firing Field Cannon"] = {
72896,
},
["Zombies vs. Super Booster Rocket Boots: AICast on Enter Seat"] = {
72897,
},
["Start Halls of Reflection Quest AE"] = {
72900,
},
["Forcecast Fire Cannon"] = {
72909,
},
["Arthas Teleporter Ceremony"] = {
72915,
},
["Maximillian Shield Toss"] = {
72916,
},
["Maximillian's Healing Aura"] = {
72917,
},
["Achievement"] = {
72928,
72959,
158942,
186489,
186493,
216968,
229676,
298316,
328808,
392838,
},
["Zombie Transformation"] = {
72935,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Nord"] = {
72936,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Sor"] = {
72937,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Ost"] = {
72938,
},
["Three Little Pygmies: Turtle Power"] = {
72939,
},
["Three Little Pygmies: Soul Missile"] = {
72941,
},
["Cosmetic - Explode, then Burn"] = {
72942,
317961,
},
["Zombies vs. Super Booster Rocket Boots: New Boots from Gossip"] = {
72948,
},
["Summon Burning Orc"] = {
72950,
},
["Force Player to Summon Rocket Rescue Boat"] = {
72956,
},
["Call of the Shoveltusk"] = {
72957,
},
["Rot Worm"] = {
72962,
},
["Flesh-eating Bite"] = {
72967,
},
["Rocket Boot Boost: Destroy Quest Accept"] = {
72970,
},
["Rockin' Powder Infused Rocket Boots"] = {
72971,
74028,
},
["Mind-Controlled Swarmer"] = {
72976,
},
["Force Player to Summon Mind-Controlled Swarmer"] = {
72977,
},
["Unleash Rageroar"] = {
72978,
178663,
},
["Force Player to Cast Event"] = {
72979,
},
["Refurbished Ogre Suit"] = {
72984,
},
["Generic Gossip Trigger"] = {
72990,
},
["Volcanoth!: Earthquake"] = {
72993,
},
["Shadow's Edge"] = {
72995,
},
["Force Player to cast Generic Gossip Trigger"] = {
72997,
},
["Volcanoth!: Bootzooka - Extra FX"] = {
73000,
},
["BFGC - Teleport Location 1"] = {
73002,
},
["BFGC - Teleport Location 2"] = {
73006,
},
["BFGC - Teleport Location 3"] = {
73007,
},
["BFGC - Teleport Location 4"] = {
73008,
},
["BFGC - Teleport Location 5"] = {
73009,
},
["BFGC - Teleport Location 6"] = {
73010,
},
["BFGC - Teleport Location 7"] = {
73011,
},
["Teleport to Action"] = {
73012,
},
["Shadow Surge"] = {
73013,
210541,
221732,
221734,
330106,
330299,
330456,
444269,
467936,
},
["Frost Surge"] = {
73014,
},
["Volcanoth!: Cosmetic Flame Breath"] = {
73016,
},
["Rogue Class Crit/Dodge Debuff"] = {
73059,
},
["Volcanoth!: Kill Credit"] = {
73060,
},
["Quest Phase 08"] = {
73065,
},
["Bootzooka"] = {
73066,
},
["Throw Morsel"] = {
73068,
},
["Incite Terror"] = {
73070,
434151,
458478,
},
["Taunt Morbidus"] = {
73075,
},
["Frostmourne Room Teleport Visual"] = {
73078,
},
["Volcanoth!: Fire Jet"] = {
73080,
},
["Deploy Radiageigatron"] = {
73082,
},
["Summon Lilian Voss"] = {
73084,
91874,
202758,
202837,
},
["Summon Deathknell Scourge"] = {
73085,
},
["Summon Random Undead"] = {
73086,
},
["Imminent Death!"] = {
73090,
},
["Volcanic Breath"] = {
73097,
},
["Scarlet Cannibalize Tracking Aura"] = {
73099,
},
["Scarlet Cannibalize Spacer Aura"] = {
73101,
},
["Old Friends: Summon Flying Bomber"] = {
73105,
},
["Deathknell - Class Credit Periodic"] = {
73106,
},
["Deathknell - Class Credit Forcecast"] = {
73107,
},
["Murloc Leash"] = {
73108,
95847,
},
["Summon Captured Vile Fin Puddlejumper"] = {
73109,
},
["Summon Puddlejumper: Force Cast"] = {
73110,
},
["Old Friends: Giant Fireball Bunny State - Trigger"] = {
73111,
},
["Old Friends: Sassy Yell 02"] = {
73112,
},
["Volcanoth!: Flying Bomber's Rope Ladder"] = {
73116,
},
["Gathering"] = {
73123,
155095,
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
369822,
369896,
370440,
370443,
374579,
375491,
385211,
408789,
411452,
416681,
461181,
461361,
469037,
1223540,
1223541,
1230794,
1243490,
1246632,
1246661,
1251312,
1275755,
1294428,
1295889,
1309429,
},
["Volcanoth!: Imminent Death Area Controller"] = {
73125,
},
["Old Friends: Summon Giant Fireball Bunny"] = {
73127,
},
["Summon Zuni (Lvl 4) Aura"] = {
73130,
},
["Summon Zuni (Lvl 4)"] = {
73131,
},
["Zuni Guardian Aura"] = {
73132,
},
["Frightened Tadpole"] = {
73133,
},
["Tadpole Frightening Aura"] = {
73134,
},
["Old Friends: Quest Accept & Bind"] = {
73135,
},
["Summon Vine with Ground Burst"] = {
73136,
},
["Sassy's Flying Machine"] = {
73137,
},
["Bramblestaff"] = {
73141,
},
["Old Friends: Flying Bomber's Rope Ladder"] = {
73149,
},
["Summon Worgen Infiltrator"] = {
73150,
},
["Green Runes"] = {
73151,
},
["Old Friends: Despawn Summons"] = {
73153,
},
["Volcanoth!: Dummy to Sassy Hardwrench"] = {
73156,
},
["Vol'jin's Vision Smoke"] = {
73158,
},
["Play Movie"] = {
73159,
93477,
107000,
110112,
226860,
226866,
226867,
228642,
228643,
228644,
231376,
231377,
231378,
231379,
231380,
278255,
279138,
279140,
280063,
285576,
285578,
292716,
293695,
298912,
298913,
298914,
298917,
298918,
298919,
298920,
298924,
325721,
328580,
340763,
342162,
350393,
359204,
364196,
381709,
382634,
382711,
382714,
382715,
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
["Vigilance"] = {
73162,
114030,
122710,
454679,
454680,
},
["Cosmetic - Corpse Explosion"] = {
73163,
251295,
},
["Tap Valanar"] = {
73164,
73165,
},
["Worgen Infiltrator - Summon Stealth Trail"] = {
73167,
},
["Rites of Vision"] = {
73169,
},
["Tear Gas Periodic Trigger"] = {
73170,
},
["Old Friends: Area Trigger 1 Bunny to Character"] = {
73171,
},
["Old Friends: Giant Fireball Bunny Fiery End"] = {
73172,
},
["Call of the Shoveltusk <DND>"] = {
73175,
73176,
},
["Summon Worgen Dust Bunny"] = {
73179,
},
["Summon Shadow of Agamand"] = {
73180,
},
["Old Friends: Giant Fireball Bunny State - Visual 01"] = {
73181,
},
["Old Friends: Giant Fireball Bunny State - Visual 02"] = {
73182,
},
["Summon Shadow of Agamand - Force Cast"] = {
73183,
},
["Summon Shadow of Agamand (NPC Version)"] = {
73184,
},
["Old Friends: Sassy Yell 03"] = {
73185,
},
["Old Friends: Area Trigger 2 Bunny to Character"] = {
73186,
},
["Old Friends: Area Trigger 3 Bunny to Character"] = {
73187,
},
["Old Friends: Sassy Yell 04"] = {
73188,
},
["Old Friends: Flying Bomber's On Fire"] = {
73191,
},
["Old Friends: Flying Bomber's Smoking"] = {
73192,
},
["Volcanoth!: Volcanoth Dead Explosion"] = {
73193,
},
["Volcanoth!: Summon Volcanoth Dead Explosion Bunny"] = {
73194,
},
["Old Friends: Area Trigger 4 Bunny to Character"] = {
73195,
},
["Old Friends: Sassy Yell 05"] = {
73196,
},
["Old Friends: Area Trigger 5 Bunny to Character"] = {
73197,
},
["Old Friends: Sassy Yell 06"] = {
73198,
},
["Toys - Silithid Explosives"] = {
73199,
},
["Old Friends: Sassy Yell 07"] = {
73200,
},
["Old Friends: Area Trigger 6 Bunny to Character"] = {
73201,
},
["Old Friends: Bomber Speed Up"] = {
73203,
},
["Force Reaction Silithid"] = {
73204,
},
["See Quest Invis 4"] = {
73206,
82336,
84190,
85311,
88516,
88654,
92549,
97744,
102194,
102872,
104566,
104618,
105096,
105397,
106111,
108835,
110053,
113702,
127456,
},
["Sense Pheromones"] = {
73207,
},
["Summon Possessed Bloodtalon Thrasher"] = {
73208,
},
["Forcecast Summon Bloodtalon Thrasher"] = {
73209,
},
["Show Mirror"] = {
73210,
},
["Detonate Silithid"] = {
73211,
},
["Emote - Shout (No Sheath)"] = {
73213,
},
["Teleport to Narain Soothfancy"] = {
73214,
},
["Hazzali Hive Credit Spell"] = {
73215,
},
["Old Friends: Area Trigger 7 Bunny to Character"] = {
73216,
},
["Old Friends: Sassy Yell 08"] = {
73217,
},
["Emote - Sit (No Sheath)"] = {
73220,
},
["Bold Carnelian"] = {
73222,
},
["Delicate Carnelian"] = {
73223,
},
["Flashing Carnelian"] = {
73224,
},
["Brilliant Carnelian"] = {
73225,
},
["Precise Carnelian"] = {
73226,
},
["Solid Zephyrite"] = {
73227,
},
["Sparkling Zephyrite"] = {
73228,
},
["Stormy Zephyrite"] = {
73229,
},
["Rigid Zephyrite"] = {
73230,
},
["Subtle Alicite"] = {
73231,
},
["Smooth Alicite"] = {
73232,
},
["Mystic Alicite"] = {
73233,
},
["Quick Alicite"] = {
73234,
},
["Earthquake Trigger"] = {
73235,
},
["Fractured Alicite"] = {
73239,
},
["Sovereign Nightstone"] = {
73240,
},
["Shifting Nightstone"] = {
73241,
},
["Defender's Nightstone"] = {
73242,
},
["Timeless Nightstone"] = {
73243,
},
["Guardian's Nightstone"] = {
73244,
},
["Purified Nightstone"] = {
73245,
},
["Etched Nightstone"] = {
73246,
},
["Glinting Nightstone"] = {
73247,
},
["Retaliating Nightstone"] = {
73248,
},
["Veiled Nightstone"] = {
73249,
},
["Accurate Nightstone"] = {
73250,
},
["Pirate-Destroying Bomb Impact"] = {
73256,
},
["Pirate-Destroying Bomb"] = {
73257,
},
["Polished Hessonite"] = {
73258,
},
["Resolute Hessonite"] = {
73259,
},
["Inscribed Hessonite"] = {
73260,
},
["Deadly Hessonite"] = {
73262,
},
["Potent Hessonite"] = {
73263,
},
["Fierce Hessonite"] = {
73264,
},
["Deft Hessonite"] = {
73265,
},
["Reckless Hessonite"] = {
73266,
},
["Skillful Hessonite"] = {
73267,
},
["Adept Hessonite"] = {
73268,
},
["Fine Hessonite"] = {
73269,
},
["Artful Hessonite"] = {
73270,
},
["Keen Hessonite"] = {
73271,
},
["Regal Jasper"] = {
73272,
},
["Nimble Jasper"] = {
73273,
},
["Jagged Jasper"] = {
73274,
},
["Piercing Jasper"] = {
73275,
},
["Steady Jasper"] = {
73276,
},
["Forceful Jasper"] = {
73277,
},
["Lightning Jasper"] = {
73278,
},
["Puissant Jasper"] = {
73279,
},
["Zen Jasper"] = {
73280,
},
["Sensei's Jasper"] = {
73281,
},
["Rifle Stand"] = {
73282,
277198,
279937,
},
["Creature Sparkle Vision Aura"] = {
73283,
},
["Creature Sparkles"] = {
73284,
},
["Rifle Shouldered"] = {
73285,
279951,
},
["Rifle Ready"] = {
73286,
73911,
279953,
},
["Place Candle of Beckoning"] = {
73287,
},
["Idle .1 sec"] = {
73289,
},
["Repair Figurine - Demon Panther"] = {
73290,
},
["Stormsnout Burger Blast"] = {
73293,
},
["Fire of the Seas Energy Beam"] = {
73294,
},
["Summon Manifestation Aura"] = {
73295,
},
["Stamp Out Fire of the Seas"] = {
73296,
},
["Freezing Burst"] = {
73297,
321893,
},
["Crazy Mana Regen"] = {
73299,
},
["Summon Zuni (Lvl 2)"] = {
73302,
},
["Summon Zuni (Lvl 2) Forcecast"] = {
73303,
},
["Shadowy Aura"] = {
73304,
247836,
},
["Shadowy Aura - Uber"] = {
73305,
},
["Summon Lilian Voss (Guardian)"] = {
73306,
},
["Lilian's Brain Burst"] = {
73307,
},
["Lilian's Shadow Hop"] = {
73308,
407583,
},
["Lilian's Death Grip"] = {
73309,
407584,
},
["Alliance Defense Credit"] = {
73310,
},
["Summon Horde"] = {
73311,
180923,
181907,
181910,
},
["Summon 4 Horde"] = {
73312,
},
["Crimson Deathcharger"] = {
73313,
},
["Summon Rocket Rescue Boat Alliance"] = {
73314,
},
["Force Player to Summon Rocket Rescue Boat A"] = {
73315,
},
["Illustrious Grand Master Jewelcrafter"] = {
73319,
},
["Frostborn Illusion"] = {
73320,
},
["Level Up Effect - Blue"] = {
73322,
},
["Portal: Dalaran"] = {
73324,
135253,
},
["Leap of Faith"] = {
73325,
92832,
92833,
95751,
97640,
97817,
173133,
335355,
335373,
335389,
336471,
346428,
346429,
384975,
440206,
441464,
441467,
441471,
441472,
449003,
},
["Tabard of the Lightbringer"] = {
73326,
},
["Repel The Paratroopers: Summon Alliance Paratrooper"] = {
73327,
},
["Emote - Question (No Sheath)"] = {
73330,
},
["Lament of the Highborne"] = {
73331,
73332,
73333,
},
["Vanira's Recall"] = {
73334,
},
["Bold Inferno Ruby"] = {
73335,
},
["Delicate Inferno Ruby"] = {
73336,
},
["Flashing Inferno Ruby"] = {
73337,
},
["Brilliant Inferno Ruby"] = {
73338,
},
["Precise Inferno Ruby"] = {
73339,
},
["Solid Ocean Sapphire"] = {
73340,
},
["Sparkling Ocean Sapphire"] = {
73341,
},
["Stormy Ocean Sapphire"] = {
73343,
},
["Rigid Ocean Sapphire"] = {
73344,
},
["Subtle Amberjewel"] = {
73345,
},
["Smooth Amberjewel"] = {
73346,
},
["Mystic Amberjewel"] = {
73347,
},
["Quick Amberjewel"] = {
73348,
},
["Fractured Amberjewel"] = {
73349,
},
["Sovereign Demonseye"] = {
73350,
},
["Shifting Demonseye"] = {
73351,
},
["Defender's Demonseye"] = {
73352,
},
["Timeless Demonseye"] = {
73353,
},
["Guardian's Demonseye"] = {
73354,
},
["Purified Demonseye"] = {
73355,
},
["Etched Demonseye"] = {
73356,
},
["Glinting Demonseye"] = {
73357,
},
["Retaliating Demonseye"] = {
73358,
},
["Veiled Demonseye"] = {
73359,
},
["Accurate Demonseye"] = {
73360,
},
["Polished Ember Topaz"] = {
73361,
},
["Resolute Ember Topaz"] = {
73362,
},
["Cosmetic - Parachute (Visual Only - Underwater Cancel)"] = {
73363,
},
["Inscribed Ember Topaz"] = {
73364,
},
["Deadly Ember Topaz"] = {
73365,
},
["Potent Ember Topaz"] = {
73366,
},
["Fierce Ember Topaz"] = {
73367,
},
["Deft Ember Topaz"] = {
73368,
},
["Reckless Ember Topaz"] = {
73369,
},
["Skillful Ember Topaz"] = {
73370,
},
["Adept Ember Topaz"] = {
73371,
},
["Fine Ember Topaz"] = {
73372,
},
["Artful Ember Topaz"] = {
73373,
},
["Keen Ember Topaz"] = {
73374,
},
["Regal Dream Emerald"] = {
73375,
},
["Nimble Dream Emerald"] = {
73376,
},
["Jagged Dream Emerald"] = {
73377,
},
["Piercing Dream Emerald"] = {
73378,
},
["Steady Dream Emerald"] = {
73379,
},
["Forceful Dream Emerald"] = {
73380,
},
["Lightning Dream Emerald"] = {
73381,
},
["Puissant Dream Emerald"] = {
73382,
},
["Zen Dream Emerald"] = {
73383,
},
["Sensei's Dream Emerald"] = {
73384,
},
["I Am the Law"] = {
73385,
},
["Freak Out"] = {
73386,
},
["Clap 'em in Irons"] = {
73387,
},
["Repel The Paratroopers: Shoot - Cover"] = {
73388,
},
["Repel The Paratroopers: Counter"] = {
73390,
},
["Cosmetic - Alpha State 100%"] = {
73391,
},
["Mana Stream Totem"] = {
73393,
},
["Mana Stream"] = {
73394,
},
["Bold Chimera's Eye"] = {
73396,
},
["Delicate Chimera's Eye"] = {
73397,
},
["Flashing Chimera's Eye"] = {
73398,
},
["Brilliant Chimera's Eye"] = {
73399,
},
["Precise Chimera's Eye"] = {
73400,
},
["Solid Chimera's Eye"] = {
73401,
},
["Sparkling Chimera's Eye"] = {
73402,
},
["Stormy Chimera's Eye"] = {
73403,
},
["Rigid Chimera's Eye"] = {
73404,
},
["Subtle Chimera's Eye"] = {
73405,
},
["Smooth Chimera's Eye"] = {
73406,
},
["Mystic Chimera's Eye"] = {
73407,
},
["Quick Chimera's Eye"] = {
73408,
},
["Fractured Chimera's Eye"] = {
73409,
},
["Don't Miss!"] = {
73411,
},
["Mine Disposal, The Goblin Way: See Invisibility 01"] = {
73415,
},
["Satchel of Grenades"] = {
73417,
},
["Ambassador Gaines is Hostage"] = {
73418,
},
["Ambassador Gaines is Freed"] = {
73419,
},
["Mine Disposal, The Goblin Way: Satchel of Grenades - Effect"] = {
73425,
},
["See Invis 1"] = {
73426,
},
["Pride of Kezan"] = {
73427,
},
["The Pride Of Kezan: Leaving Area Warning"] = {
73428,
},
["The Pride Of Kezan: Summon the Pride of Kezan"] = {
73430,
},
["The Pride Of Kezan: Force Cast Summon Bomber From Gossip"] = {
73431,
},
["Soul Scar"] = {
73432,
},
["Summon Captured Vile Fin Minor Oracle"] = {
73433,
},
["Summon Minor Oracle: Force Cast"] = {
73434,
},
["See Quest Invis 01 (Speckle)"] = {
73437,
},
["See Quest Invis 02 (Sparky)"] = {
73438,
},
["Speckle Invisibility"] = {
73439,
},
["Sparky Invisibility"] = {
73440,
},
["Summon Captured Bughunter"] = {
73441,
},
["Bulwark to Brill"] = {
73442,
},
["Sanders Hanging"] = {
73443,
},
["Sanders Foot Noose"] = {
73444,
},
["The Pride Of Kezan: Flight Speed Aura"] = {
73446,
},
["Chains of Bondage"] = {
73447,
73448,
73449,
},
["Repose"] = {
73450,
368841,
},
["Lilian's Shadow Hop - Event"] = {
73453,
},
["The Pride Of Kezan: Parachute - Master"] = {
73455,
},
["Tame Vampiric Duskbat"] = {
73458,
73461,
},
["Tame Plagued Bruin"] = {
73459,
73462,
},
["Tame Vicious Night Web Spider"] = {
73460,
73463,
},
["Fleet Shadowspirit Diamond"] = {
73464,
},
["Chaotic Shadowspirit Diamond"] = {
73465,
},
["Bracing Shadowspirit Diamond"] = {
73466,
},
["Eternal Shadowspirit Diamond"] = {
73467,
},
["Austere Shadowspirit Diamond"] = {
73468,
},
["Effulgent Shadowspirit Diamond"] = {
73469,
},
["Ember Shadowspirit Diamond"] = {
73470,
},
["Revitalizing Shadowspirit Diamond"] = {
73471,
},
["Destructive Shadowspirit Diamond"] = {
73472,
},
["Powerful Shadowspirit Diamond"] = {
73473,
},
["Enigmatic Shadowspirit Diamond"] = {
73474,
},
["Impassive Shadowspirit Diamond"] = {
73475,
},
["Forlorn Shadowspirit Diamond"] = {
73476,
},
["Wild Weasel Rockets"] = {
73477,
},
["Fire Prism"] = {
73478,
},
["Lilian's Stranglehold"] = {
73479,
},
["The Pride Of Kezan: Gnomeregan Stealth Fighter On Fire"] = {
73481,
},
["Barrel Disguise"] = {
73482,
},
["Life Siphon"] = {
73488,
73489,
287372,
444476,
449017,
1224301,
1224303,
},
["The Pride Of Kezan: Pride of Kezan - Smoking"] = {
73490,
},
["Flame Jet"] = {
73491,
87238,
159202,
159311,
175942,
175946,
261708,
283947,
285479,
291163,
291166,
295025,
299046,
299048,
325512,
325513,
325514,
327800,
328060,
328061,
328139,
328140,
328142,
328143,
328148,
328149,
328150,
328152,
328154,
328155,
328251,
328300,
328303,
328304,
328307,
396769,
396770,
396771,
414154,
450399,
473054,
1217030,
},
["The Pride Of Kezan: Pride of Kezan - On Fire"] = {
73493,
},
["Jasper Ring"] = {
73494,
},
["Hessonite Band"] = {
73495,
},
["Alicite Pendant"] = {
73496,
},
["Nightstone Choker"] = {
73497,
},
["Band of Blades"] = {
73498,
},
["Abyssal Clam"] = {
73500,
},
["Val'kyr Transform"] = {
73501,
},
["Ring of Warring Elements"] = {
73502,
},
["Elementium Moebius Band"] = {
73503,
},
["Entwined Elementium Choker"] = {
73504,
},
["Eye of Many Deaths"] = {
73505,
},
["Elementium Guardian"] = {
73506,
},
["Nightstone Beam"] = {
73507,
},
["Shadeburst"] = {
73510,
1231479,
},
["Steam Exhaust"] = {
73511,
},
["Wolf Tank Skin"] = {
73512,
},
["Cone Lightning"] = {
73515,
74088,
76518,
76519,
76635,
77614,
},
["Siege Tank Scraping Effect"] = {
73516,
},
["Teleport to Noggenfogger"] = {
73517,
},
["Hyjal Intro Flight"] = {
73518,
},
["Hyjal Intro Port"] = {
73519,
},
["Elementium Destroyer's Ring"] = {
73520,
},
["Brazen Elementium Medallion"] = {
73521,
},
["King of Boars"] = {
73522,
},
["Rigor Mortis"] = {
73523,
357165,
1258619,
1258638,
1258640,
1315562,
},
["Val'kyr Resurrection"] = {
73524,
},
["Shadow Trap"] = {
73525,
73529,
73530,
74282,
215724,
215727,
215732,
282584,
},
["Hawthorne Has Been Killed"] = {
73526,
},
["Shock Nova"] = {
73527,
},
["Hawthorne is Alive"] = {
73528,
},
["Let's Ride: Quest Accept"] = {
73532,
},
["Sea Witch Kill Credit"] = {
73534,
},
["Summon Shadow Trap"] = {
73539,
73540,
},
["Demon Panther"] = {
73549,
},
["Earthen Guardian"] = {
73550,
},
["Jeweled Serpent"] = {
73551,
},
["Dream Owl"] = {
73552,
},
["Lost Isles Mail Bird: Mail Bag - Throw"] = {
73554,
},
["Mailbox Bunny: Find Lost Isles Mail Bird"] = {
73557,
},
["Lost Isles Mail Bird: Mail Bag - Hold"] = {
73558,
},
["Electrical Discharge"] = {
73560,
79879,
81055,
467930,
1310599,
},
["Lost Isles Mail Bird: Aura Timer"] = {
73561,
},
["Curse of Flesh"] = {
73562,
},
["Airplane Skin"] = {
73563,
},
["Cosmetic - Stun (Permanent - Head Swirl Only)"] = {
73566,
},
["Kaja'Cola Gives You IDEAS! (TM): See Quest Dungeon Set 2.0 Invisibility"] = {
73568,
},
["Gallywix Labor Mine: Earthquake Trigger"] = {
73569,
},
["Gallywix Labor Mine: Earthquake Camera Shake"] = {
73570,
},
["Summon Zuni (Lvl 4) Forcecast"] = {
73571,
},
["Spirit Bomb"] = {
73572,
134592,
134600,
134609,
134610,
191332,
218677,
218678,
218685,
226376,
226377,
226379,
226380,
247454,
247455,
1222459,
1222499,
1222507,
1242259,
},
["Ride Twinbraid's Flying Machine"] = {
73573,
},
["Force Player to Mount Flying Machine"] = {
73575,
},
["Summon Twinbraid's Flying Machine"] = {
73577,
},
["Force Player to Summon Twinbraid's Flying Machine"] = {
73578,
},
["Summon Spirit Bomb"] = {
73579,
73581,
74299,
74300,
74302,
},
["Hold On!"] = {
73580,
},
["Trigger Vile Spirit (Inside, Heroic)"] = {
73582,
},
["Kaja'Cola Zero-One"] = {
73583,
73599,
73605,
171388,
},
["Fjorn's Anvil - See Quest Invisibility 3 (On Summoner)"] = {
73586,
},
["Left Wing Explosion"] = {
73587,
},
["Right Wing Explosion"] = {
73588,
},
["Vol'jin Speak Credit"] = {
73589,
},
["Cancel Flight Aura"] = {
73590,
},
["Flying Mission Kill Credit"] = {
73591,
},
["Quest Phase - Bael'dun is Burning"] = {
73592,
},
["Free Their Minds: See Quest Invisibility 01 - Ace"] = {
73593,
},
["Free Their Minds: See Quest Invisibility 02 - Izzy"] = {
73595,
},
["Free Their Minds: See Quest Invisibility 03 - Gobber"] = {
73597,
},
["Flying Machine Crash Victim"] = {
73600,
},
["Free Their Minds: Summon Ace"] = {
73601,
},
["Free Their Minds: Ace Freed"] = {
73602,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely"] = {
73603,
},
["Kaja'Cola Gives You IDEAS! (TM): Quest Complete"] = {
73604,
},
["Gallywix Labor Mine: See Invis & Summon Controller"] = {
73606,
},
["Kaja'Cola Gives You IDEAS! (TM): On First Summons Of Assistant Greely"] = {
73607,
},
["Free Their Minds: Resummon Ace"] = {
73608,
},
["Free Their Minds: Summon Izzy"] = {
73609,
},
["Free Their Minds: Resummon Izzy"] = {
73610,
},
["Free Their Minds: Summon Gobber"] = {
73611,
},
["Free Their Minds: Resummon Gobber"] = {
73612,
},
["Free Their Minds: Izzy Freed"] = {
73613,
},
["Free Their Minds: Gobber Freed"] = {
73614,
},
["Kaja'Cola Gives You IDEAS! (TM): Despawn Assistant Greely"] = {
73615,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely Controller"] = {
73616,
},
["Intimidated"] = {
73617,
164504,
262341,
328434,
},
["Stardust"] = {
73619,
73622,
102173,
145236,
229110,
},
["Carnelian Spikes"] = {
73620,
},
["The Perforator"] = {
73621,
},
["Rhinestone Sunglasses"] = {
73623,
},
["Jeweler's Sapphire Monocle"] = {
73624,
73626,
},
["Jeweler's Ruby Monocle"] = {
73625,
},
["Jeweler's Amber Monocle"] = {
73627,
},
["Cosmetic - Billowing Smoke Cloud (Large)"] = {
73628,
},
["Summon Exarch's Elekk"] = {
73629,
120123,
},
["Summon Great Exarch's Elekk"] = {
73630,
250373,
},
["Kaja'Cola Gives You IDEAS! (TM): Dummy To Assistant Greely"] = {
73631,
},
["Gallywix Labor Mine: Despawn Summoned Friends"] = {
73632,
},
["Free Their Minds: Summon Ace Controller"] = {
73633,
},
["Free Their Minds: Despawn Ace"] = {
73634,
},
["Free Their Minds: Summon Izzy Controller"] = {
73635,
},
["Free Their Minds: Despawn Izzy"] = {
73636,
},
["Free Their Minds: Summon Gobber Controller"] = {
73637,
},
["Free Their Minds: Despawn Gobber"] = {
73638,
},
["Figurine - King of Boars"] = {
73639,
},
["Figurine - Demon Panther"] = {
73640,
},
["Figurine - Earthen Guardian"] = {
73641,
},
["Figurine - Jeweled Serpent"] = {
73642,
},
["Figurine - Dream Owl"] = {
73643,
},
["Kaja'Cola Gives You IDEAS! (TM): Resummon Assistant Greely"] = {
73648,
},
["Harvest Souls"] = {
73654,
73823,
388317,
1262563,
1262567,
},
["Orb of the Sun"] = {
73658,
},
["Valley of Trials - Class Credit Periodic"] = {
73661,
},
["Valley of Trials - Class Credit Forcecast"] = {
73662,
},
["Emergency Fire Cue"] = {
73664,
},
["Stardust No. 2"] = {
73667,
},
["Emergency Fire Ward"] = {
73668,
},
["Cosmetic - Eat Meat (no sparkles)"] = {
73669,
},
["Bael'dun Inferno"] = {
73670,
},
["Poison Extraction Totem"] = {
73673,
73674,
},
["Burning Debris Aura"] = {
73677,
},
["Summon Durotar Riding Wolf"] = {
73678,
},
["Digging Through the Debris"] = {
73679,
},
["Unleash Life"] = {
73685,
},
["From Passenger - Eject All Passengers"] = {
73690,
},
["Summon Northwatch Caravan A"] = {
73691,
},
["Molten Fists"] = {
73692,
101865,
101866,
101867,
126908,
126909,
126910,
224521,
224522,
407508,
407509,
},
["Arcing Slash"] = {
73693,
99931,
270205,
280570,
},
["Rune of Healing"] = {
73695,
89548,
89549,
198934,
198936,
372591,
},
["Void Rift"] = {
73698,
73699,
185043,
241675,
241677,
242833,
242960,
243062,
253035,
305244,
305339,
427315,
},
["Void Infusion"] = {
73700,
77461,
77470,
161578,
207048,
207058,
242848,
243416,
244300,
244303,
251623,
251692,
254580,
288525,
307334,
307377,
417327,
448157,
450088,
450089,
450090,
450093,
450612,
1214612,
1223874,
1232782,
1245960,
1248229,
1252641,
1252642,
1262508,
1264223,
1264229,
1266838,
1271081,
1287333,
1287336,
1287358,
},
["Sea Legs"] = {
73701,
74516,
75966,
76377,
86672,
99828,
194615,
432519,
},
["Blastshadow's Soulstone"] = {
73702,
},
["Throw It On The Ground!: Summon Blastshadow's Soulstone Chest"] = {
73703,
},
["Cosmetic - Soulstone Resurrection"] = {
73704,
},
["Injured Razor Hill Grunt - Cancel Feign Death"] = {
73705,
},
["Throw It On The Ground!: Dummy To Assistant Greely"] = {
73711,
},
["Arthas Court of Bones Exit Dummy"] = {
73712,
},
["Refresh Zone Auras Court of Bones"] = {
73714,
},
["Leave Submerge Bunny"] = {
73716,
},
["Conductivity"] = {
73718,
139508,
298591,
298592,
298593,
1270723,
},
["See Frazzlecraz Cave-In"] = {
73720,
},
["Gathering Storms"] = {
73721,
73722,
77518,
77544,
77545,
77557,
198299,
218552,
218553,
218557,
218563,
},
["Throw It On The Ground!: Blastshadow On Death"] = {
73723,
},
["[DND] Test Cheer"] = {
73725,
},
["Teleport Alliance Player"] = {
73727,
},
["Teleport Horde Player"] = {
73728,
},
["Drowned Screen Effect"] = {
73734,
78846,
79042,
},
["Strip Intro Invis"] = {
73735,
},
["Summon Northwatch Caravan B"] = {
73736,
},
["Summon Northwatch Caravan C"] = {
73737,
},
["Ping Questgiver"] = {
73738,
272675,
},
["Force Player Into Phase"] = {
73739,
},
["Summon Telescope 01 (Raggaran)"] = {
73741,
},
["Summon Survey Craft"] = {
73742,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Trigger"] = {
73744,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Effect"] = {
73745,
},
["Wild Mine Cart Ride: Summon Mine Cart"] = {
73746,
},
["Riding Mine Cart"] = {
73747,
86626,
},
["Force Cast Summon Survey Craft"] = {
73748,
},
["Send Naga Spawn Event"] = {
73749,
},
["Wild Mine Cart Ride: Exit - Master"] = {
73755,
},
["Quest Phase 09"] = {
73756,
},
["Water Walk"] = {
73757,
88256,
210634,
274716,
392735,
},
["Water Walk Splash Visual"] = {
73758,
},
["Wild Mine Cart Ride: Quest Accept"] = {
73759,
},
["Naga Strike"] = {
73760,
},
["Icecrown Player Power Increase Primer"] = {
73761,
},
["Summon Telescope 02 (Tekla)"] = {
73763,
},
["Summon Telescope 03 (Misha)"] = {
73764,
},
["Summon Telescope 04 (Zen'Taji)"] = {
73765,
},
["Wild Mine Cart Ride: Abandon Quest Check"] = {
73766,
},
["Wild Mine Cart Ride: Mine Cart Sound 01"] = {
73767,
},
["Wild Mine Cart Ride: Mine Cart Sound 02"] = {
73768,
},
["[DND] Salute Quest Valid"] = {
73770,
},
["[DND] Salute Quest Credit"] = {
73771,
},
["Thonk's Spyglass"] = {
73817,
},
["[DND] Dance Quest Valid"] = {
73829,
},
["[DND] Dance Quest Credit"] = {
73830,
},
["[DND] Roar Quest Valid"] = {
73831,
},
["[DND] Roar Quest Credit"] = {
73832,
},
["[DND] Cheer Quest Credit"] = {
73833,
},
["[DND] Cheer Quest Valid"] = {
73834,
},
["[DND] Test Salute"] = {
73835,
},
["[DND] Test Roar"] = {
73836,
},
["[DND] Test Dance"] = {
73837,
},
["Release The Valves: Dummy to Bunny"] = {
73838,
},
["Cosmetic - Water Steam Impact (Forward Pitch 90 degrees)"] = {
73839,
},
["Summon The Wolf"] = {
73840,
},
["Hunting"] = {
73841,
115959,
159148,
},
["Award Reputation - Boss Kill"] = {
73843,
101620,
},
["Summon Sun-touched Sprite"] = {
73847,
},
["Summon Sun-touched Spriteling"] = {
73848,
},
["Shredder Shutdown: Steamwheedle Shark On Death"] = {
73852,
},
["Flame Ring Visual 2"] = {
73853,
},
["Summon the Dogs of War"] = {
73854,
},
["Skull Whack"] = {
73855,
},
["Headbutt"] = {
73859,
80605,
81362,
81363,
117478,
117677,
123931,
131172,
144610,
147354,
147382,
147384,
158252,
158546,
161040,
169716,
176065,
185421,
194585,
194589,
194890,
201283,
201288,
222019,
226083,
235585,
267999,
298488,
300434,
330393,
340622,
389129,
454694,
1213352,
1257915,
},
["Firestorm"] = {
73861,
73862,
99605,
99606,
100744,
100745,
144461,
144462,
144463,
149996,
149997,
155493,
155511,
155564,
155704,
163499,
163630,
163641,
167155,
167156,
172763,
172764,
172765,
172766,
172767,
172768,
176596,
176597,
191740,
223399,
223402,
236984,
236985,
236986,
237098,
277967,
277968,
277970,
277972,
300245,
300251,
300257,
300369,
300370,
301575,
301592,
301662,
301715,
301815,
301817,
301823,
333097,
333100,
368847,
369372,
369374,
375700,
375701,
376446,
376448,
376449,
376781,
404845,
417617,
417620,
417621,
419058,
419060,
419061,
419094,
419095,
419505,
419506,
420313,
421488,
426952,
429565,
429566,
432071,
432072,
440865,
450114,
450115,
450116,
456657,
1221029,
1221030,
1221033,
1221035,
1225008,
1254295,
1254296,
1254298,
},
["Corrupting Illness"] = {
73865,
},
["The Kodo - Stun Wolf"] = {
73866,
},
["Rumbling Hooves"] = {
73868,
},
["KTC Oil Bot: Cutting Laser Cosmetic Periodic"] = {
73871,
},
["Sun Strike"] = {
73872,
73874,
309295,
},
["Engulfed in Flames"] = {
73876,
},
["Boss Hittin' Ya"] = {
73878,
73879,
91333,
91334,
183870,
},
["[DND] Test Stop Dance"] = {
73886,
},
["Good-bye, Sweet Oil: Summon Explosion Controller Bunny"] = {
73888,
},
["Air Spirit's Boon"] = {
73889,
},
["Good-bye, Sweet Oil: Explosions 02"] = {
73890,
},
["Good-bye, Sweet Oil: Explosions 03"] = {
73891,
},
["Big Red Button"] = {
73892,
275549,
283388,
283392,
283393,
283890,
287792,
},
["Good-bye, Sweet Oil: See Quest Invisibility"] = {
73893,
},
["Good-bye, Sweet Oil: See Invis Controller"] = {
73894,
},
["Lo'shall's Hair"] = {
73897,
},
["Durotar Gothic - Lok'lub"] = {
73898,
},
["Primal Strike"] = {
73899,
79926,
},
["Good-bye, Sweet Oil: Explosion Check"] = {
73900,
},
["Durotar Gothic - Krella"] = {
73901,
},
["Good-bye, Sweet Oil: Explosions 01"] = {
73904,
},
["Good-bye, Sweet Oil: Character Camera Shake"] = {
73905,
},
["Snail Shell"] = {
73907,
134434,
},
["Gail's Flirt Effect"] = {
73908,
},
["Gail's Flirt Aura"] = {
73909,
},
["Gear Scaling Trigger"] = {
73917,
},
["Twilight Burden"] = {
73918,
},
["Durotar Quest Invis 1 - Wolf and Kodos"] = {
73919,
},
["Healing Rain"] = {
73920,
73921,
83504,
83505,
132763,
142923,
142924,
166387,
166388,
215729,
215730,
456366,
456770,
1297697,
1298679,
1307888,
},
["Escape Velocity: Cage"] = {
73926,
},
["Motivate"] = {
73943,
73952,
73953,
74035,
74046,
74062,
74071,
74080,
75078,
75086,
75088,
81754,
90095,
91036,
},
["Teleport to West Colossal"] = {
73944,
},
["Attach Tether"] = {
73945,
},
["Slaves are Freed"] = {
73946,
},
["Escape Velocity: On Interact"] = {
73947,
},
["Escape Velocity: Rockets"] = {
73948,
},
["Teleport Back To Camp"] = {
73949,
},
["Lift Drowned Thunder Lizard - Target"] = {
73950,
},
["Lift Drowned Thunder Lizard - Effect"] = {
73951,
},
["[DND] Persuaded"] = {
73954,
73955,
73960,
75075,
75106,
75107,
},
["Award Ysondre Kill Credit"] = {
73956,
},
["Summon Twilight Supplies"] = {
73959,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Blinding Toxin"] = {
73963,
},
["Escape Velocity: Create Single-Stage Booster Rockets"] = {
73966,
},
["Escape Velocity: Character Force Cast From Gossip"] = {
73967,
},
["Summon Hookshot Vehicle (Ground)"] = {
73969,
},
["Board Hookshot Vehicle"] = {
73970,
},
["Summon Twilight Proveditor"] = {
73971,
},
["Check for a Proveditor"] = {
73972,
},
["Poster Location Marker"] = {
73973,
74144,
},
["Naz'jar Battlemaiden"] = {
73974,
77565,
78264,
},
["Disease Breath"] = {
73976,
93589,
},
["Dadanga's Blessing"] = {
73978,
},
["Searching for Artifacts"] = {
73979,
74642,
74643,
74644,
74645,
74646,
74647,
},
["[DND] Random Talk"] = {
73980,
73985,
},
["Yes"] = {
73982,
283978,
283985,
283996,
284008,
284043,
284045,
422093,
464027,
464028,
464029,
},
["No"] = {
73983,
283980,
283986,
283997,
284009,
284044,
284046,
422095,
464035,
464037,
464038,
},
["Mental Training"] = {
73984,
73996,
},
["Deep Shock"] = {
73987,
},
["Summon Kor'Kron Blade"] = {
73988,
},
["The Ultimate Footbomb Uniform"] = {
73989,
},
["Kor'Kron Swipe"] = {
73990,
},
["Final Confrontation: On Interact - Summon"] = {
73991,
},
["Teleport to Road 01"] = {
73992,
},
["The Slave Pits: See Quest Invisibility 01"] = {
73993,
},
["Field Goal"] = {
73994,
},
["Evasive Answer"] = {
73995,
},
["Blitz"] = {
73997,
74670,
74675,
155866,
179886,
179889,
179897,
185240,
185242,
190627,
190628,
236839,
238330,
238331,
238332,
238333,
},
["Illegal Contact"] = {
73998,
},
["Toxic Assets"] = {
73999,
},
["Unload Toxic Assets"] = {
74000,
},
["Combat Readiness"] = {
74001,
},
["Downsizing"] = {
74003,
},
["You're Fired"] = {
74004,
},
["Revenue Stream"] = {
74005,
},
["Final Confrontation: Trade Prince Gallywix - Revenue Stream - Visual"] = {
74006,
},
["Out of Area Warning!"] = {
74007,
1242508,
},
["Answer the Question!"] = {
74008,
74009,
},
["Answer Yes Correct"] = {
74010,
},
["Answer Yes Incorrect"] = {
74011,
},
["Answer No Correct"] = {
74012,
},
["Answer No Incorrect"] = {
74013,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Effect"] = {
74014,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Master"] = {
74015,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Master"] = {
74016,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Effect"] = {
74017,
},
["Remove Fizzle's Hand"] = {
74024,
},
["Quest Phase 10"] = {
74025,
},
["Warchief's Emissary: Teleport & Bind to Orgrimmar"] = {
74029,
},
["Riding Raptor"] = {
74030,
},
["Message For Saurfang: Summon Raptor"] = {
74031,
},
["Message For Saurfang: Quest Accept"] = {
74032,
},
["Place Poster"] = {
74033,
74098,
},
["Motivated"] = {
74034,
197495,
257956,
334470,
},
["Summon Energy Flux"] = {
74042,
82385,
90739,
},
["Energy Flux Visual"] = {
74043,
},
["Energy Flux Periodic"] = {
74044,
},
["Energy Flux Spawn Trigger"] = {
74047,
82377,
90741,
},
["Water Window Jump Through Visual"] = {
74048,
},
["Warchief's Emissary: Quest Accept"] = {
74049,
},
["Warchief's Emissary: Summon Captured Goblin 000"] = {
74050,
},
["Warchief's Emissary: Summon Captured Goblin 001"] = {
74051,
},
["Warchief's Emissary: Summon Captured Goblin 002"] = {
74052,
},
["Warchief's Emissary: Summon Captured Goblin 003"] = {
74053,
},
["Warchief's Emissary: Summon Captured Goblin 004"] = {
74054,
},
["Warchief's Emissary: Summon Captured Goblin 005"] = {
74055,
},
["Warchief's Emissary: Summon Captured Goblin 006"] = {
74056,
},
["Warchief's Emissary: Summon Captured Goblin 007"] = {
74057,
},
["Warchief's Emissary: Summon Captured Goblin 008"] = {
74058,
},
["Warchief's Emissary: Summon Captured Goblin 009"] = {
74059,
},
["The Eyes of Lycanthoth"] = {
74060,
},
["Miasma of Terror"] = {
74061,
},
["Warchief's Emissary: Abandon Quest Check"] = {
74064,
},
["Warchief's Emissary: Despawn Captured Goblins"] = {
74065,
},
["Frozen!"] = {
74066,
},
["Tentacle vs Samir"] = {
74067,
},
["Ride Tentacle D"] = {
74068,
},
["Spawn Invisibility Aura"] = {
74069,
},
["Volcano: Fiery Boulder - South"] = {
74070,
},
["Volcano: Fiery Boulder - West"] = {
74072,
},
["Recruiter's Watchful Eye"] = {
74073,
},
["Plague Siphon"] = {
74074,
},
["Burning Incense"] = {
74075,
435883,
},
["Volcano: Fiery Boulder - North"] = {
74076,
},
["Summon Spirit of Lo'Gosh"] = {
74077,
74475,
},
["Summon Spirit of Goldrinn"] = {
74078,
74474,
},
["Elemental Blessing"] = {
74079,
75341,
},
["Wolf God Validation"] = {
74083,
},
["Force Player to Summon Wolf God"] = {
74084,
},
["Volcano: Fiery Boulder - East"] = {
74085,
},
["Destroy Soul"] = {
74086,
},
["Knock Out Recruit"] = {
74087,
},
["Call Recruit"] = {
74089,
},
["Kill All Players"] = {
74090,
},
["Goldrinn Shrine is Overrun"] = {
74091,
},
["EI Phase"] = {
74092,
},
["Phase - Quest Zone-Specific 16"] = {
74093,
},
["Phase - Quest Zone-Specific 17"] = {
74094,
},
["Phase - Quest Zone-Specific 18"] = {
74095,
},
["Phase - Quest Zone-Specific 19"] = {
74096,
},
["Phase - Quest Zone-Specific 20"] = {
74097,
},
["Summon Orgrimmar Citizen"] = {
74099,
},
["Life Savings: Teleport & Bind to the Lost Isles"] = {
74100,
},
["Volcanoth!: Quest Complete"] = {
74103,
},
["Solar Winds"] = {
74104,
74105,
74106,
74107,
74108,
74109,
309705,
309706,
425548,
425564,
425568,
},
["[DND] Create Motivateatron"] = {
74111,
},
["Volcanoth!: Quest Abandoned Bind"] = {
74113,
},
["Following"] = {
74114,
160757,
160760,
293039,
299719,
},
["Summon Poster Visual"] = {
74120,
74819,
},
["Debilitating Venom"] = {
74121,
358447,
424614,
1295123,
1318893,
},
["Corrosive Spray"] = {
74122,
81635,
81636,
87393,
},
["Creator Spell Test - Trigger 1"] = {
74124,
},
["Cosmetic - Purple Portal Glow"] = {
74127,
185040,
},
["Ride Tentacle E"] = {
74130,
},
["Tentacle vs Adarra"] = {
74131,
},
["Mastery"] = {
74132,
74226,
74238,
104338,
114585,
165485,
165535,
165824,
},
["Veil of Sky"] = {
74133,
74372,
74373,
79370,
},
["Astral Rain"] = {
74134,
74135,
74365,
74366,
74370,
74371,
},
["Supernova"] = {
74136,
74137,
76670,
99112,
146815,
154135,
157980,
226739,
244598,
244601,
372373,
395196,
395199,
395201,
424139,
424140,
424146,
424180,
424376,
424377,
426015,
426016,
429162,
429164,
429169,
429170,
429171,
432957,
1232948,
1232973,
1232978,
1232986,
1253066,
1253069,
1253071,
},
["Summon Spawn of Smolderos"] = {
74138,
},
["Ride Tentacle F"] = {
74139,
},
["Tentacle vs Mack"] = {
74140,
},
["Quest Invisibility Detection 123 KELP FOREST"] = {
74141,
},
["Feed Spawn of Smolderos"] = {
74142,
},
["Little Big Flame Breath"] = {
74143,
76665,
},
["Kelp Forest Quest Invisibility Detection 1"] = {
74145,
},
["Kelp Forest Quest Invisibility Detection 2"] = {
74146,
},
["Kelp Forest Quest Invisibility Detection 3"] = {
74147,
},
["Perform Speech"] = {
74148,
74219,
74222,
},
["Starry Sky Visual"] = {
74149,
},
["Blow Bubble"] = {
74151,
75746,
77825,
},
["Speech Performed"] = {
74154,
74155,
74156,
},
["Left Leg"] = {
74157,
},
["Dead Gorloc"] = {
74158,
},
["Right Leg"] = {
74159,
},
["Spawn of Smold Fed"] = {
74161,
},
["Butcherbot Butchering"] = {
74168,
},
["Cluster Cluck: Create Remote Control Fireworks"] = {
74171,
},
["Cluster Cluck: Character Force Cast From Gossip"] = {
74172,
},
["Deploy Butcherbot"] = {
74175,
},
["Summon Butcherbot to Corpse"] = {
74176,
},
["Cluster Cluck: Remote Control Fireworks Visual"] = {
74177,
},
["Twilight Firelance Equipped"] = {
74180,
},
["Flap"] = {
74183,
164862,
213327,
266934,
332710,
382688,
389119,
457306,
1214430,
1214472,
1248368,
1252575,
},
["Shoot Credit"] = {
74184,
},
["Shoot Response"] = {
74185,
},
["Greater Celestial Essence"] = {
74186,
},
["Lesser Celestial Essence"] = {
74187,
},
["Create Heavenly Shard"] = {
74188,
},
["Earthen Vitality"] = {
74189,
},
["+7 All Stats"] = {
74190,
},
["Mighty Stats"] = {
74191,
},
["Lesser Power"] = {
74192,
},
["Summon Tank"] = {
74203,
74204,
74205,
},
["[DND] Create Teleporter"] = {
74206,
},
["Elemental Disruption"] = {
74208,
},
["Playback Speech"] = {
74209,
},
["Exceptional Strength"] = {
74212,
104390,
},
["Mighty Armor"] = {
74214,
},
["Greater Haste"] = {
74220,
74239,
104407,
104416,
},
["Heartsong"] = {
74224,
74225,
},
["Create Butcherbot Item"] = {
74227,
},
["Force Player to Create Butcherbot"] = {
74228,
},
["Brain Cloud"] = {
74233,
},
["Power Torrent"] = {
74241,
74242,
},
["Windwalk"] = {
74243,
74244,
76534,
76557,
183480,
},
["Greater Critical Strike"] = {
74247,
74248,
},
["+8 All Stats"] = {
74249,
},
["Peerless Stats"] = {
74250,
},
["Assassin's Step"] = {
74252,
},
["Lavawalker"] = {
74253,
},
["Greater Mastery"] = {
74255,
},
["Recover Artifact"] = {
74257,
},
["Illustrious Grand Master Enchanter"] = {
74259,
},
["Servitor Freed"] = {
74260,
},
["Mirror Image W"] = {
74261,
},
["Mirror Image E"] = {
74262,
},
["Mirror Image N"] = {
74263,
},
["Mana Shield State Visual"] = {
74266,
},
["Cult Disguise"] = {
74267,
92240,
},
["Track Archaeology Chests"] = {
74268,
},
["Crucible of Fire"] = {
74269,
},
["In Frostmourne Room"] = {
74276,
},
["Ground Rockets Aura"] = {
74283,
},
["Apply Ground Rockets Aura"] = {
74285,
74286,
},
["Aura of Fire"] = {
74287,
},
["Aura of Earth"] = {
74288,
},
["Adds State Visual"] = {
74289,
},
["Aura of Air"] = {
74290,
},
["Summon GT Bomber"] = {
74291,
},
["Twilight Empowerment"] = {
74292,
86724,
373179,
},
["Fire Validation"] = {
74293,
},
["Spiralung Shell"] = {
74298,
},
["Image Explosion"] = {
74301,
},
["Reset all Elemental Auras"] = {
74303,
},
["Earth Validation"] = {
74304,
},
["Air Validation"] = {
74305,
},
["Tank Buster"] = {
74307,
74749,
459627,
465865,
474061,
},
["Water Validation"] = {
74308,
},
["Torch of Shandris"] = {
74309,
},
["GT Phase"] = {
74310,
},
["Fire Rocket"] = {
74311,
74430,
135536,
135537,
},
["Astral Shift"] = {
74312,
108271,
263786,
292158,
},
["Ground Rocket Impact"] = {
74313,
},
["Summon Eye of Twilight Illusion"] = {
74315,
},
["Astral Shift Explosion Visual"] = {
74331,
74333,
90443,
},
["Force Player to Summon Eye of Twilight"] = {
74334,
},
["I am a Hook"] = {
74344,
182727,
},
["Shadowed by Kristoff"] = {
74351,
},
["Wings of the Damned"] = {
74352,
},
["Astral Familiar NE"] = {
74353,
},
["Astral Familiar NW"] = {
74354,
},
["Celestial Call"] = {
74355,
74362,
74364,
115948,
116094,
},
["Adds State Visual (orb)"] = {
74356,
},
["Detect Poster Location Marker"] = {
74357,
74358,
},
["Kristoff is Hanging from Chain"] = {
74360,
},
["Summon Val'kyr Periodic"] = {
74361,
},
["Astral Familiar N"] = {
74363,
},
["Force Player to Summon Kristoff"] = {
74368,
},
["Flame Beam"] = {
74369,
},
["Water Beam"] = {
74375,
299749,
299800,
304221,
367557,
368149,
368172,
368308,
436053,
},
["Trigger Spell: Kristoff Escapes"] = {
74376,
},
["Force Player to Trigger Kristoff Escape"] = {
74377,
},
["Cancel Kristoff Aura"] = {
74378,
94522,
},
["Lightning Beam"] = {
74380,
80409,
145743,
145971,
258355,
258356,
},
["Astral Rain Controller Spell"] = {
74381,
},
["Mana Shield Controller Spell"] = {
74382,
},
["Astral Familiar Controller Spell"] = {
74383,
},
["Spirit Vision"] = {
74385,
74391,
207507,
248865,
},
["Spirit Trance"] = {
74386,
},
["Trigger Spell: Attacked by Ogre"] = {
74387,
},
["Trigger Spell: Discover Apocrypha"] = {
74388,
},
["Force Player to Trigger Ogre Comment"] = {
74389,
},
["Force Player to Trigger Apocrypha Comment"] = {
74390,
},
["Lava Gout"] = {
74394,
82641,
179192,
179193,
179197,
},
["Summon Flamecaller"] = {
74398,
},
["Cosmetic - Balance of Nature Impact"] = {
74408,
},
["Seal Dream Portal"] = {
74409,
},
["Arena - Periodic Aura"] = {
74410,
},
["Battleground - Dampening"] = {
74411,
},
["Emergency Recall"] = {
74412,
75510,
75553,
},
["Capture Gordok Soul"] = {
74415,
},
["Bubble Self"] = {
74416,
},
["Summon Raging Fire Elemental"] = {
74418,
},
["Cosmetic - Storm Cloud Base"] = {
74419,
},
["Fire Missile"] = {
74420,
74421,
74422,
107828,
148939,
381789,
},
["Summon Raging Storm Elemental"] = {
74423,
74773,
},
["Force Cast Summon Raging Fire Elemental"] = {
74424,
},
["Cosmetic - Lightning Strike"] = {
74425,
221102,
},
["Hover - Force Animation"] = {
74426,
},
["Post-Sea Monster Phase Binding"] = {
74427,
},
["Cosmetic - Ready Spell Directed State (Nature)"] = {
74428,
},
["Mack Bubble"] = {
74432,
},
["Transform to Enchanting Vellum"] = {
74433,
},
["Summon Bubble Mack"] = {
74435,
},
["Ragnaros"] = {
74436,
},
["Forcecast Summon Ragnaros"] = {
74437,
},
["Samir Bubble"] = {
74442,
},
["Summon Samir"] = {
74443,
},
["Cancel Empowered Aura"] = {
74444,
},
["Val'kyr Carry"] = {
74445,
},
["Ysondre Invisibility Detection 1"] = {
74447,
},
["Adarrah Bubble"] = {
74448,
},
["Summon Adarrah"] = {
74449,
86751,
},
["Conjure recruit's robe"] = {
74451,
88001,
},
["Flame Beacon"] = {
74453,
},
["Power Shield XL-1"] = {
74458,
},
["Briny Ripper Quest Invisibility Detection 4567"] = {
74459,
},
["Uninteractable Aura"] = {
74460,
},
["[DND] Boom"] = {
74461,
74463,
},
["Invis Soldiers"] = {
74462,
},
["Camera Shake"] = {
74464,
94955,
101106,
151230,
151232,
151239,
151240,
220434,
244340,
244341,
252041,
253224,
254270,
254272,
254952,
268949,
1277928,
1295013,
},
["Summon Falling Rocks"] = {
74465,
74545,
},
["Raging Fire Elemental Invisibility"] = {
74466,
},
["Detect Raging Fire Elemental Invisibility"] = {
74467,
},
["Lightning Rod Aura 01"] = {
74468,
},
["Lightning Rod Aura 02"] = {
74469,
},
["Parachute Pack"] = {
74471,
91835,
94210,
130888,
},
["Guard Fear"] = {
74472,
},
["Talk"] = {
74473,
74548,
74549,
74913,
75234,
85192,
86781,
149738,
205580,
205581,
205582,
205584,
205585,
274798,
325998,
461362,
1216447,
1216448,
},
["Invis Adarrah"] = {
74476,
},
["Invis Samir"] = {
74477,
},
["Invis Mack"] = {
74478,
},
["Quest Invisibility Detection 4567"] = {
74480,
},
["See Adarrah"] = {
74481,
},
["See Mack"] = {
74482,
},
["See Samir CAVE"] = {
74483,
},
["See Soldiers"] = {
74484,
},
["Crystal Transformation"] = {
74485,
},
["Broadcast Crystal Message"] = {
74486,
},
["Force Coilshell Sifter"] = {
74489,
},
["Doomsday Messenger"] = {
74491,
86619,
},
["Green Braid Channel"] = {
74492,
1227041,
},
["Savage Leather"] = {
74493,
84950,
},
["Trance"] = {
74494,
1240179,
1332072,
1332073,
},
["MultiAttack Test"] = {
74499,
},
["Brilliant Tactics"] = {
74501,
74719,
},
["Enervating Brand"] = {
74502,
74505,
},
["Surgeon General's Warding"] = {
74503,
},
["Val'kyr Carry (CAN CAST CHECK)"] = {
74506,
},
["Siphoned Might"] = {
74507,
},
["Facing Channel"] = {
74508,
116351,
275736,
1226628,
},
["Repelling Wave"] = {
74509,
},
["Summon Clone"] = {
74511,
91538,
93976,
94243,
94273,
94537,
94573,
97244,
97631,
98068,
98572,
99810,
99872,
102494,
105973,
146727,
171732,
207668,
429713,
452115,
1220968,
1224778,
},
["Feed Berries"] = {
74513,
},
["Spot Infiltrator"] = {
74514,
},
["Forcecast Spot Infiltrator"] = {
74515,
},
["Illustrious Grand Master Miner"] = {
74518,
},
["Illustrious Grand Master Herbalist"] = {
74520,
},
["Illustrious Grand Master Skinner"] = {
74523,
},
["Smelt Pyrite"] = {
74529,
},
["Smelt Elementium"] = {
74530,
},
["Twilight Blast"] = {
74533,
76194,
78121,
82723,
86369,
86371,
87947,
89280,
99148,
99393,
104504,
107583,
294707,
295667,
295738,
295895,
295896,
300657,
300681,
302386,
},
["Summon Abyssal Lure"] = {
74534,
},
["Hyjal Aflame"] = {
74535,
},
["Abyssal Lure Rope"] = {
74536,
},
["Poison-tipped Fangs"] = {
74538,
},
["Abyssal Ray Trigger"] = {
74539,
},
["Abyssal Ray Trigger Aura"] = {
74540,
},
["Serrated Slash"] = {
74542,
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
["Flamestrike Ground Aura"] = {
74543,
},
["Blistering Poison"] = {
74544,
74547,
},
["Hydrodynamic Flippers"] = {
74546,
},
["Huge Explosion"] = {
74550,
},
["Summon Burning Ember"] = {
74551,
},
["Summon Rock Elemental"] = {
74552,
},
["Embersilk Bandage"] = {
74556,
},
["Heavy Embersilk Bandage"] = {
74557,
},
["Field Bandage: Dense Embersilk"] = {
74558,
},
["Illustrious Grand Master First Aid"] = {
74560,
},
["Summon Water Spirit"] = {
74561,
},
["Fiery Combustion"] = {
74562,
74607,
74610,
},
["Murloc Leash Visual"] = {
74563,
74568,
},
["'Summon' Tree"] = {
74565,
},
["Mark of Combustion"] = {
74567,
},
["Abyssal Ride Rope, Hanging Behind"] = {
74570,
},
["Ysondre's Blessing"] = {
74572,
},
["Ride Seat, Behind Starting"] = {
74573,
},
["Forcecast Abyssal Ride"] = {
74574,
},
["Nightmare Bolt"] = {
74578,
189984,
200185,
204808,
206920,
212834,
222110,
225899,
247009,
425873,
},
["Forcecast Ride Rope"] = {
74580,
},
["Identity Crisis"] = {
74589,
},
["Explosion, Nature (3.0)"] = {
74605,
},
["Summon Abyssal Seahorse"] = {
74609,
},
["Twilight Sermon Horde Start Event"] = {
74611,
},
["Twilight Sermon Alliance Start Event"] = {
74614,
},
["Twilight Flames"] = {
74616,
75466,
75473,
75931,
75932,
75938,
75939,
86199,
86228,
86585,
95822,
105572,
105579,
105580,
105605,
105607,
105610,
105611,
105612,
105613,
105614,
105615,
105652,
105653,
105654,
105655,
105656,
105657,
105659,
105661,
105662,
105663,
105700,
105703,
105705,
105817,
108049,
108050,
108051,
108053,
108076,
109681,
109682,
109703,
109704,
302387,
302388,
302390,
},
["Blue Flame"] = {
74617,
190596,
267209,
},
["Rescuing"] = {
74618,
74654,
75140,
155123,
186268,
189686,
193939,
194116,
208125,
208126,
210119,
210328,
220835,
220844,
220845,
230375,
230475,
233663,
235185,
239487,
242632,
243720,
244682,
245423,
245673,
254276,
255799,
258695,
259492,
263220,
264816,
265300,
265906,
266943,
267051,
270377,
272373,
272734,
273129,
273138,
273619,
278796,
278828,
278829,
278832,
278839,
278843,
278845,
278846,
278852,
278854,
278855,
278856,
283839,
283939,
284021,
284672,
286382,
288657,
297706,
310141,
310591,
311331,
327057,
334646,
337763,
350281,
354450,
354852,
355997,
358089,
358094,
359909,
363254,
367877,
370237,
371595,
374756,
374777,
383502,
386239,
387512,
389563,
400634,
415156,
415161,
418157,
421148,
429234,
431277,
431281,
431282,
431538,
435208,
439831,
443523,
448793,
452189,
459352,
464657,
468627,
471537,
473584,
474449,
1214622,
1216691,
1226248,
1227849,
1257535,
1257944,
1285812,
1286608,
1288510,
1288924,
1291579,
1309764,
},
["Summon Abyssal Everything"] = {
74619,
},
["Durak's Shield Visual"] = {
74621,
},
["Forcecast Abyssal Ride Rope"] = {
74628,
},
["Combustion Periodic"] = {
74629,
},
["Flame Ring Visual"] = {
74632,
},
["Ground Siege"] = {
74634,
74636,
},
["Meteor Strike"] = {
74637,
74641,
74648,
74712,
74713,
74717,
74718,
98500,
98517,
171017,
171018,
171152,
171154,
171156,
396406,
396439,
396455,
396463,
396552,
396891,
},
["Ground Siege Summon"] = {
74639,
},
["Ground Siege Summon Trigger"] = {
74640,
},
["Leap Ahead"] = {
74652,
},
["Teleport to East Colossal"] = {
74655,
},
["Teleport Back To Dreamer's Rest"] = {
74656,
},
["Durak's Shield Channel"] = {
74662,
},
["Leading a Fawn"] = {
74663,
},
["Injured Fawn Rescued or Killed"] = {
74664,
},
["Abyssal Ride Rope, Hanging Close"] = {
74665,
},
["Abyssal Ride Rope, Hanging On Top"] = {
74666,
},
["Durak's Shield Transform Stage2"] = {
74667,
},
["Blitz Summon Trigger"] = {
74668,
},
["Blitz Summon"] = {
74669,
},
["Speed Check"] = {
74671,
},
["Event Success"] = {
74672,
},
["Event Fail"] = {
74673,
},
["Rally Wild Hippogryff"] = {
74674,
},
["I am a Lantern"] = {
74676,
},
["Tyrus's Bindings"] = {
74677,
74678,
},
["Hold Tight Warning (Speed)"] = {
74679,
},
["Channel Flux"] = {
74697,
},
["Modgud's Malice"] = {
74699,
90170,
},
["Port Back to Abyssal Ledge"] = {
74700,
},
["Summon Erunak Rescue"] = {
74701,
},
["Forcecast Erunak Rescue"] = {
74702,
},
["Forcecast Abyssal Lure"] = {
74704,
},
["Invis Special Soldier"] = {
74705,
},
["See Special Soldier"] = {
74706,
},
["Quest Invisibility Detection 45678"] = {
74708,
},
["Force Cast Huge Explosion"] = {
74710,
},
["Abyssal Ride Rope, Connecting Hands"] = {
74711,
},
["Blackhorn Convinced"] = {
74722,
},
["Summon Unbound Flamesparks"] = {
74723,
},
["Summon Horde Poacher"] = {
74727,
},
["Force Player to Summon Horde Poacher"] = {
74728,
},
["Leafy Wail"] = {
74729,
74737,
},
["Summon Emerald Drake"] = {
74730,
75638,
},
["Ride Seat, Behind Holding"] = {
74731,
},
["Forcecast - Summon Unbound Flamesparks"] = {
74732,
},
["Ride Seat, Left Swimming"] = {
74733,
},
["Ride Seat, Right Swimming"] = {
74734,
},
["Gnomerconfidance"] = {
74735,
},
["Windborne Drake Breath"] = {
74736,
},
["Rally Wild Wisp"] = {
74738,
},
["Hold on Tight!"] = {
74739,
},
["Swing Left"] = {
74740,
},
["Swing Right"] = {
74741,
},
["Ride Seat, Behind Swimming"] = {
74743,
},
["Forcecast Ride Seat, Behind Swimming"] = {
74748,
},
["Rally Wild Treant"] = {
74756,
},
["Pollard AOE Kill Credit"] = {
74757,
},
["Track Rotation"] = {
74758,
138525,
},
["Bottle of Grog"] = {
74759,
75541,
75542,
},
["Summon Subjugated Inferno Lord"] = {
74760,
},
["Cancel Pollard See Invis"] = {
74761,
},
["Subjugate"] = {
74763,
116838,
126261,
151697,
250592,
258854,
263344,
263362,
275300,
308179,
315257,
423256,
434722,
434723,
},
["Radiation Bomb"] = {
74764,
},
["Speed Event"] = {
74765,
},
["Large Blue Arrow"] = {
74767,
80185,
87864,
},
["Twilight Cutter"] = {
74768,
74769,
},
["Left Check"] = {
74770,
},
["Right Check"] = {
74771,
},
["Storm Blast"] = {
74772,
85979,
85980,
220378,
220379,
220384,
278080,
375459,
388433,
392381,
394802,
395531,
395831,
400382,
436249,
436251,
436252,
},
["Force Cast Summon Raging Storm Elemental"] = {
74774,
},
["Star Shard State"] = {
74780,
},
["Slowing Shout"] = {
74781,
},
["Shallow's End Invisibility Detection 1"] = {
74783,
},
["Wrench Throw"] = {
74785,
315101,
},
["Ground Burst and Lava"] = {
74787,
},
["Ring of Fire"] = {
74788,
74825,
119541,
119544,
119549,
119567,
119573,
119590,
353082,
353084,
353102,
353103,
},
["GT Over Phase"] = {
74789,
},
["Star Shock"] = {
74791,
},
["Grip Loss"] = {
74794,
},
["Mark of Consumption"] = {
74795,
},
["Flame Circle"] = {
74796,
},
["Paint Bomb"] = {
74797,
},
["[DND] Quest Credit"] = {
74801,
75389,
96830,
96944,
97371,
97507,
97508,
97738,
97813,
120324,
120875,
412719,
},
["Consumption Periodic"] = {
74803,
},
["Summon Verinias"] = {
74804,
},
["Verinias Visual Transform"] = {
74805,
},
["Dark Breath"] = {
74806,
248301,
248302,
252769,
252770,
254074,
254075,
1294280,
},
["Twilight Realm"] = {
74807,
},
["Twilight Phasing"] = {
74808,
},
["Summon Twilight Portal"] = {
74809,
86287,
86288,
86289,
},
["Leave Twilight Realm"] = {
74812,
},
["Summon Stormwind Citizen"] = {
74820,
},
["Corporeality"] = {
74826,
74827,
74828,
74829,
74830,
74831,
74832,
74833,
74834,
74835,
74836,
},
["Modgud's Malady"] = {
74837,
},
["Bring on the Hate"] = {
74840,
},
["Forcecast Hate"] = {
74841,
},
["Gnomeregan Overcloak"] = {
74842,
},
["Summon Vashj'ir Fathom-Stalker"] = {
74843,
},
["Summon Naga AICast"] = {
74844,
},
["Summon Naga Aura"] = {
74845,
74995,
},
["Bleeding Wound"] = {
74846,
113855,
135528,
296777,
326298,
},
["Orgrimmar Overcloak"] = {
74847,
},
["Phase Shift 2: Intro Cave"] = {
74848,
},
["Phase Shift 3: Intro Cave"] = {
74849,
},
["Phase Shift 1: Intro Cave"] = {
74850,
},
["Fire Cyclone Aura"] = {
74851,
},
["Blazing Hippogryph"] = {
74854,
74855,
74856,
},
["Forcecast Phase Shift 3: Intro Cave"] = {
74857,
},
["Forcecast Phase Shift 2: Intro Cave"] = {
74858,
},
["Summon Skardyn"] = {
74859,
428281,
453049,
453054,
453259,
},
["Summon Vashj'ir Fathom-Stalker (for NPC)"] = {
74861,
},
["Tyrus Blackhorn is Captive"] = {
74862,
},
["Boon of the Loa"] = {
74865,
75169,
},
["Fandral's Chains"] = {
74866,
76236,
},
["Enslave Gronn Cosmetic"] = {
74867,
74884,
456859,
},
["Summon Pollard"] = {
74874,
},
["Bubble Pollard"] = {
74877,
},
["Pollard Bind Sight Aura"] = {
74879,
},
["Free Tyrus Blackhorn From Bonds"] = {
74882,
},
["Blackhorn Breaks Free"] = {
74883,
},
["Bind Sight to Pollard"] = {
74886,
},
["Trigger Murloc"] = {
74889,
76890,
},
["Instant Statue"] = {
74890,
75055,
75058,
75731,
},
["Player Summon Pollard Aura"] = {
74891,
},
["Forcecast Summon Blackhorn"] = {
74892,
},
["Summon Pollard Naga"] = {
74893,
},
["Summon Fandral"] = {
74894,
},
["Forcecast Summon Fandral"] = {
74895,
},
["Ride Naga"] = {
74896,
75035,
},
["Cancel Zone Aura"] = {
74897,
},
["A Goblin In Shark's Clothing: On 50 Pct Health Boss Emote to Controller"] = {
74899,
},
["Emote - Attack Unarmed"] = {
74900,
100853,
1232785,
},
["Dragging Dead Naga"] = {
74901,
},
["Punting Season: Elemental Knockback"] = {
74902,
},
["Attune"] = {
74903,
465360,
468644,
},
["Pickup Sen'jin Frog"] = {
74904,
74905,
},
["Personal Phalanx"] = {
74908,
74914,
223584,
},
["Glancing Blows"] = {
74909,
},
["I am a Ladder"] = {
74915,
},
["Final Confrontation: Quest Complete"] = {
74916,
},
["Spy Frog State"] = {
74917,
},
["Wooly White Rhino"] = {
74918,
},
["Climbing Tree"] = {
74920,
97363,
97427,
},
["Climb Up"] = {
74922,
93483,
240575,
259945,
263717,
},
["Warchief's Emissary: Character Force Cast From Gossip"] = {
74924,
},
["[DND] Bat Transform"] = {
74929,
},
["Shield of Light"] = {
74930,
74938,
76573,
80747,
83697,
83698,
150762,
192018,
192022,
192035,
228162,
228270,
228272,
249711,
},
["[DND] Tiger Transform"] = {
74931,
},
["Frigid Frostling"] = {
74932,
},
["Inspire!"] = {
74934,
},
["Incite!"] = {
74935,
},
["Pander!"] = {
74937,
},
["Frigid Frostling Frigid Aura"] = {
74939,
},
["Climb Tree Seat 01"] = {
74940,
},
["Flame Arrow Barrage"] = {
74945,
},
["Flame Arrow Barrage Periodic Trigger"] = {
74946,
},
["Step Down"] = {
74947,
},
["Twilight Speech"] = {
74948,
},
["Remove Climbing Tree Aura"] = {
74949,
97364,
},
["Frigid Frostling Infrigidate Aura"] = {
74957,
},
["Infrigidate"] = {
74960,
},
["Inspiration"] = {
74961,
150697,
178690,
178694,
190495,
215962,
227098,
227099,
313388,
320105,
343591,
358837,
361950,
390676,
390677,
},
["Crazy"] = {
74962,
},
["Divisiveness"] = {
74963,
},
["Bolt of Embersilk Cloth"] = {
74964,
},
["[DND] Summon Crab"] = {
74965,
},
["Ping"] = {
74966,
98073,
110166,
114391,
120510,
120602,
120603,
133482,
144353,
155683,
159713,
166339,
171579,
187018,
190305,
190320,
191491,
191922,
192080,
192137,
193182,
193438,
194156,
194254,
194276,
194309,
194460,
194502,
194893,
194928,
195438,
195554,
195790,
195840,
197004,
197085,
197086,
197236,
197351,
197768,
198264,
198302,
198328,
198366,
198556,
198561,
198568,
198579,
198584,
199029,
199106,
199487,
199893,
199908,
199964,
200231,
201306,
201388,
203290,
206791,
209369,
210090,
210190,
210740,
210741,
212607,
212715,
214043,
214823,
218222,
218248,
218528,
218586,
219105,
219431,
220545,
220853,
221271,
225647,
225672,
233800,
234087,
237745,
239506,
239509,
239510,
239983,
240182,
241448,
241685,
241686,
242744,
243927,
243938,
244008,
244110,
244344,
244744,
244870,
244905,
245511,
245901,
246572,
246732,
246847,
247449,
248027,
250045,
250046,
250935,
250936,
251209,
251268,
251489,
251507,
252292,
253958,
254056,
254057,
254085,
254141,
254368,
254553,
254555,
254698,
255699,
256029,
256045,
256131,
256463,
256648,
257064,
257203,
258005,
258164,
258716,
258991,
259030,
259062,
259063,
259166,
259262,
259460,
259465,
259657,
259775,
260453,
261532,
261980,
262186,
262345,
263091,
263195,
263283,
263565,
263580,
263965,
263966,
264413,
265260,
265617,
265620,
265622,
265718,
266917,
267826,
268228,
268238,
268354,
268386,
268560,
268785,
268786,
268787,
269852,
272607,
272608,
275238,
275307,
275308,
276668,
278166,
278228,
279528,
281968,
281969,
281970,
281971,
282148,
283212,
283286,
283287,
283293,
283294,
283300,
283301,
283302,
283303,
283304,
283305,
283712,
283713,
283714,
283715,
283716,
283717,
283721,
283723,
283724,
283726,
283727,
283728,
283729,
283730,
283731,
283732,
283733,
283734,
283735,
283737,
283738,
283739,
283742,
283743,
283746,
283747,
283748,
283749,
283750,
283751,
283753,
283754,
283755,
284096,
284166,
285963,
286528,
287205,
287625,
290077,
290078,
290079,
290080,
291321,
291785,
292193,
292647,
292960,
294207,
294447,
294531,
295994,
296109,
298003,
299097,
299270,
299786,
299787,
300520,
300521,
300837,
300930,
305354,
305355,
305511,
305520,
306491,
306496,
306497,
306522,
306570,
306612,
307900,
308563,
308918,
309691,
310009,
310342,
311602,
311645,
311652,
311656,
311661,
311664,
311666,
311667,
311668,
311954,
315064,
318411,
318412,
318414,
318415,
318416,
318417,
318422,
319604,
319677,
320745,
321971,
329718,
331684,
331740,
332622,
332623,
332624,
332625,
333013,
333036,
334088,
335281,
335380,
335385,
335386,
336466,
343586,
343587,
343639,
360234,
360238,
364508,
364559,
364712,
364877,
365447,
385338,
388543,
392267,
398924,
405913,
430917,
430940,
432261,
433512,
445793,
449914,
463116,
463117,
463118,
463119,
463120,
463121,
463122,
463123,
463124,
463126,
463127,
463128,
466589,
470688,
1225396,
1225439,
1230307,
1233774,
1238784,
1246133,
1256927,
1321643,
},
["Generic Mod Aura Vision - Quest Zone-Specific 01"] = {
74967,
},
["Generic Mod Aura Vision - Quest Zone-Specific 02"] = {
74968,
},
["Summon Attuned Frog"] = {
74970,
},
["Red Flare State"] = {
74971,
},
["Greymist"] = {
74972,
},
["Climb Down"] = {
74974,
75070,
240576,
},
["Purse Snatch"] = {
74975,
},
["Disorienting Roar"] = {
74976,
377707,
},
["Frogs Away!"] = {
74977,
},
["Echo Isles: Unlearned Spy Frog Taxi"] = {
74978,
},
["Spy Frog Invisibility"] = {
74980,
},
["Dual Blades"] = {
74981,
},
["See Spy Frog Invisibility"] = {
74982,
},
["Petrifying Gaze"] = {
74983,
86581,
86676,
133769,
133770,
133772,
140248,
200429,
200431,
257626,
257628,
258390,
263841,
270410,
373521,
374719,
392425,
392432,
461886,
461891,
},
["Mighty Stomp"] = {
74984,
136855,
147638,
147641,
206355,
216000,
227363,
227586,
228669,
228670,
322740,
382832,
434761,
449922,
454523,
1236559,
1236560,
1242270,
},
["Subdue Naga - TRIGGERED"] = {
74988,
},
["Summon Feathermoon Ancient"] = {
74989,
},
["Force Player to Summon Ancient"] = {
74991,
},
["Summon Dire Troll"] = {
74992,
},
["Place Modified Earthbind Totem"] = {
74994,
},
["Summon White Sand Crab"] = {
74997,
},
["Pick Weapon"] = {
75000,
},
["Leaping Rush"] = {
75002,
80585,
121190,
131942,
160072,
200396,
237564,
244991,
},
["Summon Spiketooth Eel"] = {
75003,
},
["Pinch"] = {
75004,
120468,
214053,
217394,
222180,
243563,
256065,
259462,
297584,
389255,
468672,
468677,
472323,
},
["Subdue Naga"] = {
75005,
},
["Summon Dire Troll 2"] = {
75006,
},
["Encumbered"] = {
75007,
75198,
79482,
130636,
206057,
453267,
453285,
453289,
453302,
453303,
},
["Summon Boss Sand Crab"] = {
75009,
},
["Saminbo's Totem Kill Credit"] = {
75010,
},
["Sambino's Totem Burrow"] = {
75013,
},
["Howl of Madness"] = {
75014,
},
["Curse of Shadows"] = {
75015,
284256,
},
["Defiled Ground"] = {
75016,
117986,
117988,
117989,
118091,
143959,
143960,
143961,
144357,
237710,
237715,
306726,
306750,
306752,
306828,
314565,
1298457,
1298460,
1298462,
1298466,
1298591,
1298684,
1307210,
1307211,
1307212,
1307213,
1314196,
},
["Zalazane's Fool"] = {
75018,
75496,
},
["Twilight's Wrath"] = {
75019,
75020,
},
["Prismatic Gaze"] = {
75021,
},
["I am a Trampoline"] = {
75022,
},
["Rush of Flame"] = {
75024,
75025,
248368,
248369,
},
["Bwonsamdi's Entrance Effect"] = {
75028,
},
["Force Player Ride Naga"] = {
75030,
},
["Modified Totem Nearby"] = {
75036,
},
["Forceitem Random Earth Totem"] = {
75037,
},
["Tiki Warrior Glow Visual"] = {
75041,
},
["Tiki Warrior Activate Effect"] = {
75053,
},
["Shadowy Corruption"] = {
75054,
},
["Impaling Slam"] = {
75056,
75057,
199026,
358623,
358627,
358630,
358631,
},
["Critical Focus"] = {
75060,
191328,
215107,
372013,
},
["Taste of Corruption"] = {
75061,
},
["Twilight Division"] = {
75063,
},
["Yank Reins"] = {
75067,
},
["Fixate Effect"] = {
75071,
},
["Inferno Ping"] = {
75072,
},
["Volunteer"] = {
75076,
},
["Burning Heat"] = {
75077,
75083,
77768,
82301,
92934,
369006,
421639,
},
["Boon of Bwonsamdi"] = {
75080,
272122,
277237,
278296,
285981,
},
["Vol'jin's War Drums"] = {
75082,
75102,
},
["Boon of Bwonsamdi - Force Cast"] = {
75085,
},
["Forceitem Sambino's Earthbind Totem"] = {
75087,
},
["Place Modified Stoneclaw Totem"] = {
75089,
},
["Place Modified Strength of Earth Totem"] = {
75090,
},
["Place Modified Stoneskin Totem"] = {
75091,
},
["Climbing Tree Effects"] = {
75092,
},
["Forceitem Sambino's Stoneclaw Totem"] = {
75093,
},
["Forceitem Sambino's Stoneskin Totem"] = {
75094,
},
["Forceitem Sambino's Strength of Earth Totem"] = {
75095,
},
["Summon Thunder Spirit"] = {
75096,
},
["Waltz Right In: Mook Disguise"] = {
75098,
},
["Zalazane's Shield"] = {
75099,
75223,
75497,
},
["Toshe's Vortex"] = {
75104,
},
["Zalazane's Remains"] = {
75105,
},
["Summon Bwonsamdi"] = {
75108,
244684,
254160,
254165,
272644,
},
["Toshe's Vortex Trigger"] = {
75109,
},
["RC Car (Blue) Look and Pacify"] = {
75110,
},
["Blue Crashin' Thrashin' Racer Controller"] = {
75111,
},
["Summon Toshe's Vortex"] = {
75112,
},
["Bear Bounce"] = {
75119,
},
["Life of the Party: PC - Bubbly"] = {
75122,
},
["Life of the Party: PC - Dance"] = {
75123,
},
["Life of the Party: PC - Hors D'Oeuvres"] = {
75124,
},
["Blade Tempest"] = {
75125,
75126,
93372,
93373,
125301,
125310,
125312,
125325,
125327,
166748,
166849,
358496,
358501,
},
["Kill Frostmourne Players"] = {
75127,
},
["Kezan Citizen on Bleachers: Throw Kaja'Cola Can"] = {
75133,
},
["Blue Clockwork Rocket Bot"] = {
75134,
},
["Tiny Blue Ragdoll"] = {
75135,
},
["Ethereal Portal"] = {
75136,
},
["Chuck-a-bear"] = {
75139,
97395,
},
["Dream of Skywall"] = {
75141,
},
["Dream of Deepholm"] = {
75142,
},
["Dream of Hyjal"] = {
75144,
},
["Dream of Ragnaros"] = {
75145,
},
["Dream of Azshara"] = {
75146,
},
["Spirit of the Tiger"] = {
75147,
},
["Embersilk Net"] = {
75148,
75247,
},
["Ghostly Spellthread"] = {
75149,
75255,
},
["Powerful Ghostly Spellthread"] = {
75150,
75310,
},
["Enchanted Spellthread"] = {
75151,
75250,
},
["Powerful Enchanted Spellthread"] = {
75152,
75309,
},
["Spore Blast"] = {
75153,
172728,
},
["Illustrious Grand Master Tailor"] = {
75157,
},
["Bloody Rip"] = {
75160,
},
["Spinning Rake"] = {
75161,
},
["Spirit of the Tiger Aura"] = {
75165,
},
["Spirit of the Tiger Aura (Rider)"] = {
75166,
},
["Cancel Spirit of the Tiger"] = {
75167,
},
["Matriarch's Shroud"] = {
75179,
},
["Detect QZS 3"] = {
75180,
},
["Summon Zen'tabra"] = {
75181,
142430,
212691,
},
["Force Cast Summon Zen'tabra"] = {
75182,
},
["Unravel Embersilk Cloth"] = {
75183,
},
["Zen'tabra Cue"] = {
75185,
},
["Force Cast Spirit of the Tiger"] = {
75186,
},
["Summon Tiger Matriarch"] = {
75187,
},
["Force Cast Summon Tiger Matriarch"] = {
75188,
},
["Mount Sea Turtle"] = {
75189,
},
["Weakening"] = {
75192,
},
["Ping Zen'tabra"] = {
75195,
},
["Force Cast Ping Zen'tabra"] = {
75196,
},
["Zen'tabra Credit"] = {
75197,
},
["Despawn Turtle"] = {
75200,
},
["Flamebreaker"] = {
75206,
},
["Vashj'ir Seahorse"] = {
75207,
},
["Create Tabard Box"] = {
75209,
},
["Erunak's Meatstick Visual"] = {
75210,
},
["Flamescour"] = {
75211,
87373,
},
["Controller Summon Zen'tabra Trigger"] = {
75212,
},
["Boss Emote & No Summon Aura"] = {
75213,
},
["Tiki Mask Visual 01"] = {
75214,
75228,
},
["[DND] Travel Transform"] = {
75216,
},
["Erunak's Meatstick Ping"] = {
75217,
},
["Invocation of Flame"] = {
75218,
75222,
75232,
75233,
93777,
93778,
93779,
},
["Tiki Mask Visual 02"] = {
75219,
75229,
},
["Tiki Mask Visual 03"] = {
75220,
75230,
},
["Increased Mod Detected Range"] = {
75224,
76651,
},
["Invocation of Shadowflame"] = {
75225,
448013,
448028,
},
["Love Heart - Generic"] = {
75226,
176795,
281108,
},
["Summon Fireboar"] = {
75227,
},
["Invoked Shadowflame"] = {
75235,
},
["Meatstick Transform"] = {
75236,
},
["Shadowflame Nova"] = {
75238,
169035,
169036,
203346,
222575,
222576,
410139,
},
["Snuffle Cue"] = {
75239,
},
["Reverberating Stomp"] = {
75241,
360213,
},
["Rock Punch"] = {
75242,
263622,
},
["Phase - Quest Zone-Specific 9 - Emerald Dream"] = {
75243,
},
["Slash"] = {
75244,
130524,
132966,
158083,
168383,
168598,
170371,
185497,
189067,
260058,
261044,
290434,
290755,
294183,
298580,
341889,
341931,
357082,
387238,
392465,
395028,
406765,
428679,
431147,
455148,
1215092,
1217079,
1223617,
1236626,
1253926,
1253941,
1253959,
1253964,
1254039,
1323252,
1328940,
1332548,
},
["Burning Shadowbolt"] = {
75245,
75246,
},
["Deathsilk Belt"] = {
75248,
},
["Deathsilk Bracers"] = {
75249,
},
["Deathsilk Shoulders"] = {
75251,
},
["Deathsilk Boots"] = {
75252,
},
["Deathsilk Gloves"] = {
75253,
},
["Deathsilk Leggings"] = {
75254,
},
["Deathsilk Cowl"] = {
75256,
},
["Deathsilk Robe"] = {
75257,
},
["Spiritmend Belt"] = {
75258,
},
["Spiritmend Bracers"] = {
75259,
},
["Spiritmend Shoulders"] = {
75260,
},
["Spiritmend Boots"] = {
75261,
},
["Spiritmend Gloves"] = {
75262,
},
["Spiritmend Leggings"] = {
75263,
},
["Embersilk Bag"] = {
75264,
},
["Otherworldly Bag"] = {
75265,
},
["Spiritmend Cowl"] = {
75266,
},
["Spiritmend Robe"] = {
75267,
},
["Hyjal Expedition Bag"] = {
75268,
},
["Vicious Fireweave Belt"] = {
75269,
},
["Vicious Embersilk Bracers"] = {
75270,
},
["Shredding Swipe"] = {
75271,
1312026,
},
["Seeping Twilight"] = {
75274,
75317,
75318,
104534,
104537,
},
["Turtle Timer Aura"] = {
75276,
},
["Turtle Timer Expired"] = {
75277,
},
["Summon Shark"] = {
75278,
196950,
278136,
},
["Attack Turtle"] = {
75279,
},
["Red Radiation Large"] = {
75280,
},
["Summon Turtle Death Bunny"] = {
75281,
},
["Ride Shark"] = {
75282,
256410,
},
["Turtle Blood"] = {
75283,
},
["Summon Vashj'ir Fathom-Stalker (for QGs)"] = {
75284,
},
["Area Remove Phase 3 and Invis 3"] = {
75286,
},
["Black Embersilk Gown"] = {
75288,
},
["High Society Top Hat"] = {
75289,
},
["Vicious Fireweave Bracers"] = {
75290,
},
["Vicious Embersilk Shoulders"] = {
75291,
},
["Vicious Fireweave Shoulders"] = {
75292,
},
["Vicious Embersilk Belt"] = {
75293,
},
["Vicious Fireweave Boots"] = {
75294,
},
["Vicious Embersilk Gloves"] = {
75295,
},
["Vicious Fireweave Gloves"] = {
75296,
},
["Vicious Embersilk Boots"] = {
75297,
},
["Belt of the Depths"] = {
75298,
},
["Dreamless Belt"] = {
75299,
},
["Breeches of Mended Nightmares"] = {
75300,
},
["Flame-Ascended Pantaloons"] = {
75301,
},
["Vicious Fireweave Pants"] = {
75302,
},
["Vicious Fireweave Robe"] = {
75303,
},
["Vicious Fireweave Cowl"] = {
75304,
},
["Vicious Embersilk Robe"] = {
75305,
},
["Vicious Embersilk Cowl"] = {
75306,
},
["Vicious Embersilk Pants"] = {
75307,
},
["Illusionary Bag"] = {
75308,
},
["Tsunami"] = {
75311,
76045,
76560,
76567,
89183,
},
["Tsunami Knockback"] = {
75312,
},
["Bang Ritual Gong"] = {
75313,
},
["Omen Event Credit"] = {
75319,
},
["Valiona's Flame"] = {
75321,
},
["Reverberating Hymn"] = {
75322,
75323,
},
["Targeted Remove from Phase 3"] = {
75324,
},
["Two If By Boat: Force Cast from Gossip - Horde"] = {
75325,
},
["Two If By Boat: Force Cast from Gossip - Alliance"] = {
75326,
},
["Voice of the Spirits Levitate"] = {
75333,
},
["Two If By Boat: Summon Water Explorer"] = {
75335,
},
["Water Explorer"] = {
75337,
},
["Earth Spike"] = {
75339,
76603,
77975,
80117,
89398,
90302,
90625,
94974,
95729,
160165,
160166,
167055,
167056,
248360,
248361,
270431,
275184,
275188,
275194,
275242,
364023,
375411,
393458,
394978,
394980,
394981,
394986,
457336,
1261264,
1284020,
},
["Nightmare Pool"] = {
75340,
303818,
303819,
303956,
303958,
},
["Toshe's Hunting Spear"] = {
75342,
},
["Summon Sambino's Air Balloon"] = {
75345,
},
["Inflate Air Balloon"] = {
75346,
},
["Torpid Shadows"] = {
75348,
75350,
75351,
},
["Whirwind"] = {
75349,
},
["Gnaws Tooth"] = {
75352,
},
["Turtle Frag"] = {
75353,
},
["Horrifying Howl"] = {
75355,
84813,
452440,
452441,
452442,
},
["Fisticuffs"] = {
75356,
394019,
},
["Two If By Boat: Summon Water Traveler"] = {
75357,
},
["Water Traveler"] = {
75358,
},
["Seasoned Brandy"] = {
75359,
},
["Swashbuckling Slice"] = {
75361,
255614,
},
["Rusty Rapier"] = {
75363,
82595,
},
["Big Badda Boom"] = {
75364,
},
["Bwonsamdi Bones Dot"] = {
75373,
},
["Bwonsamdi Bones Periodic Fear"] = {
75374,
},
["Turtle Parts 01"] = {
75375,
},
["Turtle Parts 02"] = {
75376,
},
["Bwonsamdi's Charge"] = {
75377,
},
["Burrow Visual"] = {
75379,
95319,
202496,
},
["Parrrley!"] = {
75380,
},
["Saminbo's Air Balloon Kill Credit"] = {
75386,
},
["Tiny Mooncloth Carpet"] = {
75387,
},
["Rusty Cut"] = {
75388,
},
["Create Shark Bait"] = {
75390,
},
["Summon Shark Bait"] = {
75393,
},
["Gnaws Bait"] = {
75394,
},
["Planked"] = {
75395,
82599,
},
["Clear Debuffs"] = {
75396,
131998,
},
["Agility Training"] = {
75397,
},
["Blazing Trainer Credit"] = {
75398,
},
["Summon Bloodthirsty Shark"] = {
75399,
},
["Shark Bait"] = {
75400,
},
["Force Creator Ping Bunny"] = {
75401,
},
["Master Ping Sack"] = {
75402,
},
["Sack Ping Shark"] = {
75403,
},
["Fall to Death Aura"] = {
75404,
},
["Shark to Sack Aura"] = {
75405,
},
["Sack Ride Shark"] = {
75406,
},
["Shark to Creator Aura"] = {
75407,
},
["Creator Ride Shark"] = {
75408,
},
["Turn Left"] = {
75409,
193392,
259933,
271602,
},
["Ascend"] = {
75410,
166712,
218204,
321218,
321262,
334012,
341851,
389496,
1289903,
1289904,
1289939,
1289940,
1289947,
1289948,
1309739,
},
["Turn Right"] = {
75411,
193393,
259944,
271601,
1233906,
1239713,
},
["Rallying Shout"] = {
75414,
75415,
407124,
},
["Rally"] = {
75416,
87761,
93954,
165551,
165570,
226071,
238576,
240005,
336166,
350831,
433115,
463931,
1217475,
1224481,
1225919,
1263289,
},
["Mounting Check"] = {
75420,
},
["Echo Isles: Unlearned Troll Recruit Taxi"] = {
75421,
},
["Echo Isles: Unlearned Troll Battle Taxi"] = {
75422,
},
["Bones of Bwonsamdi"] = {
75425,
},
["Bones of Bwonsamdi Aura"] = {
75426,
},
["The Skullcracker"] = {
75428,
75543,
95324,
95326,
},
["Spawn Invisibility Aura (QZS 2)"] = {
75433,
},
["See Sen'jin Frog Invis"] = {
75434,
},
["Clubbed"] = {
75436,
},
["Chains of Woe"] = {
75437,
75441,
75464,
75539,
82189,
82192,
82196,
95301,
95302,
95311,
95313,
95314,
95315,
},
["Black Shot"] = {
75439,
140339,
192398,
1213305,
1213313,
},
["Descend"] = {
75443,
98851,
99097,
99442,
169272,
169275,
169278,
169322,
172643,
218107,
445591,
1289889,
1289891,
1289937,
1289938,
1289945,
1289946,
},
["Bwonsamdi's Boot"] = {
75448,
},
["Kersplash"] = {
75449,
209138,
},
["Honor Points +16"] = {
75450,
},
["Force Rope Beam"] = {
75451,
},
["Rope Beam 2"] = {
75452,
},
["Cosmetic - Arcane Force Shield (Blue - large)"] = {
75454,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Piercing Twilight"] = {
75456,
75458,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["Eject Visual Only!"] = {
75459,
},
["Summon Jeweled Scarab"] = {
75462,
},
["Beetle Burrow"] = {
75463,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Shark Timer Aura"] = {
75467,
},
["Corrupted"] = {
75468,
79773,
79774,
199198,
232350,
232357,
232358,
232364,
287042,
307274,
307283,
309624,
312640,
315681,
315897,
316232,
318555,
427764,
463598,
472941,
473313,
1300808,
},
["Flameward Activated"] = {
75470,
},
["Flameward Defended"] = {
75471,
},
["Reverse Cast Creator Ride Shark"] = {
75472,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Dusk Shroud"] = {
75476,
75483,
251334,
},
["Scaly Nimbleness"] = {
75477,
75480,
},
["Summon Charbringer"] = {
75478,
},
["Spirit Vision Kill Credit"] = {
75479,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Summon Spirit of Farseer Gadra"] = {
75482,
},
["Pure Genuis"] = {
75487,
},
["Ogre Rage"] = {
75488,
},
["Cobra"] = {
75489,
},
["Eyes of Twilight"] = {
75490,
75495,
},
["Sandstorm"] = {
75491,
93470,
93471,
93472,
93473,
136894,
136895,
136899,
144082,
196144,
239391,
239392,
252264,
257157,
257495,
257564,
257570,
257571,
257572,
257580,
270759,
273853,
273858,
273866,
273868,
273870,
301065,
301521,
301523,
301528,
301535,
301542,
301543,
301544,
306507,
306508,
381973,
381974,
1237671,
1237672,
1246351,
1246355,
1248321,
},
["Spirit Vision 2"] = {
75492,
},
["Twilight Renewal"] = {
75493,
75494,
},
["Ice Spear Visual"] = {
75498,
},
["Shark Bait Timer"] = {
75499,
},
["Shark Timer Expired"] = {
75500,
},
["Summon Shark Bait Turtle"] = {
75501,
},
["Shark Bait Master Notice"] = {
75502,
},
["Wounded Turtle Ping"] = {
75503,
},
["Force Cast Ride Shark"] = {
75504,
},
["Cancel Screen Effect"] = {
75505,
},
["Camera Bind Sight"] = {
75508,
75512,
},
["Twilight Mending"] = {
75509,
},
["Permanent Feign Death (Drowned State)"] = {
75511,
},
["Spawn Invisibility Aura (QZM)"] = {
75513,
},
["See Celebration Invisibility"] = {
75514,
},
["Summon Camera"] = {
75516,
97635,
97718,
98065,
98567,
102493,
102805,
105971,
},
["Ptah Explosion"] = {
75519,
},
["Twilight Corruption"] = {
75520,
75566,
75569,
76188,
107852,
107864,
373065,
},
["Summon Dustbone Horror"] = {
75521,
},
["Dead Naga Kill Credit"] = {
75522,
},
["Dead Naga Destination Reached"] = {
75523,
},
["Boss Emote"] = {
75524,
82943,
82947,
121254,
122133,
122182,
209873,
216346,
227515,
228996,
246841,
250485,
313353,
314393,
330998,
401691,
},
["Create Greyscale Hatchling Cover"] = {
75525,
},
["Create Greyscale Hatchling"] = {
75526,
},
["Haunted Touch"] = {
75527,
},
["Tortured Soul"] = {
75528,
200831,
250709,
},
["Agile Focus"] = {
75529,
},
["Sticky Webbing"] = {
75530,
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
["Gnomeregan Pride"] = {
75531,
},
["Darkspear Pride"] = {
75532,
},
["Wily Wits"] = {
75533,
},
["Drop Bait"] = {
75535,
},
["I am a Heap of Meat"] = {
75537,
},
["Abyssal Ride Kill Credit"] = {
75538,
},
["Flame Bolt"] = {
75540,
77370,
144568,
144570,
162351,
162369,
219202,
246923,
262166,
289357,
376063,
377447,
383224,
383225,
428563,
456772,
},
["Quicksand"] = {
75546,
75547,
75548,
89396,
89648,
136521,
136851,
136860,
136861,
137572,
137698,
137699,
137700,
137756,
137757,
137759,
137760,
137761,
137762,
137763,
137764,
137765,
137800,
137801,
137802,
137803,
137804,
137805,
137806,
192040,
192041,
192042,
192043,
192046,
192047,
192053,
261906,
261909,
261914,
261915,
},
["Bar Fight!: Throw Bottle of Grog - Alliance"] = {
75551,
},
["Bar Fight!: Throw Bottle of Grog - Horde"] = {
75552,
},
["Flame Ascendancy"] = {
75554,
75567,
},
["Lava Blast"] = {
75556,
173514,
173516,
173517,
173518,
173529,
173530,
176332,
176333,
176334,
176335,
176336,
176338,
176345,
176767,
176768,
178176,
178177,
178179,
178180,
280041,
394344,
394346,
394361,
445781,
452252,
454767,
454807,
454808,
454809,
},
["Ascendant Strike"] = {
75557,
335197,
335215,
335261,
335267,
342957,
},
["Bar Fight!: Throw Turkey Leg - Alliance"] = {
75558,
},
["Bar Fight!: Throw Turkey Leg - Horde"] = {
75559,
},
["Deliver Life-Rocket"] = {
75560,
75635,
},
["Anti-Pirate Bomb"] = {
75561,
},
["Throw Watery Orb"] = {
75564,
},
["Retrieving Shell"] = {
75570,
},
["Swarming Serpent Trap Credit"] = {
75574,
},
["Swarming Serpent Trap Credit (Final)"] = {
75575,
},
["Force Player to Take Shell Fragment"] = {
75576,
},
["Targeted Remove See Invis 1"] = {
75578,
},
["River Boat: Leaving Area Warning"] = {
75579,
},
["Despawn Air Balloon"] = {
75581,
},
["Inflict Pain"] = {
75590,
76497,
},
["Divine Reckoning"] = {
75591,
75592,
},
["Break Lodestone"] = {
75594,
},
["Wrangling a Silithid Turn-In"] = {
75595,
},
["Frosty Flying Carpet"] = {
75596,
75597,
},
["Cannons: Water Cannonball"] = {
75598,
},
["Crimson Wall"] = {
75599,
},
["Rocket Rescue Faction Check"] = {
75600,
},
["Twilight Barrage"] = {
75601,
107286,
107287,
107439,
107501,
302299,
302300,
302301,
302303,
302305,
343147,
343152,
343153,
1281579,
},
["I am a Big Giant Chain"] = {
75602,
},
["Nemesis Strike"] = {
75603,
75604,
},
["See Tortolla Chain 01"] = {
75605,
},
["See Tortolla Chain 02"] = {
75606,
},
["Forcecast Grip Loss"] = {
75607,
},
["Kneeling in Supplication"] = {
75608,
},
["Crumbling Ruin"] = {
75609,
},
["Evolution"] = {
75610,
75697,
136209,
139144,
174069,
174454,
174455,
174456,
174457,
315827,
315829,
454986,
454987,
},
["Twilight Explosion"] = {
75611,
77623,
77624,
78950,
84207,
},
["Celestial Dragon"] = {
75613,
},
["Celestial Steed"] = {
75614,
},
["Cancel Chain 01 Invisibility"] = {
75615,
},
["Cancel Chain 02 Invisibility"] = {
75616,
},
["Omega Stance"] = {
75622,
75623,
77106,
},
["Energizing Growth"] = {
75624,
89124,
},
["Summon a Twilight Dominator"] = {
75625,
},
["Force Player to Summon Dominator"] = {
75626,
},
["Speedbarge Diving Helm"] = {
75627,
75651,
},
["Hatch"] = {
75629,
133700,
133702,
133752,
134336,
134812,
137534,
138905,
198242,
219535,
255506,
255513,
264233,
264239,
264240,
266178,
267244,
271815,
273713,
298112,
298117,
368035,
368037,
368039,
432656,
436408,
446769,
458898,
459554,
1215406,
1250203,
1250813,
1289205,
1293059,
1293077,
1293079,
1296738,
1299245,
1300624,
1300696,
1303022,
1303024,
1303029,
1303030,
1303033,
1303034,
1304026,
1308863,
},
["Summon a Wee Turtle"] = {
75630,
},
["Bar Fight!: Throw Bottle of Grog - Rizzle Brassbolts & Zamek"] = {
75631,
},
["Big Water Bubbles Aura"] = {
75632,
144352,
245506,
},
["Phase 1 Intro Aura"] = {
75633,
},
["Periodic Trigger Phase Aura"] = {
75634,
1214215,
},
["Emerald Drake Flight"] = {
75639,
},
["Summon Corruptor"] = {
75640,
},
["Extreme Cooking"] = {
75643,
},
["Drain Essence"] = {
75645,
104905,
104906,
108610,
173356,
174740,
176701,
176859,
183510,
184672,
186048,
199837,
205111,
205112,
240314,
256878,
266036,
288411,
310206,
314992,
314993,
314994,
314995,
320861,
325815,
325821,
325823,
325835,
327052,
327771,
327773,
339782,
339788,
339888,
346651,
346653,
346654,
351675,
351676,
382087,
444461,
448096,
448097,
448098,
1229485,
1229488,
1294356,
1294357,
1294358,
},
["Ride Submerge Bunny Seat 2"] = {
75647,
},
["Ride Sandbox Tiger"] = {
75648,
},
["Nether Dragon Essence"] = {
75649,
75650,
75653,
75654,
},
["In The Outhouse: Summon Drag Master Miglen - Alliance"] = {
75652,
},
["Summon Shadow Gale Stalker"] = {
75655,
},
["Shadow Gale Trigger"] = {
75656,
},
["Shadow Gale"] = {
75664,
75692,
75694,
449939,
449983,
449985,
450001,
450006,
450021,
450022,
450645,
461513,
462996,
},
["Consume Life Energy"] = {
75665,
75718,
75725,
75818,
79766,
79767,
79768,
80968,
},
["Second Flamegate Entry"] = {
75667,
},
["Aerial Swipe"] = {
75668,
},
["Aerial Swipe (effect)"] = {
75669,
},
["Find My Tentacle"] = {
75670,
},
["Reverse Cast Creator Ride Tentacle"] = {
75671,
},
["Find My Submerge Bunny"] = {
75672,
},
["Find My Submerge Bunny 2"] = {
75673,
},
["Force Player Ride Submerge Bunny 2"] = {
75674,
},
["Shadow Gale Trigger Run Speed Trigger"] = {
75675,
},
["Wave 0: Intro"] = {
75679,
},
["Summon Naga Assailant"] = {
75680,
},
["Ping Guard"] = {
75682,
216784,
370202,
370210,
370214,
},
["High Tide"] = {
75683,
157154,
288675,
409259,
428155,
},
["Impaling Pull"] = {
75684,
75685,
75686,
79583,
82742,
82745,
92072,
121747,
121754,
},
["Seedling Pod Visual"] = {
75687,
},
["Pirate's Crowbar"] = {
75689,
},
["Waterspout"] = {
75690,
90440,
90444,
90461,
90471,
90479,
90484,
90489,
90495,
90497,
120519,
120520,
120521,
120556,
124648,
124650,
124651,
124652,
127896,
139149,
139158,
139159,
139165,
140809,
270925,
375422,
388941,
1261283,
1261284,
},
["Create Firelance"] = {
75691,
},
["Darkspear Overcloak"] = {
75693,
},
["Spinning Trident"] = {
75698,
76619,
},
["Noxious Spores"] = {
75702,
320179,
320180,
320182,
324118,
333136,
341993,
342022,
1215628,
1215630,
1215636,
},
["Wave 1"] = {
75703,
401014,
},
["Summon Faceless Corruptor"] = {
75704,
},
["Naga Punch"] = {
75705,
75891,
},
["Nether Beam Periodic"] = {
75706,
},
["In The Outhouse: Summon Rugfizzle - Horde"] = {
75707,
},
["Ride Submerge Bunny Seat 3"] = {
75711,
},
["Summon Twilight Egg"] = {
75723,
},
["Seeds of Discord"] = {
75724,
},
["Summon Erunak"] = {
75726,
77963,
},
["Timer - 005.0 Seconds"] = {
75727,
},
["Jousting Forward Attack"] = {
75728,
},
["Flying a Guardian"] = {
75729,
88612,
},
["Emergency Rocket-Pack"] = {
75730,
},
["Twilight Evolution"] = {
75732,
},
["Lava Bolt"] = {
75733,
76110,
76128,
76171,
81531,
81561,
87710,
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
["Find Naga"] = {
75734,
},
["Reverse Cast Lava Burst"] = {
75735,
},
["Emergency Bailout"] = {
75736,
},
["Summon Rocket Rescue Balloon"] = {
75737,
76107,
},
["Force Player to Summon Rocket Rescue Balloon"] = {
75738,
},
["Megs or Kelsey Bailout"] = {
75742,
},
["Summon Naga Death Bunny"] = {
75743,
},
["Naga Explosion"] = {
75744,
},
["Underwater Explosion Visual"] = {
75745,
},
["Parachute (Fixed)"] = {
75747,
},
["Force Player Bubble Vehicle"] = {
75750,
},
["Bubble Self - Intro"] = {
75751,
},
["Cancel Rocket Pack Aura"] = {
75752,
},
["Emergency Rocket-Pack Xtreme"] = {
75753,
},
["Emergency Bailout Xtreme"] = {
75754,
},
["Blackout Timer"] = {
75757,
},
["Wake Up Dead"] = {
75759,
84356,
98387,
102931,
105280,
122344,
},
["[DND] Music"] = {
75760,
75765,
75767,
75782,
1328409,
1328410,
1328415,
1328416,
1328425,
},
["Bubble Blast"] = {
75761,
79765,
114965,
114966,
126923,
220422,
227420,
227434,
256458,
267793,
267806,
304907,
304908,
389257,
389279,
},
["Umbral Mending"] = {
75763,
79467,
},
["Bloodpetal Blossom"] = {
75768,
},
["Bloodpetal Bloom State"] = {
75770,
},
["Burning Weapon"] = {
75772,
75773,
},
["Summon Bloodpetal Blossom"] = {
75774,
},
["Throw Gears"] = {
75775,
279260,
},
["Dummy Spell for Targeting"] = {
75776,
75794,
},
["Intro Invis"] = {
75777,
},
["[DND] Marker"] = {
75779,
},
["[DND] See Quest Invisibility 1"] = {
75780,
},
["Remove Mount Aura"] = {
75781,
},
["Enfeebling Blow"] = {
75789,
},
["Rampant Growth"] = {
75790,
173116,
173132,
182762,
182763,
182764,
210827,
210835,
219248,
266103,
266105,
278515,
338434,
338455,
344783,
390127,
394032,
394033,
404521,
441483,
441487,
},
["Feeble Body"] = {
75792,
},
["Summon Bloodpetal Sprout"] = {
75795,
},
["Flying a Guardian [Combat]"] = {
75803,
},
["Jousting Forward Attack [Combat]"] = {
75804,
},
["Resolve Combat"] = {
75805,
},
["Water Window Break Visual"] = {
75808,
},
["Shield of Nightmares"] = {
75809,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Aura of Acceleration"] = {
75817,
},
["Cannons: Speedbarge Cannonball"] = {
75819,
},
["Manifested Nightmares"] = {
75820,
},
["Manifested Nightmare"] = {
75821,
},
["Manifested Nightmare Visual"] = {
75822,
},
["Enforcers Ready"] = {
75824,
},
["Create Naga Scales Cover"] = {
75828,
},
["Create Pristine Naga Scale"] = {
75832,
},
["Frost Cannon"] = {
75833,
},
["Initiates Ready"] = {
75834,
},
["Wave 2"] = {
75836,
401015,
},
["Quicksilver Armor"] = {
75842,
75854,
},
["Malleable Goo Visual"] = {
75845,
},
["Superheated Quicksilver Armor"] = {
75846,
76015,
},
["Anemone Scent Cloud"] = {
75850,
},
["Pirate Ambush Master"] = {
75856,
},
["Alliance Pay It Forward See Inv"] = {
75857,
},
["Pirate Ambush"] = {
75858,
},
["Pirate Accuracy Increasing: Summon River Boat"] = {
75859,
},
["River Boat"] = {
75860,
75912,
76003,
76025,
76203,
76204,
},
["Binding Shadows"] = {
75861,
79466,
},
["Clear Dreams/Nightmares"] = {
75863,
},
["Vine Nature Zone"] = {
75864,
},
["Fireball Trigger"] = {
75865,
},
["Mount Vine"] = {
75867,
},
["Anemone Chemical Extraction"] = {
75868,
},
["Vashj'ir Intro Dazed"] = {
75869,
},
["Kelp Forest Invis Swap 2-3"] = {
75870,
},
["Blazing Aura"] = {
75885,
75886,
},
["Awaken Flames"] = {
75888,
},
["Summon Zin'jatari Scout"] = {
75890,
},
["Summon Taylor [P-5]"] = {
75892,
},
["Summon Erunak [P-5]"] = {
75893,
},
["Summon Soldier 1 [P-5]"] = {
75894,
},
["Summon Soldier 2 [P-5]"] = {
75895,
},
["Summon Soldier 3 [P-5]"] = {
75896,
},
["Summon Soldier 4 [P-5]"] = {
75897,
},
["Summon Soldier 5 [P-5]"] = {
75898,
},
["Summon Soldier 6 [P-5]"] = {
75899,
},
["Enter Fight Phase Aura"] = {
75900,
},
["Phase 5 Aura - Briny Cutter and Honor's Tomb"] = {
75901,
},
["Summon Naga 00"] = {
75904,
},
["Force Creator Summon Naga"] = {
75905,
77878,
},
["Lil' XT"] = {
75906,
},
["Arc Slash"] = {
75907,
233018,
235916,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Head)"] = {
75908,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Breath)"] = {
75909,
},
["Circle the Wagons, Er... Boats: Rowboat Sinks"] = {
75910,
},
["Oblivion"] = {
75911,
297983,
360180,
362319,
364528,
364531,
368962,
368963,
368964,
370133,
370134,
401951,
401952,
405291,
405293,
406436,
407222,
410086,
410636,
417537,
1229325,
1229326,
1229327,
1230666,
1249077,
},
["I am a Flaming Boulder"] = {
75916,
},
["Taylor Tag Naga"] = {
75917,
},
["Summon Anemone Fish Guardian"] = {
75918,
},
["Anemone Fish Guardian"] = {
75919,
},
["Remove Divine Intervention"] = {
75920,
},
["Taylor Ping Companions"] = {
75921,
},
["Searing Stone"] = {
75922,
},
["Heartbreaker"] = {
75924,
210738,
221536,
228528,
290537,
290555,
},
["Facing Saver"] = {
75925,
},
["Taylor Ping Companions 01"] = {
75927,
},
["Twilight Flames Trigger"] = {
75928,
86194,
},
["Underwater Rush"] = {
75929,
},
["Twilight Flames Primer"] = {
75933,
},
["Summon guardian"] = {
75937,
},
["Blood Guzzle"] = {
75941,
},
["Voodoo Illusion"] = {
75942,
},
["Fire and the Flames"] = {
75946,
196222,
},
["X-53 Touring Rocket"] = {
75953,
75973,
},
["Entangling Shot"] = {
75961,
},
["Briny Cutter Invis Self"] = {
75963,
},
["Full Monte"] = {
75968,
75969,
},
["Kelp Forest Quest Invisibility Detection Erunak"] = {
75974,
},
["Invis Erunak"] = {
75975,
},
["Circle the Wagons, Er... Boats: Summon River Boat"] = {
75976,
},
["Aerial Rescue"] = {
75978,
},
["Awaiting Rescue"] = {
75981,
},
["Remove Mount Aura with Rescue"] = {
75982,
},
["Eden Growth"] = {
75988,
98142,
},
["Bubbled"] = {
75989,
133658,
420503,
424675,
430912,
1306837,
1307022,
},
["Rocket Rescue Balloon Armed!"] = {
75990,
},
["Emergency Rocket Pack"] = {
75991,
162896,
162897,
},
["Flourish"] = {
75994,
184879,
185019,
197721,
262590,
262785,
373628,
1261079,
},
["[DND]Talk"] = {
75996,
},
["Fungal Spores"] = {
76001,
80564,
173137,
173139,
174704,
174706,
277536,
277547,
443808,
1271141,
1271145,
1271146,
1271147,
1271149,
},
["Burning Metal"] = {
76002,
},
["Absorb Earth"] = {
76004,
76005,
},
["Cosmetic - Fire Pillar"] = {
76006,
},
["Lava Spout"] = {
76007,
88536,
93692,
94343,
387950,
},
["Fiery Explosion"] = {
76010,
87822,
99977,
102562,
110261,
110263,
},
["Air Line"] = {
76011,
},
["Egg Wave"] = {
76012,
},
["Jagged Rock Shield"] = {
76014,
},
["Erunak's Lightning"] = {
76016,
},
["Ulthok Intro Visual State"] = {
76017,
},
["Ulthok Intro Visual Impact"] = {
76018,
},
["Air Tank Bubbles"] = {
76020,
},
["Ulthok Intro Visual Ceiling Impact"] = {
76021,
},
["Jagged Rocks"] = {
76022,
},
["Transfer Phase 5-6"] = {
76024,
},
["Absorb Water"] = {
76029,
},
["Apply Anemone Chemicals"] = {
76033,
},
["Water Infused Blades"] = {
76036,
},
["Phase 6 Aura - Briny Cutter and Honor's Tomb"] = {
76039,
},
["Re-Breather"] = {
76040,
},
["Summon Oceanic Broadhead"] = {
76042,
},
["Thorn Slash"] = {
76044,
},
["Dark Fissure"] = {
76047,
76066,
76085,
91371,
91375,
243999,
244003,
244005,
},
["[DND] Lil' XT"] = {
76069,
76071,
76079,
76092,
76096,
76098,
76099,
76114,
76116,
},
["Unbound Cyclone"] = {
76080,
76081,
},
["Thunderdrome Event Fail"] = {
76082,
},
["Stop Poking Me"] = {
76091,
},
["Burning Wound"] = {
76093,
99399,
99401,
201080,
224602,
346278,
346279,
391189,
391191,
394904,
394906,
397113,
1222970,
},
["Absorb Thunder"] = {
76095,
},
["Forcecast Shark Summon"] = {
76106,
},
["Pirate Ambush Force Cast"] = {
76115,
},
["Cosmetic - Ice Deep Freeze (visual + root and freeze animation)"] = {
76117,
},
["Ravenous Rush"] = {
76118,
},
["Carrying a Bear"] = {
76119,
},
["Get Rid of Bear"] = {
76120,
},
["Summon Abductor Aura"] = {
76121,
77902,
},
["Summon Abductor"] = {
76122,
77990,
81526,
},
["Force Creator Ride Abductor"] = {
76123,
},
["Find Abductor"] = {
76124,
},
["Reverse Cast Ride"] = {
76125,
79269,
84682,
90326,
90428,
91550,
93647,
232720,
},
["Creator Summon Erunak Rescue 02"] = {
76126,
},
["Summon Erunak Rescue 02"] = {
76127,
},
["Quest Invisibility Detection 1 - Shallow's End"] = {
76129,
},
["See Invis Prevention"] = {
76130,
},
["Treetop Spell Bar Update"] = {
76132,
97400,
},
["Acidic Sweat"] = {
76136,
76137,
},
["Gronn Knockback Cosmetic"] = {
76138,
},
["Fire Powered"] = {
76139,
},
["Engulfed"] = {
76140,
84599,
},
["Bear Returns"] = {
76141,
},
["Earth Powered"] = {
76142,
},
["Low Health"] = {
76143,
89084,
},
["Earthen Restoration"] = {
76144,
},
["Wind Powered"] = {
76145,
},
["Water Powered"] = {
76148,
},
["Refreshing Splash"] = {
76149,
},
["Beguile"] = {
76151,
168948,
242651,
242653,
},
["Transform Taylor"] = {
76152,
},
["Flame Dispersion"] = {
76160,
},
["Pirate Accuracy Increasing: Eject - Jump Charge Dest"] = {
76161,
},
["First Flamegate Entry"] = {
76162,
},
["Shadow of Obsidius"] = {
76164,
},
["Emberstrike"] = {
76165,
76166,
},
["Twitchy"] = {
76167,
},
["Ebonsteel Belt Buckle"] = {
76168,
76439,
},
["Open Horde Cage"] = {
76172,
},
["Folded Obsidium"] = {
76178,
},
["Hardened Obsidium Bracers"] = {
76179,
},
["Hardened Obsidium Gauntlets"] = {
76180,
},
["Hardened Obsidium Belt"] = {
76181,
},
["Hardened Obsidium Boots"] = {
76182,
},
["Vol'jin's Totems"] = {
76183,
},
["Alpha Beams"] = {
76184,
76904,
76907,
76912,
76956,
91205,
},
["Stone Blow"] = {
76185,
},
["99% Damage Reduction"] = {
76187,
101386,
},
["Crepuscular Veil"] = {
76189,
76190,
},
["Twilight Blast Periodic Trigger"] = {
76192,
},
["Summon Personal Dead Naga"] = {
76193,
},
["Blazing Inferno"] = {
76195,
76217,
92153,
92154,
357179,
357181,
357182,
357183,
405665,
408097,
408201,
},
["Taxi - Vashj'ir - Deepmist -> Silver Tide"] = {
76197,
},
["Taxi - Vashj'ir - Silver Tide -> Smuggler's Hole"] = {
76198,
},
["Fury of the Wolf"] = {
76201,
97498,
97605,
},
["Seismic Smash"] = {
76202,
82264,
424888,
},
["Emerald Flameweaver Drake Breath"] = {
76205,
},
["Mindbender Player Vehicle Aura"] = {
76206,
},
["Summon Ancient Vengeance Right"] = {
76208,
},
["Summon Ancient Vengeance left"] = {
76209,
},
["Summon Emerald Flameweaver"] = {
76212,
},
["Self Stun - 6 seconds"] = {
76216,
},
["Ghostly Claw"] = {
76218,
},
["Short Invis Detection 1"] = {
76219,
},
["Barrier Channel"] = {
76221,
},
["Mind Control Visual"] = {
76222,
},
["Flame Wall"] = {
76223,
99243,
123965,
123966,
391614,
404083,
421944,
},
["See Invis (Normal)"] = {
76226,
},
["Invis (Normal)"] = {
76227,
},
["Invis (Special)"] = {
76228,
},
["See Invis (Special)"] = {
76229,
},
["Mind Fog"] = {
76230,
76231,
76234,
181396,
181397,
245094,
245099,
246318,
315677,
},
["Earth's Rage"] = {
76233,
95724,
},
["Fandral Creator Aura"] = {
76237,
},
["Ping Ysera 1"] = {
76238,
},
["Ping Ysera 2"] = {
76239,
},
["Ping Ysera 0"] = {
76240,
},
["Destroying Core"] = {
76241,
},
["Reanimated Abomination Script"] = {
76244,
},
["Area Restrict Abom"] = {
76245,
},
["Blamplosion"] = {
76248,
},
["Weapon Skills"] = {
76249,
76290,
76292,
76294,
76296,
76297,
76298,
76299,
76300,
76301,
106902,
202783,
352372,
},
["Armor Skills"] = {
76250,
76268,
76271,
76272,
76273,
76275,
76276,
76277,
76279,
76282,
106904,
202782,
366522,
},
["Icecrown's Chill"] = {
76251,
76253,
76395,
77812,
77813,
},
["Languages"] = {
76252,
79738,
79739,
79740,
79741,
79742,
79743,
79744,
79746,
79747,
79748,
79749,
131701,
143368,
143369,
262438,
262486,
273105,
274743,
292489,
292495,
312766,
312769,
362633,
362634,
443602,
443603,
1238201,
1238202,
},
["Naga Perimeter Alarm Visual (Floor)"] = {
76256,
},
["Hardened Obsidium Shoulders"] = {
76258,
},
["Hardened Obsidium Legguards"] = {
76259,
},
["Hardened Obsidium Helm"] = {
76260,
},
["Hardened Obsidium Breastplate"] = {
76261,
},
["Redsteel Bracers"] = {
76262,
},
["Redsteel Gauntlets"] = {
76263,
},
["Redsteel Belt"] = {
76264,
},
["Redsteel Boots"] = {
76265,
},
["Redsteel Shoulders"] = {
76266,
},
["Redsteel Legguards"] = {
76267,
},
["Redsteel Helm"] = {
76269,
},
["Redsteel Breastplate"] = {
76270,
},
["Supply Crate Threat"] = {
76278,
},
["Stormforged Bracers"] = {
76280,
},
["Stormforged Gauntlets"] = {
76281,
},
["Stormforged Belt"] = {
76283,
},
["Dummy Channel"] = {
76284,
145757,
},
["Stormforged Boots"] = {
76285,
},
["Stormforged Shoulders"] = {
76286,
},
["Stormforged Legguards"] = {
76287,
},
["Stormforged Helm"] = {
76288,
},
["Stormforged Breastplate"] = {
76289,
},
["Hardened Obsidium Shield"] = {
76291,
},
["Stormforged Shield"] = {
76293,
},
["Wall of Stone"] = {
76295,
},
["Summon Azsh'ir Sentry"] = {
76302,
},
["Twilight Protection"] = {
76303,
},
["Forcecast Naga Sentry Summon"] = {
76304,
},
["Adarrah's Breath"] = {
76305,
76306,
},
["Absorb Magic"] = {
76307,
76308,
},
["Totally Generic Dummy"] = {
76309,
},
["Player See Adarrah"] = {
76310,
},
["Summon Firelands Denizen"] = {
76311,
},
["Earthsmash"] = {
76312,
},
["Player Summon Adarrah"] = {
76313,
},
["Blazing Twilight Shield"] = {
76314,
},
["Summon Skywall Denizen"] = {
76315,
},
["Summon Deepholm Denizen"] = {
76316,
},
["Player See Adarrah CAVE"] = {
76317,
},
["See Adarrah CAVE"] = {
76318,
},
["Special Helmet"] = {
76321,
94186,
},
["Summon Cindermaul's Chest"] = {
76322,
},
["See Samir"] = {
76326,
},
["Corrupted Flame"] = {
76332,
},
["Samir Saved"] = {
76333,
},
["Cooking - Cosmetic"] = {
76334,
},
["Burning Corruption"] = {
76335,
},
["Force Spiralung"] = {
76337,
},
["Summon Sun Orb"] = {
76338,
80352,
},
["Unrelenting Agony"] = {
76339,
76341,
},
["Twisted Arcane"] = {
76340,
79446,
},
["Summon Mack"] = {
76342,
},
["Samir Ping Mack"] = {
76343,
},
["Water Leak"] = {
76345,
76347,
},
["Mack Ride Samir"] = {
76346,
},
["Samir Drag Mack Rope"] = {
76348,
},
["I am a White Portal"] = {
76349,
},
["Spiralung"] = {
76350,
},
["Blessing of the Sun"] = {
76352,
76355,
},
["Portal to the Abyssal Maw"] = {
76353,
},
["Infrared = Infradead: Heat Signature Aura - Beast"] = {
76354,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (120%)"] = {
76356,
},
["Ram Horn Skull Visual"] = {
76357,
},
["Helios Burn"] = {
76359,
},
["Unstable Corruption Growth"] = {
76362,
},
["Wave of Corruption"] = {
76363,
270373,
270385,
270386,
270428,
273477,
273480,
275703,
395843,
395846,
395848,
395849,
},
["Summon Bloodmane's Ram"] = {
76364,
},
["QID 13913 Complete"] = {
76365,
},
["Infrared = Infradead: Heat Signature Aura - Beast (50%)"] = {
76367,
},
["High Overseer Bloodmane's Stranglehold"] = {
76368,
},
["Shadowflame Bolt"] = {
76369,
182172,
311622,
420575,
447966,
},
["Warped Twilight"] = {
76370,
76373,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (175%)"] = {
76371,
},
["Summon Meteor"] = {
76375,
87694,
87698,
87709,
87807,
},
["Assist Champion"] = {
76376,
},
["Entrails Transform"] = {
76381,
},
["Bait Orca"] = {
76382,
},
["Broiling Lava Aura"] = {
76386,
},
["Quiet the Cannons: Holdfast Cannon Cosmetic Fire"] = {
76387,
},
["Summon Orca"] = {
76390,
},
["Arcane Slash"] = {
76392,
206641,
211428,
1231222,
1231224,
1235368,
1235408,
},
["Muckbound"] = {
76393,
},
["Curse of the Azureborne"] = {
76394,
},
["Orca Ping Bait"] = {
76396,
},
["Player See UNLIT Bonfire"] = {
76398,
},
["Crimson Charge"] = {
76404,
},
["First Flamegate Exit"] = {
76405,
},
["Water Jet"] = {
76406,
76410,
110061,
135029,
150504,
176028,
181270,
187154,
213385,
215692,
219371,
226838,
231598,
258744,
264392,
1258901,
1260637,
1268562,
1271458,
1272287,
1281951,
},
["Crimson Shockwave"] = {
76409,
},
["Meat Grinder"] = {
76411,
76413,
175665,
175666,
176157,
176158,
198518,
198519,
220966,
220967,
269846,
269848,
453740,
453746,
},
["Meat Grinder Dizzy Trigger"] = {
76414,
},
["Horn of Cenarius"] = {
76421,
},
["Generic Threat"] = {
76422,
},
["Taunka Rage"] = {
76423,
},
["Static Burst"] = {
76429,
137162,
172672,
241216,
241229,
},
["Decapitator's Razor"] = {
76433,
},
["Cold-Forged Shank"] = {
76434,
},
["Fire-Etched Dagger"] = {
76435,
},
["Lifeforce Hammer"] = {
76436,
},
["Obsidium Executioner"] = {
76437,
},
["Obsidium Skeleton Key"] = {
76438,
94574,
},
["Pyrium Shield Spike"] = {
76440,
92436,
92437,
},
["Elementium Shield Spike"] = {
76441,
92432,
92433,
},
["Pyrium Weapon Chain"] = {
76442,
93448,
},
["Hardened Elementium Hauberk"] = {
76443,
},
["Hardened Elementium Girdle"] = {
76444,
},
["Elementium Deathplate"] = {
76445,
},
["Elementium Girdle of Pain"] = {
76446,
},
["Light Elementium Chestguard"] = {
76447,
},
["Light Elementium Belt"] = {
76448,
},
["Elementium Spellblade"] = {
76449,
},
["Elementium Hammer"] = {
76450,
},
["Elementium Poleaxe"] = {
76451,
},
["Elementium Bonesplitter"] = {
76452,
},
["Elementium Shank"] = {
76453,
},
["Elementium Earthguard"] = {
76454,
},
["Elementium Stormshield"] = {
76455,
},
["Vicious Pyrium Bracers"] = {
76456,
},
["Vicious Pyrium Gauntlets"] = {
76457,
},
["Vicious Pyrium Belt"] = {
76458,
},
["Vicious Pyrium Boots"] = {
76459,
},
["Vicious Pyrium Shoulders"] = {
76461,
},
["Vicious Pyrium Legguards"] = {
76462,
},
["Vicious Pyrium Helm"] = {
76463,
},
["Vicious Pyrium Breastplate"] = {
76464,
},
["Vicious Ornate Pyrium Bracers"] = {
76465,
},
["Vicious Ornate Pyrium Gauntlets"] = {
76466,
},
["Vicious Ornate Pyrium Belt"] = {
76467,
},
["Vicious Ornate Pyrium Boots"] = {
76468,
},
["Vicious Ornate Pyrium Shoulders"] = {
76469,
},
["Vicious Ornate Pyrium Legguards"] = {
76470,
},
["Vicious Ornate Pyrium Helm"] = {
76471,
},
["Vicious Ornate Pyrium Breastplate"] = {
76472,
},
["Obsidium Bladespear"] = {
76474,
},
["Create Fang"] = {
76477,
76482,
},
["Red-Hot Poker"] = {
76478,
},
["Gnomecorder"] = {
76479,
80689,
},
["Player See Adarrah's Chest"] = {
76483,
},
["Shackles"] = {
76484,
292910,
294160,
308228,
308229,
316081,
318024,
318192,
330877,
344207,
},
["Wild Beatdown"] = {
76487,
},
["Fake Treasure"] = {
76488,
},
["Incinerator Ambush"] = {
76493,
},
["Summon Raider Kerr"] = {
76496,
},
["Kill Master"] = {
76498,
76499,
},
["See Harrison"] = {
76501,
},
["Heart-seeker Blade"] = {
76502,
},
["Player See Lit Bonfire"] = {
76503,
},
["Throw Keg"] = {
76505,
121966,
121967,
122541,
130269,
329083,
434376,
448442,
1235366,
1235367,
1240344,
1240351,
},
["Claw Puncture"] = {
76507,
},
["Quest Complete Aura"] = {
76513,
},
["Confounding Flames"] = {
76514,
},
["Ping Samir"] = {
76515,
},
["Erupting Fire"] = {
76517,
},
["Cone of Lightning"] = {
76521,
},
["Alpha Strike"] = {
76523,
81212,
148910,
},
["Grievous Whirl"] = {
76524,
126907,
126912,
},
["Gahz'rilla Spike"] = {
76525,
},
["Summon Gahz'rilla Spike Bunny"] = {
76527,
},
["Gahz'rilla Spike Knockback"] = {
76528,
},
["Summon Gahz'rilla Spike Knockback Delayer"] = {
76529,
},
["Gahz'rilla Spike Target Picker"] = {
76530,
},
["Winds of Aviana"] = {
76531,
},
["Icicle Breath"] = {
76533,
},
["Create Enchanted Sea Snack"] = {
76536,
},
["Player See Mack"] = {
76538,
},
["Bomb Chains"] = {
76541,
76542,
76543,
76544,
76545,
},
["Invis Conscious Mack"] = {
76548,
},
["Throw Sea Snack"] = {
76550,
},
["Summon Gahz'rilla Spike Bunny Trigger"] = {
76553,
},
["Place Drake Skull"] = {
76559,
},
["Gravity Strike"] = {
76561,
},
["Windwalk Stalker Transform"] = {
76562,
},
["Summon Azsh'ir Raider"] = {
76563,
},
["Throw Iron Ore"] = {
76565,
76566,
96420,
},
["Gahz'rilla Glacier"] = {
76568,
},
["Summon Naga Reinforcement Ping"] = {
76569,
},
["Summon Naga Reinforcement Aura"] = {
76570,
},
["Short Throw"] = {
76572,
},
["Blood of the Evolved"] = {
76574,
76575,
},
["Clear Summoned Ore"] = {
76576,
},
["Blessing of Azshara"] = {
76580,
},
["Crab Entrails"] = {
76581,
},
["In Da Minez"] = {
76585,
76586,
},
["Summon Ravenous Thresher"] = {
76587,
},
["Shadow Smash"] = {
76590,
158694,
288694,
295214,
295215,
296142,
296155,
310780,
422414,
432675,
432743,
474511,
},
["Ground Pound"] = {
76593,
93767,
93768,
106807,
106808,
140245,
142640,
144776,
166977,
170905,
176615,
177605,
178623,
180461,
180464,
220395,
220396,
244986,
244987,
265966,
270527,
298531,
298534,
314326,
320028,
320408,
320409,
320530,
320531,
320544,
373637,
377583,
377584,
377586,
394777,
425974,
1215102,
1215103,
1234586,
},
["Portal: Hyjal"] = {
76597,
},
["Portal Effect: Hyjal"] = {
76598,
},
["Activate Beacons"] = {
76599,
},
["Disable Beacons"] = {
76600,
246886,
},
["Summon Spinning Trident Bunny"] = {
76602,
},
["Void Rip"] = {
76604,
76609,
199598,
426913,
},
["Bunny Ride Vehicle"] = {
76605,
},
["Disable Beacon Beams L"] = {
76606,
},
["Drums of the Turtle God"] = {
76607,
},
["Disable Beacon Beams R"] = {
76608,
},
["Mastery: Icicles"] = {
76613,
321684,
},
["Heat Exhaustion"] = {
76617,
1281873,
1281874,
},
["Azure Blast"] = {
76620,
403601,
403602,
},
["Summon Unstable Corruption"] = {
76623,
},
["Meatstick Rope Beam"] = {
76624,
},
["Summon Unstable Corruptions"] = {
76625,
},
["Conjure Twisted Visage"] = {
76626,
76673,
},
["Conjure Twisted Visage Trigger Missile"] = {
76627,
},
["Lava Drool"] = {
76628,
},
["Detect: Quest Invis Default"] = {
76629,
},
["Detect: Quest Invis Zone 1"] = {
76630,
80695,
81299,
83232,
89275,
91067,
92285,
},
["Apply Quest Invis Default"] = {
76631,
78285,
},
["Freeze Solid Missile Visual"] = {
76632,
},
["Apply Quest Invis Zone 1"] = {
76633,
78284,
80694,
80698,
83231,
89274,
90826,
92284,
},
["Swell"] = {
76634,
76636,
},
["[PH] Teleport: Hyjal"] = {
76637,
},
["[PH] Teleport: Vashj'ir - Alliance"] = {
76638,
},
["[PH] Teleport: Vashj'ir - Horde"] = {
76639,
},
["[PH] Teleport: Vashj'ir - Alliance Port"] = {
76640,
},
["Player See Facedown Mack"] = {
76641,
},
["Hideous Bite Wound"] = {
76642,
},
["Dismiss Orb of Ascension"] = {
76643,
},
["Create La-La's Medallion"] = {
76644,
},
["Summon Personal Hot Air Balloon"] = {
76645,
78347,
78352,
},
["Ride Hot Air Balloon"] = {
76646,
95187,
95247,
},
["Goblin Balloon Ride"] = {
76647,
},
["Balloon Kill Credit"] = {
76648,
},
["Aronus Custom Ride"] = {
76649,
},
["Doom's Vigil - Update Zone Auras"] = {
76652,
},
["Ping Jarod"] = {
76653,
},
["Summon Jarod Shadowsong"] = {
76654,
},
["Summon Elementalist Ortell"] = {
76655,
},
["Mastery: Master of Beasts"] = {
76657,
},
["Vicious Charge"] = {
76664,
154531,
154532,
154575,
454728,
454730,
454737,
},
["Illustrious Grand Master Blacksmith"] = {
76667,
},
["Mastery: Divine Bulwark"] = {
76671,
317907,
},
["Tobias Jump"] = {
76678,
},
["Disarming Blaze"] = {
76679,
},
["Blazing Heat"] = {
76683,
78136,
99125,
99126,
99128,
99129,
99144,
99145,
100459,
100460,
401862,
402357,
402370,
402499,
402617,
406307,
406728,
407111,
1244188,
1244189,
},
["Chaos Burn"] = {
76684,
77128,
214907,
},
["Empowering Twilight"] = {
76685,
76692,
76693,
},
["Ping Mountain Horses"] = {
76689,
},
["Forcecast Ping Mountain Horses"] = {
76690,
},
["Release Bait"] = {
76694,
},
["Reverse Cast Ride Bait"] = {
76695,
76744,
},
["Bind Sight Bait"] = {
76696,
},
["Gnaws Summon Timer"] = {
76697,
},
["Sitting"] = {
76701,
80612,
89279,
265579,
268930,
268934,
432644,
457550,
457551,
1214251,
1215874,
1286438,
},
["Summon Gnaws"] = {
76707,
},
["Haunted: Summon Spirit of Tony Two-Tusk"] = {
76708,
},
["Ping Gnaws' Bait"] = {
76709,
},
["Chained Mind"] = {
76711,
451761,
},
["Ping Gnaws"] = {
76712,
},
["Ping Gnaws' Bait 01"] = {
76713,
},
["Deceitful Blast"] = {
76715,
},
["Final Volley"] = {
76718,
},
["Waterlogged"] = {
76721,
82762,
171061,
215887,
240455,
283779,
296693,
298107,
299152,
387359,
},
["Offering"] = {
76724,
259140,
259141,
389152,
394242,
1241512,
1241828,
1241829,
},
["Bait Bunny Explosion"] = {
76731,
},
["Chained Sparks"] = {
76732,
},
["Opening Horde Cage"] = {
76734,
},
["Gnaws' Tooth 00"] = {
76736,
},
["Gnaws' Tooth 01"] = {
76738,
},
["Gnaws' Tooth 02"] = {
76739,
},
["Combat Wound Critical"] = {
76740,
},
["Summon Captured Huntress"] = {
76742,
},
["Light of Aviana"] = {
76743,
},
["Observe Gnaws"] = {
76745,
},
["Summon the Dreadshredder"] = {
76746,
},
["Gnaws Kill Credit Teleport See Invis"] = {
76747,
},
["Winged Feet"] = {
76748,
},
["Summon the Steelspark"] = {
76749,
},
["Gnaws' Bloody Mouth"] = {
76750,
},
["With a Little Help...: Rope Ladder A - Cover"] = {
76751,
},
["With a Little Help...: Rope Ladder A"] = {
76752,
},
["Clone Self Aura"] = {
76753,
},
["Script Effect Player Cast Mirror Image"] = {
76754,
79484,
84261,
},
["With a Little Help...: Rope Ladder B - Cover"] = {
76755,
},
["With a Little Help...: Rope Ladder B"] = {
76756,
},
["Haunted: Ribbon of Souls"] = {
76758,
},
["Calling Blaithe"] = {
76759,
},
["See Gnaws' Teeth"] = {
76761,
},
["Opening Huntress Illiona's Cage"] = {
76762,
},
["Flame Conduit"] = {
76766,
76768,
},
["Dreadsaw"] = {
76771,
76772,
},
["Azjentus Ping 000"] = {
76773,
},
["Azjentus BM Say 000"] = {
76774,
},
["Azjentus Ping 000 (Master)"] = {
76775,
},
["Noxious Mire"] = {
76776,
77217,
77218,
},
["Azjentus Ping 001"] = {
76777,
},
["Azjentus Ping 001 (Master)"] = {
76778,
},
["Rock Smash"] = {
76779,
76782,
},
["Channel Chaos Portal"] = {
76784,
},
["Compelling Vision"] = {
76787,
},
["Battlemaiden's Intensity"] = {
76788,
},
["Battlemaiden's Intensity Cover"] = {
76789,
},
["Bubble Shield"] = {
76790,
76793,
84507,
106563,
106720,
128708,
147333,
147340,
147450,
181372,
196031,
200884,
224717,
242533,
275865,
304217,
382125,
456721,
},
["Light of Aviana's Egg"] = {
76791,
},
["Petrified Skin"] = {
76792,
},
["Fastening Chain"] = {
76795,
},
["Compelling Vision Part 02"] = {
76796,
},
["Focused Geyser"] = {
76797,
76798,
},
["Force Player Ride Player-Bait"] = {
76799,
},
["Ride Player-Bait"] = {
76800,
},
["Call Twilight Drake"] = {
76802,
},
["Mastery: Potent Assassin"] = {
76803,
319473,
},
["Mastery: Main Gauche"] = {
76806,
},
["Mastery: Executioner"] = {
76808,
},
["Grub Guts"] = {
76814,
},
["Twilight Breath"] = {
76817,
78143,
82876,
86819,
90083,
92627,
93544,
104230,
104373,
104374,
104375,
104376,
105858,
110212,
275995,
295681,
296480,
296481,
302363,
307020,
307297,
316588,
1237905,
},
["Force Player Summon Gnaws II"] = {
76818,
},
["Summon Gnaws II"] = {
76819,
},
["Carcass Collection: Wildlife Loot Sparkles"] = {
76821,
},
["Fire Enchant"] = {
76822,
},
["Ice Enchant"] = {
76823,
},
["Ambushed by Thisalee"] = {
76835,
},
["Ping Player-Bait"] = {
76839,
},
["Ping Gnaws II"] = {
76840,
},
["Gnaws Chomp Periodic"] = {
76842,
},
["Gnaws Chomp"] = {
76844,
},
["Magnetic Pull Stun"] = {
76848,
},
["Spark Effect"] = {
76850,
},
["Steelspark"] = {
76851,
76852,
},
["Ride Bait Bunny"] = {
76853,
},
["Force Player Ride Gnaws II"] = {
76854,
},
["Mastery: Unshackled Fury"] = {
76856,
},
["Mastery: Critical Block"] = {
76857,
},
["Fire Harpoon Gun"] = {
76859,
},
["Magnetic Toss"] = {
76860,
76872,
78181,
156464,
156465,
156466,
},
["Weaken Flesh"] = {
76861,
},
["Thisalee Transform Aura"] = {
76863,
},
["Summon Harpoon Aura Bunny"] = {
76864,
},
["Seed of Chaos"] = {
76865,
76870,
76874,
76888,
},
["Harpoon Aura Bunny Periodic"] = {
76866,
},
["Harpoon Aura"] = {
76867,
},
["Holding Hostage"] = {
76868,
239225,
},
["Soul Stick"] = {
76873,
},
["Shadow Dancing Channel"] = {
76877,
},
["Gnaws Chomp Warmup Timer"] = {
76878,
},
["Harpoon to Gnaws"] = {
76882,
},
["Invis Passenger"] = {
76884,
},
["The Mad Magus: Fireball - Cosmetic"] = {
76885,
},
["The Mad Magus: Frostbolt - Cosmetic"] = {
76886,
},
["Freezing Beam"] = {
76889,
77055,
78178,
78179,
},
["Serpentine Lunge"] = {
76892,
},
["Collosal Crash"] = {
76895,
},
["Bloodstone Teleport"] = {
76896,
76897,
78923,
78924,
95274,
},
["Force Backhand"] = {
76898,
},
["Threatening Strike"] = {
76901,
144527,
},
["Anti-Magic Prison"] = {
76903,
},
["Gnaws II Eject - Clear Auras"] = {
76911,
},
["Summon Mr. P"] = {
76919,
},
["Summon Alice"] = {
76920,
},
["Dissolve Ore"] = {
76958,
},
["Wild Tornado"] = {
76963,
76992,
76993,
},
["Call Big Papa"] = {
76966,
},
["Control Big Papa"] = {
76967,
},
["Scavenger Gears"] = {
76973,
},
["Cosmetic - Water Steam Impact"] = {
76974,
},
["The Mad Magus: \"Plucky\" Johnson's Transform"] = {
76988,
},
["Bloody Explosion (HUGE)"] = {
76989,
},
["The Mad Magus: On Soul Stick"] = {
76990,
},
["Spear Bunny Transform"] = {
76991,
},
["Death Cue"] = {
76994,
},
["Sonic Tear Periodic"] = {
76995,
},
["Gnaws Cancel Periodic"] = {
76996,
},
["Despawn Alice"] = {
76997,
},
["Force Death Cue"] = {
76998,
},
["Sonic Tear"] = {
76999,
77850,
},
["Gnaws Wrap-Up Aura"] = {
77000,
},
["Soul Devour"] = {
77001,
78312,
},
["Release Cue"] = {
77002,
},
["Force Release Cue"] = {
77003,
},
["Gnaws II Kill Credit"] = {
77004,
},
["Gnaws Corpse See Invis"] = {
77005,
},
["Whisper to Big Papa"] = {
77006,
77008,
},
["Elven Device Activation Ping"] = {
77007,
},
["Battlemaiden Controller Bunny Ping"] = {
77009,
},
["Visions of the Naz'jar Battlemaiden"] = {
77010,
},
["The Mad Magus: Resurrection"] = {
77011,
},
["Elemental Sprite Aura, Fire"] = {
77012,
},
["See Quest Invis 6, Magic"] = {
77013,
},
["Mad Magus Tirth's Soul"] = {
77014,
96000,
},
["Incendicite Scraper"] = {
77020,
},
["Reign of Chaos"] = {
77023,
77024,
77026,
77030,
77053,
77059,
77060,
77061,
77213,
1237721,
1240126,
},
["Battlemaiden Ability Set 1"] = {
77035,
},
["Battlemaiden Ability Set 2"] = {
77036,
},
["Battlemaiden Ability Set 3"] = {
77037,
},
["Battlemaiden Ability Set 1.5"] = {
77038,
78099,
},
["Battlemaiden Ability Set Master"] = {
77039,
},
["See Harrison Skeleton"] = {
77040,
},
["Summon Marion Wormwing"] = {
77041,
},
["Storm Crow Form"] = {
77042,
},
["Force Summon Marion"] = {
77043,
},
["Box Vehicle Trigger Aura"] = {
77044,
},
["Box Vehicle Trigger Spell"] = {
77049,
},
["Despawn Passengers"] = {
77050,
143553,
211704,
},
["Summon Box"] = {
77052,
},
["See Thisalee in Shrine"] = {
77063,
},
["Tower Beam"] = {
77064,
},
["Underwater Doorway"] = {
77070,
},
["Thal'darah Grove Phase Shift"] = {
77078,
},
["Call Blue Steel"] = {
77079,
77301,
},
["Crack the Whip!"] = {
77080,
},
["Underwater Doorway (Small)"] = {
77081,
},
["Painful Stasis"] = {
77085,
},
["Mortar Fire"] = {
77091,
},
["Summon Shadowsworn Obstructor N"] = {
77092,
},
["Mortar Fire 2"] = {
77101,
},
["Summon Shadowsworn Obstructor NW"] = {
77115,
},
["Summon Shadowsworn Obstructor SW"] = {
77116,
},
["Omega Stance Grow Stacker"] = {
77117,
},
["Summon Shadowsworn Obstructor SE"] = {
77118,
},
["Omega Stance Grow Effect"] = {
77119,
},
["Summon Shadowsworn Obstructor NE"] = {
77120,
},
["Omega Stance Spider Trigger"] = {
77121,
},
["Omega Stance Spider Area Visual"] = {
77126,
},
["Omega Stance Spider Effect"] = {
77127,
},
["Disrupt Ritual"] = {
77129,
87026,
87142,
181690,
},
["Purify Spirit"] = {
77130,
173153,
210263,
210266,
254420,
262350,
267598,
},
["See Porcelain Prophet"] = {
77132,
},
["Omega Stance Stalker Visual"] = {
77137,
},
["Summon Loramus' Body"] = {
77159,
},
["Nimbus Bolt"] = {
77160,
292643,
295811,
},
["Undying Pirate Transform Aura"] = {
77192,
},
["Undead Officer Transform Aura"] = {
77193,
},
["Harrison Transform Aura"] = {
77195,
},
["See Pewter Prophet"] = {
77207,
},
["Loramus Ritual Aura"] = {
77211,
},
["Loramus Ritual Eye Beam"] = {
77214,
},
["Mastery: Potent Afflictions"] = {
77215,
},
["Mastery: Master Demonologist"] = {
77219,
},
["Mastery: Chaotic Energies"] = {
77220,
},
["Mastery: Enhanced Elements"] = {
77223,
},
["Armor Plating"] = {
77224,
154907,
297166,
342849,
},
["Mastery: Deep Healing"] = {
77226,
},
["Cosmetic - Lightning Storm Cloud 2"] = {
77227,
},
["Camera"] = {
77229,
},
["Pry Armor"] = {
77231,
},
["Rockwave"] = {
77234,
167054,
},
["Galak Stormer: Lightning Channeling & Lightning Storm Cloud 2"] = {
77236,
},
["Flying Armor"] = {
77237,
},
["Charged Fists"] = {
77238,
156759,
156764,
326562,
338638,
338966,
454191,
},
["Raging Inferno"] = {
77241,
77262,
391479,
391520,
391544,
391550,
391551,
391552,
391555,
392119,
394415,
394416,
397713,
397718,
405659,
417634,
419330,
419343,
419352,
420866,
420867,
422548,
426994,
426995,
426996,
429557,
429560,
429568,
},
["Quest Complete - The Altar of Storms"] = {
77250,
},
["Lava Eruption"] = {
77273,
97317,
396178,
396179,
396180,
406581,
},
["Pound Pewter"] = {
77275,
},
["Hot Feet"] = {
77276,
77277,
393004,
},
["Hot Spot"] = {
77278,
77279,
77280,
},
["Pewter Pounder Quest Completion"] = {
77281,
},
["See Harrison Final"] = {
77282,
},
["Battlemaiden Vision 1 Kill Credit"] = {
77283,
},
["Battlemaiden Vision 2 Kill Credit"] = {
77284,
},
["Battlemaiden Vision 3 Kill Credit"] = {
77285,
},
["Shadow Cloak Field Aura"] = {
77286,
},
["Return Player to First Vision Point"] = {
77287,
},
["Shadow Cloak Deactivated"] = {
77288,
},
["Transform Bunny Ping - On First Vision"] = {
77289,
},
["Transform Bunny Ping - On Second Vision"] = {
77290,
},
["Transform Bunny Ping - On Third Vision"] = {
77291,
},
["Blade of the Naz'jar Battlemaiden"] = {
77292,
},
["Forcecast Summon Battlemaiden, Vision 1"] = {
77293,
},
["Summon Sethria's Hatchling"] = {
77294,
},
["Crude Rubbing Kit"] = {
77295,
},
["Create Messy Rubbing"] = {
77296,
},
["Create Torn Rubbing"] = {
77297,
},
["Create Smeared Rubbing"] = {
77298,
},
["Create Smudged Rubbing"] = {
77299,
},
["Rifleman Shoot Me"] = {
77300,
},
["Highborne Prison"] = {
77303,
77304,
77305,
77306,
77307,
},
["Summon Aviana's Egg"] = {
77308,
},
["Summon Thisalee to Egg"] = {
77309,
},
["Turtle Parts 00"] = {
77310,
},
["Constriction Totem Aura"] = {
77311,
},
["Summon Dragonkin"] = {
77312,
},
["Restock Ammo"] = {
77313,
},
["Burn Constriction Totem"] = {
77314,
},
["Summon Druids to Rescue Egg"] = {
77319,
},
["Summon Tamed Bombing Ray Alliance"] = {
77322,
},
["Summon Thunk Rescue"] = {
77324,
},
["Forcecast Ruins Assault Alliance"] = {
77325,
},
["Summon Rendel Rescue"] = {
77326,
},
["Splithoof Brand"] = {
77327,
},
["Abandon Box"] = {
77329,
},
["Improvised Explosives"] = {
77330,
},
["Hexascrub's Shock-O-Matic"] = {
77332,
},
["Bubble Bound"] = {
77335,
77336,
77339,
},
["Bubble Bound Summon Effect"] = {
77337,
},
["Bubble Bound Summon Trigger"] = {
77338,
},
["Bombing Run Finished, Near Side"] = {
77340,
},
["Bubble Bound Instakill"] = {
77341,
},
["Bombing Run Finished, Far Side"] = {
77342,
},
["Forcecast Bombing Run Complete, Near Side"] = {
77343,
},
["Forcecast Bombing Run Complete, Far Side"] = {
77344,
},
["Stormcall"] = {
77345,
193755,
208621,
393079,
393083,
393087,
471706,
},
["Signal Rocket"] = {
77346,
},
["Aqua Bomb"] = {
77347,
77349,
77350,
77351,
145206,
145208,
},
["Darkness State"] = {
77348,
77458,
},
["Summon Brisket"] = {
77352,
},
["Dragon Transformation"] = {
77355,
77358,
109232,
},
["Phase Shift 4: Ruins of Vashj'ir"] = {
77359,
},
["Caught in the Act!"] = {
77360,
},
["Portal-Sentry Trigger Aura"] = {
77361,
},
["Air Supply"] = {
77362,
},
["Portal-Sentry Validation Aura"] = {
77363,
},
["Examining"] = {
77364,
187307,
188183,
203396,
210122,
211629,
214263,
215521,
215523,
215525,
215527,
215528,
220937,
228020,
228933,
228936,
250855,
250856,
250857,
301196,
310825,
315877,
318049,
326164,
331103,
350708,
350710,
350711,
357027,
359092,
359453,
359463,
359623,
360397,
360398,
360399,
360400,
362434,
363545,
366136,
368022,
372812,
381332,
386796,
408850,
1229750,
1229753,
1233145,
1233358,
1233359,
1233486,
1233864,
1235083,
1235089,
1235092,
1235094,
1276908,
1276931,
1285657,
1287656,
1287765,
1287863,
1288527,
1289381,
1309816,
1309849,
},
["Gimme Shelter! Kill Credit"] = {
77365,
},
["Wavespeaker's Blessing"] = {
77367,
77368,
381946,
},
["Battok Transform"] = {
77369,
},
["Demon Hunter's Resolve"] = {
77371,
},
["Loramus Demon Grip"] = {
77372,
},
["Clobber"] = {
77373,
181394,
185409,
270022,
271371,
271484,
275366,
275654,
276164,
347210,
392698,
445706,
445741,
455022,
471760,
1321348,
1321350,
},
["Scrying"] = {
77375,
86382,
292080,
292081,
292082,
300172,
300335,
1223482,
1248122,
},
["Erunak Vision Teleport"] = {
77376,
},
["Erunak Vision Teleport Return"] = {
77377,
},
["Erunak Vision Aura 01"] = {
77378,
},
["Stone Knife"] = {
77380,
},
["Transfer Soul"] = {
77382,
},
["Defend the Drill: Oil Drilling Rig Visual/Sound Aura Master"] = {
77383,
},
["Oil Drilling Rig Nearby"] = {
77384,
},
["Defend the Drill: Summon Galak Mauler"] = {
77385,
},
["Defend the Drill: Summon Galak Stormer"] = {
77386,
},
["Defend the Drill: Summon Galak Wrangler"] = {
77387,
},
["Demon Loramus Stun"] = {
77388,
},
["Stone Throw"] = {
77389,
163085,
185980,
},
["Setup an Oil Drilling Rig"] = {
77390,
},
["Time Left to Pump"] = {
77391,
},
["Glowing Egg"] = {
77392,
},
["Ultrasafe Personnel Launcher"] = {
77393,
},
["A Prayer for Aviana"] = {
77394,
},
["Heat Signature"] = {
77395,
},
["Rescue Injured Soldier Credit"] = {
77398,
},
["Defend the Drill: Big Gusher"] = {
77401,
},
["See Aviana's Egg in Shrine"] = {
77402,
},
["See Aviana In Shrine"] = {
77403,
},
["Gnomish VLD Parachute"] = {
77404,
77436,
},
["Loramus' Demise"] = {
77406,
},
["Quest Credit: Leave No Man Behind"] = {
77408,
},
["Leave No Man Behind"] = {
77412,
199037,
199038,
},
["Scoop Sand"] = {
77414,
},
["Toss Dirt"] = {
77415,
},
["Planting Dynamite Bundle"] = {
77416,
},
["Collecting Charred Granite"] = {
77420,
},
["See Pollard P2"] = {
77421,
},
["See Pollard Q2"] = {
77423,
},
["Prepare for Launch!"] = {
77424,
},
["Summon Burning Minion"] = {
77426,
},
["Summon Erunak at Deepmist"] = {
77429,
},
["Summon Moanah at Deepmist"] = {
77430,
},
["Force Cast Deploy-a-tron"] = {
77431,
},
["Summon Rendel at Deepmist"] = {
77432,
},
["Spelunking Completion"] = {
77433,
},
["Go Blow that Horn: Whrrrl's Lightning"] = {
77435,
},
["Destruction Protocol"] = {
77437,
},
["Rendel Force Player Summon Totem"] = {
77439,
},
["Summon Totem"] = {
77440,
118293,
118294,
118295,
118296,
374057,
375065,
},
["Strip See Invis"] = {
77444,
103108,
129615,
147215,
},
["See Deepmist Grotto Q3"] = {
77445,
},
["Player Cast See Invis Q3 - ALLIANCE"] = {
77446,
},
["Summon Pollard at Deepmist"] = {
77447,
},
["Player Cast Pollard Summon"] = {
77448,
},
["Lava Burst Overload"] = {
77451,
285466,
290424,
290427,
},
["Taint of Sargeras"] = {
77452,
77469,
},
["Summon Illusionary Trickster"] = {
77453,
},
["Rockpool Rope Beam Tigger"] = {
77454,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Rockpool Ropes"] = {
77456,
},
["Dazzling Lights"] = {
77457,
196810,
},
["Missile State"] = {
77463,
},
["Tainted"] = {
77468,
201988,
267944,
274148,
291579,
296544,
311260,
312497,
312499,
312500,
440404,
440405,
},
["Void Burst"] = {
77475,
153320,
170111,
186128,
186129,
186130,
280056,
294638,
294639,
294640,
315919,
317695,
318525,
318532,
1227052,
1233814,
1239828,
1239829,
1245798,
1252952,
1252953,
1269172,
1269173,
1269183,
1270066,
},
["Summon Bloodwash Crate"] = {
77476,
},
["Summon Rockpool Tadpole"] = {
77480,
},
["Summon Rockpool Murloc"] = {
77481,
},
["Mastery: Echo of Light"] = {
77485,
},
["Mastery: Madness"] = {
77486,
},
["Echo of Light"] = {
77489,
1252844,
1252850,
1252851,
1252854,
1252855,
1252899,
1252907,
1256319,
1256320,
},
["Nordu Burning Aura"] = {
77490,
},
["Mastery: Razor Claws"] = {
77493,
},
["Mastery: Harmony"] = {
77495,
},
["Breath of Al'Akir"] = {
77496,
77497,
77498,
},
["Gnaws Death Anim Aura"] = {
77499,
},
["Petrified"] = {
77502,
93560,
118562,
155506,
164955,
170141,
170164,
176475,
177061,
177481,
181106,
182832,
186616,
192322,
195597,
203774,
204738,
204844,
204848,
204849,
210338,
216101,
220234,
223996,
224028,
245139,
247699,
247819,
257627,
258452,
304886,
309709,
325032,
334616,
401490,
452913,
1231872,
1288891,
},
["Petrifying Stare"] = {
77503,
},
["Grundig Threat Aura"] = {
77506,
77507,
},
["Add Eggs"] = {
77509,
},
["Add Ram Haunch"] = {
77510,
},
["Add Cheese"] = {
77511,
},
["The SIZZLE"] = {
77512,
},
["Mastery: Blood Shield"] = {
77513,
},
["Mastery: Frozen Heart"] = {
77514,
},
["Mastery: Dreadblade"] = {
77515,
1250728,
},
["Reckless Toxin"] = {
77517,
},
["See Hamuul at Shrine of Malorne"] = {
77519,
},
["See Hamuul at Grove of Aessina"] = {
77520,
},
["Force Reaction: Grimtotem Friendly"] = {
77521,
},
["Bloodwash Crate Visual"] = {
77523,
},
["Transform: Lion (Warrior)"] = {
77524,
},
["Transform: Master"] = {
77525,
},
["Throw Alliance Weapon Crate"] = {
77526,
},
["Renewed Fervor!"] = {
77527,
77528,
},
["Burning Grimtotem"] = {
77529,
},
["Drop Horde General's Chest"] = {
77530,
},
["Camp Aparaje Skybox"] = {
77532,
},
["Blood Shield"] = {
77535,
179364,
259620,
262190,
262211,
263217,
265139,
266230,
276540,
277999,
292345,
},
["False Idols: Idol to Bunny"] = {
77542,
},
["The Future of the Rockpool: Quest Launch"] = {
77549,
},
["Forbidding Sea Aura"] = {
77551,
},
["Summon Chained Thunder"] = {
77553,
},
["Nespirah Channel Beam"] = {
77554,
},
["Bound"] = {
77555,
151820,
162671,
193585,
274603,
285689,
288790,
312113,
317763,
327797,
469263,
1226440,
1231169,
1248669,
1251028,
},
["Bloody Strike"] = {
77558,
87359,
186729,
262750,
},
["Flaming"] = {
77559,
},
["Abandoned Bloodwash Crate Kill Credit"] = {
77563,
},
["Forcecast Summon Battlemaiden, Vision 2"] = {
77566,
},
["Mark of the Magram"] = {
77567,
},
["Release Aberrations"] = {
77569,
92703,
92704,
},
["Blood Ritual"] = {
77573,
80761,
136374,
136376,
158078,
158079,
159722,
159724,
165663,
180486,
187299,
187395,
187410,
202013,
215070,
215073,
215075,
215079,
215083,
215119,
248300,
253221,
254014,
254956,
261922,
265031,
268264,
268265,
274466,
277813,
277814,
279011,
279012,
279886,
},
["Summon Float Vehicle"] = {
77574,
},
["Stone Breath"] = {
77576,
93559,
96127,
96134,
156844,
156845,
156852,
163816,
173180,
173181,
174615,
174617,
254843,
270408,
330453,
346866,
374192,
},
["Summon Aessina"] = {
77577,
},
["Save the Sentinel: Captured Feralas Sentinel's Anim & Invis"] = {
77578,
},
["The Brave and the Bold: Captured Freewind Brave's Anim & Invis"] = {
77579,
},
["Amulet Ritual"] = {
77581,
},
["Save the Sentinel: Captured Feralas Sentinel On Interact"] = {
77583,
},
["The Brave and the Bold: Captured Freewind Brave On Interact"] = {
77584,
},
["Pump Overload"] = {
77585,
},
["Oil Explosion"] = {
77586,
77587,
77588,
},
["Return Player to Second Vision Point"] = {
77590,
},
["Void Infusion Visual"] = {
77591,
77592,
},
["Revitalized!"] = {
77593,
},
["Force Player to Summon Aessina"] = {
77594,
},
["Force Player to Summon Float Bunny"] = {
77595,
},
["Tears of Cenarius"] = {
77597,
},
["Remove Hyjal Burning Phase"] = {
77598,
},
["Taxi to Thal'darah Overlook Validate"] = {
77599,
},
["Taxi to Thal'darah Overlook"] = {
77600,
},
["Debilitating Slime"] = {
77602,
77615,
77948,
92910,
},
["Uproot Lashlings"] = {
77603,
77604,
},
["Dark Simulacrum"] = {
77606,
77608,
77616,
94984,
},
["Chaos Portal"] = {
77607,
},
["Resonating Clash"] = {
77611,
77709,
78168,
},
["Modulation"] = {
77612,
},
["Burning Desire"] = {
77617,
77625,
},
["Summon Deepseeker Crab"] = {
77621,
},
["Suppression Bolt"] = {
77626,
},
["Summon Fiery Minion"] = {
77627,
},
["Rescue Young Druid"] = {
77628,
},
["Drop Off Young Druid"] = {
77629,
},
["Thal'darah Hippogryph Commander"] = {
77630,
},
["Thal'darah's Hippogryph Whistle"] = {
77631,
},
["Summon Duarn"] = {
77632,
},
["Fathom-Lord Zin'jatar Credit"] = {
77633,
},
["Overseer Idra'kess Credit"] = {
77634,
},
["Lady Sira'kess Credit"] = {
77635,
},
["Nuke"] = {
77636,
78187,
84321,
103119,
133259,
325468,
},
["Nuclear Smoke"] = {
77637,
},
["Summon Thal'darah's Hippogryph"] = {
77638,
},
["Kvaldir Exectuion Ping"] = {
77641,
},
["Twilight's Hammer Banner"] = {
77642,
},
["Twilight Fire"] = {
77643,
},
["Ping Bunny"] = {
77644,
122816,
407668,
429526,
},
["Felblood"] = {
77645,
80174,
431146,
},
["Fel-Infused"] = {
77647,
84325,
206980,
217905,
217908,
217912,
},
["Riding Thal'darah's Hippogryph"] = {
77648,
},
["Green Braid Channel (Duarn)"] = {
77651,
},
["Execution"] = {
77654,
83519,
85584,
85685,
85944,
98594,
98959,
98960,
150826,
150833,
150834,
202361,
202364,
205233,
371072,
1283606,
},
["Eject Bomb"] = {
77660,
},
["Third Flamegate Entry"] = {
77662,
},
["Throw Rope"] = {
77664,
398591,
},
["Phase Shift 5: Ruins of Vashj'ir"] = {
77665,
},
["Fire Whirl"] = {
77666,
77670,
361451,
362178,
397207,
397208,
397714,
397715,
397716,
397717,
421469,
421470,
427343,
427344,
427348,
428999,
431777,
432746,
432748,
432750,
443931,
443935,
443936,
443937,
},
["Breathstone"] = {
77671,
},
["Sonar Pulse"] = {
77672,
77675,
92526,
92530,
147976,
147979,
},
["Sonar Pulse Summon"] = {
77673,
},
["Sonar Pulse Periodic Trigger"] = {
77674,
},
["Ready Thrown w/ Javelin"] = {
77677,
},
["Imprison Self"] = {
77678,
},
["Scorching Blast"] = {
77679,
294292,
294548,
294550,
355736,
355737,
355738,
371786,
381292,
383347,
388371,
412560,
419248,
},
["Summon Imprisoned Soldier 000"] = {
77680,
},
["Force Player Summon Imprisoned Soldier 000"] = {
77681,
},
["Hurl Net"] = {
77682,
138436,
},
["Loot Deepseeker Crab"] = {
77684,
},
["Force Player Summon Imprisoned Soldier 001"] = {
77685,
},
["Summon Imprisoned Soldier 001"] = {
77686,
},
["Force Player Summon Imprisoned Soldier 002"] = {
77687,
},
["Summon Imprisoned Soldier 002"] = {
77688,
},
["Lava Spew"] = {
77689,
77690,
77839,
99335,
99336,
99868,
153494,
153498,
153513,
175259,
213778,
},
["Dummy Spacer Aura - 0.5 Second"] = {
77691,
},
["Force Player Summon Imprisoned Soldier 003"] = {
77696,
},
["Summon Imprisoned Soldier 003"] = {
77697,
},
["Magma Burst"] = {
77703,
152598,
382563,
382564,
390974,
392125,
392126,
403578,
403579,
403583,
1228152,
1254719,
},
["Summon Imprisoned Soldier 004"] = {
77704,
},
["Force Player Summon Imprisoned Soldier 004"] = {
77705,
},
["Rescue Balloon Aura"] = {
77706,
},
["Red Bloody Aura"] = {
77707,
},
["Force Player Summon Imprisoned Soldier 005"] = {
77708,
},
["Summon Imprisoned Soldier 005"] = {
77710,
},
["Summon Imprisoned Soldier 006"] = {
77713,
},
["Force Player Summon Imprisoned Soldier 006"] = {
77714,
},
["Vertigo"] = {
77717,
173586,
},
["Summon Idra'kess Ambusher"] = {
77719,
},
["Shadow Weave"] = {
77721,
90673,
90674,
90678,
186686,
},
["Void Whip"] = {
77722,
},
["Summon Imprisoned Soldier 007"] = {
77723,
},
["Force Player Summon Imprisoned Soldier 007"] = {
77724,
},
["Summon Child of Tortolla"] = {
77725,
},
["Summon Imprisoned Soldier 008"] = {
77726,
},
["Force Player Summon Imprisoned Soldier 008"] = {
77727,
},
["Summon Imprisoned Soldier 009"] = {
77728,
},
["Force Player to Summon Child of Tortolla"] = {
77729,
},
["Force Player Summon Imprisoned Soldier 009"] = {
77730,
},
["Water Gout"] = {
77731,
},
["Summon Imprisoned Soldier 010"] = {
77732,
},
["Force Player Summon Imprisoned Soldier 010"] = {
77733,
},
["Summon Imprisoned Soldier 011"] = {
77734,
},
["Force Player Summon Imprisoned Soldier 011"] = {
77735,
},
["Turtle-Power!"] = {
77736,
},
["Summon Imprisoned Soldier 012"] = {
77737,
},
["Force Player Summon Imprisoned Soldier 012"] = {
77738,
},
["Summon Imprisoned Soldier 013"] = {
77739,
},
["Force Player Summon Imprisoned Soldier 013"] = {
77740,
},
["Rescue Flare"] = {
77741,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Summon Idra'kess Ambusher - 50% Hit"] = {
77750,
},
["Nemesis Crystal Examination"] = {
77753,
},
["Force Player to Examine Nemesis Crystal"] = {
77754,
},
["Lava Surge"] = {
77756,
77762,
100549,
148204,
174928,
449556,
},
["Silversand Burrow"] = {
77759,
},
["Biting Chill"] = {
77760,
77763,
207072,
373678,
373679,
373681,
},
["Stampeding Roar"] = {
77761,
77764,
106898,
259168,
441493,
441497,
441498,
},
["Tortolla's Shell"] = {
77770,
77775,
},
["Summon Darnassian Glaive Thrower"] = {
77771,
77772,
},
["Frostmane Raider Stealth"] = {
77780,
},
["Sonic Flames"] = {
77782,
78864,
78945,
},
["Almost Ferocious"] = {
77783,
},
["Immortal Coil Quest Invisibility Detection 1"] = {
77784,
},
["Remove Turtle Aura"] = {
77785,
},
["Consuming Flames"] = {
77786,
100505,
100506,
126033,
134394,
134395,
134396,
134981,
134982,
358013,
358017,
358018,
358042,
358070,
},
["Scouring Breath"] = {
77788,
77791,
346612,
},
["Marsh Fire"] = {
77789,
},
["Immmortal Coil See Invisibility Erunak"] = {
77790,
},
["Amberstill Defense Credit"] = {
77792,
},
["Third Flamegate Exit"] = {
77802,
},
["Forcecast: Summon Deepseeker Crab"] = {
77804,
},
["Mastiff Collar"] = {
77807,
},
["Mastiff Chains"] = {
77809,
},
["Egg Kersplat"] = {
77810,
},
["Second Flamegate Exit"] = {
77815,
},
["Give Rune of Return"] = {
77819,
},
["Rune of Return"] = {
77820,
},
["Dig for Artifacts"] = {
77821,
},
["See Drowning Warriors"] = {
77822,
},
["See Drowning Soldiers"] = {
77823,
},
["Generic Quest Invisibility D 2.0"] = {
77824,
},
["Shadowflame Breath"] = {
77826,
213607,
213608,
216006,
405829,
405830,
406368,
406369,
410223,
410225,
418468,
418469,
420994,
421925,
448564,
448566,
449443,
449494,
1291519,
},
["Cue Fandral to Despawn"] = {
77828,
},
["Trogg Sleep"] = {
77831,
253518,
},
["Forcecast Summon Idra'kess Ambusher - Master"] = {
77834,
},
["Horde Pay It Forward See Inv"] = {
77835,
},
["Horde Quest Invisibility Detection 2"] = {
77837,
},
["Impenetrable Sphere"] = {
77841,
},
["Broken Resolve"] = {
77843,
},
["Summon Krom'gar Wagon"] = {
77847,
},
["Aboard the Krom'gar Wagon"] = {
77848,
},
["General Trigger 1 to Vehicle"] = {
77849,
128871,
},
["Krom'gar Grunt"] = {
77851,
},
["See Quest Invis 4, Quest"] = {
77852,
77860,
},
["Quest Complete: 25945"] = {
77853,
},
["Cosmetic - Dark Channeling (State Effect, Non-Channeled)"] = {
77854,
},
["Cosmetic - Arcane Channeling (State Effect, Non-Channeled)"] = {
77855,
},
["Those Aren't Masks: Create Merciless Head"] = {
77856,
},
["Nazgrim Transform"] = {
77857,
},
["Immortal Coil Invis Swap 2-3"] = {
77858,
},
["Immortal Coil Quest Invisibility Detection 3"] = {
77859,
},
["See Quest Invis 5"] = {
77861,
85339,
88234,
90342,
90528,
90747,
91952,
92358,
92550,
94445,
95477,
97745,
98540,
102393,
102873,
104083,
104567,
106196,
108914,
109303,
110477,
114897,
127435,
332512,
},
["Cancel See Invis Jorlan"] = {
77862,
},
["Generic Quest Invisibility \"5,\" Dungeon Set 2.0"] = {
77863,
},
["Enter Fight Phase Aura HORDE"] = {
77864,
},
["Summon Nazgrim [P-7]"] = {
77865,
},
["Summon Erunak [P-7]"] = {
77866,
},
["Summon Warrior1 [P-7]"] = {
77867,
},
["Summon Warrior 2 [P-7]"] = {
77868,
},
["Summon Warrior 3 [P-7]"] = {
77869,
},
["Summon Warrior 4 [P-7]"] = {
77870,
},
["Summon Warrior 5 [P-7]"] = {
77871,
},
["Phase 8 Aura - Immortal Coil and Legion's Fate"] = {
77872,
},
["Phase 7 Aura - Immortal Coil and Legion's Fate"] = {
77873,
},
["Immortal Coil Invis Self"] = {
77874,
},
["Nazgrim Ping Companions"] = {
77875,
},
["Nazgrim Tag Naga"] = {
77877,
},
["Summon Naga 01"] = {
77879,
},
["Summon Nespirah Abscess (East)"] = {
77880,
},
["Summon Azsh'ir Scout"] = {
77882,
},
["Nazgrim Ping Companions 01"] = {
77883,
},
["Water Stream"] = {
77885,
131948,
131950,
},
["Summon Nespirah Abscess (North)"] = {
77886,
},
["Summon Nespirah Abscess (Northeast)"] = {
77887,
},
["Summon Nespirah Abscess (Northwest)"] = {
77888,
},
["Summon Nespirah Abscess (South)"] = {
77890,
},
["Summon Nespirah Abscess (Southeast)"] = {
77891,
},
["Summon Nespirah Abscess (Southwest)"] = {
77892,
},
["Summon Nespirah Abscess (West)"] = {
77893,
},
["Breath of Azshara"] = {
77894,
},
["Bubble and Abscess Summon - Master"] = {
77895,
},
["Remove Impenetrable Sphere Stack"] = {
77897,
},
["Remove Impenetrable Sphere Stack - Forcecast"] = {
77899,
},
["Transfer Phase 7-8"] = {
77903,
},
["Spike Visual"] = {
77904,
83480,
},
["Summon Frozen Tomb"] = {
77906,
},
["Impale Self"] = {
77907,
},
["Freeze Anim (Ready 1H)"] = {
77910,
},
["Red Radiation (Small)"] = {
77911,
},
["Remedy"] = {
77912,
},
["Swing Hook"] = {
77913,
},
["See Quest Invis 6"] = {
77914,
85817,
90436,
90726,
92275,
94703,
97746,
98541,
102395,
102874,
104134,
105005,
114455,
127436,
132667,
},
["Summon Escape Seahorse (Horde)"] = {
77915,
},
["Cauldron Selector"] = {
77916,
},
["Launch Hook"] = {
77917,
77941,
},
["Lightning Storm"] = {
77918,
79047,
81562,
105465,
105467,
118003,
118004,
118005,
118007,
118008,
118040,
118053,
118054,
118055,
118064,
118077,
120562,
136192,
137260,
137261,
137283,
137313,
137966,
138187,
138234,
138299,
139982,
140549,
140551,
140553,
140554,
140555,
140560,
140774,
140775,
140808,
140811,
140819,
163724,
205467,
205475,
205476,
205520,
213079,
213087,
213088,
213093,
238620,
240171,
240173,
240176,
245137,
276258,
276260,
276262,
302722,
302733,
302734,
302736,
307308,
307311,
308176,
372136,
372138,
372144,
376182,
377760,
377762,
382173,
382174,
392486,
392488,
392572,
396986,
404707,
404708,
404709,
404710,
404712,
404715,
447926,
447927,
447929,
447930,
1296942,
},
["Summon Escape Seahorse (Alliance)"] = {
77920,
},
["Slitherstrike"] = {
77921,
},
["See Quest Invis 5, D Set 2.0"] = {
77923,
78042,
},
["Throw Red Bottle"] = {
77925,
77928,
},
["Summon Escape Seahorse (Master)"] = {
77927,
},
["Chain Visual"] = {
77929,
77940,
79025,
79026,
79573,
85851,
178080,
},
["Phase Shift 6: Ruins of Vashj'ir"] = {
77930,
},
["Phase Shift 7: Ruins of Vashj'ir"] = {
77931,
},
["Throw Blue Bottle"] = {
77932,
77934,
},
["Alliance Standard"] = {
77935,
},
["Summon Erunak (Nespirah)"] = {
77936,
},
["Throw Green Bottle"] = {
77937,
77938,
},
["Forcecast Summon Erunak (Nespirah)"] = {
77945,
},
["Generic Quest Invisibility \"6,\" Shaman Spirit"] = {
77947,
},
["Horde Standard"] = {
77951,
},
["Forcecast Summon Duarn/Erunak"] = {
77958,
},
["Summon Deepseeker Crab II"] = {
77959,
},
["Blubberbite"] = {
77962,
},
["Searing Flame Missile Effect"] = {
77967,
},
["Lava Parasite"] = {
77969,
78019,
78020,
78936,
},
["Arming Land Mine"] = {
77976,
},
["\"Elf Killer\""] = {
77979,
},
["Temporary Player Invisibility"] = {
77980,
},
["Cancel Temp Invis"] = {
77981,
},
["[DND]Play"] = {
77984,
},
["Put It On: Teleport - Alliance"] = {
77986,
},
["Growth Catalyst"] = {
77987,
},
["Put It On: Summon Merciless One in Control of You"] = {
77988,
},
["Artifact Aura"] = {
77989,
},
["Release All Minions"] = {
77991,
},
["Concussive Strike"] = {
77993,
},
["Put It On: Merciless One Controlled You's Mirror Image Aura"] = {
77996,
},
["Creator Summon Erunak Rescue P8"] = {
77997,
},
["[DND] Play"] = {
77999,
78000,
78001,
78002,
78003,
},
["Merciless One"] = {
78004,
265006,
},
["Summon Erunak Rescue P8"] = {
78005,
},
["Summon Thunk Rescue P8"] = {
78007,
},
["Put It On: Summon Merciless One Controlled You"] = {
78008,
},
["Summon Rendel Rescue P8"] = {
78009,
},
["Fiasco's Pack"] = {
78012,
},
["Roaring Flame"] = {
78018,
78023,
78272,
78540,
78545,
78554,
78555,
78970,
78971,
78995,
78998,
294865,
294867,
294869,
},
["Put It On: Summon Engineer Hexascrub"] = {
78021,
},
["Put It On: Summon Fiasco Sizzlegrin"] = {
78022,
},
["Roaring Flame Visual"] = {
78024,
},
["Dun Morogh - Unlearned Flight to Ironforge Airfield"] = {
78025,
},
["Sonic Fireball Trigger"] = {
78030,
},
["Force Cast Begin Flight to Airfield"] = {
78035,
},
["See Gurrok P1"] = {
78036,
},
["Cosmetic - Strangulate State"] = {
78037,
},
["See Quest Invis 4 (Quest)"] = {
78041,
},
["See Quest Invis 6, Shaman Spirit"] = {
78044,
},
["See Gurrok Q1"] = {
78045,
},
["Lure"] = {
78047,
81945,
309001,
321826,
1249626,
1280043,
1281413,
1283696,
},
["Summon Tamed Bombing Ray Horde"] = {
78051,
},
["Clear Infrared Heat Focals"] = {
78052,
},
["Forcecast Ruins Assault Horde"] = {
78053,
},
["Krom'gar Sergeant"] = {
78054,
},
["See Quest Invis 7, Brew of the Month"] = {
78055,
},
["Generic Quest Invisibility \"7,\"  Brew of the Month"] = {
78056,
},
["Spelunking Completion - HORDE"] = {
78063,
},
["Summon Moanah at Deepmist - HORDE"] = {
78065,
},
["Player Cast Gurrok Summon"] = {
78067,
},
["Summon Gurrok at Deepmist"] = {
78070,
},
["Sonic Breath"] = {
78075,
78098,
78100,
},
["Strip See Invis Gurrok"] = {
78076,
},
["Summon Rendel at Deepmist HORDE"] = {
78077,
},
["See Pollard Q4"] = {
78078,
},
["See Gurrok D2"] = {
78079,
},
["Player Cast See Invis Q3 - HORDE"] = {
78080,
},
["Complete Battle for Gilneas Daily quest"] = {
78081,
78082,
},
["Put It On: Summon Jorlan Trueblade"] = {
78083,
},
["Put It On: Summon Bloodguard Toldrek"] = {
78084,
},
["Put It On: Summon Lieutenant \"Foxy\" Topper"] = {
78085,
},
["Put It On: Summon Sergeant Gertrude"] = {
78086,
},
["Cosmetic - Cower (Upper Body) Anim Kit"] = {
78087,
160138,
217783,
},
["Sonic Breath Summon"] = {
78091,
},
["Tracking"] = {
78092,
99826,
178842,
251599,
324610,
375338,
397741,
404923,
406605,
423477,
474095,
},
["Magma Jets"] = {
78094,
78095,
78124,
78194,
93018,
93022,
125394,
133608,
},
["Parasitic Infection"] = {
78097,
78941,
},
["Red Streaks Firework (Do Not Log)"] = {
78102,
},
["Yellow Rose Firework (Do Not Log)"] = {
78103,
},
["Blue Firework (Do Not Log)"] = {
78104,
},
["Green Firework (Do Not Log)"] = {
78105,
},
["Purple Firework (Do Not Log)"] = {
78106,
},
["Teleport to Rut'theran"] = {
78107,
},
["Summon Dark Iron Invader"] = {
78109,
},
["Untargettable"] = {
78111,
},
["Put It On: Teleport - Horde"] = {
78112,
},
["Twilight Shockwave"] = {
78113,
79565,
100016,
},
["Twilight Charge"] = {
78114,
86584,
},
["Sonic Fireball"] = {
78115,
},
["See Imprisoned Soldiers"] = {
78118,
},
["See Imprisoned Warriors"] = {
78119,
},
["Full Power No Regen"] = {
78120,
},
["Blazing Shield"] = {
78125,
101484,
},
["Empowering Blaze"] = {
78133,
78134,
78135,
},
["Blazing Armor"] = {
78137,
247083,
},
["Twilight Fissure"] = {
78160,
93546,
},
["Heavy Savage Armor Kit"] = {
78166,
78437,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 00"] = {
78167,
},
["Scorched Leg Armor"] = {
78169,
78419,
},
["Twilight Leg Armor"] = {
78170,
78420,
},
["Dragonscale Leg Armor"] = {
78171,
78477,
},
["Charscale Leg Armor"] = {
78172,
78478,
},
["Emote State Hold Rifle"] = {
78174,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 02"] = {
78182,
},
["Cauterize Wound"] = {
78183,
166661,
1290199,
},
["Carve Flesh"] = {
78184,
268214,
303162,
},
["Force Player Summon Imprisoned Warrior 000"] = {
78185,
},
["Lure Nibbler"] = {
78186,
},
["Summon Imprisoned Warrior 000"] = {
78188,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 04"] = {
78190,
},
["Captured Nibbler"] = {
78191,
},
["Cosmetic - Deepholm Rock"] = {
78193,
},
["Call Meteor"] = {
78196,
288920,
288921,
288922,
288925,
},
["Twilight Channeling"] = {
78198,
88113,
293044,
},
["Sweltering Armor"] = {
78199,
},
["Absolute Zero"] = {
78201,
78206,
78208,
78223,
206585,
258660,
334692,
334693,
372456,
372458,
372990,
373004,
375450,
377047,
377048,
377233,
377237,
387838,
387880,
387928,
388008,
396722,
},
["Intro 1 Transform Visual"] = {
78205,
},
["Roaring Flame Breath"] = {
78207,
78221,
78354,
78503,
},
["Meteor Impact"] = {
78209,
87701,
99287,
182580,
212380,
},
["Force Player Summon Imprisoned Warrior 001"] = {
78210,
},
["Fuse Armor Channeling"] = {
78211,
79536,
},
["Summon Imprisoned Warrior 001"] = {
78212,
},
["Roaring Flame Breath Summon"] = {
78213,
},
["Force Player Summon Imprisoned Warrior 002"] = {
78214,
},
["Summon Imprisoned Warrior 002"] = {
78215,
},
["Bubble Effect"] = {
78216,
278614,
392725,
},
["Building Speed Trigger"] = {
78217,
},
["Building Speed Effect"] = {
78218,
},
["Crab Glow"] = {
78224,
},
["Acid Nova"] = {
78225,
460092,
},
["Twilight Birthflame Channeling"] = {
78226,
},
["Roaring Flame Breath Reverse Cast"] = {
78230,
},
["Force Player Summon Imprisoned Warrior 003"] = {
78231,
},
["Summon Imprisoned Warrior 003"] = {
78232,
},
["Summon Imprisoned Warrior 004"] = {
78233,
},
["Summon Imprisoned Warrior 005"] = {
78234,
},
["Summon Imprisoned Warrior 006"] = {
78235,
},
["Summon Imprisoned Warrior 007"] = {
78236,
},
["Summon Imprisoned Warrior 008"] = {
78237,
},
["Summon Imprisoned Warrior 009"] = {
78238,
},
["Summon Imprisoned Warrior 010"] = {
78239,
},
["Summon Imprisoned Warrior 011"] = {
78240,
},
["Summon Imprisoned Warrior 012"] = {
78241,
},
["Summon Imprisoned Warrior 013"] = {
78242,
},
["Twilight Precision"] = {
78243,
},
["Force Player Summon Imprisoned Warrior 004"] = {
78246,
},
["Force Player Summon Imprisoned Warrior 005"] = {
78247,
},
["Force Player Summon Imprisoned Warrior 006"] = {
78248,
},
["Force Player Summon Imprisoned Warrior 007"] = {
78249,
},
["Force Player Summon Imprisoned Warrior 008"] = {
78250,
},
["Force Player Summon Imprisoned Warrior 009"] = {
78251,
},
["Force Player Summon Imprisoned Warrior 010"] = {
78252,
},
["Force Player Summon Imprisoned Warrior 011"] = {
78253,
},
["Force Player Summon Imprisoned Warrior 012"] = {
78254,
},
["Force Player Summon Imprisoned Warrior 013"] = {
78255,
},
["Call Large Daddy"] = {
78256,
},
["Control Large Daddy"] = {
78257,
},
["Whisper to Large Daddy"] = {
78258,
78259,
},
["Summon Mr. D"] = {
78260,
},
["Return Player to Final Vision Point"] = {
78262,
},
["Phase Shift 3: Que'Dormir Terrace"] = {
78263,
},
["Forcecast Summon Battlemaiden, Vision 3"] = {
78265,
},
["Sira'kess Tide Priestess Orders Credit"] = {
78266,
},
["Fathom-Caller Azrajar Orders Credit"] = {
78267,
},
["Naz'jar Honor Guard Orders Credit"] = {
78268,
},
["Quest Credit: That's Why They Call Them Peons"] = {
78269,
},
["Summon Kvaldir Reckoner"] = {
78270,
},
["Phase Shift 1 Kelp Forest and Holding Pens"] = {
78271,
},
["Creature - Flametongue Weapon Proc"] = {
78275,
},
["Doggie Diving Helm"] = {
78276,
},
["Summon Eel-splosive Device"] = {
78277,
78514,
},
["Attract Eel"] = {
78278,
78511,
},
["Eel-splosion"] = {
78279,
78516,
},
["Summon Oskar Digsong"] = {
78283,
},
["Control Goblin Heavy Gun"] = {
78286,
},
["Dominate Creature"] = {
78287,
294156,
},
["Dominate Great Shark - TRIGGERED"] = {
78288,
},
["Force Player Ride Shark"] = {
78289,
},
["Ride Famished Shark"] = {
78290,
},
["Ironforge Bomber Aura"] = {
78291,
},
["Bombs Away!"] = {
78292,
132935,
132938,
132939,
132940,
141440,
141441,
176297,
271438,
275545,
275546,
1262561,
},
["Eat Naga"] = {
78296,
},
["Return to Safety"] = {
78297,
},
["Shark Bait Aura"] = {
78300,
},
["Shark Attack Enabler"] = {
78301,
},
["Eat me!"] = {
78302,
},
["Eat Naga Spell"] = {
78303,
},
["Kill Credit to Target's Master"] = {
78305,
},
["Krom'gar Legionnaire"] = {
78306,
78310,
},
["Quest Check Aura"] = {
78307,
},
["Enable Return Aura"] = {
78308,
},
["Krom'gar Military Rank Control"] = {
78309,
},
["Clear Auras"] = {
78311,
105105,
105288,
105670,
114267,
270706,
271954,
283941,
456232,
},
["More Blood for the Depths: Wavespeaker Valoren's Shark Pushback"] = {
78313,
},
["Rider Cheer"] = {
78314,
},
["Whip 'Em"] = {
78315,
},
["Whipped!"] = {
78317,
78327,
},
["Transfer Phase 2-1"] = {
78319,
},
["Phase Shift 8: Quel'Dormir Terrace"] = {
78322,
},
["Phase Shift 9: Quel'Dormir Terrace"] = {
78323,
},
["Phase Shift 10: Quel'Dormir Terrace"] = {
78324,
},
["Free Wil'hai: Wil'hai Break Free Check"] = {
78326,
},
["Forcecast Phase Shift 9: Quel'Dormir Terrace"] = {
78329,
},
["Forcecast Phase Shift 10: Quel'Dormir Terrace"] = {
78330,
},
["Battlemaiden Final Phase Master"] = {
78332,
},
["Free Wil'hai: Tentacle Horror - Constrict Cover"] = {
78333,
},
["Subdued Kobold Debuff"] = {
78334,
},
["Dispel Subdued Kobold Counter"] = {
78335,
},
["Voodoo Power"] = {
78336,
78337,
78338,
258950,
},
["Tentacle Horror: Constrict Ride Vehicle"] = {
78339,
},
["Blow Kobold War Horn"] = {
78341,
},
["Clearing the Defiled: Defile Me Aura"] = {
78342,
},
["Clearing the Defiled: Corruption from Below Beam"] = {
78343,
},
["Clearing the Defiled: Defiled Visual"] = {
78344,
},
["Krom'gar Champion"] = {
78345,
78346,
},
["Natural Gas Bomb"] = {
78348,
78349,
},
["See Alliance Spies"] = {
78350,
},
["Alliance Spy Visual"] = {
78351,
},
["Roaring  Flame Breath"] = {
78353,
},
["Burning Bomber State"] = {
78357,
},
["Clearing the Defiled: Corruption from Below Bolt Visual"] = {
78361,
},
["Mangled Lifeless"] = {
78362,
},
["Firefighting Gear"] = {
78363,
},
["Erunak's Confinement Totem"] = {
78365,
},
["Into the Totem: Dummy to Totem on Death"] = {
78366,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Trigger"] = {
78368,
},
["Summon Krom'gar Demolisher"] = {
78374,
},
["Savage Armor Kit"] = {
78379,
},
["Savage Cloak"] = {
78380,
},
["Mini Thor"] = {
78381,
},
["Cosmetic - Searing Flame"] = {
78382,
},
["Cosmetic - Searing Flame Missile Effect"] = {
78383,
},
["Searing Flame Visual"] = {
78387,
},
["Tsunami Bracers"] = {
78388,
},
["Rally Airfield Defenders"] = {
78389,
},
["Hidden Nibbler"] = {
78392,
},
["Plant Ironforge Banner"] = {
78395,
},
["Tsunami Belt"] = {
78396,
},
["Fireproof Net"] = {
78397,
},
["Darkbrand Bracers"] = {
78398,
},
["Darkbrand Gloves"] = {
78399,
},
["Windbound Bracers"] = {
78400,
},
["Windbound Gloves"] = {
78401,
},
["Razorshell Bracers"] = {
78402,
},
["Molten Tantrum"] = {
78403,
},
["Razorshell Shoulders"] = {
78404,
},
["Hardened Scale Cloak"] = {
78405,
},
["Tsunami Gloves"] = {
78406,
},
["Darkbrand Boots"] = {
78407,
},
["Windbound Boots"] = {
78408,
},
["Razorshell Boots"] = {
78409,
},
["Tsunami Boots"] = {
78410,
},
["Darkbrand Shoulders"] = {
78411,
},
["Windbound Belt"] = {
78413,
},
["Razorshell Gloves"] = {
78414,
},
["Tsunami Shoulders"] = {
78415,
},
["Darkbrand Belt"] = {
78416,
},
["Windbound Shoulders"] = {
78417,
},
["Razorshell Belt"] = {
78418,
},
["Tsunami Chestguard"] = {
78423,
},
["Darkbrand Helm"] = {
78424,
},
["Windbound Leggings"] = {
78425,
},
["Razorshell Helm"] = {
78426,
},
["Tsunami Leggings"] = {
78427,
},
["Darkbrand Chestguard"] = {
78428,
},
["Windbound Chest"] = {
78429,
},
["Razorshell Leggings"] = {
78430,
},
["Roaring Flame Breath Fire Periodic"] = {
78431,
},
["Tsunami Helm"] = {
78432,
},
["Darkbrand Leggings"] = {
78433,
},
["Windbound Helm"] = {
78434,
},
["Razorshell Chest"] = {
78435,
},
["Heavy Savage Leather"] = {
78436,
},
["Cloak of Beasts"] = {
78438,
},
["Cloak of War"] = {
78439,
},
["Vicious Wyrmhide Bracers"] = {
78444,
},
["Vicious Wyrmhide Belt"] = {
78445,
},
["Vicious Leather Bracers"] = {
78446,
},
["Vicious Leather Gloves"] = {
78447,
},
["Vicious Charscale Bracers"] = {
78448,
},
["Vicious Charscale Gloves"] = {
78449,
},
["Vicious Dragonscale Bracers"] = {
78450,
},
["Vicious Dragonscale Shoulders"] = {
78451,
},
["Vicious Wyrmhide Gloves"] = {
78452,
},
["Vicious Wyrmhide Boots"] = {
78453,
},
["Vicious Leather Boots"] = {
78454,
},
["Vicious Leather Shoulders"] = {
78455,
},
["Vicious Charscale Boots"] = {
78456,
},
["Vicious Charscale Belt"] = {
78457,
},
["Vicious Dragonscale Boots"] = {
78458,
},
["Vicious Dragonscale Gloves"] = {
78459,
},
["Belt of Nefarious Whispers"] = {
78461,
},
["Stormleather Sash"] = {
78462,
},
["Corded Viper Belt"] = {
78463,
},
["Vicious Wyrmhide Shoulders"] = {
78464,
},
["Lure Stalk Visual"] = {
78466,
},
["Vicious Wyrmhide Chest"] = {
78467,
},
["Vicious Leather Belt"] = {
78468,
},
["Vicious Leather Helm"] = {
78469,
},
["Vicious Charscale Shoulders"] = {
78470,
},
["Vicious Charscale Legs"] = {
78471,
},
["Vicious Dragonscale Belt"] = {
78473,
},
["Vicious Dragonscale Helm"] = {
78474,
},
["Razor-Edged Cloak"] = {
78475,
},
["Twilight Dragonscale Cloak"] = {
78476,
},
["Vicious Wyrmhide Legs"] = {
78479,
},
["Vicious Wyrmhide Helm"] = {
78480,
},
["Vicious Leather Chest"] = {
78481,
},
["Vicious Leather Legs"] = {
78482,
},
["Vicious Charscale Chest"] = {
78483,
},
["Vicious Charscale Helm"] = {
78484,
},
["Vicious Dragonscale Legs"] = {
78485,
},
["Vicious Dragonscale Chest"] = {
78486,
},
["Chestguard of Nature's Fury"] = {
78487,
},
["Assassin's Chestplate"] = {
78488,
},
["Twilight Scale Chestguard"] = {
78489,
},
["Dragonkiller Tunic"] = {
78490,
},
["Whelp Call"] = {
78491,
},
["Iron Hammer Bomb"] = {
78499,
},
["Dun Morogh: Unlearned Airfield Taxi"] = {
78510,
},
["Sand Vortex"] = {
78515,
79109,
79399,
79441,
79447,
83096,
83097,
93570,
173390,
306516,
306517,
},
["Cliffwalker Post Phase Quest 05"] = {
78517,
},
["Cliffwalker Post Phase Quest 06"] = {
78518,
},
["Summon Wolf"] = {
78519,
153723,
164384,
164398,
},
["Summon Kvaldir Bonesnapper"] = {
78520,
},
["Forcecast Summon Kvaldir Bonesnapper"] = {
78522,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Effect"] = {
78523,
},
["Transfer Phase 1-2"] = {
78525,
},
["Battle for Gilneas"] = {
78528,
},
["Krom'gar General"] = {
78529,
},
["Teleport to Sand Vortex"] = {
78531,
},
["... It Will Come: Energy Fountain Visual"] = {
78532,
},
["... It Will Come: Ground Rumble Visual"] = {
78541,
},
["Extract Oil"] = {
78547,
},
["... It Will Come: Ground Rift"] = {
78552,
},
["Dark Missiles"] = {
78556,
},
["Forage"] = {
78557,
78558,
129508,
149463,
233827,
233828,
},
["Extract Oil Effect"] = {
78559,
},
["... It Will Come: Quest Accept Visual"] = {
78571,
},
["Make Transparent"] = {
78572,
93403,
},
["Cliffwalker Fire"] = {
78573,
},
["Toss Torch"] = {
78574,
79778,
83860,
85600,
294481,
},
["Spitfire Arrow"] = {
78587,
},
["The Perfect Fuel: Mix Logic"] = {
78598,
},
["Modulation Blind Flame Trigger"] = {
78603,
},
["... It Will Come: Ick'thys Beam Controller"] = {
78604,
},
["... It Will Come: Ick'thys Beam Visual"] = {
78605,
},
["... It Will Come: Ground Rumble Earthquake"] = {
78607,
},
["Cosmetic - Billowing Smoke Cloud (5 sec)"] = {
78608,
},
["Cosmetic - Billowing Smoke Cloud (1 sec)"] = {
78609,
},
["Cosmetic - Burn (1 sec)"] = {
78610,
},
["Seahorse Lasso"] = {
78612,
},
["Our Aquatic Neigh-bors: Seahorse Transform"] = {
78615,
},
["Our Aquatic Neigh-bors: Thresher Transform"] = {
78616,
},
["Children of Deathwing"] = {
78619,
78620,
80785,
80787,
},
["Shadowflame Barrage"] = {
78621,
},
["Temporary Aura Phase Quest 01"] = {
78626,
},
["Deepstone Oil"] = {
78627,
78639,
78640,
80486,
},
["Arrest"] = {
78628,
},
["Storm Fury"] = {
78630,
267003,
},
["Fast Track"] = {
78631,
78632,
},
["Mr. Popularity"] = {
78634,
78635,
},
["Perp Walk Pulse"] = {
78641,
},
["Credit for Arresting Slaghammer"] = {
78642,
},
["Grim Totem"] = {
78648,
},
["Garrosh Choke"] = {
78666,
84749,
},
["Ride Garrosh"] = {
78668,
},
["Archaeology"] = {
78670,
88961,
89718,
89719,
89720,
89721,
89722,
110393,
158762,
195127,
278910,
},
["Quest Complete Cliffwalker Finale"] = {
78671,
},
["Ironforge: Unlearned Loch Modan Taxi"] = {
78672,
},
["Hook Snap"] = {
78673,
},
["Starsurge"] = {
78674,
98994,
98995,
99118,
123330,
162627,
164087,
197626,
213797,
292659,
1236640,
1236917,
1264677,
1271222,
},
["Solar Beam"] = {
78675,
81261,
97547,
129888,
129889,
129891,
165282,
165283,
165286,
177454,
295521,
295532,
295533,
300660,
300678,
300682,
311930,
313030,
420231,
420235,
421399,
421934,
421935,
421936,
422955,
422957,
1244290,
1264225,
1264226,
1264227,
},
["Cliffwalker Post Phase Quest 07"] = {
78676,
},
["Hail of Bones"] = {
78679,
78682,
78684,
},
["Dun Morogh - Unlearned Flight to Gol'Bolar Quarry"] = {
78680,
},
["Blue Mini Jouster Effects"] = {
78681,
},
["Blue Mini Jouster"] = {
78683,
},
["Gold Mini Jouster"] = {
78685,
},
["Gold Mini Jouster Effects"] = {
78686,
},
["Unplug L'ghorek: Water Beam to Ogres"] = {
78688,
},
["Unplug L'ghorek: Water Beam to Tentacle"] = {
78689,
},
["Update Cathedral Auras and Sanctuary"] = {
78690,
},
["Toxic Sludge Visual 1"] = {
78691,
},
["Intro 4 Lift Off Anim Kit"] = {
78692,
},
["The Undershell: Earthquake"] = {
78694,
},
["Rigor Mortis Flag"] = {
78695,
},
["Controller Recharge"] = {
78696,
},
["Recharging"] = {
78697,
78698,
78699,
78700,
107280,
306474,
},
["Goblin Zeppelin Engines"] = {
78701,
},
["Ghostform"] = {
78703,
78837,
},
["Threatening Shout"] = {
78710,
81753,
91034,
},
["L'ghorek: Ascendant Light Beam"] = {
78715,
},
["Communing with the Ancient: L'ghorek's Brain Activity"] = {
78716,
},
["See Quest Invis 8"] = {
78717,
83069,
83071,
85315,
97748,
98989,
102397,
105308,
108701,
108834,
114441,
},
["Generic Quest Invisibility 8"] = {
78718,
},
["Forcecast Spirit Trance"] = {
78720,
},
["Budd Knockback"] = {
78721,
},
["Council Energy Drain"] = {
78725,
},
["Merciless Disguise"] = {
78729,
},
["Intro 5A Start Fight Proc"] = {
78730,
},
["Spawn Picker"] = {
78731,
},
["Whirlpool"] = {
78732,
78733,
125564,
125566,
167206,
167207,
167208,
167210,
168214,
168226,
168228,
168229,
276957,
394439,
394467,
394475,
394477,
424516,
456889,
456893,
1286672,
1286674,
1287249,
1291223,
1291224,
1291495,
1291496,
1291507,
1293110,
1293111,
1293112,
1293113,
},
["Activated"] = {
78740,
78741,
165430,
216047,
266232,
266233,
266234,
266235,
1247313,
1250415,
1250843,
1263098,
1294732,
},
["Bubblebeam"] = {
78742,
78743,
78744,
93500,
93501,
96996,
96997,
101683,
101684,
},
["Controller Recharge Periodic Trigger"] = {
78745,
},
["Shutting Down"] = {
78746,
208370,
208371,
},
["Hand of Azshara"] = {
78747,
78748,
},
["Intro 2 Stalker Transform"] = {
78750,
},
["Intro 3 Shrink Aura"] = {
78753,
},
["Tentacle Slam 01"] = {
78758,
},
["Runestones of Binding: Candidate Beam"] = {
78766,
},
["Runestones of Binding: Compelled Elemental Beam"] = {
78767,
},
["Runestones of Binding: Elemental Summoning In"] = {
78768,
},
["Ascend No More!: Ancient Conduit Bunny Explosion"] = {
78771,
},
["Runestones of Binding: Compelled Elemental Transform 1"] = {
78774,
},
["Cosmetic - Fire Force Shield (Blue)"] = {
78775,
},
["Mysterious Potion"] = {
78778,
80487,
},
["Toxic Sludge Visual 2"] = {
78779,
},
["Ping Soldiers (Jump Off Ship)"] = {
78782,
},
["Toxic Sludge Visual 3"] = {
78783,
},
["Summon King Varian Wrynn"] = {
78786,
78794,
},
["Summon Zep 1"] = {
78787,
},
["King Wrynn Response Trigger"] = {
78803,
78804,
78805,
},
["Zeppelin Formation Seat 7"] = {
78806,
},
["Smouldering"] = {
78810,
101089,
101092,
101093,
148430,
148468,
186505,
186510,
251445,
254384,
},
["Buttonwillow's Hand Grenade"] = {
78811,
79059,
},
["Summon Zep 2"] = {
78818,
},
["Summon Zep 3"] = {
78819,
},
["Summon Zep 4"] = {
78820,
},
["Torpedo"] = {
78824,
78825,
94827,
95659,
287202,
},
["Summon Naga"] = {
78829,
177764,
178006,
},
["Projectile Vomit"] = {
78830,
},
["Cancel Wrynn Aura"] = {
78833,
},
["Flaming Arrow (Hit)"] = {
78834,
},
["Elementium Spike Shield"] = {
78835,
78859,
94660,
95333,
95334,
95336,
},
["Flaming Arrow (Miss)"] = {
78836,
},
["Enohar's Explosive Arrow"] = {
78838,
},
["Dark Slaughter"] = {
78839,
},
["Dark Slaughter Timer"] = {
78840,
},
["Large Air Fleet FX"] = {
78843,
},
["Small Air Fleet FX - Left"] = {
78844,
},
["Summon Drowned Gilnean Spirit (Male)"] = {
78847,
},
["Summon Drowned Gilnean Spirit (Female)"] = {
78848,
},
["Summon Drowned Gilnean Spirit (Master)"] = {
78849,
},
["Ascend No More!: Channel to Twilight Candidate Flavor"] = {
78850,
},
["Chocking Sands"] = {
78851,
},
["Call Stormwind Charger"] = {
78852,
},
["Drowned Gilnean Spirit Flight"] = {
78853,
},
["Force Stormwind Charger"] = {
78854,
},
["Stormwind Flag Carrier"] = {
78855,
240406,
},
["Rope Ladder"] = {
78856,
137626,
150850,
182883,
182889,
182890,
182891,
182892,
183711,
265903,
269225,
273849,
277196,
278048,
281151,
284680,
286327,
287427,
288444,
289784,
317555,
},
["Rope Ladder Forcecast"] = {
78857,
137627,
},
["Irradiated Technician State"] = {
78858,
},
["Small Air Fleet FX - Right"] = {
78860,
},
["Twilight Pulse Periodic"] = {
78861,
92957,
},
["Twilight Pulse"] = {
78862,
92958,
},
["Abyssal Breach Event Phase 10 - Alliance"] = {
78863,
},
["Garrosh Airship FX"] = {
78865,
},
["Transmute: Living Elements"] = {
78866,
},
["Devastation"] = {
78868,
78875,
78891,
126631,
170964,
356926,
356927,
357941,
357949,
357952,
365740,
367960,
405850,
406357,
424345,
424347,
454735,
1226304,
1242195,
1242196,
1242198,
1242199,
1242206,
1242236,
1256004,
1259064,
},
["Goggles on Forehead State"] = {
78874,
},
["Leaping Cleave"] = {
78894,
83622,
90905,
96437,
132247,
208192,
},
["Frost Imbued"] = {
78895,
82666,
},
["Fire Imbued"] = {
78896,
},
["Noisy!"] = {
78897,
},
["Devastation Trigger"] = {
78898,
},
["Gus's First Aid Kit"] = {
78899,
},
["Cosmetic - Worshipping Anim Kit"] = {
78900,
},
["Goblin Orderly Heal"] = {
78901,
},
["Scorched Earth Effect"] = {
78902,
},
["Spinning Out of Control State"] = {
78905,
},
["Goblin Orderly"] = {
78906,
},
["Break Spell Focus"] = {
78909,
},
["Air Fleet Veers Off"] = {
78911,
},
["Goblin Nurse's Tender Touch"] = {
78920,
},
["Summon Goblin Nurse"] = {
78922,
},
["Suckerpunch"] = {
78925,
324683,
},
["Goblin Nurse Heal"] = {
78929,
},
["Horatio's Sunglasses"] = {
78935,
},
["Infectious Vomit"] = {
78937,
},
["Elementium Bulwark"] = {
78939,
95331,
196153,
1228492,
1230226,
1230277,
1230278,
1230293,
1230311,
1230615,
},
["Ascend No More!: Twilight Candidate Transform into Ascendant"] = {
78942,
},
["Teleport (Alliance Sub)"] = {
78947,
},
["Teleport (Horde Sub)"] = {
78948,
},
["Twilight Extermination: Attuned Runestone of Binding - Summon Possessed Torrent"] = {
78952,
},
["Cosmetic - Twilight Breath"] = {
78954,
},
["Torrent"] = {
78955,
124935,
195525,
197805,
198495,
200072,
201991,
201992,
220390,
220391,
220394,
228514,
267096,
267101,
267105,
267110,
267111,
267112,
275848,
275849,
275970,
275976,
275978,
368452,
368453,
1264307,
},
["Return to L'ghorek!"] = {
78956,
},
["Resonating Clash Air Clear"] = {
78958,
},
["Cosmetic - Combat Attack 1H (Thrust)"] = {
78959,
},
["Wound Impact"] = {
78960,
},
["Wound Impact Critical"] = {
78961,
},
["Goblin Nurse Healing Spell"] = {
78962,
},
["Goblin Nurse Healing Aura"] = {
78963,
},
["Tender Touch"] = {
78965,
},
["Roaring Flame Reverse Cast"] = {
78967,
},
["Watery Doom"] = {
78968,
79019,
1241853,
},
["Building Speed"] = {
78969,
},
["Feeling Crabby?: Create Canal Crab Cover"] = {
78974,
},
["Feeling Crabby?: Create Canal Crab"] = {
78975,
},
["Twilight Extermination: Twilight Devotee to Ascendant Missile"] = {
78977,
},
["Tainted Hide Pouch"] = {
78978,
},
["Crushed Nightstalker Leg"] = {
78979,
},
["Screecher Brain Paste"] = {
78980,
},
["Demoniac Commixture"] = {
78981,
78983,
},
["Demoniac Vessel"] = {
78982,
78984,
},
["Break Marl's Trance"] = {
78985,
},
["Marl's Shield"] = {
78986,
},
["Concentration"] = {
78993,
98229,
98256,
106641,
106642,
106643,
106644,
110071,
110072,
110076,
110077,
384374,
384379,
1264997,
1265675,
1265676,
1265677,
1265678,
1265679,
1265680,
1265681,
1265682,
},
["Cosmetic - Neptulon Summon"] = {
78997,
},
["Seismic Shard"] = {
79002,
79009,
79015,
79021,
86856,
86858,
86860,
86862,
86863,
},
["Abyssal Breach Event Phase 20 - Alliance"] = {
79003,
},
["Point of Vulnerability"] = {
79010,
79011,
},
["Accelerated Recovery"] = {
79012,
},
["Seismic Shard Targeting"] = {
79013,
80511,
},
["Seismic Shard Charge"] = {
79014,
},
["Desiccate"] = {
79020,
},
["Incineration Security Measure"] = {
79023,
79035,
},
["Trampoline Bounce"] = {
79024,
79040,
79043,
79044,
79046,
},
["Phase - Quest Zone-Specific 21"] = {
79041,
},
["Attuned Runestone of Binding"] = {
79045,
},
["Wavespeaker Post Vision 1 Trigger"] = {
79048,
},
["The Amulet of Grol: Summon Grol"] = {
79049,
},
["Energy Shield"] = {
79050,
82858,
262412,
466299,
1236134,
1236278,
1236993,
1241241,
},
["Player Summon Naga Aura"] = {
79051,
81375,
},
["Player Summon Naga"] = {
79053,
},
["Sense Demons Visual"] = {
79083,
},
["Unbound Energy"] = {
79084,
285420,
},
["Earth Shards"] = {
79088,
81563,
84931,
84934,
84935,
84945,
159079,
159080,
},
["Wrath of Neptulon"] = {
79091,
},
["Restless Blades"] = {
79096,
},
["Harsh Waters"] = {
79111,
},
["Ancient Darkness"] = {
79113,
79115,
},
["Hobo Stick"] = {
79116,
145536,
},
["Valoren's Shrinkage Totem"] = {
79127,
},
["Shrinkage"] = {
79129,
},
["Venomous Wounds"] = {
79134,
},
["Free Wil'hai: Shrinkage Beam"] = {
79139,
},
["Vendetta"] = {
79140,
256495,
},
["Cosmetic - Abyssal Summoning (Caster)"] = {
79142,
},
["Hobo Cart"] = {
79143,
},
["Cosmetic - Abyssal Summoning (Target)"] = {
79144,
},
["Cosmetic - Abyssal Summoning (Summon)"] = {
79145,
},
["Eternal Abyss"] = {
79149,
},
["Corrupted Body"] = {
79155,
},
["Royal Guard - Attention Stance"] = {
79157,
},
["Cosmetic - Carry Rifle at attention"] = {
79158,
},
["Remove Frost Nova"] = {
79159,
},
["Boom Boots"] = {
79160,
79161,
79162,
79167,
},
["Boom Boots Bunny Aura"] = {
79163,
},
["Ping Taylor"] = {
79164,
},
["Boom Boots Bunny Scale"] = {
79166,
},
["Aggro Hobo"] = {
79168,
},
["Summon Ragamuffin Looter"] = {
79169,
79170,
79171,
79172,
79173,
},
["Sand Spray"] = {
79174,
152258,
386993,
392285,
395174,
},
["Slap & Chop"] = {
79175,
79176,
133056,
133057,
},
["Hobo Information"] = {
79177,
79178,
79179,
79181,
79182,
79183,
79184,
},
["Death Cue Start"] = {
79180,
},
["Cue Thisalee String ID Change"] = {
79185,
},
["Release Cue Start"] = {
79186,
},
["Multi-Shadow Shot"] = {
79187,
},
["Quest Complete: The Spirits of Golakka Hot Springs"] = {
79188,
},
["Shroud of Shadows"] = {
79192,
},
["Summon Follower"] = {
79193,
79196,
79199,
79200,
79201,
},
["Call of the Brotherhood"] = {
79202,
},
["Smoked Out"] = {
79203,
},
["Jump down to platform"] = {
79205,
},
["Spiritwalker's Grace"] = {
79206,
412180,
441615,
441617,
441619,
441620,
},
["Radiation Bomb State"] = {
79212,
},
["Aquatic Blast"] = {
79222,
},
["Concussive Splash"] = {
79223,
},
["Blessing of Sira'kess"] = {
79226,
},
["Op: Gnomeregan Recap Credit"] = {
79227,
},
["Neptulon's Roar"] = {
79228,
},
["Detect Quest Invis 1"] = {
79229,
},
["Submarine Ship Phase Group"] = {
79230,
},
["Phase Shift 16: The Verne"] = {
79231,
},
["Hymn of Sira'kess"] = {
79232,
},
["Large Flame"] = {
79235,
},
["Small Flame"] = {
79236,
},
["Boarding Sub Kill Credit"] = {
79237,
83107,
},
["Sub Cavern Kill Credit"] = {
79238,
83106,
},
["Move Alliance Occupants to Land"] = {
79239,
},
["Forcecast Move Alliance Occupants to Land"] = {
79240,
},
["Move Horde Occupants to Land"] = {
79241,
},
["Forcecast Move Horde Occupants to Land"] = {
79242,
},
["Flak Barrage"] = {
79247,
87985,
94069,
},
["Player Search"] = {
79248,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Stolen Explosives State"] = {
79253,
},
["Summon Lou's House"] = {
79262,
},
["Summon Glubtok"] = {
79263,
79762,
},
["Summon Shadowy Figure"] = {
79265,
79551,
79552,
167449,
},
["Flak Barrage Impact"] = {
79266,
},
["Summon Frozen Naga Vehicle"] = {
79267,
},
["Ping Naga"] = {
79271,
},
["Naga Ice Shatter"] = {
79272,
81037,
},
["Despawn Jangolode Actors"] = {
79273,
},
["Force Despawn Jangolode Actors"] = {
79274,
},
["Quest Credit: Jangolode Event"] = {
79275,
},
["Crawfish Creole: Create Muddy Crawfish Cover"] = {
79276,
},
["Crawfish Creole: Create Muddy Crawfish"] = {
79277,
},
["General Trigger 1: Figure"] = {
79278,
79279,
},
["General Trigger 2: Figure"] = {
79281,
79283,
},
["General Trigger 3: Figure"] = {
79284,
79285,
},
["General Trigger 4: Figure"] = {
79287,
79288,
},
["General Trigger 1: Glubtok"] = {
79290,
79291,
},
["General Trigger 2: Glubtok"] = {
79292,
79293,
},
["General Trigger 3: Glubtok"] = {
79294,
79295,
},
["General Trigger 4: Glubtok"] = {
79297,
79298,
},
["General Trigger 5: Glubtok"] = {
79299,
79300,
},
["Dominion"] = {
79318,
94211,
95900,
},
["Dragonslap"] = {
79320,
79321,
},
["Free Your Mind"] = {
79323,
98932,
145111,
145112,
},
["Pricked!"] = {
79324,
},
["Naga Freeze Visual"] = {
79325,
},
["Empowering Strikes"] = {
79329,
},
["Garrosh's Zeppelin On Fire"] = {
79331,
},
["Conch Launch"] = {
79337,
},
["Explosive Cinders"] = {
79339,
79347,
},
["Summon Gravity Well"] = {
79340,
},
["Detect Quest Invis 2"] = {
79341,
},
["Apply Quest Invis Zone 2"] = {
79343,
80671,
80697,
80699,
83738,
89276,
90827,
92286,
},
["Cosmetic - Mage Shattershield"] = {
79344,
},
["Strip See Quest Invis 01/Apply Quest Invis 02"] = {
79346,
},
["Naga Freeze Visual 01"] = {
79348,
},
["Naga Freeze Visual 02"] = {
79349,
},
["Naga Freeze Visual 03"] = {
79350,
},
["Force Grip"] = {
79351,
79354,
79357,
79358,
79359,
180727,
180729,
},
["Shadow of Cowardice"] = {
79353,
79355,
80963,
},
["Slithering Slime"] = {
79356,
},
["Summon Camera Bunny"] = {
79360,
82257,
83027,
84294,
84672,
85330,
86268,
86792,
87684,
91539,
93464,
93941,
93982,
94052,
94134,
94189,
94238,
94270,
94536,
94572,
97261,
},
["Twilight Phoenix"] = {
79361,
},
["Slickskin Slime"] = {
79362,
},
["AOE Summon Player Camera"] = {
79363,
},
["Reverse Cast Ride Camera Bunny"] = {
79364,
},
["Ride Camera"] = {
79365,
},
["Water Portal State"] = {
79366,
},
["Holding a Cannonball"] = {
79367,
134062,
},
["Vashj'ir Event Teleport"] = {
79369,
},
["Flat Spin State"] = {
79371,
},
["Shoe Head"] = {
79372,
},
["Goblin Zeppelin Engines - Flatspin Enabled"] = {
79373,
},
["Net Summon Effect"] = {
79375,
},
["Net Instakill"] = {
79378,
},
["Cannonball Bash"] = {
79379,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Sea Slam"] = {
79384,
},
["Toxic Eruption"] = {
79391,
175719,
175720,
175722,
175731,
175742,
395987,
395988,
1224114,
1296567,
},
["Brushfire Flashpoint Control"] = {
79392,
},
["Brushfire Growth"] = {
79393,
},
["Grouper Bite"] = {
79395,
},
["Brushfire Burn Aura"] = {
79396,
},
["Silt Cloud"] = {
79398,
},
["Brinescale Venom"] = {
79400,
},
["Brushfire Check Valid Location"] = {
79401,
},
["Revantusk Drums"] = {
79402,
},
["Brushfire Summon"] = {
79405,
},
["Pearlbinding"] = {
79409,
},
["Pearlbound"] = {
79410,
},
["Foul Waters"] = {
79411,
},
["Summon Multi-bot"] = {
79412,
},
["Secret Shiny"] = {
79413,
},
["Brittle Touch"] = {
79414,
},
["Multi-bot Aura"] = {
79415,
},
["Multi-bot Aura Periodic"] = {
79416,
},
["Toxic Bite"] = {
79417,
172377,
172378,
260307,
1216320,
},
["Parachute Fling"] = {
79418,
94154,
},
["Force Cast Summon Multi-Bot"] = {
79419,
},
["Despawn Toxic Pool"] = {
79421,
},
["Toxic Pool Credit to Master"] = {
79422,
},
["Reaping Blows"] = {
79423,
79425,
},
["Clean Up Toxic Pool"] = {
79424,
},
["Frenetic Rush"] = {
79426,
},
["From the Abyss"] = {
79427,
230227,
},
["Parachute Holder"] = {
79428,
},
["Elemental Resistance Totem"] = {
79429,
},
["Flametongue Totem"] = {
79431,
},
["Rocket Blast-off"] = {
79434,
},
["Despawn GS-9x Multibot"] = {
79435,
},
["Wake Harvest Golem"] = {
79436,
},
["Snapjaw"] = {
79442,
87471,
124835,
},
["Sand Step"] = {
79443,
1243007,
},
["Body Slam"] = {
79448,
79449,
80180,
80184,
97198,
97199,
97252,
118650,
118651,
127342,
140199,
140202,
153395,
153686,
154175,
154785,
155747,
155962,
155984,
156892,
159646,
176738,
303687,
303689,
},
["Offer Westfall Stew"] = {
79450,
},
["Full Belly"] = {
79451,
215365,
377087,
437114,
},
["Shadow Channeling w/Bubble"] = {
79452,
},
["Dwarven Drinking Cup"] = {
79453,
},
["Emote - Magmaw Lava Splash"] = {
79461,
},
["Ghost Elixir"] = {
79468,
80477,
},
["Flask of Steelskin"] = {
79469,
80719,
92729,
},
["Flask of the Draconic Mind"] = {
79470,
80720,
92730,
},
["Flask of the Winds"] = {
79471,
80721,
92725,
},
["Flask of Titanic Strength"] = {
79472,
80723,
92731,
},
["Explosive Bonding Compound: Rock Flayer Visual"] = {
79473,
},
["Elixir of the Naga"] = {
79474,
80480,
},
["Earthen Armor"] = {
79475,
358231,
},
["Volcanic Power"] = {
79476,
},
["Elixir of the Cobra"] = {
79477,
80484,
},
["Forceitem Blade of the Naz'jar Battlemaiden"] = {
79478,
},
["Carver's Strike"] = {
79479,
},
["Elixir of Deep Earth"] = {
79480,
80488,
},
["Impossible Accuracy"] = {
79481,
},
["Camera Vehicle Ping Clone"] = {
79485,
},
["Wings of Akil'darah"] = {
79486,
79496,
83482,
},
["Wizzy Wheel"] = {
79487,
},
["Apply Quest Invis Zone 0"] = {
79488,
},
["Detect Quest Invis 0"] = {
79489,
},
["Diseased Bite"] = {
79490,
369818,
440996,
1270791,
},
["Clone Bunny Transform"] = {
79491,
},
["Brushfire Summon Flashpoint"] = {
79492,
},
["Teleport to Clone Bunny"] = {
79493,
},
["Force Rescue Flare"] = {
79494,
},
["Reverse Cast Teleport to Bunny"] = {
79495,
},
["Apply Quest Invis Zone 3"] = {
79497,
80815,
83988,
89956,
90828,
92288,
},
["Detect Quest Invis 3"] = {
79498,
},
["Acquiring Target"] = {
79499,
79501,
88492,
229241,
},
["Control Akil'darah"] = {
79500,
},
["Summon Clone Bunny"] = {
79502,
},
["Emote Talk"] = {
79506,
375002,
},
["Might of the Kvaldir"] = {
79507,
},
["Neptulon Beam 00"] = {
79511,
},
["Ringing Gong"] = {
79512,
},
["Tiki Torch"] = {
79513,
96810,
96822,
},
["Phase Shift 19: Abyssal Breach"] = {
79514,
},
["Broken Leg"] = {
79517,
122786,
123500,
163685,
},
["Overwhelming Dread"] = {
79518,
83229,
308100,
308101,
308192,
},
["Naz'jar's Beam 00"] = {
79519,
},
["Kearnen Scope"] = {
79520,
},
["Shadow Crash Neptulon Attack"] = {
79521,
},
["Sniper Fire Proc"] = {
79522,
},
["Sniper Fire"] = {
79523,
},
["Corrupted Body (Self)"] = {
79527,
79898,
},
["Potion of Shrouding"] = {
79528,
},
["Apply Quest Invis Zone Magic"] = {
79531,
},
["Dispersion Visual"] = {
79532,
},
["Dispersion Bomb Visual"] = {
79533,
},
["Quest Credit: 26290"] = {
79534,
},
["Neptulon v Naz'jar Spell Effect"] = {
79535,
},
["Strangling Rope"] = {
79537,
},
["Reverse Cast Ride Naga"] = {
79538,
},
["Psionic Overload"] = {
79544,
},
["Inspection"] = {
79545,
248712,
333717,
},
["Anchor Attack!"] = {
79546,
},
["Anchor Rope"] = {
79547,
},
["Summon Anchor"] = {
79548,
},
["Apply Quest Invis Dungeon Set 2.0"] = {
79549,
},
["Detect Quest Invis Dungeon Set 2.0"] = {
79550,
},
["Banner of the Brotherhood"] = {
79553,
},
["Fish Slap"] = {
79554,
115040,
131702,
},
["Shadowy Figure Despawn"] = {
79555,
},
["Fish Toss"] = {
79556,
216486,
225322,
368413,
},
["Cancel Shadow Figure Summon Aura"] = {
79557,
},
["Bioluminescence"] = {
79558,
128094,
276896,
276913,
277449,
292133,
292200,
292426,
295260,
301968,
},
["Luxscale Light"] = {
79559,
},
["Crushing Bite"] = {
79560,
80362,
80604,
123918,
131226,
147430,
153697,
206795,
343722,
393411,
},
["Blood Craze"] = {
79561,
1247193,
},
["Twilight Fireball"] = {
79564,
100015,
105555,
105556,
294222,
},
["Discipline"] = {
79568,
148462,
199704,
419835,
419839,
419852,
420561,
},
["Demolisher Found Lacking"] = {
79569,
},
["Signal to Captured Demolitionist"] = {
79570,
},
["Spear"] = {
79572,
191903,
192021,
271882,
369351,
398860,
398887,
},
["Angry Snort"] = {
79581,
},
["Barrier"] = {
79582,
170146,
170150,
170663,
170665,
231705,
254866,
257318,
286103,
286104,
286163,
300531,
300532,
313319,
372821,
373018,
376458,
417319,
424108,
1226439,
1229008,
1229016,
1249573,
1319315,
1319322,
},
["Serpent's Call"] = {
79585,
110688,
},
["Vision of the Past"] = {
79586,
79620,
},
["Vision of the Past (Ride Aura)"] = {
79587,
},
["Create Skittering Spiderling Cover"] = {
79588,
},
["Teleport to Deadmines Entrance"] = {
79590,
},
["Create Skittering Spiderling"] = {
79591,
},
["Summon Pet"] = {
79593,
79594,
79595,
79596,
79597,
79598,
79599,
79600,
79601,
79602,
79603,
107924,
117782,
143601,
153724,
156647,
159584,
178622,
189444,
196616,
216120,
259084,
259085,
259086,
259087,
272652,
274905,
274907,
275255,
294659,
294662,
298535,
298536,
312338,
312339,
314013,
339559,
450464,
464086,
1227416,
1230110,
},
["Submarine Summon - Alliance"] = {
79605,
},
["Venom Splash"] = {
79607,
126227,
1289620,
1289622,
1289623,
1300576,
1303316,
1303318,
1303319,
},
["Submarine Intro"] = {
79612,
},
["Backdraft"] = {
79617,
98839,
98972,
117828,
137188,
151501,
152208,
169129,
169131,
169132,
196406,
295419,
322908,
344801,
377014,
465910,
467249,
},
["Power Generator"] = {
79624,
79626,
79628,
79629,
233855,
470071,
470072,
470073,
470074,
470075,
},
["Deathblood Venom"] = {
79625,
80479,
},
["Drakonid Rush"] = {
79630,
},
["Mighty Speed"] = {
79632,
},
["Tol'vir Agility"] = {
79633,
},
["Golem's Strength"] = {
79634,
},
["Elixir of the Master"] = {
79635,
80497,
},
["No Feather Fall"] = {
79636,
},
["Enhanced Strength"] = {
79638,
},
["Enhanced Agility"] = {
79639,
},
["Enhanced Intellect"] = {
79640,
},
["Submarine Summon - Horde"] = {
79641,
},
["Teleport Alliance Camera Vehicle"] = {
79642,
82258,
},
["Mount Camera Bunny"] = {
79644,
},
["Summon Submarine Camera Bunny"] = {
79647,
},
["A Lashtail Hatchling: Summon Questgiver Hatchling"] = {
79648,
},
["Teleport to Sub"] = {
79649,
},
["A Lashtail Hatchling: Hatchling Guardian Aura"] = {
79651,
},
["Force Player Summon Camera"] = {
79652,
},
["Create Map"] = {
79653,
},
["A Lashtail Hatchling: Periodic Aura"] = {
79656,
},
["Speak to Fallen Spirit"] = {
79657,
79658,
79699,
79700,
},
["A Lashtail Hatchling: Approach Murloc Meat"] = {
79659,
},
["A Lashtail Hatchling: Charge Murloc"] = {
79660,
},
["A Lashtail Hatchling: Eat Murloc Kill Credit"] = {
79661,
},
["A Lashtail Hatchling: Eat Murloc Visual Aura"] = {
79662,
},
["Summon Gryan Stoutmantle"] = {
79663,
},
["Summon Horatio Laine"] = {
79664,
},
["Summon Hope Saldean"] = {
79665,
},
["Summon Stormwind Investigator 01"] = {
79666,
},
["Summon Stormwind Investigator 02"] = {
79667,
},
["Summon Captain Danuvin"] = {
79668,
},
["Summon Scout Galiaan"] = {
79669,
},
["Summon Ripsnarl"] = {
79670,
},
["Despawn ROB Actors"] = {
79672,
},
["Submarine Bubbles"] = {
79676,
},
["Update Phase Shift (Player)"] = {
79677,
255157,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual"] = {
79678,
},
["Summon All Actors"] = {
79679,
},
["Run Action Set"] = {
79680,
},
["A Lashtail Hatchling: Skull Bunny Calls Players"] = {
79681,
},
["Control Pet"] = {
79682,
93321,
93322,
},
["A Lashtail Hatchling: Approach Skull Pile"] = {
79685,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual (Spawn)"] = {
79686,
},
["Elementium Grapple Line"] = {
79688,
},
["Tunnel Passive"] = {
79690,
82786,
84862,
},
["Trigger Powder Keg Explosions"] = {
79695,
},
["A Lashtail Hatchling: Approach Buried Fetish (H)"] = {
79696,
},
["See Frostmane Hold Invis"] = {
79701,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (H)"] = {
79702,
},
["Spawn Smoke (Defias Blackguard)"] = {
79705,
},
["A Lashtail Hatchling: Dig Visual"] = {
79706,
},
["Summon Defias Blackguard"] = {
79708,
79712,
},
["Vanessa Transform"] = {
79709,
},
["Arcane Annihilator"] = {
79710,
},
["Pre-Submarine Intro"] = {
79713,
},
["A Lashtail Hatchling: Create Fetish (H)"] = {
79714,
},
["Earthen Ring Proclamation"] = {
79715,
},
["Pinpoint"] = {
79719,
208197,
},
["Leap from Cage"] = {
79720,
},
["Tie Up Good Guys"] = {
79723,
79795,
},
["Tied Up"] = {
79724,
167469,
171967,
181555,
214139,
248932,
250699,
254963,
268975,
284671,
305504,
429628,
1226278,
1239006,
1249333,
},
["High-Security Shadow Prison"] = {
79725,
},
["A Lashtail Hatchling: Approach Gan'zulah's Face"] = {
79734,
},
["Converted Power"] = {
79735,
},
["Earthguard Relieved Credit"] = {
79736,
},
["Generic Eject All Passengers - Always Allow"] = {
79737,
},
["Ripsnarl Transform Human"] = {
79745,
},
["Destroy Mechano-Tank"] = {
79751,
},
["Goblin Hanging From Something"] = {
79752,
},
["Vanessa VanCleef TriggerSelf"] = {
79755,
},
["Goblin Carrying a Metal Crate"] = {
79756,
},
["Giant Tripped Trigger"] = {
79757,
},
["Quest Credit: Defias Finale Event"] = {
79758,
},
["Summon Helix"] = {
79763,
},
["Tripped Giant"] = {
79764,
},
["Bloodlord Mandokir: Mandokir's Pose"] = {
79769,
},
["Bloodlord Mandokir: Nimboya's Pose"] = {
79770,
},
["Summon Earthguard Sentinel"] = {
79775,
},
["Heavy Cannon"] = {
79776,
79777,
458048,
458050,
458854,
},
["Torch Toss Trigger"] = {
79779,
},
["Cosmetic - Cauldron Explosion"] = {
79780,
},
["Blind Sentry"] = {
79781,
},
["Orb of Corruption"] = {
79782,
227903,
227906,
227920,
227921,
227926,
227930,
227938,
227939,
228382,
228592,
228593,
229119,
231180,
232497,
234637,
265677,
265783,
267234,
267239,
267334,
},
["Bloodlord Mandokir: Summon Mandokir Running (H)"] = {
79783,
},
["A Lashtail Hatchling: Summon Hatchling (Mandokir)"] = {
79784,
},
["General Trigger: 1 Gryan"] = {
79785,
},
["General Trigger: 1 Hope"] = {
79786,
},
["General Trigger: 1 Ripsnarl"] = {
79787,
},
["General Trigger: 1 Horatio"] = {
79788,
},
["General Trigger: 10 Blackguards"] = {
79789,
},
["General Trigger: 2 Gryan"] = {
79790,
},
["General Trigger: 10 Helix"] = {
79791,
},
["General Trigger: 10 Ripsnarl"] = {
79792,
},
["General Trigger: 10 Glubtok"] = {
79793,
},
["General Trigger: 10 Hope"] = {
79794,
},
["Monorokk Choke"] = {
79796,
},
["Elementium Grapple Line Beam"] = {
79798,
},
["Monorokk's Leap"] = {
79799,
},
["Tripped Giant Stun Swirl"] = {
79800,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Brushfire Start"] = {
79813,
},
["Zul'Gurub Mind Vision"] = {
79821,
},
["Summon Unstable Mushroom"] = {
79825,
},
["[DND] War Harness Visual 03"] = {
79827,
},
["Feral Charge - Cat"] = {
79830,
},
["[DND] War Harness Visual 02"] = {
79832,
},
["See Raptor: Summon Raptor"] = {
79834,
},
["Poison Soaked Shell"] = {
79835,
},
["Mongrel Chains"] = {
79836,
85866,
},
["Shoe Shine"] = {
79837,
192930,
},
["See Raptor: Summon Mandokir"] = {
79838,
},
["See Raptor: Forcecast Summon Mandokir"] = {
79839,
},
["Harden"] = {
79840,
270444,
378420,
381721,
1218053,
1227478,
1248317,
1270890,
},
["Goblin Holding a Rivet Gun"] = {
79841,
},
["Imposing Confrontation Credit"] = {
79843,
},
["Goblin Using a Rivet Gun"] = {
79844,
},
["See Raptor: Teleport In"] = {
79845,
},
["See Raptor: Forcecast Teleport Out"] = {
79861,
},
["Phase 20 to Normal"] = {
79867,
},
["Ongolongo Smash!"] = {
79875,
},
["Lightning Conductor"] = {
79888,
79889,
},
["Unstable Shield"] = {
79900,
79910,
},
["Static Shock"] = {
79908,
79911,
79912,
84546,
84547,
84553,
84554,
84555,
84556,
87873,
93267,
107099,
135680,
135695,
135703,
136813,
151681,
151683,
151684,
161204,
161205,
204655,
204656,
204657,
255830,
255831,
263257,
284118,
300492,
366538,
},
["Carrying a Samophlange"] = {
79919,
},
["Shared Health"] = {
79920,
114711,
115667,
115729,
117189,
117190,
144224,
144225,
161041,
161042,
167090,
167091,
167093,
167094,
172386,
172387,
172450,
172452,
173769,
173770,
173771,
173772,
185508,
185524,
185525,
185534,
185535,
186366,
212403,
212404,
228748,
228750,
229009,
229010,
235215,
235216,
235878,
235879,
236963,
236964,
245260,
245261,
248884,
248885,
282895,
282896,
309723,
335927,
365991,
365995,
365997,
370200,
370201,
420088,
467056,
467057,
470653,
470654,
},
["Search Vilebranch"] = {
79929,
},
["Defeat Crushcog Credit"] = {
79931,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 06"] = {
79935,
},
["Slam Smoot"] = {
79936,
},
["Summon Samophlange"] = {
79948,
},
["Be Raptor: Summon Raptor 1"] = {
79952,
},
["Be Raptor: Forcecast Teleport In (Master)"] = {
79953,
},
["Soul Link"] = {
79957,
108415,
108446,
108447,
150297,
186144,
190614,
203409,
203436,
244051,
249929,
281541,
281542,
},
["Seal of Righteousness"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Concentration Aura"] = {
79963,
81455,
317920,
344220,
},
["Seal of Truth"] = {
79972,
165745,
},
["Zul'Gurub Mind Control"] = {
79975,
},
["Summon Earthguard Elemental"] = {
79983,
},
["Sentinel Hill Skybox"] = {
80005,
},
["Summon Earthguard Elementalist (Reporting)"] = {
80008,
},
["Soaked In Poison"] = {
80011,
},
["Chimera Shot"] = {
80012,
},
["Chimera Shot - Serpent"] = {
80013,
},
["Expunge Poison"] = {
80014,
},
["Chewing Out"] = {
80017,
},
["Eat Through Net"] = {
80022,
},
["Bleeding Edge"] = {
80028,
466860,
1215218,
1218318,
1229338,
},
["Flaming Slice"] = {
80031,
},
["Vengeful Rage"] = {
80035,
327155,
},
["Magma Eruption"] = {
80038,
80039,
80052,
150764,
150776,
150777,
150783,
150784,
162296,
162297,
375890,
383061,
389357,
389366,
389368,
389390,
389725,
392019,
395349,
426778,
426782,
445048,
},
["Churning Dirt"] = {
80040,
92788,
192297,
264867,
276684,
318836,
322788,
1220973,
1221160,
1247035,
},
["Light Tiki Fire"] = {
80046,
},
["Drop Skull"] = {
80049,
},
["Poison Protocol"] = {
80053,
80085,
},
["Twilight Burst"] = {
80058,
106415,
},
["Deepholm - Mornorokk Event - Chain"] = {
80069,
},
["Red Streaks Firework (No Cast)"] = {
80072,
},
["Bone Cyclone Impact"] = {
80073,
},
["Ironweave Net"] = {
80074,
},
["Steal Raptor Food"] = {
80080,
},
["Be Raptor: Create Burning Twig"] = {
80083,
},
["Poison Bomb"] = {
80086,
80089,
80092,
124777,
124778,
124787,
192660,
255544,
255545,
255546,
266129,
266142,
266144,
340564,
340565,
340566,
419666,
1257178,
1257271,
1257272,
1257273,
},
["Throw Dice 01"] = {
80087,
},
["Teleport to Blackrock Caverns"] = {
80088,
80090,
},
["Throw Dice 02"] = {
80091,
},
["Poison Puddle"] = {
80095,
80097,
96796,
107114,
295360,
},
["Mekkatorque-Cannon"] = {
80098,
},
["[DND] Yell"] = {
80099,
80100,
80104,
80105,
80106,
},
["Target"] = {
80101,
80147,
80197,
105285,
1292917,
1292918,
},
["[DND] Ping Mekkatorque"] = {
80107,
},
["Burning Twig"] = {
80108,
},
["Overdoing It"] = {
80109,
91951,
},
["Mekkatorque-Missiles"] = {
80110,
},
["Be Raptor: Create Gurubashi Skull"] = {
80111,
},
["Rockling Chain, Left Hand"] = {
80112,
},
["Rockling Chain, Right Hand"] = {
80113,
},
["Gurubashi Skull"] = {
80114,
},
["Mekkatorque-Beam"] = {
80115,
80165,
80172,
},
["Rockling Chain, Main"] = {
80116,
},
["Be Raptor: Teleport In 1"] = {
80119,
},
["Be Raptor: Teleport In 2"] = {
80120,
},
["Be Raptor: Teleport In 3"] = {
80121,
},
["Be Raptor: Teleport In 4"] = {
80122,
},
["Be Raptor: Summon Raptor 2"] = {
80123,
},
["Be Raptor: Summon Raptor 3"] = {
80124,
},
["Be Raptor: Summon Raptor 4"] = {
80125,
},
["Goblin Carrying a Horde Crate"] = {
80126,
},
["Be Raptor: Teleport In (Master)"] = {
80131,
},
["Unbound Darkness"] = {
80132,
},
["Piercing Grip"] = {
80145,
80155,
},
["Mekkatorque-Ray"] = {
80148,
},
["Chemical Bomb"] = {
80157,
80159,
463829,
463830,
},
["Losing Balance"] = {
80160,
152556,
},
["Chemical Cloud"] = {
80161,
80162,
80163,
80164,
},
["Cosmetic - Zap!"] = {
80170,
},
["Cosmetic - Zap! Right Hand"] = {
80171,
},
["Vineyard Fire"] = {
80175,
80187,
},
["Emote State Stun (half speed)"] = {
80181,
},
["Aggro Nearby Targets"] = {
80189,
80196,
82390,
82391,
},
["Be Raptor: Jindo Blast 2"] = {
80191,
},
["Be Raptor: Jindo Blast 3"] = {
80192,
},
["Be Raptor: Ride Vehicle Seat 2"] = {
80193,
},
["Be Raptor: Ride Vehicle Seat 3"] = {
80194,
},
["Water Hose"] = {
80198,
430811,
430816,
430820,
432079,
},
["Spray Water"] = {
80199,
80208,
96028,
96029,
140814,
189827,
189828,
},
["Targetting Beam"] = {
80201,
},
["Furious Swipe"] = {
80206,
80340,
100875,
122735,
164634,
},
["Raptor Food Pouch"] = {
80210,
},
["Placeholder's Teleport"] = {
80211,
128798,
301012,
301063,
},
["Dustwind"] = {
80215,
},
["Silence Self"] = {
80217,
},
["Mekkatorque-Damage!"] = {
80220,
},
["Beat Down"] = {
80221,
80222,
138413,
138414,
220986,
220987,
},
["Steam"] = {
80223,
172087,
290554,
391237,
391238,
},
["Phase 2 Intro Aura"] = {
80224,
411082,
},
["Periodic Trigger Phase Aura (2)"] = {
80225,
},
["Sambino's Air Balloon Guardian Aura"] = {
80226,
},
["Dragging Dead Naga Rope"] = {
80227,
},
["Demonic Quickness"] = {
80228,
80229,
},
["Horn of the Ancients"] = {
80230,
},
["Taxi - Thunder Bluff to Orgrimmar"] = {
80231,
},
["Transmute: Shadowspirit Diamond"] = {
80237,
},
["Havoc"] = {
80240,
194831,
194835,
201093,
226414,
335174,
},
["Tentacle Knockback (H)"] = {
80241,
},
["Summon Feathermoon Hippogryph"] = {
80242,
},
["Transmute: Truegold"] = {
80243,
},
["Transmute: Pyrium Bar"] = {
80244,
},
["Transmute: Inferno Ruby"] = {
80245,
},
["Transmute: Ocean Sapphire"] = {
80246,
},
["Transmute: Amberjewel"] = {
80247,
},
["Transmute: Demonseye"] = {
80248,
},
["Player Cast Tentacle Summon HORDE"] = {
80249,
},
["Transmute: Ember Topaz"] = {
80250,
},
["Transmute: Dream Emerald"] = {
80251,
},
["Summon Tentacle HORDE"] = {
80253,
},
["Find My Tentacle HORDE"] = {
80254,
},
["Teleport: Deepholm"] = {
80256,
},
["Tentacle vs. Turgore"] = {
80257,
},
["Ride Tentacle A HORDE"] = {
80258,
},
["Tentacle vs. Kurzel"] = {
80259,
},
["Ride Tentacle B HORDE"] = {
80260,
},
["Tentacle Slam HORDE"] = {
80261,
},
["Teleport: Deephome"] = {
80262,
},
["Potion of Treasure Finding"] = {
80263,
80726,
},
["Potion of Illusion"] = {
80265,
80269,
},
["Talrendis Camo"] = {
80266,
},
["Tentacle Knockback HORDE"] = {
80267,
},
["Leap from Bridge"] = {
80273,
},
["Cosmetic - Troll Talking"] = {
80274,
},
["The Universal Key: Create Opened Mosh'Ogg Bounty"] = {
80277,
},
["Leap from Ledge"] = {
80300,
},
["Leap over Karsh"] = {
80303,
},
["Leap over Borer Packs"] = {
80305,
},
["Leap at Obsidius"] = {
80320,
},
["Ride Drake Vehicle"] = {
80343,
103989,
},
["Fel Firebolt"] = {
80344,
104318,
138747,
150688,
191434,
247423,
334591,
464893,
1296875,
},
["Smash Chain"] = {
80351,
},
["Temporal Displacement"] = {
80354,
99952,
99959,
167541,
167582,
178802,
178803,
220070,
220071,
288293,
383031,
435472,
435476,
},
["Bombing Run Protection Trigger"] = {
80364,
},
["Bombing Run Protection Effect"] = {
80366,
},
["Clear Brood Power"] = {
80373,
},
["Ultrasafe Personnel Launcher State"] = {
80381,
},
["Dirt Toss"] = {
80382,
},
["Hobo Stew"] = {
80384,
},
["Shatter Jade Crystal Cluster"] = {
80389,
},
["Inspect Slain Cannoneer"] = {
80393,
},
["Illusion"] = {
80396,
94632,
131784,
133119,
150036,
150054,
150077,
},
["Summoned Tunneler Transform"] = {
80407,
},
["Create Explosive Bonding Compound"] = {
80410,
},
["Summon Twilight Duskwarden"] = {
80412,
},
["Explosive Bonding Compound"] = {
80413,
},
["Tock Sprysprocket Goggle Transform"] = {
80414,
},
["Apply and Flash Dry: Explosive Bonding Compound Visual"] = {
80417,
},
["Immunity"] = {
80418,
255716,
330780,
1224583,
1311574,
1311637,
},
["Force Cast Ghoul Threat"] = {
80434,
},
["Inspect Fragmented Shell"] = {
80436,
},
["Take Him to the Earthcaller: Quest Accept"] = {
80439,
},
["Take Him to the Earthcaller: Resummon Flint Oremantle"] = {
80441,
},
["Flint Oremantle"] = {
80442,
},
["Inspect Captain Skullshatter"] = {
80446,
},
["Survey"] = {
80451,
261856,
464597,
},
["Gravel Blast"] = {
80453,
},
["Jade Crystal Composite"] = {
80462,
},
["On /Wave Emote to Stolen Ram"] = {
80464,
},
["Instakill"] = {
80468,
99316,
101333,
102133,
118443,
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
["Ritual of Shadra"] = {
80469,
},
["White Braid Channel"] = {
80470,
83481,
},
["Potion of Strength"] = {
80471,
},
["Tonic of Health"] = {
80473,
},
["Shadra Chopped - Goo Visual Green"] = {
80474,
},
["Riverpaw Brand"] = {
80475,
},
["Explosion (cast time)"] = {
80476,
},
["Earthen Potion"] = {
80478,
},
["Volcanic Potion"] = {
80481,
},
["Potion of Concentration"] = {
80482,
},
["White Mist Retrieve Channel"] = {
80485,
},
["White Mist Expel Channel"] = {
80489,
},
["Mighty Rejuvenation Potion"] = {
80490,
},
["Elixir of Impossible Accuracy"] = {
80491,
},
["Prismatic Elixir"] = {
80492,
134873,
},
["Elixir of Mighty Speed"] = {
80493,
},
["Mythical Mana Potion"] = {
80494,
},
["Potion of the Tol'vir"] = {
80495,
},
["Golemblood Potion"] = {
80496,
},
["Mythical Healing Potion"] = {
80498,
},
["Wild Frog!"] = {
80499,
},
["Lifebound Alchemist Stone"] = {
80508,
},
["Fling Filth"] = {
80512,
83012,
104717,
},
["Mash"] = {
80513,
},
["Undying Frenzy"] = {
80514,
80515,
88616,
},
["Tentacle vs Samir (H)"] = {
80516,
},
["Tentacle vs Adarra (H)"] = {
80517,
},
["Tentacle vs Mack (H)"] = {
80518,
},
["Ride Tentacle D (H)"] = {
80519,
},
["Ride Tentacle E (H)"] = {
80520,
},
["Ride Tentacle F (H)"] = {
80521,
},
["Drunk Driving"] = {
80523,
},
["Summon Jade Crystal Composte"] = {
80524,
},
["Oceanic Broadhead Exlusion Aura"] = {
80526,
},
["Be Raptor: Alert Troll"] = {
80528,
},
["Be Raptor: Aggro Troll"] = {
80529,
},
["Be Raptor: Threat Aura"] = {
80530,
},
["Gnome Explosion Countdown"] = {
80531,
},
["Armor Piercing"] = {
80532,
},
["Be Raptor: Player Invisibility"] = {
80533,
},
["Worm Bait"] = {
80534,
1250067,
1250232,
},
["Cosmetic - FlyWalkbackwards"] = {
80545,
},
["Bile Blast"] = {
80546,
},
["Designer Notes"] = {
80554,
80556,
80558,
},
["Flame Edge"] = {
80561,
},
["Summon Living Contamination"] = {
80562,
},
["Earth Rupture"] = {
80563,
},
["Taxi - Hammerfall to Revantusk"] = {
80568,
},
["Mimic"] = {
80569,
80570,
420814,
},
["Mind Fog Mirror Visual"] = {
80581,
80582,
80583,
},
["Kor's Base Dust"] = {
80584,
},
["Rockblade Flurry"] = {
80586,
80590,
},
["Flame Thrower"] = {
80594,
115505,
165422,
170478,
176060,
219595,
219596,
219597,
313365,
313562,
316331,
1234755,
1234756,
},
["Bash and Smash"] = {
80597,
},
["Summon Gurubashi Challenger"] = {
80598,
82594,
},
["Rollin' And Trollin' - Oh I'm A Barrel"] = {
80599,
},
["Flame Stomp"] = {
80600,
81064,
99530,
404203,
404208,
404223,
425045,
},
["Gurubashi Challenge: Set Spell Template"] = {
80603,
},
["Evil Cleave"] = {
80606,
},
["Flamestep"] = {
80607,
},
["Summon Pebble"] = {
80608,
80665,
92939,
},
["Water Gliding"] = {
80610,
},
["Blue Ghost Visual"] = {
80611,
},
["Crushing Stomp"] = {
80613,
126232,
131046,
139378,
166032,
182866,
182868,
218305,
224440,
224513,
228388,
232202,
232203,
254877,
329909,
343072,
372701,
395402,
395404,
395407,
417945,
1230619,
1230621,
1230634,
1231887,
1231890,
1231893,
},
["Gurubashi Challenge Flag"] = {
80614,
},
["Fillet Royal Monkfish"] = {
80615,
},
["Muriatic Acid"] = {
80616,
},
["Colossal Sweep"] = {
80618,
},
["White Mist Expel"] = {
80619,
},
["White Mist Retrieve"] = {
80620,
},
["Stolen Power"] = {
80627,
211529,
211530,
211583,
211592,
214936,
241010,
273680,
363609,
363611,
387602,
387603,
387604,
387605,
448305,
},
["Brazie's Accelerating Gryphon"] = {
80628,
},
["Flying Mount Acceleration"] = {
80629,
},
["Tentacle Slam 01 HORDE"] = {
80630,
},
["Cold Heart"] = {
80631,
235599,
248397,
248406,
281208,
281209,
281210,
358109,
},
["Vanguard Ride Vehicle"] = {
80632,
},
["Mor'norokk Credit"] = {
80633,
},
["Feigned"] = {
80636,
},
["Searing Touch"] = {
80638,
259829,
269644,
304820,
402824,
404694,
404703,
},
["Inside Forgeworks"] = {
80640,
},
["Keeshan's Quiver"] = {
80642,
},
["Stalactite"] = {
80643,
80647,
80650,
80654,
80656,
81027,
81028,
81035,
133360,
133385,
133387,
133388,
133572,
133638,
238027,
238302,
451892,
1233017,
1233018,
1233019,
1233020,
1233021,
1233022,
},
["Stoneblood"] = {
80655,
280475,
1240171,
1240227,
1332071,
},
["Sharpbeak Taxi - Camp to Jintha'Alor"] = {
80657,
},
["Stonefather's Banner"] = {
80658,
},
["Jaspertip Acid"] = {
80659,
80660,
},
["Stonefather's Boon: Stonefather's Banner Visual"] = {
80664,
},
["Pebble Guardian Aura"] = {
80666,
92613,
},
["Pebble Summon Aura"] = {
80667,
},
["Stonefather's Boon"] = {
80668,
},
["Stonefather's Boon: Banner Hits Ground"] = {
80669,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Detect: Quest Invis Zone 2"] = {
80672,
80696,
83739,
89277,
91068,
92287,
},
["Battlemaiden Backup Quest Credit"] = {
80674,
},
["Rockslide Reagent"] = {
80675,
},
["Submerge Bunny Phase - Horde"] = {
80677,
},
["Summon Jaspertip Crystal-gorger"] = {
80678,
},
["Submerge Bunny Entrance - Master"] = {
80679,
},
["Pebble Crystal Event Credit"] = {
80680,
},
["Forcecast Summon Jaspertip Crystal-gorger"] = {
80686,
},
["Send Naga Spawn Event HORDE"] = {
80687,
},
["Naga Event Script"] = {
80688,
},
["Stormbeak"] = {
80690,
84071,
218230,
},
["Ping Passengers"] = {
80691,
},
["Summon Shore Transport"] = {
80700,
},
["Blood Everywhere"] = {
80701,
},
["Control Ettin"] = {
80702,
80704,
},
["Deepholm - Interrogation Event - Chain"] = {
80706,
},
["Despawn Ettin"] = {
80707,
},
["Summon Wind Servants"] = {
80708,
80709,
80710,
80711,
80712,
},
["Forcecast Wind Servants"] = {
80713,
80714,
},
["Shore Transport - Forcecast"] = {
80717,
},
["Burden of the Crown"] = {
80718,
80722,
},
["Potion of Deepholm"] = {
80725,
},
["Execution Sentence"] = {
80727,
80728,
80729,
80736,
80738,
85176,
127314,
127324,
163250,
280483,
280484,
280486,
280492,
343527,
356759,
356766,
386579,
386581,
386593,
386594,
386595,
386596,
386597,
386598,
387113,
387200,
387212,
404745,
406919,
1234189,
1248983,
1248985,
1248994,
1249008,
1249024,
1249066,
1249067,
1249122,
1249123,
1249127,
1250839,
1260251,
1276368,
1276386,
1280159,
1283763,
},
["Illustrious Grand Master Alchemist"] = {
80732,
},
["Holding an Oar"] = {
80733,
81534,
},
["Summon Ship Transport"] = {
80737,
},
["Lift Huge Boulder"] = {
80739,
},
["Ship Transport - Forcecast"] = {
80742,
},
["Orgus' Belly Bomb"] = {
80746,
},
["Rocketway Takeoff"] = {
80749,
97256,
},
["Summon Rocketway Transport"] = {
80751,
80793,
80822,
80840,
80865,
80866,
80867,
80896,
80897,
80898,
80899,
80900,
80901,
80902,
80903,
80904,
80905,
80906,
80907,
80908,
},
["Departure Aura, Org Exchange"] = {
80752,
},
["Burn Shadra"] = {
80753,
},
["Bartholomew's Demise"] = {
80754,
},
["Chop Shadra"] = {
80755,
},
["Hardwrench Instakill Shot"] = {
80756,
},
["Dismount Target"] = {
80757,
85894,
},
["Westfall Mud Pie"] = {
80760,
},
["Spirit of Angerforge"] = {
80762,
},
["Spirit of Corehammer"] = {
80763,
},
["Spirit of Moltenfist"] = {
80764,
},
["Spirit of Thaurissan"] = {
80766,
},
["Spirit of Ironstar"] = {
80767,
},
["Spirit of Anvilrage"] = {
80768,
},
["Spirit of Shadowforge"] = {
80769,
},
["Spirit of Burningeye"] = {
80770,
},
["Departure Aura, South End"] = {
80774,
},
["Departure Aura, Gallywix Exchange"] = {
80775,
},
["Departure Aura, North Exchange"] = {
80777,
},
["Departure Aura, North End"] = {
80779,
},
["Feed Trained Razorbeak"] = {
80782,
},
["[DND] Summon Technician"] = {
80783,
80823,
},
["Shatter Them!: Summon Deadly Crystalgazer"] = {
80784,
},
["Summon the Negotiator"] = {
80786,
},
["Escorting the Negotiator"] = {
80788,
},
["Wings of Hir'eek"] = {
80789,
},
["Force Player to Summon Negotiator"] = {
80790,
},
["Backdoor Dealings: Ride Bat"] = {
80791,
},
["Backdoor Dealings: Reverse Cast Ride Bat"] = {
80792,
},
["Slow Speed"] = {
80795,
},
["Forcecast Speed Boost"] = {
80796,
},
["Generic Quest Invisibility 5"] = {
80797,
},
["Lava Fissure"] = {
80798,
80803,
},
["Forcecast Slow Speed"] = {
80799,
},
["Lava Pool"] = {
80801,
90391,
90406,
93519,
93547,
93682,
93721,
94340,
98378,
98712,
123967,
145621,
145622,
153523,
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
449337,
454810,
464198,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 1"] = {
80802,
},
["Ride Vehicle Rocketway"] = {
80804,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 2"] = {
80805,
},
["Cosmetic - Alpha State 0%"] = {
80808,
168396,
228258,
272648,
305449,
},
["Force Cue: Medicine Man"] = {
80809,
},
["Cue Comment: Medicine Man"] = {
80810,
},
["Backdoor Dealings: Summon Zanzil"] = {
80811,
},
["Backdoor Dealings: Summon Jin'do"] = {
80812,
},
["Backdoor Dealings: Forcecast Summon Trolls"] = {
80813,
},
["Backdoor Dealings: Force Summon Wings of Hir'eek and Credit"] = {
80814,
},
["Apply Quest Invis Zone 4"] = {
80816,
84183,
90117,
90829,
92290,
},
["Detect: Quest Invis Zone 3"] = {
80817,
83989,
89957,
91069,
92289,
},
["Detect: Quest Invis Zone 4"] = {
80818,
84184,
90115,
91070,
92291,
},
["Forest Step"] = {
80820,
},
["Forest Log"] = {
80821,
},
["Cue Comment: Long Life"] = {
80825,
},
["Cue Comment: Warchief"] = {
80826,
},
["Force Cue: Long Life"] = {
80827,
},
["Force Cue: Warchief"] = {
80828,
},
["[DND] Summon"] = {
80829,
213432,
},
["Through the Troll Hole: Portal to ZG"] = {
80830,
},
["Cue: Spawn Warchief"] = {
80832,
},
["Force Cue: Spawn Warchief"] = {
80833,
},
["Apprentice Archaeology"] = {
80836,
},
["High Priestess Jeklik: Jeklik Dead Visual"] = {
80837,
},
["High Priestess Jeklik: Jeklik Healing Visual"] = {
80838,
},
["Zanzil's Secret Aura"] = {
80839,
},
["High Priestess Jeklik: AOE Credit"] = {
80841,
},
["Summon Mor'ghor"] = {
80842,
},
["Moon Beam"] = {
80843,
},
["High Priestess Jeklik: Troll Explosion"] = {
80844,
},
["High Priestess Jeklik: Bone"] = {
80845,
},
["High Priestess Jeklik: Meat"] = {
80846,
},
["High Priestess Jeklik: Bloody Meat"] = {
80847,
},
["Hyper-Accelerated Suspension"] = {
80848,
},
["Rocket Explode Aura"] = {
80851,
},
["Generic Quest Invisibility 10"] = {
80852,
},
["High Priestess Jeklik: Zanzil Teleport 05"] = {
80853,
},
["High Priestess Jeklik: Teleport Jeklik"] = {
80854,
},
["Ammo Cart Rockets"] = {
80855,
},
["Zanzil's Elixir"] = {
80856,
80924,
81073,
83864,
83867,
},
["Cosmetic Orange Glow"] = {
80857,
},
["Summon Mor'ghor Goon 1"] = {
80858,
},
["Summon Mor'ghor Goon 2"] = {
80859,
},
["Force Player to Summon Warchief"] = {
80862,
},
["Cooldown: Creature Special 2 (25s)"] = {
80864,
136938,
},
["Stag Eye Bait"] = {
80868,
},
["Hyper-Accelerated Suspension Beam"] = {
80869,
},
["Bestowal of Thaurissan"] = {
80871,
},
["Bestowal of Burningeye"] = {
80872,
},
["Bestowal of Shadowforge"] = {
80873,
},
["Bestowal of Anvilrage"] = {
80874,
},
["Bestowal of Ironstar"] = {
80875,
},
["Bestowal of Moltenfist"] = {
80876,
},
["Bestowal of Corehammer"] = {
80877,
},
["Bestowal of Angerforge"] = {
80878,
},
["High Priestess Jeklik: Zanzil Threat"] = {
80880,
},
["Zapper Ray Gun"] = {
80881,
},
["High Priestess Jeklik: Zanzil Teleport 04"] = {
80882,
},
["High Priestess Jeklik: Zanzil Teleport 03"] = {
80883,
},
["High Priestess Jeklik: Zanzil Teleport 02"] = {
80884,
},
["High Priestess Jeklik: Zanzil Teleport 01"] = {
80885,
},
["Freeing Danforth"] = {
80887,
},
["High Priestess Jeklik: Force Face Jeklik"] = {
80888,
},
["Summon Messner"] = {
80893,
},
["Crystal Shards"] = {
80895,
80912,
80913,
92116,
92117,
92122,
159030,
159031,
160284,
160285,
178515,
178516,
194209,
216981,
216987,
216990,
220603,
220604,
220605,
220607,
220609,
220611,
422250,
422272,
422273,
422294,
},
["Cue Mor'Ghor Negotiations"] = {
80909,
},
["Force Cue: Mor'ghor Start"] = {
80910,
},
["Plunging Into Zul'Gurub: Portal to Venoxis"] = {
80914,
},
["Snail Slime"] = {
80917,
},
["Crystal Shard"] = {
80919,
81015,
92150,
92165,
92176,
203191,
203212,
422261,
460974,
},
["High Priest Venoxis: Force Face Venoxis"] = {
80923,
},
["Redridge Team Aura"] = {
80925,
},
["Trogg Shield State"] = {
80928,
},
["Mark Master as Desummoned"] = {
80929,
290238,
},
["High Priest Venoxis: Venoxis Dead Visual"] = {
80931,
},
["High Priest Venoxis: Venoxis Healing Visual"] = {
80932,
},
["High Priest Venoxis: Zanzil Teleport 01"] = {
80934,
},
["High Priest Venoxis: Zanzil Teleport 02"] = {
80935,
},
["High Priest Venoxis: Zanzil Teleport 03"] = {
80936,
},
["High Priest Venoxis: Zanzil Teleport 04"] = {
80937,
},
["High Priest Venoxis: Zanzil Teleport 05"] = {
80938,
},
["High Priest Venoxis: Teleport Venoxis"] = {
80939,
},
["Summon Jorgensen"] = {
80940,
81447,
81552,
},
["Summon Krakauer"] = {
80941,
},
["Summon Danforth"] = {
80943,
},
["Fling Fungus"] = {
80944,
},
["Petrified Bat"] = {
80945,
},
["Summon Feathermoon Hippogryph - Return"] = {
80946,
},
["Razgar's Fillet Knife"] = {
80948,
},
["Hardwrench Tour Balloon"] = {
80949,
},
["Remove Negotiator Aura"] = {
80950,
},
["Force Petrified Bat"] = {
80952,
},
["Thundering Rush"] = {
80953,
80954,
80957,
},
["High Priest Venoxis: Teleport Out H"] = {
80955,
},
["High Priest Venoxis: Summon Rescue Vehicle"] = {
80956,
},
["Petrified Giant"] = {
80958,
},
["Knocked Out"] = {
80959,
200565,
213899,
235596,
449661,
457094,
1224526,
1227179,
1253314,
},
["High Priest Venoxis: Forcecast Summon Rescue Vehicle"] = {
80960,
},
["High Priest Venoxis: Summon Hexxer"] = {
80961,
},
["Kill Golden Stonefish"] = {
80962,
},
["Curse of the Legashi"] = {
80966,
},
["Chabal's Fetish"] = {
80985,
},
["Barrage of Flame"] = {
80986,
80993,
80996,
},
["Deepvein's Patch Kit"] = {
80987,
},
["Rally Wild Faerie Dragon"] = {
80989,
},
["Summon Saboteur"] = {
80994,
386119,
386125,
386126,
386320,
386747,
386748,
394943,
},
["Rally Wild Mountain Giant"] = {
80995,
},
["Call A Meeting"] = {
81000,
},
["Jin'do's Rage"] = {
81002,
},
["Apply Quest Invis Zone 5"] = {
81003,
84240,
90119,
92292,
},
["Detect: Quest Invis Zone 5"] = {
81004,
84241,
86749,
90116,
92293,
},
["Hadouken"] = {
81005,
},
["Shadowblaze"] = {
81007,
},
["Apply Quest Invis Zone 6"] = {
81009,
84449,
},
["Detect: Quest Invis Zone 6"] = {
81010,
84450,
},
["Jin'do's Grasp"] = {
81011,
},
["High Priest Venoxis: Jin'do's Teleport"] = {
81012,
},
["Flaming Dragon Kick"] = {
81014,
},
["Apply Quest Invis Zone 7"] = {
81018,
84684,
},
["Detect: Quest Invis Zone 7"] = {
81019,
84685,
},
["Petrified Giant 2"] = {
81025,
},
["Sea Splash"] = {
81026,
},
["Shadowblaze Spark"] = {
81031,
},
["See Quest Invis 10"] = {
81032,
83936,
84891,
85088,
85355,
85484,
85805,
85808,
86835,
87006,
87176,
87424,
87468,
87690,
87820,
88144,
88475,
88582,
89536,
89699,
90836,
96876,
98538,
102399,
106471,
108844,
114735,
124237,
129212,
131436,
149130,
151349,
348618,
},
["Toxic Nova"] = {
81039,
},
["Sack Carry State"] = {
81041,
},
["Razor Slice"] = {
81043,
135892,
},
["Quick Snap"] = {
81045,
81046,
},
["Boiling Burn"] = {
81049,
},
["Searing Strike"] = {
81050,
164364,
470635,
},
["Laser Strike"] = {
81063,
81065,
81066,
81067,
144456,
},
["Tarak's Ritual"] = {
81071,
},
["Echo Blast"] = {
81072,
},
["Drop Zanzil's Elixir"] = {
81078,
},
["Apply Quest Invis Zone 8"] = {
81079,
84705,
},
["Detect: Quest Invis Zone 8"] = {
81080,
84706,
},
["Chains of Cruelty"] = {
81081,
81085,
},
["Trogg Mushroom Shield, Red (Arm)"] = {
81083,
},
["Trogg Mushroom Shield, White (Arm)"] = {
81084,
},
["Trogg Mushroom Shield, White (Back)"] = {
81086,
},
["Red Mist"] = {
81095,
81096,
84510,
302455,
1265789,
},
["Titan's Grip: Single-Minded Fury"] = {
81099,
},
["Ironfur"] = {
81122,
192081,
201629,
231070,
292601,
389157,
426512,
},
["Camera Transform - Vashj'ir Submarine"] = {
81124,
},
["Teleport Camera Vehicle"] = {
81129,
},
["Earth Rending"] = {
81133,
},
["Crimson Scourge"] = {
81136,
81141,
},
["Groggy"] = {
81153,
},
["Battlefront Triage: Loot FX"] = {
81154,
},
["Baker Team Broadcast"] = {
81155,
},
["Chains A Lightning"] = {
81158,
},
["Chains A Steel"] = {
81159,
},
["Summon HORDE Submarine Camera Bunny"] = {
81160,
},
["Baker Team Broadcast Master"] = {
81161,
},
["Flame's Orders"] = {
81171,
81186,
81188,
87578,
87579,
87582,
176753,
},
["Flame's Orders Stalker Visual"] = {
81172,
},
["Chains B Steel"] = {
81174,
},
["Chains B Lightning"] = {
81175,
},
["Chains C Steel"] = {
81176,
},
["Chains C Lightning"] = {
81177,
},
["Memory Fog"] = {
81178,
},
["Featherlight"] = {
81179,
},
["Summon Zaela"] = {
81180,
},
["Air Blast"] = {
81181,
83492,
},
["Summon Gorthul"] = {
81182,
},
["Nefarius Throne"] = {
81183,
},
["Dwarven Brazier"] = {
81184,
},
["Teleport to Throne of the Tides"] = {
81185,
81187,
},
["Cue Zaela to Approach"] = {
81189,
},
["Force Cue: Zaela Approach"] = {
81190,
},
["Unrelenting Anguish"] = {
81193,
122832,
},
["Flaming Destruction"] = {
81194,
81527,
81528,
82131,
82132,
82133,
82722,
218642,
218650,
218654,
248763,
248765,
248766,
},
["Cue Zaela Quest Completion Comment"] = {
81197,
},
["Electrocute"] = {
81198,
81272,
88427,
126350,
189509,
206642,
206647,
267013,
267278,
267521,
267526,
291132,
},
["Illustrious Grand Master Leatherworker"] = {
81200,
},
["Apply Quest Invis Zone 9"] = {
81201,
84710,
},
["Detect: Quest Invis Zone 9"] = {
81202,
84711,
},
["I am a Fake Flight Master"] = {
81204,
281877,
291836,
},
["Woodpaw Brand"] = {
81211,
},
["Millhouse Safe Check"] = {
81213,
},
["Blind Whelp"] = {
81214,
},
["Elemental Grow"] = {
81215,
},
["Blur"] = {
81216,
177566,
195450,
198589,
202818,
202819,
212800,
292222,
},
["Potion Hand"] = {
81217,
},
["Tigule's Special Blend"] = {
81220,
},
["Apply Mixture"] = {
81221,
},
["Lorvarius' Whirly-wind, Clean"] = {
81222,
},
["Lorvarius' Whirly-wind, Red"] = {
81223,
},
["Silithid Toxin"] = {
81224,
},
["Lorvarius' Whirly-wind, Summoned Clean"] = {
81225,
},
["Whirly-wind Guardian Aura"] = {
81226,
},
["Runic Empowerment"] = {
81229,
193486,
197892,
},
["Door Break"] = {
81232,
},
["Absorb Fire Reverse Cast"] = {
81233,
},
["Keeshan's Headband"] = {
81234,
},
["Ring Wyrm Knockback"] = {
81235,
},
["Ring Wyrm Charge"] = {
81237,
},
["Cosmetic - State Dead"] = {
81238,
},
["Apply Quest Invis Zone 10"] = {
81240,
81242,
84938,
96314,
},
["Detect: Quest Invis Zone 10"] = {
81241,
81255,
84937,
},
["Summon Keeshan's Riverboat"] = {
81243,
},
["Orc Carrying Logs"] = {
81245,
},
["Cosmetic - Desecration"] = {
81247,
},
["Cosmetic - Desecration (scale x0.5)"] = {
81250,
},
["Full of Meat"] = {
81252,
},
["Riverboat Trigger 01"] = {
81257,
},
["Riverboat Trigger 02"] = {
81258,
},
["Messner Boat Engine"] = {
81260,
},
["Efflorescence"] = {
81262,
81269,
145205,
220184,
228952,
429570,
429573,
429575,
1232285,
},
["Riverboat Trigger 03"] = {
81263,
},
["Riverboat Trigger 04"] = {
81264,
},
["Riverboat Quest Credit"] = {
81265,
},
["Apply Quest Invis Zone 11"] = {
81266,
85038,
},
["Detect: Quest Invis Zone 11"] = {
81267,
85039,
},
["Update Player Aura"] = {
81270,
},
["Potion on Hip"] = {
81271,
},
["Dust Devil"] = {
81276,
},
["Blood Burst"] = {
81280,
269795,
269907,
269908,
269911,
269916,
269924,
272941,
272942,
278637,
278641,
1248711,
1248714,
},
["Fungal Growth"] = {
81281,
164717,
287402,
414091,
452699,
452702,
1242750,
1242753,
1242758,
1280213,
1295745,
1299484,
1299485,
1299486,
},
["Venison"] = {
81284,
},
["Call Moonshadow"] = {
81293,
},
["Hammer Time"] = {
81295,
81296,
123974,
170615,
170618,
209229,
},
["Spider Swarm"] = {
81302,
440387,
},
["Fungal Evolution"] = {
81304,
159666,
159692,
159702,
159715,
},
["Rock Barrage"] = {
81305,
81306,
},
["Summon Fungal Horror"] = {
81307,
},
["Forcecast Summon Fungal Horror"] = {
81308,
},
["Cave-in"] = {
81309,
},
["Getting In With the Bloodsail: Set Bloodsail Faction Friendly"] = {
81310,
},
["Looks Like a Tauren Pirate to Me: Bossy's Sacrifice"] = {
81311,
},
["Looks Like a Tauren Pirate to Me: Bossy Death"] = {
81313,
},
["Looks Like a Tauren Pirate to Me: Create Hat"] = {
81315,
},
["Tombshroom Explosion"] = {
81318,
},
["Boomshroom Explosion"] = {
81319,
},
["Throw Boomshroom"] = {
81320,
},
["Looks Like a Tauren Pirate to Me: Ride Vehicle Seat 1"] = {
81321,
},
["Looks Like a Tauren Pirate to Me: Ride Vehicle Seat 2"] = {
81322,
},
["Looks Like a Tauren Pirate to Me: Force Switch To 1"] = {
81323,
},
["Looks Like a Tauren Pirate to Me: Force Switch To 2"] = {
81324,
},
["Quest - Kick Seahorn's Head"] = {
81329,
},
["Might of the Frozen Wastes"] = {
81333,
343252,
},
["CustomSpell03"] = {
81341,
212632,
},
["Plant Seaforium"] = {
81342,
81365,
82585,
},
["Close Escort: Earthen Catapult - FX Master"] = {
81344,
},
["Bravo Company Field Kit"] = {
81345,
81373,
81462,
82580,
82587,
},
["Swabbing Duty: Summon Stain"] = {
81346,
},
["Swabbing Duty: Summon Controller"] = {
81347,
},
["Swabbing the Decks"] = {
81349,
},
["Pillar Shake"] = {
81350,
},
["Fallen Trogg"] = {
81352,
},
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
["Pridewing Poison"] = {
81376,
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
["Rhetoric"] = {
81427,
},
["Song of Persuasion"] = {
81428,
},
["Cold Hearted"] = {
81430,
288424,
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
["Force of Earth"] = {
81459,
},
["Fierce Strike"] = {
81460,
},
["Dust Storm"] = {
81463,
81508,
107675,
107677,
107682,
340831,
340832,
412387,
412388,
412390,
412391,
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
["Our Mortal Enemies: Summon Dead-Eye"] = {
81490,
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
81504,
298904,
301760,
},
["Rocket Launched Support Shredder"] = {
81505,
},
["Fire!"] = {
81506,
81541,
125611,
132971,
133364,
141844,
141845,
141846,
143219,
143220,
143222,
277963,
279654,
313286,
411227,
434051,
434114,
442363,
442364,
443908,
443909,
1214601,
1216521,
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
["Opening Blackrock Holding Pen"] = {
81515,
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
["Ground Shock"] = {
81530,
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
81556,
81557,
81558,
87574,
87575,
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
["Absorb Shadow"] = {
81566,
},
["Return to Shore"] = {
81570,
274196,
274494,
},
["Unleashed Shadows"] = {
81571,
325594,
},
["Empowered Shadows"] = {
81572,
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
["Summon Corrupting Adherent"] = {
81611,
81618,
81628,
82712,
82713,
},
["Summon Dragonmaw Warrior"] = {
81612,
81647,
},
["Reverse Cast Ride Camera Bunny (Seat 2)"] = {
81616,
84311,
},
["Ride Camera - Seat 2"] = {
81617,
84687,
98709,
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
["Viscous Poison"] = {
81630,
},
["Render's Valley Explosion (BIG)"] = {
81631,
},
["Crystal Barrage"] = {
81634,
81637,
81638,
86881,
92012,
216300,
216306,
216308,
1298266,
1298267,
1298268,
},
["Render's Valley Explosion (NUKE)"] = {
81639,
},
["Making Mutiny: Trigger 2"] = {
81640,
},
["Neptulon Beam 01"] = {
81641,
},
["Dust Flail"] = {
81642,
81643,
81644,
81646,
81652,
81673,
83856,
83857,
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
["Clumsy Shot"] = {
81654,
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
["Corrupting Crash"] = {
81685,
81689,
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
81700,
84594,
197862,
},
["Tanning Solution"] = {
81702,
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
148513,
148514,
163208,
163209,
163214,
170892,
170893,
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
385331,
398447,
398448,
398449,
398450,
398451,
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
["Depravity"] = {
81713,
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
81751,
94472,
194384,
195178,
292010,
292011,
331836,
346703,
451513,
451577,
451769,
},
["Dominion Portal Trigger"] = {
81752,
},
["Spilled Blood of the Old God"] = {
81757,
81761,
81771,
},
["Cosmetic Rope"] = {
81759,
87926,
},
["Lantern Blaze"] = {
81767,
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
81775,
81777,
102224,
102226,
260147,
},
["Unlocking Ward of Ilgalar"] = {
81776,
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
["Ride Camera - Seat 3"] = {
81824,
84780,
98707,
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
81831,
82235,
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
["Corruption: Accelerated"] = {
81836,
81943,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 12"] = {
81837,
},
["Thrashing Charge Teleport"] = {
81838,
81839,
81864,
},
["Ride Submarine Chase Vehicle"] = {
81849,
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
311750,
337767,
},
["Kill Credit Blackrock Invader"] = {
81878,
},
["Update Interactions"] = {
81882,
94482,
95926,
107829,
111845,
125433,
134730,
161006,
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
81927,
236859,
},
["Force Cast Seat 2"] = {
81928,
},
["Gnomish X-Ray Scope"] = {
81932,
84428,
},
["R19 Threatfinder"] = {
81933,
84408,
},
["Safety Catch Removal Kit"] = {
81934,
84410,
},
["Personal World Destroyer"] = {
81937,
84412,
},
["Heaven's Fury"] = {
81939,
81940,
81941,
81942,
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
["Ride Submarine Chase Vehicle - Seat 2"] = {
81952,
},
["Summon Darkblaze"] = {
81953,
82097,
},
["Corrupted Earth Shield"] = {
81954,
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
["Call Stalvan"] = {
82029,
},
["Fel Ragamania"] = {
82033,
},
["Spinebuster"] = {
82036,
82040,
},
["Something that Burns: Summon Magmatooth"] = {
82043,
},
["Goldmine's Fire Totem"] = {
82044,
},
["Earthen Catapult"] = {
82046,
82261,
},
["Vertex Color Black (100%)"] = {
82047,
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
82058,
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
82068,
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
82109,
145312,
},
["Flaming Pillar of Doom"] = {
82119,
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
["Prayer of the Moon Goddess"] = {
82169,
88813,
1270773,
},
["Corruption: Absolute"] = {
82170,
82193,
},
["Elune's Response"] = {
82171,
1270774,
},
["Elune's Response Effect"] = {
82172,
},
["De-Weaponized Mechanical Companion"] = {
82173,
84413,
},
["Flaming Flask"] = {
82178,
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
82194,
82198,
82199,
},
["Wail of Darkness"] = {
82195,
82197,
82203,
82425,
82533,
},
["Rending Swoop"] = {
82202,
391308,
},
["Jr. Engineer"] = {
82204,
},
["Explosive Bolts"] = {
82207,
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
82248,
82249,
82250,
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
82238,
134715,
384178,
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
["Strike Resonating Crystal"] = {
82260,
},
["Choking Jitters"] = {
82262,
},
["Merged Souls"] = {
82263,
},
["Duskwood - Choked By Sven"] = {
82266,
},
["Summon Emerine"] = {
82269,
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
82294,
124017,
},
["Flying Drake Death"] = {
82295,
},
["Force Garrosh Cue 02"] = {
82296,
},
["Exploding Thunder Stone"] = {
82297,
},
["Keep Them off the Front: Fire Catapult - NPC A"] = {
82298,
},
["Fester Blood"] = {
82299,
82337,
},
["Alliance Sub Camera Bunny Beam"] = {
82302,
},
["Reverse Cast Ride - Seat 2 - Generic"] = {
82315,
},
["Ride Vehicle - Seat 2 - From Generic Reverse Cast"] = {
82316,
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
["Keep Them off the Front: Fire Catapult - NPC B"] = {
82351,
},
["Shadow Siphon"] = {
82354,
82355,
136319,
136987,
138312,
138313,
294119,
295312,
},
["Corruption of the Old God Visual"] = {
82356,
},
["Happiness"] = {
82357,
291561,
},
["Generic Quest Invisibility 6"] = {
82358,
},
["Deactivated"] = {
82360,
241358,
245357,
247196,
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
["Frost Smash"] = {
82376,
222282,
},
["Muddy"] = {
82383,
1287579,
},
["Stop Heart"] = {
82393,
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
["Cosmetic - Chain Lightning (single)(long pre-cast)"] = {
82405,
},
["Reversed Shield"] = {
82406,
},
["Painful Shock"] = {
82407,
},
["Debilitating Beam"] = {
82411,
324744,
346257,
},
["Darkened Creations"] = {
82414,
82433,
},
["Dampening Wave"] = {
82415,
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
["Gall's Blast"] = {
82523,
86029,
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
["Eye Ray"] = {
82529,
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
82531,
125760,
220308,
287876,
404171,
404173,
404176,
1226844,
1244997,
1264505,
1264522,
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
["Maywiki's Fetish"] = {
82540,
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
82563,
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
["Ride Camera - Seat 4"] = {
82582,
94066,
},
["Kraken Camera Bunny Beam"] = {
82583,
},
["Ride Vehicle (Kraken vs Neptulon)"] = {
82584,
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
["Explorers' League Biplane"] = {
82609,
},
["Quilboar Rush"] = {
82610,
},
["Vengeful Strike"] = {
82611,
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
["Plague of Ages"] = {
82622,
82637,
82640,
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
["Aegis of Flame"] = {
82631,
},
["Flaming Leap"] = {
82635,
},
["Rising Flames"] = {
82636,
82639,
82643,
163284,
282037,
},
["Sauranok is Visible"] = {
82638,
},
["Flaming Ooze"] = {
82644,
94730,
},
["Elementium Dragonling"] = {
82645,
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
82660,
82662,
96326,
96330,
98957,
105401,
105408,
131040,
143781,
143782,
143783,
143784,
213686,
238988,
353236,
390213,
},
["Flame Imbued"] = {
82663,
413977,
},
["Heart of Ice"] = {
82665,
82667,
299818,
1247799,
},
["Bladed Shield Spike"] = {
82671,
},
["Teleport With Error"] = {
82674,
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
82691,
91264,
96197,
96369,
113724,
136511,
140376,
140384,
221701,
258406,
321329,
},
["Hurl Dynamite"] = {
82698,
},
["Water Bomb"] = {
82699,
82700,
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
136824,
192304,
192305,
200682,
200715,
200901,
200902,
200906,
200911,
203955,
203963,
211127,
295919,
296393,
300498,
300499,
376129,
381708,
394938,
404584,
420610,
1323050,
},
["Twilight Strafe"] = {
82725,
82743,
},
["Twilight Strafe Master"] = {
82727,
},
["Twilight Flame Breath"] = {
82730,
85349,
},
["Twilight Flame Breath Aura"] = {
82740,
85350,
},
["Twilight Flame Breath Timer"] = {
82741,
},
["Branded Tongue"] = {
82744,
},
["Glaciate"] = {
82746,
92548,
388316,
388379,
388381,
388459,
391804,
1247798,
},
["The Axe of Earthly Sundering"] = {
82747,
},
["Serum of Torment"] = {
82750,
93585,
277111,
},
["Hydro Lance"] = {
82752,
125988,
},
["Ritual of Bloodletting"] = {
82753,
93587,
},
["Vicious Leeches"] = {
82754,
},
["Summon Vicious Leeches"] = {
82757,
},
["Twilight Flame Breath Timer, Short"] = {
82758,
},
["Mixture of Harnessed Rage"] = {
82759,
},
["Leviathan Jump"] = {
82761,
},
["Infectious Plague"] = {
82768,
82769,
},
["Flight Start Trigger"] = {
82770,
},
["Deepholm - Stormstone Visual"] = {
82771,
82780,
},
["Frozen"] = {
82772,
125234,
129091,
129092,
129148,
149939,
150464,
150465,
150466,
151107,
154817,
165266,
174050,
174955,
184641,
184799,
187776,
196314,
200354,
202037,
219812,
222538,
236666,
241392,
245530,
251709,
283375,
295807,
298018,
305781,
335952,
353116,
374005,
374118,
374886,
374986,
375659,
384390,
390532,
400554,
440579,
466571,
1244439,
1259638,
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
82779,
93807,
93808,
},
["Flame Torrent"] = {
82777,
88558,
100794,
100795,
},
["Reverse Cast Ride Vehicle, Seat 2"] = {
82778,
106617,
319954,
},
["Recover the Fallen: Loot FX"] = {
82781,
},
["Feeling Funny"] = {
82783,
},
["Power Drinker"] = {
82784,
},
["Rubbery"] = {
82785,
},
["Naz'jar's Beam 01"] = {
82787,
},
["Clever Plant Disguise"] = {
82788,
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
["Forked Fire-Shot"] = {
82794,
277113,
},
["Very Badly Burned"] = {
82795,
},
["Scytheclaw"] = {
82796,
},
["Leaping Bite"] = {
82797,
98701,
248471,
},
["Wide-Eyed"] = {
82798,
},
["Potent Murloc Pheromone"] = {
82799,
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
82808,
},
["Anduin in Throne Room"] = {
82809,
},
["Wild Spore"] = {
82810,
},
["Corrupted Dreams"] = {
82811,
},
["Burning Spite"] = {
82813,
},
["Wind-devil Escort Credit"] = {
82814,
},
["Icy Reprisal"] = {
82817,
},
["Face Away From Current Target"] = {
82818,
},
["Face Away From Me"] = {
82819,
},
["Invisibility Field"] = {
82820,
84348,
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
["Call Lightning Impact"] = {
82827,
},
["Choking Dust"] = {
82829,
192799,
192800,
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
124802,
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
["Ride Rocket Rescue Balloon"] = {
82842,
},
["Uldum Lightning Storm Cloud (Large)"] = {
82843,
},
["Toxic Shot"] = {
82844,
},
["The Axe of Earthly Sundering: Axe Return"] = {
82845,
},
["Visions of Agamaggon"] = {
82846,
},
["Cosmetic - Target Impact Emote - Point (Animation Only)"] = {
82849,
},
["Flaming Fixate"] = {
82850,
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
82857,
87645,
87647,
87650,
87653,
},
["Inferno Rush"] = {
82859,
82860,
88579,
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
83852,
},
["Summon Anduin's Gryphon"] = {
82870,
},
["Caustic Slime Targeting"] = {
82871,
},
["Summon Stickbone Berserker: Missile"] = {
82875,
},
["Rift Barrage"] = {
82878,
},
["Chimaeron Melee Attacks"] = {
82879,
},
["Shadowflame State"] = {
82880,
},
["Break"] = {
82881,
434651,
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
["Caustic Slime Missile"] = {
82913,
},
["Festering Blood"] = {
82914,
},
["Teleport 2"] = {
82916,
},
["Respect for the Fallen: Loot FX - Delgren the Purifier"] = {
82917,
},
["Sprayed Corruption"] = {
82919,
},
["Bombardment"] = {
82921,
106729,
106866,
106885,
119512,
119798,
129612,
147088,
147122,
147131,
147132,
147133,
147135,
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
171879,
180282,
180285,
180358,
180359,
184281,
197786,
197787,
197788,
229283,
229285,
229286,
229287,
229288,
229290,
229291,
235077,
235078,
240230,
249666,
249667,
249668,
249671,
251624,
254996,
262521,
262548,
269144,
284724,
284726,
327757,
327760,
327763,
327764,
327789,
355167,
355173,
356200,
378880,
386875,
404443,
405804,
412251,
430222,
430228,
1288342,
1288347,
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
["Caustic Slime"] = {
82935,
244838,
244849,
301352,
301393,
301406,
301869,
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
["Spirit of Agamaggan"] = {
82971,
},
["Electric Blast"] = {
82973,
289153,
460847,
460863,
460873,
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
["Ride Tentacle"] = {
82996,
83040,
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
["Diseased Weapon"] = {
83011,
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
["Ride Vehicle (Kraken vs Neptulon) HORDE"] = {
83039,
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
83051,
83790,
124065,
420115,
420119,
420120,
420129,
420131,
420133,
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
["Slimy Skin"] = {
83088,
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
83099,
89666,
89667,
89668,
89690,
96698,
105342,
105343,
109180,
116569,
123489,
156498,
156501,
156505,
156507,
156509,
156733,
168391,
168466,
197209,
197568,
210689,
211466,
211499,
212943,
260073,
260074,
260075,
278205,
278206,
278207,
301502,
301503,
311249,
311250,
356703,
359032,
372142,
372839,
374873,
374875,
385313,
385314,
385316,
386178,
386179,
386180,
396282,
396284,
396289,
396290,
443471,
443472,
443473,
443498,
443503,
1249381,
1316412,
1316413,
1316415,
},
["Cancel Mod Aura Vision"] = {
83102,
85559,
131366,
},
["Latent Disease: Summon Plague Tangle"] = {
83105,
},
["Hand Grenade"] = {
83108,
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
["Bad Intentions"] = {
83113,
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
["Throw Land Mines"] = {
83122,
},
["Ozumat Globe Impact Periodic"] = {
83126,
},
["Shockwave Stalker Visual"] = {
83127,
},
["Shockwave Visual Periodic Summon Effect"] = {
83128,
},
["Shockwave Visual Periodic Summon Trigger"] = {
83129,
},
["Summon Shockwave Target N"] = {
83131,
},
["Summon Shockwave Target S"] = {
83132,
},
["Summon Shockwave Target E"] = {
83133,
},
["Summon Shockwave Target W"] = {
83134,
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
["Absorb Storms"] = {
83151,
},
["Forsaken Trooper (Female, Human 01)"] = {
83152,
},
["Swim Speed 65"] = {
83159,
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
83446,
84512,
84616,
188212,
},
["Mystic Trap"] = {
83171,
83644,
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
83175,
177586,
177958,
248724,
250247,
260619,
262090,
265543,
292042,
310175,
330722,
365210,
423472,
431003,
460523,
1223432,
1303864,
},
["Place Dithers' Drum"] = {
83176,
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
120217,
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
["Diemetradon Howl"] = {
83367,
224933,
},
["Throw Visual"] = {
83371,
},
["Earth Totem"] = {
83373,
120218,
},
["Water Totem"] = {
83374,
97499,
120214,
},
["Air Totem"] = {
83375,
120219,
443880,
},
["Seat 3"] = {
83376,
236860,
},
["Force Cast Seat 3"] = {
83377,
},
["Seat 4"] = {
83379,
236861,
},
["Force Cast Seat 4"] = {
83380,
},
["Steam Vent"] = {
83382,
83383,
92399,
92401,
147865,
147866,
153160,
222091,
222092,
293602,
393751,
393752,
393997,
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
["Entangling Grasp"] = {
83463,
159068,
169632,
169635,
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
["Lashing Winds"] = {
83472,
83498,
375569,
},
["Cyclone Aggro"] = {
83475,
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
306740,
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
["Glass Hide"] = {
83497,
},
["Swirling Winds"] = {
83500,
160948,
167203,
296389,
328576,
359592,
},
["Eternal Flame"] = {
83503,
156322,
187053,
187054,
461432,
},
["Blight of Ozumat"] = {
83506,
83518,
83525,
83561,
83585,
83607,
83608,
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
129534,
},
["Freeing Slave"] = {
83522,
},
["Doomweed Haze"] = {
83523,
},
["Summon Blight of Ozumat"] = {
83524,
83606,
},
["Sparkling Sands"] = {
83567,
},
["[DND] Falling"] = {
83569,
},
["Blight Concoction"] = {
83573,
83575,
},
["Acidic Adhesive"] = {
83574,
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
428852,
1233239,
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
["Earthen Ascension"] = {
83593,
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
210339,
210345,
233296,
233297,
233298,
357170,
361029,
393828,
},
["Throw Land Mines Summon"] = {
83602,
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
392388,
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
["Electro-Strike"] = {
83624,
83625,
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
473995,
},
["Spider Slay Kill Credit"] = {
83642,
},
["Slippery Suds"] = {
83643,
83645,
274507,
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
117219,
141104,
},
["Summon Burning Spirits"] = {
83656,
},
["Hellgaze"] = {
83657,
},
["Summon Temple Finale Camera"] = {
83659,
},
["Draconic Evocation"] = {
83660,
},
["Test Missile"] = {
83663,
271430,
271432,
},
["Koristrasza's Breath"] = {
83664,
},
["Kte Add Visual"] = {
83665,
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
["Flamelash"] = {
83690,
170080,
171084,
470207,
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
["Trogg Crate"] = {
83699,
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
83707,
83855,
143767,
294480,
294482,
372201,
372202,
372203,
395184,
405708,
},
["Anduin Interrogation"] = {
83708,
},
["Earth Crack"] = {
83714,
83736,
84175,
153600,
153632,
153636,
153637,
},
["Plague Bomb"] = {
83716,
266459,
266926,
266948,
266953,
267648,
277542,
277553,
328489,
328498,
328501,
332310,
332330,
341408,
357608,
},
["Fiery Wings"] = {
83729,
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
["Toxic Blow Dart"] = {
83780,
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
["Airbolt"] = {
83791,
83822,
},
["Fill a Bag of Verlok Miracle-grow"] = {
83792,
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
301888,
392530,
},
["Gargoyle Spit Aura"] = {
83800,
},
["Poolstool"] = {
83803,
},
["Trapcap"] = {
83804,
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
83824,
165314,
165346,
240634,
240636,
240653,
240688,
374238,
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
["Place Basilisk Meat"] = {
83851,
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
369674,
},
["Sea Pup Trigger"] = {
83865,
},
["Idle 1.25 sec - Explode"] = {
83880,
83881,
},
["Disrupt Gate"] = {
83883,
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
["Release Diseased Mutant Bush Chicken"] = {
83902,
},
["Bush Chicken Explosion!"] = {
83903,
},
["Ettin's Mouth"] = {
83907,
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
["Brain Spike"] = {
83915,
},
["Eavesdropping Credit"] = {
83916,
},
["Shuriken Toss"] = {
83918,
114014,
193411,
193412,
1269343,
1269680,
},
["Free Webbed Victim"] = {
83919,
83921,
83927,
},
["Throw Bananas"] = {
83920,
},
["Grog-soaked Blade"] = {
83930,
},
["Summon Squawky Jr."] = {
83932,
},
["Place Earthen Ring Banner"] = {
83934,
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
["Shadow Wrapped"] = {
83952,
},
["For Great Justice"] = {
83953,
118483,
},
["Superheated Breath"] = {
83956,
},
["Dancing Flames"] = {
83957,
83962,
84106,
120348,
149975,
149980,
150529,
217603,
217607,
246654,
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
["Lime Juice"] = {
83983,
},
["Skystrider Exhaust Flames"] = {
83984,
},
["Blight Spray"] = {
83985,
83986,
88945,
88946,
89440,
89441,
96365,
96366,
192613,
192614,
248956,
255226,
261748,
268652,
282163,
282167,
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
["Ride Gargoyle"] = {
84006,
},
["Forcecast Ride Gargoyle"] = {
84007,
},
["Elementium Grapple Line Break"] = {
84008,
},
["Release Ebon Gargoyle"] = {
84009,
},
["Doomhowl"] = {
84012,
84992,
},
["Unholy Darkness"] = {
84013,
},
["Unholy Smite"] = {
84014,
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
1252192,
1252516,
1252517,
1252527,
},
["Air Shield"] = {
84018,
},
["Generic Quest Invisibility 13"] = {
84020,
},
["Rise!"] = {
84022,
113143,
113144,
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
["Twilight Shield"] = {
84052,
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
["Paralytic Venom"] = {
84125,
88876,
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
1253053,
},
["Irradiation Gun"] = {
84148,
},
["Toxic Residue"] = {
84150,
305245,
305720,
371002,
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
356684,
364858,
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
["Summon Depleted Totem"] = {
84169,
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
["Deck of Trades"] = {
84193,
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
84212,
},
["The Reckoning: Summon Camera"] = {
84211,
},
["Gnome Ingenuity"] = {
84213,
194543,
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
["Fel Spores"] = {
84245,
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
407284,
407285,
},
["The Reckoning: Cancel Phase and Teleport"] = {
84257,
},
["The Reckoning: Summon Your Doppelganger"] = {
84258,
},
["Crawling Claw"] = {
84263,
92137,
},
["Powder Keg"] = {
84265,
196318,
196321,
196322,
205236,
205237,
205238,
205239,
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
["Ride Bunny - Seat 2"] = {
84275,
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
["Slice of the Scourge"] = {
84282,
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
450716,
453207,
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
["Soaking Wet"] = {
84305,
},
["Soaking"] = {
84306,
},
["Dark Resurrection"] = {
84307,
332697,
332830,
333031,
1252852,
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
["Ride Vehicle - Seat 4"] = {
84319,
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
147422,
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
["Felform"] = {
84331,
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
["Ride Vehicle - Seat 5"] = {
84336,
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
84340,
84409,
},
["Eject Self"] = {
84341,
},
["Loot-A-Rang"] = {
84342,
140736,
225762,
},
["Relationship Ray"] = {
84343,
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
399025,
452448,
452451,
},
["Summon Gold Pile"] = {
84369,
},
["Zeppy Cosmetic"] = {
84371,
},
["Crackling Flames"] = {
84372,
128880,
219832,
},
["Summon Drum & Flames"] = {
84373,
},
["Holy Thurible"] = {
84375,
},
["Water Explosion"] = {
84376,
90524,
100598,
226848,
268989,
271568,
385293,
400990,
464509,
},
["Uther's Blessing: Area Aura"] = {
84377,
},
["Uther's Blessing"] = {
84378,
85752,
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
84425,
94548,
},
["Felbreath"] = {
84426,
84466,
},
["Heat-Treated Spinning Lure"] = {
84430,
95244,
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
["Felbreath Effect"] = {
84443,
},
["Bloody Explosion (Green) (World)"] = {
84444,
},
["Crystalline Barrier"] = {
84445,
},
["Create Shaft of the Stars"] = {
84446,
},
["Lash to the Mash"] = {
84447,
},
["Searing Breath"] = {
84448,
99384,
196621,
305978,
313973,
316704,
316875,
369799,
371017,
402048,
402049,
402050,
402051,
407393,
412556,
417312,
418680,
},
["Summon Provincial Minuteman 1 (Pet)"] = {
84452,
},
["General Trigger 1 on Rocks"] = {
84453,
},
["Bloodwash"] = {
84454,
90946,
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
323071,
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
["Pebble"] = {
84492,
243631,
},
["Crystalline Surge"] = {
84493,
},
["General Trigger 4 to Current Target"] = {
84494,
},
["Feltaint"] = {
84497,
84498,
},
["The Depravity of the Forsaken: Summon Val'kyr 2"] = {
84503,
},
["Forcecast Trapcap"] = {
84508,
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
84514,
84516,
84517,
},
["Thunder Crash"] = {
84521,
84522,
188644,
},
["[DND] Immune"] = {
84523,
},
["The Depravity of the Forsaken: Force Phase"] = {
84525,
},
["Electric Instability"] = {
84526,
84527,
84529,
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
269267,
270596,
278615,
278982,
278989,
284459,
1237886,
},
["Static Cling"] = {
84545,
87618,
87619,
171094,
171098,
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
394391,
394406,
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
142212,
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
["Phase-Twist"] = {
84568,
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
405113,
405125,
462817,
462820,
465947,
465948,
465949,
},
["Deflecting Winds"] = {
84589,
},
["[DND] Branching Death"] = {
84592,
},
["Storm Surge"] = {
84596,
84603,
88055,
88056,
136498,
275336,
404238,
427518,
447996,
456045,
456046,
456047,
456048,
456049,
},
["Rocked"] = {
84597,
141200,
141201,
397705,
},
["Twister"] = {
84598,
131682,
131683,
131684,
131693,
131694,
154663,
263255,
263758,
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
["Waterbolt Volley"] = {
84618,
84623,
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
84644,
86367,
1286760,
1286762,
1286763,
1286769,
1286788,
1286949,
1287414,
},
["Wind Chill"] = {
84645,
239549,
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
["Ride Vehicle - Seat 1 - From Generic Reverse Cast"] = {
84683,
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
111544,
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
84708,
86464,
},
["Toxic Potion"] = {
84713,
114873,
},
["Beach Head Control"] = {
84719,
84720,
},
["Twist Phase"] = {
84737,
84838,
},
["Blue Glow Base"] = {
84744,
},
["Staff to Watcher Beam Backup"] = {
84750,
},
["Fossilized Raptor"] = {
84751,
90619,
},
["Fossilized Hatchling"] = {
84752,
89693,
},
["Quest Invisibility 10"] = {
84753,
348617,
},
["Ride Tol Barad Vehicle"] = {
84754,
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
["Paralytic Blow Dart"] = {
84799,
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
184927,
},
["Dismantle"] = {
84832,
207777,
359282,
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
84850,
200084,
},
["Dark Pool"] = {
84853,
},
["Hungering Shadows"] = {
84856,
84859,
103021,
103023,
},
["Stone Splinter"] = {
84857,
},
["Artillery Barrage"] = {
84858,
84864,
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
177876,
177877,
177878,
177879,
177880,
177881,
177882,
177900,
246110,
269089,
269090,
269091,
269092,
285929,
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
["Golden Bolt"] = {
84869,
},
["Start Quest: Master Sergeant Zaren"] = {
84870,
},
["Wallow"] = {
84873,
},
["Generic Quest Invisibility 1 (Vehicle)"] = {
84877,
},
["Proto Beam"] = {
84878,
},
["Haywire"] = {
84881,
139324,
139325,
246185,
246897,
246965,
254391,
296080,
301491,
303540,
331927,
331933,
463331,
466093,
467542,
472990,
1216193,
1216194,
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
["Darkmaul"] = {
84887,
84888,
354358,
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
390220,
1244030,
1247378,
1255821,
1270443,
1270475,
1277016,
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
84911,
84913,
},
["Lava Plume"] = {
84912,
166516,
166518,
166519,
},
["Liquid Ice"] = {
84914,
84915,
84917,
},
["Cryogenic Aura"] = {
84918,
},
["Seat 03"] = {
84920,
84921,
90794,
90795,
91660,
91661,
},
["Shu'halo Artifacts"] = {
84925,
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
84952,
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
["Call of Sky"] = {
84956,
90750,
90755,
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
84963,
111341,
200439,
202527,
204239,
207028,
219697,
},
["Rayne's Seed"] = {
84964,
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
87742,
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
236457,
255809,
298705,
301180,
301190,
301428,
302036,
305085,
309840,
309841,
309842,
315626,
315637,
322893,
388569,
415041,
441257,
1254359,
1285641,
1285646,
1285779,
},
["Call of Victory"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Call of Dominance"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
},
["Call of Conquest"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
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
["Gathered Storms"] = {
84982,
84983,
84986,
84987,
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
["Raid Marker 1"] = {
84996,
},
["Raid Marker 2"] = {
84997,
},
["Raid Marker 3"] = {
84998,
},
["Raid Marker 4"] = {
84999,
},
["Raid Marker 5"] = {
85000,
},
["Wolfsbane Oil"] = {
85003,
},
["Surge of Conquest"] = {
85011,
85022,
92216,
92220,
92221,
99717,
99718,
99748,
99749,
102439,
102440,
105135,
105136,
126707,
126708,
182059,
182060,
182068,
182072,
190026,
190028,
},
["Initialize Event"] = {
85012,
},
["Surge of Dominance"] = {
85013,
85024,
85027,
92218,
92219,
99719,
99720,
99742,
99743,
102435,
102436,
105137,
105138,
126705,
126706,
182057,
182058,
182067,
182070,
190027,
190030,
},
["Surge of Victory"] = {
85014,
85032,
85034,
92217,
99721,
99722,
99746,
99747,
102432,
102433,
105139,
105140,
126700,
126702,
182062,
182063,
182069,
182071,
190025,
190029,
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
85040,
221694,
},
["Grand Crusader"] = {
85043,
85416,
},
["Harrison's Rope Beam"] = {
85051,
},
["Thunderbrew's Hard Ale Grow"] = {
85070,
},
["Woven Shadows"] = {
85072,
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
["Howling Gale"] = {
85084,
85085,
85086,
85136,
85137,
85158,
85159,
129963,
129964,
217966,
217967,
217968,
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
["Death Cultist Disguise"] = {
85141,
},
["Summon Watcher Mount Bunny MAIN"] = {
85142,
},
["Gather Liquid Sample"] = {
85144,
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
["Watcher Ride Bunny"] = {
85160,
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
["Shock Defense"] = {
85170,
86611,
86613,
86614,
86618,
86630,
86635,
94490,
96042,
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
["Cold Flames"] = {
85174,
},
["Godfrey Kill Credit"] = {
85177,
},
["Summon Ramkahen Infantry 1"] = {
85180,
},
["Forge Sparks"] = {
85185,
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
["Light of Dawn"] = {
85222,
185984,
210376,
295710,
295712,
295736,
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
["Fetid Breath"] = {
85234,
183051,
397401,
},
["Corpse Rot"] = {
85236,
331651,
},
["Blink Impact"] = {
85237,
},
["Dust Explosion"] = {
85238,
94026,
120296,
133874,
138970,
165427,
283759,
298776,
327169,
393856,
440704,
},
["Summon Dust Bunny 00"] = {
85239,
},
["Summon Chattering Swarm"] = {
85243,
},
["Worgen Taint"] = {
85244,
98531,
98532,
},
["Pygmy"] = {
85246,
},
["Magic Burst Impact"] = {
85249,
134651,
},
["Bury Blade"] = {
85252,
},
["Rotten Stench"] = {
85253,
85254,
},
["Templar's Verdict"] = {
85256,
138165,
138169,
192218,
213842,
224266,
267346,
283585,
339538,
383302,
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
["Shadra's Venom"] = {
85278,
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
["Ride Watcher - Foot Seat"] = {
85286,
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
["Trial of the Crypt"] = {
85308,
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
["Harrison's Rope Beam 01"] = {
85316,
94020,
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
389588,
421526,
421579,
1287924,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Forcecast Summon Lirastrasza"] = {
85324,
},
["Landro's Gift Box Surprise"] = {
85325,
},
["Ping Watcher Mount"] = {
85326,
},
["Destroy Thresh'jin's Body"] = {
85327,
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
91722,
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
["Planting Ruby Seed"] = {
85389,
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
85401,
221093,
221269,
221270,
286541,
421315,
421316,
423610,
423614,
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
85471,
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
["Duskwing's Flare"] = {
85431,
},
["Duskwing's Flare Visual"] = {
85432,
},
["Tombkeeper's Curse"] = {
85434,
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
311145,
},
["Artillery Flare"] = {
85478,
85481,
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
85499,
1227878,
},
["Uldum Mercenary Kit"] = {
85500,
},
["Vermillion Flame Breath Timer"] = {
85501,
},
["Vermillion Flame Breath Aura"] = {
85502,
},
["Vermillion Flame Breath"] = {
85503,
},
["Vermillion Strafe"] = {
85505,
85506,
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
85524,
280844,
416272,
},
["Lordaeron's Call"] = {
85525,
},
["Shape Portal"] = {
85528,
85529,
},
["Portal to Stormwind Visual"] = {
85530,
},
["Prefight Visual: North"] = {
85532,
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
["Spectre Blast"] = {
85536,
},
["Prefight Visual: West"] = {
85537,
},
["Prefight Visual: East"] = {
85538,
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
["Summon Smothering Overgrowth"] = {
85551,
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
["Shifted Reality"] = {
85564,
291411,
},
["Summon Baron's Cannon Bunny"] = {
85565,
},
["Deafening Winds"] = {
85573,
89136,
93166,
},
["Shadow Mending"] = {
85575,
85577,
176516,
205099,
205100,
207166,
},
["Withering Winds"] = {
85576,
89137,
93168,
},
["Chilling Winds"] = {
85578,
89135,
93163,
198348,
198484,
326787,
326788,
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
["Summon Argent Lightwell"] = {
85590,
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
312633,
455905,
455906,
459194,
1254706,
1266210,
1266212,
1266223,
1271228,
1271229,
1271233,
1271234,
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
["Gidwin's Hearthstone"] = {
85609,
},
["Fiona's Left Hand Rope"] = {
85610,
},
["Fiona's Right Hand Rope"] = {
85611,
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
["Alchemy Tarot"] = {
85621,
85857,
85858,
85859,
85860,
},
["Yance's Special Burger"] = {
85624,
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
["Lightblast"] = {
85634,
},
["Vex'tul's Strength"] = {
85635,
},
["Earth Spirit's Repose"] = {
85636,
},
["Companion Periodic Heal"] = {
85642,
},
["Shadowed Spear"] = {
85644,
85645,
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
["Umbral Flames"] = {
85664,
85679,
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
["Word of Glory"] = {
85673,
150631,
280098,
315921,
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
["Summon Infernal Dummy"] = {
85686,
},
["Agro Protectors Aura"] = {
85688,
},
["Fox's Cunning"] = {
85690,
},
["Commune With Spirits"] = {
85695,
85707,
85708,
85781,
85782,
85783,
140251,
},
["Sapphire Sight"] = {
85697,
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
["Blessed by Fire"] = {
85709,
},
["Blessed by Air"] = {
85711,
},
["Blessed by Earth"] = {
85712,
},
["Firebloom"] = {
85717,
85718,
99017,
166489,
166490,
166491,
166492,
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
189635,
},
["Attack Signal"] = {
85720,
},
["Popping Corn"] = {
85723,
85724,
85729,
},
["Unarmed Smash"] = {
85732,
},
["Foul Juice"] = {
85733,
},
["Pumpkin Smash"] = {
85735,
},
["Rotten to the Core"] = {
85737,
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
85765,
},
["TAD Tractor Beam"] = {
85771,
},
["Ride TAD"] = {
85772,
},
["Goblin Barrage"] = {
85773,
85774,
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
["Wail of Agony"] = {
85780,
},
["Summon Heth'Jatar"] = {
85784,
},
["Runescroll of Fortitude II"] = {
85785,
},
["Soul Corruptor"] = {
85788,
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
85792,
318349,
1218617,
1218619,
1218620,
1317484,
1317487,
1317490,
1317491,
1317564,
},
["Create Scout's Journal"] = {
85796,
},
["Create Broken Spectacles"] = {
85798,
},
["Phased Burn"] = {
85799,
},
["DPS Caster Crit Damage Bonus"] = {
85801,
},
["Selfless Healer"] = {
85804,
114250,
128863,
216777,
469434,
469435,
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
85853,
140521,
140522,
175816,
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
["Troglodyte Smash"] = {
85867,
},
["Silverpine Finale Master Summon Script"] = {
85872,
85955,
},
["Flow of Gratitude"] = {
85873,
},
["Sparking Console With Smoke"] = {
85875,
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
["Deathblade Rocket Barrage"] = {
85915,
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
86013,
86014,
88518,
},
["Up to the Citadel: Cho'gall's Backhand"] = {
86032,
},
["Hand of Gul'dan"] = {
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
["Unleash Earth"] = {
86042,
99708,
},
["Volcanic Deck"] = {
86043,
},
["Deep Breath"] = {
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
["Wandering Shadows"] = {
86064,
86065,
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
["Decontamination"] = {
86106,
},
["Ice Patch"] = {
86107,
86111,
86122,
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
355776,
356030,
356634,
358867,
368867,
383606,
404574,
421833,
421860,
421862,
449502,
1216653,
1219095,
1219488,
1231763,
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
["Plague Animus"] = {
86137,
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
["Slicing Gale"] = {
86182,
239432,
},
["Tornados"] = {
86189,
},
["Summon Tornados"] = {
86192,
},
["A Fiery Reunion: Initiate Goldmine Channel at Magmatooth"] = {
86201,
},
["Soothing Breeze"] = {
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
["Twilight Zone"] = {
86210,
86214,
93553,
},
["Hurricane Deck"] = {
86217,
},
["Twilight Extinction"] = {
86226,
86227,
87945,
},
["Earthquake Deck"] = {
86229,
},
["Stalking"] = {
86237,
206676,
285632,
417023,
},
["Tsunami Deck"] = {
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
["Orbs of the Stars"] = {
86263,
},
["Activate Teleport Beacon"] = {
86264,
},
["Maximus Shoot"] = {
86265,
87021,
},
["Cyclone Shield"] = {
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
["Storm's Edge"] = {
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
86305,
103766,
},
["Gather Strength"] = {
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
["Presence of Hakkar"] = {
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
86412,
86413,
},
["Leper Gnome Zombie Anim"] = {
86414,
},
["Twilight Protection Buff"] = {
86415,
},
["Deconstructing"] = {
86416,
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
["Fusion Core Trample"] = {
86422,
},
["Gnaws to Bait Beam Ping"] = {
86423,
},
["Billy Goat Blast"] = {
86425,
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
["Wind Storm"] = {
86453,
86454,
86455,
136577,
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
["The Elementium Axe"] = {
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
["Fabulous Flames"] = {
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
["Water of Life"] = {
86499,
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
["Crimson Glare"] = {
86572,
},
["Shake off Crocs"] = {
86573,
},
["Shroom Stomp"] = {
86574,
},
["Fungal Strike"] = {
86575,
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
["Phased Armor"] = {
86583,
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
86622,
86631,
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
86639,
86651,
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
["SOTS Targeting"] = {
86632,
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
["Origami Slime"] = {
86644,
89211,
},
["Origami Rock"] = {
86645,
89201,
},
["Origami Beetle"] = {
86646,
89187,
89188,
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
["Ancient Guardian"] = {
86657,
97978,
97980,
},
["SOTS Summon"] = {
86658,
},
["Guardian of Ancient Kings"] = {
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
["Light of the Ancient Kings"] = {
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
["The Baron's Cannon - Parachute Periodic (South to Baba's)"] = {
86686,
},
["The Baron's Cannon - Force Cast Fall Aura (South To Baba's)"] = {
86687,
},
["Ancient Crusader"] = {
86701,
86703,
},
["Ancient Fury"] = {
86704,
405316,
406172,
},
["Power Sweep"] = {
86709,
},
["Twilight Strike"] = {
86713,
203112,
},
["TDDC 2: Channel to Deathwing"] = {
86714,
},
["Supremacy of the Storm"] = {
86715,
86930,
87328,
87518,
87521,
87553,
413191,
},
["Drake's Bane"] = {
86717,
},
["TDDC 2: Weather"] = {
86723,
},
["Upheaved Earth"] = {
86725,
},
["Wildly Stabbing"] = {
86726,
86727,
},
["Soul Tear"] = {
86728,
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
["Read King's Proclamation"] = {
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
["Seeping Quicksilver"] = {
86785,
},
["Quicksilver Corruption"] = {
86790,
},
["Cosmetic - Nature Beam State Base"] = {
86794,
},
["Crystalline Missiles"] = {
86798,
86799,
},
["Wild Energy"] = {
86800,
136738,
232017,
232020,
232021,
232023,
389007,
1225834,
},
["Wild Energy Passive"] = {
86801,
},
["Magnetic Attraction"] = {
86804,
},
["Repulsion Field"] = {
86806,
166892,
},
["Ride Horde Hauler"] = {
86807,
},
["Boiling Effusion"] = {
86808,
},
["Igniting"] = {
86809,
123729,
255010,
255053,
256870,
284805,
284808,
284810,
285455,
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
["Spell Ward"] = {
86817,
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
["Impending Doooooom!"] = {
86830,
86838,
86851,
},
["[DND] Cloned Cultist - 02 - Visual Appearance"] = {
86831,
},
["Devouring Flames"] = {
86832,
86833,
86840,
86844,
90944,
90945,
90949,
90950,
},
["Arrest Cultist"] = {
86839,
87355,
},
["Experimental Burrow"] = {
86842,
},
["Ping All Actors 00"] = {
86843,
},
["Shadow Eruption"] = {
86845,
86846,
86849,
170181,
179155,
317782,
317783,
373513,
413012,
413059,
457446,
457448,
1226917,
1226918,
1226919,
1244599,
1244600,
1315574,
1315575,
1315576,
},
["Inscription of Unbreakable Quartz"] = {
86847,
},
["Master Ping All Actors"] = {
86848,
},
["Cosmetic Green Cloud"] = {
86853,
},
["Greater Inscription of Unbreakable Quartz"] = {
86854,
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
218934,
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
301161,
301658,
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
361757,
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
389120,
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
1315312,
1315317,
1315318,
1315319,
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
["Fire Portal Controller"] = {
86873,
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
["Inscription of Charged Lodestone"] = {
86898,
},
["Greater Inscription of Charged Lodestone"] = {
86899,
},
["Inscription of Jagged Stone"] = {
86900,
},
["Greater Inscription of Jagged Stone"] = {
86901,
},
["Inscription of Shattered Crystal"] = {
86906,
86909,
},
["Greater Inscription of Shattered Crystal"] = {
86907,
},
["[DND] Arrest Cultist Credit Aura"] = {
86910,
},
["Unstable Grounding Field"] = {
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
["Read Journal"] = {
86939,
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
["Storm Rune Beam AA"] = {
86981,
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
["Ritual of Portals"] = {
86986,
87149,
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
87020,
},
["Cauterized"] = {
87024,
280583,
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
87034,
353245,
353252,
353256,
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
87470,
87472,
88239,
91020,
159475,
190201,
190203,
190204,
1243575,
1243596,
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
["Summon Spiderlings"] = {
87084,
155215,
227307,
257498,
339540,
394918,
394920,
},
["Goblin Trike"] = {
87090,
},
["Goblin Turbo-Trike"] = {
87091,
},
["Fusion Speed"] = {
87094,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
