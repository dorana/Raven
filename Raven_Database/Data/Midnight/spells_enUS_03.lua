local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Bite!"] = {
43948,
322503,
333412,
},
["Lurch!"] = {
43949,
55743,
322779,
342745,
},
["Retch!"] = {
43950,
43953,
43954,
48318,
51230,
323158,
323160,
},
["Bonegrinder"] = {
43951,
43952,
377098,
377101,
377103,
},
["Fresh Barbfish Bait"] = {
43955,
},
["Root Aura"] = {
43956,
},
["You're Infected!"] = {
43958,
},
["Summon Amani'shi Hatcher"] = {
43962,
45340,
},
["Wretched!"] = {
43963,
},
["You're a...!"] = {
43964,
43966,
43967,
43968,
},
["Feathered Charm"] = {
43969,
},
["Infect!"] = {
43974,
48953,
322500,
333394,
},
["Switch View"] = {
43975,
43980,
},
["Vrykul Harpoon Gun"] = {
43976,
43977,
44216,
44217,
},
["Steelfeather Quest Credit"] = {
43984,
},
["Fiery Harpoon"] = {
43986,
43990,
44213,
44214,
49727,
49728,
49756,
},
["Conjure Refreshment Table"] = {
43987,
120053,
120054,
120055,
120056,
167145,
309495,
309497,
309499,
309500,
309501,
459085,
1284108,
},
["Brewfest Setup Crew - Goblin"] = {
43992,
},
["Death by Voodoo Gnome"] = {
43995,
98275,
138941,
},
["Fiery Lance"] = {
43997,
43998,
44282,
44283,
},
["Headless Horseman - Maniacal Laugh, Maniacal, other, Delayed 17"] = {
44000,
},
["Increased Spell Penetration 35"] = {
44001,
},
["Using Vrykul Harpoon Gun"] = {
44002,
},
["Brewfest Reveler - Goblin - Male"] = {
44003,
},
["Brewfest Reveler - Goblin - Female"] = {
44004,
},
["Boosters"] = {
44009,
49700,
150433,
315642,
316042,
},
["Starcatcher"] = {
44010,
},
["Ball Lands"] = {
44013,
},
["Ball Bounces"] = {
44014,
},
["Get Ball"] = {
44015,
},
["Has Pumpkin Head"] = {
44016,
},
["Northsea Force Reaction"] = {
44017,
},
["Pirate Disguise"] = {
44018,
},
["Has Ball"] = {
44021,
},
["Throw Tracking"] = {
44022,
},
["Throw Short Pass"] = {
44023,
},
["Long Pass"] = {
44024,
},
["Throw Targeting (visual)"] = {
44025,
},
["Remove Targeting Mob"] = {
44026,
},
["Throw Long Pass"] = {
44027,
},
["Throw Targeting"] = {
44028,
},
["Return to the Spirit Realm"] = {
44035,
},
["Tremendous Fortitude"] = {
44055,
55915,
55917,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Hotfix Me 010"] = {
44056,
},
["Hotfix Me 001"] = {
44057,
},
["Hotfix Me 002"] = {
44058,
},
["Hotfix Me 003"] = {
44059,
},
["Player Farm - Tutorial Complete Criteria Fix"] = {
44060,
},
["Hotfix Me 005"] = {
44061,
},
["Hotfix Me 006"] = {
44062,
},
["Hotfix Me 007"] = {
44063,
},
["Hotfix Me 008"] = {
44064,
},
["Hotfix Me 009"] = {
44065,
},
["Relay Race - Has Portable Keg"] = {
44066,
},
["Supplier Mark"] = {
44067,
},
["Base Camp Mark"] = {
44068,
},
["See Supplier Mark"] = {
44069,
},
["See Base Camp Mark"] = {
44070,
},
["Teleport: Zul'Aman Instance"] = {
44080,
},
["Return Rift"] = {
44082,
},
["X"] = {
44084,
},
["Y"] = {
44085,
},
["Z"] = {
44086,
},
["MapID"] = {
44087,
},
["Teleport: Set Return Rift"] = {
44088,
},
["Portal Effect: Ironforge"] = {
44089,
},
["Vrykul Harpoon QC"] = {
44091,
44092,
44093,
44095,
44126,
44127,
44128,
44129,
},
["Brewfest Reveler - Drunk Dwarf"] = {
44094,
},
["Brewfest Reveler - Drunk Goblin"] = {
44096,
},
["\"Well Fed\""] = {
44097,
44098,
44099,
44100,
44101,
44102,
44104,
44105,
44106,
65365,
69559,
},
["Brewfest Drink"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
},
["Summon Sister's Destination"] = {
44108,
},
["Placing Alliance Banner"] = {
44117,
},
["Enchant Bracer - Template"] = {
44119,
},
["Fists of Arcane Fury"] = {
44120,
},
["Chakra Drain"] = {
44121,
},
["Lesser Cosmic Essence"] = {
44122,
},
["Greater Cosmic Essence"] = {
44123,
},
["Alliance Domination"] = {
44124,
},
["Archway"] = {
44125,
},
["Earth Elemental Totem"] = {
44130,
73903,
},
["Drain Power"] = {
44131,
44132,
52884,
54314,
54315,
59354,
59355,
272149,
272186,
272312,
272445,
1241720,
1270267,
},
["Rocket Launch"] = {
44137,
44138,
46187,
46188,
46567,
53305,
53306,
71590,
71591,
71786,
135240,
},
["Harpoon Surfing"] = {
44140,
},
["Flaming State"] = {
44143,
},
["Ride Harpoon"] = {
44145,
44149,
44162,
44165,
44215,
44247,
},
["Fire"] = {
44146,
103795,
142950,
151467,
155860,
169011,
177849,
181568,
181569,
186242,
198744,
203648,
219835,
227600,
247451,
255781,
255782,
261845,
262993,
268332,
269441,
271926,
274548,
287493,
290631,
297914,
304483,
305353,
319497,
324283,
350641,
389118,
394527,
394531,
394532,
424439,
424440,
428597,
440928,
441018,
454734,
463244,
1216265,
1226014,
1226017,
1239503,
1247683,
1256136,
1306242,
},
["Flaming Reflection"] = {
44147,
44148,
},
["Turbo-Charged Flying Machine"] = {
44151,
44157,
},
["Charm Stone Giant"] = {
44152,
},
["Flying Machine"] = {
44153,
44155,
401638,
415693,
415766,
},
["Pring Master"] = {
44156,
},
["Set Reflection ID"] = {
44160,
},
["Summon Reflection Mirror"] = {
44161,
},
["Refreshment"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57285,
57287,
57289,
57292,
57324,
57326,
57328,
57331,
57333,
57335,
57338,
57341,
57343,
57344,
57354,
57355,
57357,
57359,
57362,
57364,
57366,
57370,
57372,
57398,
58067,
58467,
58477,
58503,
58648,
59227,
61828,
62351,
64354,
66622,
84353,
92726,
92738,
92798,
92801,
92804,
95197,
104261,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124238,
124239,
124240,
124241,
124242,
124243,
124244,
124245,
124246,
124247,
124248,
124249,
124250,
125073,
125074,
125103,
125105,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148727,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160828,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174061,
174072,
174073,
174074,
174075,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
192006,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
225619,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296197,
296200,
296201,
296453,
297042,
297043,
297044,
297045,
297050,
299529,
299932,
299933,
302119,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
382421,
382422,
383202,
398453,
403012,
426000,
427522,
428639,
428654,
428657,
454087,
454093,
454095,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
457303,
461815,
467270,
473166,
1217216,
1219187,
1227060,
1232068,
1232070,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232920,
1232921,
1232925,
1232926,
1232927,
1232928,
1259662,
1269305,
1280485,
1283374,
1305158,
},
["Ride Harpoon Visual"] = {
44167,
},
["Harpoon Mark"] = {
44179,
},
["Jack-o'-Lanterned!"] = {
44185,
44212,
},
["Gossip NPC Appearance - All, Brewfest"] = {
44186,
},
["Harpoon Volley"] = {
44187,
},
["Harpoon Toss"] = {
44188,
296770,
},
["Holiday Buff Template"] = {
44193,
},
["Mole Machine Retreat"] = {
44204,
},
["Mole Machine Retreat Effect"] = {
44210,
},
["Gravity Lapse - Center Teleport"] = {
44218,
},
["Gjalerbron Prisoner Soul Relay"] = {
44229,
},
["Summon Large Jack-o'-Lantern"] = {
44231,
},
["Clear Flight"] = {
44232,
},
["Power Feedback"] = {
44233,
47109,
},
["Headless Horseman Climax - Head Visual (other)"] = {
44241,
},
["Loot Large Jack-o'-Lantern"] = {
44242,
},
["Has Large Jack-o'-Lantern LOOT"] = {
44245,
},
["Has LOOTED Large Jack-o'-Lantern"] = {
44246,
},
["Rope Swing Primer"] = {
44248,
},
["Rope Swing"] = {
44249,
169310,
},
["Breathing Tube"] = {
44250,
44258,
44270,
50002,
50003,
},
["Gravity Lapse Beam Visual Periodic"] = {
44251,
},
["Buoy"] = {
44253,
208890,
281247,
},
["Headless Horseman - Summon Large Jack-o'-Lantern, Missile"] = {
44255,
},
["Diving Helm Ping"] = {
44259,
44260,
},
["Sleeping Giants: Awakening Rod Effect"] = {
44261,
},
["Brewfest - Create Ram Racing Crop"] = {
44262,
},
["Arcane Sphere Passive"] = {
44263,
105216,
},
["Arcane Sphere"] = {
44264,
90698,
170352,
170354,
170355,
},
["Summon Arcane Sphere"] = {
44265,
90700,
105240,
},
["High Explosive Sheep"] = {
44276,
44279,
},
["Taxi to Explorers' League"] = {
44280,
},
["Rope"] = {
44284,
69701,
69702,
72687,
167927,
167928,
171135,
171935,
208176,
247028,
248882,
250704,
252051,
255794,
259499,
272766,
278172,
285021,
285029,
285031,
301627,
301633,
421490,
421492,
464516,
1233231,
1256548,
1256572,
},
["Improved Entangling Roots"] = {
44293,
},
["Improved Shocks"] = {
44295,
},
["Improved Psychic Scream"] = {
44297,
196699,
},
["Improved Shadow Word: Death"] = {
44298,
},
["Improved Grounding Totem"] = {
44299,
},
["Improved Crusader Strike"] = {
44300,
383254,
},
["Reduced Blink GCD"] = {
44301,
},
["Reduced Spam Nuke Cast Time"] = {
44302,
},
["Dog Sled"] = {
44303,
},
["Dog Sled Rope Primer"] = {
44304,
},
["You're a ...! (Effects2)"] = {
44305,
},
["Summoning Dog Sled Worg"] = {
44306,
},
["Mush!"] = {
44307,
},
["Dog Sled Rope"] = {
44308,
},
["Control Dog Sled"] = {
44309,
},
["Quest - LAB - Generic Short Range Flavor Ping"] = {
44310,
},
["Head of the Horseman Invisible"] = {
44312,
},
["Ravaging Bite"] = {
44313,
},
["Fel Explosion"] = {
44314,
158260,
179623,
179662,
180432,
182290,
189075,
191101,
192342,
197222,
200600,
226018,
226491,
229330,
233542,
237742,
239580,
240120,
241295,
250268,
250899,
386609,
1216572,
1289665,
},
["Can't Hold Your Brew"] = {
44315,
},
["Merciless Nether Drake"] = {
44317,
44744,
},
["Mana Rage"] = {
44320,
44321,
204337,
},
["Summon Pure Energy"] = {
44322,
46154,
46159,
},
["Hawk Hunting"] = {
44323,
44325,
44327,
44407,
44408,
44412,
44419,
44420,
50019,
},
["Jump"] = {
44324,
47018,
71809,
71811,
72431,
81973,
81976,
81982,
82929,
86215,
86859,
101083,
101517,
101527,
101528,
102337,
107214,
109070,
116572,
143448,
143942,
143950,
143952,
148845,
148878,
148879,
148880,
148882,
148887,
149418,
149419,
154052,
164103,
168479,
178262,
198211,
203329,
213699,
213701,
218584,
220985,
238661,
238662,
246042,
248225,
267058,
267059,
267380,
268761,
268767,
268775,
268777,
285736,
296887,
296888,
297198,
297199,
297200,
297210,
300476,
300486,
305089,
320664,
320958,
326590,
338712,
347550,
348277,
348517,
348530,
370165,
370333,
372020,
386569,
392299,
392300,
397493,
397500,
399748,
405378,
405474,
425692,
427316,
427933,
427934,
427945,
427963,
427975,
427976,
429198,
429281,
429282,
430573,
431613,
431862,
433234,
441302,
443079,
449881,
457187,
1238166,
1238859,
1241151,
1243092,
1282099,
1290318,
1290320,
1310154,
1311657,
},
["Pure Energy Passive"] = {
44326,
},
["Energy Feedback"] = {
44328,
44335,
44339,
},
["Fel Crystal Dummy"] = {
44329,
},
["Excelsior Sit"] = {
44330,
},
["Loose Rocks"] = {
44331,
},
["Brewfest Reveler - Dwarf - Male"] = {
44337,
},
["Brewfest Reveler - Dwarf - Female"] = {
44338,
},
["Energy Bolt"] = {
44342,
},
["Arcane State"] = {
44347,
},
["Random Rush Periodic"] = {
44350,
},
["Kyle Radue Taxi"] = {
44351,
},
["Fel Crystal Visual"] = {
44355,
},
["Dismount Ram - Quest"] = {
44358,
},
["Quiver of a Thousand Feathers"] = {
44359,
},
["Racing Crop Aura"] = {
44360,
},
["Face Me!"] = {
44361,
},
["Face StringID - Facing Bunny"] = {
44362,
225923,
},
["Feeding Rock Falcon"] = {
44363,
},
["Rock Falcon Primer"] = {
44364,
},
["Howling Fjord - Quest - Predator Dummy - LAB"] = {
44365,
},
["Howling Fjord - Quest - Predator Dummy Periodic"] = {
44366,
},
["Predator Pursuit Dummy"] = {
44367,
},
["Brewfest - Daily - Relay Race Accept - QUEST - DND"] = {
44368,
},
["Pint-Sized Pink Pachyderm"] = {
44369,
},
["Pink Elekk Call"] = {
44370,
},
["Brewfest - Create Ram Racing Crop (self)"] = {
44371,
},
["Brewfest Setup Crew - Dwarf"] = {
44372,
},
["Fel Crystal Cosmetic"] = {
44374,
},
["Whelpling Influence"] = {
44375,
},
["Drop Flare"] = {
44381,
},
["Fire Cannon Blast"] = {
44382,
},
["Storm Giant Warning Aura"] = {
44385,
},
["Storm Giant Warning Sound"] = {
44386,
},
["Dragonflayer Ambush"] = {
44387,
},
["Field Repair Bot 110G"] = {
44389,
44391,
},
["Fireshot Explosion"] = {
44392,
},
["Energy Infusion"] = {
44406,
467068,
467098,
},
["Headless Horseman - Just Looted Water Barrel"] = {
44410,
},
["Cube Beam"] = {
44411,
},
["Blackout"] = {
44415,
46025,
86673,
86788,
86825,
91202,
109672,
118261,
134112,
213535,
219694,
286481,
287706,
319678,
319679,
},
["Scavenge"] = {
44422,
440549,
1239352,
1239394,
},
["Soar"] = {
44423,
50024,
50325,
54170,
56712,
98027,
99321,
100957,
266954,
267153,
283677,
342977,
344995,
367961,
369536,
373646,
381322,
381437,
381553,
393513,
423066,
430747,
430833,
441313,
1259709,
},
["Escape"] = {
44424,
144481,
144509,
174631,
234559,
244444,
246787,
279332,
320359,
373985,
397704,
399304,
400134,
423809,
428451,
428454,
428458,
432012,
1218691,
1248184,
1254830,
},
["Arcane Barrage"] = {
44425,
50273,
50804,
56397,
58456,
59248,
59381,
63934,
64599,
64607,
65799,
74374,
76589,
81013,
87845,
90550,
91622,
93661,
105328,
133123,
140539,
145437,
146761,
159338,
159339,
163151,
166604,
166617,
170365,
178023,
178024,
178025,
178026,
180739,
183108,
189358,
194548,
199751,
203767,
209106,
210478,
215999,
216901,
216903,
216904,
216906,
224564,
226731,
227662,
228700,
232673,
241128,
241241,
263163,
263578,
270542,
272449,
279546,
289984,
289985,
289986,
289987,
289998,
290000,
290001,
290007,
291318,
295676,
304049,
321529,
337437,
377324,
377325,
377326,
387300,
419165,
450499,
450500,
472785,
473222,
473223,
473226,
473230,
1239671,
1250934,
1250935,
1250936,
1250952,
1284060,
1284061,
1284062,
1284063,
},
["Zombie Explosion!"] = {
44426,
56528,
322781,
},
["Lunar Festival Cluster Credit Marker"] = {
44429,
},
["Lunar Festival Rocket Credit Marker"] = {
44430,
},
["Cube Ground State"] = {
44432,
},
["Summon Swabbin' Mops and Buckets"] = {
44433,
},
["Cube Explode"] = {
44434,
},
["Swabbin' Soap: Drunken Northsea Pirate Throws Bottle"] = {
44435,
},
["Egg Collected"] = {
44437,
},
["Shoveltusk Soup"] = {
44438,
},
["Pyroblast Clearcasting Driver"] = {
44448,
},
["Tasty Reef Fish"] = {
44454,
},
["The Way to His Heart...: Character Script Effect Reverse Cast"] = {
44455,
},
["The Way to His Heart...: Summon Attracted Reef Bull"] = {
44456,
},
["Hozzer Feeds"] = {
44458,
},
["True Love"] = {
44460,
228233,
},
["The Way to His Heart...: Cast Quest Complete on Master"] = {
44462,
},
["The Way to His Heart...: Quest Complete"] = {
44463,
},
["Iron Rune Construct"] = {
44464,
44465,
44553,
44554,
44564,
44565,
44602,
44603,
44685,
49984,
49985,
49986,
49988,
49989,
49990,
49991,
49992,
},
["Summon Nether Energy Cube (Ground)"] = {
44466,
},
["Recovery Diver's Potion"] = {
44467,
},
["Dust Cloud Ground Impact"] = {
44468,
283149,
427193,
},
["Queen Angerboda: Soul Beam"] = {
44473,
},
["Magic Dampening Field"] = {
44475,
456680,
},
["Glaive Throw"] = {
44478,
46028,
49481,
66456,
67034,
77743,
214162,
225945,
255423,
272037,
272038,
279721,
279722,
280460,
282853,
282854,
420746,
1215168,
},
["Seal of Wrath"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386901,
386905,
386911,
},
["Judgment of Wrath"] = {
44482,
45337,
46033,
},
["Mighty Health"] = {
44492,
},
["Rocket Jump"] = {
44498,
44608,
44626,
44687,
48030,
69070,
142512,
143312,
177632,
177633,
185366,
257764,
326799,
326804,
408034,
465996,
1216202,
1221050,
},
["Iron Rune Construct Credit 01"] = {
44499,
},
["Holiday - Brewfest - Daily - Relay Race - Create Tickets - DND"] = {
44501,
},
["Iron Rune Construct Flight Visual"] = {
44502,
},
["Wretched Fireball"] = {
44503,
},
["Wretched Frostbolt"] = {
44504,
},
["Drink Fel Infusion"] = {
44505,
},
["Gatherer"] = {
44506,
44507,
},
["Exceptional Versatility"] = {
44510,
74231,
74237,
},
["Spell School"] = {
44511,
},
["Create Dark Iron Ingots"] = {
44512,
},
["Greater Assault"] = {
44513,
44575,
60763,
},
["Summon Sunblade Imp"] = {
44517,
48320,
},
["Fel Armor"] = {
44520,
44977,
79954,
104938,
165735,
386124,
387846,
387847,
418611,
1257302,
},
["Preparation"] = {
44521,
1277933,
},
["Icebreaker"] = {
44524,
44525,
392950,
1285778,
},
["Hate Monster (Spar) (30 sec)"] = {
44526,
},
["Hate Monster (Spar Buddy) (30 sec)"] = {
44527,
},
["Greater Fortitude"] = {
44528,
},
["Wretched Stab"] = {
44533,
},
["Wretched Strike"] = {
44534,
},
["Fel Lightning"] = {
44536,
44537,
46048,
46049,
46478,
46479,
46480,
66528,
67888,
102361,
180262,
181266,
183271,
183272,
183273,
184436,
184439,
185127,
193738,
193739,
193740,
218338,
218940,
229121,
229122,
229359,
229360,
231526,
239953,
243233,
247439,
247442,
248700,
248769,
1214650,
},
["Dark Iron Alcohol"] = {
44540,
},
["Poached"] = {
44541,
},
["Eagle Swoop"] = {
44542,
44732,
97315,
},
["Fingers of Frost"] = {
44544,
112965,
126084,
},
["Deadly Embrace"] = {
44547,
},
["Collect Data"] = {
44550,
44610,
},
["Collect Data Credit"] = {
44551,
44611,
},
["Exceptional Intellect"] = {
44555,
},
["Bluff"] = {
44562,
44609,
},
["Bluff Quest Credit"] = {
44563,
44569,
},
["Fel Energy Cosmetic"] = {
44574,
},
["Lifeward"] = {
44576,
44578,
},
["Minor Power"] = {
44582,
},
["Greater Vitality"] = {
44584,
},
["Exceptional Armor"] = {
44588,
},
["Superior Dodge"] = {
44591,
74229,
},
["Exceptional Spellpower"] = {
44592,
44629,
},
["Scourgebane"] = {
44595,
1226491,
1239184,
1239197,
1239201,
1239205,
1259089,
},
["Inject Poison"] = {
44599,
46046,
237254,
},
["Injected Poison"] = {
44600,
46047,
},
["Brewfest - Relay Race - Intro - Assign Kill Credit"] = {
44601,
},
["Enchantment of Spell Haste"] = {
44604,
},
["Spell Haste"] = {
44605,
},
["Greater Blasting"] = {
44612,
},
["Icewalker"] = {
44615,
60623,
},
["Flight Control"] = {
44617,
44618,
44619,
44620,
44641,
44642,
},
["Giant Slayer"] = {
44621,
},
["Super Stats"] = {
44623,
44624,
114524,
},
["Armsman"] = {
44625,
},
["+4 All Stats"] = {
44627,
},
["Greater Savagery"] = {
44630,
},
["Exceptional Agility"] = {
44633,
},
["Greater Spellpower"] = {
44635,
62948,
},
["Reputation and Language"] = {
44643,
},
["Iron Rune Aura"] = {
44652,
44653,
},
["Elekk Dispersion Ray - Kill Credit"] = {
44654,
},
["Flying Reindeer"] = {
44655,
44824,
44825,
44827,
},
["Iron Dwarf Investigating"] = {
44656,
},
["Destroy All Spirits"] = {
44659,
},
["KalecgosTransform into Kalec"] = {
44670,
},
["Camera Shake (No Sound)"] = {
44681,
136286,
136289,
},
["Delicate Sound of Thunder Credit"] = {
44682,
},
["Lift Off"] = {
44686,
61516,
98737,
139021,
139022,
169803,
301177,
374763,
383363,
384752,
404191,
1227919,
},
["System Failure"] = {
44688,
44741,
},
["Relay Race Accept Hidden Debuff - DND"] = {
44689,
},
["Electrical Overload Primer"] = {
44735,
},
["Rocket Jump Effect"] = {
44737,
},
["Headless Horseman Shade Duration (DND)"] = {
44738,
},
["Place Kael's Standard"] = {
44740,
},
["Hallow's End Candy, Female (DND)"] = {
44742,
},
["Hallow's End Candy, Male (DND)"] = {
44743,
},
["Crystal Tractor"] = {
44749,
},
["Transform Visual (Large)"] = {
44750,
},
["Dragon Skull Test"] = {
44754,
},
["Snowflakes"] = {
44755,
},
["Camera Shake - Med"] = {
44762,
},
["Glove Reinforcements"] = {
44769,
44770,
},
["Vertex Color Yellow"] = {
44772,
284282,
},
["Vertex Dark Red"] = {
44773,
},
["Vertex Color Brown"] = {
44774,
},
["Summon Super Proto-Drake"] = {
44775,
},
["Death Lightning"] = {
44776,
},
["Silent But Deadly"] = {
44777,
},
["Isuldof's Prison"] = {
44778,
},
["Korf's Aura"] = {
44784,
},
["Fengir's Aura"] = {
44785,
},
["Rodin's Aura"] = {
44786,
},
["Rodin's Lightning Bolt (Head)"] = {
44787,
},
["Rodin's Lightning Bolt (Chest)"] = {
44788,
},
["Rodin's Lightning Bolt (L. Hand)"] = {
44789,
},
["Rodin's Lightning Bolt (Base)"] = {
44790,
},
["Rodin's Lightning Bolt (R. Hand)"] = {
44791,
},
["Call of the Kvaldir"] = {
44792,
},
["Chaotic Skyfire Diamond"] = {
44794,
},
["3% Increased Critical Effect"] = {
44797,
},
["Throw Ball"] = {
44798,
110557,
110558,
110559,
110576,
110577,
110579,
188393,
191266,
191274,
191278,
191317,
191429,
191430,
253418,
266135,
279690,
279691,
279693,
366940,
366950,
366951,
366953,
376310,
388323,
396322,
408121,
465265,
465274,
465277,
465301,
465306,
465308,
473390,
1276702,
1277120,
1277128,
},
["Demonic Visual"] = {
44800,
},
["Spectral Invisibility"] = {
44801,
},
["General Trigger 7 Cone"] = {
44804,
},
["Crazed Rage"] = {
44806,
44807,
},
["Green Crystal Beam"] = {
44808,
},
["Spectral Realm"] = {
44811,
44845,
44852,
46021,
},
["Consume Ram"] = {
44812,
},
["Eating"] = {
44813,
87351,
161715,
215357,
217242,
255474,
255477,
255481,
255778,
255779,
255859,
256394,
263160,
263834,
265362,
267585,
267840,
269655,
270678,
272045,
274636,
274639,
295751,
311325,
315112,
333793,
344208,
405450,
411802,
411803,
416237,
427853,
427856,
444653,
455289,
1309724,
},
["Frozen Heart of Isuldof"] = {
44814,
},
["Throw Bullet"] = {
44817,
},
["Catch Bullet"] = {
44818,
},
["Hate Monster (Spar Buddy) (>30% Health)"] = {
44819,
},
["Hate Monster (Spar) (<30%)"] = {
44820,
},
["Ball Bounces off Player"] = {
44821,
},
["Storm's Fury"] = {
44826,
55461,
55462,
56277,
76232,
88132,
95723,
204450,
255740,
449100,
},
["Auto Grow"] = {
44834,
62559,
77354,
139217,
179049,
},
["Maim Interrupt"] = {
44835,
},
["Tumbling"] = {
44848,
170942,
170947,
},
["Snowball Snag"] = {
44849,
},
["Auto Grow + Speed Boost"] = {
44850,
69020,
},
["Hasty Grow"] = {
44851,
},
["Out of Phase"] = {
44855,
},
["Bash'ir Phasing Device"] = {
44856,
},
["Snowball Spray"] = {
44857,
},
["Felblood Channel"] = {
44864,
46319,
65427,
},
["Spectral Blast"] = {
44866,
44869,
46648,
246442,
},
["Spectral Exhaustion"] = {
44867,
},
["Scryer Portal Master Beam"] = {
44868,
},
["Portal Effect: Sunwell Isle"] = {
44870,
},
["Sunwell Isle Mana Cell to Portal Beam"] = {
44871,
},
["Flame Ring"] = {
44873,
44874,
46842,
},
["Complete Raptor Capture"] = {
44875,
},
["Force Cast - Portal Effect: Sunwell Isle"] = {
44876,
},
["Living Flare Master"] = {
44877,
},
["Living Flare"] = {
44879,
},
["Living Flare Cosmetic"] = {
44880,
},
["Charm Ravager"] = {
44881,
},
["Razorthorn Ravager Charm State"] = {
44882,
},
["Encapsulate"] = {
44883,
45063,
45661,
45662,
45665,
},
["Summon Felblaze Pre-visual"] = {
44885,
46350,
},
["Storm's Fury Staff"] = {
44886,
},
["Rain"] = {
44933,
},
["Sunwell Portal Quests Flag"] = {
44934,
},
["Expose Razorthorn Root"] = {
44935,
},
["Quest - Fel Siphon Dummy"] = {
44936,
},
["Fel Siphon"] = {
44937,
133588,
212673,
217104,
220144,
240952,
1289901,
},
["Boulder Assault"] = {
44938,
44946,
44965,
44966,
58858,
},
["Cannon Assault"] = {
44939,
45008,
52541,
},
["[DNT] Lovely Fireworks"] = {
44940,
},
["Summon Razorthorn Root"] = {
44941,
},
["Place Pirate Flag"] = {
44942,
},
["Quest - Living Flare - Unstable"] = {
44943,
},
["Fel Flareup"] = {
44944,
},
["Vanishing Figure"] = {
44945,
},
["Quest - Living Flare - Credit"] = {
44947,
},
["Quest - Living Flare Detonator"] = {
44948,
},
["Whirlwind Off-Hand"] = {
44949,
199851,
347362,
385234,
},
["Green Winter Clothes"] = {
44950,
},
["Winter Boots"] = {
44953,
},
["Red Winter Clothes"] = {
44958,
},
["Soulbinder Beam"] = {
44963,
},
["Boulder Assault Fire"] = {
44967,
},
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["Heavy Knothide Armor Kit"] = {
44970,
},
["Legendary Bow Haste"] = {
44972,
},
["Activate Crystal Ward"] = {
44981,
},
["Broken Capacitor"] = {
44986,
},
["Capacitor Discharge"] = {
44993,
52494,
136668,
295168,
295169,
295170,
295182,
295183,
295225,
295226,
295228,
295229,
295396,
295397,
295398,
295399,
299102,
300606,
314684,
1215417,
},
["Self Repair"] = {
44994,
64383,
},
["Converting Sentry"] = {
44997,
},
["Self-Damage"] = {
44998,
},
["Summon Converted Sentry"] = {
44999,
},
["Repair Effect"] = {
45000,
},
["Ping Converted Sentry"] = {
45005,
},
["Converted Sentry Credit"] = {
45009,
},
["Ward Blast"] = {
45012,
45076,
},
["Big Gun Assault"] = {
45013,
},
["Capacitor Overload"] = {
45014,
},
["Holiday Drink"] = {
45019,
45020,
},
["Hot Apple Cider"] = {
45022,
},
["Fel Consumption"] = {
45023,
222958,
223056,
223064,
},
["Corrupting Strike"] = {
45029,
},
["Impale Emissary"] = {
45030,
},
["Curse of Boundless Agony"] = {
45032,
45034,
45050,
45083,
45084,
45085,
},
["Abyssal Transformation"] = {
45033,
},
["Create Snowflakes"] = {
45036,
},
["Legion Teleporter"] = {
45038,
418557,
},
["Battle Trance"] = {
45040,
148561,
213857,
213858,
280748,
342139,
1262232,
1262233,
1279777,
},
["Combat Insight"] = {
45041,
74002,
},
["Power Circle"] = {
45042,
45043,
},
["Limitless Power"] = {
45044,
},
["Big Cannon Assault Primer"] = {
45045,
},
["Flames of Doom"] = {
45046,
},
["Mad Alchemist's Potion"] = {
45051,
45061,
},
["Disdain"] = {
45053,
45354,
},
["Augment Pain"] = {
45054,
},
["HolidayRobot Faction Override"] = {
45056,
},
["Evasive Maneuvers"] = {
45057,
45058,
50240,
74160,
373549,
377067,
457533,
1251526,
},
["Vessel of the Naaru"] = {
45059,
45064,
},
["Felblaze Visual"] = {
45068,
},
["Summon Felblaze"] = {
45069,
},
["Sorlof's Booty"] = {
45070,
},
["Quest - Sunwell Daily - Dead Scar Bombing Run"] = {
45071,
},
["Arcane Charges"] = {
45072,
},
["Tiny Sporebat"] = {
45082,
},
["Exalted Shattered Sun Offensive Aura Effect"] = {
45086,
},
["Exalted Shattered Sun Offensive Aura"] = {
45087,
},
["Emissary of Hate Credit"] = {
45088,
},
["Emissary of Despair Credit"] = {
45089,
},
["Emissary of Dread Credit"] = {
45090,
},
["Faction, Spar"] = {
45091,
},
["Romantic Umbrella"] = {
45093,
},
["Romantic Picnic"] = {
45094,
45102,
45123,
},
["Leatherworker's Satchel"] = {
45100,
},
["Flaming Arrow"] = {
45101,
54381,
54897,
55417,
74944,
82708,
99058,
111700,
111717,
111761,
120512,
120524,
126304,
128913,
135650,
167230,
167699,
224682,
224683,
224684,
254374,
254734,
1225864,
1225865,
1226280,
1226281,
1226621,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Periodic"] = {
45103,
},
["Shadow Channelling"] = {
45104,
46757,
51733,
74036,
75129,
155802,
173746,
189202,
201032,
206888,
213984,
246434,
264838,
},
["Joust"] = {
45105,
},
["Showdown: Goc Kill Credit"] = {
45106,
},
["Orb of Murloc Control"] = {
45109,
},
["Greengill Slave Freed"] = {
45110,
},
["Quest - Sunwell Daily - Ship Bombing Run"] = {
45113,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Particle"] = {
45114,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Bag of Many Hides"] = {
45117,
},
["Holiday - Love is in the Air - Romantic Picnic Near Basket Check"] = {
45119,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Eat Visual"] = {
45120,
},
["Holiday - Love is in the Air - Romantic Picnic Drink Visual"] = {
45121,
},
["Looking for Love"] = {
45124,
61738,
},
["Rocket Chicken"] = {
45125,
45202,
45252,
45255,
},
["Dragon Kite"] = {
45127,
266210,
},
["Throw Paper Zeppelin"] = {
45129,
65349,
65351,
65357,
281169,
},
["Throw Paper Airplane Impact, Zeppelin"] = {
45130,
65350,
},
["Create Paper Airplane, Zeppelin"] = {
45131,
},
["Throw Paper Flying Machine"] = {
45133,
},
["Throw Paper Airplane Impact, Flying Machine"] = {
45134,
},
["Create Paper Airplane, Flying Machine"] = {
45135,
},
["Create Paper Airplane"] = {
45136,
},
["Cleanse Ata'mal Armament"] = {
45149,
},
["Meteor Slash"] = {
45150,
88942,
217949,
233484,
},
["[DNT] Firework"] = {
45152,
},
["Throw Firework"] = {
45153,
},
["Quest - Lose All Hit"] = {
45173,
},
["Golden Pig"] = {
45174,
},
["Silver Pig"] = {
45175,
},
["Cheated Death"] = {
45181,
},
["Cheating Death"] = {
45182,
},
["Dawnblade Attack"] = {
45187,
45188,
45189,
},
["Sample Ley Line Field"] = {
45191,
},
["Kite String"] = {
45192,
149049,
},
["Summon Dragonhawk"] = {
45193,
270965,
270967,
270968,
},
["Kite - Lightning Strike Kite Aura"] = {
45197,
},
["Clone Me!"] = {
45204,
126240,
188600,
282453,
321748,
352402,
434650,
1223732,
},
["Copy Offhand Weapon"] = {
45205,
},
["Copy Off-hand Weapon"] = {
45206,
149319,
216225,
},
["Upper Deck - Kite - Lightning Periodic Aura"] = {
45207,
},
["Summon Lightning Bunny"] = {
45208,
},
[".Kite - Lightning Strike Player"] = {
45209,
},
["Trigger 000 (If Summoned Only)"] = {
45211,
},
["Brutallus Death Cloud"] = {
45212,
},
["Lightning Stormcloud Visual"] = {
45213,
},
["Sunshatter"] = {
45215,
},
["Ritual of Power"] = {
45217,
45218,
},
["Door Beam"] = {
45221,
},
["Zul'Aman Object Visual"] = {
45222,
},
["Banging the Gong"] = {
45225,
45226,
},
["Abyssal Meteor Fall"] = {
45227,
},
["Pyrogenics"] = {
45230,
76158,
76159,
216259,
218637,
248757,
387095,
387096,
},
["Fireblast"] = {
45232,
60871,
92915,
93047,
193337,
194675,
318135,
},
["Focused Will"] = {
45242,
45243,
426401,
},
["Shadow Blades"] = {
45248,
121471,
245281,
245290,
246329,
246374,
253263,
253264,
253265,
255819,
255846,
255847,
255856,
255857,
255870,
255880,
255881,
255882,
255883,
255884,
255903,
255904,
255905,
255906,
255907,
257702,
258932,
273547,
279043,
},
["Kite -Sky  Lightning Strike Kite Aura"] = {
45251,
},
["Summon Sky Lightning Bunny"] = {
45253,
},
["Confounding Blow"] = {
45256,
216246,
216247,
216270,
218262,
},
["Karazhan - Chess - Kill Chest Bunny"] = {
45259,
},
["Karazhan - Chess - Force Player to Kill Bunny"] = {
45260,
},
["Shadow Image Visual"] = {
45263,
},
["Cleaver Bmrglbrm's Whale Dissection"] = {
45264,
},
["Static Disruption Visual"] = {
45265,
61914,
},
["Rocket Bot"] = {
45266,
407464,
},
["Rocket Bot Focus"] = {
45267,
407465,
},
["The King's Empty Conch"] = {
45274,
},
["Has Flaming Torch"] = {
45275,
},
["Torch Lands"] = {
45277,
},
["King Mrgl-Mrgl's Spare Suit"] = {
45278,
},
["Winterfin Tadpole Cage Opened - Player Cast"] = {
45279,
444096,
},
["Give Torch (without missile)"] = {
45280,
},
["Lightning Bolt Overload"] = {
45284,
214816,
290405,
290406,
429711,
},
["Chain Lightning Overload"] = {
45297,
218558,
290415,
290417,
429654,
},
["Borean Tundra - Valiance Keep Flavor - Queue Global Ping"] = {
45307,
},
["Anchor Here"] = {
45313,
178822,
1217871,
},
["Torch - Create Torch"] = {
45314,
},
["Surrender... Not!: Cancel Disguise Aura"] = {
45316,
},
["10% Durability Loss"] = {
45317,
},
["Fog of the Kualdir"] = {
45319,
},
["You're Re-infected!"] = {
45320,
},
["Returning Vrykul Artifact"] = {
45323,
},
["Imbue With Understanding"] = {
45324,
},
["Immobilized"] = {
45334,
394498,
},
["Heavy Tonk Armor"] = {
45335,
},
["Electrical Overload"] = {
45336,
52341,
52492,
59038,
78999,
391967,
394890,
},
["Inciter Trigger Threat Trigger"] = {
45339,
},
["Dark Flame Aura"] = {
45343,
47300,
},
["Winterfin Tadpole Cage Opened - Cage Cast"] = {
45344,
},
["Dark Flame"] = {
45345,
},
["Dark Touched"] = {
45347,
},
["Flame Touched"] = {
45348,
46080,
},
["Quest - Sunwell Daily - Ship Bombing Run Return"] = {
45353,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Inscription"] = {
45357,
45358,
45359,
45360,
45361,
45363,
86008,
90441,
110417,
113011,
158748,
195115,
264494,
264495,
},
["Empower"] = {
45366,
47257,
79330,
152917,
153990,
158638,
159290,
168280,
190668,
234794,
234931,
247918,
255420,
255439,
335362,
385756,
1228296,
1232521,
1242518,
},
["Spit Fire"] = {
45369,
376399,
390984,
392279,
},
["Lady Liadrin Transform"] = {
45372,
},
["Bloodberry"] = {
45373,
45374,
},
["Apprentice Scribe"] = {
45375,
},
["Journeyman Scribe"] = {
45376,
},
["Expert Scribe"] = {
45377,
},
["Artisan Scribe"] = {
45378,
},
["Master Scribe"] = {
45379,
},
["Grand Master Scribe"] = {
45380,
},
["Silver Quill"] = {
45381,
},
["Scroll of Stamina"] = {
45382,
},
["Festival Fire Breathing"] = {
45385,
},
["Demonic Vapor Spawn Trigger"] = {
45388,
},
["Demonic Vapor Beam Visual"] = {
45389,
},
["Ribbon Pole Dancer Check Aura"] = {
45390,
},
["Summon Demonic Vapor"] = {
45391,
45392,
},
["Blessed Weapon Coating"] = {
45395,
},
["Righteous Weapon Coating"] = {
45397,
},
["Demonic Vapor Trail Periodic"] = {
45399,
},
["Summon Blazing Dead"] = {
45400,
},
["Righteousness"] = {
45401,
},
["Demonic Vapor"] = {
45402,
46931,
},
["Blessedness"] = {
45403,
},
["Crush Under Foot"] = {
45404,
},
["Ribbon Pole Dancer Check"] = {
45405,
},
["Holiday - Midsummer, Ribbon Pole Periodic Visual"] = {
45406,
},
["Reveler - Applause/Cheer"] = {
45407,
},
["Reveler Response - Applause/Cheer"] = {
45409,
},
["Summon Demonic Vapor (Trail)"] = {
45410,
},
["Demonic Vapor Periodic"] = {
45411,
},
["Calculate Seismic Readings"] = {
45414,
},
["Blazing Dead Passive"] = {
45415,
},
["Feet of Flame"] = {
45416,
},
["Summer Flower Shower"] = {
45417,
},
["Fire Dancing"] = {
45418,
66212,
},
["Nerub'ar Web Wrap"] = {
45419,
},
["Ribbon Pole Fire Spiral Visual"] = {
45421,
},
["Summon Ribbon Pole Fire Spiral Visual"] = {
45422,
},
["Summon Brazier of Dancing Flames"] = {
45423,
},
["Brazier of Dancing Flames"] = {
45426,
},
["Brazier Dance"] = {
45427,
408393,
},
["Arcane Insight"] = {
45431,
293705,
},
["Light's Ward"] = {
45432,
},
["Stamp Out Bonfire"] = {
45437,
},
["Opening Arcane Prison"] = {
45441,
},
["Soul Flay"] = {
45442,
47106,
50319,
230367,
306225,
306228,
306311,
306315,
306319,
328414,
358079,
},
["Stamp Out Bonfire, Event"] = {
45443,
},
["Bonfire's Blessing"] = {
45444,
46366,
},
["Summon Arcane Prisoner"] = {
45446,
45448,
},
["Player Force-Cast Summon Arcane Prisoner"] = {
45447,
},
["Arcane Prisoner Rescue"] = {
45449,
},
["Warsong Flag"] = {
45450,
168531,
},
["Cosmetic Hearthstone"] = {
45451,
75128,
83889,
101188,
181040,
1220723,
},
["Arcane Prisoner Kill Credit"] = {
45456,
},
["Fireform"] = {
45457,
},
["Holiday - Midsummer, Stamp Out Bonfire, Quest Complete"] = {
45458,
},
["Fire Channel Visual"] = {
45461,
},
["Mage Hunter Channel"] = {
45465,
},
["Death Strike"] = {
45470,
49998,
53639,
71489,
196752,
278223,
282160,
282751,
283525,
283526,
290550,
295906,
},
["[PH] Holiday - Midsummer - Spike - Shake"] = {
45473,
},
["Ragefist's Torch"] = {
45474,
},
["[PH] Holiday - Midsummer - Spike - Summon"] = {
45475,
},
["[PH] Holiday - Midsummer - Defense"] = {
45476,
},
["Light's Salvation"] = {
45478,
},
["Light's Wrath"] = {
45479,
207946,
207947,
207948,
208011,
208039,
214858,
215795,
219016,
219017,
219070,
219088,
373178,
1256367,
1256368,
1256369,
1256370,
1256371,
},
["Light's Strength"] = {
45480,
},
["Sunwell Exalted Caster Neck"] = {
45481,
46569,
},
["Sunwell Exalted Melee Neck"] = {
45482,
},
["Sunwell Exalted Tank Neck"] = {
45483,
},
["Sunwell Exalted Healer Neck"] = {
45484,
},
["Grab Passenger"] = {
45485,
61178,
98869,
139012,
139715,
177133,
178405,
193710,
},
["Egg Burst"] = {
45490,
},
["Necrotic Purple Beam"] = {
45491,
47848,
145872,
},
["Web Beam"] = {
45497,
66325,
69887,
69986,
210550,
441891,
451034,
453981,
457711,
464226,
},
["Seaforium Depth Charge Explosion"] = {
45502,
},
["Planting Seaforium Depth Charge"] = {
45503,
},
["Free Kaskala Spirit"] = {
45504,
},
["Nerub'ar Sinkhole Credit (SW)"] = {
45505,
45506,
},
["Nerub'ar Sinkhole Credit (SE)"] = {
45507,
45508,
},
["Nerub'ar Sinkhole Credit (NW)"] = {
45509,
45510,
},
["Nerub'ar Sinkhole Credit (NE)"] = {
45511,
45512,
},
["Freed Warsong Warrior"] = {
45514,
},
["Nerub'ar Web Random Unit"] = {
45515,
45516,
45534,
45535,
},
["Commanding Shout"] = {
45517,
78823,
79733,
80983,
82061,
165750,
225998,
277466,
1295671,
},
["Dispel Freed Soldier Debuff"] = {
45522,
},
["Freed Soldier Debuff"] = {
45523,
},
["Freed Warsong Mage"] = {
45526,
},
["Freed Warsong Shaman"] = {
45527,
},
["Nerub'ar Infection"] = {
45530,
},
["Devouring Creep"] = {
45531,
},
["Freed Warsong Peon"] = {
45532,
},
["Complete Ancestor Ritual"] = {
45536,
},
["Cosmetic - Lightning Beam Channel"] = {
45537,
234430,
240106,
},
["Frostweave Bandage"] = {
45545,
},
["Heavy Frostweave Bandage"] = {
45546,
},
["Succulent Orca Stew"] = {
45547,
},
["Mammoth Meal"] = {
45549,
},
["Shoveltusk Steak"] = {
45550,
},
["Worm Delight"] = {
45551,
},
["Roasted Worg"] = {
45552,
},
["Rhino Dogs"] = {
45553,
},
["Great Feast"] = {
45554,
57301,
57337,
},
["Mega Mammoth Meal"] = {
45555,
},
["Tender Shoveltusk Steak"] = {
45556,
},
["Spiced Worm Burger"] = {
45557,
},
["Very Burnt Worg"] = {
45558,
},
["Mighty Rhino Dogs"] = {
45559,
},
["Smoked Rockfin"] = {
45560,
},
["Grilled Bonescale"] = {
45561,
},
["Sauteed Goby"] = {
45562,
},
["Grilled Sculpin"] = {
45563,
},
["Smoked Salmon"] = {
45564,
},
["Poached Nettlefish"] = {
45565,
},
["Pickled Fangtooth"] = {
45566,
},
["Poached Northern Sculpin"] = {
45567,
},
["Firecracker Salmon"] = {
45568,
},
["Baked Manta Ray"] = {
45569,
},
["Imperial Manta Steak"] = {
45570,
},
["Spicy Blue Nettlefish"] = {
45571,
},
["Magmoth Fire Totem"] = {
45575,
},
["Cosmetic - New Fire Beam Channel (Mouth)"] = {
45576,
},
["Spirit Shackle"] = {
45581,
105302,
105304,
},
["Fog of Corruption"] = {
45582,
45714,
45717,
45726,
45782,
46411,
},
["Throw Gnomish Grenade"] = {
45583,
},
["Strafe"] = {
45585,
45633,
45635,
86140,
86143,
86144,
149871,
149964,
149965,
195462,
195465,
195467,
195486,
195491,
195495,
331387,
331388,
366223,
366224,
366279,
375319,
375689,
375690,
375691,
375768,
376609,
395421,
395423,
398944,
398945,
399044,
399045,
406110,
406705,
406706,
406784,
411732,
411733,
419181,
419182,
423574,
423575,
423669,
423738,
423739,
423741,
424095,
424124,
},
["Trigger Top Strafe"] = {
45586,
86139,
92751,
},
["Web Bolt"] = {
45587,
45588,
431459,
431552,
431645,
434786,
443427,
449251,
449568,
451113,
457183,
457447,
458226,
},
["Ith'rix's Carapace"] = {
45593,
},
["Imperean's Primal"] = {
45594,
},
["Boiling Point: Churn On Health Range"] = {
45596,
},
["Boiling Point: Simmer On Health Range"] = {
45597,
},
["Boiling Point: Churn Kill Credit"] = {
45598,
},
["Boiling Point: Simmer Kill Credit"] = {
45599,
},
["Call of the Carpet"] = {
45600,
45601,
},
["Ride Carpet"] = {
45602,
45603,
},
["Cancel Call of the Carpet"] = {
45604,
},
["Vision of Air: Kill Credit"] = {
45605,
},
["Kaganishu's Fetish"] = {
45606,
},
["Kaganishu's Fetish Trigger"] = {
45607,
},
["Necropolis Beam"] = {
45609,
45612,
45613,
45615,
},
["Pollen"] = {
45610,
},
["Arcane Chains"] = {
45611,
},
["Shroud of the Scourge"] = {
45614,
},
["Detect Shrouded Player"] = {
45617,
},
["Trigger Middle Strafe"] = {
45622,
86138,
},
["Trigger Bottom Strafe"] = {
45623,
86136,
92750,
},
["Arcane Chains: Character Force Cast"] = {
45625,
},
["Arcane Chains: Summon Chained Mage Hunter"] = {
45626,
},
["Temple A Credit"] = {
45627,
},
["Temple B Credit"] = {
45628,
},
["Temple C Credit"] = {
45629,
},
["Arcane Chains: Chain Channel"] = {
45630,
},
["Cosmetic - Enslave Chains Self"] = {
45631,
},
["Enslaved Arcane Chains: Character Force Cast"] = {
45632,
},
["Neural Needle"] = {
45634,
},
["Mist of the Kvaldir"] = {
45636,
50203,
54119,
68085,
228967,
231190,
233887,
240172,
},
["Sea Mist"] = {
45637,
49907,
},
["Juggle Torch"] = {
45638,
},
["Sidestep"] = {
45639,
},
["Visions of Shadow"] = {
45640,
},
["Fire Bloom"] = {
45641,
45642,
},
["Cosmetic - Create Engineering Item"] = {
45643,
},
["Juggle Torch (Catch)"] = {
45644,
},
["Abduction: Quest Completion"] = {
45651,
},
["Place Sage Aeire's Totem"] = {
45653,
},
["Cauldron Purification"] = {
45655,
},
["Cauldron Purification (Periodic)"] = {
45656,
},
["Darkness of a Thousand Souls"] = {
45657,
46605,
238999,
239112,
239129,
239216,
243949,
},
["Call of the Mist"] = {
45658,
66308,
209154,
},
["Throw Torch OLD"] = {
45660,
},
["Plague Geyser"] = {
45663,
},
["Legion Lightning"] = {
45664,
191472,
},
["Torch Corpse"] = {
45667,
},
["Crafty's Ultra-Advanced Proto-Typical Shortening Blaster"] = {
45668,
51912,
},
["Juggle Torch (Catch, Quest)"] = {
45671,
},
["Shrunk"] = {
45672,
45675,
284168,
289574,
396234,
401074,
465157,
},
["Bigger!"] = {
45673,
45674,
1289455,
},
["Juggle Torch (Quest, Missed)"] = {
45676,
},
["Yellow"] = {
45677,
45678,
243762,
261137,
291527,
},
["Polymorph: Crafty Wobblesprocket"] = {
45683,
45684,
},
["Hah... : Magnataur On Death 2"] = {
45685,
},
["Hah... : Magnataur Kill Credit"] = {
45686,
},
["Juggle Torch (Quest, Missed, Explosion Visual)"] = {
45690,
},
["Hah... : Magnataur On Death 1"] = {
45691,
},
["Use Tuskarr Torch"] = {
45692,
},
["Torches Caught"] = {
45693,
},
["Captain Rumsey's Lager"] = {
45694,
45695,
},
["Give Torch (without missile, Quest)"] = {
45696,
},
["Truesilver Fishing Line"] = {
45697,
},
["Flames of Failure"] = {
45699,
},
["Rise of the Ancient Mariner"] = {
45700,
},
["Neural Needle Impact"] = {
45702,
},
["Call of the Ancient Mariner"] = {
45703,
},
["Naked Caravan Guard - Master Transform"] = {
45713,
},
["Torch Tossing Training"] = {
45716,
},
["Torch Tossing Training Success"] = {
45719,
46651,
},
["Has Training Torch"] = {
45722,
},
["Braziers Hit!"] = {
45724,
},
["Display Blood Globe"] = {
45727,
},
["Summon Ground Flower"] = {
45728,
},
["Throw Ground Flower"] = {
45729,
},
["Sharpened Fish Hook"] = {
45731,
},
["Arcane Chains: Chain Channel II"] = {
45735,
},
["Mootoo See"] = {
45736,
},
["Flame Dart"] = {
45737,
45740,
45741,
},
["Abduction: Quest Complete (Force Cast)"] = {
45739,
},
["Plant Warsong Banner"] = {
45742,
},
["Battle Supremacy"] = {
45743,
},
["It Was The Orcs, Honest!: Plant Banner Kill Credit"] = {
45744,
},
["Warsong Mini-gun"] = {
45745,
45747,
},
["Flame Dart Explosion"] = {
45746,
},
["Drop Warsong Land Mine"] = {
45749,
45751,
45752,
45753,
45754,
45755,
45756,
45757,
},
["Land Mine Barrier"] = {
45750,
},
["Warsong Orc Disguise"] = {
45759,
45760,
45762,
},
["Void Shatter"] = {
45765,
1246585,
1246731,
},
["Land Mine Detonation"] = {
45768,
},
["Sunwell Radiance"] = {
45769,
},
["Scourge Infection"] = {
45771,
46708,
},
["Shadow Infusion"] = {
45772,
71516,
92048,
92050,
170180,
184237,
271814,
308083,
440626,
1277554,
1293968,
1298490,
},
["Cosmetic - Divine Shield Blue"] = {
45775,
},
["Salrand's Beam"] = {
45777,
},
["Felfire Fission"] = {
45779,
},
["Throw Beryl Shield Detonator"] = {
45780,
},
["Summon Felfire Fiend"] = {
45781,
46464,
174750,
},
["Sinister Reflection Clone"] = {
45785,
},
["Chains of Anguish"] = {
45788,
332216,
332217,
332223,
332951,
365209,
365212,
365219,
365221,
365222,
366946,
366947,
369808,
},
["Summoning Test Spell"] = {
45789,
},
["Summon Beryl Detonator"] = {
45791,
},
["Juggle Torch (Other, Slow)"] = {
45792,
196714,
},
["Row Ship"] = {
45795,
},
["Beryl Shield Explosion"] = {
45796,
},
["Orange Radiation"] = {
45797,
45857,
},
["Custom 04 State"] = {
45798,
},
["Custom 05 State"] = {
45799,
},
["Custom 08 State"] = {
45800,
},
["Dead Soldier"] = {
45801,
},
["Summoned Aberration"] = {
45802,
},
["Custom Impact 06"] = {
45803,
},
["Custom Impact 07"] = {
45804,
},
["Release Aberration"] = {
45805,
45949,
},
["Juggle Torch (Other, Medium)"] = {
45806,
196716,
},
["Unlocking Scourge Cage"] = {
45807,
},
["Har'koa's Chains"] = {
45808,
51577,
51579,
1261793,
1261794,
1261795,
},
["Summon Salrand's Lockbox"] = {
45809,
},
["Cosmetic - Egg State"] = {
45814,
},
["Juggle Torch (Other, Fast)"] = {
45816,
196717,
},
["Plague Cauldron Beam"] = {
45820,
},
["Iceblood Warmaster"] = {
45822,
},
["Tower Point Warmaster"] = {
45823,
},
["West Frostwolf Warmaster"] = {
45824,
},
["Ring of Blue Flame"] = {
45825,
},
["East Frostwolf Warmaster"] = {
45826,
},
["Dun Baldar North Marshal"] = {
45828,
},
["Dun Baldar South Marshal"] = {
45829,
},
["Stonehearth Marshal"] = {
45830,
},
["Icewing Marshal"] = {
45831,
},
["Arcaneform"] = {
45832,
48019,
},
["Power of the Blue Flight"] = {
45833,
224119,
},
["Highmesa's Cleansing Seeds"] = {
45834,
},
["Bixie's Inhibiting Powder"] = {
45835,
},
["Summon Blue Drake"] = {
45836,
},
["Stop the Plague/There's Something...: Kill Credit"] = {
45837,
},
["Possess Drake Immune"] = {
45838,
},
["Vengeance of the Blue Flight"] = {
45839,
},
["Ride Helmsman's Ship (Captain)"] = {
45841,
},
["Imprisoned Sorcerer (Quest Invis)"] = {
45842,
},
["Imprisoned Sorcerer (Detect Quest Invis)"] = {
45844,
},
["Frost Channelling"] = {
45846,
75427,
110492,
117435,
176071,
192353,
194346,
258684,
374813,
384966,
1221449,
1303852,
},
["Shield of the Blue"] = {
45848,
47314,
},
["Camera Shake - Tremor"] = {
45849,
69235,
155371,
},
["Ghoul Summons"] = {
45850,
45861,
},
["Cosmetic - Dragon's Breath"] = {
45852,
389126,
},
["Survey Sinkholes"] = {
45853,
},
["Prisoner in Tow"] = {
45854,
},
["Gas Nova"] = {
45855,
},
["Breath: Haste"] = {
45856,
49725,
},
["Breath: Revitalize"] = {
45860,
},
["Cosmetic - Incinerate to Random Target"] = {
45863,
},
["Soul Missile"] = {
45864,
72585,
306872,
352700,
},
["Corrosion"] = {
45866,
70749,
70751,
202156,
313461,
406891,
406895,
406902,
406946,
407406,
407413,
407433,
407697,
407714,
407806,
419315,
419358,
434579,
439785,
},
["Talramas Soul Relay"] = {
45867,
},
["Periodic Random Lightning (20 yd, 1 sec)"] = {
45869,
386106,
},
["Arcane / Lightning Charge Power State"] = {
45870,
},
["Arcane / Lightning Charge Power State (0.1 scale)"] = {
45871,
},
["Mount Main State"] = {
45873,
},
["Mount Dismount"] = {
45874,
},
["Ride Kodo"] = {
45875,
},
["Stampede"] = {
45876,
45901,
46384,
46385,
55218,
55219,
55220,
55221,
59823,
81022,
121818,
130201,
131538,
149957,
150912,
150914,
150917,
150948,
151357,
151358,
151359,
151361,
155247,
155248,
155416,
155531,
165622,
165625,
165631,
165635,
178875,
193923,
193924,
201430,
201591,
201594,
201610,
201631,
229696,
229697,
229698,
234053,
234060,
234488,
234490,
234491,
234496,
263587,
263590,
340416,
362410,
362411,
373347,
383825,
395217,
458365,
458368,
458377,
458384,
458387,
463578,
463579,
463580,
463582,
1250068,
1254944,
1258344,
1258345,
1262010,
1262064,
1262090,
1288472,
1288476,
1301392,
1301395,
},
["Deliver Kodo"] = {
45877,
},
["Really Evil Twin"] = {
45878,
},
["Amber Ledge to Beryl Point"] = {
45883,
},
["Summon Brutallus Death Cloud"] = {
45884,
},
["Scorchling"] = {
45887,
236884,
},
["Scorchling Focus"] = {
45888,
},
["Scorchling Blast"] = {
45889,
},
["Searing Scorchling"] = {
45890,
},
["Sinister Reflection Summon"] = {
45891,
},
["Sinister Reflection"] = {
45892,
330939,
332909,
333979,
339178,
366166,
},
["Sinister Reflection Class"] = {
45893,
},
["Extra Damage Debuff"] = {
45899,
},
["Blood Strike"] = {
45902,
52374,
52377,
59130,
60945,
61696,
220890,
},
["Torch Target Picker"] = {
45907,
},
["Shield of Suffering"] = {
45908,
50329,
},
["Warmage Drake Fireball"] = {
45913,
},
["Soul Sever"] = {
45917,
45918,
82215,
82219,
82220,
82255,
116278,
117337,
154803,
190485,
198703,
1286573,
1286617,
1286620,
1286628,
1286725,
1297885,
1307959,
1307967,
1308809,
1312630,
1312824,
1312825,
},
["Remove Carried Flags"] = {
45919,
},
["On Getry's Quest"] = {
45924,
},
["Ahune - Summoning Rhyme Aura"] = {
45926,
},
["Summon Friend"] = {
45927,
},
["Ahune - Summoning Rhyme Spell 1"] = {
45928,
},
["Ahune - Summoning Rhyme Spell 3"] = {
45929,
},
["Ahune - Summoning Rhyme Spell, make bonfire"] = {
45930,
},
["Open Gurgleboggle's Bauble"] = {
45932,
},
["Open Burblegobble's Bauble"] = {
45933,
},
["Dark Fiend"] = {
45934,
45936,
45943,
45944,
},
["Cosmetic - Chain Lightning (Impact - Self only)"] = {
45935,
},
["Ahune - Summoning Visual 1"] = {
45937,
},
["Ahune - Summoning Visual 1.5"] = {
45938,
},
["Summon Ahune's Loot"] = {
45939,
},
["Evanor's Prison Chains"] = {
45940,
},
["Summon Ahune's Loot Missile"] = {
45941,
},
["Summon Alluvius"] = {
45942,
},
["Ahune - Slippery Floor"] = {
45945,
},
["You Slipped!"] = {
45946,
},
["Slip"] = {
45947,
110207,
134535,
142752,
301217,
301227,
301611,
301612,
},
["Oil Coat"] = {
45948,
52561,
},
["Summon Minion 1"] = {
45951,
},
["Summon Minion 2"] = {
45952,
},
["Summon Minion 3"] = {
45953,
},
["Ahune's Shield"] = {
45954,
},
["Minion Despawn Control Aura"] = {
45955,
},
["Signal Alliance"] = {
45956,
45958,
},
["Escorting Alliance Deserter"] = {
45957,
45961,
45981,
},
["Astral Storm"] = {
45959,
},
["Nether Vapor Lightning"] = {
45960,
},
["Bloodspore Aura"] = {
45962,
},
["Call Alliance Deserter"] = {
45963,
45975,
},
["Find Opening Visual"] = {
45964,
},
["Ghostbusters Beam"] = {
45967,
},
["Plane Spot Taken -> Potential Advance Message"] = {
45968,
},
["Plane Spot Available -> Potential Message"] = {
45969,
},
["Plane Check for Available"] = {
45970,
},
["Ground Rockets"] = {
45971,
74284,
131000,
},
["Bomb Explosion"] = {
45972,
65779,
69370,
166680,
273209,
275558,
},
["Summon Steel Gate Flying Machine"] = {
45973,
},
["Open Portal"] = {
45976,
45977,
67864,
200596,
327154,
327625,
327626,
327627,
327628,
327629,
327630,
327631,
352404,
413969,
440131,
456358,
473417,
1239175,
1241170,
1247317,
1278761,
1293106,
},
["Summon Void Sentinel Summoner"] = {
45978,
},
["Elemental Beam"] = {
45979,
},
["Re-Cursive Transmatter Injection"] = {
45980,
},
["Summon Refugee Father"] = {
45982,
},
["Player Force Cast"] = {
45983,
46486,
},
["Warm Hands"] = {
45984,
},
["Flaming Touch"] = {
45985,
},
["Spore Roast"] = {
45986,
},
["Bloodspore Malaise"] = {
45987,
},
["Summon Void Sentinel"] = {
45988,
},
["Summon Void Sentinel Summoner Visual"] = {
45989,
},
["Collect Oil"] = {
45990,
},
["Summon Oil Collector"] = {
45991,
},
["Taxi - Amber Ledge to Beryl Point Platform"] = {
45992,
},
["Defendo Shot Beam"] = {
45993,
},
["Open Portal Periodic"] = {
45994,
},
["Bloodspore Ruination"] = {
45995,
45997,
46010,
},
["Darkness"] = {
45996,
46268,
46269,
109413,
116575,
117701,
137382,
137393,
138682,
138683,
138684,
184674,
184682,
196718,
203130,
203131,
209426,
228383,
232006,
232007,
288557,
307807,
309906,
311657,
312160,
320420,
336254,
339511,
340334,
347403,
348426,
360163,
360167,
361628,
397309,
397310,
397311,
398130,
398131,
398132,
444413,
457443,
457504,
462021,
1271537,
1271605,
1271606,
1271649,
1271809,
1276793,
1277239,
1279379,
1279380,
},
["Darkness Periodic"] = {
45998,
},
["Darkness Pre-effect"] = {
45999,
},
["Summon Dark Fiend"] = {
46000,
46001,
46002,
46003,
46004,
46005,
46006,
46007,
46263,
},
["Negative Energy"] = {
46008,
46285,
46289,
230329,
},
["Negative Energy Periodic"] = {
46009,
46284,
},
["Oil Coat (small)"] = {
46011,
},
["Bloodspore Poison"] = {
46012,
},
["Summon Lady Evanor"] = {
46013,
},
["Knocked Up"] = {
46014,
412473,
430865,
},
["Black Beam"] = {
46015,
46016,
72735,
},
["Summon Shake-n-Quake"] = {
46017,
},
["Teleport: Spectral Realm"] = {
46019,
},
["Teleport: Normal Realm"] = {
46020,
},
["Summon Fizzcrank Survivor"] = {
46022,
},
["The Ultrasonic Screwdriver"] = {
46023,
},
["Robot Reprogrammed Kill Credit"] = {
46027,
},
["Player Force Cast - 55-D Collect-a-tron"] = {
46032,
},
["Summon Reprogrammed 55-D Collect-a-tron"] = {
46034,
},
["Summon Berserker"] = {
46037,
46040,
},
["Summon Fury Mage"] = {
46038,
46039,
},
["Summon Blood Elves Periodic"] = {
46041,
},
["Summon Blood Elves Script"] = {
46050,
},
["Torch Toss (land)"] = {
46054,
},
["Increased Spell Penetration 43"] = {
46055,
},
["Player Force Cast - Defendo-tank 66D"] = {
46057,
},
["Summon Reprogrammed Defendo-tank 66D"] = {
46058,
},
["Increased Spell Penetration 40"] = {
46060,
},
["Player Force Cast - Scavenge-bot 004-A8"] = {
46062,
},
["Summon Reprogrammed Scavenge-bot 004-A8"] = {
46063,
},
["Amber Ledge to Coldarra"] = {
46064,
},
["Player Force Cast - Scavenge-bot 005-B6"] = {
46065,
},
["Summon Reprogrammed Scavenge-bot 005-B6"] = {
46066,
},
["Player Force Cast - Sentry Bot 57-K"] = {
46067,
},
["Summon Reprogrammed Sentry Bot 57-K"] = {
46068,
},
["Torch Tossing Training Failure"] = {
46070,
},
["Summon Void Spawn"] = {
46071,
},
["Place Wolf Bait"] = {
46072,
},
["Remove Torches"] = {
46074,
46084,
},
["Summon Wolf Droppings"] = {
46075,
},
["Archmage Evanor (Quest Invis)"] = {
46076,
},
["Shroud of the Death Cultist"] = {
46077,
},
["Righteous Vision"] = {
46078,
},
["Detect Archmage Evanor (Detect Quest Invis)"] = {
46079,
},
["Torch Catching Training Success"] = {
46081,
46654,
},
["Juggle Torch (Catch, Quest Accepted)"] = {
46083,
},
["Place Fake Fur"] = {
46085,
},
["Shadow Pulse Periodic"] = {
46086,
},
["Shadow Pulse"] = {
46087,
78649,
78650,
183173,
1231341,
},
["Summon Refugee Loner"] = {
46094,
},
["Spell Fury"] = {
46102,
},
["Midsummer - Ahune - Summon Minion, Lower"] = {
46103,
},
["Trapped!"] = {
46104,
121970,
125822,
125824,
218191,
276755,
356336,
356340,
378456,
389570,
431950,
441928,
1246301,
1246783,
1246979,
1248772,
1253155,
},
["Torch Toss (Shadow)"] = {
46105,
},
["Wonderheal XT68 Shades"] = {
46106,
},
["Justicebringer 3000 Specs"] = {
46107,
},
["Powerheal 9000 Lens"] = {
46108,
},
["Hyper-Magnified Moon Specs"] = {
46109,
},
["Primal-Attuned Goggles"] = {
46110,
},
["Annihilator Holo-Gogs"] = {
46111,
},
["Lightning Etched Specs"] = {
46112,
},
["Surestrike Goggles v3.0"] = {
46113,
},
["Mayhem Projection Goggles"] = {
46114,
},
["Hard Khorium Goggles"] = {
46115,
},
["Quad Deathblow X44 Goggles"] = {
46116,
},
["Torch Toss (Shadow), Fast"] = {
46117,
},
["Torch Toss (Shadow), Medium"] = {
46118,
},
["Blessing of D.E.H.T.A."] = {
46119,
},
["Torch Toss (Shadow), Slow"] = {
46120,
},
["Torch Toss (Shadow), Self"] = {
46121,
},
["Loop of Forged Power"] = {
46122,
},
["Ring of Flowing Life"] = {
46123,
},
["Hard Khorium Band"] = {
46124,
},
["Pendant of Sunfire"] = {
46125,
},
["Amulet of Flowing Life"] = {
46126,
},
["Hard Khorium Choker"] = {
46127,
},
["Sunfire Handwraps"] = {
46128,
},
["Hands of Eternal Light"] = {
46129,
},
["Sunfire Robe"] = {
46130,
},
["Robe of Eternal Light"] = {
46131,
},
["Leather Gauntlets of the Sun"] = {
46132,
},
["Fletcher's Gloves of the Phoenix"] = {
46133,
},
["Gloves of Immortal Dusk"] = {
46134,
},
["Sun-Drenched Scale Gloves"] = {
46135,
},
["Leather Chestguard of the Sun"] = {
46136,
},
["Embrace of the Phoenix"] = {
46137,
},
["Carapace of Sun and Shadow"] = {
46138,
},
["Sun-Drenched Scale Chestguard"] = {
46139,
},
["Sunblessed Gauntlets"] = {
46140,
},
["Hard Khorium Battlefists"] = {
46141,
},
["Sunblessed Breastplate"] = {
46142,
},
["Summon Minion Missile, Minion 2"] = {
46143,
},
["Hard Khorium Battleplate"] = {
46144,
},
["Cold Slap"] = {
46145,
46198,
},
["[PH] Ahune  Spanky Hands"] = {
46146,
},
["Karen Eats"] = {
46147,
},
["Energy Bolt Periodic"] = {
46156,
},
["D.E.H.T.A. Igniter"] = {
46157,
46158,
},
["Summon Pilot's Insignia"] = {
46166,
},
["Planning for the Future: Create Snowfall Glade Pup Cover"] = {
46167,
},
["Pet Biscuit"] = {
46168,
},
["Scuttle Wrecked Flying Machine"] = {
46171,
},
["Summon Minion Missile, Higher"] = {
46176,
},
["Open All Portals"] = {
46177,
},
["Transform Visual Missile"] = {
46178,
46208,
},
["Unstable Living Flare Cosmetic"] = {
46196,
},
["X-51 Nether-Rocket"] = {
46197,
},
["X-51 Nether-Rocket X-TREME"] = {
46199,
},
["Mammoth Calf Credit"] = {
46200,
},
["Smash Mammoth Trap"] = {
46201,
},
["Goblin Weather Machine"] = {
46203,
},
["Transform Visual Missile Periodic"] = {
46205,
},
["Upper Deck - Rocket Mount"] = {
46206,
},
["Summon Entropius"] = {
46217,
},
["Burning Destruction"] = {
46218,
47287,
},
["Animal Blood"] = {
46221,
46222,
},
["Entropius Cosmetic Spawn"] = {
46223,
},
["TempSmite"] = {
46224,
},
["Cosmetic - Huge Explosion - Test"] = {
46225,
},
["Medallion of Immunity"] = {
46227,
},
["Black Hole Passive"] = {
46228,
},
["Summon Blazing Infernal"] = {
46229,
},
["Black Hole Effect"] = {
46230,
},
["Mammoth Calf Escort Credit"] = {
46231,
},
["Call Mammoth Orphan"] = {
46232,
46233,
},
["Beast Empathy"] = {
46234,
},
["Black Hole Visual 2"] = {
46235,
},
["Close Opening Visual"] = {
46236,
},
["Dismiss Orphaned Mammoth"] = {
46237,
},
["Singularity"] = {
46238,
171346,
171350,
171355,
186549,
1217454,
1217457,
},
["Bear Down"] = {
46239,
218890,
385556,
385557,
385877,
385878,
},
["Summon Felguard Slayer"] = {
46241,
},
["Black Hole Summon Visual"] = {
46242,
},
["Summon Shadowsword Deathbringer"] = {
46245,
46246,
},
["Black Hole Summon Visual 2"] = {
46247,
},
["Riding Wooly Mammoth Bull"] = {
46260,
},
["Void Zone Periodic"] = {
46262,
},
["Void Zone Effect"] = {
46264,
},
["Void Zone Pre-effect Visual"] = {
46265,
},
["Burn Mana"] = {
46266,
46267,
},
["Oshu'gun Cloud Invisibility"] = {
46272,
},
["Multiphase Goggles"] = {
46273,
46808,
},
["Ravager Taunt"] = {
46276,
},
["Bring Pain"] = {
46277,
46278,
},
["Take Multiphase Reading"] = {
46281,
},
["Black Hole"] = {
46282,
62168,
62169,
138601,
138605,
169851,
172610,
183790,
186546,
186547,
229042,
229044,
371919,
371920,
371921,
419754,
419761,
419970,
419989,
420104,
420107,
420184,
1214719,
1222199,
1222274,
1222305,
1224400,
1230169,
1232987,
1233399,
1241228,
1246786,
1247807,
1262283,
1290082,
1296955,
1298741,
},
["Razorthorn Pet Dismiss Heartbeat"] = {
46286,
},
["Infernal Defense"] = {
46287,
},
["Tentacle Sweep"] = {
46290,
93708,
},
["Cataclysm Breath"] = {
46292,
},
["K'iru's Song of Victory"] = {
46302,
},
["Avenging Rage"] = {
46305,
},
["Create Doomfire Shard"] = {
46306,
},
["Scrying Orb Kill Credit"] = {
46307,
},
["Find Opening Impact Visual"] = {
46309,
},
["Drop War Halberd"] = {
46310,
},
["NPC Juggle Torch (Catch)"] = {
46313,
},
["Ahune - Slippery Floor Ambient"] = {
46314,
1249156,
},
["Mammoth Charge"] = {
46315,
55982,
390778,
390780,
391735,
392589,
394014,
},
["Thundering Roar"] = {
46316,
254872,
322093,
},
["Mammoth Trample"] = {
46317,
55980,
457660,
},
["Captured Totem Credit Master"] = {
46318,
},
["Slippery Floor Ambient Periodic"] = {
46320,
},
["NPC Juggle Torch"] = {
46321,
102882,
102888,
},
["NPC Juggle Torch (Juggling)"] = {
46322,
350639,
},
["Captured Totem (Aux)"] = {
46323,
},
["NPC Juggle Torch (No Catch)"] = {
46325,
},
["NPC Juggle Torch II"] = {
46326,
350640,
},
["Captured Totem (Aux2)"] = {
46328,
},
["Sunwell Camera Bind Sight"] = {
46330,
},
["Trainer: Untrain Talents"] = {
46331,
},
["Midsummer Flame Breath"] = {
46332,
},
["Find Opening Beam End"] = {
46333,
},
["Summon Nedar"] = {
46335,
},
["Beam Attack against Ahune"] = {
46336,
},
["Crab Disguise"] = {
46337,
},
["Summon Jenny"] = {
46338,
},
["Bonfire Disguise"] = {
46339,
},
["Crates Carried"] = {
46340,
},
["Find Opening Visual Trigger"] = {
46341,
},
["Drop Crate"] = {
46342,
},
["Teleport to Caverns of Time"] = {
46343,
},
["Find Opening Visual Trigger (Channel)"] = {
46345,
},
["Irresistible Lure"] = {
46346,
48580,
},
["Slow Creature"] = {
46348,
},
["Smelt Hardened Khorium"] = {
46353,
},
["Trigger Jenny Credit"] = {
46357,
},
["Give Jenny Credit"] = {
46358,
},
["Summon Ice Spear Bunny"] = {
46359,
},
["Ice Spear Knockback"] = {
46360,
},
["Reinforced Net"] = {
46361,
},
["Give Emergency Kit"] = {
46362,
},
["Beam Attack against Ahune 2"] = {
46363,
},
["Anveena's Prison"] = {
46367,
},
["Blow Cenarion Horn"] = {
46368,
},
["Summon Ice Spear Object"] = {
46369,
},
["Ice Spear Control Aura"] = {
46371,
},
["Ice Spear Target Picker"] = {
46372,
},
["Windsoul Totem Periodic"] = {
46373,
},
["Windsoul Totem Aura"] = {
46374,
},
["An Innocent Disguise: Quest Complete"] = {
46375,
},
["Airy Soul"] = {
46376,
},
["Totem Kill Credit"] = {
46377,
},
["Windsoul Credt"] = {
46378,
},
["Plant Windsoul Totem"] = {
46379,
},
["Summon Minion Missile, Minion 3"] = {
46382,
},
["Cenarion Stun"] = {
46383,
},
["Cure Caribou Hide"] = {
46387,
},
["Might of East Frostwolf Tower"] = {
46388,
},
["Might of Frostwolf"] = {
46389,
},
["Honor of the Stormpike"] = {
46390,
46391,
},
["Brutal Assault"] = {
46393,
98507,
201139,
201141,
},
["Ice Bombardment"] = {
46396,
},
["Ice Bombard"] = {
46397,
},
["Ice Bombardment Dest Picker"] = {
46398,
},
["Energy Transfer"] = {
46399,
217933,
263336,
263349,
263350,
311264,
311265,
450631,
1236240,
1236243,
1236252,
},
["Steam Weapon"] = {
46400,
},
["Cosmetic - Cannon Impact"] = {
46401,
78227,
},
["Ahune Resurfaces"] = {
46402,
},
["Quick Dawnstone"] = {
46403,
},
["Forceful Talasite"] = {
46405,
},
["Bitter Blast"] = {
46406,
46887,
60542,
},
["Minion 2 Beam, Self Root"] = {
46408,
},
["Anveena Energy Drain"] = {
46410,
},
["Ahune Self Stun"] = {
46416,
},
["Master the Storm: Storm Tempest On Health Range"] = {
46417,
},
["Master the Storm: Storm Tempest Kill Credit"] = {
46418,
},
["Cosmetic - Explosion"] = {
46419,
60081,
64079,
76841,
290828,
290829,
294893,
},
["Event - END"] = {
46420,
},
["Event - Shamans find opening"] = {
46421,
},
["Event - Shamans look for opening"] = {
46422,
},
["Snowy"] = {
46423,
},
["Power of the Storm"] = {
46424,
46432,
266162,
266479,
266480,
274824,
285247,
285434,
285435,
304889,
304890,
385793,
},
["Snarly"] = {
46425,
},
["Chuck"] = {
46426,
},
["Weakness to Lightning: Quest Accept Force Cast"] = {
46429,
},
["Synch Health"] = {
46430,
59413,
},
["Ahune Spank Knockback and Snow"] = {
46433,
},
["Display Transport Globe"] = {
46439,
},
["Flash of Darkness"] = {
46442,
49668,
59004,
170784,
},
["Weakness to Lightning: Kill Credit Direct to Player"] = {
46443,
},
["Weakness to Lightning: Cast on Master Script Effect"] = {
46444,
},
["Weakness to Lightning: Kill Credit from Pet"] = {
46445,
},
["Weakness to Lightning: Cancel Power of the Storm Aura"] = {
46446,
},
["Portal Effect: Lower Naxxanar"] = {
46447,
},
["Portal Effect: Upper Naxxanar"] = {
46448,
47277,
},
["Portal Effect: Temple City"] = {
46449,
},
["Portal: Lower Naxxanar"] = {
46450,
},
["Portal: Upper Naxxanar (Horde)"] = {
46451,
},
["Portal: Temple City of En'kilah"] = {
46452,
},
["Hailstone Chill"] = {
46458,
46576,
},
["Assassin's Mark"] = {
46459,
143480,
145561,
},
["Hailstone Chill, Internal"] = {
46465,
},
["Teleport and Transform"] = {
46473,
},
["Sacrifice of Anveena"] = {
46474,
},
["Activate Sunblade Protector"] = {
46475,
},
["Sunblade Protector Activated"] = {
46476,
},
["Naxxanar Beam 1"] = {
46477,
},
["Disease Buffet"] = {
46481,
},
["Naxxanar Beam 2"] = {
46482,
},
["Volatile Disease"] = {
46483,
46484,
},
["The Greatmother's Soulcatcher"] = {
46485,
},
["Summon Gnome Soul"] = {
46488,
},
["Naxxanar Beam 3"] = {
46521,
},
["Chilling Burst"] = {
46541,
},
["Chilling Aura"] = {
46542,
46885,
236589,
236590,
373817,
395953,
},
["Summon Cart"] = {
46545,
},
["Activate Interdimensional Refabricator"] = {
46547,
},
["Swat"] = {
46548,
46566,
181305,
185780,
187165,
187167,
236367,
236368,
},
["Chill, Internal Shifter"] = {
46549,
},
["Weakness to Lightning: On Quest Complete"] = {
46550,
},
["Slaying Shot"] = {
46557,
},
["Holyform"] = {
46565,
},
["Wind Buffet"] = {
46568,
138764,
286540,
330389,
385036,
470182,
},
["[DND] Ribbon Pole Dancer XP"] = {
46570,
},
["Burn Grain"] = {
46574,
},
["Summon Farshire Grain"] = {
46575,
},
["Wounded"] = {
46577,
77619,
96691,
97424,
119812,
120151,
130763,
130851,
138919,
138920,
145350,
146635,
148128,
170027,
186049,
191483,
197704,
198115,
200536,
208619,
214528,
219413,
224111,
224547,
227009,
233061,
253801,
255521,
255800,
258141,
282382,
284887,
284888,
300342,
303714,
316842,
330726,
342271,
346304,
354060,
355453,
373659,
376708,
384892,
400221,
400363,
405388,
406717,
421805,
423371,
425050,
429895,
430252,
431433,
432546,
439663,
449762,
450011,
450014,
457023,
463181,
464179,
464180,
469737,
471685,
1213275,
1213280,
1225980,
1231078,
1232107,
1232120,
1237385,
1241225,
1254652,
1254653,
1254654,
1267027,
1277862,
1289046,
1300800,
1300807,
1301648,
1301650,
1303807,
},
["Deathfrost"] = {
46578,
46579,
46629,
46662,
},
["Cosmetic - Eat"] = {
46581,
394615,
},
["Cosmetic - Drink"] = {
46583,
70620,
},
["Almost Dead"] = {
46586,
},
["Ice Spear"] = {
46588,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Heroic Countenance"] = {
46591,
},
["Summon Ahune Lieutenant"] = {
46592,
},
["Wisp Flight Missile and Beam"] = {
46593,
},
["Summon Ice Stone Lieutenant, Trigger"] = {
46595,
},
["Eternal Shield"] = {
46596,
},
["Eternal Earthstorm Diamond"] = {
46597,
},
["Ride Vehicle Hardcoded"] = {
46598,
86319,
125095,
125684,
237873,
292280,
305112,
471444,
},
["Phoenix Hatchling"] = {
46599,
179160,
},
["Ember Skyfire Mana"] = {
46600,
},
["Ember Skyfire Diamond"] = {
46601,
},
["Force Wisp Flight Missile"] = {
46603,
},
["Tillinghast's Plague Canister Dummy"] = {
46606,
},
["Drake Harpoon"] = {
46607,
156973,
},
["Red Dragonblood"] = {
46620,
},
["Worg Taxi"] = {
46621,
},
["Summon Ahune's Loot, Heroic"] = {
46622,
},
["Summon Ahune's Loot Missile, Heroic"] = {
46623,
},
["Green Tendril Beam"] = {
46624,
},
["Wing Sweep"] = {
46625,
46626,
46627,
373725,
373734,
373737,
},
["Swift White Hawkstrider"] = {
46628,
},
["Torch Tossing Practice"] = {
46630,
},
["Ride Worg"] = {
46631,
},
["Break Ice"] = {
46637,
46638,
47030,
204710,
},
["Player Dummy to Blue Drake"] = {
46641,
},
["5,000 Gold"] = {
46642,
},
["Frostscythe"] = {
46643,
207230,
283556,
372331,
1230930,
1230933,
1237388,
1237652,
},
["Maximize Pet's Loyalty and Happiness"] = {
46649,
},
["Open Brutallus Back Door"] = {
46650,
46652,
},
["Champion of Hellscream"] = {
46655,
46656,
},
["Taunka'le Evacuee"] = {
46657,
46658,
},
["Call Evacuee"] = {
46659,
46667,
},
["Scorchling Extinguished"] = {
46660,
},
["Huge Snowball"] = {
46661,
},
["Evacuee Random Action"] = {
46663,
46669,
},
["Cosmetic - Portal Beam"] = {
46664,
},
["Nexus Portal Beam"] = {
46665,
},
["WHEE!"] = {
46668,
98842,
134815,
290058,
290167,
423942,
},
["Transborea Monster"] = {
46670,
},
["Capture Trigger"] = {
46673,
},
["Subdued"] = {
46675,
75039,
254703,
291289,
339408,
339843,
436142,
441439,
1289624,
},
["Across Transborea Complete"] = {
46676,
},
["Evacuee Reaches Dragonblight"] = {
46677,
},
["Drake Vomit, Periodic"] = {
46678,
},
["Cosmetic - Low Poly Blue Fire"] = {
46679,
},
["Charred Bear Kabobs"] = {
46684,
},
["Borean Tundra - Quest - Thassarian Flay"] = {
46685,
},
["Create Tamed Warp Stalker"] = {
46686,
},
["Juicy Bear Burger"] = {
46688,
},
["Create Flame of Silvermoon"] = {
46689,
},
["Create Flame of the Exodar"] = {
46690,
},
["Drake Hatchling Subdued"] = {
46691,
},
["Evacuee Despawn"] = {
46692,
},
["Strip Auras"] = {
46693,
84680,
143049,
},
["Soul Separation"] = {
46695,
},
["Drake Turn-in"] = {
46696,
},
["Rocket Boots Xtreme Lite"] = {
46697,
},
["Requires No Ammo"] = {
46699,
},
["Breaking"] = {
46700,
111453,
132414,
132415,
132416,
132417,
132418,
132419,
132420,
132421,
144229,
151482,
173533,
186538,
187068,
210028,
210989,
217073,
220045,
220046,
220047,
232182,
234177,
249518,
252320,
284290,
311972,
312001,
312003,
317649,
366402,
417201,
433144,
1266675,
1266676,
},
["Drake Completion Ping"] = {
46702,
},
["Complete Immolation"] = {
46703,
},
["Raelorasz Fireball"] = {
46704,
},
["Destroy All Drakes"] = {
46707,
},
["Has Completed all Torch Quests"] = {
46709,
},
["Set Flag: all torch returning quests are complete"] = {
46711,
},
["Transmute Metals"] = {
46713,
},
["Transmute Elements"] = {
46714,
},
["Transmute Gems"] = {
46715,
},
["Pet Warp Stalker"] = {
46716,
},
["Pet Bat"] = {
46717,
},
["Pet Boar"] = {
46718,
46758,
},
["Pet Carrion Bird"] = {
46719,
},
["Pet Cat"] = {
46720,
},
["Pet Dragonhawk"] = {
46721,
},
["Pet Nether Ray"] = {
46722,
},
["Pet Bird of Prey"] = {
46723,
},
["Pet Raptor"] = {
46724,
},
["Pet Ravager"] = {
46725,
},
["Pet Scorpid"] = {
46726,
},
["Pet Serpent"] = {
46727,
},
["Pet Spider"] = {
46728,
},
["Pet Wind Serpent"] = {
46729,
},
["Pet Wolf"] = {
46730,
325767,
},
["Cosmetic - Punch"] = {
46731,
},
["Tap Check"] = {
46732,
46733,
},
["Spank - Knock To"] = {
46734,
},
["Spank - Force Bunny To Knock You To"] = {
46735,
},
["Personalized Weather"] = {
46736,
46737,
46738,
46739,
46740,
},
["Fling torch"] = {
46747,
},
["Teleport Aura"] = {
46750,
},
["Borean Tundra - Quest - Transform to Valanar"] = {
46753,
},
["Open Arcane Prison"] = {
46760,
},
["Faction - Hates Self (10 sec.)"] = {
46761,
},
["Push Arcane Prison"] = {
46764,
},
["Cosmetic - Underwater Blood"] = {
46767,
},
["Sleeping Soldier"] = {
46769,
},
["Liquid Fire of Elune"] = {
46770,
},
["Flame Sear"] = {
46771,
},
["Planning for the Future: Create Snowfall Glade Pup"] = {
46773,
},
["Figurine - Empyrean Tortoise"] = {
46775,
},
["Figurine - Khorium Boar"] = {
46776,
},
["Figurine - Crimson Serpent"] = {
46777,
},
["Figurine - Shadowsong Panther"] = {
46778,
},
["Figurine - Seaspray Albatross"] = {
46779,
},
["Empyrean Tortoise"] = {
46780,
},
["Khorium Boar"] = {
46782,
},
["Crimson Serpent"] = {
46783,
},
["Shadowsong Panther"] = {
46784,
},
["Seaspray Albatross"] = {
46785,
48983,
},
["Ahune's Ghost Disguise"] = {
46786,
},
["Blue Power Focus"] = {
46789,
},
["Slay Loguhn: Quest Complete"] = {
46791,
},
["Slay Loguhn: Quest Completion Script"] = {
46792,
},
["Activate Power Focus"] = {
46793,
},
["NPC Appearance - Earthen Ring Alliance"] = {
46794,
},
["NPC Appearance - Earthen Ring Horde"] = {
46795,
},
["Blue Flame Shield"] = {
46796,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Quest - Borean Tundra - Summon Explosives Cart"] = {
46798,
},
["Quest - Borean Tundra - Summon Explosives Cart - Fire"] = {
46799,
},
["Quest - Borean Tundra - Summon Scourge Burrower"] = {
46800,
},
["Open Portal from Shattrath"] = {
46801,
},
["Regal Talasite"] = {
46803,
},
["Dark Fire Shield State"] = {
46804,
},
["Madrigos' Weakness"] = {
46805,
},
["Madregos' Transform"] = {
46806,
},
["Make Ahune's Ghost Burst"] = {
46809,
},
["Frozen Core Gets Hit"] = {
46810,
},
["Portal Opening"] = {
46811,
318897,
},
["Taxi - Coldarra Ledge to Transitus Shield"] = {
46813,
},
["Coldarra to Transitus"] = {
46814,
},
["Toss Boulder"] = {
46815,
},
["Create Totem of Issliruk"] = {
46816,
},
["Call Entropius"] = {
46818,
},
["Entropius Body"] = {
46819,
},
["Toss Tree"] = {
46820,
},
["Blaze to Light"] = {
46821,
},
["Sunwell Ignition!"] = {
46822,
71183,
},
["Madregos' End Aura"] = {
46823,
},
["Flame Warden Breadcrumb"] = {
46825,
},
["Flame Keeper Breadcrumb"] = {
46826,
},
["Big Flame Dancer"] = {
46827,
},
["Brazier Dance, Big"] = {
46828,
},
["Ribbon Pole Firework and Flame Patch"] = {
46829,
},
["Ribbon Pole Firework Launcher Aura, Long"] = {
46830,
},
["Venomous Mana"] = {
46831,
},
["Sudden Eclipse"] = {
46832,
},
["Wrath of Elune"] = {
46833,
105073,
105075,
202911,
202912,
202916,
202917,
241243,
},
["Restoration Regrowth Bonus"] = {
46834,
},
["Ribbon Pole Firework Launcher Aura"] = {
46835,
},
["Pure Death of Shattrath"] = {
46837,
46838,
},
["Blinding Light of Shattrath"] = {
46839,
46840,
},
["Escape to the Isle of Quel'Danas"] = {
46841,
},
["Minion Despawner"] = {
46843,
},
["Ribbon Pole Firework"] = {
46847,
},
["Raelorasz' Flare"] = {
46849,
},
["Holy Shock Bonus"] = {
46851,
58000,
},
["Ribbon Pole Music"] = {
46852,
46896,
},
["Malygos in Coldarra"] = {
46853,
},
["Felfire Portal"] = {
46875,
},
["Teleport to Apex Point"] = {
46877,
},
["Summon Ice Spear Knockback Delayer"] = {
46878,
},
["Teleport to Witch's Sanctum"] = {
46879,
46883,
},
["Teleport to Sunwell Plateau"] = {
46880,
46884,
},
["eleport to Apex Point."] = {
46881,
},
["Summon Ahune's Bottle"] = {
46888,
},
["Summon Ahune's 6-Pack"] = {
46889,
},
["Error - Not While Mounted"] = {
46890,
},
["Summon Ahune's Loot, Bottles"] = {
46891,
},
["Summon Ahune's Loot, Heroic, Bottles"] = {
46892,
},
["Boulder Impact"] = {
46895,
47007,
80054,
139281,
},
["Dragon Fireball"] = {
46900,
},
["Target Indicator (Cosmetic)"] = {
46901,
},
["Malygos Teleport"] = {
46902,
},
["Stamp Out Bonfire (Art Kit)"] = {
46903,
},
["Light Bonfire (Art Kit)"] = {
46904,
},
["Summon Collision Object"] = {
46905,
132606,
196986,
339261,
366152,
367430,
1271468,
1312653,
1312874,
},
["Surge Needle Beam"] = {
46906,
},
["Boss Fel Portal State"] = {
46907,
},
["Titan's Grip"] = {
46917,
49152,
},
["Chilled Breath"] = {
46925,
49888,
},
["Breath Freeze!"] = {
46926,
49886,
},
["Cosmetic - Tranquility"] = {
46928,
234571,
},
["Call of the Flaskataur"] = {
46929,
},
["Cosmetic - Arcane Force Shield (Blue)"] = {
46933,
},
["Cosmetic - Arcane Force Shield (Blue x2)"] = {
46934,
},
["Ice Fishing"] = {
46935,
377895,
},
["Check Flag Cap"] = {
46936,
46937,
},
["Blood Slobber"] = {
46940,
},
["OCW Silvermoon L70ETC Quest Complete NEW"] = {
46956,
},
["Cosmetic - Stun (Permanent)"] = {
46957,
54852,
68352,
68369,
1234700,
},
["Arcane Wyrm Beam"] = {
46960,
},
["Summon Ice Chest Bunny"] = {
46961,
},
["OCW Silvermoon L70ETC Dummy NEW"] = {
46962,
},
["Throw Shirt"] = {
46963,
},
["Kill Ice Chest Bunny"] = {
46964,
},
["Force Players to Kill Ice Chest Bunny"] = {
46965,
},
["Purple Banish State - Breath"] = {
46967,
},
["Ribbon Pole  Ground Flower"] = {
46969,
},
["OCW Silvermoon L70ETC On Quest Check"] = {
46970,
},
["Ribbon Pole  Ground Flower (Ring)"] = {
46971,
},
["Summon Summer Scorchling"] = {
46972,
},
["OCW Silvermoon L70ETC Cheer"] = {
46974,
},
["Digging through Snow"] = {
46976,
46977,
},
["Quest - Borean Tundra - Dusk Taxi"] = {
46978,
},
["Stay Submerged"] = {
46981,
},
["Lightning Gun Shot"] = {
46982,
},
["Cosmetic - Talk - Test"] = {
46990,
},
["Random Circumference Point Tree Trunk"] = {
46992,
},
["Random Circumference Point Tree Leaf"] = {
46993,
},
["Random Circumference Point Small Tree"] = {
46994,
},
["Quest - Tree Explosion FX Master"] = {
46995,
},
["Taunka Invisibility"] = {
46996,
},
["See Taunka Invisibility"] = {
46997,
},
["Dragonblight Invisibility Master"] = {
46998,
},
["Dragonblight Invisibility Detect"] = {
46999,
},
["Noxious Fumes"] = {
47002,
110292,
110295,
162501,
162903,
176371,
176373,
176374,
270030,
},
["Create Boulder"] = {
47003,
},
["Red Firework Rocket"] = {
47004,
},
["Throw Boulder"] = {
47005,
48431,
55811,
62245,
63484,
65966,
72768,
79671,
81632,
82394,
82546,
82547,
83946,
83947,
83948,
85589,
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
["Boulder Toss Credit"] = {
47009,
},
["Blood Oath of the Horde"] = {
47010,
},
["Force Cast Budd Summon"] = {
47011,
},
["Gift of the Giants"] = {
47012,
},
["Summon Budd"] = {
47013,
96605,
},
["Budd's Attention Span"] = {
47014,
},
["Dragonblight Ram"] = {
47015,
47016,
},
["Taunka Transform"] = {
47022,
47023,
47024,
},
["Attention Span"] = {
47025,
},
["Budd Dummy 01"] = {
47027,
},
["Taunka Face Me"] = {
47028,
},
["Taunka Sworn In"] = {
47029,
},
["Tag Troll"] = {
47031,
},
["Budd's Sneak"] = {
47032,
},
["Redfang Ally"] = {
47033,
},
["Frostpaw Ally"] = {
47034,
},
["Out Cold"] = {
47035,
},
["Swift War  Elekk"] = {
47037,
},
["Aery Soul Captured"] = {
47038,
},
["Reconstruct Journal"] = {
47039,
},
["Assemble Cage"] = {
47042,
},
["Flute of the Ancients"] = {
47043,
},
["Cosmetic - Confused State Visual (Big)"] = {
47044,
},
["Summon Bounty Hunter Cage"] = {
47045,
},
["Guardian's Alchemist Stone"] = {
47046,
},
["Sorcerer's Alchemist Stone"] = {
47048,
},
["Redeemer's Alchemist Stone"] = {
47049,
},
["Assassin's Alchemist Stone"] = {
47050,
},
["Forceful Seaspray Emerald"] = {
47053,
},
["Steady Seaspray Emerald"] = {
47054,
},
["Reckless Pyrestone"] = {
47055,
},
["Quick Lionseye"] = {
47056,
},
["Fiery Seduction"] = {
47057,
},
["Runic Keystone"] = {
47058,
},
["Moonrest Highborne: Aggro Archer"] = {
47060,
},
["Rune Plate Prophecy"] = {
47062,
47063,
47064,
},
["Fiery Seduction Cancel"] = {
47065,
},
["Who Are They: Shadowy Initiate Kill Credit"] = {
47068,
},
["Who Are They: Shadowy Laborer Kill Credit"] = {
47069,
},
["Who Are They: Shadowy Advisor Kill Credit"] = {
47070,
},
["Replace Blood Oath"] = {
47093,
},
["Rifle the Bodies: Create Mage Hunter Personal Effects"] = {
47096,
},
["Surge Needle Teleporter"] = {
47097,
47324,
47325,
},
["Oacha'noa's Compulsion"] = {
47098,
},
["Jormungar Bite"] = {
47099,
56103,
},
["Summer Scorchling Gets Incense"] = {
47104,
},
["Give Summer Scorchling Incense"] = {
47107,
},
["Clear Energy Feedback"] = {
47108,
},
["Summon Drakuru's Image"] = {
47110,
},
["Scorchling Grow"] = {
47114,
},
["Script Cast Summon Image of Drakuru"] = {
47117,
},
["Envision Drakuru"] = {
47118,
47150,
47317,
47406,
50440,
},
["Drakuru (Quest Invis)"] = {
47119,
},
["Summon Wisp of Ragnaros"] = {
47120,
},
["Strip Detect Drakuru"] = {
47122,
},
["Summon Festival Scorchling"] = {
47123,
},
["Emote State: Swim Run"] = {
47127,
},
["Emberwyrm Core"] = {
47128,
},
["Totemic Beacon"] = {
47129,
},
["Deploy Seismograph"] = {
47130,
},
["Beacon Totem"] = {
47131,
},
["Quest Complete"] = {
47134,
65561,
65670,
67149,
67597,
96795,
96846,
115952,
164260,
197896,
204099,
204101,
206864,
221245,
221253,
221255,
221262,
221265,
232623,
247289,
255197,
261514,
295484,
302646,
320815,
321033,
342884,
344543,
344972,
345266,
347486,
347487,
348033,
348034,
348035,
348036,
348037,
348038,
},
["Moonrest Highborne Beam to Arcanimus"] = {
47137,
},
["Handle: Not on Quest but has Torch Tossing Aura"] = {
47143,
},
["[PH] Teleport: Valgarde -> Menethil"] = {
47144,
},
["[PH] Teleport to Theramore Dock"] = {
47145,
},
["[PH] Teleport: Stormwind -> Valiance Keep"] = {
47146,
},
["[PH] Teleport: Menethil -> Valgarde"] = {
47148,
},
["Script Cast Summon Image of Drakuru 02"] = {
47149,
},
["[PH] Teleport: Valiance Keep -> Stormwind"] = {
47151,
},
["[PH] Teleport: Valiance Keep -> Westguard"] = {
47152,
},
["[PH] Teleport: Westguard -> Valiance Keep"] = {
47153,
},
["Crushed!"] = {
47154,
167348,
167357,
167847,
167862,
172129,
172130,
172131,
254876,
446139,
460430,
460643,
},
["[PH] Teleport: Durotar -> Warsong Hold"] = {
47155,
},
["[PH] Teleport: Warsong Hold -> Durotar"] = {
47156,
},
["[PH] Teleport: Vengeance Landing -> Warsong Hold"] = {
47157,
},
["[PH] Teleport: Warsong Hold -> Vengeance Landing"] = {
47158,
},
["Tu'u'gwar's Bait"] = {
47159,
},
["[PH] Teleport: Tirisfal -> Vengeance Landing"] = {
47160,
},
["[PH] Teleport: Vengeance Landing -> Tirisfal"] = {
47161,
},
["[PH] Teleport: Unu'pe -> Moa'ki"] = {
47162,
},
["[PH] Teleport: Moa'ki -> Unu'pe"] = {
47163,
},
["[PH] Teleport: Moa'ki -> Kamagua"] = {
47164,
},
["[PH] Teleport: Kamagua -> Moa'ki"] = {
47165,
},
["Converting Harvest Collector"] = {
47166,
},
["Summon Converted Collector"] = {
47167,
},
["Force Prison (Blue)"] = {
47169,
},
["Impale Leviroth"] = {
47170,
},
["Brewfest - Dark Iron Attack - Assign Kill Credit"] = {
47171,
},
["Cosmetic - Underwater Blood (no sound)"] = {
47172,
},
["Brewfest - Dark Iron Attack - Intro -  Assign Kill Credit"] = {
47173,
},
["Infect Ice Troll"] = {
47176,
},
["Plague Effect Self"] = {
47178,
},
["Mr. Floppy Becomes Lunch"] = {
47184,
},
["Spiritual Insight"] = {
47189,
},
["[UNUSED]Toalu'u's Spiritual Incense"] = {
47190,
},
["Burninate"] = {
47207,
},
["Burninate Kill Credit"] = {
47208,
},
["Digging for Food"] = {
47209,
47210,
47211,
},
["Summon Cub"] = {
47212,
},
["Summon Snowshoe Hare"] = {
47213,
},
["Burninate Effect"] = {
47214,
},
["Runic Infusion"] = {
47215,
48846,
},
["Piercing Fangs"] = {
47216,
330391,
392053,
392054,
461850,
},
["Foaming Rage"] = {
47217,
111405,
},
["Cleared for Teleport"] = {
47219,
},
["Ribbon Pole Channel Trigger ERROR msg"] = {
47227,
},
["Fizzcrank Practice Parachute"] = {
47228,
},
["Create Mack's Dark Grog"] = {
47244,
},
["Turd"] = {
47254,
47255,
},
["Burning Letter"] = {
47256,
},
["Anub'ar Prison"] = {
47272,
},
["Icemist's Prison"] = {
47273,
},
["Summon Lurid"] = {
47276,
},
["Portal: Upper Naxxanar (Alliance)"] = {
47278,
},
["Borean Tundra - Quest - Last Rites Credit"] = {
47279,
},
["Brilliant Glass"] = {
47280,
},
["Oacha'noa's Tsunami"] = {
47281,
},
["Smoulder"] = {
47285,
},
["Guzzle Beer"] = {
47290,
},
["Collecting Black Blood of Yogg-Saron"] = {
47291,
},
["Create Eye of the Prophets"] = {
47293,
},
["Summon Draknid Spiders"] = {
47302,
},
["Summon Anub'ar Invader"] = {
47303,
},
["Warsong Battle Standard"] = {
47304,
},
["Potent Explosive Charge"] = {
47305,
47306,
},
["Strip Detect Drakuru 02"] = {
47308,
},
["Quest - Jormungar Explosion Summon Object"] = {
47309,
47924,
47925,
},
["Direbrew's Disarm"] = {
47310,
},
["Quest - Jormungar Explosion Spell Spawner"] = {
47311,
},
["Summon Jormungar Meat"] = {
47315,
},
["Script Cast Summon Image of Drakuru 03"] = {
47316,
},
["Summon Injured Mammoth"] = {
47318,
},
["Toss Boulder 2"] = {
47320,
},
["Dragonblight Test Spell 01"] = {
47321,
},
["Generic Dummy  - (10y) - LAB"] = {
47323,
},
["Create Item - Fizzcrank Practice Parachute"] = {
47326,
},
["TAR Pedestal - Armor, Cloth & Leather"] = {
47327,
},
["Direct Hit!"] = {
47328,
},
["Runic Compulsion"] = {
47329,
},
["Giant Aura (Visual)"] = {
47330,
},
["Has Dark Brewmaiden's Brew"] = {
47331,
},
["Toss Boulder 3"] = {
47332,
},
["Send First Mug"] = {
47333,
176346,
},
["Ley Line Beam (no cast kit)"] = {
47334,
},
["Cyclone Impact Visual (Blue)"] = {
47335,
},
["Crystal Handler Death"] = {
47336,
55801,
55803,
55805,
},
["Summon Fizzcrank Bomber Escort"] = {
47337,
},
["Fizzcrank Parachute Teleport Target"] = {
47338,
},
["Send Second Mug"] = {
47339,
},
["Dark Brewmaiden's Stun"] = {
47340,
},
["Request Second Mug"] = {
47344,
},
["Create Dark Brewmaiden's Brew"] = {
47345,
},
["Arcane Field"] = {
47346,
},
["TAR Pedestal - Accessories"] = {
47347,
},
["TAR Pedestal - Enchantments"] = {
47348,
},
["TAR Pedestal - Gems"] = {
47349,
},
["TAR Pedestal - General Goods"] = {
47350,
},
["TAR Pedestal - Armor, Mail & Plate"] = {
47351,
},
["TAR Pedestal - Glyph, Cloth & Leather"] = {
47352,
},
["TAR Pedestal - Glyph, Mail & Plate"] = {
47353,
},
["TAR Pedestal - Weapons"] = {
47354,
},
["TAR Pedestal - Arena Organizer"] = {
47355,
},
["TAR Pedestal - Beastmaster"] = {
47356,
},
["TAR Pedestal - Paymaster"] = {
47357,
},
["TAR Pedestal - Teleporter"] = {
47358,
},
["TAR Pedestal - Trainer, Druid"] = {
47359,
},
["TAR Pedestal - Trainer, Hunter"] = {
47360,
},
["TAR Pedestal - Trainer, Mage"] = {
47361,
},
["TAR Pedestal - Trainer, Paladin"] = {
47362,
},
["TAR Pedestal - Trainer, Priest"] = {
47363,
},
["TAR Pedestal - Trainer, Rogue"] = {
47364,
},
["TAR Pedestal - Trainer, Shaman"] = {
47365,
},
["TAR Pedestal - Trainer, Warlock"] = {
47366,
},
["TAR Pedestal - Trainer, Warrior"] = {
47367,
},
["TAR Pedestal - Fight Promoter"] = {
47368,
},
["Send Mug Control Aura"] = {
47369,
},
["Send Mug Target Picker"] = {
47370,
176341,
},
["Dark Brewmaiden's Brew"] = {
47371,
47376,
},
["Send Mug Foam DISABLED"] = {
47372,
},
["Dusk Shaman Ritual State"] = {
47373,
},
["Ley Line Focus Control Ring"] = {
47374,
},
["Summon Direbrew Minion"] = {
47375,
},
["Dark Brewmaiden's Stun (consume brew)"] = {
47377,
},
["Glory of the Ancestors"] = {
47378,
},
["Icemist's Blessing"] = {
47379,
},
["Icemist Leap"] = {
47380,
},
["Reagent Check (Frozen Mojo)"] = {
47381,
},
["Summon Thor Modan Mole Machine"] = {
47384,
47385,
},
["Reagent Check (Zim'Bo's Mojo)"] = {
47386,
},
["Summon Iron Dwarf Attacker"] = {
47387,
},
["Reagent Check (Desperate Mojo)"] = {
47389,
},
["The Focus on the Beach: Ley Line Focus Bunny Beam"] = {
47390,
},
["Ley Line Information"] = {
47391,
47473,
47636,
},
["The Focus on the Beach: Quest Complete"] = {
47392,
},
["The Focus on the Beach: Quest Completion Script"] = {
47393,
},
["Kurun's Blessing"] = {
47394,
},
["Icemist Invisibility"] = {
47395,
},
["See Icemist Invisibility"] = {
47396,
},
["Summon Husk"] = {
47400,
},
["Opening Icemist's Prison"] = {
47402,
},
["Strip Detect Drakuru 03"] = {
47403,
},
["Thor Modan Mole Machine (Alt)"] = {
47404,
},
["Script Cast Summon Image of Drakuru 04"] = {
47405,
},
["Direbrew's Disarm (precast)"] = {
47407,
},
["Reagent Check (Sacred Mojo)"] = {
47408,
},
["Direbrew's Disarm (grow)"] = {
47409,
},
["Trigger Thor Modan Mole"] = {
47410,
},
["Direbrew's Disarm (spin)"] = {
47411,
},
["Unlocking Anub'ar Prison"] = {
47412,
},
["Summon Fizzcrank Bomber Flyby 01"] = {
47413,
},
["Summon Fizzcrank Bomber Flyby 02"] = {
47414,
},
["Freezing Breath"] = {
47415,
57477,
64640,
64649,
143773,
154524,
166636,
223084,
374112,
374166,
374169,
374170,
397048,
415054,
415055,
466560,
},
["Agmar Invisibility"] = {
47417,
47418,
},
["Frost Wyrm Breath"] = {
47420,
47421,
174092,
},
["Call Kor'kron War Rider"] = {
47423,
},
["Kor'kron Wing Commander"] = {
47424,
},
["Frost Wyrm Hunter Visual"] = {
47428,
},
["Undigestible"] = {
47430,
},
["Capture Jormungar Spawn"] = {
47431,
},
["Miner's Revenge"] = {
47432,
},
["Big Blue"] = {
47434,
47438,
},
["Scrape Corrosive Spit"] = {
47435,
},
["Blightbeast Bane"] = {
47441,
63507,
},
["Barreled!"] = {
47442,
51413,
},
["Blighted Shriek"] = {
47443,
47444,
},
["Unbarreled"] = {
47445,
},
["Corrosive Spit"] = {
47447,
47611,
238666,
1291405,
1291478,
1293292,
1293295,
1293979,
1294089,
1295193,
},
["Risen Ghoul Spawn-In"] = {
47448,
},
["Force Captured Jormungar Spawn"] = {
47451,
},
["Dusk Shaman Ritual Channel"] = {
47452,
},
["Summon Fizzcrank Fighter"] = {
47453,
},
["Field Medi-pack"] = {
47454,
},
["Summon Tuskarr Tribesman"] = {
47455,
},
["Worgen Transform Spell"] = {
47456,
},
["Worgen Transform - Male"] = {
47457,
},
["Worgen Transform - Female"] = {
47458,
},
["Blue Force Shield State"] = {
47459,
},
["Fizzcrank Pilot - Gett Off Plane"] = {
47460,
},
["Rune-Weaver Channel"] = {
47463,
},
["Risen Ghoul Self Stun"] = {
47466,
},
["Ley Line Focus Control Amulet"] = {
47469,
},
["Atop the Woodlands: Ley Line Focus Bunny Beam"] = {
47472,
},
["Strangulate"] = {
47476,
51131,
55314,
55334,
66018,
265639,
320601,
1306144,
},
["Gnaw"] = {
47481,
91800,
116069,
260563,
263856,
295953,
346848,
},
["Huddle"] = {
47484,
83010,
91838,
},
["Mole Machine Port Schedule"] = {
47489,
},
["Siphon Life Visual"] = {
47503,
},
["Summon Mole Machine PoV Bunny"] = {
47512,
},
["Summon Mole Machine"] = {
47514,
62899,
62919,
265404,
},
["Divine Aegis"] = {
47515,
47753,
},
["Mole Machine Player Hide and Root"] = {
47521,
},
["Mole Machine Port to Grim Guzzler"] = {
47523,
},
["Sense Demons"] = {
47524,
},
["Mind Freeze"] = {
47528,
53550,
173047,
282151,
283490,
413672,
},
["Bark of the Walkers"] = {
47530,
},
["Camera Shake - Small"] = {
47533,
105196,
143583,
203288,
203289,
203746,
210428,
460795,
},
["Cower in Fear"] = {
47534,
54196,
72321,
},
["Rapture"] = {
47536,
1256849,
1256851,
1256853,
1257067,
1257068,
1257128,
1286687,
1286688,
},
["Penance"] = {
47540,
47666,
47750,
47757,
47758,
54518,
54520,
66097,
66098,
69905,
69906,
71139,
163290,
163291,
165721,
171130,
171131,
172098,
172099,
175944,
176067,
176472,
176474,
186499,
186720,
186723,
186724,
196997,
196998,
197419,
198070,
222410,
222411,
222416,
234607,
234611,
241463,
241466,
262878,
262879,
270501,
279093,
279094,
279095,
279096,
279097,
279098,
281469,
284578,
284588,
284593,
284594,
284595,
284596,
286440,
286441,
286461,
315418,
315419,
1232567,
1232571,
},
["Draw Power"] = {
47542,
48508,
48627,
118018,
119355,
119360,
119387,
122547,
122551,
124014,
124967,
180185,
196090,
216976,
216977,
216978,
216983,
227503,
227961,
227963,
227973,
227974,
227975,
227976,
229576,
229577,
231522,
231541,
231610,
242734,
269116,
332372,
332373,
332376,
332387,
332388,
332403,
332432,
332433,
},
["Frozen Prison"] = {
47543,
47854,
287496,
},
["Utgarde Pinnacle Gauntlet Periodic"] = {
47546,
},
["Utgarde Pinnacle Gauntlet Effect"] = {
47547,
},
["Create Bark of the Walkers"] = {
47550,
},
["Freezing Cloud"] = {
47563,
47574,
47579,
47593,
47594,
60020,
},
["Empower Rune Weapon"] = {
47568,
89831,
172986,
317230,
392962,
392963,
1230959,
1231100,
},
["Strengthen the Ancients: On Interact Dummy to Woodlands Walker"] = {
47575,
},
["Dispersion"] = {
47585,
65544,
79811,
120044,
156868,
164444,
165766,
173206,
201250,
201251,
201257,
373016,
397275,
397276,
397278,
},
["Frozen Solid"] = {
47589,
47591,
76894,
78177,
79335,
127416,
134334,
136892,
143775,
143776,
143777,
159257,
159283,
159350,
185114,
185115,
185116,
206603,
207074,
276748,
285704,
285708,
287159,
287490,
288004,
289963,
289964,
290089,
290090,
314884,
372517,
373022,
373593,
373933,
374401,
389203,
391446,
397912,
458741,
1235682,
1255497,
1285777,
1287413,
1303635,
},
["Freezing Cloud Periodic (Left)"] = {
47590,
},
["Freezing Cloud Periodic (Right)"] = {
47592,
},
["Cosmetic - Tecahuna Spirit Beam"] = {
47601,
},
["Summon Ancient Drakkari King"] = {
47602,
},
["Gavrock's Runebreaker"] = {
47604,
},
["Atop the Woodlands: Quest Complete"] = {
47614,
},
["Atop the Woodlands: Quest Completion Script"] = {
47615,
},
["Wildlife Inoculation"] = {
47627,
47628,
},
["Tecahuna Venom Spit"] = {
47629,
},
["Ley Line Focus Control Talisman"] = {
47634,
},
["The End of the Line: Ley Line Focus Bunny Beam"] = {
47635,
},
["The End of the Line: Quest Complete"] = {
47637,
},
["The End of the Line: Quest Completion Script"] = {
47638,
},
["Spirit Particles (purple), super big"] = {
47651,
},
["Snowfall Elk Credit"] = {
47664,
},
["Arctic Grizzly Credit"] = {
47665,
},
["Awaken Subboss"] = {
47669,
},
["Awaken Gortok"] = {
47670,
},
["Mighty Stamina"] = {
47672,
},
["Move Bind Sight"] = {
47673,
},
["Access Control Console"] = {
47674,
},
["Recently Inoculated"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
},
["Jormungar Tunnel Passive"] = {
47677,
},
["Ice Bore Passive"] = {
47678,
},
["Aggro Ancient Drakkari"] = {
47681,
},
["Rune Credit 1"] = {
47682,
},
["Rune Credit 2"] = {
47683,
},
["Rune Credit 3"] = {
47684,
},
["Rune Credit 4"] = {
47685,
},
["Chaotic Rift Visual"] = {
47686,
},
["Chaotic Rift Aura"] = {
47687,
47733,
},
["Chaotic Energy Burst"] = {
47688,
},
["Summon Mole Machine Minion Summoner"] = {
47690,
},
["Summon Mole Machine Target Picker"] = {
47691,
},
["Summon Arcane Wraith"] = {
47692,
},
["Spawn - Blue Lightning"] = {
47693,
227547,
},
["Crystal Chains"] = {
47698,
50997,
57050,
},
["Crystal Bark"] = {
47699,
},
["Crystal Freeze"] = {
47700,
},
["Bang Gongs"] = {
47701,
},
["Unholy Union"] = {
47702,
47703,
50254,
},
["Grand Magus Telestra (Arcane) Visual"] = {
47704,
},
["Grand Magus Telestra (Fire) Visual"] = {
47705,
},
["Grand Magus Telestra (Frost) Visual"] = {
47706,
},
["Summon Telestra Clone (Fire)"] = {
47707,
},
["Summon Telestra Clone (Arcane)"] = {
47708,
},
["Summon Telestra Clone (Frost)"] = {
47709,
},
["Summon Telestra Clones"] = {
47710,
},
["Telestra Clone Dies (Fire)"] = {
47711,
},
["Telestra Clone Dies (Frost)"] = {
47712,
},
["Telestra Clone Dies (Arcane)"] = {
47713,
},
["Telestra Spawns Back In"] = {
47714,
},
["Enchant Template"] = {
47715,
},
["Direbrew Charge"] = {
47718,
},
["Frost Draw"] = {
47722,
47724,
50239,
},
["Ice Barb"] = {
47729,
56937,
441380,
441382,
441383,
441385,
},
["Gong Effect"] = {
47730,
},
["Chaotic Rift Summon Aura"] = {
47732,
47742,
},
["Charged Chaotic Energy Burst"] = {
47737,
},
["Dance of the Deathknight"] = {
47739,
},
["World of Shadows"] = {
47740,
},
["Creature of Shadow"] = {
47741,
47749,
},
["Rage of Jin'arrak"] = {
47744,
},
["Close Rifts"] = {
47745,
},
["Jin'arrak's Curse"] = {
47746,
},
["Charge Rifts"] = {
47747,
},
["Rift Shield"] = {
47748,
},
["Combine Blueprint Parts"] = {
47752,
},
["Shield Discipline"] = {
47755,
197045,
},
["Gravity Well"] = {
47756,
47765,
79244,
79245,
79249,
79251,
79332,
79333,
83572,
83578,
89496,
92475,
95760,
132965,
175931,
175932,
186085,
225927,
225929,
225938,
246333,
246334,
246335,
246336,
246338,
246339,
249468,
395771,
396051,
396052,
396460,
396477,
396478,
1232394,
1255851,
1255854,
1255855,
1285488,
1285591,
1285594,
1285595,
1285630,
1285936,
1285937,
1285938,
},
["Dark Iron Light Aura, Blue"] = {
47759,
},
["Dark Iron Light Aura, Red"] = {
47760,
},
["Gravity Well Effect"] = {
47764,
},
["Cosmetic - Gan'Jo Spirit Beam"] = {
47767,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Roll Dice"] = {
47770,
},
["Matron Event"] = {
47771,
},
["Firebomb"] = {
47773,
54684,
56934,
59234,
102263,
102482,
114696,
181887,
181888,
181999,
182005,
182281,
182516,
183821,
188697,
188698,
188699,
190377,
245316,
256375,
256377,
256381,
257006,
257008,
263167,
263176,
263177,
263178,
263179,
263378,
455052,
},
["Headless Horseman - Quest Credit, 2"] = {
47775,
},
["Roll 'dem Bones"] = {
47776,
95214,
},
["Blow Snow"] = {
47778,
},
["Warsong Hold Teleport - Up To Top"] = {
47783,
},
["Warsong Hold Teleport - Down to Ground Level"] = {
47785,
},
["Overlord's Distinction"] = {
47786,
47787,
},
["Guardian Spirit"] = {
47788,
48153,
97983,
122845,
255312,
289623,
289626,
1247928,
},
["Arcane Trap"] = {
47789,
47790,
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
1238301,
},
["Throw Passenger"] = {
47792,
62324,
195628,
},
["Summon War Golem"] = {
47794,
},
["Cold Cleanse"] = {
47795,
},
["War Golem Charge Credit"] = {
47797,
},
["Summon Mummy Remnants"] = {
47798,
},
["Charge War Golem"] = {
47799,
},
["Passenger Proxy Test"] = {
47803,
},
["Towering Rage"] = {
47806,
},
["Healing Focus"] = {
47807,
1247166,
},
["Warsong Land Mine"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Meatsaw"] = {
47849,
47909,
52054,
52055,
},
["Scourge Beam"] = {
47850,
},
["Flight Path - Transitus Shield to Amber Ledge"] = {
47851,
},
["Flight Path - Transitus Shield to Warsong Hold"] = {
47852,
},
["Flight Path - Transitus Shield to Valiance Keep"] = {
47853,
},
["Greater Speed"] = {
47898,
74256,
},
["Super Health"] = {
47900,
},
["Tuskarr's Vitality"] = {
47901,
},
["Blood and Thunder"] = {
47902,
128206,
128207,
128210,
384277,
},
["Exceptional Mana Oil"] = {
47904,
},
["Summon Charged War Golem"] = {
47910,
},
["EMP"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
},
["You're a...! (NPC)"] = {
47913,
55720,
55721,
55722,
55723,
55724,
55725,
55726,
55727,
},
["Ride the Zombie"] = {
47914,
},
["Make Plague Zombie"] = {
47915,
},
["Fuel"] = {
47916,
},
["Siege Tank Control"] = {
47917,
47963,
},
["Call Xink's Shredder"] = {
47919,
},
["Xink's Shredder"] = {
47920,
},
["Launch Saw Blades"] = {
47921,
},
["Furyhammer's Immunity"] = {
47922,
},
["Stunned"] = {
47923,
65918,
78320,
154403,
164106,
167327,
178556,
204833,
206361,
211328,
220876,
238574,
262964,
265396,
280372,
285248,
311225,
311722,
315207,
316482,
322663,
333930,
338719,
347999,
365127,
365472,
372162,
375320,
377605,
378144,
382437,
385486,
406276,
421159,
442293,
444416,
448977,
451984,
461005,
463855,
469959,
473338,
1214201,
1215194,
1220897,
1222735,
1222894,
1234701,
1235707,
1236587,
1240079,
1245280,
1254899,
1256130,
1283974,
1287544,
1287582,
1288328,
1289584,
1291560,
1291583,
1293856,
1297796,
1298568,
1304390,
1306221,
},
["You're NOT a ...! (Player)"] = {
47926,
},
["[DND] Force Response - Salute (2. Emote)"] = {
47928,
},
["[DND] Force Response - Salute (1. Target)"] = {
47933,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Destroy Power Core"] = {
47935,
},
["Crystal Spike"] = {
47936,
47941,
47942,
47943,
47944,
47947,
57067,
57616,
195320,
201953,
201959,
221312,
394037,
},
["Twisting Blade"] = {
47938,
416996,
416998,
417003,
429398,
1240684,
1240709,
},
["Gather Lumber"] = {
47939,
66795,
160906,
161011,
275164,
},
["Cosmetic - Acid Burn"] = {
47946,
241314,
},
["Summon Crystal Spike"] = {
47954,
47955,
47956,
47957,
57077,
57078,
57080,
57081,
},
["Crystal Spikes"] = {
47958,
57082,
57083,
200338,
200551,
200571,
224900,
},
["Rescue Injured Soldier"] = {
47962,
},
["Emergency Repair Kit"] = {
47966,
291601,
},
["Soldier Rescued"] = {
47967,
47968,
},
["Tune Up!"] = {
47969,
},
["Blood of Loguhn"] = {
47970,
},
["The Liquid Fire of Elune: Blue Fire"] = {
47972,
},
["Warlord's Bulwark"] = {
47975,
},
["Scourge Conversion Beam"] = {
47976,
},
["Magic Broom"] = {
47977,
},
["Open Dun Argol Cage"] = {
47978,
},
["Recall Passengers"] = {
47980,
},
["Hippogryph Taxi to Wintergarde"] = {
48013,
},
["Demonic Circle"] = {
48018,
60854,
62037,
104163,
149989,
227724,
227725,
227726,
227732,
237249,
268358,
1213640,
},
["Demonic Circle: Teleport"] = {
48020,
1213645,
1262866,
},
["Ley Line Attunement Crystal"] = {
48021,
},
["Release Soul"] = {
48022,
1314358,
},
["Headless Horseman's Mount"] = {
48025,
},
["Black War Elekk"] = {
48027,
},
["Reclusive Runemaster Quest Complete"] = {
48028,
},
["Brewmaiden Spotlight"] = {
48032,
},
["Black Brewmaiden Spotlight"] = {
48033,
},
["Destroy Wintergarde Structure"] = {
48034,
48035,
},
["Summon the Brewmaiden"] = {
48041,
68270,
101286,
178422,
286577,
},
["Summon the Black Brewmaiden"] = {
48042,
68271,
101285,
286542,
286555,
},
["Orb Visual"] = {
48044,
},
["Use Camera"] = {
48046,
},
["Iron Dwarf Snapshot Credit"] = {
48047,
},
["Orb Channel"] = {
48048,
},
["You're a ...! (Effects3)"] = {
48050,
},
["Imbue Offering"] = {
48052,
},
["Ensnare"] = {
48053,
99800,
},
["Start Gortok Event"] = {
48055,
},
["Spirit of Competition: Participant (Effect)"] = {
48056,
},
["Spirit of Competition: Winner (Effect)"] = {
48057,
},
["Crystal Bloom"] = {
48058,
},
["Place Offering"] = {
48059,
50564,
121172,
179799,
179800,
325839,
325842,
},
["Jin'arrak Feeds"] = {
48060,
},
["Summon Offering Bunny"] = {
48061,
},
["Iron Rune Overseer Disguise"] = {
48064,
},
["Seed Pod"] = {
48082,
},
["Raven Priest Visual"] = {
48083,
},
["Intense Cold"] = {
48094,
48095,
},
["Crystalfire Breath"] = {
48096,
57091,
},
["Heating Up"] = {
48107,
195989,
201157,
224586,
224588,
346513,
423896,
},
["Hot Streak!"] = {
48108,
371924,
},
["Nature's Swiftness Cooldown Reduction (Shaman)"] = {
48109,
},
["Scroll of Intellect"] = {
48114,
},
["Scroll of Versatility"] = {
48116,
},
["Scroll of Recall"] = {
48129,
48248,
60320,
60321,
60322,
60323,
60324,
60325,
60326,
60327,
60328,
60329,
60330,
60331,
60332,
60333,
60334,
60335,
},
["Poison Breath"] = {
48133,
59271,
63226,
63551,
144892,
454831,
454832,
470826,
470827,
1307204,
},
["Acid Splatter"] = {
48136,
59272,
183401,
183407,
183417,
202447,
202448,
},
["Cannibalize Meat Visual"] = {
48141,
},
["Forgotten Aura"] = {
48143,
},
["Players Won - A - Summon Dark Iron Dwarf Plans"] = {
48145,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Bunny Immolation"] = {
48150,
},
["Raven Guard"] = {
48154,
220982,
},
["Spirit of Competition: Participant"] = {
48163,
},
["Spirit of Competition: Winner"] = {
48164,
},
["Inner Fire"] = {
48168,
165720,
423539,
423543,
423547,
427346,
427347,
428916,
428932,
429091,
429103,
429158,
429159,
430189,
444608,
1240031,
},
["Haunt"] = {
48181,
171788,
183357,
1238499,
1238607,
1238767,
1238768,
1238918,
1239196,
},
["Blessing of the Light"] = {
48183,
54323,
220058,
},
["Arugal Channel"] = {
48185,
},
["Brewmaiden Despawn Control Aura"] = {
48186,
286718,
},
["You're a...! (Player Test #2)"] = {
48187,
},
["Flask of Blight"] = {
48188,
},
["You're a ...! (Player Test #2 possess me)"] = {
48192,
},
["Jin'arrak Kill Credit"] = {
48194,
},
["Emerald Lasher Emerge"] = {
48195,
},
["Blighted"] = {
48196,
178175,
268452,
268459,
289012,
290224,
323292,
1242597,
1271199,
},
["Righteous Fire"] = {
48198,
334936,
335481,
338556,
1227162,
1248715,
1307443,
1307446,
1307447,
1307449,
1316402,
1316403,
1316404,
1316405,
1320624,
1320642,
},
["Find Zombie"] = {
48199,
},
["Healer Aura"] = {
48200,
},
["Throw Blight"] = {
48201,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo Delivered"] = {
48203,
48204,
},
["Bitter Brew"] = {
48208,
68272,
110168,
118256,
},
["Blight Bomb"] = {
48211,
48212,
69582,
71088,
83021,
289897,
289898,
},
["Dragonflayer Crone Fire"] = {
48213,
},
["Sampling Energy"] = {
48218,
},
["Rogues Deck"] = {
48221,
48234,
48235,
48236,
48238,
92241,
},
["Crush"] = {
48222,
48223,
48224,
49639,
50234,
59330,
64146,
64147,
65038,
65201,
73166,
106382,
106384,
106385,
122082,
122774,
123848,
124068,
137504,
138765,
150660,
151446,
151447,
151963,
152417,
152486,
152489,
165783,
165956,
165957,
166839,
175012,
180183,
180184,
187819,
188081,
188887,
192373,
195350,
216348,
220626,
226287,
229024,
235935,
250685,
250686,
251450,
254093,
254094,
257254,
260282,
260508,
270818,
272348,
272746,
273664,
278193,
283604,
283606,
283609,
283610,
289906,
297301,
303165,
303820,
307471,
307476,
313938,
317027,
326399,
334961,
356888,
358784,
358968,
358969,
372056,
401361,
429021,
435794,
445879,
446131,
446136,
450100,
450101,
450102,
450103,
450104,
455975,
456649,
1213850,
1213852,
1213853,
1213854,
1215267,
1249707,
1258260,
1258264,
1258474,
1266814,
1266957,
1266964,
1266985,
1267026,
1320888,
1320889,
},
["Execute Forsaken Prisoner"] = {
48227,
},
["Grab Skeleton"] = {
48232,
48285,
},
["Swords Deck"] = {
48239,
48240,
48242,
48244,
92242,
},
["Head Slash"] = {
48245,
},
["Ball of Flame"] = {
48246,
},
["Mysterious Tarot"] = {
48247,
},
["Brewfest Brew Toss"] = {
48249,
},
["Risky Feint"] = {
48250,
},
["Prototype Neural Needle"] = {
48252,
},
["Prototype Neural Needle Impact"] = {
48254,
},
["Withering Roar"] = {
48256,
59267,
183270,
241962,
253433,
253787,
330118,
},
["Call Flames"] = {
48258,
76325,
95855,
102153,
102156,
129566,
138607,
},
["Rune of Asvior"] = {
48262,
},
["Veteran of the Third War"] = {
48263,
316714,
},
["Rune of Ubbi"] = {
48264,
},
["Death's Advance"] = {
48265,
124285,
245256,
311984,
343257,
441749,
441751,
441752,
},
["Ritual Preparation"] = {
48267,
459296,
},
["Container of Rats"] = {
48268,
},
["Summon Ritual Channeler 1"] = {
48271,
},
["Let Them Not Rise!: Summon Rat"] = {
48272,
},
["Summon Ritual Channeler 2"] = {
48274,
},
["Summon Ritual Channeler 3"] = {
48275,
},
["Ritual of the Sword"] = {
48276,
54148,
54159,
},
["Ritual Strike"] = {
48277,
48331,
59930,
},
["Whirling Speed"] = {
48279,
},
["Harpoon Throw"] = {
48283,
343058,
},
["Throw Skeleton"] = {
48284,
},
["Grievous Slash"] = {
48286,
224701,
},
["Powerful Bite"] = {
48287,
59840,
135340,
210575,
270595,
},
["Mace Smash"] = {
48288,
50731,
123649,
},
["Onslaught Riding Crop"] = {
48290,
},
["Fetid Rot"] = {
48291,
59300,
193367,
204910,
204911,
228397,
228838,
232408,
},
["Dark Slash"] = {
48292,
169621,
193211,
247157,
},
["Flamebringer's Chain"] = {
48293,
},
["Bane"] = {
48294,
48295,
59301,
59302,
193460,
193463,
193465,
193513,
},
["Control Blight Spreader"] = {
48296,
},
["Hand Over Reins"] = {
48297,
49285,
},
["Fresh Remounts: Plague Spigot"] = {
48298,
},
["Fresh Remounts: Skeletal Warhorse Transform"] = {
48304,
},
["Gossip NPC Appearance - All, Spirit of Competition"] = {
48305,
},
["Choose Spirit"] = {
48306,
},
["Channel Ymiron -> Spirit"] = {
48307,
},
["King Spirit 01 Visual"] = {
48308,
},
["Cure Infection"] = {
48309,
334204,
},
["Transitus Shield Beam"] = {
48310,
},
["King Spirit 02 Visual"] = {
48311,
},
["King Spirit 03 Visual"] = {
48312,
},
["King Spirit 04 Visual"] = {
48313,
},
["Hyena Stalking Search Periodic"] = {
48314,
},
["Hyena Stalking Search Effect"] = {
48315,
},
["Channel Spirit -> Ymiron"] = {
48316,
},
["Nightmare"] = {
48319,
96670,
109955,
151174,
162802,
200180,
209769,
209911,
210314,
233168,
373391,
373394,
386648,
},
["Outhouse"] = {
48321,
48339,
},
["Indisposed"] = {
48323,
53017,
},
["Indisposed II"] = {
48324,
},
["Summon Grom'thar the Thunderbringer"] = {
48328,
},
["Create Amberseeds"] = {
48330,
},
["Going Ape!"] = {
48332,
},
["Going Ape"] = {
48333,
120210,
120213,
121513,
289050,
},
["Tur's Chains"] = {
48334,
48398,
48399,
},
["Outhouse II"] = {
48340,
},
["Indisposed III"] = {
48341,
},
["Stun Self"] = {
48342,
50839,
85379,
85751,
88040,
94563,
191863,
287385,
409291,
},
["Groan"] = {
48343,
},
["Transitus Shield Beam Branch (L to R)"] = {
48344,
},
["Siegesmith Bombs"] = {
48345,
},
["A Means to an End: Summon Levine Family Termite"] = {
48346,
},
["Bombard the Ballistae: FX Master"] = {
48347,
},
["Emote Talk Exclamation"] = {
48348,
},
["Emote Point"] = {
48349,
},
["Bombard the Ballistae: Ballista Bow"] = {
48351,
},
["Bombard the Ballistae: Ballista Frame"] = {
48352,
},
["Bombard the Ballistae: Ballista Missile"] = {
48353,
},
["Bombard the Ballistae: Ballista Wheel"] = {
48354,
},
["Wintergarde Invisibility Type A"] = {
48355,
},
["See Wintergarde Invisibility"] = {
48356,
},
["Wintergarde Invisibility Type B"] = {
48357,
},
["See Wintergarde Invisibility Type B"] = {
48358,
},
["Tua'kea's Breathing Bladder"] = {
48359,
},
["Damage"] = {
48360,
106550,
250589,
326667,
332133,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Rescue Villager"] = {
48363,
},
["Wintergarde Gryphon Commander"] = {
48365,
},
["Tree of Life"] = {
48371,
53691,
180987,
193180,
282298,
282976,
},
["Puncture Wound"] = {
48374,
70278,
81087,
175987,
184252,
191231,
222786,
},
["Transitus Shield Beam Branch (R to L)"] = {
48375,
},
["Hammer Blow"] = {
48376,
52773,
},
["Nightmare Effect"] = {
48379,
},
["Spirit Fount"] = {
48380,
48381,
59320,
59321,
},
["Outhouse Groans"] = {
48382,
},
["Create Spirit Fount Beam"] = {
48385,
},
["Summon Spirit Fount"] = {
48386,
},
["Transitus Shield Beam Impact Center"] = {
48387,
},
["Call Wintergarde Gryphon"] = {
48388,
},
["Drop Off Villager"] = {
48397,
},
["Carrot on a Stick"] = {
48401,
48534,
48556,
},
["Crow Speed"] = {
48403,
},
["Wintergarde Gryphon Station Marker"] = {
48404,
},
["Spirit of Competition"] = {
48406,
},
["Essence of Competition"] = {
48408,
},
["Rune Detonation"] = {
48416,
48419,
55030,
55031,
62526,
62527,
},
["Strip Detect Drakuru 04"] = {
48417,
},
["Levine Family Termites"] = {
48427,
},
["Throw Bone Boulder"] = {
48430,
},
["Smoldering Flames"] = {
48454,
48460,
288924,
},
["Apothecary's Burning Water"] = {
48455,
},
["Shredder Smoke"] = {
48456,
},
["Shredder Sparks"] = {
48457,
},
["Shredder Sparks Periodic"] = {
48458,
},
["Shredder Aura"] = {
48471,
},
["Transform - Stabled Pet Appearance"] = {
48478,
},
["Verdant Torch"] = {
48481,
},
["Infected Wounds"] = {
48484,
58180,
172733,
177144,
177335,
177336,
202214,
345208,
345209,
354571,
1259113,
},
["Onslaught Deckhand: Water Bucket"] = {
48490,
},
["Shoot Magic Arrow"] = {
48497,
48530,
},
["Transform - Valiance Keep Footman Spectator"] = {
48498,
},
["Eclipse (Solar)"] = {
48517,
},
["Eclipse (Lunar)"] = {
48518,
},
["Sinner's Folly Fire Bunny: Periodic Fire Aura"] = {
48522,
},
["Ride Shredder"] = {
48533,
60944,
65765,
272851,
283035,
288616,
},
["Short Circuit"] = {
48548,
51832,
52177,
61513,
65865,
257879,
266031,
266032,
266034,
267068,
267069,
277318,
277334,
277338,
291169,
299822,
300879,
301155,
301158,
361544,
397918,
430120,
474487,
474490,
474492,
1299991,
},
["Ashes of Vordrassil"] = {
48549,
},
["Summon Ursoc's Spirit"] = {
48550,
},
["Vengeful Stormhammer"] = {
48551,
48552,
48553,
},
["Skybreaker Whip"] = {
48555,
},
["Backfire"] = {
48558,
138619,
284516,
460386,
460388,
1234014,
1234027,
1234029,
},
["Shadowfury Visual"] = {
48582,
},
["Stone Strike"] = {
48583,
126218,
317877,
},
["Summon Avenging Spirit Summoner"] = {
48586,
48587,
48588,
48589,
},
["Avenging Spirits"] = {
48590,
},
["Periodic Heal Full Health Self"] = {
48591,
468568,
},
["Summon Avenging Spirit"] = {
48592,
48593,
},
["Summon Flamebringer"] = {
48595,
},
["Spirit Dies"] = {
48596,
},
["Ride Flamebringer Cue"] = {
48598,
},
["Rune of Binding"] = {
48599,
48601,
},
["Ride Flamebringer"] = {
48600,
},
["High Executor's Branding Iron"] = {
48603,
},
["Overclock"] = {
48604,
293930,
293938,
299588,
367561,
434415,
446764,
450453,
453617,
468246,
472457,
1260647,
},
["Flamebringer Summon Cue"] = {
48606,
},
["Shredder Delivery"] = {
48610,
},
["Summon Dalronn Ghost"] = {
48612,
},
["Summon Skarvald Ghost"] = {
48613,
},
["Torture the Torturer: High Executor's Branding Iron Impact"] = {
48614,
},
["Obsidian Essence"] = {
48616,
},
["Despawn Shredder"] = {
48617,
289361,
},
["Log Ride Alliance 01"] = {
48621,
},
["Alliance Log Ride 01 Begin"] = {
48622,
},
["Birth Dead Visual"] = {
48624,
},
["Collecting Strange Ore"] = {
48625,
},
["Summon Gauntlet Mobs Periodic"] = {
48630,
59275,
},
["Summon Ymirjar Warrior - W"] = {
48631,
48632,
},
["Summon Ymirjar Harpooner - W"] = {
48633,
},
["Summon Ymirjar Harpooner - E"] = {
48634,
},
["Summon Ymirjar Witch Doctor - W"] = {
48635,
},
["Summon Ymirjar Witch Doctor - E"] = {
48636,
},
["Launch Harpoon Trigger"] = {
48641,
},
["Launch Harpoon"] = {
48642,
51368,
292968,
298490,
298493,
},
["Pet Toy - Fetch Ball - Change Action Trigger"] = {
48646,
399049,
},
["Banshee's Magic Mirror"] = {
48648,
48679,
},
["Pet Toy - Fetch Ball - Come Here"] = {
48649,
244349,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Summon Ducal's Horse"] = {
48651,
},
["Ducal's Horse Trigger"] = {
48652,
},
["Horse Trigger - NPC"] = {
48653,
},
["The Perfect Dissemblance: Summon Priest's Footman"] = {
48654,
},
["The Perfect Dissemblance: Summon Player's Footman & Credit Credit"] = {
48655,
},
["Burning Oil"] = {
48677,
48764,
125427,
125428,
126528,
132737,
262612,
278119,
295347,
417499,
417500,
464973,
},
["Mount Ducal's Horse"] = {
48678,
},
["Summon Silverbrook Worgen"] = {
48681,
},
["Escape from Silverbrook - Periodic Dummy"] = {
48682,
},
["Escape from Silverbrook Periodic"] = {
48683,
},
["Imbue Power"] = {
48685,
300968,
},
["Bloody Explosion Breath"] = {
48686,
56840,
},
["The Perfect Dissemblance: Quest Completion Script"] = {
48692,
},
["The Perfect Dissemblance: Quest Completion"] = {
48693,
},
["Imbue Power Shield State"] = {
48695,
},
["Summon Spirit of Competition"] = {
48704,
},
["Pet Toy - Fetch Ball - Has Ball"] = {
48708,
},
["Spirit of Competition Despawn Control Aura"] = {
48709,
},
["Summon Freed Alliance Scout"] = {
48710,
},
["Destructive Ward"] = {
48711,
},
["Rod of Compulsion"] = {
48712,
},
["Compelled"] = {
48714,
},
["Summon Smoldering Skeleton"] = {
48715,
},
["Summon Smoldering Construct"] = {
48718,
},
["Rope Pet Leash"] = {
48722,
},
["The Denouncement: Commander Jordan Kill Credit"] = {
48723,
},
["The Denouncement: Commander Jordan On Death"] = {
48724,
},
["The Denouncement: Lead Cannoneer Zierhut Kill Credit"] = {
48725,
},
["The Denouncement: Lead Cannoneer Zierhut On Death"] = {
48726,
},
["The Denouncement: Blacksmith Goodman Kill Credit"] = {
48727,
},
["The Denouncement: Blacksmith Goodman On Death"] = {
48728,
},
["The Denouncement: Stable Master Mercer Kill Credit"] = {
48729,
},
["The Denouncement: Stable Master Mercer On Death"] = {
48730,
},
["Quarterflash's Homing Bot"] = {
48731,
},
["Mine Explosion"] = {
48732,
},
["Destructive Pulse"] = {
48733,
},
["Destructive Barrage"] = {
48734,
},
["Destructive Ward Powerup"] = {
48735,
},
["Replacement Bot"] = {
48737,
},
["Stamp Out Necromantic Rune"] = {
48738,
},
["Winterfin First Responder"] = {
48739,
},
["Place Dynamite"] = {
48740,
},
["Planting Wintergarde Mine Bomb"] = {
48741,
},
["Wintergarde Mine Explosion"] = {
48742,
},
["Upper Wintergarde Mine Credit"] = {
48744,
},
["Lower Wintergarde Mine Credit"] = {
48745,
},
["Tap Upper Mine"] = {
48746,
},
["Tap Lower Mine"] = {
48747,
},
["Absorb Image"] = {
48748,
},
["Alliance Log Ride Begin"] = {
48749,
},
["Burning Depths Necrolyte Image"] = {
48750,
},
["Log Ride Alliance 00"] = {
48751,
},
["Bear Fishing"] = {
48752,
224216,
245603,
249045,
},
["A Fall from Grace: Bell Rung Dummy Aura"] = {
48753,
},
["Teleport to Nexus Rings DND"] = {
48755,
},
["A Fall from Grace: Ring Kissed Dummy Aura"] = {
48756,
},
["A Fall from Grace: Summon High Abbot Landgren"] = {
48757,
},
["Summon Fishing Target"] = {
48758,
224214,
},
["A Fall from Grace: Bunny Force Cast"] = {
48759,
},
["Teleport to Coldarra DND"] = {
48760,
},
["Scarlet Raven Priest Image"] = {
48761,
48763,
},
["A Fall from Grace: Scarlet Raven Priest Image - Master"] = {
48762,
},
["A Fall from Grace: Quest Completion"] = {
48765,
},
["A Fall from Grace: Quest Completion Script"] = {
48769,
},
["Serinar's Vision"] = {
48770,
},
["A Fall from Grace: Kill Credit"] = {
48771,
},
["Remove Serinar's Disguise and Sight"] = {
48772,
},
["A Fall from Grace: High Abbot Ride Vehicle"] = {
48773,
},
["A Fall from Grace: Quest Accept"] = {
48774,
},
["Healing Beam"] = {
48775,
98319,
98320,
98321,
98325,
98326,
98327,
261540,
262631,
},
["Acherus Deathcharger"] = {
48778,
445194,
},
["Start Shredder"] = {
48779,
},
["Small Fire"] = {
48780,
151561,
174148,
},
["Neltharion's Flame Fire Bunny: Periodic Fire Aura"] = {
48786,
},
["Neltharion's Flame"] = {
48790,
},
["Fern Feeder Missile"] = {
48791,
},
["Icebound Fortitude"] = {
48792,
58130,
58837,
66023,
292152,
},
["Fern Feeder Missile Effect"] = {
48793,
},
["Cast Net"] = {
48794,
54997,
213977,
1258139,
},
["Fern Feeder Visual"] = {
48795,
},
["Wintergarde Invisibility Type C"] = {
48796,
},
["See Wintergarde Invisibility Type C"] = {
48797,
},
["Invisible Stalker Fern Feeder Missile"] = {
48798,
},
["Invisible Stalker Fern Feeder Missile Effect"] = {
48799,
},
["Runic Healing Injector"] = {
48807,
67489,
},
["Binding Death"] = {
48808,
},
["Binding Life"] = {
48809,
},
["Despawn Forgotten Soul"] = {
48811,
},
["Renew Skirmisher"] = {
48812,
},
["Kill Credit"] = {
48813,
51111,
52030,
52039,
52220,
52224,
52228,
52253,
52346,
52590,
52675,
52680,
53101,
55960,
59591,
59876,
60040,
60042,
63566,
64096,
64506,
65184,
66028,
66788,
67776,
68331,
68663,
70010,
70582,
70584,
70615,
71012,
71451,
73118,
74898,
75081,
75385,
75515,
76131,
77422,
77550,
77572,
77683,
78014,
78108,
78282,
78304,
78513,
83996,
84187,
84196,
84203,
84345,
84565,
85362,
85363,
85364,
85366,
85595,
85946,
88127,
88241,
88266,
88270,
88617,
88618,
88817,
88818,
89096,
89179,
89193,
89324,
89407,
89563,
89576,
89694,
90430,
91122,
91883,
92273,
92274,
92312,
92327,
92344,
92439,
92611,
93062,
93107,
93694,
94439,
94534,
94671,
97409,
97663,
97929,
97938,
98157,
98436,
98548,
98824,
99065,
102384,
102469,
102725,
102732,
102772,
102786,
102932,
103449,
103746,
103810,
104326,
104902,
104983,
105189,
105675,
106032,
106033,
106482,
106703,
118567,
125462,
142678,
149127,
151734,
151840,
151843,
153416,
153806,
153983,
153984,
153988,
153989,
154332,
154371,
155384,
155820,
156146,
156223,
156285,
156517,
156534,
156544,
156630,
156672,
156684,
156701,
156702,
156762,
156836,
156851,
156903,
157468,
157469,
157470,
157471,
157934,
158610,
159732,
160075,
161430,
161431,
162528,
162885,
162886,
162990,
165211,
165238,
167803,
169852,
170979,
176096,
177209,
177210,
177274,
177717,
177718,
180316,
181016,
181256,
181385,
183970,
185154,
185427,
185711,
186259,
186261,
186485,
188445,
188662,
188731,
189528,
189529,
189530,
191680,
197329,
197423,
198244,
198514,
198548,
199643,
199679,
202320,
202322,
202412,
202525,
202529,
202684,
203758,
204252,
204327,
205512,
206723,
207800,
207893,
209825,
209918,
210017,
210019,
210020,
210520,
211567,
211635,
212771,
213381,
216244,
216406,
216535,
220483,
224658,
227454,
227853,
227855,
228175,
228357,
228873,
228885,
228897,
229085,
229113,
229484,
229551,
229648,
229825,
229972,
229973,
230365,
230380,
230675,
230863,
230864,
230865,
230972,
231247,
231373,
231800,
231906,
232615,
232779,
232888,
233082,
233083,
233084,
233085,
233086,
233088,
233121,
233123,
233156,
233330,
233456,
233483,
234088,
234198,
234215,
234218,
234306,
234520,
234614,
239394,
239488,
240221,
240233,
240240,
240601,
241218,
241230,
241279,
241336,
242120,
242158,
242986,
243063,
243334,
243344,
243370,
243371,
243381,
243636,
243684,
244023,
244077,
244175,
244178,
244179,
244308,
244391,
244500,
244516,
244999,
245007,
245431,
245720,
245823,
245838,
245945,
245989,
245999,
246000,
246113,
246221,
247001,
247276,
247516,
248137,
248153,
248159,
248620,
248629,
248644,
248954,
249809,
249914,
249975,
250748,
250749,
250750,
250835,
250836,
251072,
251138,
251157,
251158,
251198,
251277,
251299,
251442,
251443,
252371,
252579,
252593,
252931,
252933,
253043,
253075,
253195,
253311,
253641,
253758,
253848,
253957,
254005,
254006,
254007,
254102,
254546,
254547,
254548,
254549,
254550,
254836,
254982,
254983,
256110,
256114,
256115,
256117,
256118,
256147,
256307,
256559,
256603,
258664,
258667,
258809,
261205,
261822,
261979,
262597,
262680,
262871,
262881,
263145,
265185,
265186,
265715,
265959,
266028,
266076,
267079,
267370,
267371,
267372,
267839,
268676,
268677,
268678,
268679,
268680,
268681,
268682,
268683,
268684,
268890,
268891,
268892,
269122,
269647,
269952,
271252,
272132,
272170,
272628,
273314,
273572,
273791,
274617,
275608,
276937,
277202,
277380,
278651,
278790,
278835,
278836,
279299,
280088,
280089,
280533,
280534,
280777,
280794,
280808,
280960,
281134,
281341,
281873,
282666,
282780,
282923,
283515,
283817,
283913,
283948,
283950,
283951,
283969,
284153,
284154,
284191,
284220,
284843,
285741,
285770,
285844,
286189,
287040,
287041,
287454,
287781,
288352,
288358,
288811,
289476,
290189,
290684,
290773,
290831,
290847,
291319,
291493,
291567,
292584,
292816,
293971,
294041,
296371,
296622,
296664,
297246,
298059,
298706,
298994,
299236,
299282,
299444,
299620,
299695,
299701,
299930,
299931,
300097,
300099,
300114,
300202,
300622,
301194,
301195,
301936,
302374,
302446,
303869,
303889,
304684,
304864,
304903,
304973,
305021,
305686,
305706,
305744,
305762,
305765,
305823,
305855,
305856,
305890,
306298,
306400,
306935,
306976,
307203,
307304,
309037,
309557,
309782,
310114,
311039,
311970,
311973,
312015,
314808,
315046,
315211,
315853,
315854,
315868,
315903,
315969,
316015,
316017,
316699,
316962,
316963,
316965,
316966,
316967,
317148,
317193,
317194,
317584,
317585,
317586,
317682,
317835,
317836,
317942,
317981,
318447,
319099,
319185,
319194,
319599,
319926,
320023,
320157,
321172,
322060,
323046,
325459,
325634,
325636,
326277,
326279,
326280,
326560,
326582,
326665,
326666,
326742,
326743,
327151,
327695,
327841,
329735,
330088,
330090,
330091,
330851,
331593,
331595,
331596,
331597,
331797,
331853,
331854,
331855,
331856,
333017,
335490,
335678,
336520,
336596,
336597,
338445,
339823,
340009,
340065,
340066,
342089,
342090,
342091,
342092,
342095,
342096,
342097,
342098,
342115,
342164,
342295,
343767,
343930,
343951,
343989,
343990,
344040,
344054,
344056,
344082,
344083,
344084,
344086,
344102,
344103,
344104,
344106,
344152,
344173,
344175,
344176,
344184,
344185,
344186,
344188,
344189,
344190,
344191,
344192,
344193,
344194,
344195,
344196,
344197,
344198,
344199,
344200,
344534,
344539,
344540,
344541,
344542,
344547,
344554,
344573,
344891,
345205,
345206,
345216,
345435,
345437,
345584,
345585,
345586,
345588,
345590,
345591,
345592,
345593,
345677,
345679,
345712,
345728,
345738,
345761,
345868,
345878,
345879,
345880,
345881,
345882,
345884,
345900,
345973,
346124,
346362,
346372,
346373,
347365,
347558,
347567,
347568,
347570,
347571,
347584,
347627,
347866,
347867,
348067,
348280,
348440,
348491,
350545,
351984,
352189,
352738,
353542,
354415,
355177,
355188,
355803,
355808,
355817,
357679,
358737,
359007,
359440,
360564,
360749,
360773,
360974,
361507,
361534,
361537,
361578,
361617,
361619,
363005,
364457,
364597,
364598,
364600,
364601,
365906,
365917,
368717,
368727,
368730,
368833,
368836,
368877,
369381,
369383,
369825,
369867,
370334,
370395,
370809,
371819,
372346,
372507,
372673,
372678,
372709,
372732,
372744,
372804,
373653,
373654,
376307,
376309,
377134,
377769,
377975,
384166,
387271,
387345,
387351,
387353,
392816,
395611,
396618,
396725,
397369,
397533,
398262,
398920,
398921,
404143,
405456,
407093,
414290,
414294,
420802,
421525,
426338,
428380,
431604,
433217,
438574,
438575,
447067,
447081,
447110,
456372,
456373,
456374,
456375,
456376,
456377,
456378,
456380,
456381,
456383,
456384,
456385,
456386,
456387,
456388,
1214460,
1214462,
1214925,
1219013,
1219360,
1224907,
1225345,
1225767,
1227170,
1227609,
1228054,
1232985,
1233378,
1237706,
1240873,
1240880,
1241265,
1245684,
1245686,
1245703,
1249396,
1249485,
1249617,
1250310,
1259238,
1260043,
1267119,
1270270,
1280063,
1280922,
1285209,
1285212,
1287692,
1293378,
1295153,
},
["See Death's Door"] = {
48814,
},
["Create Murkweed Elixir"] = {
48828,
},
["Forgotten Peasant Credit"] = {
48829,
},
["Forgotten Rifleman Credit"] = {
48830,
},
["Forgotten Knight Credit"] = {
48831,
},
["Forgotten Captain Credit"] = {
48832,
},
["Renew Infantry"] = {
48845,
},
["Feral Fury"] = {
48848,
144865,
324835,
324836,
327144,
327146,
},
["Fearsome Roar"] = {
48849,
59422,
143426,
380730,
1245765,
},
["Vengeful Bite"] = {
48850,
},
["Grave Strike"] = {
48851,
48852,
59079,
59080,
},
["Healing Purity"] = {
48855,
},
["Multi Slash"] = {
48856,
},
["High Commander Halford Wyrmbane: Westguard Keep to Wintergarde Keep Taxi"] = {
48862,
},
["Healing Splendor"] = {
48863,
},
["Aura of the Forgotten"] = {
48864,
},
["Perfumed Grace"] = {
48865,
},
["Orik's Song"] = {
48866,
},
["Maddened Flailing"] = {
48867,
},
["Skycaller's Swiftness"] = {
48868,
48874,
},
["Bambina's Vengeance"] = {
48869,
},
["Summon Draknid Spiders Trigger"] = {
48870,
},
["Mangling Slash"] = {
48873,
},
["Beast's Mark"] = {
48876,
48877,
59233,
59237,
},
["Piercing Slash"] = {
48878,
},
["Refurbished Shredder Key"] = {
48881,
},
["Spirits Redeemed"] = {
48882,
},
["Pyroblast Cinnamon Ball"] = {
48889,
},
["G.N.E.R.D.S."] = {
48890,
},
["Soothing Spearmint Candy"] = {
48891,
},
["Chewy Fel Taffy"] = {
48892,
},
["Blue Smoke"] = {
48901,
},
["Runed Giant Run Pulse"] = {
48903,
},
["Runed Giant Run Pulse Effect"] = {
48904,
},
["Who Are They: Cast from Questgiver"] = {
48917,
},
["Geist Wall Stand"] = {
48918,
},
["Geist Wall Jump"] = {
48919,
},
["Grievous Bite"] = {
48920,
279362,
1214068,
},
["Geist Wall Walk"] = {
48930,
},
["Swift Zhevra"] = {
48954,
49322,
},
["Recruit A Friend Summon Effect"] = {
48955,
},
["Horde Log Ride 01 Begin"] = {
48960,
},
["Log Ride Horde 00"] = {
48961,
},
["Ember Bolt Periodic"] = {
48964,
},
["Call of the Duskbringer"] = {
48966,
48967,
48968,
48969,
48970,
48971,
48973,
140453,
},
["Ember Bolt"] = {
48972,
},
["Burn Corpse"] = {
48974,
58515,
85555,
136711,
155377,
155379,
155731,
170933,
180071,
252452,
443881,
},
["Throw Saw Blade"] = {
48984,
},
["Sparkling Smile"] = {
49007,
},
["Obliterate"] = {
49020,
56061,
67725,
72360,
137747,
148785,
149312,
159335,
171715,
171716,
185173,
193019,
193023,
193024,
196316,
204042,
222024,
276113,
283520,
283521,
295604,
325461,
350733,
355352,
355357,
356292,
358619,
358622,
358640,
358965,
358966,
358982,
445507,
1215568,
1264082,
1264084,
1293553,
1293554,
1293555,
1293556,
1293557,
1293558,
},
["Rabid Maw"] = {
49021,
},
["trapdooropen"] = {
49022,
},
["Dancing Rune Weapon"] = {
49028,
81256,
192566,
377671,
1237032,
1237128,
1264353,
},
["trapdoorclose"] = {
49030,
1318374,
},
["Self Destruct Effect"] = {
49033,
},
["Lichborne"] = {
49039,
50397,
287081,
},
["Eject Master"] = {
49057,
},
["Rocket Bot Attack"] = {
49058,
},
["Horde, Hate Monster (Spar Buddy) (>30% Health)"] = {
49059,
},
["Hallard's Sermon"] = {
49061,
49062,
},
["Ignite Fuel"] = {
49063,
135862,
135868,
135872,
},
["Summon Frigid Ghoul"] = {
49068,
},
["Steam Tank Control"] = {
49078,
},
["Summon Smoke Cloud"] = {
49079,
},
["Ruby Inferno"] = {
49080,
49426,
},
["Drop Off Soldier"] = {
49081,
},
["Ruby Inferno Strafe Spawn"] = {
49082,
},
["Ruby Inferno Strafe Effect"] = {
49083,
},
["Venture Straggler Credit"] = {
49093,
},
["Out of Body Experience"] = {
49097,
},
["Grizzly Hills - Quest - Arugal Teleport Back"] = {
49098,
},
["Summon Fetid Troll Corpse"] = {
49103,
},
["Summon Hulking Corpse"] = {
49104,
},
["Summon Risen Shadowcaster"] = {
49105,
},
["Vehicle: Warhead Fuse"] = {
49107,
},
["Drop Off Gnome"] = {
49109,
},
["Place Scourge Discombobulater"] = {
49114,
},
["Gnome Overload"] = {
49117,
},
["Gnomeplosion"] = {
49118,
},
["Fire Beam"] = {
49119,
170509,
184699,
246536,
419300,
420234,
421398,
423258,
423649,
423653,
423656,
428886,
1291473,
},
["Plague Wagon Credit"] = {
49122,
},
["Plague Wagon Kill Credit"] = {
49123,
},
["Test Quest Credit - Exit Vehicle Spell"] = {
49124,
},
["Infect Troll"] = {
49125,
},
["Raise Ghoul"] = {
49126,
217050,
217069,
},
["Arugal Event Channel"] = {
49128,
},
["Arugal Rotation Channel"] = {
49129,
},
["Arugal Event Invisibility"] = {
49130,
},
["Out of Body Experience Quest Credit"] = {
49131,
},
["Ember Flame (Burning Corpse)"] = {
49132,
},
["Despawn Passengers 2, 3, 4"] = {
49133,
},
["Tranquilizer Dart"] = {
49134,
286378,
465183,
468009,
474272,
1217095,
1292893,
1293370,
1293459,
1293461,
},
["Tatjana Ping"] = {
49135,
},
["Mount Tatjana's Horse"] = {
49138,
},
["Tatjana's Horse Exit Spell"] = {
49159,
},
["Summon Tatjana"] = {
49162,
},
["Perpetual Instability"] = {
49163,
},
["Lycanthropy"] = {
49170,
},
["Violent Instability"] = {
49171,
},
["Wolf Spirit"] = {
49172,
49173,
49180,
},
["Ride Rocket Propelled Warhead"] = {
49177,
},
["Summon Crystal Handler"] = {
49179,
},
["Warhead Fuse"] = {
49181,
},
["Howling Blast"] = {
49184,
53536,
61061,
61066,
79896,
107116,
165740,
172750,
237680,
283498,
283501,
310386,
314864,
315937,
316800,
},
["7th Legion Chain Gun"] = {
49190,
49191,
},
["Vengeful Nether Drake"] = {
49193,
},
["Ruby Arrow"] = {
49197,
},
["Ruby Arrow Periodic"] = {
49199,
},
["Summon Gargoyle"] = {
49206,
52602,
61777,
317250,
1242147,
},
["Defending Wyrmrest Temple: Summon Wyrmrest Defender"] = {
49207,
},
["Ember Flame Strafe Spawn"] = {
49209,
},
["Ember Flame Strafe Effect"] = {
49210,
},
["Ember Flame"] = {
49211,
},
["Defending Wyrmrest Temple: Character Script Cast From Gossip"] = {
49213,
},
["Self-Destruct"] = {
49215,
49216,
158644,
174486,
177032,
185149,
296522,
302096,
363201,
394161,
394165,
449397,
1230302,
1230334,
1246318,
1246926,
1252803,
},
["Start Self-Destruct Sequence"] = {
49218,
},
["Create Eternal Air"] = {
49234,
},
["Ruby Blast"] = {
49241,
},
["Create Eternal Fire"] = {
49244,
},
["Create Eternal Water"] = {
49245,
},
["Create Eternal Shadow"] = {
49246,
},
["Create Eternal Life"] = {
49247,
},
["Create Eternal Earth"] = {
49248,
},
["Dismount"] = {
49249,
162175,
162570,
164493,
165505,
175755,
215641,
226801,
316404,
371419,
377042,
442986,
443007,
443012,
473551,
1246642,
1258776,
1294988,
},
["Warhead Eject"] = {
49251,
},
["Smelt Cobalt"] = {
49252,
},
["Wyrmrest Defender Mount"] = {
49256,
},
["Alliance Boat to Torpedo"] = {
49257,
},
["Smelt Saronite"] = {
49258,
},
["Despawn Driver"] = {
49259,
},
["Dismount Passenger"] = {
49261,
50077,
50078,
50079,
50080,
50081,
},
["Warhead Eject Kill Credit"] = {
49262,
},
["Blazing Speed"] = {
49264,
57092,
66179,
101483,
108843,
116592,
126305,
255718,
307055,
389178,
},
["Dangle Wild Carrot"] = {
49266,
},
["Mount Mustang Cue"] = {
49267,
},
["Ride Highland Mustang"] = {
49282,
},
["Wintergarde Gryphon Passenger"] = {
49288,
},
["Summon Crashin' Thrashin' Racer"] = {
49289,
},
["Torpedo Explosion"] = {
49290,
},
["Ruby Corruption"] = {
49292,
101732,
},
["Racer Slam"] = {
49293,
},
["Slam to ME"] = {
49294,
49298,
},
["Slam Hit"] = {
49296,
},
["Racer Rocket Slam"] = {
49297,
},
["Racer Slam, find Target"] = {
49299,
},
["Racer Slam Hit Destination"] = {
49302,
},
["Flight + Speed"] = {
49303,
},
["Summon Frigid Necromancer"] = {
49304,
},
["Teleport to Boss 1 DND"] = {
49305,
},
["Full Mana Regen"] = {
49307,
},
["Utgarde Pinnacle Guantlet Reset Check"] = {
49308,
},
["Proximity Mine Visual"] = {
49310,
},
["Proximity Mine Pulse Visual"] = {
49311,
},
["Tame Shoveltusk"] = {
49312,
},
["Proximity Mine Area Aura"] = {
49313,
},
["Wyrmrest Defender Called"] = {
49314,
},
["Ice Cannon"] = {
49315,
49316,
},
["Players Won - H - Summon Dark Iron Dwarf Plans"] = {
49318,
},
["Scare Highland Mustang"] = {
49319,
},
["Remove Proximity Visual Aura"] = {
49320,
},
["Proximity Mine Explosion"] = {
49321,
156380,
},
["Highland Mustang Spooking Credit"] = {
49323,
},
["Racer Slam Hit (Timing Missile)"] = {
49324,
},
["Racer Slam, resolve"] = {
49325,
},
["Racer Slam, death scene: Driver"] = {
49326,
},
["Racer Slam, death scene: debris"] = {
49327,
},
["Racer Slam, death scene, Driver Over"] = {
49328,
},
["Summon Frigid Ghoul Attacker"] = {
49329,
},
["Mine Detonation"] = {
49330,
},
["Warhead Seeking Mine"] = {
49332,
},
["Ice Prison"] = {
49333,
69708,
69769,
250898,
454786,
454787,
},
["Cannibalize Visual"] = {
49334,
},
["Wyrmrest Defender version 2: Transform into Dragon form"] = {
49335,
},
["Racer Slam, death scene: car flip"] = {
49336,
},
["Racer Slam, death scene: car flip Parent"] = {
49337,
},
["Racer Slam, death scene: car flip fire"] = {
49338,
},
["Horde Kill Credit Torpedo"] = {
49340,
},
["Frost Breath Strafe"] = {
49343,
99745,
},
["Call Emerald Drake"] = {
49345,
},
["Emerald Drake Saddle"] = {
49346,
},
["Planting Ruby Acorn"] = {
49349,
},
["Crashin' Thrashin' Racer Controller"] = {
49352,
},
["Racer Slam, death scene: car flip Get Dest"] = {
49353,
},
["Perpetual Instability Proc"] = {
49355,
},
["Decay Flesh"] = {
49356,
320390,
327548,
327549,
327550,
327551,
},
["Brewfest Mount Transformation"] = {
49357,
},
["Teleport: Stonard"] = {
49358,
},
["Teleport: Theramore"] = {
49359,
292018,
},
["Portal: Theramore"] = {
49360,
121858,
},
["Portal: Stonard"] = {
49361,
121856,
},
["Portal Effect: Theramore"] = {
49362,
},
["Portal Effect: Stonard"] = {
49363,
},
["Return to Earth"] = {
49364,
85390,
85454,
85456,
},
["Destabilize Azure Dragonshrine"] = {
49367,
},
["Racer Slam, death scene, Summon Driver and Flames"] = {
49368,
},
["Wyrmrest Defender: Destabilize Azure Dragonshrine Effect"] = {
49370,
},
["Horde Boat to Torpedo"] = {
49372,
},
["Brewfest Riding Kodo"] = {
49378,
},
["Great Brewfest Kodo"] = {
49379,
},
["RC Car (Red) Look and Pacify"] = {
49384,
},
["Brewfest Ticket Exchange"] = {
49387,
},
["Goblin Warhead"] = {
49389,
},
["Skeleton Invis"] = {
49399,
},
["Summon Player Skeleton"] = {
49400,
},
["Throw Snowball"] = {
49404,
56753,
145361,
191476,
275631,
383353,
383354,
1235404,
},
["Invader Taunt Trigger"] = {
49405,
},
["Invader Taunt Effect"] = {
49406,
},
["Arcane Power State"] = {
49411,
},
["Generic Quest Invisibility 1"] = {
49414,
163465,
382756,
},
["Generic Quest Invisibility 2"] = {
49415,
},
["Generic Quest Invisibility Detection 1"] = {
49416,
262822,
},
["Generic Quest Invisibility Detection 2"] = {
49417,
},
["Ride Emerald Drake Que"] = {
49427,
},
["Control Dog"] = {
49428,
},
["Force Cast Control Dog"] = {
49429,
},
["Skeleton Summon Cue"] = {
49430,
},
["Ride Skeleton Cue"] = {
49433,
},
["Ride Skeleton"] = {
49434,
},
["Racer Slam, death: root and pacify"] = {
49439,
},
["Racer Slam, Slamming"] = {
49440,
},
["Racer Kill Counter"] = {
49444,
},
["Racer Kill Counter Reset"] = {
49446,
},
["Wolvar Net"] = {
49453,
},
["Summon Invader A"] = {
49456,
},
["Summon Invader B"] = {
49457,
},
["Summon Invader C"] = {
49458,
},
["Ride Amber Drake Que"] = {
49459,
},
["Amber Drake Saddle"] = {
49460,
},
["Call Amber Drake"] = {
49461,
},
["Call Ruby Drake"] = {
49462,
},
["Ride Ruby Drake Que"] = {
49463,
},
["Ruby Drake Saddle"] = {
49464,
},
["Mole Machine Portal Schedule"] = {
49466,
},
["Use Direbrew's Remote"] = {
49468,
},
["Summon Mole Machine Hearth PoV Bunny"] = {
49469,
},
["Drink Coffee"] = {
49472,
1224602,
1224604,
},
["Mole Machine Hearth Aura Already Porting"] = {
49476,
},
["Mole Machine Port to Hearth"] = {
49493,
},
["Sober Up"] = {
49494,
177784,
217236,
},
["Alliance Kill Credit Torpedo"] = {
49510,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["RC Car (Any) Look, Vibration"] = {
49516,
},
["Curse of Life"] = {
49527,
59972,
83562,
},
["Shadow Volley"] = {
49528,
59973,
85482,
102992,
148515,
148516,
165418,
222939,
242469,
270930,
270931,
270932,
1305982,
1305983,
},
["Sudden Doom"] = {
49530,
81340,
461135,
},
["Eagle Eyes"] = {
49546,
},
["Man Wintergarde Mini-gun"] = {
49547,
},
["Ice Beam"] = {
49549,
59211,
299748,
299801,
398874,
},
["Call Out Injured Soldier"] = {
49550,
},
["Mindless Ghoul Aggro"] = {
49552,
49553,
},
["Summon Injured Soldier"] = {
49554,
},
["Corpse Explode"] = {
49555,
49618,
59807,
59809,
},
["Pick Up Injured Soldier"] = {
49556,
},
["Ping Rifleman"] = {
49557,
},
["Worg's Blood Elixir"] = {
49559,
},
["Worgen Transform"] = {
49561,
81908,
84798,
189626,
199240,
199241,
199256,
204638,
249098,
304954,
},
["Skytalon Molts"] = {
49566,
},
["Death Grip"] = {
49575,
49576,
51399,
53276,
55719,
57602,
57603,
57604,
61094,
64429,
64430,
64431,
66017,
70564,
75814,
79894,
99123,
101397,
101987,
113021,
117757,
117758,
136934,
143403,
143404,
143405,
168562,
168563,
191650,
214455,
228348,
243487,
243912,
246250,
247679,
278284,
282126,
284345,
284346,
311977,
313629,
313636,
313641,
313642,
359098,
361126,
397224,
397225,
397226,
404852,
404854,
1233502,
1265009,
1265014,
1265314,
},
["Circle of Life: Summon Reincarnated Skytalon"] = {
49581,
},
["Chain Gun Commander"] = {
49584,
},
["Seeds of Nature's Wrath"] = {
49587,
},
["Touch of Life"] = {
49617,
},
["That Which Creates Can Also Destroy: Target Banish"] = {
49620,
},
["Effervescence"] = {
49623,
},
["Brave's Flare"] = {
49625,
},
["Sergeant's Flare"] = {
49634,
},
["Trapper Force Reaction"] = {
49640,
},
["Onslaught Gryphon"] = {
49641,
},
["Onslaught Gryphon Reins"] = {
49642,
},
["Guardian Rune"] = {
49643,
},
["Guardian Strike"] = {
49644,
119843,
},
["Yogg Saron's Presence"] = {
49646,
},
["Summon Fissure"] = {
49648,
},
["Summon Fissure Effect"] = {
49649,
},
["Fissure"] = {
49656,
76785,
76786,
161596,
161597,
161598,
161600,
161605,
162404,
162406,
192522,
193238,
193355,
213214,
213217,
213219,
248583,
364380,
381405,
381440,
381446,
381454,
381597,
381679,
406484,
},
["Shadow Portal Visual"] = {
49666,
433713,
},
["Rift Explosion"] = {
49667,
83992,
},
["Summon Shadowfiend"] = {
49671,
135511,
},
["BOTM - Vendor - Transform -  Alliance"] = {
49672,
},
["BOTM - Vendor - Transform -  Horde"] = {
49673,
},
["Thel'zan's Phylactery"] = {
49674,
},
["Stone Stomp"] = {
49675,
306203,
338863,
},
["Stone Fist"] = {
49676,
338858,
342425,
342599,
357218,
1237071,
},
["Dress Shoes"] = {
49677,
},
["Harpoon Chain"] = {
49679,
49682,
49683,
49684,
},
["Wintergrasp Fighter Vehicle"] = {
49680,
},
["Wintergrasp Vehicle 2"] = {
49681,
},
["Mystery of the Infinite: Script Effect Player Cast Mirror Image"] = {
49686,
},
["Rocket Cluster"] = {
49687,
},
["Front Cannon"] = {
49691,
49692,
49693,
},
["Summon Thel'zan's Phylactery"] = {
49695,
},
["Infected (Visual Only) (Through Death)"] = {
49702,
},
["Cosmetic: Arcane Barrage"] = {
49705,
},
["Cosmetic: Arcane Barrage Impact"] = {
49706,
224254,
},
["Unstable Poison"] = {
49709,
},
["Shadowy Weapon Proc"] = {
49713,
},
["Napalm"] = {
49714,
49716,
53420,
66186,
66195,
147136,
159100,
159315,
164788,
164789,
164790,
164879,
164882,
280140,
280142,
},
["Dark Weapon"] = {
49715,
},
["Rune Fist"] = {
49717,
},
["Wintergrasp Vehicle (Bomber)"] = {
49719,
},
["Icy Touch"] = {
49723,
50349,
52372,
52378,
53549,
55313,
55331,
59011,
59131,
60952,
66021,
67718,
69916,
70589,
70591,
79897,
},
["Thel'zan's Gateway"] = {
49726,
},
["Rune Punch"] = {
49729,
52702,
53068,
59151,
64874,
64967,
},
["Deadnettle"] = {
49730,
},
["Projections and Plans: Kill Credit"] = {
49731,
},
["Roach Death"] = {
49732,
},
["Infected (Visual Only) (Small) (Through Death)"] = {
49733,
},
["Thel'zan Intro Beams"] = {
49734,
},
["Terrifying Countenance"] = {
49735,
},
["Experimental Mixture"] = {
49736,
327740,
327741,
},
["BOTM - Fire Brew - Belch Fire Visual"] = {
49737,
},
["Internal Combustion"] = {
49738,
266134,
266136,
457787,
457788,
457792,
},
["Call Boulder"] = {
49742,
},
["Summon Ruby Flowers"] = {
49743,
49744,
49745,
57584,
},
["Summon Ruby Flower Spawner"] = {
49746,
},
["Create Experimental Mixture"] = {
49747,
},
["Piercing Blow"] = {
49749,
277116,
},
["Honey Touched"] = {
49750,
},
["Hammer of Righteousness"] = {
49751,
},
["Rune of Destruction"] = {
49753,
49755,
52715,
56036,
56037,
126943,
126944,
126945,
172910,
172912,
175636,
175642,
204379,
204386,
360312,
360459,
360482,
362504,
},
["Watched"] = {
49754,
304795,
335401,
},
["BOTM - Woodland Brew - Squirrel Love Aura"] = {
49757,
},
["Rocket-Propelled Goblin Grenade"] = {
49760,
49761,
49769,
311205,
},
["Experimental Mixture Instability"] = {
49763,
},
["BOTM - Woodland Brew - Squirrel Hate"] = {
49764,
},
["Fordragon's Resolve"] = {
49765,
},
["Long Distance Camera"] = {
49770,
},
["AA Gun Control"] = {
49771,
49797,
},
["Cower + Fear Visual"] = {
49774,
49775,
},
["Force Master to Autorun"] = {
49776,
},
["BOTM - Flowery Brew - Summon Flowers"] = {
49798,
},
["BOTM - Flowery Brew - Grow"] = {
49801,
},
["Minions of Thel'zan"] = {
49808,
49809,
},
["Mine"] = {
49811,
49815,
},
["Air Mine"] = {
49814,
},
["Mist of Strangulation"] = {
49816,
67022,
},
["Zelig's Vision"] = {
49817,
},
["Flower Child"] = {
49818,
},
["Frostmourne Encased"] = {
49820,
},
["Bloated"] = {
49822,
106549,
},
["BOTM - Bubble Brew - Summon Bubble"] = {
49823,
},
["Arthas Calls to Spirits"] = {
49824,
49825,
},
["BOTM - Bubble Brew - Bubble Pulse"] = {
49826,
},
["BOTM - Bubble Brew - Bubble Self Aura"] = {
49827,
},
["Bubble Build Up"] = {
49828,
},
["Frostmourne Cavern Quest Credit"] = {
49829,
},
["BOTM - Bubble Brew - Pop"] = {
49830,
},
["Shock Charge"] = {
49836,
62493,
},
["BOTM - Bubble Brew - Pop Visual"] = {
49837,
},
["Proximity Mines"] = {
49839,
63016,
63027,
65347,
},
["Shock Lance"] = {
49840,
219551,
247367,
251032,
},
["Perturbing Strike"] = {
49841,
},
["Perturbed Mind"] = {
49842,
},
["Vexed Blood of the Ancestors"] = {
49843,
},
["Using Direbrew's Remote"] = {
49844,
},
["Call Valgarde Gryphon"] = {
49845,
49848,
},
["Mole Machine Port to Grim Guzzler (Portal)"] = {
49846,
311220,
},
["Rocket Boost"] = {
49847,
79430,
142005,
142015,
142016,
142018,
165445,
},
["Speed Test"] = {
49851,
},
["Hustle"] = {
49857,
},
["Make Bunny Summon Mole Machine"] = {
49858,
},
["BOTM - Belch Brew - Belch Visual"] = {
49860,
},
["Potent Stench"] = {
49862,
},
["Gassy"] = {
49864,
158357,
158358,
1230575,
},
["BOTM - Vomit Brew - Vomit Visual"] = {
49867,
},
["Slimed!"] = {
49870,
194440,
257707,
433068,
433647,
453243,
453254,
453426,
},
["Rune of Retribution"] = {
49871,
52628,
},
["Leviroth Self-Impale"] = {
49882,
},
["Mystery of the Infinite: Future You's Mirror Image Aura"] = {
49889,
},
["Hourglass of Eternity"] = {
49890,
60808,
},
["d"] = {
49891,
},
["Aquire Target"] = {
49897,
},
["Activate Robotic Arms"] = {
49899,
},
["Summon Infinite Assailant"] = {
49900,
},
["Summon Infinite Destroyer"] = {
49901,
},
["Summon Infinite Chrono-Magus"] = {
49902,
},
["Summon Infinite Timerender"] = {
49905,
60887,
},
["Pink Elekk"] = {
49908,
},
["Wave Crash"] = {
49922,
78799,
79831,
234654,
257598,
257600,
381521,
},
["Mystery of the Infinite: Future You's Mirror Class Aura"] = {
49925,
},
["Mystery of the Infinite: Summon Future You"] = {
49931,
},
["Hex of the Murloc"] = {
49935,
},
["Mystery of the Infinite: Force Cast to Player of Summon Future You"] = {
49942,
},
["Strip Master's Aura"] = {
49944,
},
["Cutting Laser"] = {
49945,
49947,
49957,
73867,
73873,
146001,
167118,
167216,
},
["Chaff"] = {
49946,
},
["BOTM - Jungle Brew - Jungle Madness Summon Aura"] = {
49949,
},
["BOTM - Jungle Brew - Jungle Madness Summon"] = {
49950,
},
["Summon Kurzel"] = {
49952,
},
["BOTM - Jungle Brew - Jungle Madness Summon More"] = {
49954,
},
["Searing Wound"] = {
49956,
211756,
},
["Summon Drakkari Shaman"] = {
49958,
},
["Summon Drakkari Guardian"] = {
49959,
},
["Summon Random Drakkari"] = {
49960,
},
["Blink Strike"] = {
49961,
130393,
218326,
218333,
220930,
221128,
1284775,
},
["Jungle Madness!"] = {
49962,
},
["BOTM - Jungle Brew - Jungle Madness Music"] = {
49963,
},
["Ethereal Soul-Trader"] = {
49964,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Smack"] = {
49966,
316218,
319843,
338005,
345627,
363377,
409281,
415753,
},
["Iron Rune Construct Taxi"] = {
49975,
49976,
},
["Kyle's Test Spell (Internal Only)"] = {
49977,
},
["Ravenous Pathogen"] = {
49980,
49983,
},
["Portal Effect: Valgarde"] = {
49993,
},
["Portal Effect: Valiance Keep"] = {
49994,
},
["Portal Effect: Vengeance Landing"] = {
49995,
},
["Portal Effect: Warsong Hold"] = {
49996,
},
["Portal Effect: Shattrath Return"] = {
49997,
},
["Blood Oath"] = {
50001,
50141,
},
["Lou's Canoe"] = {
50004,
50005,
},
["Dragonflayer Harpoon Ride"] = {
50006,
50007,
},
["BOTM - Jungle Brew - Jungle Invisibility Aura"] = {
50008,
},
["Fancy Sunglasses"] = {
50009,
},
["BOTM - Jungle Brew - Jungle Madness Vision Effect"] = {
50010,
},
["Dragonflayer Harpoon Sounds"] = {
50011,
},
["See Nozdormu Invisibility"] = {
50012,
},
["Nozdormu Invisibility"] = {
50013,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Nozdormu"] = {
50014,
},
["You're a ...! (NPC) Death Scene"] = {
50015,
},
["Handshake Kill Credit"] = {
50016,
},
["Mystery of the Infinite: Hourglass cast See Invis on Master"] = {
50020,
},
["Replace Drakuru's Elixir"] = {
50021,
},
["Mystery of the Infinite: Future You's Despawn Timer"] = {
50022,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Farewell"] = {
50023,
},
["Plague Barrel"] = {
50025,
57606,
59761,
84804,
85147,
85846,
89463,
91689,
188508,
282902,
282903,
283636,
283638,
286726,
287558,
301557,
301562,
327178,
327179,
329142,
340439,
340675,
341564,
},
["Plague Slime"] = {
50026,
57607,
61858,
84802,
84803,
85145,
85146,
85844,
85845,
89461,
89462,
282904,
},
["Tug Soul"] = {
50027,
},
["Gryphon Taxi to Westguard Keep"] = {
50028,
},
["Drop Mummy"] = {
50032,
},
["Scourged Troll Mummy Kill Credit"] = {
50035,
},
["Nexus Energy Cosmetic"] = {
50036,
51518,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Random"] = {
50037,
},
["Harry's Ferry"] = {
50038,
50039,
},
["Empowering Blows"] = {
50044,
50045,
59213,
59214,
},
["Gnaw Bone"] = {
50046,
},
["Broken Bone"] = {
50047,
},
["BOTM - Jungle Brew - Jungle Gnome Vanish Aura"] = {
50048,
},
["Ethereal Pet Aura OnKill"] = {
50050,
},
["Ethereal Pet Aura"] = {
50051,
},
["Ethereal Pet onSummon"] = {
50052,
},
["Centrifuge Shield"] = {
50053,
},
["Quick Feet"] = {
50054,
},
["Ethereal Pet Aura Remove"] = {
50055,
},
["Girded Gut"] = {
50056,
},
["Mystery of the Infinite: Hourglass of Eternity Visual/Sound Aura"] = {
50057,
},
["Pet OnKill Steal Essence - Get Target"] = {
50059,
},
["Pumpkin Soldier"] = {
50062,
177946,
},
["Ethereal Pet OnKill Give Token (Missile)"] = {
50063,
},
["Orf's Ride Vehicle"] = {
50064,
},
["Pumpkin Blast"] = {
50066,
},
["Ethereal Pet OnKill Give Token"] = {
50067,
},
["Wyrmrest Defender: Flight Aura"] = {
50069,
},
["Summon Pumpkin Soldiers"] = {
50070,
177944,
},
["Summon Pumpkin Soldier Missile"] = {
50071,
177945,
},
["BOTM - Bubble Brew - Trigger Missile"] = {
50072,
},
["Wyrmrest Defender: Force Player to Ride Wyrmrest Defender"] = {
50073,
},
["Maim Flesh"] = {
50075,
},
["Hulking Uppercut"] = {
50084,
},
["Energy Link"] = {
50087,
50088,
352020,
352547,
},
["Wrath of Misery"] = {
50089,
59856,
},
["Touch of Misery"] = {
50090,
},
["Ice Spike"] = {
50094,
54532,
57454,
69134,
141413,
},
["[DND] BOTM - Honey Brew - Rooted"] = {
50095,
},
["Ice Spike Trigger"] = {
50097,
},
["Unleash the Beast!"] = {
50099,
},
["Ethereal Pet OnKill Steal Essence"] = {
50101,
},
["Ulfang: Force Cast Player Eyes of the Eagle"] = {
50102,
},
["Alpha Worg: Quest Completion Script"] = {
50103,
},
["Alpha Worg: Quest Complete"] = {
50104,
},
["Violent Hurricane"] = {
50105,
},
["Draw Magic"] = {
50131,
50132,
58185,
100394,
100395,
},
["Teleport - Coldarra, Transitus Shield to Amber Ledge"] = {
50135,
},
["Emerge Visual"] = {
50142,
274948,
},
["Righteous Purge"] = {
50146,
},
["Haunting Memories"] = {
50153,
},
["Protection Sphere"] = {
50161,
},
["Fuel Tank Aggro"] = {
50162,
},
["Awakening Rod"] = {
50165,
},
["Worg's Blood"] = {
50166,
},
["The Cleansing: Summon Your Inner Turmoil"] = {
50167,
},
["Flipper Thwack"] = {
50169,
227185,
},
["Summon Pink Elekk Guardian"] = {
50180,
},
["Aura of Arcane Haste"] = {
50182,
56827,
76591,
},
["Parading Pink Elekk Life Aura"] = {
50186,
},
["Wildly Flailing"] = {
50188,
50189,
},
["Mycah's Botanical Bag"] = {
50194,
},
["Rotting Touch"] = {
50196,
50197,
194982,
},
["Magic Burn"] = {
50198,
56860,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Spotlight (Small)"] = {
50201,
},
["Steel Jaw"] = {
50204,
},
["Boil Blood"] = {
50205,
},
["Scalding Steam"] = {
50206,
396877,
},
["Zephyr"] = {
50215,
50216,
84638,
84651,
85734,
85740,
89813,
124087,
124089,
142521,
142525,
142844,
142850,
166778,
166795,
176257,
176263,
177135,
177137,
240954,
374227,
},
["The Cleansing: Script Effect Player Cast Mirror Image"] = {
50217,
},
["The Cleansing: Your Inner Turmoil's Mirror Image Aura"] = {
50218,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 01"] = {
50219,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 02"] = {
50221,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Health 50%"] = {
50222,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Death"] = {
50223,
},
["Zombie-Vision!"] = {
50224,
},
["Dragonblight Invisiblity"] = {
50225,
50226,
},
["Random Aggro (Taunt)"] = {
50230,
50231,
92111,
92112,
},
["Searing Wrath"] = {
50232,
209287,
219548,
254026,
254027,
254028,
254029,
421987,
421992,
422000,
423301,
},
["Spotlight (Scaled to Creature)"] = {
50236,
473150,
},
["The Cleansing: Your Inner Turmoil's On Death Cast on Master"] = {
50238,
},
["Evasive Charges"] = {
50241,
},
["1000001"] = {
50242,
},
["Teach Language"] = {
50243,
},
["Pin"] = {
50245,
},
["01001000"] = {
50246,
},
["Path of Illidan"] = {
50247,
89733,
},
["Evasive Aura"] = {
50248,
},
["Path of Illidan Flames"] = {
50249,
},
["Blood Draw"] = {
50250,
50251,
50252,
374598,
374606,
374609,
454871,
},
["Martyr"] = {
50253,
},
["Poisoned Spear"] = {
50255,
50258,
55521,
58967,
59331,
59334,
60988,
76516,
81249,
197959,
278178,
374221,
427376,
},
["Scalding Blast"] = {
50257,
},
["Nimble Fingers"] = {
50261,
92680,
341311,
378427,
},
["Rushed Assault"] = {
50262,
},
["Quickness of the Sailor"] = {
50263,
},
["Demoralizing Mmmrrrggglll"] = {
50267,
80522,
},
["Dump Oil"] = {
50269,
},
["Stabilized Magic"] = {
50275,
},
["Chuck Mug"] = {
50276,
},
["Barreled Control Aura"] = {
50278,
},
["Copy of Elemental Shield"] = {
50279,
},
["Oily Coat"] = {
50280,
},
["Black Warp Stalker"] = {
50281,
},
["Throw Relic"] = {
50282,
},
["Blinding Swarm"] = {
50283,
50284,
},
["Azure Dragon: On Death Force Cast Wyrmrest Defender to Whisper to Controller - Random"] = {
50287,
},
["Argent Crusade, We Are Leaving!: Argent Soldier Quest Credit"] = {
50289,
},
["Fire Upon the Waters: Sail Burning Kill Credit"] = {
50290,
},
["Imperial Eagle Flight Target"] = {
50292,
},
["Sticky Web"] = {
50295,
246855,
446344,
446349,
446365,
},
["Boulder Miss"] = {
50298,
},
["Grand Master First Aid"] = {
50299,
},
["Grand Master Herbalist"] = {
50301,
},
["Shard Spray"] = {
50302,
57051,
},
["Swine Flu"] = {
50303,
},
["Outbreak"] = {
50304,
77575,
196780,
196782,
},
["Thrash Kick"] = {
50306,
50311,
},
["Grand Master Skinner"] = {
50307,
},
["Grand Master Miner"] = {
50309,
},
["Mole Machine Emerge"] = {
50313,
},
["Disco Ball"] = {
50314,
50315,
124526,
473080,
},
["Summon Disco Ball"] = {
50317,
},
["Flying Disc Demo"] = {
50320,
},
["Survival Instincts"] = {
50322,
61336,
85842,
236156,
236157,
462449,
462472,
462647,
462655,
},
["Sharpened Bone"] = {
50323,
},
["Leeching Poison"] = {
50328,
108211,
174130,
219549,
280716,
283647,
},
["Vrykul Harpoon Control"] = {
50331,
},
["Fool's Bane"] = {
50332,
},
["Scourge Hook"] = {
50335,
71140,
326480,
},
["Dragonflayer Harpoon"] = {
50337,
50338,
50339,
},
["Touch the Nightmare"] = {
50341,
},
["Combine Golem Schematics"] = {
50342,
},
["Wyrmrest Commander"] = {
50343,
},
["Dream Funnel"] = {
50344,
},
["Flame Fury"] = {
50348,
50350,
50351,
50353,
50354,
50355,
50357,
},
["Inject Plague"] = {
50356,
},
["Pit Trap"] = {
50360,
},
["Rot Armor"] = {
50361,
137737,
139838,
139839,
139840,
},
["Rock Shield"] = {
50363,
50364,
175058,
257567,
},
["Ethereal Liqueur Mutation"] = {
50368,
},
["Ethereal Liqueur"] = {
50369,
},
["Steam Blast"] = {
50375,
52531,
59141,
66203,
93655,
128408,
147863,
157971,
157974,
157975,
160431,
173169,
216194,
288277,
336394,
336395,
396302,
419771,
},
["Bloodspore Haze"] = {
50380,
},
["Cosmetic - Stun (no anim)"] = {
50381,
},
["Awaken Ancients"] = {
50382,
50383,
},
["Flesh Construct Test"] = {
50389,
50390,
},
["Psychosis"] = {
50396,
63795,
65301,
},
["Riding Trainer Advertisement"] = {
50398,
},
["Riding Trainer Advertisement Effect"] = {
50399,
67109,
67110,
67111,
},
["Razorice"] = {
50401,
51714,
281425,
},
["Bone Toss"] = {
50403,
82625,
115082,
221314,
267672,
372226,
372955,
},
["Forged Thunder"] = {
50405,
},
["Engulfing Flame"] = {
50407,
50408,
412872,
},
["Tusk Strike"] = {
50410,
},
["Magnataur Charge"] = {
50413,
52088,
52167,
52169,
},
["Death Spell"] = {
50415,
331676,
331677,
},
["Frostbite Weapon"] = {
50416,
50484,
61165,
61166,
},
["Diluted Ethereum Essence"] = {
50425,
},
["Call Wyrmrest Vanquisher"] = {
50426,
},
["Water Elemental Link"] = {
50427,
},
["Wyrmrest Vanquisher Dummy"] = {
50428,
50429,
},
["Devour Ghoul"] = {
50430,
50431,
50432,
50437,
},
["Ankle Crack"] = {
50433,
},
["Script Cast Summon Image of Drakuru 05"] = {
50439,
},
["Reagent Check (Survival Mojo)"] = {
50441,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["Nourishment"] = {
50443,
88753,
88754,
},
["Summon Drakuru"] = {
50446,
},
["Thiassi's Stormbolt"] = {
50456,
},
["Anti-Magic Zone"] = {
50461,
50462,
51052,
52893,
52894,
53636,
53637,
79907,
135233,
145629,
162624,
162625,
164065,
164225,
165775,
222791,
332829,
332831,
357030,
361629,
396883,
397303,
397304,
397305,
397306,
397307,
397308,
401390,
401391,
401392,
401393,
},
["Nourish"] = {
50464,
52554,
57765,
59991,
63242,
63556,
66066,
93332,
289022,
422090,
423612,
423618,
428004,
},
["Blackriver PvP Master"] = {
50467,
},
["Blackriver Kill Credit"] = {
50468,
},
["Rhythm of the Fallen"] = {
50470,
52579,
52621,
},
["Escape from Silverbrook Credit Master"] = {
50471,
},
["Drop Scythe of Antiok"] = {
50472,
},
["Escape from Silverbrook Credit"] = {
50473,
},
["Summon Menagerie"] = {
50476,
50495,
50496,
},
["Ethereal Essence Sphere"] = {
50477,
},
["Ethereal Essence Sphere Impact"] = {
50478,
},
["Titan's Grip for Shield"] = {
50483,
},
["Create Disco Ball Visual Object"] = {
50487,
},
["Dismount Passengers 1 & 2"] = {
50491,
},
["Listening to Music CHECK"] = {
50492,
279071,
},
["Listening to Music"] = {
50493,
},
["Shroud of Lightning"] = {
50494,
},
["Scream of Chaos"] = {
50497,
50513,
},
["Listening to Music (Parent)"] = {
50499,
},
["Rhino Charge"] = {
50500,
55193,
},
["Flesh Harvest"] = {
50501,
},
["Rainspeaker Oracle State"] = {
50503,
},
["Arcane Jolt"] = {
50504,
226332,
226339,
304475,
1217556,
},
["Dismiss Gargoyle"] = {
50515,
},
["Dread Corsair"] = {
50517,
215841,
304062,
},
["Deep Dredge"] = {
50520,
},
["Gorloc Stomp"] = {
50522,
},
["Paralyzing Slime"] = {
50523,
51137,
277106,
277107,
},
["Fireworks Barrage"] = {
50530,
},
["Gossip NPC Appearance - All, Pirate Day"] = {
50531,
},
["Questgiver Loves Direbrew's Brew"] = {
50532,
},
["Flip Attack"] = {
50533,
},
["Power Sap"] = {
50534,
50535,
50537,
50572,
182567,
425325,
},
["Belch Blast"] = {
50538,
},
["Cosmetic - Parachute Stuck"] = {
50544,
},
["The Focus on the Beach: Ley Line Focus Control Ring Effect"] = {
50546,
},
["Atop the Woodlands: Ley Line Focus Control Amulet Effect"] = {
50547,
},
["The End of the Line: Ley Line Focus Control Talisman Effect"] = {
50548,
},
["Carving Stone Visual"] = {
50549,
},
["Horde Questgiver Takes a drink"] = {
50551,
},
["Horde Questgiver Tries Dire Brew"] = {
50552,
},
["Carve Stone"] = {
50554,
50562,
50563,
50568,
50569,
},
["Questgiver Finishes Drinking"] = {
50555,
},
["Ride Wilhelm"] = {
50556,
},
["Gryphon to Amberpine Lodge"] = {
50557,
50559,
50629,
},
["Summon Conquest War Rider"] = {
50560,
},
["Arcane Cleave"] = {
50573,
225096,
252276,
372218,
372222,
},
["Ice Shard"] = {
50578,
55046,
61269,
166869,
169384,
258076,
285253,
290621,
298021,
298246,
348953,
375950,
},
["Frozen Sphere"] = {
50579,
50580,
},
["Summon Frozen Spheres"] = {
50583,
50584,
50586,
},
["Ice Boulder"] = {
50588,
52613,
54673,
386222,
386264,
389683,
389900,
406432,
406434,
},
["Summon Serfex the Reaver"] = {
50595,
},
["Spirit Particles (purple) + Dead"] = {
50596,
},
["Ice Stalagmite"] = {
50597,
},
["Scroll of Intellect II"] = {
50598,
},
["Scroll of Intellect III"] = {
50599,
},
["Scroll of Intellect IV"] = {
50600,
},
["Scroll of Intellect V"] = {
50601,
},
["Scroll of Intellect VI"] = {
50602,
},
["Scroll of Intellect VII"] = {
50603,
},
["Scroll of Intellect VIII"] = {
50604,
},
["Scroll of Versatility II"] = {
50605,
},
["Scroll of Versatility III"] = {
50606,
},
["Scroll of Versatility IV"] = {
50607,
},
["Scroll of Versatility V"] = {
50608,
},
["Scroll of Versatility VI"] = {
50609,
},
["Scroll of Versatility VII"] = {
50610,
},
["Scroll of Versatility VIII"] = {
50611,
},
["Scroll of Stamina II"] = {
50612,
},
["Scroll of Stamina III"] = {
50614,
},
["Scroll of Stamina IV"] = {
50616,
},
["Scroll of Stamina V"] = {
50617,
},
["Scroll of Stamina VI"] = {
50618,
},
["Scroll of Stamina VII"] = {
50619,
},
["Scroll of Stamina VIII"] = {
50620,
},
["Lightning Channel"] = {
50626,
50639,
50640,
64768,
99410,
111828,
134995,
138911,
138912,
140573,
140839,
185633,
199682,
254369,
258205,
262995,
265515,
265673,
269382,
272175,
314987,
390777,
},
["Ride Rhino"] = {
50628,
},
["Eject All Passengers"] = {
50630,
63109,
68576,
99792,
133664,
140641,
158747,
},
["Dark Iron Brewer Drinks"] = {
50631,
},
["Tether to the Plane of Water"] = {
50632,
},
["Crusade Recruit Kill Credit"] = {
50633,
},
["Captain Rupert Kill Credit"] = {
50634,
},
["Tormented Roar"] = {
50636,
},
["Mana Break"] = {
50637,
50638,
203704,
},
["Haliscan Jacket"] = {
50644,
},
["Haliscan Pantaloons"] = {
50647,
},
["Dark Iron Brewer is Sleeping"] = {
50650,
},
["Dark Iron Brewer is Swaggering"] = {
50651,
},
["Frost Cut"] = {
50654,
50655,
},
["Cosmetic - Shadow Fissure"] = {
50657,
155854,
},
["Focus Beam"] = {
50658,
360155,
360323,
360873,
362870,
},
["Conversion Beam"] = {
50659,
54491,
69578,
69856,
},
["Weakened Resolve"] = {
50661,
147207,
310562,
331440,
},
["Resuscitate"] = {
50662,
115178,
124546,
157202,
217702,
217703,
256158,
458698,
461537,
},
["Force Summon Crusader Jonathan"] = {
50663,
},
["Summon Crusader Jonathan"] = {
50664,
},
["Bleeding Out"] = {
50665,
50681,
50695,
167596,
222061,
341863,
1221097,
},
["Jonathan Dying"] = {
50666,
},
["Crusader Expires"] = {
50667,
},
["Quest Credit"] = {
50669,
72934,
73906,
167577,
207140,
207224,
232612,
292030,
302671,
316857,
406300,
426034,
426094,
426130,
426149,
426166,
432018,
432023,
433196,
436874,
},
["Periodic Aura"] = {
50670,
187687,
240788,
},
["Kill Credit Jonathan 01"] = {
50671,
},
["The Demoralizer"] = {
50672,
50674,
},
["Force Summon Crusader Lamoof"] = {
50673,
},
["Meatpounder"] = {
50676,
50677,
},
["Summon Crusader Lamoof"] = {
50678,
},
["Lamoof Dying"] = {
50679,
},
["Jonathan Kill Credit"] = {
50680,
},
["Hoarse"] = {
50682,
},
["Kill Credit Lamoof 01"] = {
50683,
},
["Lamoof Kill Credit"] = {
50684,
},
["Plague Strike"] = {
50688,
52373,
52379,
53694,
54469,
55255,
55321,
56361,
57599,
58839,
58843,
59133,
59985,
60186,
61109,
61600,
67724,
69912,
71924,
79902,
164063,
178277,
222465,
271139,
},
["Blood Presence"] = {
50689,
54476,
55212,
},
["Immobilizing Field"] = {
50690,
},
["Force Summon Crusader Josephine"] = {
50691,
},
["Summon Crusader Josephine"] = {
50692,
},
["Josephine Dying"] = {
50693,
},
["Brewer Tosses Mug"] = {
50696,
},
["Kill Credit Jospehine 01"] = {
50698,
},
["Josephine Kill Credit"] = {
50699,
},
["Sling Mortar"] = {
50701,
},
["Lightning Charge"] = {
50703,
62279,
62466,
91871,
91872,
93959,
116374,
121689,
123940,
123941,
136495,
138249,
356746,
434432,
434439,
434466,
457347,
457352,
},
["Modified Mojo"] = {
50706,
},
["Dismiss Rune Weapon"] = {
50707,
},
["Strip Aura Jonathan 01"] = {
50709,
},
["Strip Aura Jonanthan"] = {
50710,
},
["Strip Aura Josephine 01"] = {
50711,
},
["Strip Aura Josephine"] = {
50712,
},
["Unrelenting Onslaught"] = {
50713,
50714,
444780,
},
["Charged Skin"] = {
50717,
50718,
59276,
59277,
},
["Conjure Snowflake"] = {
50719,
},
["Strip Aura Lamoof"] = {
50722,
},
["Strip Aura Lamoof 01"] = {
50723,
},
["Sparktouched Oracle State"] = {
50726,
},
["Mistwhisper Oracle State"] = {
50727,
},
["Frenzyheart Chicken: Invisibility"] = {
50734,
},
["Frenzyheart Chicken: See Invisibility"] = {
50735,
},
["Summon Guerrero"] = {
50736,
},
["Create Drakkari Medallion"] = {
50737,
},
["Don Carlos Hatless Transform"] = {
50738,
},
["Raven Flock"] = {
50740,
223952,
232321,
232322,
},
["Ooze Combine"] = {
50741,
50742,
},
["Summon Iron Sludge"] = {
50747,
},
["Apple Crush"] = {
50749,
},
["Raven Heal"] = {
50750,
223953,
},
["Ride to Post 01"] = {
50751,
},
["Storm of Grief"] = {
50752,
59772,
},
["Tranquility Visual"] = {
50753,
},
["Unstable Sphere Passive"] = {
50756,
},
["Unstable Sphere Pulse"] = {
50757,
},
["Unstable Sphere Timer"] = {
50758,
},
["Sphere Detonation"] = {
50759,
},
["Shock of Sorrow"] = {
50760,
59726,
},
["Pillar of Woe"] = {
50761,
59727,
},
["Magic Pull"] = {
50770,
51336,
},
["Lightning Arc State"] = {
50771,
},
["Summon Unholy Mount Visual"] = {
50772,
},
["Thundering Stomp"] = {
50774,
59370,
60925,
68771,
80835,
86089,
121238,
121239,
173135,
195129,
222016,
240126,
271582,
276754,
286321,
287973,
303135,
336418,
396344,
396346,
396347,
},
["[ph] exploding barrel trigger"] = {
50775,
},
["Iron Sludge Spawn Visual"] = {
50777,
},
["Void Zone Visual"] = {
50778,
64469,
69422,
82397,
178673,
},
["Fate Rune of Primal Energy"] = {
50781,
},
["Energize Cores"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Summon Iron Dwarf"] = {
50789,
50790,
50791,
50794,
56243,
59860,
},
["Summon Iron Trogg"] = {
50792,
50793,
59859,
},
["Zul'Drak Gateway"] = {
50795,
},
["Centrifuge Core Passive"] = {
50798,
},
["Summon Malformed Ooze"] = {
50801,
50802,
50803,
59858,
},
["Centrifuge Core Visual"] = {
50805,
},
["Murliver Oil"] = {
50809,
},
["Cure Nearby Units"] = {
50817,
},
["Serinar Whisper Cave Removal"] = {
50818,
},
["Serinar Whisper Rune Removal"] = {
50820,
},
["Serinar Whisper Chamber Removal"] = {
50821,
},
["Summon Earthen Dwarf"] = {
50824,
50825,
50826,
},
["Petrifying Grip"] = {
50836,
},
["Lightning Ring"] = {
50840,
50841,
51849,
59848,
59849,
59861,
},
["Blood Boil"] = {
50842,
55974,
65658,
92025,
172676,
229102,
282152,
290538,
316634,
331962,
},
["Boulder Toss"] = {
50843,
59742,
75023,
150918,
166197,
166198,
166205,
166207,
167722,
177116,
177122,
186148,
190601,
226232,
257656,
257657,
257658,
269124,
269652,
275778,
275829,
341463,
358228,
358229,
358230,
388182,
388183,
388843,
420497,
420499,
420648,
426613,
428893,
440452,
450338,
450452,
470050,
470054,
1270550,
1270551,
1270552,
1270848,
1292233,
1305947,
1305948,
1305949,
},
["Blood Mirror"] = {
50844,
50845,
70445,
70450,
70451,
70821,
70837,
70838,
71510,
206977,
221847,
264603,
264609,
264704,
272385,
},
["Blood Mirror Damage"] = {
50846,
},
["Run Through"] = {
50853,
105859,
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
["Side Kick"] = {
50854,
81001,
},
["Blue Sky PvP Master"] = {
50855,
},
["Blue Sky Kill Credit"] = {
50856,
},
["Venture Bay PvP Master"] = {
50857,
},
["Venture Bay Kill Credit"] = {
50858,
},
["Flight to Sholazar"] = {
50859,
50860,
50861,
},
["Flight to Sholazar (Taxi)"] = {
50863,
},
["Hourglass of Eternity Nearby"] = {
50867,
},
["Brewfest Kodo"] = {
50869,
},
["Savage Rend"] = {
50871,
126668,
263854,
},
["Mounted Charge"] = {
50876,
},
["Rocket (Always Misses)"] = {
50878,
},
["Blood Mirror (Target Picker)"] = {
50883,
},
["Rocket (Hits Target)"] = {
50892,
},
["Precious Elemental Fluids: Summon Water Rift"] = {
50893,
},
["Zul'Drak Rat"] = {
50894,
},
["Lightning Shock"] = {
50900,
59852,
62017,
93278,
171727,
178018,
},
["Jormungar Leg Armor"] = {
50901,
50964,
},
["Nerubian Leg Armor"] = {
50902,
50966,
},
["Judgment of Onslaught"] = {
50905,
},
["Seal of Onslaught"] = {
50907,
50908,
},
["Blood Mirror (Transition Visual)"] = {
50910,
},
["Wyrmscale Leg Armor"] = {
50913,
},
["Taxi to Wintergarde Validate"] = {
50914,
},
["Raging Consecration"] = {
50915,
},
["Gluttonous Lurkers: Create Basilisk Crystals Cover"] = {
50918,
},
["Create Basilisk Crystals"] = {
50919,
},
["Reckless Onslaught"] = {
50920,
50921,
},
["Blood Swoop"] = {
50922,
},
["Dash Gash PreSpell"] = {
50923,
},
["Dash Gash ReturnToTank"] = {
50924,
},
["Gluttonous Lurkers: Create Zul'Drak Rat Cover"] = {
50926,
},
["Create Zul'Drak Rat"] = {
50927,
},
["Gluttonous Lurkers: Summon Gorged Lurking Basilisk"] = {
50928,
},
["Beast Protection"] = {
50929,
},
["L70ETC Earthquake SMALLER"] = {
50934,
},
["Heavy Borean Leather"] = {
50936,
},
["Iceborne Chestguard"] = {
50938,
},
["Iceborne Leggings"] = {
50939,
},
["Iceborne Shoulderpads"] = {
50940,
},
["Iceborne Gloves"] = {
50941,
},
["Iceborne Boots"] = {
50942,
},
["Iceborne Belt"] = {
50943,
},
["Arctic Chestpiece"] = {
50944,
},
["Arctic Leggings"] = {
50945,
},
["Arctic Shoulderpads"] = {
50946,
},
["Arctic Gloves"] = {
50947,
},
["Arctic Boots"] = {
50948,
},
["Arctic Belt"] = {
50949,
},
["Frostscale Chestguard"] = {
50950,
},
["Frostscale Leggings"] = {
50951,
},
["Frostscale Shoulders"] = {
50952,
},
["Frostscale Gloves"] = {
50953,
},
["Frostscale Boots"] = {
50954,
},
["Frostscale Belt"] = {
50955,
},
["Nerubian Chestguard"] = {
50956,
},
["Nerubian Legguards"] = {
50957,
},
["Nerubian Shoulders"] = {
50958,
},
["Nerubian Gloves"] = {
50959,
},
["Nerubian Boots"] = {
50960,
},
["Nerubian Belt"] = {
50961,
},
["Borean Armor Kit"] = {
50962,
},
["Heavy Borean Armor Kit"] = {
50963,
},
["Frosthide Leg Armor"] = {
50965,
60581,
},
["Icescale Leg Armor"] = {
50967,
60582,
},
["Trapper's Traveling Pack"] = {
50970,
},
["Mammoth Mining Bag"] = {
50971,
},
["Grizzled Hat"] = {
50972,
55248,
},
["Cap of the North"] = {
50973,
55247,
},
["Comfy Raccoonskin Hat"] = {
50974,
},
["The Rugged Marksman"] = {
50975,
55245,
},
["Burning Throat Aura"] = {
50976,
},
["Death Gate"] = {
50977,
52751,
53822,
57890,
57892,
57910,
57911,
57916,
57917,
175526,
175527,
175528,
175530,
175531,
175532,
175533,
187751,
187753,
190088,
200428,
203485,
203489,
220016,
222995,
225224,
293890,
293891,
316999,
317000,
317464,
331524,
358872,
},
["Colossal Strike"] = {
50978,
151854,
},
["Scared Softknuckle"] = {
50979,
},
["Cataclysm"] = {
50980,
68707,
68953,
80133,
80134,
100761,
102111,
106523,
106527,
106538,
138564,
138565,
152108,
157745,
195815,
237883,
237889,
237933,
237935,
237936,
242943,
},
["Power Conversion"] = {
50982,
79729,
},
["Titanic Surge"] = {
50983,
},
["Unburrow"] = {
50984,
},
["Sulfuron Slammer"] = {
50986,
},
["Teleport to Sholazar"] = {
50987,
},
["Glare of the Tribunal"] = {
50988,
59870,
},
["Sanguine Spirit Aura"] = {
50993,
},
["Toughen Hide"] = {
50994,
},
["Empowered Blood Presence"] = {
50995,
},
["Summon Sanguine Spirit"] = {
50998,
51204,
},
["Dark Matter"] = {
51000,
51001,
51012,
59868,
65025,
248227,
254612,
255514,
255515,
318971,
318972,
318973,
318974,
319259,
1230978,
1230979,
1230988,
1230989,
1230999,
1231003,
1253616,
1256307,
1256308,
1269587,
1269588,
1269589,
},
["Call Azure Ring Captain"] = {
51002,
51006,
51007,
51008,
},
["Summon Dark Matter Target"] = {
51003,
51004,
},
["Milling"] = {
51005,
169106,
210219,
295356,
301999,
302001,
302697,
302698,
302700,
302701,
302703,
302704,
},
["Soul Deflection"] = {
51009,
51011,
},
["Dire Brew"] = {
51010,
},
["Exsanguinate"] = {
51013,
425748,
1300791,
1300792,
1300793,
1300795,
1300806,
1301035,
1301397,
1313778,
1313783,
1313789,
1315736,
1315737,
},
["Summon Arcane Beam"] = {
51014,
51017,
},
["Random Ingredient Easy Aura"] = {
51015,
},
["Vampiric Bolt"] = {
51016,
},
["Fetch Knotroot"] = {
51018,
},
["Arcane Beam Periodic"] = {
51019,
},
["Arcane Beam Spawn Trigger"] = {
51022,
},
["Finklescript"] = {
51023,
},
["Arcane Beam Visual"] = {
51024,
},
["Throw Ingredient"] = {
51025,
407047,
1276072,
},
["Create Drakkari Medallion Cover"] = {
51026,
},
["Summon Venture Co. Air Patrol"] = {
51036,
},
["Capture Chicken Escapee"] = {
51037,
},
["Flight to Sholazar Periodic"] = {
51038,
},
["Thassarian Fail Dummy"] = {
51039,
},
["Venture Co. Air Patrol Periodic (Kill Shot)"] = {
51043,
},
["Venture Co. Air Patrol Rockets"] = {
51044,
},
["Pot Check"] = {
51046,
},
["Have Knotroot"] = {
51047,
},
["Next Ingredient"] = {
51049,
},
["Summon Dark Rune Shadowcaster"] = {
51050,
},
["Summon Iron Golem Custodian"] = {
51051,
},
["Amplify Magic"] = {
51054,
59371,
70408,
120828,
120845,
120846,
120847,
},
["Fetch Pickled Eagle Egg"] = {
51055,
},
["Have Pickled Eagle Egg"] = {
51056,
},
["Fetch Speckled Guano"] = {
51057,
},
["Have Speckled Guano"] = {
51058,
},
["Fetch Withered Batwing"] = {
51059,
},
["Have Withered Batwing"] = {
51060,
},
["Skeleton Army"] = {
51061,
},
["Fetch Seasoned Slider Cider"] = {
51062,
},
["Have Seasoned Slider Cider"] = {
51063,
},
["Fetch Pulverized Gargoyle Teeth"] = {
51064,
},
["Have Pulverized Gargoyle Teeth"] = {
51065,
},
["Teach Ninja"] = {
51066,
},
["Fetch Muddy Mire Maggot"] = {
51067,
},
["Have Muddy Mire Maggot"] = {
51068,
},
["Fetch Spiky Spider Egg"] = {
51069,
},
["Have Spiky Spider Egg"] = {
51070,
},
["Flight to Sholazar (Missile Warning)"] = {
51071,
},
["Fetch Hairy Herring Head"] = {
51072,
},
["Shadow Barrage"] = {
51074,
196659,
231443,
231444,
231445,
231447,
232675,
232739,
232740,
232741,
232742,
234452,
254261,
254262,
269056,
272388,
273359,
281190,
281191,
394237,
395758,
395761,
397672,
397673,
397674,
397675,
397676,
397677,
429631,
429651,
440202,
1213791,
1213792,
1213795,
1213804,
1316577,
1316578,
1316702,
1316703,
},
["Have Hairy Herring Head"] = {
51075,
},
["Flight to Sholazar (Trigger Warning)"] = {
51076,
},
["Fetch Putrid Pirate Perspiration"] = {
51077,
},
["Have Putrid Pirate Perspiration"] = {
51078,
},
["Fetch Icecrown Bottled Water"] = {
51079,
},
["Have Icecrown Bottled Water"] = {
51080,
},
["Fetch Wasp's Wings"] = {
51081,
},
["Have Wasp's Wings"] = {
51082,
},
["Fetch Prismatic Mojo"] = {
51083,
},
["Have Prismatic Mojo"] = {
51084,
},
["Fetch Raptor Claw"] = {
51085,
},
["Have Raptor Claw"] = {
51086,
},
["Fetch Amberseed"] = {
51087,
},
["Have Amberseed"] = {
51088,
},
["Fetch Burning Ice"] = {
51089,
},
["Have Burning Ice"] = {
51090,
},
["Fetch Shrunken Dragon's Claw"] = {
51091,
},
["Have Shrunken Dragon's Claw"] = {
51092,
},
["Fetch Chilled Serpent Mucus"] = {
51093,
},
["Have Chilled Serpent Mucus"] = {
51094,
},
["Fetch Crystallized Hogsnot"] = {
51095,
},
["Have Crystallized Hogsnot"] = {
51096,
},
["Fetch Crushed Basilisk Crystals"] = {
51097,
},
["Have Crushed Basilisk Crystals"] = {
51098,
},
["Fetch Trollbane"] = {
51100,
},
["Have Trollbane"] = {
51101,
},
["Fetch Frozen Spider Ichor"] = {
51102,
},
["Frostbomb"] = {
51103,
76682,
},
["Have Frozen Spider Ichor"] = {
51104,
},
["Random Ingredient Medium"] = {
51105,
},
["Random Ingredient Hard"] = {
51107,
},
["Empowered Arcane Explosion"] = {
51110,
59377,
},
["Monte Muzzleshot's Invisibility (Mangal)"] = {
51113,
},
["Monte Muzzleshot's Invisibility (Camp)"] = {
51114,
},
["Detect Monte's Invis (Mangal)"] = {
51115,
},
["Detect Monte's Invis (Camp)"] = {
51116,
},
["Tinnitus"] = {
51120,
464518,
},
["Time Bomb"] = {
51121,
59376,
65130,
176362,
176363,
176364,
176365,
176366,
176367,
177618,
206615,
206617,
206618,
212845,
294508,
1240097,
1240099,
},
["Fierce Lightning Stike"] = {
51122,
},
["Killing Machine"] = {
51124,
51128,
438833,
1250715,
},
["Searing Gaze"] = {
51125,
51136,
59866,
59867,
188513,
214415,
214419,
214421,
214422,
242711,
247320,
259133,
259136,
308945,
308962,
},
["New Shadowform"] = {
51126,
55086,
},
["Time Bomb Detonation"] = {
51132,
},
["Random Ingredient Easy"] = {
51134,
},
["Scourging Reanimation"] = {
51139,
},
["Summon Searing Gaze Target"] = {
51146,
51147,
},
["Defeated Argent Footman: Summon Scourged Argent Footman"] = {
51148,
},
["Summon Coyote Spirit"] = {
51149,
},
["Crystal Shatter Visual"] = {
51150,
},
["Place Skyreach Crystals"] = {
51151,
},
["Random Ingredient Medium Aura"] = {
51154,
},
["Crystal Kick"] = {
51156,
},
["Random Ingredient Hard Aura"] = {
51157,
},
["Planar Shift"] = {
51162,
153623,
},
["Tangled Skein Thrower"] = {
51165,
},
["Fierce Lightning Spawner"] = {
51169,
},
["Enraged Assault"] = {
51170,
},
["Coyote Spirit Despawn"] = {
51171,
52173,
},
["Lightning to Cloud"] = {
51172,
},
["A Tangled Skein: Encasing Webs - Effect"] = {
51173,
},
["Summon Ley-Whelp"] = {
51175,
},
["Coyote Spirit Depawn Aura"] = {
51176,
},
["Summon Goregek the Bristlepine Hunter"] = {
51186,
},
["Forcecast Summon Goregek"] = {
51187,
},
["Summon Dajik the Wasp Hunter"] = {
51188,
},
["Summon Zepik the Gorloc Hunter"] = {
51189,
},
["Summon Lafoo"] = {
51190,
},
["Summon Jaloot"] = {
51191,
},
["Summon Moodle"] = {
51192,
},
["Cosmetic - Fire Force Shield (Red)"] = {
51193,
},
["Cosmetic - Low Poly Fire"] = {
51195,
56274,
57931,
},
["Forcecast Summon Dajik"] = {
51196,
},
["Forcecast Summon Zepik"] = {
51197,
},
["Forcecast Summon Lafoo"] = {
51198,
},
["Forcecast Summon Jaloot"] = {
51199,
},
["Forcecast Summon Moodle"] = {
51200,
},
["Cosmetic - Smoking Corpse"] = {
51201,
250883,
},
["Destroy Ghoul"] = {
51202,
},
["Corroded Mind"] = {
51203,
},
["Summon Sanguine Spirit onKill"] = {
51205,
},
["Summon Sanguine Spirit (Missile Burst)"] = {
51208,
},
["Use Soo-rahm's Incense"] = {
51210,
},
["Despawn Sanguine Spirits"] = {
51212,
},
["Weather Shrine Active Aura"] = {
51213,
},
["Despawn Sanguine Spirit (visual)"] = {
51214,
},
["Despawn Valgarde Prisoners"] = {
51215,
},
["Alchemist's Apprentice Invisbuff"] = {
51216,
},
["Slave of Goregek"] = {
51217,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Taxi to Explorers' League Outpost"] = {
51221,
},
["Taxi Path Flavor"] = {
51222,
80010,
},
["Summon Raptor"] = {
51224,
},
["Increased Attack Power 30"] = {
51225,
},
["Withered Batwing Kill Credit"] = {
51226,
},
["Muddy Mire Maggot Kill Credit"] = {
51227,
},
["Amberseed Kill Credit"] = {
51228,
},
["Chilled Serpent Mucus Kill Credit"] = {
51229,
},
["Alchemist Finklestein Kill Credit"] = {
51232,
},
["Captain Grondel Kill Credit"] = {
51233,
},
["Frenzyheart Hill Aura"] = {
51234,
},
["Dan's Passenger 1 - Abandon"] = {
51238,
},
["Mistwhisper Refuge Aura"] = {
51239,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["Place Banner"] = {
51247,
70511,
156222,
323154,
},
["Summon Agent Crusade Banner"] = {
51249,
},
["Dan's Eject All Passengers"] = {
51254,
},
["Smoldering Flames, Giest"] = {
51255,
},
["Captive Crocolisk Chains"] = {
51256,
},
["Summon Possessed Crocolisk"] = {
51257,
},
["Forcecast Summon Crocolisk"] = {
51258,
},
["Boundary Warning"] = {
51259,
51272,
56966,
1290514,
},
["Increased Stamina 25"] = {
51263,
},
["Blessing of Zim'Abwa"] = {
51265,
},
["Pillar of Frost"] = {
51271,
167171,
281214,
316849,
},
["Increased Crit 15"] = {
51273,
},
["Increased Agility 15"] = {
51274,
},
["Incinerate Corpse"] = {
51276,
},
["Defeated Argent Footman KC"] = {
51279,
},
["Summon Sanguine Spirit (Short Missile Burst)"] = {
51280,
},
["Sanguine Spirit Pre-Aura"] = {
51282,
},
["Sanguine Spirit Pre-Aura2"] = {
51283,
},
["Feed Pet - Visual"] = {
51284,
},
["Sanguine Strike"] = {
51285,
262683,
445791,
},
["Summon Servant of Freya"] = {
51286,
},
["Chaos Bolt"] = {
51287,
69576,
77069,
79939,
116858,
135664,
138559,
156975,
161142,
163308,
164846,
170435,
170442,
170446,
178076,
183227,
183346,
185812,
186523,
186947,
189992,
192956,
193022,
196670,
205121,
211571,
213229,
215279,
215409,
216095,
230852,
235951,
243300,
295420,
394244,
394246,
418558,
434589,
474375,
1217169,
1240170,
1257298,
1275781,
},
["Kill Tribunal Add"] = {
51288,
51289,
},
["Soulthirst"] = {
51290,
51291,
51292,
179870,
},
["Grand Master Fishing"] = {
51293,
64484,
},
["Grand Master Cook"] = {
51295,
},
["Grand Master Blacksmith"] = {
51298,
},
["Grand Master Leatherworker"] = {
51301,
},
["Grand Master Alchemist"] = {
51303,
},
["Grand Master Engineer"] = {
51305,
},
["Unwavering Will"] = {
51307,
373456,
},
["Grand Master Tailor"] = {
51308,
},
["Grand Master Jewelcrafter"] = {
51310,
},
["Grand Master Enchanter"] = {
51312,
},
["A Tangled Skein: Summon Broken Plague Sprayer"] = {
51314,
},
["Leprous Touch"] = {
51315,
},
["Lobotomize"] = {
51316,
163615,
},
["Summon Huge Crocolisk"] = {
51317,
},
["Freya Dummy"] = {
51318,
},
["Sandfern Disguise"] = {
51319,
},
["Summon Shaman Vekjik"] = {
51321,
},
["Webs"] = {
51322,
157317,
433853,
1266741,
},
["Injured Rainspeaker Quest Countdown"] = {
51323,
},
["Shoot RJR"] = {
51330,
},
["Hit Apple"] = {
51331,
},
["Miss Apple"] = {
51332,
},
["Dig For Treasure"] = {
51333,
},
["Freya Trigger Dummy"] = {
51335,
},
["Injured Oracle Escort Start"] = {
51341,
},
["Summon Critter Test"] = {
51342,
},
["Razorpine's Fear Effect"] = {
51343,
},
["Razorpine's Fear Aura"] = {
51344,
},
["Summon Ancient Drakkari Chest"] = {
51345,
},
["Venture Company Beatdown!"] = {
51346,
51348,
51351,
51352,
51353,
},
["Venture Company Beatdown"] = {
51349,
51359,
51360,
},
["Sholazar Basin - Freya's Vines"] = {
51354,
},
["Harpoon Launcher"] = {
51355,
},
["Vile Vomit"] = {
51356,
54340,
},
["Summon Spider"] = {
51357,
149990,
183394,
200739,
309984,
1315902,
},
["Sledding"] = {
51358,
},
["Holy Channeling"] = {
51361,
118247,
148466,
235056,
248351,
301178,
315366,
319931,
428789,
1227023,
1270886,
},
["Nature Wave"] = {
51365,
},
["Miss Apple, Hit Bird"] = {
51366,
},
["Pure Evil: Entangling Roots Visual"] = {
51367,
},
["Tickbird Signal to Fall"] = {
51369,
},
["Summon Drakkari Spectre"] = {
51370,
},
["Apple Falls to ground"] = {
51371,
},
["Lightning & Ice Channeling"] = {
51380,
},
["Toss Grenade"] = {
51381,
},
["Forcecast Summon Huge Crocolisk"] = {
51382,
},
["Frozen Rune Weapon 2"] = {
51385,
},
["Frozen Rune Weapon 3"] = {
51386,
},
["Frozen Rune Weapon 4"] = {
51387,
},
["Frozen Rune Weapon 5"] = {
51388,
},
["Pure Evil: Saronite Knockback"] = {
51393,
},
["Decimate State"] = {
51394,
},
["Lifeforce"] = {
51395,
75026,
},
["Pure Evil: Korfax's Cleave"] = {
51396,
},
["Dig Up Shining Crystal"] = {
51397,
},
["Dig Up Glinting Armor"] = {
51398,
},
["Dig Up Glowing Gem"] = {
51400,
},
["Dig Up Polished Platter"] = {
51401,
},
["Dig Up Sparkling Treasure"] = {
51402,
},
["Despawn Crystal Handlers"] = {
51403,
},
["Ritual Crystal Key"] = {
51404,
},
["Digging for Treasure"] = {
51405,
290857,
290892,
},
["Digging for Treasure Aura"] = {
51407,
},
["Big Battle Bear"] = {
51412,
},
["Venomous Breath Aura"] = {
51414,
},
["Venomous Breath"] = {
51415,
1290171,
1290174,
1293336,
1293337,
1299064,
1299065,
},
["Digging for Treasure Ping"] = {
51420,
},
["Destructive Strike"] = {
51430,
},
["Power Release"] = {
51431,
},
["Summon Mindless Servant"] = {
51433,
51436,
},
["Summon Skimmer"] = {
51435,
},
["Smoldering Bones"] = {
51437,
51438,
246917,
246918,
289352,
289353,
},
["Dig Up Sparkling Hare"] = {
51441,
},
["Blessing of the Sparkling Hare"] = {
51442,
},
["Dig Up Glinting Bug"] = {
51443,
},
["Glinting Bug Sparkle"] = {
51444,
},
["Check in With Bixie: Fizzcrank Airstrip to Dens of Dying Taxi"] = {
51446,
},
["Forcecast Set Oracle Friendly"] = {
51447,
},
["Oracle Intro Quest Complete"] = {
51448,
},
["Runic Corruption"] = {
51460,
51462,
},
["Icebound Visage"] = {
51461,
53274,
53275,
},
["Frenzyheart's Fury"] = {
51469,
},
["Iron Might"] = {
51484,
},
["Skin of Earth"] = {
51489,
},
["Thunderstorm"] = {
51490,
52717,
53071,
55825,
57784,
59154,
60010,
71935,
77556,
79797,
80068,
204406,
204408,
221092,
222883,
227509,
228947,
238515,
252571,
252589,
252590,
252591,
270760,
281377,
371773,
372532,
385141,
385168,
385311,
397265,
397266,
397267,
1246513,
},
["Unrelenting Strike"] = {
51491,
59039,
},
["Iron Fist"] = {
51494,
},
["Upper Deck - Bear Mount"] = {
51495,
},
["Chiseling Ray"] = {
51496,
59034,
75184,
},
["Burning Blaze"] = {
51500,
58579,
86087,
122012,
131781,
206224,
228193,
228197,
228200,
247912,
288494,
427247,
},
["Clear Patrol Quests"] = {
51506,
},
["Summon Shardling"] = {
51507,
},
["Party G.R.E.N.A.D.E."] = {
51508,
51510,
},
["Clear Patrol Quests II"] = {
51509,
},
["Toss Ice Boulder"] = {
51511,
51590,
},
["Aegis of Neltharion"] = {
51512,
},
["Clear Troll Patrol Quests"] = {
51515,
},
["Death Knight Initiate Visual"] = {
51519,
},
["Death Knight Initiate (Male, Human)"] = {
51520,
},
["Death Knight Initiate (Female, Human)"] = {
51534,
},
["Death Knight Initiate (Male, Night Elf)"] = {
51535,
},
["Death Knight Initiate (Female, Night Elf)"] = {
51536,
},
["Death Knight Initiate (Female, Dwarf)"] = {
51537,
},
["Death Knight Initiate (Male, Dwarf)"] = {
51538,
},
["Death Knight Initiate (Male, Gnome)"] = {
51539,
},
["Death Knight Initiate (Female, Gnome)"] = {
51540,
},
["Death Knight Initiate (Male, Draenei)"] = {
51541,
},
["Death Knight Initiate (Female, Draenei)"] = {
51542,
},
["Death Knight Initiate (Male, Orc)"] = {
51543,
},
["Death Knight Initiate (Female, Orc)"] = {
51544,
},
["Death Knight Initiate (Female, Troll)"] = {
51545,
},
["Death Knight Initiate (Male, Troll)"] = {
51546,
},
["Death Knight Initiate (Male, Tauren)"] = {
51547,
},
["Death Knight Initiate (Female, Tauren)"] = {
51548,
},
["Death Knight Initiate (Male, Forsaken)"] = {
51549,
},
["Death Knight Initiate (Female, Forsaken)"] = {
51550,
},
["Death Knight Initiate (Male, Blood Elf)"] = {
51551,
},
["Death Knight Initiate (Female, Blood Elf)"] = {
51552,
},
["Grasp Meat in Talons"] = {
51553,
},
["Tidal Waves"] = {
51564,
53390,
211991,
231785,
412471,
},
["Black Chitinguard Boots"] = {
51568,
},
["Dark Arctic Leggings"] = {
51569,
},
["Dark Arctic Chestpiece"] = {
51570,
},
["Arctic Wristguards"] = {
51571,
},
["Arctic Helm"] = {
51572,
},
["On Patrol"] = {
51573,
},
["Strip On Patrol Aura"] = {
51580,
},
["[DND] Creature Random Size (0 - 50)"] = {
51583,
},
["Icy Torrent"] = {
51584,
209692,
},
["Mistcaller State"] = {
51589,
},
["Pickup Primordial Hatchling"] = {
51592,
51593,
},
["Summon Primordial Hatchling"] = {
51595,
},
["Cocooned: Player Not On Quest"] = {
51596,
},
["Summon Scourged Captive"] = {
51597,
},
["Cocooned: Player On Quest"] = {
51598,
},
["Summon Captive Footman"] = {
51599,
},
["Bonk"] = {
51601,
80146,
91050,
120738,
127433,
133160,
163126,
217490,
220956,
244888,
249864,
316068,
338004,
342248,
},
["Rhunok's Chains"] = {
51606,
51607,
},
["Static Arrest"] = {
51612,
59033,
},
["Priest of Rhunok: Channel to Prophet"] = {
51616,
},
["Cosmetic - Arcane Force Shield (Yellow - Chest x1.25)"] = {
51619,
},
["Raging Shadows"] = {
51622,
57854,
},
["Sholazar Guardian Heartbeat"] = {
51623,
},
["Goregek's Slave"] = {
51624,
},
["Deadly Brew"] = {
51626,
197044,
},
["Venomous Vim"] = {
51637,
},
["Elemental Rift: Air Rift Visual"] = {
51638,
},
["Rainspeaker Canopy Aura"] = {
51639,
},
["Taunt Flag Targeting"] = {
51640,
},
["Sparktouched Haven Aura"] = {
51641,
},
["Spearborn Encampment Aura"] = {
51642,
},
["Kartak's Hold Aura"] = {
51643,
},
["Mosswalker Village Aura"] = {
51644,
},
["Skyreach Pillar Aura"] = {
51645,
},
["Summon Frozen Earth"] = {
51648,
},
["Lifeblood Pillar Aura"] = {
51649,
},
["Bristlepine Den Aura"] = {
51650,
},
["Sapphire Hive Aura"] = {
51651,
},
["River's Heart Aura"] = {
51652,
},
["Wolvar Guardian Aura"] = {
51653,
},
["Gorloc Guardian Aura"] = {
51654,
},
["BOTM - Create Empty Brew Bottle"] = {
51655,
},
["Mount Mammoth Cue"] = {
51656,
},
["Taunt Flag"] = {
51657,
52605,
177735,
177736,
177740,
177741,
177760,
177761,
396061,
396063,
457161,
457165,
1272185,
1272188,
},
["Ride Shattertusk Mammoth"] = {
51658,
},
["Apply Harness"] = {
51659,
},
["Hand Over Mammoth"] = {
51660,
},
["Har'koa at the Altar of Har'koa: Invisibility"] = {
51666,
},
["Cut to the Chase"] = {
51667,
197020,
},
["Bridle Channel"] = {
51670,
},
["Ram"] = {
51678,
54107,
54109,
59730,
60206,
61757,
62308,
62345,
67441,
67796,
73740,
78372,
81888,
93492,
142665,
149417,
151686,
160147,
160193,
183922,
212981,
213805,
248780,
256228,
264254,
275568,
279800,
287099,
327098,
},
["Rearing Stomp"] = {
51681,
1231329,
},
["Killing Spree"] = {
51690,
57840,
57841,
57842,
61851,
133009,
133010,
163287,
163288,
170687,
194364,
305356,
305359,
305360,
307207,
318541,
319107,
385813,
385814,
424556,
424562,
424564,
470786,
474478,
474483,
1235074,
1235097,
1235100,
1248011,
1248012,
1248032,
1248035,
1248065,
1248603,
1249937,
1259915,
1263280,
},
["BOTM - Empty Bottle Throw - Resolve"] = {
51694,
},
["BOTM - Empty Bottle Throw - Impact Creature"] = {
51695,
},
["BOTM - Empty Bottle Throw - Impact Ground"] = {
51697,
},
["Honor Among Thieves"] = {
51699,
198031,
198032,
},
["Altar of Quetz'lun Gateway"] = {
51715,
},
["Nether Ray Fry"] = {
51716,
},
["Altar of Quetz'lun: Summon Material You"] = {
51717,
},
["Altar of Quetz'lun: Script Effect Player Cast Mirror Image"] = {
51718,
},
["Altar of Quetz'lun: Material You's Mirror Image Aura"] = {
51719,
},
["Dominion Over Acherus"] = {
51721,
54055,
},
["Fan of Knives"] = {
51723,
63753,
65955,
67706,
69921,
79584,
79851,
82789,
96098,
97667,
107105,
128044,
133085,
142163,
145422,
148140,
150981,
150982,
156676,
164463,
165755,
173104,
177105,
177119,
178053,
183936,
221515,
226063,
234278,
242485,
267354,
267357,
272380,
273606,
283676,
285005,
286361,
294868,
315951,
326459,
427000,
455907,
458582,
458639,
458654,
464353,
1216641,
1216642,
1247747,
1249931,
1260640,
1260641,
1297429,
1302106,
1302584,
},
["Complete Tenris Mirkblood Quest (TRAP)"] = {
51728,
},
["Blessing of Zim'Torga"] = {
51729,
51749,
},
["Shoot (Hemet Nesingwary)"] = {
51736,
},
["Emblazon Runeblade"] = {
51737,
51762,
51769,
51770,
51771,
},
["Rotate"] = {
51739,
51767,
328158,
328239,
330540,
},
["Immolation Trap Effect"] = {
51740,
},
["Suicide (No Log)"] = {
51744,
63417,
},
["Signal Hemet to Attack"] = {
51748,
},
["Screams of the Dead"] = {
51750,
193364,
214798,
214817,
},
["Stampy's Stompy-Stomp"] = {
51752,
},
["Element-Tamer Dagoda: Frost Channel"] = {
51754,
},
["Mount Stampy"] = {
51757,
},
["Fire Reflection"] = {
51758,
},
["Summon and Mount Stampy"] = {
51759,
},
["Rain of Darkness"] = {
51761,
52149,
52152,
52171,
52180,
157772,
157773,
157780,
157785,
178517,
178518,
},
["Arcane Reflection"] = {
51766,
},
["Scourge Invasion Blood Vat Bunny"] = {
51773,
},
["Brewfest - Relay Race - Intro - Fail Quest"] = {
51778,
},
["Frostfire Bolt"] = {
51779,
69869,
69984,
70616,
88079,
146762,
164313,
167677,
199219,
431044,
468655,
1295919,
1295925,
},
["Summon Dark Rune Protector"] = {
51780,
},
["Deranged Tantrum"] = {
51781,
51782,
},
["Static Discharge"] = {
51783,
140472,
140474,
140475,
220227,
245745,
270610,
296518,
298675,
298682,
298683,
302384,
303366,
303367,
303370,
342243,
391717,
473983,
474174,
474179,
474189,
1218189,
1219504,
1251783,
},
["Spectral Strike"] = {
51786,
72198,
174540,
224175,
294514,
329466,
},
["Mystical Bolt"] = {
51787,
},
["Lost Soul"] = {
51788,
184646,
195268,
213407,
304043,
333801,
362055,
362342,
362472,
365641,
365650,
365652,
367770,
415007,
},
["Create Immolation Trap"] = {
51790,
},
["Wolvar Location Ping"] = {
51791,
},
["Wolvar Location Periodic"] = {
51792,
},
["Gorloc Location Periodic"] = {
51793,
},
["Gorloc Location Ping"] = {
51794,
},
["Shadow Channelling (10 sec)"] = {
51795,
},
["Brewfest - Relay Race - Intro - Quest Complete"] = {
51798,
},
["Runic Intellect"] = {
51799,
},
["Might of Malygos"] = {
51800,
},
["Crystalline Growth"] = {
51805,
},
["Power Flux"] = {
51806,
1262719,
1262720,
},
["Arthas Portal"] = {
51807,
},
["Fury of the Blue"] = {
51808,
},
["Brann Health Checker"] = {
51810,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["The Leaders at Jin'Alai: Summon the Treasure of Chulo the Mad"] = {
51813,
},
["The Leaders at Jin'Alai: Summon the Treasure of Gawanil"] = {
51814,
},
["The Leaders at Jin'Alai: Summon the Treasure of Kutube'sa"] = {
51815,
},
["Typhoon"] = {
51817,
55087,
61391,
88074,
88075,
91341,
97636,
97637,
132469,
144205,
162631,
164337,
292155,
292156,
371793,
421636,
421647,
424373,
},
["Potent Jolt"] = {
51819,
61514,
},
["Remove Retainer Items"] = {
51822,
},
["Arthas Scourge Drakuru"] = {
51825,
},
["Drakuru Transform"] = {
51834,
},
["Cosmetic - Channel Omni"] = {
51835,
405243,
424449,
},
["Bananas Fall to Ground"] = {
51836,
},
["Orange Falls to Ground"] = {
51837,
},
["Papaya Falls to Ground"] = {
51839,
},
["Despawn Fruit Tosser"] = {
51840,
},
["Blightbringer"] = {
51841,
},
["Chicken Location Ping"] = {
51843,
},
["Force Cast Fruit Drop Trigger"] = {
51844,
},
["Freya's Ward"] = {
51845,
62906,
62907,
62947,
},
["Scared Chicken"] = {
51846,
},
["The Brewmaiden's Blessing"] = {
51847,
68269,
110167,
286589,
},
["Disturbed Cauldron"] = {
51848,
},
["Vampiric Batling"] = {
51851,
},
["The Eye of Acherus"] = {
51852,
},
["Monster Slayer's Axe"] = {
51853,
},
["Deathbolt"] = {
51854,
51855,
220101,
264106,
341105,
},
["Sevenfold Retribution"] = {
51856,
},
["Frost Cleave"] = {
51857,
79093,
79810,
152432,
155289,
159240,
},
["Siphon of Acherus"] = {
51858,
51859,
},
["Breaking Through Jin'Alai: Summon Akil'zon"] = {
51861,
},
["Breaking Through Jin'Alai: Summon Zul'Aman Gods Master"] = {
51862,
},
["Breaking Through Jin'Alai: Quest Complete Force Cast"] = {
51863,
},
["Player Summon Nass"] = {
51864,
},
["Summon Nass"] = {
51865,
},
["Kick Nass"] = {
51866,
},
["Nass Say"] = {
51867,
},
["Nass Periodic Say"] = {
51868,
},
["Summon Nass Target Bunny"] = {
51869,
},
["Collect Hair Sample"] = {
51870,
},
["Nass Kill Credit"] = {
51871,
},
["Hair Sample Collected"] = {
51872,
},
["Bloodworm"] = {
51873,
79893,
165763,
196361,
197509,
282186,
},
["Coldwind Blast"] = {
51877,
191038,
},
["Ice Slash"] = {
51878,
},
["Corrode Flesh"] = {
51879,
55856,
57076,
72728,
347000,
},
["Cleanse Spirit"] = {
51886,
66056,
82341,
103550,
234893,
426213,
440012,
},
["Recall Eye of Acherus"] = {
51887,
52694,
},
["Summon Eye of Acherus"] = {
51888,
416753,
},
["Quest Accept Summon Nass"] = {
51889,
},
["Eye of Acherus Flight"] = {
51890,
},
["But First My Offspring: Summon Released Offspring of Har'koa"] = {
51891,
},
["Eye of Acherus Visual"] = {
51892,
},
["Whisker of Har'koa"] = {
51895,
},
["Banshee Screech"] = {
51897,
75438,
},
["Call of the Dead"] = {
51900,
195585,
195587,
195588,
195589,
202441,
202442,
267958,
267959,
346084,
357205,
},
["Dream Lash"] = {
51901,
78921,
249237,
},
["Chaos"] = {
51902,
51903,
},
["Summon Ghouls On Scarlet Crusade"] = {
51904,
54522,
},
["Death Knight Rune Weapon Scaling"] = {
51906,
},
["Shoot Razorpine"] = {
51907,
},
["Cosmetic - Shadowstep"] = {
51908,
127511,
137091,
1242215,
},
["Kickin' Nass and Takin' Manes: Quest Complete (Force Cast)"] = {
51909,
},
["Kickin' Nass: Quest Completion"] = {
51910,
},
["Undying Resolve"] = {
51915,
180718,
185561,
191239,
1257914,
},
["Undying Resolve (MAKE VISIBLE TO SUMMONER ONLY)"] = {
51916,
},
["Cosmetic Steam Blast"] = {
51920,
},
["Lapsing Dream"] = {
51922,
51928,
},
["Eye of Acherus Flight (Boost)"] = {
51923,
},
["Corsair Costume"] = {
51926,
403606,
},
["Death_Decay Visual"] = {
51927,
},
["Bloody Explosion (Green)"] = {
51929,
},
["Scourge Troll Transform"] = {
51930,
},
["Toss Orange"] = {
51931,
121903,
},
["Toss Banana"] = {
51932,
},
["Toss Papaya"] = {
51933,
},
["Trigger Throw Orange"] = {
51934,
},
["Trigger Throw Bananas"] = {
51935,
},
["Trigger Throw Papaya"] = {
51936,
},
["Visual Flash"] = {
51939,
},
["Distillation Steps Completed"] = {
51941,
},
["Distillation Complete"] = {
51943,
},
["Evasive Maneuver"] = {
51946,
173302,
},
["Margarita Kill Credit"] = {
51949,
},
["Dark Iron Luck"] = {
51952,
},
["Dark Iron Pipeweed"] = {
51953,
},
["Hopped Up"] = {
51954,
},
["Dire Drunkard"] = {
51955,
},
["Call of the Lifewarden"] = {
51957,
},
["Teleport: Zul'Farrak"] = {
51958,
},
["Chicken Net"] = {
51959,
},
["Frost Wyrm Mount"] = {
51960,
},
["Captured Chicken Cover"] = {
51961,
},
["Offer Jungle Punch"] = {
51962,
},
["Tormentor's Incense"] = {
51964,
},
["Scourge Disguise"] = {
51966,
52191,
52192,
52842,
},
["Arctic Bear God Mojo"] = {
51967,
},
["An End to the Suffering: Quest Accept/Gossip Option"] = {
51968,
},
["Scourge Disguise Instability"] = {
51971,
},
["Forge Credit"] = {
51973,
51974,
},
["Town Hall Credit"] = {
51976,
51977,
},
["Jormungar Slime"] = {
51978,
},
["Scarlet Hold"] = {
51979,
},
["Scarlet Hold Credit"] = {
51980,
},
["Chapel Credit"] = {
51981,
51982,
},
["Far-Seeing Eyes"] = {
51985,
},
["On a Pale Horse"] = {
51986,
391817,
392096,
},
["Thunder and Lightning"] = {
51995,
140177,
1288049,
1288074,
1288087,
1288092,
1288235,
1292518,
1314051,
},
["Shroud"] = {
52006,
195517,
195519,
},
["Ethereal Mutagen"] = {
52009,
},
["Scourge Disguise Expiring"] = {
52010,
},
["Renewing Beam"] = {
52011,
},
["Snap and Snarl"] = {
52021,
},
["Ironform"] = {
52022,
},
["Summon Bowl"] = {
52023,
},
["Attract Ghoul"] = {
52037,
},
["Kill Credit Script Effect"] = {
52038,
68330,
78281,
78512,
},
["Freya Conversation Credit"] = {
52045,
},
["Blessing of Zim'Rhuk"] = {
52051,
},
["Homing Missile"] = {
52053,
67192,
260811,
260813,
260815,
260829,
260835,
260836,
260837,
260838,
287575,
287576,
312108,
312109,
312126,
1227441,
1227442,
1228335,
},
["Sholazar to Un'goro Teleport"] = {
52056,
},
["Un'goro to Sholazar Teleport"] = {
52057,
},
["Axe Throw"] = {
52059,
65573,
261548,
281714,
406962,
1236870,
1270235,
1270494,
1303542,
},
["Lightning Fear"] = {
52061,
},
["Knockup"] = {
52063,
171664,
1243610,
},
["Throw Bomb Periodic Aura"] = {
52065,
},
["The Etymidian's Call"] = {
52066,
52081,
52082,
},
["Aura of Regeneration"] = {
52067,
57056,
},
["Blightguard Trigger Remove Disguise"] = {
52068,
},
["Blightguard Remove Disguise"] = {
52069,
},
["Summon Adventurous Dwarf"] = {
52070,
},
["Killing Rage"] = {
52071,
},
["Dwarf Gives Orange"] = {
52073,
},
["Dwarf Gives Bananas"] = {
52074,
},
["Etymidian Rider Immunity"] = {
52075,
},
["Dwarf Gives Papaya"] = {
52076,
},
["Smoldering Flames Persistent"] = {
52077,
},
["Trigger Spawn Dwarf"] = {
52078,
},
["Fierce Lightning Impact"] = {
52079,
},
["Bone Crack"] = {
52080,
},
["Ahunae's Knife"] = {
52083,
52090,
},
["Drakuramas Teleport Script 01"] = {
52089,
},
["Drakuramas Teleport 01"] = {
52091,
},
["Temporary Electrical Charge"] = {
52092,
52097,
},
["Cosmetic Teleport Effect"] = {
52096,
199497,
},
["Charge Up"] = {
52098,
56458,
118025,
270103,
286612,
296266,
},
["Summon Frenyheart Tracker"] = {
52100,
},
["Burning Fists"] = {
52101,
76086,
175593,
272668,
272669,
},
["Gorloc Sleep"] = {
52102,
},
["Stealth Walk Animation"] = {
52103,
},
["Burning Blow"] = {
52105,
},
["Beam Channel"] = {
52106,
},
["Rulers of Wintergrasp"] = {
52108,
},
["Place Logs"] = {
52115,
},
["Pulsing Shards"] = {
52117,
52118,
},
["Jaloot's Intensity"] = {
52119,
},
["Blood Maggot"] = {
52121,
249251,
},
["Blood Machine Beam"] = {
52122,
},
["Sky Darkener Assault"] = {
52124,
52125,
52147,
},
["Incite Maggots"] = {
52126,
249249,
},
["Gigantic Blow"] = {
52139,
},
["Mosswalker Chains"] = {
52140,
},
["Darkmoon Eye"] = {
52141,
132789,
},
["Summon Mosswalker Victim"] = {
52142,
},
["Summon Explosive Rune"] = {
52144,
249268,
},
["Explosive Rune"] = {
52145,
180370,
180375,
180377,
180383,
180385,
256924,
256926,
277625,
277626,
},
["Cosmetic - Love"] = {
52148,
62011,
111786,
129486,
372036,
},
["Bat Net"] = {
52151,
},
["Mounted Autocannon"] = {
52153,
},
["Summon Shinies"] = {
52156,
},
["Mosswalker Quest Credit"] = {
52157,
},
["Mosswalker Self Ping"] = {
52159,
},
["Correct Tracks"] = {
52160,
},
["Gekgek's Say Trigger"] = {
52161,
},
["Gekgek's Say Periodic"] = {
52162,
},
["Incorrect Tracks"] = {
52163,
},
["Scourge Invasion Blood Machine Beam, Vat"] = {
52164,
},
["Cosmetic - Stun Permanent (no anim)"] = {
52165,
},
["Blood Machine Bunny Dest Machine OnSpawn"] = {
52168,
},
["Ravage Mosswalker Victim"] = {
52170,
},
["Don Carlos' Famous Hat"] = {
52172,
},
["Decipher"] = {
52175,
},
["Tomb of the Heartless"] = {
52182,
},
["Bindings of Submission"] = {
52185,
},
["I Sense a Disturbance: Summon Har'koa's Kitten"] = {
52186,
},
["I Sense a Disturbance: Character Force Cast From Gossip"] = {
52187,
},
["I Sense a Disturbance: Abandon Vehicle"] = {
52189,
},
["Summon Gargoyle Vehicle"] = {
52190,
},
["Force Cast Scourge Disguise"] = {
52193,
},
["Force Cast Summon Gargoyle"] = {
52194,
},
["Frostbrood Vanquisher"] = {
52196,
},
["Scroll in Chest"] = {
52198,
},
["Vic's Plane Dummy"] = {
52199,
},
["Summon Vic's Flying Machine"] = {
52200,
},
["Gundam Shot"] = {
52201,
52202,
},
["Gargoyle Flight: Abandon Vehicle"] = {
52203,
},
["Eject Passenger 3"] = {
52205,
64631,
94673,
95204,
290115,
},
["Leaping Face Maul"] = {
52206,
52631,
69504,
71164,
83008,
},
["Devour Humanoid"] = {
52207,
52632,
53110,
53111,
69503,
71163,
83007,
},
["Rainspeaker Treasures: Invisibility"] = {
52213,
},
["Rainspeaker Treasures: See Invisibility"] = {
52214,
},
["Kartak and Sparktouched: Invisibility"] = {
52215,
},
["Kartak and Sparktouched: See Invisibility"] = {
52217,
},
["Vic's Flying Machine"] = {
52218,
},
["The Breath of Har'koa"] = {
52219,
},
["Soul Font Void"] = {
52222,
},
["Squish"] = {
52223,
152584,
153269,
208116,
208118,
208119,
208123,
258890,
258891,
258892,
258893,
259242,
259243,
289132,
295063,
296613,
296614,
299041,
299308,
313033,
1239360,
},
["Cosmetic - Infected Wounds"] = {
52225,
},
["Land Flying Machine"] = {
52226,
56793,
},
["Dilute Blight Cauldron"] = {
52227,
},
["Plague Infected"] = {
52230,
},
["Cauldron Diluted Effect"] = {
52231,
},
["Summon Alarmed Blightguard"] = {
52232,
},
["Teleport Visual (Evil)"] = {
52233,
52235,
},
["Summon Pumpkin Burst Delay"] = {
52236,
},
["Shattering Stomp"] = {
52237,
59529,
142771,
157291,
157307,
157308,
157310,
157311,
211785,
269674,
275552,
319188,
322978,
445559,
1257502,
1264344,
},
["Temper"] = {
52238,
52654,
52661,
308452,
1268828,
},
["Drakuramas Teleport Script 02"] = {
52239,
},
["Drakuramas Teleport 02"] = {
52240,
},
["Dark Banish State"] = {
52241,
},
["Foundation for Revenge: Soul Font Void Channel"] = {
52242,
},
["Orange Radiation, Small"] = {
52243,
},
["Charm Geist"] = {
52244,
},
["Harvest Blight Crystal"] = {
52245,
},
["Dan's Passenger 2 - Abandon"] = {
52246,
},
["Target Crystal"] = {
52247,
},
["Kill Credit - Blighted Geist"] = {
52248,
},
["Quetz'lun's Hex of Air"] = {
52249,
},
["Quetz'lun's Hex"] = {
52250,
},
["Quetz'lun's Hexxing Stick"] = {
52251,
},
["Charm Channel"] = {
52252,
52389,
52487,
53102,
},
["Air-to-Air Rockets"] = {
52254,
},
["Engine on Fire"] = {
52255,
},
["Vic's Flying Machine Validate"] = {
52256,
},
["Summon Harvested Blight Crystal"] = {
52258,
},
["Vic's Flying Machine Aggro Dummy"] = {
52259,
},
["Vic's Flying Machine Aggro Periodic"] = {
52260,
},
["Harvested Blight Crystal Trap"] = {
52261,
},
["Cornered and Enraged!"] = {
52262,
},
["Stolen Horse"] = {
52263,
},
["Deliver Stolen Horse"] = {
52264,
},
["Repo"] = {
52265,
},
["Call the Dark Rider"] = {
52266,
},
["Despawn Horse"] = {
52267,
},
["Lightning Burst"] = {
52269,
54916,
137233,
138196,
224128,
},
["Violent Crash"] = {
52271,
168944,
168959,
168961,
279696,
279697,
},
["Boulder Throw"] = {
52272,
139279,
139280,
167680,
167683,
176225,
258180,
258181,
258182,
276061,
355464,
355465,
399062,
399063,
468959,
468965,
468969,
468974,
},
["Consume Gorloc"] = {
52274,
},
["Realm of Shadows"] = {
52275,
52357,
52359,
52693,
},
["Summon Kartak"] = {
52276,
},
["Summon Deathcharger"] = {
52277,
52291,
52382,
},
["Quetz'lun's Hex of Fire"] = {
52278,
},
["Hell Hath a Fury: High Priestess Tua-Tua on Burn"] = {
52279,
},
["Unbound Charger"] = {
52280,
},
["Flame of the Seer"] = {
52281,
},
["Warlord Roar"] = {
52283,
},
["Quetz'lun's Hex of Frost"] = {
52287,
},
["Summon Dark Rider of Acherus"] = {
52289,
},
["Mastered Elements"] = {
52290,
},
["Despawn Dark Rider of Acherus"] = {
52294,
},
["DK 1"] = {
52298,
52299,
52300,
52301,
52312,
},
["Hell Hath a Fury: High Priest Hawinni on Frozen"] = {
52303,
},
["Furious Charge"] = {
52305,
52311,
101025,
138062,
138063,
202224,
202225,
227510,
272646,
364133,
364180,
364183,
364187,
392233,
392235,
392236,
392597,
418637,
418639,
418640,
418642,
419877,
419879,
425029,
425031,
455846,
455848,
455851,
455853,
},
["Sputum Collected"] = {
52306,
},
["Hydra Sputum"] = {
52307,
},
["Take Sputum Sample"] = {
52308,
},
["Warrior's Will"] = {
52309,
},
["Start Deathcharger Race"] = {
52313,
52360,
},
["Place Charges"] = {
52315,
},
["Defend"] = {
52317,
62552,
62719,
64100,
64101,
66482,
142174,
142392,
236018,
260830,
269110,
415971,
415975,
427342,
427359,
},
["Lumberjack Slam"] = {
52318,
},
["Horseman's Requiem"] = {
52319,
},
["Hell Hath a Fury: Random Circumference Point Ice Chunk"] = {
52320,
},
["Perseverance of the Gods"] = {
52321,
52323,
},
["Detonate Charges"] = {
52322,
},
["Scourgewagon Explosion"] = {
52324,
},
["Explode Scourgewagon:Roller"] = {
52325,
},
["Shadow Pounce"] = {
52327,
183742,
183758,
189187,
245738,
245741,
245742,
254143,
254144,
254151,
254585,
254586,
254587,
387673,
387680,
387693,
387698,
1234231,
1234232,
1234235,
},
["Malleable Ooze"] = {
52328,
},
["Explode Scourgewagon:Frame"] = {
52329,
},
["Explode Scourgewagon:Grill"] = {
52330,
},
["Explode Scourgewagon:Wheel"] = {
52332,
},
["Summon Soo-holu"] = {
52333,
},
["Crude Ooze"] = {
52334,
},
["Drop Scourge Disguise"] = {
52335,
},
["DK 1 Trigger Missile"] = {
52336,
52337,
},
["Hurl Boulder"] = {
52338,
55818,
57618,
59464,
59733,
62306,
67440,
78371,
84562,
84662,
84769,
93763,
114906,
124993,
125000,
133008,
145569,
150883,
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
454815,
},
["Har'koa's Spirit"] = {
52340,
},
["Seething Evil"] = {
52342,
},
["Krik'Thir Subboss Aggro Trigger"] = {
52343,
},
["Ancient Evil"] = {
52345,
},
["Horseman Abilities"] = {
52347,
},
["Start Race"] = {
52348,
293258,
},
["Overtake"] = {
52349,
52350,
},
["Quetz'lun's Protection"] = {
52351,
},
["Devour Flesh"] = {
52352,
52467,
58758,
58762,
70393,
245101,
323696,
330586,
337943,
},
["Script Effect - Creature Capture GUID to Dot Variable"] = {
52353,
},
["Script Effect - Creature Attack GUID from Dot Variable"] = {
52354,
},
["Quest Complete Credit Credit"] = {
52355,
},
["Swift Paws"] = {
52358,
},
["Death Race Complete"] = {
52361,
},
["Horseman's Call"] = {
52362,
},
["Call Salanar"] = {
52363,
},
["Teleport Defenders"] = {
52364,
},
["Split Teleport (Horde) (Boat 1)"] = {
52365,
},
["Quetz'lun's Ritual"] = {
52366,
},
["You Reap What You Sow: Quetz'lun's Ritual 02"] = {
52367,
},
["Detonate Explosives"] = {
52369,
52371,
},
["Periodic Despawn Check"] = {
52370,
},
["Reclaim Power"] = {
52381,
265578,
},
["Cosmetic - Periodic Cower Effect"] = {
52384,
},
["Cosmetic - Periodic Cower"] = {
52385,
},
["You Reap What You Sow: Ritual Bunny Channel"] = {
52388,
},
["Charm Drakuru Servant"] = {
52390,
},
["Scorched Earth"] = {
52392,
52393,
78904,
84324,
114460,
114461,
114463,
114464,
114465,
126856,
126858,
126859,
126862,
126865,
129243,
146221,
146223,
146225,
146228,
146402,
146404,
151766,
151767,
151775,
194324,
227481,
227482,
247135,
247136,
283833,
283834,
283836,
294563,
294709,
294904,
295664,
296375,
370468,
372820,
372825,
373139,
373152,
402401,
402431,
402437,
402444,
405887,
},
["Ferocious Enrage"] = {
52400,
},
["Stunning Force"] = {
52402,
},
["Summon Molten Golem"] = {
52405,
},
["WotLK Prologue Light Beam"] = {
52407,
},
["Seaforium Blast"] = {
52408,
66676,
},
["Destructive Ward Kill Credit"] = {
52409,
},
["Place Seaforium Charge"] = {
52410,
54026,
},
["Darmuk Kill Credit Pulse"] = {
52412,
},
["Darmuk Kill Credit to Master"] = {
52413,
},
["Drag Mine Cart"] = {
52414,
52465,
52595,
},
["Carrying Seaforium"] = {
52415,
52418,
66271,
},
["Summon Mine Cart"] = {
52416,
141550,
141554,
},
["Drop Seaforium Charge"] = {
52417,
},
["Deflection"] = {
52419,
52420,
52879,
59181,
92614,
92615,
114274,
128346,
184778,
256711,
},
["Wyrmrest Defender: On Low Health Boss Emote to Controller - Random"] = {
52421,
},
["Zero Tolerance Heartbeat Script"] = {
52422,
},
["Head Trauma"] = {
52425,
},
["Servant of Drakuru Heartbeat Periodic"] = {
52426,
},
["WotLK Prologue Light Beam, minor"] = {
52427,
},
["Force Unit to cast Light Beam, minor"] = {
52428,
},
["Warped Mind"] = {
52430,
},
["Warped Body"] = {
52431,
},
["Immolation Strike"] = {
52433,
59530,
},
["Scarlet Cannon"] = {
52435,
},
["Scarlet Cannon Assault"] = {
52436,
},
["Summon Skittering Swarmer"] = {
52438,
52439,
},
["Swarm"] = {
52440,
56158,
56159,
56281,
157920,
157921,
157936,
214450,
214456,
225202,
310414,
446272,
1266549,
1266553,
},
["Cool Down"] = {
52441,
52443,
},
["Scarlet Cannon Master"] = {
52447,
},
["Summon Skittering Infector Periodic"] = {
52448,
},
["Summon Skittering Infector"] = {
52449,
52450,
},
["Summon Ghouls"] = {
52451,
52478,
70612,
102603,
102604,
102607,
306097,
},
["Breaking Through Jin'alai: Summon Jan'Alai"] = {
52452,
},
["Breaking Through Jin'Alai: Summon Halazzi"] = {
52453,
},
["Breaking Through Jin'Alai: Summon Nalorakk"] = {
52454,
},
["PvP Vehicle Health Regen Suppression"] = {
52455,
},
["Drak'aguul's Soldiers"] = {
52457,
},
["Drak'aguul's Orders"] = {
52458,
},
["End of Round"] = {
52459,
},
["Unstoppable Enrage"] = {
52461,
53172,
54356,
},
["Hide In Mine Car"] = {
52462,
52463,
},
["Summon Scarlet Miner"] = {
52464,
},
["Drakkari Curse"] = {
52466,
},
["Gift of the Harvester"] = {
52479,
52481,
52482,
},
["Explode Ghoul"] = {
52480,
58825,
},
["Har'koa at Zim'Torga: Invisibility & Mod Scale"] = {
52483,
},
["Zim'Torga: See Har'koa at Zim'Torga Invisibility"] = {
52484,
},
["Altar of Har'koa: See Har'koa at the Altar of Har'koa Invisibility"] = {
52485,
},
["You Reap What You Sow: Quest Complete Force Cast"] = {
52486,
},
["Charm Bloated Abomination"] = {
52488,
},
["You Reap What You Sow: Respawn Chain Bunnies"] = {
52489,
},
["Scarlet Miner Ghoul Transform"] = {
52490,
},
["Elemental Enlightenment"] = {
52495,
},
["Flatulate"] = {
52497,
59564,
},
["Scarlet Ghoul Counter"] = {
52500,
},
["Empowered Moonkin Aura"] = {
52503,
},
["Scarlet Miner Ghost Transform"] = {
52505,
},
["Ragepaw's Presence"] = {
52507,
},
["Burst at the Seams"] = {
52508,
52510,
52811,
59576,
59579,
59580,
},
["Gift of Tharon'ja"] = {
52509,
},
["Oracle Faction Tracking Quest"] = {
52511,
},
["Web Wrap - Kill Webs"] = {
52512,
},
["Gothik Ghoul Ping"] = {
52513,
52514,
},
["Wolvar Faction Tracking Quest"] = {
52515,
},
["Burst at the Seams:Bone"] = {
52516,
},
["Scarlet Ghoul Credit"] = {
52517,
},
["Summon Artruis Quest Complete"] = {
52518,
},
["Ghoulplosion"] = {
52519,
52672,
53278,
53632,
58137,
},
["Explode Abomination:Meat"] = {
52520,
},
["Ghoulzap"] = {
52521,
},
["Hemotoxin"] = {
52522,
52871,
58781,
58782,
354124,
1291471,
},
["Explode Abomination:Bloody Meat"] = {
52523,
},
["Blinding Webs"] = {
52524,
59365,
85826,
},
["Wretching Bile"] = {
52527,
58810,
245119,
},
["Split Teleport (Horde) (Boat 2)"] = {
52528,
},
["Summon Siltslither Eel"] = {
52533,
},
["Fixate Trigger"] = {
52536,
74926,
1285906,
},
["Cannonball"] = {
52539,
89697,
89757,
91788,
95491,
95495,
135337,
135349,
135602,
182227,
182642,
182643,
183389,
184164,
184166,
184168,
185455,
185457,
190747,
190748,
195377,
195409,
198935,
248020,
248021,
259254,
259255,
269414,
269415,
269637,
269640,
283697,
283698,
},
["Forceitem Goregek"] = {
52542,
},
["Forceitem Dajik"] = {
52544,
},
["Forceitem Zepik"] = {
52545,
},
["Initiate Kill Check"] = {
52546,
},
["Forceitem Lafoo"] = {
52547,
},
["Forceitem Jaloot"] = {
52548,
},
["Forceitem Moodle"] = {
52549,
},
["Wolvar Sleep"] = {
52550,
},
["Empowered Tree of Life"] = {
52553,
},
["Dispel Scarlet Ghoul Credit Counter"] = {
52555,
},
["Summon Drostan"] = {
52556,
},
["Force Master to Cast Summon"] = {
52559,
},
["Summon Blood of the Old God"] = {
52560,
},
["Arthas Zombie Catcher"] = {
52562,
},
["Corruption of the Old God"] = {
52564,
82361,
82363,
},
["Troll Explosion"] = {
52565,
252291,
},
["Cobalt Legplates"] = {
52567,
},
["Cobalt Belt"] = {
52568,
},
["Cobalt Boots"] = {
52569,
},
["Cobalt Chestpiece"] = {
52570,
},
["Cobalt Helm"] = {
52571,
},
["Cobalt Shoulders"] = {
52572,
},
["Drostan On Spawn"] = {
52573,
},
["Fuel for the Fire:Troll Explosion"] = {
52575,
},
["Electro-magnetic Pulse"] = {
52576,
},
["Explode Troll:Meat"] = {
52578,
},
["Explode Troll:Bloody Meat"] = {
52580,
},
["Flesh Visual"] = {
52582,
},
["Old God's Influence"] = {
52583,
},
["Influence of the Old God"] = {
52584,
},
["Cue Drostan Response Set 1"] = {
52585,
},
["Assign Kill Credit to Master"] = {
52587,
64095,
},
["Skeletal Gryphon Escape"] = {
52588,
52589,
},
["Forcecast See Chicken Invis"] = {
52591,
},
["Curse of Fatigue"] = {
52592,
59368,
76094,
},
["Bloated Abomination Feign Death"] = {
52593,
},
["Forcecast See Treasure Invis"] = {
52594,
},
["Medallion of Mam'toth"] = {
52596,
},
["Chapter II"] = {
52597,
},
["Ebon Hold: Chapter II, Skybox"] = {
52598,
},
["Out of Bounds"] = {
52599,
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
1277739,
1278913,
},
["Enraged Mammoth"] = {
52600,
},
["Enraged Mammoth: Trample Aura for On Death Kill Credit"] = {
52607,
},
["Throw Lantern"] = {
52608,
81764,
341689,
},
["Savage Roar"] = {
52610,
62071,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 01"] = {
52614,
},
["Frosty"] = {
52615,
170225,
170293,
},
["Summon Drakkari Chieftain"] = {
52616,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 02"] = {
52617,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 03"] = {
52618,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Glow Visual"] = {
52619,
},
["Drakkari Chieftain Kill Credit"] = {
52620,
},
["Mold Rune"] = {
52622,
},
["Rune Power"] = {
52623,
},
["Afterburn"] = {
52624,
59183,
279655,
},
["Sword in Chest"] = {
52625,
},
["Arrow in Face"] = {
52627,
},
["Battle Runes"] = {
52630,
},
["Void Strike"] = {
52633,
60590,
102598,
186292,
190224,
430157,
472271,
1226803,
1231882,
1240853,
1240854,
1269926,
},
["Void Shield"] = {
52634,
58813,
102599,
115236,
115240,
132711,
146789,
146790,
157425,
177268,
202455,
286310,
302322,
314035,
316785,
443254,
457969,
1213562,
1215567,
1220595,
1252511,
1253593,
1253828,
1265994,
1293007,
},
["Accelerate"] = {
52635,
58820,
209006,
220186,
},
["Time Shift"] = {
52636,
61084,
102602,
294491,
},
["See Acherus Invisibility"] = {
52637,
},
["Cowardly Peasant Trigger"] = {
52638,
},
["Forge Force"] = {
52640,
},
["Spring Loaded Cape"] = {
52641,
},
["Dull Weapons"] = {
52642,
52643,
59143,
59144,
},
["Hexed Caches: Hex Master"] = {
52644,
},
["Frigid Breach Area Aura"] = {
52646,
},
["Hex of Agony"] = {
52647,
},
["Hex of Tongues"] = {
52652,
},
["Tiki Hex Remover"] = {
52655,
},
["Cosmetic - Stun Permanent (Freeze Anim)"] = {
52656,
},
["Temporal Vortex"] = {
52657,
58816,
102600,
245089,
424144,
},
["Static Overload"] = {
52658,
52659,
53337,
76650,
92067,
92068,
135596,
136036,
191602,
},
["Arcane Wave"] = {
52660,
58817,
102601,
245090,
1239716,
},
["Spark of Ionar Visual"] = {
52662,
},
["Random Lightning Visual"] = {
52663,
56327,
56914,
64785,
},
["Random Lightning Visual Effect"] = {
52664,
56328,
56915,
64784,
449847,
},
["Disease Expulsion"] = {
52666,
58824,
},
["Spark of Ionar Visual Trigger"] = {
52667,
59833,
},
["Yara's Sword"] = {
52668,
},
["Tiki Dervish Ceremony"] = {
52669,
},
["Enchanted Tiki Dervish: Enchanted Tiki Dervish Glow Visual"] = {
52670,
},
["Arcing Burn"] = {
52671,
59834,
},
["Drek'Maz's Tiki"] = {
52673,
},
["Tiri's Magical Incantation"] = {
52674,
},
["Drakuramas Teleport Script 03"] = {
52676,
},
["Drakuramas Teleport 03"] = {
52677,
},
["Teleporter Scepter Aura"] = {
52678,
},
["Red Radiation"] = {
52679,
54189,
76013,
},
["Voltarus Blight Beam RH"] = {
52681,
},
["Honor Challenge: Summon Challenge Flag Object"] = {
52682,
},
["Scarlet Ghoul"] = {
52683,
},
["Scourge Gryphon"] = {
52685,
},
["Voltarus Blight Beam LH"] = {
52686,
},
["Bombard the Ballistae: Knockback"] = {
52687,
},
["Voltarus Blight Beam 02"] = {
52688,
},
["Ghoul Jump"] = {
52689,
52690,
},
["Horseman Slain"] = {
52692,
},
["Voodoo Doll"] = {
52695,
122151,
285402,
289948,
},
["Constricting Chains"] = {
52696,
58823,
79589,
139647,
},
["Noth's Special Brew"] = {
52697,
},
["Rune of Tordon"] = {
52698,
},
["Smelt Rune"] = {
52699,
},
["Lightning Charged"] = {
52700,
52701,
52710,
64889,
64975,
140268,
198733,
198734,
202886,
202887,
1287980,
},
["Charged Sentry Totem"] = {
52703,
},
["Sentry Shock"] = {
52705,
},
["Create Plague Cauldron"] = {
52706,
},
["See Noth Invisibility"] = {
52707,
},
["Steal Flesh"] = {
52708,
52709,
52711,
52712,
},
["Rune Weaving"] = {
52713,
},
["Revitalizing Rune"] = {
52714,
},
["Terrified"] = {
52716,
133494,
134544,
134863,
135079,
187463,
240278,
274190,
290022,
432663,
466943,
466945,
},
["Cue Drostan Response Set 2"] = {
52725,
},
["Cue Drostan Response Set 3"] = {
52726,
},
["Cue Drostan Response Set 4"] = {
52727,
},
["Cue Drostan Response Set 5"] = {
52728,
},
["Cue Drostan Response Set 6"] = {
52729,
},
["Cue Drostan Response Set 7"] = {
52730,
},
["Cue Drostan Response Set 8"] = {
52731,
},
["Cowardly Citizen Trigger"] = {
52732,
},
["Bracers of Shackled Souls"] = {
52733,
},
["Dajik's Balance"] = {
52734,
52735,
},
["Enchanting Vellum"] = {
52739,
},
["Hurl Weapon"] = {
52740,
59259,
158659,
158660,
158662,
},
["Darkmender's Tincture"] = {
52741,
},
["Head Smack"] = {
52743,
},
["Summon Spark"] = {
52746,
},
["Voracious Appetite"] = {
52748,
52749,
326054,
},
["Impact Shot"] = {
52754,
59148,
346832,
},
["Impact Multi-Shot"] = {
52755,
59147,
},
["Summon Drostan's Fishing Chair"] = {
52757,
},
["Piercing Arrow"] = {
52758,
113479,
113559,
113564,
},
["Barbed Net"] = {
52761,
146774,
259220,
303396,
414463,
414464,
414465,
415037,
1250189,
1250191,
},
["Arc Weld"] = {
52762,
52763,
59085,
59086,
59097,
217725,
413818,
},
["Serrated Arrow"] = {
52764,
},
["Time Warp"] = {
52766,
80353,
96794,
121546,
145534,
162128,
173106,
189359,
227665,
244645,
267575,
287925,
342242,
350249,
397571,
428941,
456662,
459065,
459070,
459074,
},
["Mayor Quimby"] = {
52768,
},
["Disperse"] = {
52770,
83078,
83087,
88097,
88098,
88100,
88101,
123610,
129042,
129043,
233261,
237127,
237129,
237131,
270322,
326890,
},
["Wounding Strike"] = {
52771,
58830,
69651,
75571,
140049,
239811,
},
["Curse of Exertion"] = {
52772,
},
["Renew Steel"] = {
52774,
59160,
},
["Summon Escort"] = {
52775,
243696,
1289982,
},
["Spark Despawn"] = {
52776,
},
["Persuasive Strike"] = {
52781,
},
["Teleport to Ebon Hold"] = {
52782,
},
["Teleport to Eastern Plaguelands"] = {
52784,
},
["Interrogation Quest Credit"] = {
52794,
},
["Summon Seed Pod"] = {
52796,
},
["Interrogation"] = {
52805,
52806,
224026,
345598,
345989,
346028,
347949,
348350,
353414,
},
["Molten Fury"] = {
52812,
60430,
77777,
96917,
103905,
141532,
141534,
388721,
388724,
457803,
458910,
},
["Arctic Winds"] = {
52814,
162319,
162320,
},
["Key of Warlord Zol'Maz"] = {
52815,
},
["Rampage: Akali Chain Anchor On Disturb"] = {
52816,
},
["Glyph"] = {
52817,
},
["Blight Spill"] = {
52822,
},
["Dalaran Flower Grow"] = {
52828,
},
["Dalaran Flower Grow - Summon Flowers"] = {
52832,
},
["Rampage: Akali's Chains - Left Front Paw"] = {
52833,
},
["Rampage: Akali's Chains - Right Front Paw"] = {
52834,
},
["Rampage: Akali's Chains - Right Rear Paw"] = {
52837,
},
["Rampage: Akali's Chains - Left Rear Paw"] = {
52838,
},
["Summon Escort Aura"] = {
52839,
},
["Rampage: Akali's Aura Counter"] = {
52841,
},
["Moonglow Ink"] = {
52843,
},
["Rampage: Rear Paw Invisible Stun Channel"] = {
52844,
},
["Brewfest Mount Transformation (Faction Swap)"] = {
52845,
},
["Port to Coren"] = {
52850,
},
["Escort Dummy 00"] = {
52851,
},
["Victory"] = {
52852,
96908,
97121,
106564,
109234,
109382,
144477,
170975,
178821,
216434,
311273,
333428,
333429,
333430,
333433,
419571,
419582,
419589,
420417,
420431,
420443,
420470,
420471,
420473,
422702,
422703,
422704,
429790,
429792,
429793,
429794,
429804,
429805,
429806,
429807,
429808,
429809,
429845,
429846,
429847,
429980,
430413,
430414,
431672,
431711,
1238518,
1245928,
1266474,
1266475,
1283254,
},
["Wolvar Bowing"] = {
52853,
52854,
},
["Cosmetic - Low Poly Fire (with Sound)"] = {
52855,
71597,
},
["Submission"] = {
52859,
},
["Rampage: Drain Power Effect"] = {
52860,
},
["Devour Wind"] = {
52862,
},
["Drakuru Betrayal Teleport"] = {
52863,
},
["Devour Water"] = {
52864,
},
["Combat Pulse"] = {
52865,
},
["Windshear"] = {
52870,
317258,
},
["Forceitem Xink's Shredder"] = {
52872,
},
["Open Wound"] = {
52873,
1266488,
},
["Oracle Flip"] = {
52876,
52877,
},
["Counterattack"] = {
52881,
52883,
213386,
213389,
},
["Spike Trap"] = {
52886,
52887,
189222,
189223,
324305,
324343,
331321,
331341,
331349,
331353,
400340,
},
["Envenomed Shot"] = {
52889,
},
["Penetrating Strike"] = {
52890,
91426,
},
["Song of Wind and Water"] = {
52892,
},
["Spell Damping"] = {
52896,
52898,
59176,
59177,
},
["Koltira Transform"] = {
52899,
},
["Thunderbolt"] = {
52905,
52906,
52907,
59167,
151153,
151154,
151160,
390449,
415901,
416557,
416729,
417210,
444407,
444418,
444420,
},
["Dig Up Disgruntled Bug"] = {
52917,
},
["Anti-Magic Barrier"] = {
52918,
205725,
205727,
},
["Poisonous Cloud"] = {
52919,
361343,
361368,
438825,
438826,
438827,
438832,
},
["Squash Poisonous Bugs"] = {
52920,
},
["Arc Lightning"] = {
52921,
52924,
105404,
107220,
107222,
107264,
107265,
111205,
111259,
115025,
115026,
115032,
115033,
185973,
195109,
218532,
227269,
227270,
229430,
251524,
251525,
261792,
263607,
459358,
1297778,
1297790,
1305810,
},
["The Inquisitor's Penance"] = {
52922,
52923,
},
["Valroth's Smite"] = {
52926,
},
["Dig Up Disgruntled Bug Cover"] = {
52928,
},
["Summon Valroth's Remains"] = {
52929,
},
["Rampage: Quest Complete Force Cast"] = {
52932,
},
["Rampage: Summon Zul'Aman Gods Master"] = {
52933,
},
["Rampage: Summon Akil'zon"] = {
52934,
},
["Rampage: Summon Halazzi"] = {
52935,
},
["Rampage: Summon Jan'alai"] = {
52936,
},
["Rampage: Summon Nalorakk"] = {
52937,
},
["Pungent Slime"] = {
52938,
},
["Pungent Slime Vomit"] = {
52939,
},
["Sleepy Time!"] = {
52940,
},
["Song of Cleansing"] = {
52941,
},
["Pulsing Shockwave"] = {
52942,
52961,
59836,
59837,
},
["Lightning Whirl"] = {
52943,
54429,
61915,
61916,
63482,
63483,
126522,
309666,
},
["See Chapel Invisibility"] = {
52950,
},
["Chapel Invisibility"] = {
52951,
},
["Cosmetic - Fire Force Shield Dark State"] = {
52952,
},
["Prophet of Akali Convocation"] = {
52956,
},
["Lightning Nova"] = {
52960,
56495,
56502,
57322,
59835,
64216,
65279,
77601,
84544,
136489,
136490,
140574,
140628,
160860,
160863,
220106,
235766,
235874,
270957,
278458,
358131,
},
["Gather Suntouched Water"] = {
52963,
},
["Spark Frenzy"] = {
52964,
52965,
52966,
56322,
56323,
56324,
},
["Create Suntouched Heartblood"] = {
52967,
},
["Heartblood Rage"] = {
52968,
},
["Dispersal"] = {
52972,
},
["Vicious Roar"] = {
52974,
259913,
},
["Frigid Absorbtion"] = {
52979,
52980,
},
["Blood Rejek's Sword"] = {
52981,
52992,
},
["Akali's Immunity"] = {
52982,
},
["Akali's Stun"] = {
52989,
},
["Duel Flag"] = {
52991,
88371,
192125,
275889,
303758,
1269623,
1277757,
},
["Akali's Ritual of Annihilation"] = {
52993,
},
["Duel Victory"] = {
52994,
88372,
},
["Duel!"] = {
52996,
88369,
447171,
},
["Har'koa's Compulsion"] = {
53004,
},
["Glyph of Thorns"] = {
53008,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Glyph of Wild Endurance"] = {
53013,
},
["Summon Anub'ar Champion"] = {
53014,
53064,
53090,
53826,
},
["Summon Anub'ar Necromancer"] = {
53015,
53066,
53092,
53827,
},
["Summon Anub'ar Crypt Fiend"] = {
53016,
53065,
53091,
53828,
},
["Earth's Grasp"] = {
53019,
56425,
},
["Horn of Fecundity"] = {
53020,
},
["Har'koa's Challenge"] = {
53029,
},
["Crusader Parachute"] = {
53031,
},
["Flurry of Claws"] = {
53032,
53033,
76490,
76491,
80365,
80367,
},
["Set Health Random"] = {
53034,
147532,
},
["Summon Anub'ar Champion Periodic"] = {
53035,
},
["Summon Anub'ar Necromancer Periodic"] = {
53036,
},
["Summon Anub'ar Crypt Fiend Periodic"] = {
53037,
},
["Didgeridoo of Contemplation"] = {
53038,
},
["Deploy Parachute"] = {
53039,
75741,
},
["Mixology"] = {
53042,
},
["Electro Shock"] = {
53043,
59168,
64918,
64971,
223067,
305602,
305603,
},
["Storming Bellow"] = {
53047,
},
["Charged Flurry"] = {
53049,
53051,
54025,
61581,
61583,
61584,
},
["Kungaloosh"] = {
53056,
53285,
},
["Crystalline Essence"] = {
53058,
},
["Poison Tipped Spear"] = {
53059,
54630,
59178,
413814,
1283001,
},
["Cover"] = {
53061,
188058,
263275,
263276,
263278,
266213,
267048,
267144,
272144,
272564,
},
["Place Tree"] = {
53063,
},
["Create True Power of the Tempest"] = {
53067,
},
["Runic Focus"] = {
53069,
59153,
61579,
61596,
139497,
},
["Worgen's Command"] = {
53070,
},
["Worgen's Blood"] = {
53073,
53087,
53088,
53089,
},
["Spike Bomb"] = {
53074,
53075,
132712,
132715,
285275,
285276,
285285,
},
["Volatile Trap"] = {
53076,
53079,
334558,
334559,
334561,
334563,
},
["Ensnaring Trap"] = {
53077,
53078,
383974,
383979,
383986,
384148,
385356,
385359,
391226,
396124,
},
["Scarlet Crusade Disguise"] = {
53081,
53083,
},
["Mini Tyrael"] = {
53082,
},
["Volatile Trap Knockback"] = {
53084,
},
["Create Tyrael's Hilt"] = {
53085,
},
["Truesilver Shot"] = {
53093,
53193,
},
["Infected Worgen Bite"] = {
53094,
53174,
},
["Worgen's Call"] = {
53095,
},
["Quetz'lun's Judgment"] = {
53096,
},
["Portal: Acherus"] = {
53097,
},
["Portal Effect: Acherus"] = {
53098,
53099,
},
["Escort Dummy 01"] = {
53100,
},
["Charm Blightblood Troll"] = {
53103,
},
["Scourge Spotlight"] = {
53104,
},
["Acherus Portal Dummy"] = {
53105,
},
["Champion Reaction Trigger"] = {
53106,
},
["Chapter III"] = {
53107,
},
["Dusk Dummy"] = {
53108,
},
["Dusk Enter Dummy"] = {
53109,
},
["Frostbrood Vanquisher Flight"] = {
53112,
},
["Frozen Deathbolt"] = {
53114,
53115,
55414,
},
["Flying Grab"] = {
53116,
},
["Ballista Assault"] = {
53117,
53118,
},
["Cosmetic Flame Dart"] = {
53119,
},
["Teleport: Dalaran - Northrend"] = {
53140,
},
["Portal Effect: Dalaran"] = {
53141,
},
["Portal: Dalaran - Northrend"] = {
53142,
121847,
},
["Cosmetic - Arcane Force Shield Dark State (x2.00)"] = {
53143,
},
["Throw Venture Co. Explosives"] = {
53145,
},
["Have Ghoul Drool"] = {
53146,
},
["Have Abomination Guts"] = {
53147,
},
["Have Blight Crystal"] = {
53149,
},
["Fetch Abomination Guts"] = {
53150,
},
["Fetch Ghoul Drool"] = {
53153,
},
["Fetch Blight Crystal"] = {
53158,
},
["Dancing Rune Weapon Visual"] = {
53160,
},
["Summon Stormwatcher's Head"] = {
53162,
},
["Dessawn Retainer"] = {
53163,
},
["Stormwatcher Helmet"] = {
53166,
},
["Ride Rejek"] = {
53170,
},
["Summon Stormwatcher Head"] = {
53171,
},
["Call of the Frostbrood"] = {
53173,
},
["Web Front Doors"] = {
53177,
},
["Web Side Door"] = {
53185,
},
["Aggro Sasha"] = {
53206,
},
["Chimaera Shot"] = {
53209,
53353,
171454,
171457,
204304,
342049,
344120,
344121,
},
["Apocalypse"] = {
53210,
53745,
99232,
183329,
183330,
202618,
202690,
214839,
220143,
256479,
275699,
316961,
343755,
343758,
1252004,
},
["Post-Apocalypse"] = {
53211,
53212,
},
["Vertex Color Pink"] = {
53213,
},
["Assassinate"] = {
53214,
60045,
60046,
60047,
64063,
179792,
179796,
325395,
333406,
341586,
341587,
341859,
341861,
411073,
411083,
415616,
415617,
415637,
1222005,
1222007,
1248339,
1249943,
1302558,
},
["Frozen Grip"] = {
53218,
53219,
},
["Violent Storm"] = {
53229,
53250,
},
["Piercing Shots"] = {
53234,
},
["Unstable Energy"] = {
53235,
62217,
62451,
62454,
62865,
62922,
116994,
116997,
227529,
227532,
242894,
247644,
247645,
247646,
295579,
295587,
295613,
350455,
365229,
365255,
420275,
423572,
435813,
438583,
438751,
464980,
1243905,
1262535,
1262536,
},
["Plague Sprayer: Huge Explosion"] = {
53236,
},
["Careful Aim"] = {
53238,
63468,
260228,
393952,
},
["Clear Gift of Tharon'ja"] = {
53242,
},
["Unstable Energy Spawner"] = {
53247,
},
["Invigoration"] = {
53253,
53397,
53398,
71881,
71882,
71883,
71884,
71885,
71886,
71887,
71888,
},
["Check Reset"] = {
53255,
},
["Saronite Grenade"] = {
53261,
54466,
},
["Exotic Beasts"] = {
53270,
},
["Master's Call"] = {
53271,
54216,
62305,
272682,
357148,
384633,
384638,
387788,
387802,
387803,
1224810,
1241871,
},
["Decoy Explosive"] = {
53273,
},
["Crystal of the Frozen Grip"] = {
53279,
},
["Volatile Blasting Trigger"] = {
53281,
},
["Crystal of the Violent Storm"] = {
53286,
},
["Crystal of Unstable Energy"] = {
53287,
},
["Flight - Onequah to Light's Breach"] = {
53288,
53289,
},
["Noxious Stings"] = {
53295,
53296,
},
["Flight - Westfall to Light's Breach"] = {
53310,
53311,
},
["Pet Skull Appearance"] = {
53315,
},
["Ghostly Skull"] = {
53316,
},
["Crushing Webs"] = {
53322,
59347,
},
["SelfSheep"] = {
53325,
},
["Throw Wolf Bait"] = {
53326,
},
["Land Flying Machine Credit"] = {
53328,
56794,
},
["Smite Undead"] = {
53329,
},
["Animate Bones"] = {
53334,
53336,
78122,
78123,
90768,
90769,
466100,
},
["Stormwind Harbor Flight - Peaceful"] = {
53335,
},
["Shoot Primer"] = {
53340,
},
["Rune of Razorice"] = {
53343,
332944,
},
["Rune of the Fallen Crusader"] = {
53344,
},
["Arrow Assault"] = {
53345,
53348,
53349,
},
["Frenzyheart Kill Indicator"] = {
53346,
},
["Frenzyheart Kill Credit"] = {
53347,
},
["Quenching Mist"] = {
53350,
},
["Kill Shot"] = {
53351,
79525,
79526,
173642,
317004,
319274,
320976,
435162,
435163,
1232550,
},
["Strength of the Frenzyheart"] = {
53355,
53357,
},
["Etymidian Exit Dummy"] = {
53364,
},
["Unholy Strength"] = {
53365,
},
["Power of the Great Ones"] = {
53371,
53372,
},
["Thunderbrew's Hard Ale"] = {
53373,
},
["Sanctified Wrath"] = {
53376,
171648,
317866,
326731,
},
["Divine Storm"] = {
53385,
58127,
66006,
79970,
107107,
111338,
135404,
150674,
162641,
163888,
165744,
167993,
173087,
174333,
183897,
184043,
184857,
210369,
213843,
221720,
224239,
228256,
242701,
267345,
283588,
315943,
357849,
423593,
444705,
1235205,
1246765,
1250819,
1270856,
1272310,
1272311,
1272317,
1272332,
1272333,
1272334,
},
["GPS (Greater drake Positioning System)"] = {
53389,
},
["Mix Secret Strength of the Frenzyheart"] = {
53392,
},
["Forceitem Thunderbrew's Hard Ale"] = {
53396,
},
["Acid Cloud"] = {
53400,
59419,
86071,
244742,
321225,
321227,
462283,
},
["Flight - Zim'Torga to Light's Breach"] = {
53402,
53404,
},
["Chapter IV (Epilogue)"] = {
53405,
},
["Web Grab"] = {
53406,
56640,
57731,
59106,
59420,
59421,
202462,
263996,
374713,
374716,
374733,
384991,
416746,
436353,
},
["Anchor Here New"] = {
53415,
},
["Energize Polished Crystal"] = {
53416,
},
["Teleport to the Halls of Stone"] = {
53422,
53423,
},
["Throw Bear Pelt"] = {
53425,
},
["Runeforging"] = {
53428,
53431,
53441,
},
["Bear Trap"] = {
53432,
61385,
191031,
191033,
199333,
199337,
199340,
199341,
199343,
203493,
203494,
216143,
220075,
282843,
282845,
},
["Teleport to CoT Stratholme Phase 4"] = {
53435,
53436,
},
["Backbreaker"] = {
53437,
199541,
},
["Incite Horror"] = {
53438,
},
["Arcanite Ripper"] = {
53440,
57361,
},
["WotLK Prologue Frozen Shade Visual"] = {
53444,
},
["WotLK Prologue Frozen Shade, Summon"] = {
53447,
},
["WotLK Prologue Frozen Shade, Face Player"] = {
53449,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["WotLK Prologue Frozen Shade Speech"] = {
53460,
},
["Midnight Ink"] = {
53462,
},
["Return Flesh"] = {
53463,
},
["Split Teleport (Alliance) (Boat 1)"] = {
53464,
},
["Split Teleport (Alliance) (Boat 2)"] = {
53465,
},
["Cauldron Stir"] = {
53466,
54510,
},
["Leeching Swarm"] = {
53467,
53468,
59430,
59431,
66118,
66125,
66240,
276669,
276671,
450632,
450634,
450636,
450637,
},
["Set Oracle Faction Friendly"] = {
53475,
},
["Roar of Sacrifice"] = {
53480,
67481,
278454,
},
["Blood of the Rhino"] = {
53482,
280069,
},
["Set Wolvar Faction Honored"] = {
53487,
},
["Bullheaded"] = {
53490,
63896,
},
["Forcecast Set Wolvar Honored"] = {
53492,
},
["Darting Flames"] = {
53496,
},
["Cornered"] = {
53497,
161128,
},
["Emerge"] = {
53500,
54850,
56508,
65982,
66947,
66949,
75764,
76485,
81948,
82185,
93319,
120458,
120475,
134451,
157782,
157825,
157826,
158789,
183438,
196939,
197207,
214028,
227366,
249364,
253997,
255692,
255888,
257301,
259565,
259812,
264053,
265322,
276688,
316310,
317529,
337265,
337580,
354607,
359996,
367238,
370421,
400141,
409109,
412219,
414870,
426967,
427765,
431366,
432920,
442532,
445720,
448025,
454219,
454897,
457690,
457692,
457694,
463895,
463904,
463918,
466859,
1216960,
1219377,
1219378,
1232783,
1242600,
1284557,
1284582,
1290810,
1299756,
1300646,
1306084,
},
["Flickering Flames"] = {
53504,
},
["Ashbringer VO"] = {
53510,
},
["Frozen Shade, Climax Spawn"] = {
53513,
},
["WotLK - Summon Frozen Shade, Climax"] = {
53518,
},
["Carrion Beetles"] = {
53520,
53521,
431734,
461134,
},
["Summon Frigid Bones"] = {
53525,
},
["Ice Spike Spawn"] = {
53539,
},
["Beacon of Light"] = {
53563,
53652,
88852,
177168,
177174,
214926,
295724,
295725,
1279302,
},
["Hungering Cold"] = {
53570,
61058,
79092,
},
["Infusion of Light"] = {
53576,
54149,
242621,
250389,
253093,
253098,
253099,
356717,
458213,
},
["Hammer of the Righteous"] = {
53595,
54423,
66867,
66903,
66904,
66905,
88263,
150627,
150628,
171922,
177896,
221647,
249690,
249691,
317854,
339091,
},
["Summon Anub'ar Darter"] = {
53599,
},
["Shield of the Righteous"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1230795,
1251859,
1270616,
1270617,
},
["Dart"] = {
53602,
59349,
120142,
120143,
259758,
307335,
332598,
354760,
},
["Degeneration"] = {
53605,
107558,
},
["The Light of Dawn"] = {
53606,
53644,
53645,
53658,
},
["Summon Anub'ar Assassin"] = {
53609,
53610,
},
["Anub'ar Assasssin Visual Passive"] = {
53611,
},
["Summon Anub'ar Guardian Trigger"] = {
53613,
},
["Summon Anub'ar Guardian"] = {
53614,
},
["Summon Anub'ar Venomancer"] = {
53615,
},
["Scourge Aggro Aura"] = {
53623,
53624,
},
["Hero Aggro Aura"] = {
53627,
53628,
},
["Unholy Blight"] = {
53640,
53641,
115989,
115994,
460448,
},
["The Might of Mograine"] = {
53642,
58361,
},
["Fire Seed"] = {
53649,
},
["Light's Beacon"] = {
53651,
177173,
465402,
},
["Alexandros Mograine Spawn"] = {
53667,
},
["Poisoned Fangs Proc"] = {
53668,
53703,
},
["Poisoned Fangs"] = {
53669,
53704,
275752,
275753,
276216,
276217,
},
["Soul Feast"] = {
53677,
53685,
71203,
346157,
},
["Herbalist's Ward"] = {
53678,
},
["Mograine's Charge"] = {
53679,
53683,
},
["Rebuke"] = {
53680,
96231,
134008,
173085,
250288,
277600,
283616,
420090,
451441,
},
["Garok's Battle"] = {
53681,
},
["Verdant Tundra Belt"] = {
53686,
},
["Verdant Tundra Cap"] = {
53687,
},
["Verdant Tundra Boots"] = {
53688,
},
["Verdant Tundra Bracers"] = {
53689,
},
["Verdant Tundra Shoulderpads"] = {
53690,
},
["Vic Dummy"] = {
53697,
},
["Fierce Winds"] = {
53699,
53700,
210934,
210942,
210975,
210976,
210977,
210978,
251069,
268664,
},
["Rebirth of the Ashbringer"] = {
53702,
},
["Tirion's Charge"] = {
53705,
53706,
},
["On Patrol Heartbeat Script"] = {
53707,
},
["Shadow Summon Visual"] = {
53708,
},
["Clear DAILY Patrol SUBQuests 00"] = {
53712,
},
["Clear DAILY Patrol SUBQuests 01"] = {
53713,
},
["Clear DAILY Patrol SUBQuests 02"] = {
53715,
},
["Clear DAILY Patrol SUBQuests 03"] = {
53716,
},
["Corpse Explosion Knockback"] = {
53730,
},
["Wrath Elixir"] = {
53746,
53841,
},
["Elixir of Versatility"] = {
53747,
53847,
},
["Mighty Strength"] = {
53748,
74254,
},
["Guru's Elixir"] = {
53749,
53848,
},
["Crazy Alchemist's Potion"] = {
53750,
53895,
},
["Elixir of Mighty Fortitude"] = {
53751,
53898,
},
["Lesser Flask of Toughness"] = {
53752,
53899,
},
["Nightmare Slumber"] = {
53753,
},
["Flask of the Frost Wyrm"] = {
53755,
53901,
},
["Daze Immunity"] = {
53757,
},
["Flask of Stoneblood"] = {
53758,
53902,
},
["Flask of Endless Rage"] = {
53760,
53903,
},
["Indestructible"] = {
53762,
},
["Open Shadow Portal"] = {
53765,
200603,
},
["Scourge Haunt Visual"] = {
53770,
},
["Transmute: Eternal Life to Shadow"] = {
53771,
},
["Scourge Haunt Visual, Face Player and give GUID"] = {
53772,
},
["Transmute: Eternal Life to Fire"] = {
53773,
},
["Transmute: Eternal Fire to Water"] = {
53774,
},
["Transmute: Eternal Fire to Life"] = {
53775,
},
["Transmute: Eternal Air to Water"] = {
53776,
},
["Transmute: Eternal Air to Earth"] = {
53777,
},
["Lay On Hands"] = {
53778,
},
["Transmute: Eternal Shadow to Earth"] = {
53779,
},
["Transmute: Eternal Shadow to Life"] = {
53780,
},
["Transmute: Eternal Earth to Air"] = {
53781,
},
["Transmute: Eternal Earth to Shadow"] = {
53782,
},
["Transmute: Eternal Water to Air"] = {
53783,
},
["Transmute: Eternal Water to Fire"] = {
53784,
},
["Force player to Summon Scourge Haunt"] = {
53786,
},
["Potion Sickness"] = {
53787,
96329,
},
["Drake Flag Visual"] = {
53797,
},
["Pygmy Oil"] = {
53805,
53806,
53808,
53812,
},
["Injured Oracle Quest Ready"] = {
53807,
},
["Push Ensorceled Choker"] = {
53810,
},
["Forcecast Summon Shaman"] = {
53815,
},
["Teach: Death Gate"] = {
53821,
58351,
317557,
},
["Flip to Light's Hope"] = {
53823,
},
["Trigger Response"] = {
53829,
},
["Bold Scarlet Ruby"] = {
53830,
},
["Bold Bloodstone"] = {
53831,
},
["Delicate Bloodstone"] = {
53832,
},
["Runic Healing Potion"] = {
53836,
},
["Runic Mana Potion"] = {
53837,
},
["Resurgent Healing Potion"] = {
53838,
},
["Icy Mana Potion"] = {
53839,
},
["Elixir of Mighty Agility"] = {
53840,
},
["Subtle Sun Crystal"] = {
53843,
},
["Flashing Bloodstone"] = {
53844,
},
["Smooth Sun Crystal"] = {
53845,
},
["Brilliant Bloodstone"] = {
53852,
},
["Rigid Chalcedony"] = {
53854,
},
["Quick Sun Crystal"] = {
53856,
},
["Mystic Sun Crystal"] = {
53857,
},
["Sovereign Shadow Crystal"] = {
53859,
},
["Shifting Shadow Crystal"] = {
53860,
},
["Glinting Shadow Crystal"] = {
53861,
},
["Mysterious Shadow Crystal"] = {
53865,
},
["Defender's Shadow Crystal"] = {
53869,
},
["Jagged Dark Jade"] = {
53870,
},
["Guardian's Shadow Crystal"] = {
53871,
},
["Inscribed Huge Citrine"] = {
53872,
},
["Etched Shadow Crystal"] = {
53873,
},
["Champion's Huge Citrine"] = {
53874,
},
["Resplendent Huge Citrine"] = {
53875,
},
["Fierce Huge Citrine"] = {
53876,
},
["Deadly Huge Citrine"] = {
53877,
},
["Lucent Huge Citrine"] = {
53879,
},
["Deft Huge Citrine"] = {
53880,
},
["Potent Huge Citrine"] = {
53882,
},
["Veiled Shadow Crystal"] = {
53883,
},
["Willful Huge Citrine"] = {
53884,
},
["Reckless Huge Citrine"] = {
53885,
},
["Stalwart Huge Citrine"] = {
53891,
},
["Accurate Shadow Crystal"] = {
53892,
},
["Resolute Huge Citrine"] = {
53893,
},
["Timeless Shadow Crystal"] = {
53894,
},
["Potion of Nightmares"] = {
53900,
},
["Powerful Rejuvenation Potion"] = {
53904,
},
["Indestructible Potion"] = {
53905,
},
["Nimble Dark Jade"] = {
53917,
},
["Regal Dark Jade"] = {
53918,
},
["Steady Dark Jade"] = {
53919,
},
["Forceful Dark Jade"] = {
53920,
},
["Purified Shadow Crystal"] = {
53921,
},
["Misty Dark Jade"] = {
53922,
},
["Lightning Dark Jade"] = {
53923,
},
["Turbid Dark Jade"] = {
53924,
},
["Energized Dark Jade"] = {
53925,
},
["Radiant Dark Jade"] = {
53932,
},
["Shattered Dark Jade"] = {
53933,
},
["Solid Chalcedony"] = {
53934,
},
["Mighty Arcane Protection Potion"] = {
53936,
},
["Mighty Frost Protection Potion"] = {
53937,
},
["Mighty Shadow Protection Potion"] = {
53938,
},
["Mighty Fire Protection Potion"] = {
53939,
},
["Sparkling Chalcedony"] = {
53941,
},
["Mighty Nature Protection Potion"] = {
53942,
},
["Stormy Chalcedony"] = {
53943,
},
["Delicate Scarlet Ruby"] = {
53945,
},
["Brilliant Scarlet Ruby"] = {
53946,
},
["Subtle Autumn's Glow"] = {
53948,
},
["Flashing Scarlet Ruby"] = {
53949,
},
["Precise Scarlet Ruby"] = {
53951,
},
["Solid Sky Sapphire"] = {
53952,
},
["Sparkling Sky Sapphire"] = {
53954,
},
["Stormy Sky Sapphire"] = {
53955,
},
["Smooth Autumn's Glow"] = {
53957,
},
["Rigid Sky Sapphire"] = {
53958,
},
["Mystic Autumn's Glow"] = {
53960,
},
["Quick Autumn's Glow"] = {
53961,
},
["Sovereign Twilight Opal"] = {
53962,
},
["Shifting Twilight Opal"] = {
53963,
},
["Timeless Twilight Opal"] = {
53965,
},
["Purified Twilight Opal"] = {
53966,
},
["Mysterious Twilight Opal"] = {
53968,
},
["Defender's Twilight Opal"] = {
53972,
},
["Guardian's Twilight Opal"] = {
53974,
},
["Inscribed Monarch Topaz"] = {
53975,
},
["Etched Twilight Opal"] = {
53976,
},
["Champion's Monarch Topaz"] = {
53977,
},
["Resplendent Monarch Topaz"] = {
53978,
},
["Deadly Monarch Topaz"] = {
53979,
53988,
},
["Glinting Twilight Opal"] = {
53980,
},
["Lucent Monarch Topaz"] = {
53981,
},
["Potent Monarch Topaz"] = {
53984,
},
["Veiled Twilight Opal"] = {
53985,
},
["Willful Monarch Topaz"] = {
53986,
},
["Reckless Monarch Topaz"] = {
53987,
},
["Deft Monarch Topaz"] = {
53991,
},
["Stalwart Monarch Topaz"] = {
53993,
},
["Accurate Twilight Opal"] = {
53994,
},
["Jagged Forest Emerald"] = {
53996,
},
["Nimble Forest Emerald"] = {
53997,
},
["Regal Forest Emerald"] = {
53998,
},
["Steady Forest Emerald"] = {
54000,
},
["Forceful Forest Emerald"] = {
54001,
},
["Misty Forest Emerald"] = {
54003,
},
["Turbid Forest Emerald"] = {
54005,
},
["Lightning Forest Emerald"] = {
54009,
},
["Energized Forest Emerald"] = {
54011,
},
["Radiant Forest Emerald"] = {
54012,
},
["Shattered Forest Emerald"] = {
54014,
},
["Set Oracle Faction Honored"] = {
54015,
},
["Forcecast Set Oracle Honored"] = {
54016,
},
["Precise Bloodstone"] = {
54017,
},
["Fierce Monarch Topaz"] = {
54019,
},
["Transmute: Eternal Might"] = {
54020,
},
["Resolute Monarch Topaz"] = {
54023,
},
["Ebon Hold Spirit Healer Res"] = {
54027,
},
["Trespasser!"] = {
54028,
54029,
63986,
63987,
63990,
63991,
225512,
225574,
},
["Unsummon Scourge Haunt"] = {
54035,
},
["Throw Haunted Memento"] = {
54039,
},
["[PH] Dalaran Lamp Lighter"] = {
54040,
},
["Remove Haunted Memento"] = {
54041,
},
["Light Lamp"] = {
54047,
60535,
223388,
},
["Shadow Bite"] = {
54049,
138750,
169883,
251423,
270599,
278732,
285239,
287974,
313929,
360861,
360874,
1217881,
1231356,
1231366,
1293101,
1296896,
},
["Locate Mistwhisper Quest Complete"] = {
54056,
},
["Locate Mosswalker Quest Complete"] = {
54057,
},
["You're a ...! (Effects4)"] = {
54059,
},
["Test - Get Attack Power"] = {
54060,
},
["Monster Slayer's Symbol"] = {
54063,
},
["Forcecast Remove Retainer Items"] = {
54068,
},
["Monster Slayer's Symbol Return"] = {
54070,
},
["Monster Slayer's Dagger"] = {
54071,
},
["Knockback Ball Passive"] = {
54072,
54075,
54077,
54078,
54079,
54080,
},
["Taxi to Stars' Rest Validate"] = {
54076,
},
["Monster Slayer's Holy Water"] = {
54086,
},
["Throw Blight Crystal"] = {
54087,
},
["Drop Disguise"] = {
54089,
},
["Monster Slayer's Kit"] = {
54092,
},
["Befriend Azure Whelping"] = {
54101,
},
["Summon Ethereal Sphere"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Blight Fog"] = {
54104,
54105,
},
["Call Azure Whelping"] = {
54106,
},
["Dalaran Alliance Guard Teleport Call"] = {
54108,
},
["Summon Target Visual"] = {
54111,
},
["Get the Key: Vaelen's Chains - Left Hand"] = {
54112,
},
["Heart of the Phoenix"] = {
54114,
55709,
},
["Blight Crystal Explosion"] = {
54115,
},
["Mana Low"] = {
54116,
},
["Dalaran Alliance Guard Teleport Trap"] = {
54126,
},
["Dalaran Horde Guard Teleport Call"] = {
54128,
},
["Dalaran Horde Guard Teleport Trap"] = {
54129,
},
["Image of Arthas Visual Effect"] = {
54134,
},
["Powerful Strike"] = {
54135,
},
["Blightblood Infusion"] = {
54136,
},
["Power Ball Visual"] = {
54139,
54141,
},
["Svala Transforming"] = {
54140,
54205,
},
["Arthas Transforming Svala"] = {
54142,
},
["Westfall Brigade Scout Size"] = {
54144,
},
["You're a ...! (Effects5)"] = {
54145,
},
["You're a ...! (Effects6)"] = {
54147,
},
["Punch Guy"] = {
54156,
54157,
},
["You're a ...! (Effects7)"] = {
54162,
},
["Summon Players"] = {
54164,
},
["Maker's Sanctuary"] = {
54166,
},
["Drag Mine Cart Check"] = {
54173,
},
["Incite"] = {
54174,
54175,
186885,
250829,
},
["Zepik's Fervor"] = {
54176,
54177,
},
["Goregek's Endurance"] = {
54178,
54179,
},
["An End to the Suffering: Quest Completion Script"] = {
54182,
},
["An End to the Suffering: Quest Complete"] = {
54183,
},
["Claw Slash"] = {
54185,
131133,
431640,
},
["Clockwork Rocket Bot"] = {
54187,
},
["Lifeblood Dummy"] = {
54190,
},
["Lifeblood Siphon"] = {
54191,
},
["Earth's Fury"] = {
54193,
},
["Earth's Wrath"] = {
54195,
},
["Cold Weather Flying"] = {
54197,
54198,
227026,
},
["Nightmare Vulnerability"] = {
54199,
},
["Arcane Barrage Volley"] = {
54202,
59483,
452438,
},
["Power Ball Damage Trigger"] = {
54207,
59476,
},
["Throw Portal Crystal"] = {
54209,
},
["Flask of Pure Mojo"] = {
54212,
54213,
},
["Lich King Facing"] = {
54215,
},
["Elixir of Mighty Strength"] = {
54218,
},
["Elixir of Protection"] = {
54220,
},
["Potion of Speed"] = {
54221,
},
["Potion of Wild Magic"] = {
54222,
},
["Alchemy Discovery"] = {
54225,
},
["Water Blast"] = {
54237,
59520,
77571,
148111,
172186,
195378,
241509,
267969,
270811,
299747,
307732,
388944,
389401,
400078,
414038,
443596,
449709,
450908,
},
["Duel Aura Check 01"] = {
54238,
},
["Ice Paws"] = {
54240,
60915,
},
["Enough"] = {
54245,
},
["Drakuru Death"] = {
54248,
},
["Lava Burn"] = {
54249,
54251,
59470,
59594,
175294,
},
["Drakuru's Skull Missile"] = {
54250,
},
["Spawn Drakuru's Skull"] = {
54253,
},
["Water Globule"] = {
54258,
54260,
54264,
54265,
54266,
54267,
54268,
},
["Splatter"] = {
54259,
297975,
297976,
297985,
297986,
298238,
298240,
298958,
335674,
},
["Argent Tome Book Spawn"] = {
54270,
},
["Death Grip Cooldown Reduction"] = {
54271,
},
["Increase Spell Dam Undead 100"] = {
54288,
},
["Undead Slayer 170"] = {
54289,
},
["Web Shot"] = {
54290,
59362,
86834,
99847,
248552,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Summon Argent Knight (Alliance)"] = {
54296,
},
["WotLK Prologue Dual-plagued Brain, Summon"] = {
54298,
},
["WotLK Prologue Dual-plagued Brain Speech"] = {
54299,
},
["Summon Warbear Matriarch"] = {
54301,
56345,
},
["Argent Knight Despawn Control Aura"] = {
54302,
},
["Force Player Stance"] = {
54304,
},
["Smoldering Leaves"] = {
54305,
},
["Protective Bubble"] = {
54306,
},
["Summon Argent Knight (Horde)"] = {
54307,
},
["Summon Argent Knight"] = {
54308,
},
["Mark of Darkness"] = {
54309,
54310,
59352,
59353,
},
["Crypt Scarab Swarm"] = {
54313,
54317,
},
["Cosmetic Chains"] = {
54319,
54321,
54324,
54327,
54328,
54549,
65612,
68341,
71211,
73964,
75843,
75844,
76489,
77531,
88964,
103875,
103876,
103877,
111350,
141553,
141693,
141694,
141712,
147363,
214055,
214056,
230352,
303684,
372544,
372546,
},
["Unarmed Attack Visual"] = {
54325,
},
["Argent Dawn Banner"] = {
54329,
54471,
},
["Ride TEST Skater"] = {
54335,
},
["Zuramat Add"] = {
54341,
54351,
},
["Zuramat Add 2"] = {
54342,
54358,
59747,
},
["Void Shifted"] = {
54343,
},
["Withering Strike"] = {
54345,
},
["Cosmetic 1h Attack"] = {
54350,
},
["Mark \"S\" Boomstick"] = {
54353,
},
["Explosive Decoy"] = {
54359,
56463,
},
["Remote Detonator"] = {
54360,
157267,
1296191,
},
["Void Shift"] = {
54361,
59743,
108968,
118594,
134977,
155524,
157036,
157037,
201382,
207714,
207716,
208438,
278998,
302884,
309492,
309493,
316662,
},
["Summon Void Sentry"] = {
54369,
},
["Sybil Force Reaction"] = {
54376,
},
["Grizzly Hills - Pit Fighting Spectator - Say"] = {
54377,
},
["Burst"] = {
54379,
105219,
122532,
125054,
173081,
179579,
193263,
213979,
221209,
221210,
221211,
240443,
243237,
267778,
269002,
309703,
324210,
334335,
336351,
336352,
355798,
355801,
357440,
357450,
366566,
372130,
374569,
375614,
378055,
378057,
388635,
412430,
441005,
454388,
466183,
1217872,
1217884,
1217998,
1248453,
1284965,
},
["Copy of Shoot"] = {
54380,
},
["Archery Missile"] = {
54383,
},
["Medium Shot"] = {
54384,
},
["Darmuk's Vigilance"] = {
54386,
},
["Level 1 Optic Link"] = {
54393,
},
["Level 2 Optic Link"] = {
54394,
},
["Level 3 Optic Link"] = {
54395,
},
["Optic Link"] = {
54396,
84298,
},
["Tyrael Dance"] = {
54398,
},
["Water Wall"] = {
54400,
301109,
301802,
396743,
},
["Land Mine Knockback"] = {
54402,
69725,
},
["Scourgestone"] = {
54403,
},
["Practice Arrow"] = {
54405,
},
["Archery Dummy"] = {
54407,
},
["From Their Corpses, Rise!: Summon Corrupted Scarlet Onslaught"] = {
54415,
},
["Ray of Pain"] = {
54416,
54438,
59523,
59525,
},
["Ray of Suffering"] = {
54417,
54442,
59524,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Argent Wisdom"] = {
54419,
},
["Deliver Gryphon"] = {
54420,
},
["Stormforged Beam"] = {
54430,
},
["Sparksocket AA: Aggro Check"] = {
54432,
},
["Hostile Airspace"] = {
54433,
},
["Sparksocket AA: Periodic Aura"] = {
54434,
},
["Random Circumference Point Feather Brown"] = {
54455,
},
["Random Circumference Point Feather Red"] = {
54456,
},
["Random Circumference Point Feather Blue"] = {
54457,
},
["Brunnhildar Disguise"] = {
54461,
},
["Artificer's Beam"] = {
54464,
},
["Leaping Face Smash"] = {
54468,
},
["Blood of Sseratus"] = {
54482,
},
["Vigor of Sseratus"] = {
54483,
},
["Summon Drakkari Snake"] = {
54484,
},
["Magnetic Pull Alt"] = {
54485,
},
["Jump Attack"] = {
54487,
56113,
61227,
64953,
84815,
164889,
172603,
172604,
172616,
},
["Argent Glory"] = {
54492,
},
["Summon Plague Spray"] = {
54496,
},
["Lesser Armor"] = {
54497,
},
["Quest Invisibility 1"] = {
54500,
57744,
65050,
84346,
84762,
171514,
},
["See Quest Invisibility 1"] = {
54502,
57745,
65051,
226041,
},
["Quest Invisibility 2"] = {
54503,
65052,
},
["See Quest Invisibility 2"] = {
54504,
65053,
},
["Plague Shield"] = {
54512,
},
["Summon Proto-Drake Mount"] = {
54513,
},
["Frost Tip"] = {
54514,
54515,
},
["Loken Sit"] = {
54519,
},
["Shroud of Darkness"] = {
54524,
54525,
59745,
59746,
220110,
220111,
220112,
220113,
275007,
330466,
330467,
339128,
},
["Torment"] = {
54526,
99253,
99254,
99255,
99256,
99258,
136885,
139550,
142934,
142942,
142983,
169900,
183349,
185245,
186454,
187553,
189963,
196778,
202615,
202634,
202635,
206470,
206472,
206483,
206485,
208109,
213527,
213528,
226269,
233103,
233104,
234406,
235020,
236548,
241858,
249155,
249156,
263037,
267427,
267430,
272890,
280943,
297912,
305907,
305912,
305916,
306197,
306208,
311332,
311368,
311369,
311383,
314026,
314075,
321048,
325121,
329305,
334282,
344908,
344911,
349873,
349893,
349974,
349976,
349977,
350071,
350072,
350073,
350217,
351194,
351580,
351581,
351582,
351583,
352158,
352209,
352631,
352655,
353023,
353087,
353800,
354488,
355909,
356571,
356573,
356576,
356599,
356605,
356695,
358435,
358452,
358524,
362401,
362415,
363710,
363724,
365182,
365183,
365184,
365185,
365436,
370071,
450094,
1245521,
1245522,
1245570,
1245574,
1245576,
},
["Corrosive Saliva"] = {
54527,
84297,
174628,
1295097,
},
["Improved Land Mine"] = {
54536,
},
["Land Mine Proximity Warning"] = {
54538,
},
["Throw Ice Boulder"] = {
54539,
},
["Opening Scarlet Onslaught Trunk"] = {
54544,
},
["Summon Stormforged Raider"] = {
54547,
},
["Vrykul Bowshot"] = {
54548,
},
["Cobalt Triangle Shield"] = {
54550,
},
["Tempered Saronite Belt"] = {
54551,
},
["Tempered Saronite Boots"] = {
54552,
},
["Tempered Saronite Breastplate"] = {
54553,
},
["Tempered Saronite Legplates"] = {
54554,
},
["Tempered Saronite Helm"] = {
54555,
},
["Tempered Saronite Shoulders"] = {
54556,
},
["Saronite Defender"] = {
54557,
},
["Vrykul Bowshot Periodic Trigger"] = {
54558,
},
["Self-Immolation and Knockdown (Short)"] = {
54561,
},
["Whammy"] = {
54565,
},
["Taxi to Death's Breach"] = {
54567,
},
["Taxi to Death's Breath"] = {
54568,
},
["Stance Check"] = {
54569,
54570,
54571,
},
["Teach Summon Miniwing"] = {
54573,
},
["Taxi to Ebon Hold"] = {
54574,
54575,
},
["Forceitem U.D.E.D."] = {
54576,
},
["Throw U.D.E.D."] = {
54577,
},
["Death Coil Cosmetic"] = {
54578,
},
["Coagulate"] = {
54580,
},
["Mammoth Explosion Spell Spawner"] = {
54581,
},
["Plasma"] = {
54582,
54583,
},
["Unstable Explosive"] = {
54584,
},
["Runeforging Credit"] = {
54586,
},
["Lurker Spawn Trigger"] = {
54587,
},
["Whirling Winds"] = {
54589,
77316,
77321,
77333,
139166,
139167,
139172,
158087,
165513,
201117,
201118,
391380,
},
["Serpent Strike"] = {
54593,
54594,
106823,
128409,
270872,
398253,
1306761,
1306763,
},
["Form Check"] = {
54595,
54596,
54597,
54598,
54599,
54600,
},
["Chained Peasant (LH)"] = {
54602,
},
["Serpent's Agility"] = {
54603,
},
["Brain Bolt: Teleport Gadgetzan"] = {
54605,
},
["Lingering Presence of Quetz'lun"] = {
54606,
},
["Chained Peasant (RH)"] = {
54610,
},
["Teach Summon Jubling"] = {
54611,
},
["Chained Peasant (Chest)"] = {
54612,
},
["Chained Peasant (Breath)"] = {
54613,
},
["Steam-Powered Auctioneer"] = {
54614,
},
["WotLK - Pick up Victim"] = {
54618,
},
["Teach Summon Sprite Darter"] = {
54619,
},
["Teleport Crystal: Teleport to Dalaran AICast Script"] = {
54620,
},
["Ejector Seat"] = {
54621,
133037,
169031,
},
["WotLK - Get Picked Up"] = {
54622,
},
["Quest - Mammoth Explosion Summon Object"] = {
54623,
54627,
54628,
},
["WotLK - Pick Me Up!"] = {
54624,
},
["Summon Mammoth Meat"] = {
54625,
},
["Teach Summon Worg Pup"] = {
54631,
},
["Claws of Ice"] = {
54632,
198364,
198365,
},
["Teach Summon Smolderweb Hatchling"] = {
54634,
},
["Phase Shift: Garm Assault"] = {
54635,
},
["Vrykul Random Shot"] = {
54645,
},
["Spirit Burn"] = {
54647,
54651,
1258502,
1258503,
},
["WotLK - Frost Wyrm - Find Victim"] = {
54656,
},
["Incorporeal"] = {
54657,
158943,
167012,
206566,
398205,
408801,
410500,
410501,
410503,
410705,
410708,
410709,
412127,
464370,
464749,
1219457,
1240080,
1259073,
1260502,
1302132,
},
["WotLK - Frost Wyrm - Drop Victim"] = {
54660,
},
["Crushing Victim"] = {
54662,
},
["Vrykul Bowshot Missed"] = {
54664,
},
["Sapper Charge"] = {
54666,
73457,
82867,
271437,
},
["Sapper... CHARGE"] = {
54667,
},
["Unlocking Soul Prison"] = {
54669,
},
["Transporter Spawn"] = {
54674,
},
["Teach Summon Prairie Chicken"] = {
54677,
},
["Brute Force"] = {
54678,
1261046,
1261148,
},
["WotLK - Frost Wyrm - Get Dropped"] = {
54679,
},
["Monstrous Bite"] = {
54680,
125096,
269349,
},
["Ablaze"] = {
54683,
188208,
279489,
279491,
279494,
279501,
279925,
386682,
},
["Rocket Splat"] = {
54685,
},
["WotLK - Frost Wyrm - Frost Blast"] = {
54686,
},
["Cold Feet"] = {
54687,
91978,
385701,
385706,
1268671,
1268673,
},
["Teach Summon Wolpertinger"] = {
54688,
},
["Froststorm Breath"] = {
54689,
92380,
95725,
},
["Cosmetic - Immolation (Whole Body) 6 Sec"] = {
54690,
},
["WotLK - Frost Wyrm - Frost Blast Timer"] = {
54691,
},
["Vrykul Bowshot Missed Visual"] = {
54692,
},
["Garm Attacker Kill Credit"] = {
54693,
},
["Dummy Effect"] = {
54694,
139965,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Oozing Wound"] = {
54697,
388963,
},
["WotLK - Frost Wyrm - Shoot Wurm"] = {
54698,
},
["Teleport to Heart of Acherus"] = {
54699,
54700,
54742,
54744,
},
["WotLK - Frost Wyrm - Shoot Wurm Timer"] = {
54702,
},
["Track Mechanicals"] = {
54705,
229533,
},
["Sonic Awareness (DND)"] = {
54707,
},
["MOLL-E"] = {
54710,
56472,
},
["Scrapbot"] = {
54711,
},
["Cobalt Bomb"] = {
54712,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc"] = {
54713,
},
["Mortal Strikes"] = {
54715,
54716,
59454,
59455,
418058,
418059,
418060,
418061,
},
["Snow Storm State"] = {
54717,
},
["WotLK - Frost Wyrm - Shoot Wurm Anim"] = {
54720,
},
["Teleport to Hall of Command"] = {
54724,
54725,
54745,
54746,
},
["Winged Steed of the Ebon Blade"] = {
54726,
54727,
54729,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters"] = {
54728,
},
["Electromagnetic Pulse"] = {
54735,
54750,
467559,
},
["EMP Generator"] = {
54736,
},
["Trigger Dust Cloud Impact"] = {
54737,
},
["Star of Light"] = {
54738,
54739,
},
["Dust Cloud Impact (Bigger)"] = {
54740,
},
["Glyph of Regrowth"] = {
54743,
},
["Electromagnetic Discharge"] = {
54751,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters Timer"] = {
54752,
},
["White Polar Bear"] = {
54753,
},
["Glyph of Wrath"] = {
54756,
},
["Pyro Rocket"] = {
54757,
},
["Summon Icefang"] = {
54768,
150161,
},
["Bone Saw"] = {
54770,
54771,
163607,
163608,
233441,
233444,
234550,
248741,
},
["Electromagnetic Pulse (DND)"] = {
54773,
},
["Abandon Vehicle"] = {
54775,
92678,
116559,
159424,
161563,
165117,
169643,
182693,
218832,
250663,
252301,
253317,
254375,
264313,
266208,
267445,
270238,
270369,
305390,
319374,
1213659,
},
["Plague Splash"] = {
54780,
56538,
313176,
},
["Force Reaction Frost Vrykul"] = {
54784,
},
["Icefang Begin Pathing"] = {
54788,
},
["Frag Belt"] = {
54793,
},
["Voodoo Flames"] = {
54795,
},
["FLAMING Arrow Triggered Effect"] = {
54798,
},
["Frost Giant Kill Credit (Thru Vehicle)"] = {
54799,
},
["Frostworg Kill Credit (Thru Vehicle)"] = {
54804,
},
["Arcane Power Trigger"] = {
54806,
},
["Sonic Shield"] = {
54808,
55019,
125001,
},
["Glyph of Rip"] = {
54818,
},
["Drenched in Mojo"] = {
54819,
59461,
},
["Frost Giant Kill Credit 01"] = {
54822,
},
["Frostworg Kill Credit 01"] = {
54823,
},
["Glyph of Moonfire"] = {
54829,
},
["Shartuul Kill Credit"] = {
54837,
},
["Purified Spirit"] = {
54838,
54839,
450805,
450820,
450867,
},
["Thunder Capacitor"] = {
54841,
1262635,
},
["Thunder Charge"] = {
54842,
},
["X-Ray Specs"] = {
54844,
},
["Glyph of Starfire"] = {
54845,
},
["Mojo Volley"] = {
54847,
54849,
59452,
59453,
},
["Emerge Summon"] = {
54851,
},
["Nitro Boosts"] = {
54861,
55004,
55016,
133022,
142568,
},
["Summon Plagued Construct"] = {
54862,
},
["Mark of the Orca"] = {
54872,
},
["Create Key to Searing Gorge"] = {
54880,
},
["Create Key to the Arcatraz"] = {
54881,
},
["Create Shadowforge Key"] = {
54882,
},
["Create Skeleton Key"] = {
54883,
},
["Create Shattered Halls Key"] = {
54884,
},
["Create The Master's Key"] = {
54885,
},
["Create Jump-a-tron 4000 Key"] = {
54886,
},
["Create They Eye of Haramad"] = {
54887,
},
["Elemental Spawn Effect"] = {
54888,
},
["Unstable Explosive Detonation"] = {
54892,
},
["Frost Giant Kill Credit (on Self)"] = {
54893,
},
["Icy Imprisonment"] = {
54894,
55045,
},
["Frostworg Kill Credit (on Self)"] = {
54896,
},
["Flying (DND)"] = {
54898,
112884,
},
["Knockback 15"] = {
54899,
91593,
},
["Missiles"] = {
54900,
54901,
183426,
324718,
328721,
328722,
328732,
328733,
},
["Mechanical Suit ZX-5103"] = {
54903,
},
["Sawblade"] = {
54904,
76764,
164603,
175005,
175006,
286302,
294649,
294663,
307018,
319690,
319822,
324048,
350617,
470149,
},
["Proto-Drake Ejection"] = {
54906,
},
["Riding Icefang"] = {
54908,
},
["WotLK - Frost Wyrm - Slow following Wyrm"] = {
54914,
},
["WotLK - Frost Wyrm - Slow following Wyrm Timer"] = {
54915,
},
["Spiked Cobalt Helm"] = {
54917,
},
["Spiked Cobalt Boots"] = {
54918,
},
["Aerial Leap"] = {
54932,
},
["Hyldnir Harpoon"] = {
54933,
},
["Spiked Cobalt Shoulders"] = {
54941,
},
["Cosmetic Orange Cloud"] = {
54942,
},
["Spiked Cobalt Chestpiece"] = {
54944,
},
["Spiked Cobalt Gauntlets"] = {
54945,
},
["Spiked Cobalt Belt"] = {
54946,
},
["Spiked Cobalt Legplates"] = {
54947,
},
["Spiked Cobalt Bracers"] = {
54948,
},
["Horned Cobalt Helm"] = {
54949,
},
["Swift Wings"] = {
54950,
296128,
},
["Skewer"] = {
54951,
104936,
115330,
115376,
195512,
195513,
242092,
242093,
249919,
272420,
295766,
299889,
314130,
378757,
384473,
417751,
},
["Initial Proto-Drake"] = {
54952,
},
["Impaling Charge"] = {
54956,
54958,
59827,
},
["Dire Stomp"] = {
54959,
},
["WotLK - Frost Wyrm - Drop Victim, Damage"] = {
54960,
},
["Rocket"] = {
54961,
150097,
166493,
171948,
195410,
195412,
231293,
286297,
},
["Ticking Bomb"] = {
54962,
61393,
64068,
104781,
175631,
},
["Teleporter Power Cell"] = {
54963,
},
["Summon and Mount Frosthound"] = {
54964,
},
["Bolthorn's Rune of Flame"] = {
54965,
54966,
59617,
59618,
},
["WotLK City Attacks Ice Block"] = {
54967,
},
["Divine Flame"] = {
54968,
},
["Summon Constrictor"] = {
54969,
270430,
},
["Venom Bolt"] = {
54970,
59839,
124955,
305236,
305238,
1310680,
1310683,
1315829,
},
["Create Arathor Battle Tabard"] = {
54971,
},
["Create Battle Tabard of the Defilers"] = {
54973,
},
["Create Blood Knight Tabard"] = {
54974,
},
["Create Tabard of the Argent Dawn"] = {
54975,
},
["Create Tabard of the Hand"] = {
54976,
},
["Create Green Trophy Tabard of the Illidari"] = {
54977,
},
["Reinforced Cobalt Shoulders"] = {
54978,
},
["Reinforced Cobalt Helm"] = {
54979,
},
["Reinforced Cobalt Legplates"] = {
54980,
},
["Reinforced Cobalt Chestpiece"] = {
54981,
},
["Create Purple Trophy Tabard of the Illidari"] = {
54982,
},
["Heart Beam Visual"] = {
54988,
},
["Chains of the Scourge"] = {
54990,
55009,
},
["Face Me"] = {
54991,
350231,
350559,
350560,
458214,
},
["Shartuul Kill Credit Script Effect"] = {
54992,
},
["Frosthound Periodic"] = {
54993,
},
["Summon Stormforged Pursuer"] = {
54994,
},
["Delicious Roasted Boar"] = {
54995,
},
["Ice Slick"] = {
54996,
},
["Winter Garb"] = {
55000,
},
["Flexweave Underlay"] = {
55002,
},
["Brewfest Garb"] = {
55005,
},
["Create Tabard of the Achiever"] = {
55006,
},
["Create Tabard of the Protector"] = {
55008,
},
["Lok'lira's Bargain"] = {
55012,
72914,
},
["Saronite Protector"] = {
55013,
},
["Saronite Bulwark"] = {
55014,
},
["Tempered Saronite Gauntlets"] = {
55015,
},
["Tempered Saronite Bracers"] = {
55017,
},
["Sonic Awareness"] = {
55018,
},
["Piss off Enemy"] = {
55025,
},
["Frosthound Boss Emote"] = {
55026,
},
["Piss off Enemy Timer"] = {
55027,
},
["Summon Freed Proto-Drake"] = {
55028,
},
["Ride Freed Proto-Drake"] = {
55029,
},
["Hyldsmeet Proto-Drake No Rider"] = {
55032,
},
["Despawn Hyldsmeet Proto-Drake"] = {
55033,
},
["Fire Extinguisher"] = {
55035,
55037,
80209,
471345,
},
["Frosthound Boss Emote 2"] = {
55036,
},
["Contact Brann"] = {
55038,
61122,
},
["Gnomish Lightning Generator"] = {
55039,
55069,
56469,
},
["Despawn Hyldsmeet Proto-Drake Master"] = {
55042,
},
["Hyldsmeet Proto-Drake No Rider Master"] = {
55043,
},
["Cold Hearted: Ice Shard Impact"] = {
55047,
},
["Free Brunnhildar Prisoner"] = {
55048,
},
["Crush Victim, NPC (DND)"] = {
55051,
},
["Varian Leap"] = {
55054,
55365,
55367,
},
["Brilliant Saronite Legplates"] = {
55055,
},
["Brilliant Saronite Gauntlets"] = {
55056,
},
["Brilliant Saronite Boots"] = {
55057,
},
["Brilliant Saronite Breastplate"] = {
55058,
},
["Custom Walk"] = {
55059,
},
["Arbiter's Judgment"] = {
55063,
},
["Revenge for the Vargul: Summon Thane Illskar the Damned"] = {
55064,
},
["Toppling Tower"] = {
55065,
},
["Flower Power"] = {
55067,
1258018,
},
["Mr. Chilly"] = {
55068,
},
["Shadow Cultist: Blue Smoke Beam"] = {
55070,
},
["Flame Spit"] = {
55071,
55072,
99996,
162904,
162905,
162911,
162912,
162925,
162939,
170452,
172574,
174791,
174792,
210859,
247573,
258216,
343002,
343003,
344726,
411157,
467519,
1250223,
1297026,
1305900,
1317598,
},
["Summon Liberated Brunnhildar"] = {
55073,
},
["Ride Proto-Drake"] = {
55074,
},
["Ping Proto-Drake"] = {
55075,
},
["Sun Scope"] = {
55076,
56470,
},
["Blood Plague"] = {
55078,
55264,
55322,
55973,
57601,
58840,
58844,
59984,
60950,
61111,
61601,
67722,
69911,
71923,
79901,
164327,
222466,
271140,
282129,
290539,
1235372,
},
["Poison Nova"] = {
55081,
59842,
68989,
184380,
220267,
267273,
343038,
455892,
1254304,
1254305,
},
["Bird Swoop"] = {
55082,
},
["Unlock Shackle"] = {
55083,
103878,
103879,
103880,
},
["Barrel o' Fun"] = {
55084,
55088,
},
["Unshackled!"] = {
55085,
},
["Mount Brann's Flying Machine"] = {
55089,
56603,
290838,
},
["Grip of Slad'ran"] = {
55093,
},
["Frost Fever"] = {
55095,
67719,
67767,
69917,
195617,
195621,
283499,
292493,
314859,
1235371,
},
["Mojo Frenzy"] = {
55096,
55163,
},
["Summon Phantom"] = {
55097,
55205,
102200,
},
["Snake Wrap"] = {
55099,
55126,
55128,
},
["Numbing Roar"] = {
55100,
},
["Determined Gore"] = {
55102,
59444,
},
["Determined Stab"] = {
55104,
},
["Numbing Shout"] = {
55106,
},
["Luminous Charger"] = {
55115,
},
["Snake Wrap - Kill Snakes"] = {
55127,
},
["Data Stream"] = {
55134,
},
["Heartseeker Scope"] = {
55135,
56478,
},
["Begin Approach A"] = {
55137,
},
["Frost Blast Find Loc (DND)"] = {
55138,
},
["Brunnhildar Pre-Ejection"] = {
55141,
},
["ProtoDrakeKill Credit"] = {
55143,
},
["Liberated Vrykul Kill Credit"] = {
55144,
},
["Liberated Kill Credit Script"] = {
55145,
},
["Dummy - LAB"] = {
55160,
55168,
},
["Retrieve Data"] = {
55161,
},
["The Ocular: Transform"] = {
55162,
},
["Swift Spectral Gryphon"] = {
55164,
1289395,
},
["Combine Disk Fragments"] = {
55165,
},
["Periodic Proto-Landing A"] = {
55167,
},
["Swift Flying Wisp"] = {
55173,
},
["Honed Cobalt Cleaver"] = {
55174,
},
["Savage Cobalt Slicer"] = {
55177,
},
["Saronite Ambusher"] = {
55179,
},
["Saronite Shiv"] = {
55181,
},
["Furious Saronite Beatstick"] = {
55182,
},
["Corroded Saronite Edge"] = {
55183,
},
["Corroded Saronite Woundbringer"] = {
55184,
},
["Saronite Mindcrusher"] = {
55185,
},
["Chestplate of Conquest"] = {
55186,
},
["Legplates of Conquest"] = {
55187,
},
["Charged Disk"] = {
55197,
},
["Cloak of Tormented Skies"] = {
55199,
},
["Sturdy Cobalt Quickblade"] = {
55200,
},
["Cobalt Tenderizer"] = {
55201,
},
["Forged Cobalt Claymore"] = {
55203,
},
["Notched Cobalt War Axe"] = {
55204,
},
["Deadly Saronite Dirk"] = {
55206,
},
["Smelt Titansteel"] = {
55208,
},
["Smelt Titanium"] = {
55211,
},
["Hysteria"] = {
55213,
55975,
201146,
223894,
250505,
292971,
294670,
312677,
456707,
},
["Avalanche"] = {
55216,
69455,
74196,
74197,
164919,
164921,
164922,
164923,
165424,
183088,
183092,
183094,
183095,
183100,
207142,
207150,
219542,
219553,
219555,
219559,
219683,
219687,
219689,
219691,
237057,
237059,
237063,
237375,
237376,
257575,
257577,
257578,
258084,
258085,
258086,
258087,
285254,
287565,
287580,
287585,
288262,
288263,
288284,
288742,
375812,
375820,
375821,
386295,
419978,
419980,
419983,
419988,
420124,
},
["Unholy Presence"] = {
55222,
},
["Free Rageclaw"] = {
55223,
},
["Archivist's Scan"] = {
55224,
},
["Rescue Freed Prisoner"] = {
55227,
},
["Periodic Proto-Landing B"] = {
55228,
},
["Begin Approach B"] = {
55229,
},
["Periodic Proto-Landing C"] = {
55230,
},
["Begin Approach C"] = {
55231,
},
["Vampiric Blood"] = {
55233,
},
["Fly Transition"] = {
55238,
},
["Towering Chains"] = {
55240,
},
["Towering Chains ME"] = {
55241,
},
["Proto Drake Chain Channel"] = {
55244,
},
["Comfy Racoonskin Hat"] = {
55246,
},
["Whirling Slash"] = {
55249,
55250,
59824,
59825,
},
["Towering Horror Knockback, Self Stun"] = {
55251,
},
["Scrapbot Construction Kit"] = {
55252,
55254,
},
["Force Cast Initial Proto-Drake"] = {
55253,
},
["Increase Critical Healing Effect 3%"] = {
55256,
},
["Despawn Bunny"] = {
55257,
},
["Harpy Dive"] = {
55263,
},
["Deathly Stare"] = {
55269,
},
["Siege Shell"] = {
55274,
59392,
171605,
171606,
171641,
246826,
246837,
},
["2% Maximum Mana"] = {
55275,
},
["Thrusters"] = {
55279,
55286,
84880,
},
["Low Burn"] = {
55280,
},
["Toy Plane Cable"] = {
55281,
},
["+1% Shield Block Value"] = {
55283,
},
["Siege Ram"] = {
55284,
},
["Autokill Hawk"] = {
55287,
},
["It's All Fun and Games: The Ocular On Death"] = {
55288,
},
["It's All Fun and Games: The Ocular Kill Credit"] = {
55289,
},
["Hurl Ice Club"] = {
55290,
},
["Periodic Club Throw"] = {
55291,
},
["Dismount Deathcharger"] = {
55294,
},
["Club Impact"] = {
55295,
},
["Drink Wine"] = {
55296,
205641,
222930,
228114,
235276,
281705,
},
["Vengeance Bindings"] = {
55298,
},
["Righteous Gauntlets"] = {
55300,
},
["Daunting Handguards"] = {
55301,
},
["Helm of Command"] = {
55302,
139002,
139011,
139937,
139939,
139940,
139941,
},
["Daunting Legplates"] = {
55303,
},
["Righteous Greaves"] = {
55304,
},
["Savage Saronite Bracers"] = {
55305,
},
["Savage Saronite Pauldrons"] = {
55306,
},
["Savage Saronite Waistguard"] = {
55307,
},
["Savage Saronite Walkers"] = {
55308,
},
["Savage Saronite Gauntlets"] = {
55309,
},
["Savage Saronite Legplates"] = {
55310,
},
["Savage Saronite Hauberk"] = {
55311,
},
["Savage Saronite Skullshield"] = {
55312,
},
["Ravenous Hunger"] = {
55316,
338050,
338078,
342741,
343276,
361923,
361935,
361943,
361951,
},
["Brutal Swipe"] = {
55319,
55324,
56586,
1275810,
},
["Dismount Rhino"] = {
55325,
},
["+2% Mana"] = {
55337,
},
["Invigorating Earthsiege Health Regen"] = {
55341,
},
["2% Increased Armor Value from Items"] = {
55344,
},
["Reduce Spell Damage Taken by 2%"] = {
55345,
},
["Dark Jade Focusing Lens"] = {
55346,
56205,
},
["Siphon Power"] = {
55349,
57863,
79319,
186244,
186245,
218910,
299104,
299115,
360928,
376706,
376716,
376727,
389056,
389092,
389486,
389490,
454606,
1236189,
1236193,
1236215,
},
["Siphoned Power"] = {
55350,
57864,
71605,
71636,
218561,
218713,
218714,
218715,
368792,
368796,
1249041,
1249044,
},
["Summon Lo'Gosh"] = {
55352,
},
["WotLK Prolgoue - Lo'Gosh Ghost Effect"] = {
55353,
},
["Fear Duration Reduced by 10%"] = {
55357,
},
["Stun Duration Reduced by 10%"] = {
55358,
},
["Create Gooey Ghoul Drool"] = {
55363,
},
["Create Ghoul Drool Cover"] = {
55364,
},
["Silence Duration Reduced by 10%"] = {
55366,
},
["Summon Stefan"] = {
55368,
},
["Titansteel Destroyer"] = {
55369,
},
["Titansteel Bonecrusher"] = {
55370,
},
["Titansteel Guardian"] = {
55371,
},
["Spiked Titansteel Helm"] = {
55372,
},
["Tempered Titansteel Helm"] = {
55373,
},
["Brilliant Titansteel Helm"] = {
55374,
},
["Spiked Titansteel Treads"] = {
55375,
},
["Tempered Titansteel Treads"] = {
55376,
},
["Brilliant Titansteel Treads"] = {
55377,
},
["Reduces Snare/Root Duration by 10%"] = {
55378,
},
["Skyflare Swiftness"] = {
55379,
55380,
},
["Summon Frostborn Axemaster"] = {
55383,
56116,
},
["Shielded Skyflare Diamond"] = {
55384,
},
["Summon Persistence Waypoint 00"] = {
55385,
},
["Tireless Skyflare Diamond"] = {
55386,
},
["Forlorn Skyflare Diamond"] = {
55387,
},
["Impassive Skyflare Diamond"] = {
55388,
},
["Chaotic Skyflare Diamond"] = {
55389,
},
["Destructive Skyflare Diamond"] = {
55390,
},
["Summon Persistence Waypoint 01"] = {
55391,
},
["Ember Skyflare Diamond"] = {
55392,
},
["Enigmatic Skyflare Diamond"] = {
55393,
},
["Swift Skyflare Diamond"] = {
55394,
},
["Thundering Skyflare Diamond"] = {
55395,
},
["Insightful Earthsiege Diamond"] = {
55396,
},
["Bracing Earthsiege Diamond"] = {
55397,
},
["Eternal Earthsiege Diamond"] = {
55398,
},
["Powerful Earthsiege Diamond"] = {
55399,
},
["Relentless Earthsiege Diamond"] = {
55400,
},
["Austere Earthsiege Diamond"] = {
55401,
},
["Persistent Earthsiege Diamond"] = {
55402,
},
["Trenchant Earthsiege Diamond"] = {
55403,
},
["Invigorating Earthsiege Diamond"] = {
55404,
},
["Beaming Earthsiege Diamond"] = {
55405,
},
["Despawn Stefan"] = {
55406,
},
["Revitalizing Skyflare Diamond"] = {
55407,
},
["Navarius CustomSpell01"] = {
55408,
},
["The Shadow Vault: Phase Shift II"] = {
55409,
},
["Clearquests"] = {
55410,
56518,
},
["Clearquest"] = {
55411,
55412,
55413,
107081,
},
["On Voltarus"] = {
55415,
},
["Light as a Feather"] = {
55416,
217228,
},
["Kill Credit Aura"] = {
55418,
88271,
},
["Vargul Plaguebolt"] = {
55419,
},
["Dalaran Firework"] = {
55420,
243501,
},
["Gymer's Throw"] = {
55421,
},
["Chromie Whisper"] = {
55423,
60499,
60507,
60508,
},
["Grabbed"] = {
55424,
98169,
205044,
217969,
1270656,
},
["Gymer's Smash"] = {
55426,
55427,
},
["Gymer's Roar"] = {
55429,
},
["Gymer's Buddy"] = {
55430,
},
["Summon Gymer"] = {
55431,
},
["Kill Flowers"] = {
55432,
},
["Summon Flower"] = {
55433,
61818,
130647,
221909,
},
["Zul'Drak Invisibility Master (NPC)"] = {
55434,
},
["Zul'Drak Invisibility Master (PC)"] = {
55435,
},
["Ride Frostbite Primer"] = {
55457,
},
["Ride Frostbite"] = {
55460,
},
["Dim Location Ping"] = {
55465,
},
["Dim Location Periodic"] = {
55466,
},
["Savage Hill Gnoll Ping"] = {
55468,
},
["Kill Credit Test"] = {
55469,
370263,
371939,
},
["Jump!"] = {
55473,
97442,
97456,
137263,
1236831,
1238951,
1239382,
},
["Cosmetic - Sleep Zzz"] = {
55474,
66111,
84186,
110165,
145953,
171172,
172852,
178450,
222124,
246849,
246865,
257448,
266099,
302892,
308936,
323771,
327881,
330271,
367386,
425026,
425028,
425359,
},
["Grow Flower Patch"] = {
55475,
130648,
},
["Frostbite Boss Emote"] = {
55476,
},
["Frostbite Boss Emote 2"] = {
55477,
},
["Increased Spell Penetration 9"] = {
55478,
},
["Force Obedience"] = {
55479,
},
["Collapsing Cave"] = {
55486,
407708,
407734,
407735,
407738,
407739,
407776,
407777,
407897,
407899,
407900,
},
["Frost Spit"] = {
55510,
55511,
57833,
57834,
201493,
392482,
411159,
1262735,
1262739,
1277000,
},
["Call of Earth"] = {
55512,
60207,
89513,
172911,
175827,
175834,
178202,
299393,
},
["Gymer's Grab"] = {
55516,
},
["Ghoul Crush"] = {
55517,
55519,
},
["Obedience Chains"] = {
55520,
},
["Place Explosive Bundle"] = {
55522,
},
["Hurl Ice Club2"] = {
55524,
},
["Blowing Up Gymer's Lock"] = {
55525,
},
["Rhino Ride"] = {
55526,
},
["Rhino Ride Effect"] = {
55527,
},
["Summon Earthen"] = {
55528,
465448,
465449,
466594,
466595,
},
["Gymer Lock Explosion"] = {
55529,
},
["Mechano-Hog"] = {
55531,
58961,
59100,
60866,
433865,
433875,
},
["Gem Perfection"] = {
55534,
55790,
},
["Frostweave Net"] = {
55536,
55898,
},
["Healing Winds"] = {
55549,
195380,
195381,
373660,
382214,
387966,
450559,
450560,
},
["Jagged Knife"] = {
55550,
},
["Slam Ground"] = {
55563,
},
["Increase Versatility 15"] = {
55564,
},
["Increase Spell Power 15"] = {
55565,
55595,
},
["Powerful Blow"] = {
55567,
58612,
},
["Summon Gymer (Force)"] = {
55568,
},
["Vargul Explosion"] = {
55569,
55571,
},
["Brann Signal to Self"] = {
55578,
},
["Trigger Brann Signal"] = {
55579,
},
["Mana Link"] = {
55580,
55581,
55582,
},
["WotLK - Frost Wyrm - Shoot Wurm, Rifle"] = {
55586,
},
["Tuskarr Turtle Rider CustomSpell01"] = {
55587,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc, Rifle"] = {
55588,
},
["Brann: Force player to speak 1"] = {
55589,
},
["Brann: Force player to speak 2"] = {
55590,
},
["Clean"] = {
55592,
327340,
327447,
330275,
336512,
},
["Necrotic Aura"] = {
55593,
199642,
201752,
201753,
214968,
228583,
305621,
},
["Increase Stamina 25"] = {
55596,
},
["Cleanse Magic"] = {
55598,
},
["Puncturing Strike"] = {
55603,
55605,
59022,
59023,
172361,
242376,
},
["Death Plague"] = {
55604,
55645,
72864,
72865,
72867,
72879,
72929,
},
["Goblin Miner Escort Start"] = {
55611,
},
["Goblin Miner Quest Ready"] = {
55612,
},
["Goblin Miner Quest Complete"] = {
55616,
},
["Mojo Wave"] = {
55626,
58993,
},
["Mojo Puddle"] = {
55627,
58994,
59451,
459168,
},
["First Lieutenant"] = {
55629,
},
["Shining Spellthread"] = {
55630,
56008,
},
["Brilliant Spellthread"] = {
55631,
56009,
},
["Azure Spellthread"] = {
55632,
56010,
},
["Body of Stone"] = {
55633,
},
["Sapphire Spellthread"] = {
55634,
56011,
},
["Gymer 50%"] = {
55639,
},
["Regurgitate"] = {
55643,
134385,
180411,
222389,
222390,
237600,
237601,
264177,
264184,
264185,
264188,
308927,
308928,
308931,
310969,
313093,
333895,
1296050,
1296058,
1296067,
1296069,
1304491,
},
["Stampede!"] = {
55644,
174785,
174786,
472741,
1258338,
},
["Gymer 15%"] = {
55649,
},
["Spring"] = {
55652,
},
["Dust Cloud Impact (Bigger) Loop"] = {
55653,
},
["Eternal Belt Buckle"] = {
55655,
55656,
},
["Navarius Kill Credit"] = {
55660,
},
["Algar Kill Credit"] = {
55661,
},
["Thrym Kill Credit"] = {
55662,
},
["Cosmetic - Drunken Intoxication (Visual Only)"] = {
55664,
104186,
},
["Petrifying Scream"] = {
55676,
},
["Remove Collapsing Cave Aura"] = {
55693,
},
["Goblin Teleporter: to K3"] = {
55695,
},
["Cosmetic - Sleep Zzz Breakable"] = {
55701,
78677,
96007,
106562,
120703,
131727,
133131,
140387,
159510,
159689,
185095,
261948,
265075,
273800,
281690,
371465,
381960,
382051,
432356,
1253974,
1301067,
1304131,
},
["Cobra Strike"] = {
55703,
59020,
61550,
},
["Mine Enchanted Earth"] = {
55705,
},
["Sinister Shield"] = {
55706,
},
["Summon Remote-Controlled Plane"] = {
55707,
},
["Storm Cloud Visual"] = {
55708,
},
["Weakened Heart"] = {
55711,
},
["Summon Scripted Eagle"] = {
55712,
},
["Torn Earth"] = {
55715,
55800,
61897,
},
["Victorious Challenger Dummy"] = {
55716,
},
["Clutch of Death"] = {
55718,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (L)"] = {
55731,
},
["Chilled Shot"] = {
55735,
55736,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (R)"] = {
55738,
},
["Pet Toy - Pet Grooming Kit - Sparkle Breath"] = {
55739,
},
["Accelerated"] = {
55742,
96980,
97142,
206825,
},
["Fire Revenant Entrance"] = {
55745,
},
["Argent Fury"] = {
55747,
55748,
},
["Chilling Blow"] = {
55755,
55756,
},
["Earth Revenant Entrance"] = {
55759,
},
["Water Revenant Entrance"] = {
55760,
},
["Air Revenant Entrance"] = {
55761,
},
["Orinoko's Leap"] = {
55762,
55930,
},
["Tuskarr Smash"] = {
55763,
384530,
},
["Cosmetic - Boulder State"] = {
55766,
},
["Earthen - Boulder Rush"] = {
55770,
},
["Earthen - Boulder Rush (Charge)"] = {
55771,
},
["Earthen - Boulder Rush (Knockback)"] = {
55772,
},
["Horde Control Phase Shift"] = {
55773,
60028,
295832,
},
["Alliance Control Phase Shift"] = {
55774,
60027,
295830,
},
["Clearquests Aura"] = {
55778,
55781,
56517,
},
["Clearquest Aura"] = {
55779,
55780,
},
["Phase Shift 1: Foote Steppes"] = {
55782,
},
["Phase Shift 2: Foote Steppes"] = {
55783,
},
["Mammoth Jack"] = {
55785,
},
["Teach"] = {
55787,
},
["Falling Dragon"] = {
55788,
},
["Falling Dragon Feign Death"] = {
55795,
},
["Get the Key: Vaelen's Chains - Right Hand"] = {
55796,
},
["Telluric Poultice"] = {
55797,
},
["Healing Finished"] = {
55804,
},
["Aid of the Earthen"] = {
55808,
},
["Trigger Aid of the Earthen"] = {
55809,
},
["Boss Light Fire Portal State"] = {
55810,
},
["Flaming Harpoon"] = {
55812,
},
["Eck Bite"] = {
55813,
},
["Eck Spit"] = {
55814,
},
["Eck Spring"] = {
55815,
55837,
},
["Eck Berserk"] = {
55816,
},
["Eck Residue"] = {
55817,
},
["Summon Iron Golem (Phase 1)"] = {
55819,
},
["Dispose of Guardian"] = {
55820,
},
["Massive Stomp"] = {
55821,
55826,
71114,
122408,
139262,
164587,
175301,
216480,
253731,
277446,
282676,
286397,
288339,
288344,
298399,
306629,
355050,
373920,
373928,
455877,
1218117,
1290578,
},
["Summon Stormforged Warrior (Phase 1)"] = {
55822,
},
["Force Cast Dispose of Guardian"] = {
55823,
},
["Red Wyrmrest Warden Beam"] = {
55824,
},
["Jump Land"] = {
55832,
},
["Earthen Spawn Effect"] = {
55833,
},
["Cobalt Bracers"] = {
55834,
},
["Cobalt Gauntlets"] = {
55835,
},
["Titanium Weapon Chain"] = {
55836,
55839,
},
["Green Wyrmrest Warden Beam"] = {
55838,
},
["Blue Wyrmrest Warden Beam"] = {
55840,
},
["Bronze Wyrmrest Warden Beam"] = {
55841,
},
["Training Dummy"] = {
55842,
55843,
},
["End Fight, Garrosh"] = {
55844,
},
["Power Spark"] = {
55845,
55849,
55852,
56152,
368429,
368430,
},
["Shadow Void"] = {
55847,
59014,
80999,
136094,
},
["Vortex"] = {
55853,
55873,
55883,
56105,
56237,
56256,
56263,
56264,
56265,
56266,
59666,
59668,
61068,
61071,
61072,
61073,
61074,
61075,
68446,
73040,
78972,
128078,
147304,
147305,
147308,
147321,
147515,
161035,
161038,
162432,
162548,
207868,
207871,
208550,
208551,
214183,
214184,
214185,
214239,
261832,
261833,
355901,
363524,
363610,
398870,
1282863,
1282877,
1282879,
1282894,
1284997,
1285008,
},
["Phase Shift 1: Frost Giants"] = {
55857,
},
["Phase Shift 2: Frost Giants"] = {
55858,
},
["Jormungar Spawn"] = {
55859,
},
["Shoveltusk Charge"] = {
55860,
},
["Rotate 360 (Fast)"] = {
55861,
},
["Thunderblade"] = {
55864,
55866,
},
["Cataclysm Copy"] = {
55865,
},
["Stinky Beard"] = {
55867,
},
["WotLK - Frost Wyrm - Frost Blast Frost Ground"] = {
55868,
},
["Orb of Flame"] = {
55872,
},
["Trigger Captive Mechagnome Signal"] = {
55874,
},
["Captive Mechagnome Signal"] = {
55875,
},
["Plague Contamination"] = {
55876,
},
["Vendor - Throw Sack (Open at Top)"] = {
55877,
},
["Vendor - Throw Sack (Closed)"] = {
55880,
},
["Orb of Storms"] = {
55882,
},
["Orb of Lightning"] = {
55885,
},
["Orb of Water"] = {
55888,
},
["Orb of Frost"] = {
55889,
253649,
253650,
253690,
253697,
288617,
288618,
288619,
288629,
288647,
288651,
},
["Vendor - Throw - Request - Sack (Closed)"] = {
55890,
},
["Flame Sphere Spawn Effect"] = {
55891,
},
["Vendor - Throw - Request - Sack (Open at Top)"] = {
55894,
},
["Flame Sphere Summon"] = {
55895,
59511,
59512,
},
["Bolt of Frostweave"] = {
55899,
},
["Bolt of Imbued Frostweave"] = {
55900,
},
["Duskweave Leggings"] = {
55901,
},
["Frostwoven Shoulders"] = {
55902,
},
["Frostwoven Robe"] = {
55903,
},
["Frostwoven Gloves"] = {
55904,
},
["Frostwoven Boots"] = {
55906,
},
["Frostwoven Cowl"] = {
55907,
},
["Frostwoven Belt"] = {
55908,
},
["Mystic Frostwoven Shoulders"] = {
55910,
},
["Mystic Frostwoven Robe"] = {
55911,
},
["Blast of Air"] = {
55912,
75079,
},
["Mystic Frostwoven Wristwraps"] = {
55913,
},
["Duskweave Belt"] = {
55914,
},
["Magma Wave"] = {
55916,
83018,
166988,
200404,
200418,
209947,
217090,
345454,
358747,
373742,
373756,
373762,
373767,
400950,
462987,
462988,
463057,
463145,
},
["Duskweave Cowl"] = {
55919,
},
["Duskweave Wristwraps"] = {
55920,
},
["Duskweave Robe"] = {
55921,
},
["Duskweave Gloves"] = {
55922,
},
["Duskweave Shoulders"] = {
55923,
},
["Duskweave Boots"] = {
55924,
},
["Black Duskweave Leggings"] = {
55925,
},
["Flame Sphere Periodic"] = {
55926,
59508,
},
["Sear Beam"] = {
55927,
57748,
58938,
59509,
},
["Flame Sphere Visual"] = {
55928,
},
["Conjure Flame Sphere"] = {
55931,
},
["Vendor - Throw Sack - Received"] = {
55932,
},
["Say your line!"] = {
55933,
},
["Valkyrion Fire"] = {
55934,
},
["Yell your line!"] = {
55935,
},
["Fishy Scent"] = {
55937,
457450,
457452,
},
["Hungry Penguins"] = {
55938,
},
["Clear your line!"] = {
55939,
},
["Black Duskweave Robe"] = {
55941,
},
["Summon Battle Eagle"] = {
55942,
},
["Black Duskweave Wristwraps"] = {
55943,
},
["Spectator - Cheer Aura"] = {
55944,
},
["Spectator - Cheer Trigger"] = {
55945,
},
["Summon Whisker"] = {
55946,
455029,
},
["Flame Sphere Death Effect"] = {
55947,
},
["Portal Visual (Closed)"] = {
55949,
},
["Eye Gouge"] = {
55951,
55955,
82766,
83863,
86068,
90913,
115007,
116543,
117507,
120471,
183651,
183672,
185093,
258208,
},
["Phase Shift 3: Fjorn's Anvil"] = {
55952,
},
["Force Reaction Sons of Hodir"] = {
55953,
},
["Ride Snorri"] = {
55957,
},
["Embrace of the Vampyr"] = {
55959,
59513,
},
["Guide Snorri"] = {
55962,
},
["Veranus Chain Channel"] = {
55963,
},
["Eagle Flight"] = {
55971,
},
["Spell Deflection"] = {
55976,
63077,
63089,
},
["Heart Strike"] = {
55978,
79885,
165760,
206930,
222418,
228645,
270133,
270151,
282134,
282611,
282613,
282618,
282625,
282629,
290534,
316575,
317090,
328287,
445504,
460501,
},
["Mammoth Trumpet"] = {
55981,
},
["Lay to Rest"] = {
55983,
},
["Summon Frost Giant Spirit"] = {
55986,
},
["Engulfing Fireball"] = {
55987,
55988,
},
["Spirit Particles (Corpse)"] = {
55989,
},
["Summon Frost Dwarf Spirit"] = {
55991,
},
["Summon Frost Dwarf Spirit 01"] = {
55992,
},
["Red Lumberjack Shirt"] = {
55993,
},
["Blue Lumberjack Shirt"] = {
55994,
},
["Yellow Lumberjack Shirt"] = {
55995,
},
["Green Lumberjack Shirt"] = {
55996,
},
["Red Workman's Shirt"] = {
55997,
},
["Blue Workman's Shirt"] = {
55998,
},
["Rustic Workman's Shirt"] = {
55999,
},
["Green Workman's Shirt"] = {
56000,
},
["Moonshroud"] = {
56001,
},
["Ebonweave"] = {
56002,
},
["Spellweave"] = {
56003,
106043,
},
["Abyssal Bag"] = {
56004,
},
["Glacial Bag"] = {
56005,
},
["Mysterious Bag"] = {
56006,
},
["Frostweave Bag"] = {
56007,
},
["Cloak of the Moon"] = {
56014,
},
["Cloak of Frozen Spirits"] = {
56015,
},
["Wispcloak"] = {
56016,
59817,
},
["Deathchill Cloak"] = {
56017,
59841,
},
["Hat of Wintry Doom"] = {
56018,
},
["Silky Iceshard Boots"] = {
56019,
},
["Deep Frozen Cord"] = {
56020,
},
["Frostmoon Pants"] = {
56021,
},
["Light Blessed Mittens"] = {
56022,
},
["Aurora Slippers"] = {
56023,
},
["Moonshroud Robe"] = {
56024,
},
["Moonshroud Gloves"] = {
56025,
},
["Ebonweave Robe"] = {
56026,
},
["Ebonweave Gloves"] = {
56027,
},
["Spellweave Robe"] = {
56028,
},
["Spellweave Gloves"] = {
56029,
},
["Frostwoven Leggings"] = {
56030,
},
["Frostwoven Wristwraps"] = {
56031,
},
["Disciplining Rod"] = {
56033,
},
["Master's Spellthread"] = {
56034,
75154,
125496,
},
["Plaguebolt"] = {
56038,
1277184,
},
["Sanctified Spellthread"] = {
56039,
75155,
125497,
},
["Crystallized Water"] = {
56040,
},
["Crystallized Earth"] = {
56041,
},
["Crystallized Fire"] = {
56042,
},
["Crystallized Life"] = {
56043,
},
["Crystallized Shadow"] = {
56044,
},
["Crystallized Air"] = {
56045,
},
["Portal Beam"] = {
56046,
160020,
192578,
194560,
},
["Random Portal"] = {
56047,
},
["Bold Dragon's Eye"] = {
56049,
},
["Summon Iron Warrior (Phase 1)"] = {
56050,
},
["Summon Iron Caster (Phase 1)"] = {
56051,
},
["Delicate Dragon's Eye"] = {
56052,
},
["Brilliant Dragon's Eye"] = {
56053,
},
["Subtle Dragon's Eye"] = {
56055,
},
["Flashing Dragon's Eye"] = {
56056,
},
["Savage Ledge: See Instructor Hroegar's Invisibility"] = {
56057,
},
["Get the Key: Instructor Hroegar's Invisibility"] = {
56058,
},
["Spectator - Request Food Trigger"] = {
56059,
},
["Spectator - Request Food Aura"] = {
56060,
},
["Thunderous Stomp"] = {
56062,
118973,
392406,
455028,
},
["Spectator - Force Say"] = {
56066,
63812,
63813,
},
["Summon Red Dragon Buddy"] = {
56070,
58846,
},
["Ride Red Dragon Buddy"] = {
56071,
56072,
},
["Summon Smoldering Scrap"] = {
56073,
},
["Sphere Visual"] = {
56075,
56102,
},
["Mystic Dragon's Eye"] = {
56079,
},
["Summon Nikita"] = {
56080,
},
["Precise Dragon's Eye"] = {
56081,
},
["Summon Billie"] = {
56082,
},
["Quick Dragon's Eye"] = {
56083,
},
["Rigid Dragon's Eye"] = {
56084,
},
["Smooth Dragon's Eye"] = {
56085,
},
["Solid Dragon's Eye"] = {
56086,
},
["Sparkling Dragon's Eye"] = {
56087,
},
["Stormy Dragon's Eye"] = {
56088,
},
["Engulf in Flames"] = {
56092,
61621,
},
["Cosmetic - Parachute"] = {
56093,
74401,
76403,
131372,
141430,
371726,
1224396,
1224397,
1224398,
},
["Vendor - Bark Aura"] = {
56094,
},
["Vendor - Bark Trigger"] = {
56096,
},
["Hover Fall"] = {
56100,
56157,
60425,
255001,
},
["Summon Frozen Iron Scrap"] = {
56101,
},
["Worg Bite"] = {
56114,
},
["End Fight, Thrall is wounded"] = {
56115,
},
["End Fight, Thrall"] = {
56117,
},
["Smolder Smoke"] = {
56118,
},
["Summon Swarmers"] = {
56119,
},
["Summon Swarm Guardian"] = {
56120,
},
["Ruby Hare"] = {
56121,
},
["Vendor - Throw Sack To Player (Open at Top)"] = {
56122,
},
["Vendor - Throw Sack To Player - Create Popcorn"] = {
56123,
},
["Vendor - Throw Sack To Player - Create Peanuts"] = {
56125,
},
["Vendor - Throw Sack To Player (Closed)"] = {
56127,
},
["Ale - Drink Tracker"] = {
56128,
},
["Cut Off"] = {
56129,
},
["Brood Plague"] = {
56130,
59467,
341959,
},
["Warbear Force Reaction"] = {
56132,
56351,
},
["Sacrifice Visual"] = {
56133,
},
["Jump From Egg"] = {
56134,
},
["Frost Nova Effect"] = {
56135,
79138,
},
["Sprained Ankle"] = {
56138,
},
["Vendor - Throw Ale To Player - Create Ale"] = {
56139,
},
["Summon Power Spark"] = {
56140,
56142,
},
["Vendor - Throw Ale To Player - Throw"] = {
56141,
},
["Acidic Retch"] = {
56143,
275966,
291380,
},
["Vendor - Throw Ale To Player - Check"] = {
56144,
},
["Aching Bones"] = {
56147,
},
["Sacrifice Beam"] = {
56150,
},
["Guardian Aura"] = {
56151,
56153,
66160,
},
["Begin Armor Test"] = {
56173,
},
["Twilight Serpent"] = {
56184,
},
["Force Cast Begin Armor Test"] = {
56185,
},
["Sapphire Owl"] = {
56186,
56187,
},
["Emerald Boar"] = {
56188,
},
["Sound War Horn"] = {
56189,
282610,
},
["Shadow Crystal Focusing Lens"] = {
56190,
56206,
},
["Shadow Jade Focusing Lens"] = {
56191,
56208,
},
["Unlocking Jotunheim Cage"] = {
56192,
},
["Bloodstone Band"] = {
56193,
},
["Sun Rock Ring"] = {
56194,
},
["Jade Dagger Pendant"] = {
56195,
},
["Blood Sun Necklace"] = {
56196,
},
["Dream Signet"] = {
56197,
},
["Gadgetzan Teleport"] = {
56198,
},
["Figurine - Ruby Hare"] = {
56199,
},
["Raging Bull"] = {
56200,
},
["Figurine - Twilight Serpent"] = {
56201,
},
["Figurine - Sapphire Owl"] = {
56202,
},
["Figurine - Emerald Boar"] = {
56203,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Human)"] = {
56207,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Night Elf)"] = {
56209,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Orc)"] = {
56212,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Troll)"] = {
56214,
},
["Gift of the Herald"] = {
56219,
},
["Valduran's Channel"] = {
56220,
},
["Dark Command"] = {
56222,
75823,
172962,
222409,
327528,
355492,
},
["Web Rope"] = {
56223,
372137,
398274,
398895,
401024,
434868,
438871,
},
["Summon Repel Point"] = {
56225,
},
["Salvage Corpse"] = {
56227,
},
["Create Fireforged Eyes"] = {
56230,
},
["Titansteel Shanker"] = {
56234,
},
["Create Chocolate Cake Slice"] = {
56236,
},
["Horrify"] = {
56244,
},
["Chocolate Celebration Cake"] = {
56245,
},
["Glyph of Felguard"] = {
56246,
57263,
},
["Vehicle Exit Dummy - LAB"] = {
56252,
},
["End Fight, Thrall recovers"] = {
56253,
},
["Create Lovely Cake Slice"] = {
56254,
},
["Lovely Cake"] = {
56255,
},
["Create Berry Pie Slice"] = {
56260,
},
["Big Berry Pie"] = {
56261,
},
["AV Quest Invis Type A"] = {
56267,
56269,
},
["Wormhole: Gadgetzan"] = {
56273,
},
["Bouldercrag's Bomb"] = {
56275,
},
["Read Pronouncement"] = {
56278,
},
["Cudgel of Saronite Justice"] = {
56280,
},
["Felguard"] = {
56285,
},
["Thrall's Big Hit, Lightning Bolt"] = {
56287,
},
["Thrall's Big Hit, Lightning Bolt, Summon"] = {
56300,
},
["Hodir's Helm Bunny: Invisibility"] = {
56304,
},
["See Quest Invisibility 1 (Ice Spike Bunny)"] = {
56305,
},
["Broken Oath"] = {
56310,
1272327,
1272338,
1272355,
1272365,
1272382,
1272430,
1272431,
1272434,
1272779,
1272789,
},
["Teach Gadgetzan Wormhole"] = {
56311,
},
["Beam Visual"] = {
56312,
60342,
306326,
306331,
306332,
306333,
310554,
356005,
},
["Summon Ethereal Worg"] = {
56313,
},
["Kindred Spirits"] = {
56315,
88680,
312946,
326434,
326967,
327097,
},
["Sparksocket AA: Positive Response"] = {
56320,
},
["Summon Infiltrator"] = {
56325,
},
["Say your line! Post Attack"] = {
56329,
},
["Iron's Bane"] = {
56330,
},
["Egg Open Visual"] = {
56335,
},
["Leap to Platform"] = {
56346,
56347,
},
["Handful of Cobalt Bolts"] = {
56349,
},
["Saronite Bomb"] = {
56350,
61766,
},
["Storm Punch"] = {
56352,
},
["Titanium Shield Spike"] = {
56353,
56355,
56357,
},
["Ironwool Coat"] = {
56356,
},
["Splitting Ice"] = {
56377,
},
["Summon Disc"] = {
56378,
},
["Spear Chain Beam"] = {
56379,
},
["Glyph of Crittermorph"] = {
56382,
56986,
},
["Arcane Momentum"] = {
56384,
232062,
232063,
},
["Forgotten Depths Bomb"] = {
56385,
},
["WMO Rebuild Test"] = {
56389,
},
["Increased Spell Penetration 24"] = {
56390,
},
["Increased Spell Penetration 26"] = {
56391,
},
["Increased Spell Penetration 34"] = {
56392,
},
["Feed Stormcrest Eagle"] = {
56393,
},
["Increased Spell Penetration 36"] = {
56394,
},
["Increased Spell Penetration 48"] = {
56395,
},
["Increased Spell Penetration 53"] = {
56396,
},
["Increased Spell Penetration 61"] = {
56398,
},
["Increased Spell Penetration 68"] = {
56399,
},
["Titansteel Shield Wall"] = {
56400,
},
["Prevent Mounting"] = {
56401,
},
["Crashing Slam"] = {
56402,
},
["Runic Mana Injector"] = {
56403,
67490,
},
["Startling Flare"] = {
56404,
},
["Nerubian Web Wall"] = {
56406,
},
["The Earthen Oath"] = {
56409,
},
["Blind Faith"] = {
56410,
307411,
307419,
314416,
314418,
314437,
355893,
355894,
356070,
364828,
},
["Forcecast Summon Scripted Eagle"] = {
56411,
},
["Emerge From Snow"] = {
56418,
},
["Nerubian Submerge"] = {
56422,
},
["Summon Webbed Crusader"] = {
56423,
},
["Summon Arcane Bomb"] = {
56429,
176471,
},
["Arcane Overload"] = {
56432,
56435,
56438,
88183,
88185,
90520,
110004,
138715,
138716,
388284,
388288,
388291,
404634,
404636,
404651,
404667,
404673,
409022,
1220497,
1220511,
1224432,
1238367,
1238369,
1238370,
1238446,
1238449,
1238450,
1238453,
1238454,
1238536,
1238537,
1238540,
1238541,
1238554,
1238555,
1241019,
1241022,
1241024,
1241030,
1241031,
1242237,
1242238,
1242241,
1242242,
},
["City Attacks Defender onSpawn"] = {
56433,
},
["Become Stormwind Harbor Defender"] = {
56434,
},
["Summon Stormwind Harbor Defender"] = {
56437,
},
["Harbor Defender onDismount"] = {
56440,
},
["Request Stormwind Harbor Defender"] = {
56442,
},
["Stormwind Harbor Defender, Shield Bash"] = {
56447,
},
["Storm Hammer"] = {
56448,
60930,
87997,
87998,
89705,
90145,
185574,
185575,
185739,
190218,
224004,
},
["Increased Resilience 100"] = {
56449,
56450,
56509,
},
["Phase Me"] = {
56452,
},
["Frozen Siegebolt"] = {
56454,
57534,
57650,
57666,
57667,
},
["Hammer Pick"] = {
56459,
},
["Cobalt Frag Bomb"] = {
56460,
67769,
67890,
},
["Bladed Pickaxe"] = {
56461,
},
["Gnomish Army Knife"] = {
56462,
},
["Overcharged Capacitor"] = {
56464,
422368,
422380,
},
["Mechanized Snow Goggles"] = {
56465,
61481,
61482,
61483,
},
["Sonic Booster"] = {
56466,
},
["Noise Machine"] = {
56467,
},
["Box of Bombs"] = {
56468,
},
["Froststeel Tube"] = {
56471,
},
["Gnomish X-Ray Specs"] = {
56473,
},
["Healing Injector Kit"] = {
56476,
},
["Mana Injector Kit"] = {
56477,
},
["Armor Plated Combat Shotgun"] = {
56479,
},
["Armored Titanium Goggles"] = {
56480,
},
["Weakness Spectralizers"] = {
56481,
},
["Charged Titanium Specs"] = {
56483,
},
["Visage Liquification Goggles"] = {
56484,
},
["The Storm's Fury"] = {
56485,
},
["Greensight Gogs"] = {
56486,
},
["Electroflux Sight Enhancers"] = {
56487,
},
["Global Thermal Sapper Charge"] = {
56488,
56514,
61765,
},
["Warming Up"] = {
56489,
158849,
173425,
},
["Mount Tamed Jormungar"] = {
56493,
},
["Helm Sparkle"] = {
56494,
},
["Titanium Impact Band"] = {
56496,
},
["Titanium Earthguard Ring"] = {
56497,
},
["Titanium Spellshock Ring"] = {
56498,
},
["Titanium Impact Choker"] = {
56499,
},
["Titanium Earthguard Chain"] = {
56500,
},
["Titanium Spellshock Necklace"] = {
56501,
},
["Surge of Power"] = {
56505,
56548,
57407,
60936,
60939,
71601,
71644,
215414,
382628,
385026,
394875,
400474,
400475,
},
["Helm Sparkle, Large"] = {
56507,
},
["Activate Mobile Databank"] = {
56510,
},
["Towers of Certain Doom: Tower Bunny Smoke Flare Effect"] = {
56511,
},
["Submerged State Aura"] = {
56512,
96725,
},
["Jormungar Strike"] = {
56513,
},
["Summon Freed Crusader"] = {
56515,
56516,
},
["Elixir of Mighty Mageblood"] = {
56519,
},
["Blessing of Might"] = {
56520,
79977,
93744,
133535,
165747,
329096,
},
["Blessing of Wisdom"] = {
56521,
175365,
266502,
},
["Data Scan"] = {
56523,
},
["Blessing of Kings"] = {
56525,
58054,
72043,
79968,
165713,
189928,
211283,
237400,
242740,
332083,
351292,
},
["Phase Shift (Iron Colossus Battle)"] = {
56526,
},
["Major Stats"] = {
56529,
},
["Enchanted Pearl"] = {
56530,
},
["Enchanted Tear"] = {
56531,
},
["Temple of Invention Kill Credit"] = {
56532,
},
["Temple of Winter Kill Credit"] = {
56533,
},
["Temple of Life Kill Credit"] = {
56534,
},
["Temple of Order Kill Credit"] = {
56535,
},
["Force Cast Mount Tamed Jormungar"] = {
56537,
},
["Jokkum Summon"] = {
56541,
},
["Wretched! IsIn Fog Checker"] = {
56543,
},
["Jokkum Kill Credit"] = {
56545,
},
["Ornate Saronite Bracers"] = {
56549,
},
["Ornate Saronite Pauldrons"] = {
56550,
},
["Ornate Saronite Waistguard"] = {
56551,
},
["Ornate Saronite Walkers"] = {
56552,
},
["Ornate Saronite Gauntlets"] = {
56553,
},
["Ornate Saronite Legplates"] = {
56554,
},
["Ornate Saronite Hauberk"] = {
56555,
},
["Ornate Saronite Skullshield"] = {
56556,
},
["Forcecast Phase Shift 2: Foote Steppes"] = {
56557,
},
["Summon Flying Machine"] = {
56558,
196793,
196794,
},
["Beckoning Groan"] = {
56560,
322777,
},
["Carve Bear Flank"] = {
56562,
},
["Depsawn Frostborn Axemaster"] = {
56563,
},
["Forcecast Summon Frostborn Axemaster"] = {
56564,
},
["Bear Flank Master"] = {
56565,
},
["Create Bear Flank"] = {
56566,
},
["Cooling Breath"] = {
56567,
56568,
},
["Bear Flank Fail"] = {
56569,
},
["Rapid-Fire Harpoon"] = {
56570,
56578,
},
["Dark Aura"] = {
56572,
},
["Lure Jorcuttar"] = {
56573,
},
["Truesight Ice Blinders"] = {
56574,
},
["Build Demolisher"] = {
56575,
},
["Wild Clucker Eggs"] = {
56576,
},
["Summon Flank"] = {
56577,
},
["Glutinous Poison"] = {
56580,
59108,
},
["See Brann Bronzebeard"] = {
56582,
},
["Combined Toxins"] = {
56583,
56584,
},
["Energy Reserve"] = {
56585,
},
["Crittermorph"] = {
56599,
},
["Riding Jokkum"] = {
56606,
},
["Flying Machine Dummy"] = {
56607,
},
["Beckoned"] = {
56608,
335477,
},
["Player Cast Jokkum Summon"] = {
56609,
},
["Alliance Controls Factory Phase Shift"] = {
56617,
},
["Horde Controls Factory Phase Shift"] = {
56618,
},
["Seething Flames"] = {
56620,
56647,
56657,
405355,
},
["Thunder Orb"] = {
56621,
56622,
},
["Tangled Webs"] = {
56632,
217952,
217982,
217983,
},
["Steady Shot"] = {
56641,
65867,
77443,
80015,
128957,
131991,
132031,
153677,
177113,
190115,
294572,
295324,
295325,
414634,
},
["Triple Slash"] = {
56643,
56645,
279459,
},
["Potent Fungus"] = {
56648,
},
["Summon Veranus and Thorim"] = {
56649,
},
["Player Cast Veranus Summon"] = {
56650,
},
["Flying Machine Jump Trigger"] = {
56652,
},
["Flying Machine Jump Periodic"] = {
56655,
},
["Build Demolisher (Force)"] = {
56659,
},
["Reveal Krolmir"] = {
56660,
},
["Build Siege Engine"] = {
56661,
61408,
},
["Build Siege Vehicle (Force)"] = {
56662,
61409,
},
["Build Catapult"] = {
56663,
},
["Build Catapult (Force)"] = {
56664,
},
["Build Fighter Jet"] = {
56665,
},
["Build Fighter Jet (Force)"] = {
56666,
},
["Build Bomber"] = {
56667,
},
["Build Bomber (Force)"] = {
56668,
},
["Build Shredder"] = {
56669,
},
["Build Shredder (Force)"] = {
56670,
},
["Spear of Hodir"] = {
56671,
},
["Player Mount Wyrm"] = {
56672,
},
["Fight Wyrm"] = {
56673,
60863,
},
["Summon Brann Bronzebeard"] = {
56675,
94575,
191561,
226782,
},
["Summon Yorg Stormheart"] = {
56676,
},
["Loken's Knockback"] = {
56677,
},
["Command Argent Skytalon"] = {
56678,
},
["Call of the Argent Skytalon"] = {
56679,
56922,
},
["Bronzebeard Reunion 1"] = {
56680,
},
["Argent Champion"] = {
56681,
57819,
},
["Argent Skytalon Flight"] = {
56682,
},
["Grab Captured Crusader"] = {
56683,
},
["Drop Off Captured Crusader"] = {
56684,
},
["CSA Dummy Effect 1"] = {
56685,
},
["Time Snap"] = {
56686,
56691,
56693,
},
["Thorim's Knockback"] = {
56688,
},
["Grip"] = {
56689,
74633,
259038,
357070,
400672,
403009,
},
["Thrust Spear"] = {
56690,
294326,
294327,
},
["Jaws of Death"] = {
56692,
60864,
},
["Thorim's Hammer"] = {
56695,
62911,
62912,
},
["Loken - Defeat Thorim"] = {
56696,
},
["Summon Magni Bronzebeard"] = {
56697,
199587,
},
["Controlling Nergeld"] = {
56699,
},
["Shadow Sickle"] = {
56701,
56702,
59103,
59104,
},
["Wyrm Kill Credit"] = {
56703,
},
["Dodge Claws"] = {
56704,
},
["Pry Jaws Open"] = {
56706,
},
["Aura of Lost Hope"] = {
56709,
56710,
61459,
61460,
},
["Image Channel"] = {
56711,
56713,
},
["Plunder Health"] = {
56715,
59114,
},
["Icy Winds"] = {
56716,
},
["Channel Visual"] = {
56717,
},
["CSA Dummy Effect 2"] = {
56718,
},
["CSA Dummy Effect 3"] = {
56719,
},
["CSA Dummy Effect 4"] = {
56720,
},
["CSA Dummy Effect 5"] = {
56721,
},
["Bronzebeard Reunion 2"] = {
56722,
},
["Bronzebeard Reunion 3"] = {
56723,
},
["Bronzebeard Reunion 4"] = {
56724,
},
["Bronzebeard Reunion 5"] = {
56725,
},
["Nerubian Webs"] = {
56726,
},
["Arngrim's Tooth"] = {
56727,
},
["Eyes in the Dark"] = {
56728,
},
["Frenzied Leap"] = {
56729,
305966,
},
["Dark Counterspell"] = {
56730,
59111,
},
["Disembodied Jormungar Kill Credit"] = {
56731,
},
["Summon Arngrim"] = {
56732,
},
["Forcecast Bronzebeard Reunion"] = {
56734,
},
["Ping Jormungar"] = {
56738,
},
["Power Mushroom Visual"] = {
56740,
},
["Poisonous Mushroom Visual"] = {
56741,
61566,
},
["Bronzebeard Reunion Complete"] = {
56742,
},
["Drink Alcohol"] = {
56745,
58952,
91292,
451982,
1304391,
},
["Roar"] = {
56748,
66736,
140459,
172025,
188832,
226056,
286046,
286056,
286318,
288769,
338366,
374631,
454610,
454611,
454612,
466500,
470778,
1214669,
1231044,
1231939,
1231940,
1231941,
1231942,
1240905,
1242637,
1264632,
1267112,
1311659,
},
["Call of the Scourge"] = {
56749,
},
["Gather Snow"] = {
56750,
},
["Wake Snorri"] = {
56752,
},
["Kill Credit, Seething Revenant"] = {
56754,
},
["KC toTarget Master"] = {
56755,
},
["Fall Asleep Standing"] = {
56756,
},
["Random Knut Sleep Spell"] = {
56757,
},
["Knut Sleep Periodic"] = {
56758,
},
["Bite Knut"] = {
56759,
},
["Trigger Swiftspear Signal"] = {
56760,
},
["Swiftspear Signal"] = {
56761,
},
["Chieftain's Totem State"] = {
56762,
},
["Close Rift"] = {
56763,
333605,
334380,
473028,
},
["Close Rift Periodic"] = {
56764,
},
["Plant Chieftain's Totem"] = {
56765,
},
["Wailing Winds"] = {
56766,
56767,
83066,
83089,
83094,
83566,
329526,
},
["Quest Invis Tier 1"] = {
56768,
56779,
},
["Red Frenzy"] = {
56769,
},
["Wailing Winds Beam"] = {
56770,
},
["See Invis Tier 1"] = {
56771,
56780,
},
["See Invis Tier 2"] = {
56772,
},
["See Invis Tier 3"] = {
56773,
},
["See Invis Tier 4"] = {
56774,
},
["Wretched, Infect."] = {
56781,
},
["Dun Nifflelem Area Aura Master"] = {
56782,
},
["Quest Invis Tier 4"] = {
56783,
},
["Summon Disturbed Ancestor"] = {
56784,
},
["ZP - You're a ...! (NPC) Death Scene, Spawn-in"] = {
56787,
},
["Place Stolen Eggs"] = {
56788,
},
["Summon Harpoon"] = {
56789,
295404,
},
["Create Harpoon"] = {
56790,
389030,
},
["Zak's Flying Machine Validate"] = {
56791,
},
["Zak's Flying Machine"] = {
56792,
},
["Harnessed Icemaw Matriarch"] = {
56795,
},
["Correct Time Period"] = {
56796,
},
["Incorrect Time Period"] = {
56797,
},
["Detection"] = {
56814,
130315,
134637,
150428,
155182,
160080,
168805,
210108,
221846,
256977,
376345,
401077,
1261946,
},
["To Icecrown Airship (A) - Summon Vehicle"] = {
56839,
},
["To Icecrown - Airship (A) - Aura - Approach"] = {
56852,
},
["Summon Rocket Vehicle"] = {
56859,
56899,
},
["Gale"] = {
56861,
56907,
171398,
177460,
183274,
183277,
183290,
183292,
269926,
452221,
},
["Become Stormhoof"] = {
56863,
},
["Emerge State"] = {
56864,
},
["To Icecrown - Airship (A) - Aura - Approach Trigger"] = {
56865,
},
["Pillar of Lightning"] = {
56868,
},
["Drop Horn of Elemental Fury"] = {
56890,
56892,
},
["Horn of Elemental Fury"] = {
56893,
},
["Summon Darkmoon Fortune Teller"] = {
56894,
},
["Rhino Strike"] = {
56896,
},
["Storm Call"] = {
56897,
289593,
289594,
289595,
377167,
377183,
},
["Power of the Lorehammer"] = {
56900,
},
["Wintergrasp Victory"] = {
56902,
},
["To Icecrown - Player (A) - Aura - Dismount"] = {
56904,
},
["To Icecrown - Player - Aura (A) - Dismount Trigger"] = {
56905,
},
["Scion of Storm Beam"] = {
56906,
},
["CSA Dummy Effect Self"] = {
56913,
},
["Pyrobuffet"] = {
56916,
57557,
58903,
58907,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown - Aura - Approach Response"] = {
56918,
},
["To Icecrown - Aura - Dismount Response"] = {
56921,
},
["Cancel Command Argent Skytalon"] = {
56923,
},
["Tendrils of Frost"] = {
56925,
},
["Thorim Story Kill Credit"] = {
56940,
},
["Witness the Reckoning"] = {
56941,
},
["Glyph of the Orca"] = {
56948,
},
["Glyph of Stars"] = {
56965,
114301,
},
["Glyph of the Luminous Charger"] = {
57032,
89401,
126666,
},
["Despawn Signal to Hemet"] = {
57042,
},
["Hyldsmeet Force Reaction"] = {
57048,
},
["Forcecast Summon Battle Eagle"] = {
57049,
},
["Mini"] = {
57055,
},
["Torvald's Deterrence"] = {
57057,
},
["Arcane Attraction"] = {
57063,
},
["Landmine Knockback Achievement"] = {
57064,
},
["Cosmetic - Fire Beam Mammoth"] = {
57068,
},
["Cosmetic - Fire Beam Snake"] = {
57071,
},
["Cosmetic - Fire Beam Elemental"] = {
57072,
},
["Venom Bolt Volley"] = {
57088,
136587,
147713,
},
["Wicked Web"] = {
57089,
},
["Revivify"] = {
57090,
228171,
},
["Landmine Knockback Achievement Aura"] = {
57099,
},
["Flame Shield"] = {
57108,
75563,
75926,
99687,
99691,
100060,
131666,
397387,
470643,
},
["Wicked Coil"] = {
57118,
},
["Life Burst"] = {
57143,
},
["Glyph of the Geist"] = {
57209,
58640,
},
["Glyph of Foul Menagerie"] = {
57224,
58642,
},
["Remove Mushroom Power"] = {
57283,
},
["Shattered Eyes"] = {
57290,
},
["Point"] = {
57305,
66735,
187469,
},
["Lords Deck"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Trigger Test"] = {
57323,
209108,
},
["Horn of Winter"] = {
57330,
79891,
165762,
224678,
362079,
1229709,
1230243,
},
["Darkmoon Card: Greatness"] = {
57345,
},
["Retrieving"] = {
57347,
57380,
134070,
160349,
250958,
265502,
272614,
272686,
284151,
305151,
329453,
346221,
352820,
362453,
362456,
365598,
365599,
390752,
420034,
441032,
441033,
471432,
471433,
471438,
1228148,
1261420,
1287241,
1287700,
},
["Carrying an RP-GG"] = {
57348,
296054,
},
["Drop RP-GG"] = {
57349,
},
["Illusionary Barrier"] = {
57350,
},
["Berserker!"] = {
57351,
60196,
},
["Darkmoon Card: Death"] = {
57352,
60203,
},
["Heirloom Experience Bonus +10%"] = {
57353,
},
["Land Mines"] = {
57375,
},
["Condemnation"] = {
57377,
},
["Carrying ILMs"] = {
57378,
},
["Drop ILMs"] = {
57379,
},
["Unyielding Pain"] = {
57381,
},
["Argent Cannon"] = {
57382,
57385,
},
["Argent Cannon Assault"] = {
57383,
57387,
57542,
},
["55 Yard Bubble"] = {
57384,
},
["Critter Bite"] = {
57388,
},
["Desperate Blow"] = {
57395,
},
["Fish Feast"] = {
57397,
57423,
57426,
},
["Transparent"] = {
57400,
},
["Njorndar Proto-Drake"] = {
57401,
},
["Jotunheim Proto-Drake"] = {
57402,
},
["Out of Jotunheim!"] = {
57404,
57611,
},
["Flush"] = {
57405,
},
["Storm Cloud"] = {
57408,
57411,
62797,
65123,
65133,
83003,
83004,
92310,
135234,
135235,
136419,
136420,
136421,
136425,
137657,
137669,
213239,
213240,
414538,
414541,
414542,
414548,
1241131,
1241132,
1241133,
1241134,
1296168,
1296169,
},
["Last Line Fail"] = {
57409,
},
["Last Line Success"] = {
57410,
},
["Reckoning Bomb"] = {
57412,
57414,
},
["Fitful Dream"] = {
57413,
},
["The Reckoning"] = {
57415,
},
["Immune to Daze"] = {
57416,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["To Icecrown Airship (H) - Summon Vehicle"] = {
57418,
},
["To Icecrown - Player (H) - Aura - Dismount"] = {
57419,
},
["Icecrown - Player - Aura (H) - Dismount Trigger"] = {
57420,
},
["Northern Stew"] = {
57421,
57582,
},
["To Icecrown - Airship (H) - Aura - Approach Trigger"] = {
57422,
},
["To Icecrown - Airship (H) - Aura - Approach"] = {
57424,
},
["Transmute: Skyflare Diamond"] = {
57425,
},
["Transmute: Earthsiege Diamond"] = {
57427,
},
["Summon Static Field"] = {
57431,
},
["Arcane Pulse"] = {
57432,
260364,
260369,
277500,
423607,
1241462,
1243460,
1295977,
},
["Spicy Fried Herring"] = {
57433,
},
["Rhinolicious Wormsteak"] = {
57434,
},
["Critter Bites"] = {
57435,
},
["Hearty Rhino"] = {
57436,
},
["Snapper Extreme"] = {
57437,
},
["Blackened Worg Steak"] = {
57438,
},
["Cuttlesteak"] = {
57439,
},
["Spiced Mammoth Treats"] = {
57440,
},
["Blackened Dragonfin"] = {
57441,
},
["Dragonfin Filet"] = {
57442,
},
["Tracker Snacks"] = {
57443,
},
["Summon Main Mammoth Meat"] = {
57444,
},
["Cosmetic - Spike State"] = {
57446,
},
["Frostbite"] = {
57455,
57456,
61572,
68246,
72004,
72120,
136922,
136937,
136990,
137575,
198120,
198121,
201957,
220107,
227592,
378756,
378760,
395797,
470208,
1248825,
1263716,
1265400,
1265402,
},
["Arcane Storm"] = {
57459,
57473,
61693,
61694,
77896,
77908,
89160,
89161,
139594,
139596,
139607,
139609,
139620,
139624,
139625,
157857,
387111,
387112,
397653,
397654,
397655,
397656,
397657,
397658,
412814,
412815,
412816,
1227785,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran"] = {
57460,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Sapper Charge Periodic"] = {
57462,
},
["Romp"] = {
57468,
},
["Vile Like Fire!: Spread the Fire"] = {
57469,
},
["Sapper Charge Trigger"] = {
57471,
},
["To Icecrown - Frost Wyrm - Attack"] = {
57474,
},
["To Icecrown - Frost Wyrm - Summon"] = {
57476,
},
["To Icecrown - Frost Wyrm - Attack Aura"] = {
57478,
},
["To Icecrown - Frost Wyrm - Attack Aura Trigger"] = {
57479,
},
["Kinetic Beam"] = {
57480,
},
["Squall"] = {
57481,
57486,
57487,
57488,
181689,
182552,
182560,
382171,
383944,
383951,
},
["The Naked Bomb"] = {
57489,
},
["Librarian's Shush"] = {
57490,
},
["Flame Tsunami"] = {
57491,
60241,
76430,
},
["Flame Tsunami Damage Aura"] = {
57492,
76431,
},
["Flame Tsunami Visual"] = {
57494,
},
["Insanity"] = {
57496,
57508,
57509,
57510,
57511,
57512,
82812,
95809,
139381,
139382,
188541,
190669,
194251,
312678,
397527,
466821,
472320,
472440,
472443,
472507,
472518,
472713,
472766,
},
["To Icecrown Airship - Frost Wyrm - Waiting to Summon - Aura"] = {
57498,
},
["Summon Twisted Visage (Phase 1)"] = {
57500,
},
["Summon Twisted Visage (Phase 2)"] = {
57501,
},
["Summon Twisted Visage (Phase 3)"] = {
57502,
},
["Summon Twisted Visage (Phase 4)"] = {
57503,
},
["Summon Twisted Visage (Phase 5)"] = {
57504,
},
["Summon Twisted Visage Spawn"] = {
57506,
59982,
},
["Summon Twisted Visage Spawn Effect"] = {
57507,
},
["Waking from a Fitful Dream"] = {
57515,
57517,
},
["Wretched Zombie Healer"] = {
57523,
},
["Metanoia"] = {
57524,
},
["To Icecrown - Frost Wyrm - Retreat Aura"] = {
57525,
},
["Lurch! Immunity Effect"] = {
57526,
},
["To Icecrown - Frost Wyrm - Retreat Aura Trigger"] = {
57527,
},
["Nightmare Figment Mirror Image"] = {
57528,
},
["Nightmare Figment Mirror Image Forcecast"] = {
57530,
},
["Eye of Acherus"] = {
57532,
},
["Siege Bolt"] = {
57533,
383745,
383956,
},
["Portal: Moonglade"] = {
57535,
},
["Forcecast Portal: Moonglade"] = {
57536,
},
["Severed Essence"] = {
57537,
71906,
},
["Insanity Switch"] = {
57538,
},
["Portal: Return from Moonglade Effect"] = {
57539,
},
["Portal: Return from Moonglade"] = {
57541,
},
["Cosmetic - SpecialUnarmed"] = {
57543,
370716,
},
["Greater Turn Evil"] = {
57546,
},
["Touch of the Val'kyr"] = {
57547,
57548,
67892,
288998,
289051,
},
["Tirion Aggro"] = {
57549,
57550,
},
["Twisted Visage Visual Passive"] = {
57551,
},
["Cosmetic - Channel Omni (Cast)"] = {
57552,
},
["Escape Voltarus"] = {
57553,
},
["To Icecrown Airship - Teleport to Airship (A) Force Player to Cast"] = {
57554,
},
["Twisted Visage Death Visual"] = {
57555,
},
["To Icecrown Airship - Teleport to Airship (H) Force Player to Cast"] = {
57556,
},
["Clear All Insanity"] = {
57558,
},
["Cyclone Aura"] = {
57560,
},
["Insanity Channel Visual"] = {
57561,
},
["Argent Vanguard Chapter II"] = {
57569,
},
["Shadow Breath"] = {
57570,
59126,
80213,
92173,
95536,
109667,
109669,
109673,
122752,
183710,
305515,
403836,
1231277,
1231287,
1307494,
1307501,
1307518,
1308214,
1308238,
},
["Lava Strike"] = {
57571,
57572,
57578,
57591,
57697,
74852,
74906,
76134,
76135,
76156,
76385,
80601,
81884,
82536,
98276,
98489,
98491,
126934,
},
["Argent Cannon Gunner"] = {
57573,
},
["Tower Destroyed"] = {
57575,
59136,
},
["Lightning Infusion"] = {
57580,
381935,
},
["Icecrown Airship - H - Attack - 03 Cannon Fire"] = {
57583,
},
["Repair Building"] = {
57586,
57592,
},
["Steal Ranged"] = {
57587,
57590,
},
["Ruby Flower Aura"] = {
57588,
},
["Copy Ranged Weapon"] = {
57593,
57594,
},
["Mangle!"] = {
57596,
322775,
357860,
},
["Summon Dahlia's Tears"] = {
57597,
},
["Cyclone Aura 2"] = {
57598,
58964,
},
["Powering Up The Core"] = {
57608,
},
["Icecrown Airship - N - Attack - Target Smoking Aura"] = {
57613,
},
["Possessing a Water Terror"] = {
57615,
},
["Icetip Poison"] = {
57617,
},
["Twilight Shift"] = {
57620,
57874,
61187,
61190,
75328,
85556,
86202,
86293,
86360,
88436,
89684,
92850,
93051,
93053,
93064,
106368,
106369,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire"] = {
57625,
},
["Portal Visual"] = {
57630,
57872,
79754,
82847,
161007,
189614,
189637,
189668,
190813,
202178,
232277,
232744,
233165,
235390,
235448,
246447,
446146,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Evens"] = {
57632,
},
["Magma"] = {
57634,
81114,
81118,
97151,
98472,
99907,
101619,
101819,
108773,
152343,
1239177,
1241095,
1241096,
1241098,
1241099,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Odds"] = {
57637,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - All"] = {
57638,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Random"] = {
57639,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57642,
},
["Create Crisp Dalaran Apple"] = {
57651,
},
["Dalaran Apple Bowl"] = {
57653,
},
["Portal: Moonglade Effect"] = {
57654,
},
["Totem of Wrath"] = {
57658,
63283,
204330,
208963,
208964,
460697,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single Start A"] = {
57659,
},
["The Art of Being a Water Terror: Mod Health Regen %"] = {
57664,
},
["Replenishment"] = {
57669,
178654,
},
["Forcecast Portal: Return from Moonglade"] = {
57670,
},
["The Art of Being a Water Terror: Quest Complete Script Effect"] = {
57671,
},
["Fate Rune of Baneful Intent"] = {
57672,
},
["Argent Vanguard Chapter I"] = {
57673,
},
["Argent Vanguard Chapter III"] = {
57674,
},
["Argent Vanguard Chapter IV"] = {
57675,
},
["Emerald Acorn Effect"] = {
57678,
},
["Breath of Alexstrasza Effect"] = {
57679,
},
["Forcecast Breath of Alexstrasza"] = {
57680,
},
["Breath of Alexstrasza Flowers"] = {
57681,
},
["Chapter III Periodic Trigger"] = {
57682,
},
["Infused Mushroom Meatloaf"] = {
57686,
},
["Teleportation Portal Visual"] = {
57687,
201859,
},
["Focused Anger"] = {
57688,
57689,
104543,
},
["Hunter's Ink"] = {
57703,
},
["Lion's Ink"] = {
57704,
},
["Dawnstar Ink"] = {
57706,
},
["Jadefire Ink"] = {
57707,
},
["Royal Ink"] = {
57708,
},
["Celestial Ink"] = {
57709,
},
["Fiery Ink"] = {
57710,
},
["Shimmering Ink"] = {
57711,
},
["Ink of the Sky"] = {
57712,
},
["Ethereal Ink"] = {
57713,
},
["Darkflame Ink"] = {
57714,
},
["Ink of the Sea"] = {
57715,
},
["Snowfall Ink"] = {
57716,
},
["Harpoon Loot Sparkles"] = {
57718,
},
["Sated"] = {
57724,
109891,
192423,
299863,
336650,
375330,
463981,
},
["Icecrown Airship - A - Attack - Alert Aura"] = {
57726,
},
["Fate Rune of Fleet Feet"] = {
57727,
},
["Wine and Cheese Platter"] = {
57729,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire"] = {
57730,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - All"] = {
57732,
},
["Draconic Rage"] = {
57733,
58942,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Random"] = {
57734,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Odds"] = {
57735,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Evens"] = {
57736,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57737,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single Start A"] = {
57738,
},
["Icecrown Airship - H - Attack - Alert Aura"] = {
57739,
},
["Avenging Fury"] = {
57742,
},
["Summon A'dal"] = {
57746,
},
["Summon Spirit of Bridenbrad"] = {
57747,
},
["Flame Orb Periodic"] = {
57750,
58937,
},
["Flame Orb Summon"] = {
57752,
},
["Conjure Flame Orb"] = {
57753,
},
["Heroic Throw"] = {
57755,
134967,
174529,
187895,
191523,
267801,
311696,
457977,
},
["Hammer Drop"] = {
57759,
232207,
},
["Mustard Dog Basket"] = {
57760,
},
["Hover (Anim Override)"] = {
57764,
},
["Vegetable Stew"] = {
57768,
},
["Beam of Light"] = {
57772,
114382,
286147,
334360,
},
["Summon Light Bunny"] = {
57773,
},
["Summon M'ori"] = {
57782,
},
["Summon K'uri"] = {
57786,
},
["Forcecast Bridenbrad Ascension"] = {
57787,
},
["Twilight Channel"] = {
57797,
},
["Icecrown Airship - N - Attack - Target Knockback Pulse"] = {
57800,
},
["Control Crystal Activation"] = {
57804,
},
["Sprinkle Holy Water"] = {
57806,
},
["Freed Crusader Soul"] = {
57808,
},
["Vrykul Drakerider Death"] = {
57809,
},
["Icecrown Airship - N - Attack - Target Fire Aura"] = {
57816,
},
["Has Tabard"] = {
57818,
},
["Ebon Champion"] = {
57820,
},
["Champion of the Kirin Tor"] = {
57821,
},
["Wyrmrest Champion"] = {
57822,
},
["Icecrown Airship - N - Attack - Cannoneer - Work on Cannon"] = {
57824,
},
["Icecrown Airship - H - Attack - Forward Cannon Fire"] = {
57828,
},
["Gift of Twilight"] = {
57835,
58766,
},
["Summoning Channel"] = {
57836,
},
["Succubus Transform"] = {
57837,
},
["Force Cast Summon Skeletal Constructor"] = {
57838,
},
["Summon Skeletal Constructor"] = {
57839,
},
["Mojo Empowered Fire Ward"] = {
57843,
},
["Darkwater Clam"] = {
57844,
},
["Icecrown Airship - A - Attack - Cannon Ball Drop"] = {
57848,
},
["Destroy Altar"] = {
57852,
},
["Master Summoner's Staff"] = {
57853,
},
["Teleport to the Halls of Lightning"] = {
57859,
57860,
},
["Roar of Rhunok"] = {
57861,
},
["Glyph of Lesser Proportion"] = {
57870,
58301,
},
["Icecrown Airship - H - Attack - 02 Cannon Fire at Shield"] = {
57871,
},
["Leap Effect"] = {
57883,
},
["Through the Eye: Kill Credit to Master"] = {
57884,
},
["Through the Eye: Summon Image of a Shadow Cultist"] = {
57885,
},
["Defense System Spawn Effect"] = {
57886,
},
["Defense System Visual"] = {
57887,
},
["Through the Eye: Eye of the Lich King Gossip Force Cast"] = {
57888,
},
["Using the Eye of the Lich King"] = {
57889,
},
["Through the Eye: Summon Image of Vardmadra"] = {
57891,
},
["Lesser Proportion"] = {
57894,
58188,
},
["Dummy Gate"] = {
57895,
},
["Portal: Valley of Echoes"] = {
57896,
57897,
},
["Portal to the Valley of Echoes"] = {
57899,
},
["Gift of the Naaru Visual"] = {
57901,
163439,
},
["War Horn of Acherus"] = {
57906,
},
["Stain Cloth"] = {
57908,
},
["Summon Ghoul"] = {
57913,
70617,
101198,
101200,
150736,
150739,
150740,
245067,
245168,
},
["Create Cloth AICast"] = {
57914,
},
["Create Cloth"] = {
57915,
257992,
},
["Homing Rocket"] = {
57922,
93480,
93482,
},
["Attune Lorehammer"] = {
57923,
57939,
},
["Tricks of the Trade"] = {
57934,
59628,
70804,
212059,
212155,
221630,
1224098,
},
["Twilight Torment"] = {
57935,
57938,
57948,
57988,
58835,
58853,
},
["Essence of Wintergrasp"] = {
57940,
58045,
},
["Increased Damage 1"] = {
57943,
},
["Increased Damage 3"] = {
57944,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Shiver"] = {
57949,
57951,
57952,
59978,
59979,
},
["Icecrown Airship - N - Attack - 03b Cannon Explosion"] = {
57953,
},
["Glyph of Fire From the Heavens"] = {
57954,
58316,
},
["Place Death's Gaze Orb"] = {
57957,
},
["Planar Anomalies"] = {
57959,
57963,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Planar Anomaly Aggro"] = {
57971,
},
["Planar Blast"] = {
57976,
},
["Glyph of Winged Vengeance"] = {
57979,
58312,
},
["Left Hand Chains"] = {
57980,
329760,
},
["Right Hand Chains"] = {
57983,
329761,
},
["Glyph of Shackle Undead"] = {
57986,
58320,
},
["Shadowfiend Death"] = {
57989,
},
["Wind Shear"] = {
57994,
77334,
83005,
95038,
128136,
173090,
254410,
262074,
290439,
420320,
},
["Portal Periodic"] = {
58008,
201901,
},
["Portal Channel"] = {
58012,
168650,
187028,
187029,
202268,
299303,
},
["Plant Blessed Banner"] = {
58013,
},
["Scourge Package Visual"] = {
58016,
58020,
58022,
58023,
69703,
443887,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - A - Attack - 02b Cannon Explosion, Shield"] = {
58024,
},
["Blessing of the Crusade"] = {
58026,
60597,
},
["Summon Twilight Whelp"] = {
58035,
},
["Vile Geist Rope"] = {
58036,
},
["Control Lithe Stalker"] = {
58037,
},
["Destroy Door Seal"] = {
58040,
202708,
},
["Treasure Sparkle"] = {
58042,
},
["Summon Crew"] = {
58046,
},
["Summon Mason"] = {
58047,
58048,
58049,
58050,
},
["Summon Scourge Package"] = {
58051,
69690,
443886,
},
["Summon Squire"] = {
58052,
},
["Forcecast Summon Rocket (Alliance)"] = {
58061,
},
["Forcecast Summon Rocket (Horde)"] = {
58062,
},
["Despawn Crew"] = {
58064,
},
["Dalaran Clam Chowder"] = {
58065,
},
["Blood Jade Amulet"] = {
58069,
},
["Summoning Circle"] = {
58071,
58072,
215388,
},
["Glowing Ivory Figurine"] = {
58073,
},
["Wicked Sun Brooch"] = {
58074,
},
["Intricate Bone Figurine"] = {
58075,
},
["Bright Armor Relic"] = {
58076,
},
["Shifting Sun Curio"] = {
58077,
},
["Kilrogg's Cunning"] = {
58081,
},
["Eye of Kilrogg (DND)"] = {
58083,
},
["Crusader's Spire Victory"] = {
58084,
},
["Smelt Jagged Shards"] = {
58085,
},
["Glyph of Soulwell"] = {
58094,
58341,
},
["Glyph of Gushing Wound"] = {
58099,
58345,
},
["Geist Chain"] = {
58103,
},
["Glyph of Mighty Victory"] = {
58104,
58347,
},
["Power of Shadron"] = {
58105,
},
["Forcecast: Control Lithe Stalker"] = {
58106,
},
["Patches Chain"] = {
58108,
},
["Crates Kill Credit"] = {
58109,
},
["Threat Pulse"] = {
58110,
58111,
58113,
58114,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Beautiful Chalcedony Necklace"] = {
58115,
},
["Force Reaction: Scourge"] = {
58117,
},
["Patches' Revenge"] = {
58118,
},
["Geist Control End"] = {
58119,
},
["Geist Control Start"] = {
58120,
},
["Summon Player Mirror"] = {
58122,
},
["Despawn Player Mirror"] = {
58123,
},
["Mal'Ganis Kill Credit"] = {
58124,
},
["Inscription of High Discipline"] = {
58126,
},
["Inscription of the Frostblade"] = {
58128,
},
["Inscription of Kings"] = {
58129,
},
["Glyph of the Spectral Wolf"] = {
58135,
58332,
},
["Fleshwerks Phase"] = {
58139,
},
["Crystal Citrine Necklace"] = {
58141,
},
["Crystal Chalcedony Amulet"] = {
58142,
},
["Earthshadow Ring"] = {
58143,
},
["Jade Ring of Slaying"] = {
58144,
},
["Stoneguard Band"] = {
58145,
},
["Shadowmight Ring"] = {
58146,
},
["Ring of Earthen Might"] = {
58147,
},
["Ring of Scarlet Shadows"] = {
58148,
},
["Windfire Band"] = {
58149,
},
["Ring of Northern Tears"] = {
58150,
},
["Subdued Lithe Stalker"] = {
58151,
},
["Unholy Light"] = {
58153,
},
["Hammer of Injustice"] = {
58154,
},
["Solarian's Grace"] = {
58157,
},
["The Ursol Chameleon"] = {
58158,
},
["Jaggal Clam"] = {
58160,
},
["Big-Mouth Clam"] = {
58165,
},
["Wintergrasp PvP Drop - 5 Stack"] = {
58167,
},
["Thick Shell Clam"] = {
58168,
},
["Wintergrasp PvP Drop - 6 Stack"] = {
58169,
},
["Small Barnacled Clam"] = {
58172,
},
["Wintergrasp PvP Drop - 7 Stack"] = {
58174,
},
["Wintergrasp PvP Drop - 8 Stack"] = {
58175,
},
["Wintergrasp PvP Drop - 9 Stack"] = {
58176,
},
["Wintergrasp PvP Drop - 10 Stack"] = {
58177,
},
["CSA Dummy Effect (25 yards)"] = {
58178,
},
["Frostworg Kill Credit 02"] = {
58183,
},
["Frost Giant Kill Credit 02"] = {
58184,
},
["Transferred Power"] = {
58187,
58270,
},
["Geist Return Kill Credit"] = {
58190,
},
["Create Loremaster's Colors"] = {
58194,
},
["Malykriss Icy Lookout Pulse"] = {
58195,
},
["Malykriss Altar of Sacrifice Pulse"] = {
58196,
},
["Malykriss Runeworks Pulse"] = {
58197,
},
["Malykriss Blood Forge Pulse"] = {
58198,
},
["Iron Chain"] = {
58203,
},
["LK Intro VO"] = {
58204,
58205,
},
["Scourge Bomb Dragging Aura"] = {
58206,
},
["Lich King VO Blocker"] = {
58207,
},
["LichKingDK001"] = {
58208,
},
["LichKingDK002"] = {
58209,
},
["LichKingDK003"] = {
58210,
},
["LichKingDK004"] = {
58211,
},
["LichKingDK005"] = {
58212,
},
["LichKingDK006"] = {
58213,
},
["LichKingDK007"] = {
58214,
},
["LichKingDK008"] = {
58215,
},
["LichKingDK009"] = {
58216,
},
["LichKingDK010"] = {
58217,
},
["LichKingDK011"] = {
58218,
},
["LichKingDK012"] = {
58219,
},
["LichKingDK013"] = {
58220,
},
["LichKingDK014"] = {
58221,
},
["LichKingDK015"] = {
58222,
},
["LichKingDK016"] = {
58223,
},
["Create Tabard of the Explorer"] = {
58224,
},
["Scourge Bomb Trigger"] = {
58225,
},
["Scourge Bomb Aura"] = {
58226,
},
["Create Tabard of Brute Force"] = {
58230,
},
["Exploding Abomination"] = {
58231,
},
["Winged Vengeance"] = {
58244,
},
["Fire From the Heavens"] = {
58247,
115995,
},
["Spectral Wolf"] = {
58261,
92232,
160942,
173883,
173891,
174572,
},
["Siphoned Magic"] = {
58268,
},
["Iceskin Stoneform"] = {
58269,
},
["Soulwell"] = {
58275,
},
["Mighty Victory"] = {
58281,
},
["Heave"] = {
58282,
81020,
82617,
83368,
83386,
85257,
91314,
162083,
222012,
},
["Gargoyle Explosion"] = {
58285,
186068,
},
["Glyph of the Ursol Chameleon"] = {
58287,
107059,
},
["Shield Disruption"] = {
58291,
},
["Icecrown Airship - H - Shield Caster Aura"] = {
58292,
},
["Flight - To Icecrown Airship (A) - Force Cast - Summon Vehicle"] = {
58349,
},
["To Icecrown Airship (N) - Force Response - Salute (1. Target)"] = {
58350,
},
["Flight - To Icecrown Airship (H) - Force Cast - Summon Vehicle"] = {
58352,
},
["Chapter V"] = {
58354,
},
["Banshee's Revenge: Summon Lady Nightswood"] = {
58359,
},
["Recently Slain"] = {
58371,
},
["Pat's Glyph Eraser"] = {
58401,
},
["Patchwerk Credit"] = {
58416,
},
["Portal to Orgrimmar"] = {
58418,
58419,
59064,
60900,
60901,
60904,
332477,
349553,
370494,
393379,
1279697,
1282338,
},
["Portal to Stormwind"] = {
58420,
58421,
59065,
60898,
332489,
370479,
393380,
412891,
433013,
467278,
467279,
},
["Relentless Strikes"] = {
58423,
98440,
},
["Overkill"] = {
58426,
58427,
},
["Shandaral Visual State"] = {
58429,
},
["Snowfall Lager"] = {
58441,
},
["Airy Pale Ale"] = {
58442,
58443,
},
["Worg Tooth Oatmeal Stout"] = {
58444,
58445,
},
["Drakefire Chile Ale"] = {
58446,
58447,
58454,
},
["Gigantic Feast"] = {
58465,
58466,
58527,
},
["Hugely Well Fed"] = {
58468,
},
["Arcane Empowerment"] = {
58469,
220094,
263941,
276741,
290532,
290579,
298375,
382554,
382558,
382591,
474407,
1254550,
},
["Tactical Blink"] = {
58470,
69584,
},
["Scroll of Agility"] = {
58472,
},
["Scroll of Agility II"] = {
58473,
},
["Small Feast"] = {
58474,
58475,
58528,
},
["Scroll of Agility III"] = {
58476,
},
["Scroll of Agility IV"] = {
58478,
},
["Nearly Well Fed"] = {
58479,
},
["Scroll of Agility V"] = {
58480,
},
["Scroll of Agility VI"] = {
58481,
},
["Scroll of Agility VII"] = {
58482,
},
["Scroll of Agility VIII"] = {
58483,
},
["Scroll of Strength"] = {
58484,
},
["Scroll of Strength II"] = {
58485,
},
["Scroll of Strength III"] = {
58486,
},
["Scroll of Strength IV"] = {
58487,
},
["Scroll of Strength V"] = {
58488,
},
["Scroll of Strength VI"] = {
58489,
},
["Scroll of Strength VII"] = {
58490,
},
["Scroll of Strength VIII"] = {
58491,
},
["Savage Titanium Ring"] = {
58492,
},
["Mohawked!"] = {
58493,
69285,
},
["Wintergrasp Defeat"] = {
58494,
},
["Sad"] = {
58496,
125036,
125258,
226032,
},
["Beating on Heb'Jin's Drum"] = {
58498,
},
["Happy"] = {
58499,
438543,
439953,
},
["Angry"] = {
58500,
118429,
118433,
123936,
131910,
156720,
160248,
241708,
1217803,
},
["Iron Boot Flask"] = {
58501,
},
["Scared"] = {
58502,
120065,
218958,
294931,
294933,
1271282,
1271286,
},
["Agonizing Strike"] = {
58504,
},
["Savage Titanium Band"] = {
58507,
},
["Side Swipe"] = {
58508,
},
["Rotten Apple Toss"] = {
58509,
},
["Magic Impedence"] = {
58510,
},
["Rotten Apple Aroma"] = {
58511,
},
["Tasty Cupcake"] = {
58512,
},
["Rotten Banana Toss"] = {
58513,
},
["Rotten Banana Aroma"] = {
58514,
},
["Ahn'kahet Brazier Kill Credit"] = {
58518,
},
["Last Week's Mammoth"] = {
58521,
},
["Ahn'kahet Brazier Effect"] = {
58522,
},
["Bad Clams"] = {
58523,
194983,
195040,
},
["Control Eidolon Watcher"] = {
58524,
},
["Haunted Herring"] = {
58525,
},
["Azure Bindings"] = {
58526,
},
["Return to Stormwind"] = {
58530,
58533,
},
["Deep Freeze"] = {
58534,
60511,
61224,
70380,
70381,
73986,
79130,
79465,
81429,
82107,
82140,
88000,
162614,
176278,
247680,
247683,
247684,
247685,
336977,
341936,
341937,
354629,
354631,
354635,
354638,
354639,
361158,
389492,
389587,
389762,
390258,
390322,
391026,
391035,
391068,
},
["Watcher's Corpse"] = {
58539,
},
["Eidolon Prison"] = {
58540,
},
["Phase Jump"] = {
58541,
},
["Dephase"] = {
58543,
},
["Egg Marker"] = {
58547,
},
["Ethereal"] = {
58548,
163671,
265591,
284311,
384443,
},
["Return to Orgrimmar"] = {
58551,
58552,
60699,
},
["Honorable"] = {
58553,
},
["Lok-Regar"] = {
58554,
},
["Great Honor"] = {
58555,
},
["Greater Honor"] = {
58556,
},
["Greatest Honor"] = {
58557,
},
["Lok-Narash!"] = {
58558,
460558,
},
["Lok'tar"] = {
58559,
},
["Lok'tar ogar!"] = {
58560,
},
["Pride Breaker"] = {
58561,
},
["Feed Hungering Plaguehound"] = {
58562,
},
["Assassinate Restless Lookout"] = {
58563,
},
["Feed Hungering Plaguehound Credit"] = {
58564,
},
["Mystic Tome"] = {
58565,
},
["Force Cast Summon Burning Skeleton"] = {
58566,
},
["Burning Skeleton"] = {
58569,
},
["Drawn Magic"] = {
58592,
},
["Skeleton Check"] = {
58593,
},
["Skeleton Check Master"] = {
58594,
},
["Abomination Explosion"] = {
58596,
},
["Abom Credit"] = {
58599,
},
["Restricted Flight Area"] = {
58600,
83100,
91604,
},
["Remove Flight Auras"] = {
58601,
},
["Trigger Abom Credit to Master"] = {
58602,
},
["Self Snare"] = {
58606,
},
["Brutal Nether Drake"] = {
58615,
},
["Glyph of Chains of Ice"] = {
58621,
},
["Teleport to Lake Wintergrasp"] = {
58622,
58632,
58633,
58681,
59096,
},
["Corrupted Rejuvenation"] = {
58624,
},
["Olakin's Torch"] = {
58641,
444035,
444036,
},
["Summon Void Sentry Ball"] = {
58650,
},
["Banish Scourge Crystal"] = {
58658,
},
["Banish Scourge Crystal Trigger"] = {
58662,
},
["Shade Control End"] = {
58664,
},
["Forcecast: Control Eidolon Watcher"] = {
58665,
},
["Ley Curse"] = {
58667,
},
["Cyanigosa Transform"] = {
58668,
},
["Feed Hungering Plaguehound Credit Trigger"] = {
58674,
},
["Rock Shards"] = {
58678,
58689,
58692,
58695,
58696,
58941,
60883,
60884,
86771,
393306,
458672,
458673,
},
["Hatch Eggs Effect"] = {
58685,
59190,
},
["Uncontrollable Energy"] = {
58688,
59281,
229571,
232687,
382630,
383685,
383687,
},
["Possessed Skeletal Assault Gryphon"] = {
58698,
},
["Geist"] = {
58707,
219157,
219158,
219160,
},
["Shield Visual"] = {
58712,
94588,
198138,
},
["Foul Menagerie"] = {
58723,
},
["Spiritual Immunity"] = {
58729,
95332,
},
["Permanent Feign Death (Freeze Jumpend)"] = {
58768,
},
["Pure Awesome"] = {
58783,
},
["Permanent Feign Death (Drowned Anim)"] = {
58806,
},
["Ghoul Aura"] = {
58812,
},
["Orphan Out"] = {
58818,
},
["Summon Sartharion Twilight Whelp"] = {
58826,
},
["Inherit Master's Threat List"] = {
58838,
},
["Destroy Platform Channel"] = {
58842,
},
["Curse of Twisted Flesh"] = {
58845,
},
["Green Cultist Beam"] = {
58847,
327279,
},
["Reanimate Crusader Olakin"] = {
58856,
},
["Icecrown Airship - A - Shield Caster Aura"] = {
58860,
},
["Phase Shift 2: Malykriss"] = {
58863,
},
["Phase Shift 1: Malykriss"] = {
58865,
},
["Phase Shift 2: Icecrown Citadel"] = {
58866,
},
["Spirit Leap"] = {
58867,
385412,
385434,
385825,
},
["Endless Mana Potion"] = {
58868,
},
["Phase Shift 1: Weeping Quarry"] = {
58869,
},
["Endless Healing Potion"] = {
58871,
},
["Spirit Walk"] = {
58875,
58876,
90328,
273062,
273719,
296637,
441574,
441576,
441577,
441578,
1288761,
1288764,
1292540,
1310216,
1316746,
},
["Spirit Hunt"] = {
58877,
58879,
},
["Piss off Enemy, Far"] = {
58895,
},
["Piss off Enemy Timer, Far"] = {
58897,
},
["Tears of Anguish"] = {
58901,
58904,
},
["Echoes from the Past"] = {
58902,
61623,
61624,
},
["Assaulter Slam"] = {
58905,
},
["Creature - Yogg-Saron Whisper"] = {
58906,
58908,
58909,
58910,
},
["The Prodigal Leader"] = {
58911,
},
["Deathstorm"] = {
58912,
},
["Soul Cleave"] = {
58913,
179406,
195574,
223630,
228477,
228478,
247410,
321021,
387502,
1303106,
},
["Gift of the Lich King"] = {
58915,
58916,
},
["Consume Minions"] = {
58917,
58919,
},
["Post-Wrath Gate Invisibility Detect"] = {
58918,
},
["Horde Quest Aura"] = {
58922,
},
["Use Wrench"] = {
58925,
171989,
},
["Cosmetic - Custom 02 State (Self)"] = {
58930,
},
["Post-Wrath Gate Phase"] = {
58932,
},
["Has Full Midsummer Set"] = {
58933,
},
["Despawn Dying NPC"] = {
58935,
},
["Summon Darion Mograine"] = {
58939,
221764,
325165,
325166,
},
["Da Voodoo Shuffle"] = {
58943,
},
["Hate Dummy"] = {
58945,
},
["Hate Aura"] = {
58946,
},
["Ride Morbidus"] = {
58949,
},
["Titanium Frostguard Ring"] = {
58954,
},
["Alliance Quest Aura"] = {
58955,
},
["Presence of the Master"] = {
58958,
},
["Despawn Dying Soldier"] = {
58959,
},
["Crushing Leap"] = {
58960,
58963,
58974,
60894,
60895,
68506,
68507,
68508,
108474,
108479,
135003,
135005,
135006,
150745,
150746,
150751,
150818,
151270,
152176,
164817,
164818,
164819,
202910,
202934,
211953,
211957,
211964,
257662,
257679,
257688,
263043,
263046,
284719,
284725,
284730,
340305,
340310,
340311,
378222,
378223,
397897,
397898,
397903,
448863,
448864,
448865,
458676,
458677,
458679,
1266181,
1266183,
1279156,
1279158,
1306166,
1306168,
1306177,
1315571,
1315572,
},
["Summon Death Knight Adept"] = {
58962,
232724,
232725,
},
["Choking Cloud"] = {
58965,
61672,
204707,
204708,
458678,
459545,
},
["Assaulter Slam, Throw Axe Disarm"] = {
58976,
},
["Big Blizzard Bear"] = {
58983,
58997,
58999,
},
["Shadowmeld"] = {
58984,
59646,
59721,
59722,
62196,
62199,
101675,
133929,
135201,
185087,
277806,
280643,
},
["Chromie Transform"] = {
58986,
374053,
374058,
374061,
},
["Skeletal Footsoldier Kill Credit"] = {
58987,
},
["Skeletal Footsoldier Kill Credit Base"] = {
58988,
},
["Prodigal Leader Force Cast"] = {
58989,
},
["Exploding Corpse"] = {
58995,
},
["Despawn Above Water (NYI)"] = {
58998,
},
["Throat Rip"] = {
59008,
},
["Summon Dummy"] = {
59036,
},
["The Sum is Greater than the Parts: Nergeld's Freeze Anim"] = {
59037,
},
["The Chosen Champion"] = {
59041,
},
["Broken Wrath Elixir"] = {
59042,
},
["The Darkest Night"] = {
59043,
},
["Cosmetic - Crystalsong Tree Beam"] = {
59044,
},
["Drive Bomber"] = {
59050,
},
["Bomber onSpawn"] = {
59051,
},
["Rime"] = {
59052,
59057,
415645,
422856,
1262754,
},
["Launch Bomb"] = {
59059,
},
["Support Seat"] = {
59060,
},
["Charge Shield"] = {
59061,
},
["WGH Phase"] = {
59062,
},
["Broken Spellpower Elixir"] = {
59066,
},
["Post-Wrathgate Invisibility Detect"] = {
59068,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["Broken Noggenfogger Elixir"] = {
59070,
},
["Phase - Quest Zone-Specific 01"] = {
59073,
78321,
},
["Phase - Quest Zone-Specific 02"] = {
59074,
78318,
78644,
},
["Scourge Bomb Dragging Trigger"] = {
59075,
},
["Scourge Bomb Dragging Aura Offtime"] = {
59076,
},
["Scourge Bomb Explosion"] = {
59078,
},
["Destroy Platform Boom Visual"] = {
59084,
},
["Phase - Quest Zone-Specific 03"] = {
59087,
},
["Happy Pet Snack"] = {
59090,
},
["Ride Ghostwing"] = {
59091,
},
["Scourge Bomb Kill Credit"] = {
59098,
},
["Destroy Platform Event"] = {
59099,
},
["Mana Bite"] = {
59105,
},
["Butt"] = {
59110,
},
["Patches Credit"] = {
59115,
},
["Scourge Fight Kill Credit"] = {
59120,
},
["Scourge Fight Kill Credit Dummy"] = {
59121,
},
["Vial of Blight"] = {
59122,
286260,
286263,
286267,
},
["Cosmetic - Stun + Immune Permanent (Freeze Anim)"] = {
59123,
},
["Crystalline Bonds"] = {
59124,
},
["Scourge Fight Kill Credit For Real"] = {
59129,
},
["Gargoyle Kill Credit"] = {
59132,
},
["Tower Damaged"] = {
59135,
},
["Gargoyle Kill Credit For Real"] = {
59137,
},
["Throw Weapon"] = {
59138,
135676,
135691,
135878,
138775,
138785,
138793,
138993,
138996,
138999,
139000,
166081,
},
["Shadow Vault Assaulter Knockback, Self Stun"] = {
59145,
},
["Assaulter Throws at ME"] = {
59150,
},
["Icecrown Bomber, Far Sight"] = {
59184,
},
["Icecrown Bomber,Request Bind Sight"] = {
59185,
},
["Switch Seats"] = {
59186,
229451,
229454,
229455,
229456,
287125,
322449,
},
["Forcecast: See Quest Invis 1"] = {
59187,
82271,
},
["+1000 Fishing"] = {
59188,
170052,
},
["Kingly"] = {
59191,
},
["Bomber Bay"] = {
59194,
},
["Anti-Air Turret"] = {
59196,
},
["Damaged Building Reward"] = {
59201,
},
["Clever"] = {
59202,
},
["Intact Building Defended"] = {
59203,
},
["Hungering Essence of the Old God"] = {
59206,
},
["Enraged"] = {
59208,
114582,
142708,
155628,
155633,
161601,
165657,
169303,
173950,
208829,
225087,
241587,
247781,
247782,
266267,
294519,
296199,
310613,
312790,
321861,
324737,
342449,
374082,
381275,
406772,
1214623,
1214630,
1258891,
1292688,
1295511,
1301389,
1307104,
},
["Burning Corpse"] = {
59216,
151808,
},
["Might of the Mountain"] = {
59224,
393041,
},
["Finish It"] = {
59226,
},
["Force Cast:Finish It"] = {
59235,
},
["Blight Cloud"] = {
59236,
59238,
287214,
287215,
},
["Giant Sewer Rat"] = {
59250,
},
["Blight Barrel"] = {
59284,
247425,
247426,
251816,
255844,
262206,
284897,
284898,
286732,
286733,
286736,
286741,
287720,
287721,
287724,
287733,
288521,
288523,
315070,
315072,
315073,
315074,
},
["Infra-Green Shield"] = {
59288,
},
["Airship Shield Recently Hit"] = {
59290,
},
["Fake Soldier Freeze Anim"] = {
59292,
},
["Fast Drop"] = {
59293,
},
["Fast Drop Script"] = {
59294,
},
["Eject!"] = {
59299,
74153,
75572,
102212,
102551,
280602,
387989,
471468,
1217836,
1304110,
},
["Summon Frost Wyrm"] = {
59303,
},
["Teleport Violet Citadel Spire Up - Northrend"] = {
59314,
},
["Teleport Violet Citadel Spire Down - Northrend"] = {
59316,
},
["Teleporting"] = {
59317,
211120,
211121,
211584,
211593,
239337,
292670,
310060,
310062,
357963,
357969,
357983,
363660,
363944,
373184,
381356,
387905,
431518,
431519,
431520,
444066,
446917,
446921,
449851,
449852,
449853,
452737,
},
["Grab Fake Soldier"] = {
59318,
},
["Ride Frost Wyrm"] = {
59319,
},
["Sewer Teleport 01"] = {
59324,
},
["Forcecast Summon Assault Grypgon"] = {
59325,
},
["Fake Soldier Kill Credit"] = {
59329,
},
["Explode Frost Wyrm"] = {
59335,
},
["Synch Ship with Seats"] = {
59341,
},
["Damage Airship"] = {
59342,
},
["Chagrin"] = {
59345,
},
["Shade Control End Script"] = {
59361,
},
["Geist Control End Script"] = {
59373,
},
["Mana Destruction"] = {
59374,
},
["Ping Explosion Bunny"] = {
59375,
},
["Bone Shrapnel"] = {
59378,
228833,
303678,
},
["Planar Distortion"] = {
59379,
59380,
},
["Cave Explosion"] = {
59383,
77417,
},
["Certificate of Ownership"] = {
59385,
59387,
},
["Cloth Scavenging"] = {
59390,
59423,
},
["Suppressive Fire"] = {
59391,
61103,
160681,
160683,
160684,
160685,
161220,
},
["Frostborn Guardian Heartbeat"] = {
59393,
},
["Abomination Hook"] = {
59395,
224806,
289570,
},
["Icecrown - Pit Fall"] = {
59396,
},
["Pit Fall Force Cast"] = {
59398,
},
["Sewer Teleport 02"] = {
59399,
},
["Sewer Teleport 03"] = {
59400,
},
["Sewer Teleport 04"] = {
59401,
},
["Sewer Teleport"] = {
59402,
},
["Titanium Skeleton Key"] = {
59403,
59406,
},
["Cobalt Skeleton Key"] = {
59404,
59405,
},
["Shadows in the Dark"] = {
59407,
59408,
},
["Damage Control"] = {
59411,
205932,
},
["Brann Flight Phase Marker"] = {
59412,
},
["Pulsing Shockwave Aura"] = {
59414,
},
["Raptor Call"] = {
59416,
},
["Might of Varimathras"] = {
59424,
},
["Brilliant Saronite Belt"] = {
59436,
},
["Brilliant Saronite Bracers"] = {
59438,
},
["Portal to Undercity"] = {
59439,
59448,
60940,
60941,
},
["Brilliant Saronite Pauldrons"] = {
59440,
},
["Brilliant Saronite Helm"] = {
59441,
},
["Saronite Spellblade"] = {
59442,
},
["Bomb Ammo"] = {
59443,
},
["Putress C_C_O"] = {
59447,
},
["Blight Empowerment"] = {
59449,
},
["Putress Tesla Aura"] = {
59456,
59457,
},
["Turret Ammo"] = {
59458,
},
["Throw Blight Barrel"] = {
59460,
},
["Awaken Abomination"] = {
59462,
},
["Break Bonds"] = {
59463,
},
["Brood Rage"] = {
59465,
},
["Tome of the Dawn"] = {
59475,
},
["Book of Survival"] = {
59478,
},
["Strange Tarot"] = {
59480,
},
["Necrotic Aura Warning"] = {
59481,
},
["Tome of Kings"] = {
59484,
},
["Royal Guide of Escape Routes"] = {
59486,
},
["Arcane Tarot"] = {
59487,
},
["Fire Eater's Guide"] = {
59489,
},
["Book of Stars"] = {
59490,
},
["Shadowy Tarot"] = {
59491,
},
["Stormbound Tome"] = {
59493,
},
["Manual of Clouds"] = {
59494,
},
["Hellfire Tome"] = {
59495,
},
["Book of Clever Tricks"] = {
59496,
},
["Iron-bound Tome"] = {
59497,
},
["Faces of Doom"] = {
59498,
},
["Darkmoon Card"] = {
59502,
},
["Greater Darkmoon Card"] = {
59503,
},
["Darkmoon Card of the North"] = {
59504,
},
["Heroic Vanguard"] = {
59506,
60966,
},
["Shriek of the Highborne"] = {
59514,
70512,
101412,
},
["Splash"] = {
59516,
78542,
96124,
107030,
114066,
116004,
133825,
141357,
160802,
171394,
175310,
180070,
180136,
180137,
180138,
180215,
180216,
180217,
181091,
181092,
181093,
181202,
181203,
181204,
185692,
185693,
185694,
185695,
190021,
190022,
207667,
216118,
222475,
241393,
241394,
247834,
247838,
247839,
265326,
277407,
277448,
284215,
289540,
289541,
289543,
289544,
289545,
289546,
299792,
326672,
378979,
391230,
395878,
397886,
417843,
441256,
441259,
453100,
1220877,
1220881,
1258121,
1280427,
},
["Ignore Shadow/Nature School Absorb"] = {
59531,
},
["Abandon Passengers on Poly"] = {
59532,
},
["Naz'anak Screen Filter"] = {
59533,
},
["Heroic Vanguard Effect"] = {
59534,
60967,
},
["Transport Ship UD FX"] = {
59546,
},
["Whirlwind Visual"] = {
59551,
},
["Summon Airship"] = {
59552,
59780,
},
["Request Airship"] = {
59554,
59781,
},
["Daze Immunity Cancel"] = {
59556,
},
["Telluric Poultice Periodic Heal"] = {
59557,
},
["Summon Airship, Cooldown"] = {
59558,
},
["Cosmetic - Breath Bubbles"] = {
59562,
},
["Waiting for Bomber"] = {
59563,
59779,
},
["Summon Reanimated Abomination"] = {
59565,
},
["Azure Drake"] = {
59567,
},
["Blue Drake"] = {
59568,
},
["Bronze Drake"] = {
59569,
246836,
},
["Red Drake"] = {
59570,
},
["Twilight Drake"] = {
59571,
},
["Black Polar Bear"] = {
59572,
},
["Brown Polar Bear"] = {
59573,
},
["Frostsavage Belt"] = {
59582,
},
["Frostsavage Bracers"] = {
59583,
},
["Frostsavage Shoulders"] = {
59584,
},
["Frostsavage Boots"] = {
59585,
},
["Frostsavage Gloves"] = {
59586,
},
["Frostsavage Robe"] = {
59587,
},
["Frostsavage Leggings"] = {
59588,
},
["Frostsavage Cowl"] = {
59589,
},
["Assign Ghoul Kill Credit to Master"] = {
59590,
},
["Enter Geargrinder's Jumpbot"] = {
59592,
},
["Geargrinder's Jumpbot"] = {
59593,
},
["Icecrown Bomber - Bindsight, Opening"] = {
59595,
},
["Accuracy"] = {
59619,
60340,
104398,
1285688,
},
["Anti-Air Rocket"] = {
59622,
59624,
60287,
61496,
62359,
62363,
64979,
88669,
92443,
459838,
},
["AA Shot Trigger Missile"] = {
59623,
62362,
},
["Black Magic"] = {
59625,
59626,
59630,
},
["Tiday Fury"] = {
59629,
59631,
},
["Throw Harpoon"] = {
59633,
76881,
99861,
195475,
197751,
209476,
294434,
354032,
354039,
},
["Underbelly Elixir"] = {
59640,
59645,
59831,
59843,
},
["King of the Mountain: Horde Battle Standard State"] = {
59642,
},
["Plant Horde Battle Standard"] = {
59643,
},
["Create Pustulent Spinal Fluid"] = {
59648,
},
["Icecrown Bomber - Cloak Dome Bunny"] = {
59649,
},
["Black Drake"] = {
59650,
},
["Infra-green Vision"] = {
59651,
61352,
},
["Inside Cloak Dome"] = {
59652,
},
["Enter Thunderbomb's Jumpbot"] = {
59654,
},
["Neutralize Plague"] = {
59655,
},
["Thunderbomb's Jumpbot"] = {
59656,
},
["Argent Valor"] = {
59657,
},
["Argent Heroism"] = {
59658,
},
["Neutralizing Dose Applied"] = {
59659,
},
["Inside Cloak Dome, Individual"] = {
59660,
},
["Icecrown Purple Beam"] = {
59661,
326893,
},
["Deathchill Empowerment"] = {
59663,
},
["Out of Ymirheim!"] = {
59664,
},
["Vortex Spawn"] = {
59670,
},
["Nexus Residue"] = {
59675,
},
["Residue of Darkness"] = {
59676,
},
["Alliance Ground Troop Kill Credit"] = {
59677,
},
["Ticking Time Bomb"] = {
59686,
60227,
79726,
79727,
141600,
141601,
141602,
141604,
},
["Spawn See Inviso Bunny"] = {
59693,
},
["Unholy Rage"] = {
59694,
69053,
},
["Cloak Dome NPCs Become Visible"] = {
59704,
},
["Cloak Dome Inviso Bunny Logic"] = {
59714,
},
["Cloak Dome Enter Trap"] = {
59718,
},
["Parting Sorrow"] = {
59723,
},
["Refurbished Demolisher"] = {
59724,
},
["Retrieve Data Credit"] = {
59728,
},
["Corrupt Egg"] = {
59729,
326910,
},
["+13 Fishing"] = {
59731,
},
["Double Speed"] = {
59737,
154616,
},
["Cloak Dome NPCs Become Visible Effect"] = {
59749,
},
["Ground Spike"] = {
59750,
81361,
142481,
213509,
257192,
257193,
257195,
261673,
275822,
275823,
302277,
302278,
302281,
},
["Summon Scourge Whelp"] = {
59751,
},
["Will to Survive"] = {
59752,
188683,
295164,
295309,
295339,
295343,
295349,
295353,
299989,
299991,
312920,
312922,
},
["Rune Tap"] = {
59754,
194679,
208339,
},
["Frenzyheart Fury"] = {
59755,
59818,
59821,
},
["Song of Sylvanas"] = {
59756,
85874,
},
["Figurine - Monarch Crab"] = {
59757,
59759,
},
["Teleport: Fortress Graveyard."] = {
59760,
},
["Teleport: Sunken Ring"] = {
59762,
},
["Teleport: Broken Temple"] = {
59763,
},
["Horde Ground Troop Kill Credit"] = {
59764,
},
["Teleport: Horde Landing Zone"] = {
59765,
},
["Teleport: Westspark Factory Graveyard"] = {
59766,
},
["Teleport: Eastspark Factory Graveyard"] = {
59767,
},
["Teleport: Alliance Landing Zone"] = {
59769,
},
["Inscription of Triumph"] = {
59771,
},
["Inscription of Dominance"] = {
59773,
},
["Oracle Ownage"] = {
59776,
},
["Arcanum of Triumph"] = {
59777,
},
["Arcanum of Dominance"] = {
59778,
59784,
},
["Summoning Stone Effect"] = {
59782,
},
["Hearstrike"] = {
59783,
},
["Black War Mammoth"] = {
59785,
59788,
},
["Oracle Ablutions"] = {
59787,
59789,
},
["Heartstrike"] = {
59790,
59792,
84182,
},
["Wooly Mammoth"] = {
59791,
59793,
},
["Ice Mammoth"] = {
59797,
59799,
},
["Grand Ice Mammoth"] = {
59802,
59804,
61469,
61470,
},
["Ablutions"] = {
59812,
59813,
96370,
},
["Ablution"] = {
59814,
59815,
},
["Heartstrike Removed"] = {
59816,
},
["Drained"] = {
59820,
89350,
146639,
225247,
246046,
247785,
248941,
253552,
291530,
293028,
294980,
302333,
319735,
321355,
322695,
323878,
324004,
325448,
329307,
338215,
352911,
360931,
429843,
1237046,
1238013,
1244463,
1268827,
1269141,
},
["Thrash Blade"] = {
59830,
182395,
},
["Hooked"] = {
59832,
236145,
269032,
371314,
374184,
},
["Cyclone Fall"] = {
59838,
59892,
},
["Cloak Dome Bunny Visual"] = {
59862,
},
["Honor Points +25"] = {
59869,
},
["Summon PC Bunny"] = {
59871,
},
["Event Timer Buff"] = {
59872,
},
["Fluid Timer Buff"] = {
59873,
},
["Cauldron Event Failed"] = {
59874,
},
["Cauldron Event Complete"] = {
59875,
},
["Player Summon Bunny"] = {
59877,
},
["Suppression Charge"] = {
59880,
},
["Launch Spear"] = {
59894,
137673,
243554,
268378,
268795,
},
["Call of Air"] = {
59898,
89630,
},
["Portal Effect: Caverns of Time"] = {
59901,
282905,
},
["Swift Hand of Justice"] = {
59906,
59913,
},
["Ebon Blade Marker Visual"] = {
59908,
},
["Summon Minions"] = {
59910,
87366,
87367,
165583,
165584,
165585,
165587,
165589,
165591,
1277644,
1277691,
1277692,
1277754,
1277756,
1277770,
},
["Discerning Eye of the Beast"] = {
59914,
59915,
},
["Summon Horde Transport"] = {
59918,
},
["Ebon Blade Marker Periodic"] = {
59919,
},
["Summon Barricade A"] = {
59922,
},
["Summon Barricade B"] = {
59923,
},
["Summon Barricade C"] = {
59924,
},
["Construct Barricade"] = {
59925,
372742,
},
["Borean Leather"] = {
59926,
64661,
},
["Inscription of the Storm"] = {
59927,
},
["Inscription of the Crag"] = {
59928,
},
["Inscription of the Axe"] = {
59929,
},
["Inscription of the Pinnacle"] = {
59932,
},
["Greater Inscription of the Axe"] = {
59934,
},
["Summon Fetid Troll"] = {
59935,
59938,
59939,
59940,
59943,
},
["Greater Inscription of the Crag"] = {
59936,
},
["Greater Inscription of the Storm"] = {
59937,
},
["Greater Inscription of the Pinnacle"] = {
59941,
},
["Scourge Banner-Bearer"] = {
59942,
},
["Arcanum of the Frosty Soul"] = {
59944,
},
["Arcanum of Toxic Warding"] = {
59945,
},
["Arcanum of the Fleeing Shadow"] = {
59946,
},
["Arcanum of the Eclipsed Moon"] = {
59947,
},
["Arcanum of the Flame's Soul"] = {
59948,
},
["Check Drake Colors"] = {
59949,
},
["Mind Trick: Chains - Left Hand"] = {
59951,
},
["Mind Trick: Chains - Right Hand"] = {
59952,
},
["Mages Deck"] = {
59953,
59956,
59957,
59958,
59959,
92243,
},
["Arcanum of Torment"] = {
59954,
},
["Arcanum of the Stalwart Protector"] = {
59955,
},
["Arcanum of Blissful Mending"] = {
59960,
},
["Red Proto-Drake"] = {
59961,
},
["Demons Deck"] = {
59962,
59964,
59966,
59967,
59968,
92244,
},
["Arcanum of Burning Mysteries"] = {
59970,
},
["Black Proto-Drake"] = {
59976,
},
["Horde Air Dropoff Kill Credit"] = {
59977,
},
["The Schools of Arcane Magic - Mastery"] = {
59983,
},
["Blue Proto-Drake"] = {
59996,
},
["Time-Lost Proto-Drake"] = {
60002,
},
["Plagued Proto-Drake"] = {
60021,
},
["Clear Puncture"] = {
60022,
},
["Scourge Banner Aura"] = {
60023,
},
["Violet Proto-Drake"] = {
60024,
},
["Albino Drake"] = {
60025,
},
["Smoke"] = {
60034,
167729,
174149,
243049,
250356,
260159,
288373,
382436,
441247,
},
["Teleport - Dalaran to Wintergrasp"] = {
60035,
},
["Rune of Distortion"] = {
60036,
},
["Assign Skeleton Kill Credit to Master"] = {
60039,
},
["Assign Geist Kill Credit to Master"] = {
60041,
},
["Cosmetic - Wintergrasp Victory Aura"] = {
60044,
},
["Valor Medal of the First War"] = {
60054,
194625,
},
["Summon Plague Drenched Ghoul"] = {
60055,
},
["Summon Rampaging Ghoul"] = {
60056,
},
["Summon Living Plague"] = {
60058,
},
["Huge Green Splash"] = {
60059,
},
["Head in the Clouds"] = {
60060,
},
["Flow of Time"] = {
60061,
234786,
336636,
382268,
},
["Now is the Time!"] = {
60063,
101292,
127924,
194626,
194627,
},
["Now is the time!"] = {
60064,
101291,
127923,
},
["Banner, Horde"] = {
60070,
},
["Time Shock"] = {
60076,
},
["Vehicle-Turret Shared Health"] = {
60078,
},
["Fire SGM-3"] = {
60079,
},
["Cosmetic - Explosion (Target)"] = {
60080,
},
["Scourge Dampening Field"] = {
60082,
},
["The Veil of Shadows"] = {
60084,
},
["Spear Trigger"] = {
60088,
},
["Demonic Blast"] = {
60094,
168986,
168987,
175891,
175892,
183199,
},
["Demonic Blast Trigger"] = {
60095,
},
["Summon Loaner Gryphon"] = {
60099,
},
["Fire Dart Gun"] = {
60100,
},
["Hall Blown Up"] = {
60101,
},
["Lava Lash"] = {
60103,
65974,
78146,
105792,
146475,
147093,
209914,
218170,
295574,
404426,
407055,
420285,
1249149,
},
["Grip of Darkness"] = {
60104,
60105,
151313,
},
["Old Spices"] = {
60106,
},
["Loaned Gryphon"] = {
60107,
64681,
64749,
},
["Kill Credit South"] = {
60111,
},
["Kill Credit Central"] = {
60112,
},
["Armored Brown Bear"] = {
60114,
60116,
},
["Kill Credit North"] = {
60115,
},
["Kill Credit Northwest"] = {
60117,
},
["Black War Bear"] = {
60118,
60119,
},
["Summon Loaner Wind Rider"] = {
60120,
},
["Ancient Curse"] = {
60121,
314337,
314390,
315025,
315083,
316334,
316349,
316358,
316362,
},
["Baby Spice"] = {
60122,
},
["Send Hate"] = {
60124,
},
["Send Hate Aura"] = {
60125,
},
["Create Loaned Gryphon Reins"] = {
60126,
},
["Loaned Gryphon Reins Force Cast"] = {
60127,
},
["Create Loaned Wind Rider Reins"] = {
60128,
},
["Loaned Wind Rider Reins Force Cast"] = {
60129,
},
["Increased Plague Strike Crit"] = {
60130,
},
["Oblit/Scourge Strike Runic Power Up"] = {
60132,
},
["Icebound Duration Increase"] = {
60133,
},
["Scourge/Oblit Crit Up"] = {
60134,
},
["Reduced Lifebloom Cost"] = {
60135,
},
["Grand Caravan Mammoth"] = {
60136,
60140,
},
["Healing Touch Heal Boost"] = {
60137,
},
["Insect Swarm Damage"] = {
60138,
},
["Wrath/Starfire Crit"] = {
60139,
},
["Rip Duration/Lacerate Damage"] = {
60141,
},
["Barkskin Duration Increase"] = {
60142,
},
["Item - Naxxramas T7 Hunter 2P Set Bonus"] = {
60143,
},
["Viper Attack Speed"] = {
60144,
},
["Mana Gem Trinket"] = {
60145,
},
["Crit Strike Damage Percent"] = {
60146,
},
["Holy Shock Crit Chance"] = {
60147,
},
["Holy Light Cost Reduction"] = {
60148,
},
["Hammer of Righteousness Boost"] = {
60149,
},
["Divine Protection Duration"] = {
60150,
},
["Banner, Side, Horde"] = {
60151,
},
["Divine Storm Damage"] = {
60152,
},
["Judgment Cooldown Reduction"] = {
60153,
},
["Prayer of Mending Bounce"] = {
60154,
},
["Heal Cost Reduction"] = {
60155,
},
["Mind Blast Cost Reduction"] = {
60156,
},
["Shadow Word Death Crit"] = {
60157,
},
["Banner, Alliance"] = {
60161,
},
["Increase Rupture Damage"] = {
60162,
},
["Cheaper Combo Moves"] = {
60163,
},
["Lightning Bolt Crit Mana Back"] = {
60164,
},
["Lava Burst Bonus Crit Damage"] = {
60165,
},
["Water Shield Boost"] = {
60166,
},
["Spirit Link Chain Heal Boost"] = {
60167,
},
["Lightning Shield Boost"] = {
60168,
},
["Flurry Haste Speedup"] = {
60169,
},
["Corruption Triggers Crit"] = {
60170,
},
["Life Tap Bonus Spirit"] = {
60172,
},
["Shield Slam Damage Up"] = {
60173,
},
["Mortal Strike and Bloodthirst Damage Up"] = {
60174,
},
["Shield Wall Duration"] = {
60175,
},
["Bleed Cost Reduction"] = {
60176,
},
["Hunger For Blood"] = {
60177,
},
["Teleport Attackers"] = {
60178,
},
["Resolute"] = {
60180,
234793,
431868,
},
["Arcane Stream"] = {
60181,
60204,
},
["Elemental Fury"] = {
60188,
172869,
343190,
1249539,
},
["Banner, Side, Alliance"] = {
60189,
},
["See Invisibility"] = {
60194,
60197,
},
["Glyph of Runic Undeath"] = {
60201,
},
["Ally Air Dropoff Kill Credit"] = {
60208,
},
["Silence Duration Reduction"] = {
60209,
},
["Grip of the Scourge"] = {
60212,
60231,
},
["Summon Alliance Transport"] = {
60213,
},
["Seal of the Pantheon"] = {
60214,
},
["Lavanthor's Talisman"] = {
60215,
},
["Essence of Gossamer"] = {
60218,
60221,
},
["Portal: <Any>"] = {
60223,
},
["Opening Legion Portals"] = {
60224,
60298,
},
["Toy - Race Car Speed Aura"] = {
60225,
60228,
60230,
60232,
60237,
60238,
},
["Greatness"] = {
60235,
68130,
},
["Gargoyle Ambusher Strike"] = {
60239,
},
["Darkmoon Card: Illusion"] = {
60242,
},
["Blood Parrot Despawn"] = {
60243,
},
["Blood Parrot Despawn Aura"] = {
60244,
},
["Prisms Deck"] = {
60245,
},
["Nobles Deck"] = {
60255,
},
["Collect Sample"] = {
60256,
187598,
187663,
302005,
},
["Rune of Repulsion"] = {
60258,
},
["Chaos Deck"] = {
60265,
},
["Undeath Deck"] = {
60276,
},
["Legion World Portal"] = {
60284,
},
["Portal Collapse"] = {
60285,
1226741,
1226742,
1226744,
1226786,
1226838,
1226861,
1226863,
1226866,
1226870,
},
["Defender's Code"] = {
60286,
},
["Sniper Shot"] = {
60288,
65951,
88570,
103621,
103866,
104024,
104384,
104682,
178634,
178640,
203155,
348320,
348321,
},
["Aura of Varimathras"] = {
60289,
},
["Volazj Whisper: Aggro"] = {
60291,
},
["Volazj Whisper: Insanity"] = {
60292,
},
["Volazj Whisper: Slay 01"] = {
60293,
},
["Volazj Whisper: Slay 02"] = {
60294,
},
["Volazj Whisper: Slay 03"] = {
60295,
},
["Volazj Whisper: Death 01"] = {
60296,
},
["Volazj Whisper: Death 02"] = {
60297,
},
["Incisor Fragment"] = {
60299,
},
["Meteorite Whetstone"] = {
60301,
60302,
},
["Copy of Green Channeling"] = {
60303,
},
["Combine Essence"] = {
60304,
381273,
},
["Heart of a Dragon"] = {
60305,
},
["Vestige of Haldor"] = {
60306,
60307,
},
["Channel Souls"] = {
60309,
},
["Throw Writhing Mass"] = {
60310,
},
["Dark Discernment"] = {
60311,
},
["Fury of the Five Flights"] = {
60313,
60314,
},
["Northrend Non-Heroic Image Channel"] = {
60315,
},
["Northrend Heroic Image Channel"] = {
60316,
},
["Signet of Edward the Odd"] = {
60317,
},
["Edward's Insight"] = {
60318,
},
["Mark of Norgannon"] = {
60319,
256827,
},
["Scroll of Recall II"] = {
60336,
},
["Scroll of Recall III"] = {
60337,
},
["Airship Shield Recently Hit, small"] = {
60339,
},
["Deadly Strikes"] = {
60341,
},
["Mighty Defense"] = {
60343,
},
["Mighty Thoughts"] = {
60347,
},
["Transmute: Titanium"] = {
60350,
},
["Mirror Image Forcecast"] = {
60351,
},
["Pilot Actions"] = {
60353,
},
["Elixir of Accuracy"] = {
60354,
},
["Elixir of Deadly Strikes"] = {
60355,
},
["Elixir of Mighty Defense"] = {
60356,
},
["Elixir of Mighty Intellect"] = {
60357,
},
["Elixir of Armor Piercing"] = {
60365,
},
["Elixir of Lightning Speed"] = {
60366,
},
["Elixir of Mighty Thoughts"] = {
60367,
},
["Mercurial Alchemist Stone"] = {
60396,
},
["Indestructible Alchemist Stone"] = {
60403,
},
["Mighty Alchemist Stone"] = {
60405,
},
["Corruption of Time"] = {
60422,
60451,
},
["Mekgineer's Chopper"] = {
60424,
60867,
61666,
61667,
114330,
},
["Ghost State"] = {
60426,
195299,
1239978,
},
["Teleport Visual (Legion)"] = {
60427,
},
["Volatile Acid"] = {
60428,
325413,
325415,
325418,
426688,
447471,
},
["Ritual of Souls"] = {
60429,
1292466,
1293196,
1293198,
},
["Grim Toll"] = {
60436,
60437,
},
["Blue Flame Patch"] = {
60438,
},
["Loatheb's Shadow"] = {
60439,
},
["Bandit's Insignia"] = {
60442,
60443,
},
["Lost!"] = {
60444,
},
["Coin Toss"] = {
60450,
81273,
84309,
84766,
145552,
214726,
255523,
255639,
255640,
280148,
},
["Tirion Smashes Heart"] = {
60456,
},
["Toss Your Luck!"] = {
60458,
60476,
},
["Ascension"] = {
60461,
115396,
161862,
205287,
205299,
205321,
232330,
361044,
361065,
385541,
385547,
451387,
451389,
455394,
455482,
457801,
457878,
457880,
458502,
458525,
459687,
463059,
1239336,
},
["See Cloaked Alliance Peeps"] = {
60462,
},
["See Cloaked Horde Peeps"] = {
60463,
},
["Cloaked Alliance Peeps"] = {
60464,
},
["Cloaked Peeps Visual"] = {
60469,
},
["Tome of Arcane Phenomena"] = {
60471,
},
["Forge Ember"] = {
60473,
60479,
},
["Exit Portal"] = {
60474,
339945,
422532,
422533,
},
["Mark of the War Prisoner"] = {
60480,
},
["Cloaked Horde Peeps"] = {
60481,
},
["Pendulum of Telluric Currents"] = {
60482,
60483,
},
["Heart Explosion"] = {
60484,
},
["Illustration of the Dragon Soul"] = {
60485,
60486,
},
["Extract of Necromatic Power"] = {
60487,
60488,
},
["Horde Paint Job"] = {
60489,
},
["Embrace of the Spider"] = {
60490,
60492,
},
["Alliance Paint Job"] = {
60491,
},
["Dying Curse"] = {
60493,
60494,
},
["Roll Putress Head"] = {
60496,
61219,
},
["Severed Head of Putress"] = {
60497,
60498,
},
["Agony of the Fallen Cultist"] = {
60504,
},
["Fury of the Fallen Cultist"] = {
60505,
},
["Blood of the Fallen Cultist"] = {
60506,
},
["Strength of Wrynn"] = {
60509,
60964,
73762,
73824,
73825,
73826,
73827,
73828,
},
["Soul Preserver"] = {
60510,
},
["Greater Mass Teleport"] = {
60516,
61225,
61239,
82104,
87999,
243495,
243496,
},
["Talisman of Troll Divinity"] = {
60517,
},
["Touched by a Troll"] = {
60518,
},
["Spark of Life"] = {
60519,
60520,
142676,
142694,
142695,
144876,
396306,
},
["Winged Talisman"] = {
60521,
},
["Alexstrasza - Whisper"] = {
60522,
},
["Bomb Blast"] = {
60523,
},
["Majestic Dragon Figurine"] = {
60524,
60525,
},
["Living Ice Crystals"] = {
60526,
},
["Essence Flow"] = {
60527,
},
["Rod of Siphoning"] = {
60528,
},
["Forethought Talisman"] = {
60529,
60530,
},
["Create Dark Matter"] = {
60531,
},
["Heart Explosion Effects"] = {
60532,
},
["Grab On"] = {
60533,
259037,
},
["Lich King's Fury"] = {
60536,
},
["Soul of the Dead"] = {
60537,
60538,
},
["Sapphiron Achievement Check"] = {
60539,
},
["Chained Grip"] = {
60540,
},
["Instakill Chosen Zealot"] = {
60541,
},
["Koltira's Revenge"] = {
60545,
},
["Summon Dark Messenger Beam"] = {
60561,
},
["Summon Dark Messenger"] = {
60563,
},
["Summoning Stone Force Cast"] = {
60578,
},
["Summon Bunny"] = {
60579,
153766,
158465,
159082,
247290,
295023,
344206,
},
["Enchanted"] = {
60580,
303631,
303632,
1292195,
},
["Portal Effect: Shadow Vault Escape"] = {
60585,
},
["Vengeful Spear Thrust"] = {
60586,
},
["Fatal Strike"] = {
60587,
60881,
138334,
142990,
1259197,
1265090,
},
["Corrupting Blight"] = {
60588,
},
["Recently Impaled Marker"] = {
60592,
},
["Recently Impaled Marker Clear"] = {
60594,
},
["Battle at Valhalas: Thane Banahogg's Leap Effect"] = {
60595,
},
["Low Health Trigger"] = {
60596,
},
["Brann Achivement FAIL!"] = {
60598,
},
["Frostscale Bracers"] = {
60599,
},
["Frostscale Helm"] = {
60600,
},
["Dark Frostscale Leggings"] = {
60601,
},
["Arthas 1"] = {
60602,
},
["Eject Passenger 1"] = {
60603,
64629,
68183,
77946,
80743,
125681,
130861,
259104,
452050,
1218980,
},
["Dark Frostscale Breastplate"] = {
60604,
},
["Dragonstompers"] = {
60605,
},
["Iceborne Wristguards"] = {
60607,
},
["Iceborne Helm"] = {
60608,
},
["Dark Iceborne Leggings"] = {
60611,
},
["Dalaran - Sewer Arena - Team Green Death Aura"] = {
60612,
},
["Dark Iceborne Chestguard"] = {
60613,
},
["Dalaran - Sewer Arena - Team Gold Death Aura"] = {
60614,
},
["Bugsquashers"] = {
60620,
},
["Greater Potency"] = {
60621,
},
["Nerubian Bracers"] = {
60622,
},
["Nerubian Helm"] = {
60624,
},
["Dalaran - Sewer Arena - Death Auras Maxed Out"] = {
60625,
},
["Necrotic Strike"] = {
60626,
70659,
71951,
73975,
115803,
223829,
233408,
246248,
352848,
},
["Dark Nerubian Leggings"] = {
60627,
},
["Dark Nerubian Chestpiece"] = {
60629,
},
["Scaled Icewalkers"] = {
60630,
},
["Cloak of Harsh Winds"] = {
60631,
},
["Ice Striker's Cloak"] = {
60637,
},
["Twilight Revenge"] = {
60639,
},
["Durable Nerubhide Cape"] = {
60640,
},
["Pack of Endless Pockets"] = {
60643,
},
["Deathstrike"] = {
60644,
},
["Razorstrike Breastplate"] = {
60649,
},
["Titanium Seal of Dalaran"] = {
60650,
},
["Virulent Spaulders"] = {
60651,
},
["Eaglebane Bracers"] = {
60652,
},
["Cancel Ride Vehicle Aura"] = {
60654,
},
["Nightshock Hood"] = {
60655,
},
["Nightshock Girdle"] = {
60658,
},
["Leggings of Visceral Strikes"] = {
60660,
},
["Seafoam Gauntlets"] = {
60665,
},
["Jormscale Footpads"] = {
60666,
},
["Crusher"] = {
60668,
188235,
445861,
},
["Wildscale Breastplate"] = {
60669,
},
["Purehorn Spaulders"] = {
60671,
},
["Icecrown Bomber. Airship Shield, on self"] = {
60674,
},
["Plague Bite"] = {
60678,
90789,
182888,
197358,
236810,
319370,
},
["Create Thesis"] = {
60679,
60680,
60681,
},
["Foul Burst"] = {
60684,
},
["Massacre"] = {
60691,
82848,
206315,
281001,
320013,
320455,
320456,
323785,
330049,
330068,
330077,
330089,
330116,
330137,
330138,
330263,
333111,
336163,
336164,
339326,
},
["Powerful Stats"] = {
60692,
60694,
},
["Eviscerator's Facemask"] = {
60697,
},
["Eviscerator's Shoulderpads"] = {
60702,
},
["Eviscerator's Chestguard"] = {
60703,
},
["Eviscerator's Bindings"] = {
60704,
},
["Eviscerator's Gauntlets"] = {
60705,
},
["Eviscerator's Waistguard"] = {
60706,
},
["Superior Potency"] = {
60707,
},
["Fade Armor"] = {
60708,
},
["MOTI, Redux: Past You's Whisper to Controller - Random"] = {
60709,
},
["Eviscerator's Legguards"] = {
60711,
},
["Eviscerator's Treads"] = {
60712,
},
["Visual: Grab On"] = {
60713,
259039,
},
["Mighty Spellpower"] = {
60714,
},
["Overcast Headguard"] = {
60715,
},
["Overcast Spaulders"] = {
60716,
},
["Overcast Chestguard"] = {
60718,
},
["Overcast Bracers"] = {
60720,
},
["Overcast Handwraps"] = {
60721,
},
["Overcast Belt"] = {
60723,
},
["Overcast Leggings"] = {
60725,
},
["Overcast Boots"] = {
60727,
},
["Swiftarrow Helm"] = {
60728,
},
["Swiftarrow Shoulderguards"] = {
60729,
},
["Swiftarrow Hauberk"] = {
60730,
},
["Swiftarrow Bracers"] = {
60731,
},
["Swiftarrow Gauntlets"] = {
60732,
},
["Swiftarrow Belt"] = {
60734,
},
["Swiftarrow Leggings"] = {
60735,
},
["Swiftarrow Boots"] = {
60737,
},
["Stormhide Crown"] = {
60743,
},
["Stormhide Shoulders"] = {
60746,
},
["Stormhide Hauberk"] = {
60747,
},
["Stormhide Wristguards"] = {
60748,
},
["Stormhide Grips"] = {
60749,
},
["Stormhide Belt"] = {
60750,
},
["Stormhide Legguards"] = {
60751,
},
["Stormhide Stompers"] = {
60752,
},
["Send hate to unit"] = {
60753,
},
["Giantmaim Legguards"] = {
60754,
},
["Giantmaim Bracers"] = {
60755,
},
["Revenant's Breastplate"] = {
60756,
},
["Revenant's Treads"] = {
60757,
},
["Trollwoven Spaulders"] = {
60758,
},
["Trollwoven Girdle"] = {
60759,
},
["Earthgiving Legguards"] = {
60760,
},
["Earthgiving Boots"] = {
60761,
},
["Superior Spellpower"] = {
60767,
},
["Jump South"] = {
60783,
},
["Rescue Craft - Pick up Fallen Pilot"] = {
60784,
60817,
},
["Board Rescue Craft"] = {
60785,
},
["MOTI, Redux: Force Cast to Player of Summon Past You"] = {
60790,
},
["MOTI, Redux: Summon Past You"] = {
60791,
},
["Back Leap"] = {
60793,
},
["Cloaked Peeps Visual Aura"] = {
60796,
},
["Monkey Speed"] = {
60798,
},
["Summon Rescue Craft, Alliance"] = {
60801,
},
["Mandible Crush"] = {
60802,
90908,
},
["Eject From Craft, Alliance"] = {
60805,
},
["MOTI, Redux: Past You's Whisper to Controller - Nozdormu"] = {
60807,
},
["Boarded Rescue Craft"] = {
60809,
},
["Visual: Thrust Spear"] = {
60810,
},
["MOTI, Redux: Past You's Whisper to Controller - Farewell"] = {
60811,
},
["MOTI, Redux: Past You's Despawn Timer"] = {
60812,
},
["WGA Phase"] = {
60815,
},
["Eject Player From Craft"] = {
60816,
},
["Create Alumeth's Remains"] = {
60820,
60822,
60823,
60824,
},
["Soulbound"] = {
60830,
337466,
337601,
1289798,
1289802,
1295456,
1309987,
1309995,
1312663,
1313196,
1313204,
},
["Alumeth's Remains"] = {
60831,
},
["Grindgear Toy Gorilla"] = {
60832,
},
["Shadow Crash"] = {
60833,
60835,
60848,
60849,
62659,
62660,
63277,
63721,
63722,
65269,
75902,
75903,
79056,
79117,
79118,
82755,
82756,
122744,
122753,
128203,
128205,
129132,
134251,
134260,
138862,
138863,
139312,
139351,
139353,
158819,
158821,
179524,
179525,
179527,
183164,
183165,
185046,
185047,
185048,
185059,
190817,
190819,
197783,
199915,
199916,
199917,
199918,
201120,
201121,
201920,
224177,
227383,
227384,
233217,
236445,
236790,
236792,
236806,
236807,
240015,
240017,
242633,
242635,
242636,
244974,
260306,
260308,
260310,
260311,
260313,
262903,
262904,
263108,
263109,
263110,
275410,
277233,
277235,
277540,
277545,
277584,
277585,
277586,
284411,
284412,
288894,
288896,
288897,
288898,
293776,
293777,
294220,
294221,
294224,
296972,
296974,
296975,
308466,
308467,
310124,
312682,
312683,
312684,
312687,
312688,
314754,
314755,
314759,
329606,
361441,
361987,
425364,
1240715,
1240716,
1240719,
1240728,
1240729,
1240731,
1256530,
1256533,
1259126,
},
["Ping Alumeth Summon Bunny"] = {
60834,
},
["Reset Alumeth Bunny"] = {
60836,
},
["Trusty Copper Racer"] = {
60838,
},
["Mystery of the Infinite: Hourglass of Eternity Dies"] = {
60839,
},
["Mystery of the Infinite: Hourglass of Eternity Dies - Quest Fails"] = {
60840,
},
["Expose Armor"] = {
60842,
158686,
1214733,
},
["Summon Rescue Craft, Horde"] = {
60843,
},
["Eject From Craft, Horde"] = {
60844,
},
["Corrosive Vial"] = {
60846,
313108,
},
["Airship Explodes Sequence"] = {
60852,
},
["Airship Explodes"] = {
60853,
},
["Airship Explodes, BIG"] = {
60855,
},
["TF-Xplosive Rocket Turret"] = {
60856,
},
["Drain Soul Visual"] = {
60857,
},
["Airship Explodes, HUGE"] = {
60860,
},
["Airship Explodes with fireball"] = {
60861,
},
["Fly State Visual"] = {
60865,
},
["Powerful Smash"] = {
60868,
212337,
},
["Bludgeoning Strike"] = {
60870,
76716,
},
["Nesingwary 4000"] = {
60874,
},
["Jagged Spike"] = {
60876,
},
["WGA Detect Invis"] = {
60877,
},
["WGA Invis"] = {
60878,
},
["Cosmetic Enchant Cast"] = {
60888,
},
["Flame Shot"] = {
60890,
142449,
468128,
},
["Northrend Alchemy Research"] = {
60893,
},
["Shield Crush"] = {
60897,
60899,
},
["Portal Effect: Naz'anak Exit"] = {
60905,
},
["[DND] Dalaran - Shop Keeper Greeting"] = {
60909,
60912,
60913,
60917,
61354,
},
["Finished Sortie"] = {
60918,
},
["Rock Shower"] = {
60919,
60923,
82738,
},
["Player Finished Sortie (DND)"] = {
60920,
},
["Generic Quest Invisibility 3"] = {
60921,
},
["Generic Quest Invisibility Detection 3"] = {
60922,
},
["Necrotic Aura Pre Warning"] = {
60929,
},
["Smolder"] = {
60935,
219589,
219594,
238150,
},
["Smolder Banner"] = {
60938,
},
["Icecrown Airship - H - Attack - 02b Cannon Explosion, Shield"] = {
60942,
},
["WGA Invis Portal"] = {
60943,
},
["Sniper Shot Aura"] = {
60948,
},
["Cosmetic Fire Cast"] = {
60958,
},
["Bail out!!"] = {
60959,
},
["Quest Credit - Bombardment Infantry"] = {
60961,
},
["Ride Tower Cannon"] = {
60962,
},
["See Quest Brann Bronzebeard (TOI)"] = {
60963,
},
["Quest Credit to Player - Bombardment Infantry"] = {
60965,
},
["Ride Wintergrasp Vehicle"] = {
60968,
},
["Flying Carpet"] = {
60969,
61451,
},
["Magnificent Flying Carpet"] = {
60971,
61309,
},
["Quest Credit - Bombardment Captain"] = {
60972,
},
["Quest Credit to Player - Bombardment Captain"] = {
60973,
},
["Ominous Cloud"] = {
60977,
60978,
60984,
},
["Quest Credit - Bombardment Gargoyle"] = {
60979,
},
["Quest Credit - Bombardment Frost Wyrm"] = {
60980,
},
["Quest Credit to Player - Bombardment Gargoyle"] = {
60981,
},
["Quest Credit to Player - Bombardment Frost Wyrm"] = {
60982,
},
["Bright Flare"] = {
60983,
},
["Dark Lightning"] = {
60985,
223939,
223944,
223946,
},
["Medallion of Heroism"] = {
60986,
},
["Summon Ominous Cloud"] = {
60987,
},
["Glacial Waistband"] = {
60990,
},
["Glacial Robe"] = {
60993,
},
["Glacial Slippers"] = {
60994,
},
["Polar Vest"] = {
60996,
},
["Polar Cord"] = {
60997,
},
["Polar Boots"] = {
60998,
},
["Icy Scale Chestguard"] = {
60999,
},
["Icy Scale Belt"] = {
61000,
},
["Player Summon Bunny 01"] = {
61001,
},
["Icy Scale Boots"] = {
61002,
},
["Key to the Focusing Iris"] = {
61003,
},
["Heroic Key to the Focusing Iris"] = {
61004,
},
["Summon PC Bunny 01"] = {
61007,
},
["Icebane Chestguard"] = {
61008,
},
["Icebane Girdle"] = {
61009,
},
["Icebane Treads"] = {
61010,
},
["Improved Brilliance Aura"] = {
61011,
},
["Iris Opened"] = {
61012,
},
["Empower Runeblade"] = {
61015,
336894,
},
["Empowered Runeblade"] = {
61016,
},
["Player Summon Bunny 02"] = {
61018,
},
["Zippy Copper Racer"] = {
61021,
},
["Heavy Copper Racer"] = {
61022,
},
["Alexstrasza's Gift Visual"] = {
61023,
},
["Summon PC Bunny 02"] = {
61026,
},
["Icecrown Airship - H - Attack - Cannon Ball Drop"] = {
61027,
},
["Alexstrasza's Gift Beam"] = {
61028,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["Toy Train Set"] = {
61031,
61551,
},
["Aged Dalaran Sharp Wheel"] = {
61033,
},
["Create Aged Dalaran Sharp"] = {
61034,
},
["Dalaran Swiss Wheel"] = {
61035,
},
["Create Dalaran Swiss"] = {
61036,
},
["Fresh Dalaran Bread"] = {
61038,
},
["Create Fresh Dalaran Bread Slice"] = {
61039,
},
["Fingers of the Damned"] = {
61040,
},
["Brutal Fist"] = {
61041,
},
["Mortal Smash"] = {
61042,
},
["The Raising of Sindragosa"] = {
61043,
},
["Bottle of Dalaran Red"] = {
61045,
},
["Create Glass of Dalaran Red"] = {
61046,
},
["Bottle of Dalaran White"] = {
61047,
},
["Create Glass of Dalaran White"] = {
61048,
},
["Bottle of Aged Dalaran Red"] = {
61050,
},
["Create Glass of Aged Dalaran Red"] = {
61051,
},
["Cask of Dalaran White"] = {
61052,
},
["Cask of Dalaran Red"] = {
61053,
},
["Eye of Eternity Zone Aura"] = {
61054,
},
["Summon Bone Spiders"] = {
61055,
61056,
},
["Cask of Aged Dalaran Red"] = {
61057,
},
["Bottle of Peaked Dalaran Red"] = {
61063,
},
["Create Glass of Peaked Dalaran Red"] = {
61064,
},
["Cask of Peaked Dalaran Red"] = {
61067,
},
["Putrid Punt"] = {
61080,
},
["Spirits of the Damned"] = {
61082,
126420,
},
["Arthas 1 Forcecast"] = {
61083,
},
["Summon Dancing Runeblade"] = {
61086,
},
["Zombie Horde"] = {
61088,
61089,
61098,
61099,
},
["Fight Fire"] = {
61093,
},
["Plague Blast"] = {
61095,
73079,
78367,
194425,
},
["Incarnation"] = {
61097,
61108,
117679,
},
["Confirmed Kills"] = {
61100,
},
["Pierced Heart"] = {
61101,
},
["Mechano Kick"] = {
61110,
65071,
133169,
},
["Pierced Heart Dummy"] = {
61113,
},
["Arthas Despawn"] = {
61114,
},
["Belly Flop"] = {
61115,
125384,
130677,
131089,
146450,
146458,
256500,
256502,
},
["Master's Inscription of the Axe"] = {
61117,
},
["Master's Inscription of the Crag"] = {
61118,
},
["Master's Inscription of the Pinnacle"] = {
61119,
},
["Master's Inscription of the Storm"] = {
61120,
},
["Despawn Brann"] = {
61121,
},
["Ingest"] = {
61123,
61124,
},
["Blight Breath"] = {
61125,
},
["Blight Explosion"] = {
61126,
},
["Reported Kills"] = {
61127,
},
["Cultist Hood"] = {
61131,
},
["Punt"] = {
61133,
222476,
223396,
255996,
256624,
257056,
427667,
427669,
427671,
466665,
1214096,
1214120,
1214122,
1218370,
1224287,
1224289,
1235283,
1248683,
1294785,
1294795,
1294796,
1294878,
1302101,
1302102,
},
["Crazed Chop"] = {
61143,
},
["Ember Shower"] = {
61145,
61147,
61149,
61150,
61153,
},
["Summon Airship, Long"] = {
61151,
61152,
},
["Create Strand of the Ancients Mark of Honor (Loser)"] = {
61159,
},
["Create Strand of the Ancients Mark of Honor (WInner)"] = {
61160,
},
["Engulfing Strike"] = {
61162,
},
["Icefang Prep Aura"] = {
61169,
},
["Burning"] = {
61171,
70087,
72839,
86426,
98950,
99029,
113822,
150642,
151794,
152603,
155408,
155441,
155442,
155444,
156604,
160719,
162977,
164331,
164380,
166668,
166670,
170511,
171406,
175594,
184296,
188045,
192433,
196223,
215663,
215706,
215707,
223134,
230966,
231910,
232399,
232573,
232637,
240191,
240262,
241094,
246460,
246462,
251029,
253011,
253012,
254388,
255790,
258303,
258304,
260032,
260048,
266963,
266964,
267053,
273297,
274265,
274593,
279759,
282051,
283960,
284062,
288951,
303867,
305528,
306785,
308614,
309356,
309359,
309363,
314798,
315818,
319047,
319403,
324972,
324973,
324974,
324975,
324976,
324977,
324978,
326783,
331295,
331303,
331310,
334383,
345459,
352590,
352885,
353452,
359643,
372459,
372713,
374971,
377805,
386216,
386437,
389896,
400829,
417857,
421580,
425458,
427637,
427639,
427648,
430019,
435609,
435620,
443528,
453487,
463914,
466676,
472326,
473532,
474115,
1226048,
1233307,
1233354,
1233382,
1262897,
1289372,
1295740,
1295742,
1305306,
},
["Extinguish Fire"] = {
61172,
78369,
115882,
119443,
},
["Extinguish Fire Attempt"] = {
61173,
},
["Slide"] = {
61174,
191556,
191557,
214548,
214549,
214550,
229142,
229144,
229148,
230040,
230041,
230042,
230043,
283275,
360866,
360868,
},
["Bomber Killed"] = {
61176,
},
["Periodic Proto-Landing Z"] = {
61179,
},
["Begin Approach Z"] = {
61180,
},
["Blight Overload"] = {
61181,
},
["Repulsion"] = {
61182,
206860,
214022,
216682,
217808,
439527,
},
["Burst of Speed - Permanent"] = {
61183,
},
["Frozen Bite"] = {
61185,
61186,
},
["Stun (Permanent)"] = {
61204,
74653,
157416,
},
["Cooldown: Creature Special 1 (7s)"] = {
61207,
},
["Fjorn's Anvil - Quest Invisibility 3"] = {
61208,
},
["Fjorn's Anvil - See Quest Invisibility 3"] = {
61209,
},
["Align Disk Aggro"] = {
61210,
},
["Ice Shriek"] = {
61211,
61881,
},
["Complete Strand of the Ancients Daily Quest"] = {
61213,
},
["Snorri Casts - See Quest Invisibility 3"] = {
61218,
},
["Snorri See Invis Delay"] = {
61226,
},
["Armored Snowy Gryphon"] = {
61229,
},
["Armored Blue Wind Rider"] = {
61230,
},
["Portal Opened Visual"] = {
61236,
},
["Summon Wyrmrest Skytalon"] = {
61240,
},
["Wyrmrest Skytalon Ride Periodic"] = {
61244,
},
["Wyrmrest Skytalon Ride"] = {
61245,
},
["Intravenous Healing Potion"] = {
61247,
61263,
},
["Power of Tenebron"] = {
61248,
},
["Strangulate Cooldown Reduction"] = {
61250,
},
["Power of Vesperon"] = {
61251,
},
["Maim Damage"] = {
61252,
},
["In a Bomber"] = {
61253,
},
["Will of Sartharion"] = {
61254,
},
["Trap Cooldown Reduction"] = {
61255,
},
["Increased Focus Regeneration"] = {
61256,
},
["Runic Power Back on Snare/Root"] = {
61257,
},
["Runic Return"] = {
61258,
},
["Quest Credit to Player - War Machine"] = {
61259,
},
["Intravenous Health Regeneration"] = {
61267,
},
["War Machine Explodes Sequence"] = {
61270,
},
["Arcanum of the Savage Gladiator"] = {
61271,
},
["Highlord's Nemesis"] = {
61280,
},
["Flight Orders"] = {
61281,
},
["Mission Complete"] = {
61282,
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192689,
192692,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
193689,
198172,
200877,
200968,
201168,
201170,
201281,
202733,
203855,
204549,
204553,
},
["World Generic Dismount/Cancel Shapeshift"] = {
61286,
105381,
},
["Scriptcast Drake-Summon"] = {
61287,
},
["Borrowed Broom"] = {
61289,
},
["[DND] Has a Borrowed Broom"] = {
61292,
},
["Green Proto-Drake"] = {
61294,
},
["[DND] Dalaran Intellect"] = {
61296,
},
["NPC Cloak"] = {
61297,
68604,
},
["Uncloak"] = {
61298,
68608,
},
["Global Cooldown"] = {
61304,
337502,
},
["Kirin Tor Commendation Badge"] = {
61306,
},
["Wyrmrest Commendation Badge"] = {
61308,
},
["Argent Crusade Commendation Badge"] = {
61311,
},
["Ebon Blade Commendation Badge"] = {
61312,
420223,
},
["Emergency Rocket Loader"] = {
61313,
},
["Quest Credit 8346"] = {
61314,
},
["Increased Lava Burst Strike"] = {
61318,
},
["Jokkum Scriptcast"] = {
61319,
},
["Generic Quest Invisibility Detection 1 ON TARGET"] = {
61320,
},
["Item - Holy Shock Increased Healing"] = {
61322,
},
["Shield of the Righteous Damage"] = {
61323,
},
["Increased Lava Burst"] = {
61325,
},
["Forcecast Brann Phase Removal"] = {
61327,
},
["Combat Potency"] = {
61329,
},
["Gigantic Helm Sparkle"] = {
61333,
},
["Extra Large Helm Sparkle"] = {
61334,
},
["Disenchant Visual"] = {
61335,
88962,
},
["Frenzyheart Brew"] = {
61340,
},
["Inside Cloak Dome 2 (DND)"] = {
61342,
},
["Dominate"] = {
61343,
133774,
351758,
387606,
395102,
396275,
},
["Dominated"] = {
61344,
165225,
165230,
248597,
278985,
280840,
338300,
360371,
360659,
361333,
364481,
364577,
364912,
470350,
470814,
},
["Forcecast World Phase 2"] = {
61347,
},
["Tickbird Hatchling"] = {
61348,
},
["White Tickbird Hatchling"] = {
61349,
},
["Proto-Drake Whelp"] = {
61350,
},
["Cobra Hatchling"] = {
61351,
},
["Sometimes Heal on Your Crits"] = {
61356,
},
["Pengu"] = {
61357,
},
["Infra-green Vision, Visual Only (DND)"] = {
61358,
},
["Lightning Teleport"] = {
61361,
},
["Create Everfrost Chip"] = {
61363,
},
["[DND] Smoke Trail"] = {
61364,
},
["Infra-green Turbine (DND)"] = {
61366,
},
["Waiting for Airship, Visual"] = {
61372,
},
["Bomber Granted (DND)"] = {
61373,
},
["Waiting for Airship, Horde, Self (DND)"] = {
61377,
},
["[DND] Dalaran - Book_Dwarf_01 Visual"] = {
61378,
},
["Charged Smash"] = {
61380,
209495,
224570,
297254,
297256,
297430,
400777,
405825,
408403,
},
["Ice Missile State"] = {
61392,
},
["See Hodir's Spear Primer"] = {
61395,
},
["[DND] Dalaran - Book Return"] = {
61397,
},
["Wear Winter Veil Hat, Green (DND)"] = {
61398,
},
["Wear Winter Veil Hat, Red (DND)"] = {
61399,
},
["Wear Winter Veil Hat, Red, Self (DND)"] = {
61400,
},
["Wear Winter Veil Hat, Green, Self (DND)"] = {
61401,
},
["[DND] Dalaran - Book_Human_01 Visual"] = {
61403,
},
["[DND] Dalaran - Book_Human_03 Visual"] = {
61404,
},
["[DND] Dalaran - Book_Human_04 Visual"] = {
61405,
},
["[DND] Dalaran - Book_Troll_02 Visual"] = {
61406,
},
["Teach Ability"] = {
61414,
},
["Cascade of Ebon Petals"] = {
61415,
},
["Kill Watchers"] = {
61416,
},
["Portal Effect: The Purple Parlor"] = {
61419,
134619,
},
["Portal Effect: The Violet Citadel"] = {
61420,
},
["Smelting"] = {
61422,
88424,
312692,
332413,
1253079,
},
["Mammoth Ride"] = {
61423,
},
["Traveler's Tundra Mammoth"] = {
61424,
61425,
61447,
},
["Infinite Spirit"] = {
61426,
},
["Infinite Speed"] = {
61427,
},
["Infinite Power"] = {
61428,
139189,
342370,
1232454,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1252790,
1257586,
},
["[DND] Dalaran - Pet Despawn"] = {
61430,
},
["[DND] Dalaran - No Pets Aura"] = {
61431,
},
["[DND] Dalaran - Pet Despawn Delay Aura"] = {
61432,
},
["Nass Heartbeat"] = {
61438,
},
["Ask Hakmud To Leave"] = {
61440,
},
["Ask Gnimo To Leave"] = {
61441,
},
["Ask Drix To Leave"] = {
61449,
},
["Ask Mojodishu To Leave"] = {
61450,
},
["Zombie Dies"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["Kirin Tor Familiar"] = {
61457,
61472,
61478,
61479,
61486,
},
["Saurfang Slow Down (DND)"] = {
61458,
},
["Grand Black War Mammoth"] = {
61465,
61466,
61467,
},
["Diamond-cut Refractor Scope"] = {
61468,
61471,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Increased Frost Resist 20"] = {
61477,
},
["Tatjana Dummy"] = {
61484,
},
["Tirion's Gambit Event Credit"] = {
61487,
},
["Copy of Access Control Console"] = {
61488,
},
["Drakuru Despawn Blightblood"] = {
61492,
},
["[DND] First Aid"] = {
61493,
94355,
},
["I'm a Turret (DND)"] = {
61497,
},
["I'm a Shield (DND)"] = {
61498,
},
["I'm a Launcher (DND)"] = {
61499,
},
["Turbo Vehicle (DND)"] = {
61511,
},
["Jettison Passenger (DND)"] = {
61523,
},
["Teleport the Stalker"] = {
61524,
61537,
},
["Summon Budd PET"] = {
61544,
},
["Force Cast Budd PET Summon"] = {
61545,
},
["Wrench Strike"] = {
61552,
},
["Wing Smash"] = {
61554,
},
["Crystalline Tangler"] = {
61555,
},
["Tangle"] = {
61556,
},
["Summon Crystalline Tangler"] = {
61564,
},
["Spirits of the Lost"] = {
61571,
},
["Banner of the Alliance"] = {
61573,
},
["Banner of the Horde"] = {
61574,
},
["Furyhammer"] = {
61575,
61576,
},
["Lightning Marker Visual"] = {
61585,
},
["Lightning Marker Visual Effect"] = {
61586,
},
["Living Plague"] = {
61587,
},
["Blazing Harpoon"] = {
61588,
},
["Foul Plague"] = {
61589,
},
["Demonic Soul"] = {
61595,
449614,
449801,
449811,
450510,
1239715,
},
["[DND] Throw Axe"] = {
61602,
},
["Harry's Bomber"] = {
61604,
61605,
},
["Mark of Blood"] = {
61606,
61607,
206940,
206945,
224044,
224057,
253553,
305822,
1284503,
1284505,
1284506,
},
["Clear Twilight Torment"] = {
61608,
},
["Vicious Viper"] = {
61609,
},
["On the Other Side"] = {
61611,
},
["Summon Your Corpse"] = {
61612,
},
["Gan'jo Ressurection"] = {
61613,
},
["Summon Tabitha"] = {
61615,
},
["Summon Backbiter"] = {
61616,
},
["Warm Glow"] = {
61617,
},
["Tentacles"] = {
61618,
61619,
},
["Bleeding Heart"] = {
61620,
},
["Arthas 2"] = {
61622,
},
["Arthas 3"] = {
61625,
},
["Arthas 2 Forcecast"] = {
61626,
},
["Arthas 3 Forcecast"] = {
61627,
},
["Synch Ship with Turret"] = {
61629,
},
["Increased Spell Power 26"] = {
61633,
},
["Teleport To Zone In"] = {
61637,
},
["Loaner Vehicle Speed"] = {
61646,
},
["[DND] Shoot Bow"] = {
61647,
},
["Aspect of the Chameleon"] = {
61648,
210757,
},
["[DND] Dalaran Well Teleport Aura"] = {
61652,
},
["Despawn Rift"] = {
61665,
},
["Crusader's Glory"] = {
61671,
},
["Z Check"] = {
61678,
},
["Great Stamina"] = {
61688,
},
["Enraging Stare"] = {
61695,
},
["Swipe Noblegarden Egg"] = {
61699,
},
["Honor Points +150"] = {
61700,
},
["Sneaky Walk"] = {
61704,
},
["Summon Noblegarden Bunny Waypoint"] = {
61706,
},
["Malmortis Heartbeat"] = {
61707,
},
["Summon Noblegarden Bunny"] = {
61708,
},
["Summon Noblegarden Bunny Aura"] = {
61709,
},
["Summon Noblegarden Bunny Visual"] = {
61710,
},
["Summon Noblegarden Bunny Controller"] = {
61712,
},
["Summon Noblegarden Bunny Shimmer"] = {
61713,
},
["Rabbit Costume"] = {
61716,
},
["Blossoming Branch"] = {
61717,
},
["Lay Noblegarden Egg"] = {
61718,
},
["Noblegarden Lay Noblegarden Egg Aura"] = {
61719,
},
["Recent Meditation"] = {
61720,
},
["Nature Portal State"] = {
61722,
},
["Spring Rabbit Periodic"] = {
61723,
},
["Spring Rabbit Jump"] = {
61724,
},
["Spring Rabbit"] = {
61725,
},
["Spring Rabbit Wander"] = {
61726,
},
["Summon Baby Bunny"] = {
61727,
},
["Spring Rabbit In Love"] = {
61728,
},
["Threat Proc"] = {
61732,
61733,
94466,
94467,
},
["Noblegarden Bunny"] = {
61734,
227113,
},
["Disillusioned"] = {
61735,
},
["Summon Baby Bunny Flowers"] = {
61736,
},
["Illidan Kill Credit"] = {
61748,
},
["Illidan Kill Credit Master"] = {
61752,
},
["Jump Get Master's Loc"] = {
61753,
},
["Create Dream Shard"] = {
61755,
},
["Beckon Turkey"] = {
61767,
},
["Turkey Starts to Burn"] = {
61768,
},
["Turkey Burns Up"] = {
61769,
},
["Summon Plump Turkey Bunny"] = {
61771,
},
["Summon Plump Turkey Bunny Aura"] = {
61772,
},
["Plump Turkey"] = {
61773,
},
["Judgment Range Increase"] = {
61776,
},
["Scything Talons"] = {
61778,
},
["Revenge for the Vargul: Challenge Issued Kill Credit"] = {
61779,
},
["Turkey Feathers"] = {
61781,
},
["Feast On Turkey"] = {
61784,
},
["Feast On Cranberries"] = {
61785,
},
["Feast On Sweet Potatoes"] = {
61786,
},
["Feast On Pie"] = {
61787,
},
["Feast On Stuffing"] = {
61788,
},
["Pass A Serving"] = {
61789,
},
["Skadi Teleport"] = {
61790,
},
["Cranberry Server"] = {
61793,
},
["Pie Server"] = {
61794,
},
["Stuffing Server"] = {
61795,
},
["Turkey Server"] = {
61796,
},
["Sweet Potatoes Server"] = {
61797,
},
["Can Eat - Cranberries"] = {
61798,
},
["Can Eat - Pie"] = {
61799,
},
["Can Eat - Stuffing"] = {
61800,
},
["Can Eat - Turkey"] = {
61801,
},
["Can Eat - Sweet Potatoes"] = {
61802,
},
["PBTable onSpawn"] = {
61803,
},
["A Serving of Cranberries"] = {
61804,
61833,
},
["A Serving of Pie"] = {
61805,
61838,
},
["A Serving of Stuffing"] = {
61806,
61836,
},
["A Serving of Turkey"] = {
61807,
61835,
},
["A Serving of Sweet Potatoes"] = {
61808,
61837,
},
["Egg Rush!"] = {
61810,
},
["Chilly"] = {
61811,
154662,
},
["Dozing Aura Delay"] = {
61812,
},
["Stuffed With Turkey"] = {
61813,
},
["Dozing"] = {
61814,
},
["Sprung!"] = {
61815,
},
["My Bad"] = {
61817,
},
["Manabonked!"] = {
61819,
61834,
},
["Brightly Colored Egg"] = {
61820,
1216789,
},
["On Plate - Cranberries, Throw Visual"] = {
61821,
},
["On Plate - Turkey, Throw Visual"] = {
61822,
},
["On Plate - Stuffing, Throw Visual"] = {
61823,
},
["On Plate - Sweet Potatoes, Throw Visual"] = {
61824,
},
["On Plate - Pie, Throw Visual"] = {
61825,
},
["On Plate - Eat Visual"] = {
61826,
},
["Rifle the Bodies: Create Magehunter Personal Effects Cover"] = {
61832,
},
["Cranberry Helpings"] = {
61841,
},
["Turkey Helpings"] = {
61842,
},
["Stuffing Helpings"] = {
61843,
},
["Sweet Potato Helpings"] = {
61844,
},
["Pie Helpings"] = {
61845,
},
["The Spirit of Sharing"] = {
61849,
},
["Pet Sit"] = {
61853,
61854,
},
["Baby Blizzard Bear"] = {
61855,
},
["Red Ribbon Pet Leash"] = {
61856,
},
["Apollo's Leash"] = {
61857,
},
["Arena 1 Resil"] = {
61860,
61861,
},
["Shoot Air Rifle"] = {
61862,
61866,
61880,
65577,
67532,
67533,
},
["Achievement Check"] = {
61863,
72706,
72830,
72888,
94756,
99763,
101091,
124356,
124979,
125625,
125724,
134232,
139051,
139264,
148305,
178604,
356231,
389036,
392312,
451880,
1233487,
1276226,
1280939,
},
["Flaming Ball"] = {
61864,
61865,
62697,
66878,
},
["[PH] Squirt Gun"] = {
61868,
},
["Drenched"] = {
61870,
107801,
228013,
228209,
231770,
241511,
1282404,
1307352,
},
["Defend the Tree!: Summon Shade of Shadumbra"] = {
61872,
},
["Spring Fling"] = {
61875,
},
["Lightning Tendrils"] = {
61883,
61884,
61886,
61887,
63485,
63486,
76366,
76855,
},
["Twilight Residue"] = {
61885,
},
["Overwhelming Power"] = {
61888,
64637,
90551,
136913,
137553,
189540,
189541,
201464,
211836,
211848,
211851,
211856,
211857,
211858,
211859,
211860,
211865,
211866,
211868,
211869,
211934,
245404,
266180,
271705,
271711,
314826,
353242,
389011,
425017,
425018,
425022,
462813,
1228502,
1228506,
1228510,
1270330,
},
["Meltdown"] = {
61889,
68392,
98646,
98649,
136479,
277986,
352589,
363408,
363955,
364035,
364038,
365324,
365325,
366309,
366312,
419184,
419185,
419326,
423480,
423482,
431131,
1217954,
1217964,
},
["High Voltage"] = {
61890,
61892,
63498,
63525,
63526,
260890,
338131,
378257,
378258,
461248,
461524,
461525,
1220977,
1220979,
1220985,
},
["Spirit Particles (green - Base)"] = {
61894,
},
["Soft-Shelled Clam"] = {
61898,
},
["Force Reaction 1"] = {
61899,
88235,
229930,
},
["Fusion Punch"] = {
61903,
63493,
},
["Random Aggro Periodic (5 sec)"] = {
61906,
},
["Random Aggro Effect"] = {
61907,
},
["Random Aggro Periodic (10 sec)"] = {
61910,
},
["On Plate - Cranberries, Throw Visual, Bounce"] = {
61925,
},
["On Plate - Pie, Throw Visual, Bounce"] = {
61926,
},
["On Plate - Stuffing, Throw Visual, Bounce"] = {
61927,
},
["On Plate - Turkey, Throw Visual, Bounce"] = {
61928,
},
["On Plate - Sweet Potatoes, Throw Visual, Bounce"] = {
61929,
},
["Turkey Vision"] = {
61931,
},
["Lightning Channel Pre-fight Visual"] = {
61942,
},
["Flash Freeze Summon"] = {
61970,
61989,
},
["Permanent Feign Death (Drowned + Stunned)"] = {
61971,
},
["Use Cornucopia"] = {
61972,
},
["Rune of Power"] = {
61973,
61974,
61975,
63513,
64320,
116011,
116014,
162112,
162113,
163299,
163301,
178775,
178776,
183158,
230249,
342130,
342172,
},
["isDead Check"] = {
61976,
},
["Elegant Dress"] = {
61980,
403604,
},
["Asteroid"] = {
61984,
61985,
},
["Little Fawn"] = {
61991,
},
["Improved Corruption and Immolate (Updated)"] = {
61992,
},
["Improved Blink"] = {
61995,
1244340,
},
["Blue Dragonhawk"] = {
61996,
},
["Red Dragonhawk"] = {
61997,
},
["Raise Ally"] = {
61999,
461621,
},
["Stinker Periodic"] = {
62000,
},
["Stinker Passive"] = {
62001,
},
["Stinker in Love"] = {
62002,
},
["Black Hole Spawn Visual"] = {
62003,
},
["Stinker Broken Heart"] = {
62004,
},
["Turkey Caller"] = {
62012,
},
["Cosmetic - Heartbroken"] = {
62013,
},
["Turkey Tracker"] = {
62014,
},
["[PH] Kill Counter Visual"] = {
62015,
},
["Charge Orb"] = {
62016,
},
["Rune of Summoning"] = {
62019,
62020,
62273,
215189,
236460,
236461,
236468,
236469,
236705,
},
["[PH] Kill Counter Visual Max"] = {
62021,
},
["Breathe Deep"] = {
62022,
282499,
290289,
},
["Crack Knuckles"] = {
62023,
},
["Stretch"] = {
62024,
},
["Test of Strength 4"] = {
62025,
},
["Test of Strength Building"] = {
62026,
},
["Test of Strength Channel"] = {
62027,
},
["Test of Strength End Prerequisite"] = {
62028,
},
["Filled Lungs!"] = {
62029,
},
["Petrifying Breath"] = {
62030,
63980,
80942,
164913,
164914,
164949,
164950,
173175,
173176,
176470,
176473,
192269,
192270,
216065,
325030,
325031,
452926,
},
["Knuckles Cracked!"] = {
62031,
},
["Stretched Out"] = {
62032,
},
["Biting Cold"] = {
62038,
62039,
62188,
136917,
136991,
136992,
137579,
137580,
166057,
334678,
356666,
356667,
356668,
377056,
413330,
413331,
},
["Tiny Green Ragdoll"] = {
62040,
},
["Holiday - Noblegarden Summon Noblegarden Egg Achievement"] = {
62041,
},
["Midsummer - Ahune - DIES, Achievement"] = {
62043,
},
["Pumpkin Pie"] = {
62044,
66036,
},
["Slow-Roasted Turkey"] = {
62045,
66037,
},
["Create Whole Turkey"] = {
62047,
},
["Illidari Doomhawk"] = {
62048,
},
["Cranberry Chutney"] = {
62049,
66035,
},
["Spice Bread Stuffing"] = {
62050,
66038,
},
["Candied Sweet Potato"] = {
62051,
66034,
},
["Lightning Elemental Passive"] = {
62052,
63492,
},
["Brittle Skin"] = {
62055,
},
["Stone Grip"] = {
62056,
62166,
63981,
63985,
64290,
64292,
84593,
},
["Runic Smash"] = {
62057,
62058,
62465,
},
["Holiday Mount Aura"] = {
62059,
},
["Festive Holiday Mount"] = {
62061,
},
["Brewfestive Holiday Mount"] = {
62062,
},
["Tower Control"] = {
62064,
},
["Summon Faithful Mule"] = {
62067,
},
["Scare the Guano Out of Them!: Cast Spell 1 On Target's Master"] = {
62068,
},
["Test of Strength Result Anim"] = {
62072,
},
["Test of Strength Firework, small"] = {
62074,
},
["Test of Strength Firework, medium"] = {
62075,
},
["Pack Mule"] = {
62076,
255379,
371978,
},
["Test of Strength Firework, large"] = {
62077,
},
["Frenzied Cyclone Bracers"] = {
62081,
},
["Bunny Firework Aura, large"] = {
62082,
},
["Bunny Firework Aura, medium"] = {
62083,
},
["Bunny Firework Aura, small"] = {
62084,
},
["Test Of Strength"] = {
62085,
},
["Test of Strength, Channel Firework, large"] = {
62086,
},
["Infiltrator's Guile"] = {
62088,
},
["Shiny Shoes"] = {
62089,
},
["Create Blessed Herb Bundle"] = {
62090,
},
["Blessed Herb Bundle"] = {
62092,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 1"] = {
62094,
},
["Oracle Splash"] = {
62103,
},
["To'kini's Blowgun"] = {
62105,
},
["Tails Up: Summon Female Frost Leopard"] = {
62108,
},
["Tails Up: Aura"] = {
62109,
},
["Tails Up: Gender Master"] = {
62110,
},
["Sweet Surprise"] = {
62112,
},
["Force Foul Bear Carcass Sample"] = {
62113,
},
["Flow of Knowledge"] = {
62114,
},
["Strength of the Titans"] = {
62115,
},
["Tails Up: Summon Female Icepaw Bear"] = {
62116,
},
["Tails Up: Force Leopard Summon"] = {
62117,
},
["Tails Up: Force Bear Summon"] = {
62118,
},
["Hand of Reckoning"] = {
62124,
210487,
221710,
247956,
420095,
},
["Blow Horn of Elemental Fury"] = {
62125,
},
["Force Cast Horn of Elemental Fury"] = {
62128,
},
["Stars"] = {
62134,
},
["Teleport to Inside Violet Hold"] = {
62138,
62139,
},
["Captive Animal: Force Cast from Cage"] = {
62141,
},
["Unlocking Animal Cage"] = {
62143,
},
["Captive Animal: Dummy from Player"] = {
62144,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 2"] = {
62145,
},
["Unflinching Valor"] = {
62146,
},
["Icy Touch Defense Increase"] = {
62147,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 3"] = {
62149,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 1"] = {
62150,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 2"] = {
62151,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 3"] = {
62152,
},
["Coaxing the Spirits: Taldan's spirit 1"] = {
62153,
},
["Coaxing the Spirits: Taldan's spirit 2"] = {
62154,
},
["Coaxing the Spirits: Taldan's spirit 3"] = {
62155,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 1"] = {
62156,
},
["Stoneskin Gargoyle"] = {
62157,
333118,
},
["Rune of the Stoneskin Gargoyle"] = {
62158,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 2"] = {
62159,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 3"] = {
62160,
},
["Three Hammers to Break: Villain Aura"] = {
62164,
},
["Taxi to Venomspite Validate"] = {
62167,
},
["Purple New Instance Portal State"] = {
62170,
},
["[DND] Darkmoon Cannon Target Area Aura A"] = {
62171,
},
["Just Shot From Cannon!"] = {
62172,
},
["Bullseye!"] = {
62173,
},
["[DND] Darkmoon Cannon Target Area Aura B"] = {
62174,
},
["Great Shot!"] = {
62175,
},
["Windripper Boots"] = {
62176,
},
["Windripper Leggings"] = {
62177,
},
["Darkmoon Cannon Target Area Aura C"] = {
62178,
},
["Poor Shot!"] = {
62179,
},
["[DND] Landing Result!"] = {
62180,
},
["Spring Tuxedo"] = {
62181,
},
["Activate Lightning Orb Periodic"] = {
62184,
},
["Black Hole Trigger"] = {
62185,
1290069,
},
["Lightning Orb Charged"] = {
62186,
},
["Touchdown!"] = {
62187,
},
["Summon Black Hole"] = {
62189,
},
["Call Down the Thunder: Spirit Passenger Aura"] = {
62191,
},
["Cosmetic - Ribbon Trail State Visual"] = {
62192,
101511,
105561,
110643,
120522,
},
["Call Down the Thunder: Spirit Channel"] = {
62193,
},
["Call Down the Thunder: Spirit Explosion"] = {
62194,
},
["Call Down the Thunder: Vortex Bunny Whirlwind"] = {
62197,
},
["Titanium Plating"] = {
62201,
62202,
},
["Unstable Sun Beam"] = {
62207,
62211,
62216,
62221,
62243,
62449,
62450,
62866,
62868,
62921,
64088,
},
["Photosynthesis"] = {
62209,
274902,
278185,
278186,
278188,
},
["Mirror Name"] = {
62214,
143241,
143242,
283706,
378145,
389246,
},
["Mana Surges"] = {
62215,
},
["Clear Arc Lightning"] = {
62222,
},
["Bunny Firework Aura, controller"] = {
62223,
},
["Vortex Tether"] = {
62232,
},
["Unstable Lightning Blast"] = {
62238,
},
["Brightleaf Flux"] = {
62239,
62251,
62252,
62262,
},
["Solar Flare"] = {
62240,
62920,
64087,
165287,
165288,
1253367,
1254329,
1254330,
1254332,
1281876,
},
["Paralytic Field"] = {
62241,
63540,
},
["Icy Prism"] = {
62242,
},
["Cannonball!"] = {
62244,
},
["Brightleaf Flux CD"] = {
62255,
},
["Titanguard"] = {
62257,
},
["Cooldown: Creature Special 1 (2s)"] = {
62258,
},
["Brightleaf Flux CD 2"] = {
62260,
},
["[DND] Tonk Target Tracker"] = {
62264,
},
["Tonk Target Tracker"] = {
62265,
},
["Trigger 3 Adds"] = {
62266,
},
["Rune of Death"] = {
62269,
63490,
},
["Unbreakable Healing Amplifiers"] = {
62271,
},
["Raelorasz' Spark"] = {
62272,
},
["Shield of Runes"] = {
62274,
62277,
63489,
63967,
},
["Iron Roots"] = {
62275,
62282,
62283,
62438,
62439,
62861,
62862,
62929,
62930,
63598,
64229,
},
["Sheath of Lightning"] = {
62276,
},
["Lightning Orb Charger"] = {
62278,
},
["Tonk Target Participant"] = {
62280,
},
["Target Self Destruct"] = {
62281,
},
["Iron Roos"] = {
62284,
},
["Thorn Swarm"] = {
62285,
62931,
63239,
63552,
64060,
64071,
64072,
64073,
},
["Tar"] = {
62286,
62287,
111731,
111732,
111733,
111734,
111735,
115613,
377695,
377703,
},
["Tar Passive"] = {
62288,
},
["Call Down the Thunder: Spirit Channel Effect"] = {
62291,
},
["Cosmic Smash"] = {
62293,
62295,
62301,
62304,
62311,
64596,
64597,
64598,
252630,
252634,
366689,
},
["Spotlight (Red)"] = {
62296,
},
["Hodir's Fury"] = {
62297,
62533,
},
["Dummy Attack"] = {
62298,
},
["Speed Boost"] = {
62299,
66720,
80794,
87851,
91381,
91387,
98332,
218778,
283309,
348518,
361593,
370445,
421807,
422826,
464478,
466291,
466427,
1258763,
},
["Cosmic Smash Visual State"] = {
62300,
},
["Ride Vehicle (Scales w/ Gear)"] = {
62309,
62455,
65030,
65031,
},
["Call Down the Thunder: Vortex Beam"] = {
62313,
},
["Cosmetic - Abolish Magic (visual only)"] = {
62314,
},
["Barbed Shot"] = {
62318,
217200,
246152,
284228,
284253,
284254,
284255,
284257,
284258,
325234,
420474,
1282660,
1302769,
},
["Aura of Celerity"] = {
62320,
221741,
221744,
},
["Runic Shield"] = {
62321,
62529,
227594,
227595,
227596,
227597,
227598,
346057,
346097,
},
["Runic Strike"] = {
62322,
},
["Hookshot"] = {
62323,
355179,
355282,
355283,
472490,
},
["Low Blow"] = {
62326,
},
["Runic Lightning"] = {
62327,
62445,
199770,
199823,
},
["Runic Mending"] = {
62328,
62446,
},
["Shield Smash"] = {
62332,
62420,
151010,
155575,
158658,
203360,
204041,
204311,
204312,
204313,
204319,
241774,
345109,
345188,
345189,
1217857,
},
["Hookshot Aura"] = {
62336,
},
["Petrified Bark"] = {
62337,
62379,
62933,
164713,
},
["Runic Barrier"] = {
62338,
280010,
280132,
287976,
287978,
},
["Passenger Loaded"] = {
62340,
},
["Sonic Spear"] = {
62342,
80555,
},
["Fists of Stone"] = {
62344,
162348,
162349,
456438,
},
["Steam Rush"] = {
62346,
62355,
64871,
64872,
67797,
67798,
160194,
160195,
183923,
248783,
},
["Black Hole Target Visual"] = {
62348,
},
["Worg Tartare"] = {
62350,
},
["Broken Bones"] = {
62354,
62356,
149537,
157354,
},
["Molten"] = {
62373,
62530,
62531,
252713,
1239191,
},
["Pursued"] = {
62374,
},
["Battering Ram"] = {
62376,
156643,
156646,
394312,
394313,
},
["Puppet Strings 1"] = {
62377,
},
["Puppet Strings 2"] = {
62378,
},
["Brittle"] = {
62382,
119858,
187714,
187716,
187793,
192517,
201523,
214964,
236422,
270063,
374504,
374557,
386744,
386746,
386749,
386752,
396379,
396380,
436578,
436580,
436581,
436582,
462734,
1244248,
1249705,
},
["Greater Inscription of the Gladiator"] = {
62384,
},
["Brightleaf's Essence"] = {
62385,
62968,
65585,
65761,
},
["Stonebark's Essence"] = {
62386,
65590,
},
["Ironbranch's Essence"] = {
62387,
62713,
65586,
},
["Teleport Range"] = {
62388,
},
["Summon Lightning Orb"] = {
62391,
267356,
},
["Lightning Destruction"] = {
62392,
62393,
},
["Flame Vents"] = {
62396,
63847,
144464,
148828,
148875,
167706,
173612,
173615,
177291,
179898,
191288,
280113,
460903,
460904,
460916,
},
["Aura of Celerity Visual"] = {
62398,
},
["Overload Circuit"] = {
62399,
},
["Missile Barrage"] = {
62400,
62401,
77477,
224018,
276997,
276998,
276999,
277000,
284175,
303156,
1253007,
1253008,
1253009,
1253010,
},
["Searing Flame"] = {
62402,
76246,
76247,
77840,
77966,
77974,
77982,
78384,
78385,
262405,
455875,
},
["Explosive Decoy 2.0"] = {
62405,
},
["Ethereal Oil"] = {
62408,
62409,
},
["Elixir of Water Walking"] = {
62410,
},
["Fan the Flames"] = {
62412,
102522,
178456,
383845,
383846,
426950,
429617,
444318,
},
["Purge the Spark Plugs"] = {
62416,
},
["Adjust the Gears"] = {
62419,
},
["Purge the Spark Plugs!"] = {
62422,
},
["Fan the Flames!"] = {
62423,
},
["Change the Gears!"] = {
62424,
},
["Transfer Pressure to the Weapon Systems"] = {
62425,
},
["Transfer Pressure to the Wheels"] = {
62426,
},
["Loaded into Catapult"] = {
62427,
},
["Load into Catapult"] = {
62428,
64414,
},
["Absorb Fire"] = {
62430,
76068,
81196,
},
["Start the Engine"] = {
62432,
62472,
},
["Demolisher Engineering Guide"] = {
62433,
},
["Exit Help Mode"] = {
62434,
},
["Engine Efficiency"] = {
62435,
},
["Strengthened Iron Roots"] = {
62440,
63601,
},
["Earthen Leg Armor"] = {
62447,
62448,
},
["Create Frosty's Collar"] = {
62456,
},
["Ice Shards"] = {
62457,
65370,
69425,
92203,
93527,
93532,
93535,
93542,
93543,
198544,
336591,
336593,
336600,
336603,
336879,
336880,
336881,
},
["Bonus Runic Power"] = {
62458,
},
["Chains of Ice Runic Power"] = {
62459,
},
["Snowdrift"] = {
62463,
389794,
389823,
389831,
390171,
398721,
398722,
398734,
398735,
398736,
398737,
398738,
398739,
433364,
433365,
433373,
433374,
433375,
433376,
433377,
433378,
1234314,
1235841,
1266178,
1266193,
},
["Safe Area"] = {
62464,
65705,
88350,
},
["Drained of Power"] = {
62467,
},
["Deafening Thunder"] = {
62470,
},
["Increased Speed"] = {
62471,
},
["Reload Ammo"] = {
62473,
},
["Systems Shutdown"] = {
62475,
},
["Frozen Blows"] = {
62478,
62867,
63511,
63512,
64544,
64545,
},
["Grab Crate"] = {
62479,
62482,
67387,
183458,
},
["Grenades"] = {
62480,
62481,
},
["Stonebark's Essence Channel"] = {
62483,
65589,
},
["Ironbranch's Essence Channel"] = {
62484,
65588,
},
["Brightleaf's Essence Channel"] = {
62485,
65587,
},
["Throw Grenade"] = {
62486,
62487,
108298,
114152,
131414,
131415,
156294,
156655,
174530,
181987,
197699,
197706,
255011,
255248,
},
["Activate Construct"] = {
62488,
63850,
},
["Blue Pyrite"] = {
62489,
68605,
},
["Hurl Pyrite Barrel"] = {
62490,
},
["Teldrassil Sproutling"] = {
62491,
62498,
62499,
62504,
},
["Shock Grenade"] = {
62492,
62645,
244722,
244729,
244737,
},
["Liquid Pyrite"] = {
62494,
62496,
},
["Grabbable"] = {
62495,
},
["Final Flame Quest Complete"] = {
62497,
},
["sdfds"] = {
62500,
},
["Shatter Chest"] = {
62501,
62502,
65272,
},
["Mount Harpoon"] = {
62503,
},
["Harpoon Shot"] = {
62505,
62509,
63524,
63657,
63658,
63659,
},
["Bottle of Wildfire"] = {
62506,
},
["Touch of Dominion"] = {
62507,
62565,
},
["Dun Morogh Cub"] = {
62508,
},
["Tirisfal Batling"] = {
62510,
62545,
62547,
},
["Of Their Own Design: Bathran's Corpse Fire"] = {
62511,
},
["Force Moonstalker Hair"] = {
62512,
},
["Durotar Scorpion"] = {
62513,
62679,
},
["Alarming Clockbot"] = {
62514,
},
["Force Moonstalker Hair Dummy"] = {
62515,
},
["Elwynn Lamb"] = {
62516,
62703,
62704,
},
["Elune's Presence"] = {
62517,
},
["Elune's Presence Dummy"] = {
62518,
},
["Attuned to Nature"] = {
62519,
210590,
},
["Attuned to Nature 25 Dose Reduction"] = {
62521,
},
["Attuned to Nature 2 Dose Reduction"] = {
62524,
},
["Attuned to Nature 10 Dose Reduction"] = {
62525,
},
["Touch of Eonar"] = {
62528,
62892,
},
["Conservator's Grip"] = {
62532,
},
["Harpoon Shot Dummy"] = {
62534,
},
["Frog Kiss"] = {
62536,
},
["Frog Love"] = {
62537,
},
["Healthy Spore Visual"] = {
62538,
},
["Eject Passenger 2"] = {
62539,
64630,
90124,
256485,
},
["Ride Vehicle (Rope)"] = {
62540,
256491,
},
["Potent Pheromones"] = {
62541,
64321,
},
["Mulgore Hatchling"] = {
62542,
62585,
62586,
},
["Thrust"] = {
62544,
64588,
66479,
68505,
130515,
226761,
252751,
269900,
279461,
323390,
325240,
361246,
363135,
414943,
453142,
},
["Maiden of Ashwood Lake Transform"] = {
62550,
445881,
},
["Summon Ashwood Brand"] = {
62554,
},
["Strand Crawler"] = {
62561,
62587,
62588,
},
["Ammen Vale Lashling"] = {
62562,
},
["Enchanted Broom"] = {
62564,
62570,
62571,
384789,
1215346,
1218618,
1230097,
},
["[DND] Scourge Minion Effect"] = {
62567,
},
["Lifebinder's Gift Summon"] = {
62568,
62869,
},
["Lifebinder's Gift"] = {
62572,
64185,
},
["Locked Lance"] = {
62573,
},
["Warts-B-Gone Lip Balm"] = {
62574,
445525,
},
["Shield-Breaker"] = {
62575,
62626,
64342,
64590,
64595,
64686,
65147,
66480,
68504,
},
["Lifebinder's Gift Visual"] = {
62579,
},
["Warts!"] = {
62581,
},
["Healthy Spore Summon - NW"] = {
62582,
},
["Lifebinding Heal"] = {
62584,
},
["Nature's Fury"] = {
62589,
62590,
63570,
63571,
65455,
154058,
179119,
179120,
215099,
219275,
354161,
354163,
364931,
381655,
423719,
1214234,
},
["Creature - Healthy Spore Summon (NE)"] = {
62591,
},
["Creature - Healthy Spore Summon (SE)"] = {
62592,
},
["Creature - Healthy Spore Summon (SW)"] = {
62593,
},
["Stormwind Champion's Pennant"] = {
62594,
62727,
62728,
},
["Stormwind Aspirant's Pennant"] = {
62595,
},
["Stormwind Valiant's Pennant"] = {
62596,
},
["Dryad Spear"] = {
62599,
},
["Lanced!"] = {
62607,
387155,
},
["Argent Squire"] = {
62609,
258663,
},
["Durotar Scorpion Sting"] = {
62610,
},
["Summon Scripted Hippogryph"] = {
62616,
},
["Forcecast Summon Scripted Hippogryph"] = {
62617,
},
["Power Word: Barrier"] = {
62618,
81782,
115725,
146810,
204756,
204760,
},
["Pheromones"] = {
62619,
122835,
123092,
123100,
123109,
123118,
123808,
128573,
129815,
129817,
130662,
357145,
357149,
},
["TAR Pedestal - Trainer, Death Knight"] = {
62621,
},
["TAR Pedestal - Runeforge"] = {
62622,
},
["Sunbeam"] = {
62623,
62872,
64201,
78808,
122780,
122782,
122789,
},
["Torch Shatterspear Supplies"] = {
62624,
},
["NPC Hit Buffs"] = {
62627,
},
["Fear Self"] = {
62628,
68326,
},
["Present Offering"] = {
62629,
},
["NPC - Fight Timer Expire Trigger"] = {
62638,
},
["Storm Lasher Visual"] = {
62639,
},
["Storm Lasher Visual 2"] = {
62640,
},
["Random Lightning Visual Arc Up v2.0"] = {
62641,
},
["Random Lightning Visual Arc Up Effect"] = {
62642,
},
["Shackle"] = {
62646,
88797,
158208,
158210,
158212,
158213,
248627,
248690,
},
["Keeper Active"] = {
62647,
},
["Lightning Lash"] = {
62648,
62939,
78460,
87762,
87765,
88963,
131788,
139771,
},
["Fortitude of Frost"] = {
62650,
},
["Dodge Charge"] = {
62656,
},
["Tournament - Quest - Charge Dummy Hit"] = {
62658,
},
["Surge of Darkness"] = {
62662,
65768,
175763,
184098,
},
["Hardened Bark"] = {
62663,
62664,
64190,
64191,
337656,
},
["Vulnerable!"] = {
62665,
62891,
},
["Alliance: See Scout Thaelrid's Invisibility"] = {
62667,
},
["Scout Thaelrid: Invisibility Quest Zone-Specific 1"] = {
62668,
},
["Resilience of Nature"] = {
62670,
},
["Speed of Invention"] = {
62671,
},
["Tournament - Quest - Block Dummy Hit"] = {
62672,
},
["Tournament - Quest - Special Attack Dummy Hit"] = {
62673,
},
["Mechanopeep"] = {
62674,
62675,
62676,
},
["[DND] Scourge Lt. Aura"] = {
62677,
},
["Summon Allies of Nature"] = {
62678,
62873,
65626,
},
["Flame Jets"] = {
62680,
62681,
63472,
175576,
175577,
175579,
177554,
278115,
308939,
},
["Depth Charge Detonation"] = {
62682,
},
["Murloc Kill Credit"] = {
62683,
},
["Depth Charge Countdown Pulse"] = {
62684,
},
["Summon Wave - 1 Mob"] = {
62685,
},
["Summon Wave - 3 Mob"] = {
62686,
},
["Summon Wave Effect - 10 Mob"] = {
62687,
},
["Summon Wave - 10 Mob"] = {
62688,
},
["Murloc Aggro Pulse"] = {
62689,
},
["Mor'shan Defender Bowshot"] = {
62691,
},
["Aura of Despair"] = {
62692,
64848,
365235,
365636,
},
["Forcecast Bind Sight"] = {
62694,
},
["Bind Sight to Depth Charge"] = {
62695,
},
["Harpoon Fire State"] = {
62696,
},
["[DND] Mount force Master to End Duel"] = {
62698,
},
["Elwynn Forest Wolf"] = {
62701,
},
["Fury of the Storm"] = {
62702,
75945,
382098,
396006,
},
["Auto-repair"] = {
62705,
},
["Grab"] = {
62707,
62708,
62711,
62712,
63535,
64552,
122415,
151098,
151100,
153731,
153733,
153736,
153739,
181356,
217970,
234703,
234704,
242675,
242676,
246598,
251346,
258124,
258125,
268781,
342440,
342441,
342442,
342443,
346808,
374588,
387987,
387988,
387992,
436968,
446073,
446075,
468963,
468964,
1270563,
1270824,
1281793,
1296150,
},
["Counterattack!"] = {
62709,
},
["Strong Guy Sundering Thrust Aura"] = {
62710,
},
["Red Evocation Vidual"] = {
62715,
},
["Slag Pot"] = {
62717,
63477,
65720,
65722,
65723,
},
["White Banish State Large"] = {
62718,
},
["Green Banish State Large"] = {
62720,
},
["Tournament - Mounted Melee - GOSSIP - Initiate Combat"] = {
62722,
},
["Mounted Melee Victory"] = {
62724,
62770,
62771,
62995,
62996,
63049,
63516,
63596,
},
["Tournament - Mounted Melee - MOUNT IS DEAD - End Combat"] = {
62726,
},
["Summon Depth Charge"] = {
62730,
},
["Hardened"] = {
62733,
67727,
67741,
82839,
169302,
169570,
179785,
192188,
353998,
354001,
354003,
363213,
363214,
1299650,
},
["Stormwind Banner"] = {
62736,
},
["Ironforge Banner"] = {
62737,
},
["Sen'jin Banner"] = {
62738,
},
["Darnassus Banner"] = {
62739,
},
["Exodar Banner"] = {
62740,
},
["Gnomeregan Banner"] = {
62741,
},
["Orgrimmar Banner"] = {
62742,
},
["Undercity Banner"] = {
62743,
},
["Silvermoon City Banner"] = {
62744,
},
["Thunder Bluff Banner"] = {
62745,
},
["Argent Gruntling"] = {
62746,
258683,
258685,
},
["Stag Fire Wall"] = {
62756,
},
["Basic Attack Focus Cost Modifier"] = {
62762,
},
["Break Curse of Ice"] = {
62767,
},
["Create Tabard of Summer Skies"] = {
62768,
},
["Create Tabard of Summer Flames"] = {
62769,
},
["Summon Gorat's Spirit"] = {
62772,
},
["Summon Tournament Charger"] = {
62774,
},
["Tympanic Tantrum"] = {
62775,
62776,
},
["Throw Javelin"] = {
62778,
77663,
311792,
364955,
373924,
},
["Summon Tournament Ram"] = {
62779,
},
["Summon Tournament Mechanostrider"] = {
62780,
},
["Summon Tournament Elekk"] = {
62781,
},
["Summon Tournament Nightsaber"] = {
62782,
},
["Summon Tournament Wolf"] = {
62783,
},
["Summon Tournament Raptor"] = {
62784,
},
["Summon Tournament Kodo"] = {
62785,
},
["Summon Tournament Hawkstrider"] = {
62786,
},
["Summon Tournament Warhorse"] = {
62787,
},
["Force Tuft of Mottled Doe Hair"] = {
62788,
},
["Heart Overload"] = {
62789,
},
["Energy Orb"] = {
62790,
62826,
132809,
474308,
474396,
1244531,
},
["Gorat's Bowshot"] = {
62792,
},
["Harpooned"] = {
62794,
153701,
259821,
259823,
295171,
},
["Off-Balance"] = {
62798,
62799,
},
["Clear Spirit Quests"] = {
62802,
},
["Ritual Bond Quest Complete"] = {
62803,
},
["Sentinel Squad Commander"] = {
62805,
},
["Reel In"] = {
62806,
},
["Starlight"] = {
62807,
87854,
411017,
411018,
411019,
1238333,
},
["Bowshot Impact Flame Patch"] = {
62811,
},
["Forming Val'anyr, Hammer of Ancient Kings"] = {
62812,
},
["Slack Line"] = {
62813,
},
["Summon Elendilad"] = {
62814,
},
["Elendilad Summon Script"] = {
62815,
},
["AI Cast Summon Elendilad"] = {
62816,
},
["Cloak of Cenarius"] = {
62817,
},
["Toasty Fire"] = {
62819,
62821,
},
["Unlocking Torturer Cage"] = {
62820,
},
["Conjure Toasty Fire"] = {
62823,
},
["Start Escort: Force Cast from Shatterspear Cage"] = {
62824,
},
["Start Escort: Dummy from Player"] = {
62825,
},
["Recharge Robot"] = {
62828,
62831,
62835,
},
["A Squad of Your Own: Summon Sentinels"] = {
62830,
},
["Scrap Repair"] = {
62832,
},
["Fighting Fish"] = {
62833,
},
["Boom!"] = {
62834,
189724,
342729,
342764,
384377,
431263,
},
["Slag Imbued"] = {
62836,
63536,
},
["Respect for the Fallen: Create Feero's Holy Hammer Cover"] = {
62837,
},
["Respect for the Fallen: Create Feero's Holy Hammer"] = {
62838,
},
["Respect for the Fallen: Create The Purifier's Prayer Book Cover"] = {
62839,
},
["Counter Charge"] = {
62846,
64454,
},
["NPC Appearance - Valiant 02"] = {
62847,
},
["Lasher Revive Visual"] = {
62848,
},
["Lasher Water Revive Visual"] = {
62849,
},
["Infuse Blood"] = {
62850,
263021,
},
["Storm Lasher Revive Visual"] = {
62851,
},
["NPC Appearance - Champion 01"] = {
62852,
},
["Lance Equipped"] = {
62853,
},
["Lumberjack Axe"] = {
62854,
},
["Lumberjackin'"] = {
62855,
63995,
259520,
259521,
272102,
272103,
290604,
290606,
},
["Sandbox Tiger"] = {
62857,
107926,
135007,
135008,
135009,
},
["Dinah Dummy Spell"] = {
62858,
},
["Summon Possessed Nightsaber"] = {
62860,
64405,
64406,
64407,
65150,
65151,
66158,
},
["Respect for the Fallen: Warning Dummy Aura"] = {
62864,
},
["Lifebinder's Gift Trigger Missile"] = {
62870,
},
["Mounted Duel"] = {
62875,
},
["Flash Freeze Initial Aggro Hodir"] = {
62878,
62879,
},
["Beam Link"] = {
62881,
},
["HAMMER!"] = {
62882,
62886,
62913,
},
["BACKHAND!"] = {
62883,
62887,
},
["PARRY!"] = {
62884,
},
["Ride Brutusk"] = {
62885,
62896,
},
["COUNTER!"] = {
62888,
62889,
},
["Ride Brutusk Kill Credit"] = {
62890,
},
["Blue Skybeam"] = {
62893,
63769,
},
["Red Skybeam"] = {
62894,
63772,
},
["Green Skybeam"] = {
62895,
63771,
64117,
},
["Lightning Skybeam"] = {
62897,
63773,
},
["Beam Target State"] = {
62898,
62914,
114581,
127658,
},
["Mimiron's Inferno"] = {
62909,
62910,
},
["Summon Razorscale Dwarf"] = {
62916,
},
["Cosmetic - Entangling Roots Visual"] = {
62923,
262737,
334361,
},
["Summon Iron Dwarf Guardian"] = {
62926,
},
["Prismatic Black Diamond"] = {
62941,
},
["Runic Fortification"] = {
62942,
},
["Wind-Up Train Wrecker"] = {
62943,
62949,
},
["Freya Summon Chest"] = {
62950,
62952,
62953,
62954,
62955,
62956,
62957,
62958,
},
["Brutusk Summon Aura"] = {
62966,
},
["Glyph of Starsurge"] = {
62971,
},
["ON GUARD!"] = {
62972,
},
["Foam Sword Attack"] = {
62973,
},
["Sonic Horn"] = {
62974,
184244,
377697,
},
["Lightning Pillar"] = {
62976,
63238,
140118,
},
["Summon Guardian"] = {
62978,
62979,
63031,
144973,
307988,
307989,
307990,
307992,
307994,
307996,
307998,
317522,
318879,
1287927,
1287940,
},
["Protect Caravan Quest Complete"] = {
62980,
},
["Unbathed Concoction"] = {
62981,
},
["Deadly Gaze"] = {
62983,
},
["Foam Sword Rack"] = {
62985,
},
["Cosmetic Left Hand Chain"] = {
62988,
},
["Tournament - Mounted Melee - DISMOUNT sanctuary - End Combat"] = {
62989,
},
["Chop Tree"] = {
62990,
64605,
210574,
210586,
},
["Bonked!"] = {
62991,
},
["Cosmetic Right Hand Chain"] = {
62992,
},
["Imbue"] = {
62993,
314151,
315696,
},
["Foam Sword Defeat"] = {
62994,
},
["Plasma Blast"] = {
62997,
64529,
64542,
},
["Scourge Stun"] = {
62999,
},
["Trample Scourge"] = {
63000,
63001,
},
["[DND] NPC Slow"] = {
63004,
},
["Challenger"] = {
63005,
241963,
241965,
},
["Aggregation Pheromones"] = {
63006,
},
["Guardian Pheromones"] = {
63007,
},
["Peon Dummy 00"] = {
63011,
},
["Releaser Pheromone"] = {
63012,
},
["Displace Roots"] = {
63013,
63017,
63019,
63044,
},
["Astranaar Bound: Character Force Cast From Gossip"] = {
63020,
},
["Riding Nightsaber to Astranaar"] = {
63021,
},
["Astranaar Bound: Summon Avana's Nightsaber"] = {
63022,
},
["Gravity Bomb"] = {
63024,
63025,
64233,
64234,
209869,
209870,
209871,
227738,
227739,
227741,
235061,
1224429,
},
["Summon Aspirant Test NPC"] = {
63026,
},
["Force Cast"] = {
63028,
63127,
63171,
63172,
63174,
63175,
112962,
153281,
153289,
153685,
153765,
154069,
154684,
154984,
155011,
155013,
155391,
155543,
155549,
155563,
155619,
155889,
156549,
156788,
157918,
159184,
161705,
161742,
161750,
161779,
162064,
164660,
164663,
164682,
164972,
164994,
165175,
165307,
165315,
165321,
165323,
165326,
165327,
167560,
169325,
181020,
181031,
181042,
182608,
182611,
200579,
202369,
202371,
209257,
212215,
216169,
216175,
262030,
},
["Boil Ominously"] = {
63030,
267309,
},
["Player On Tournament Mount"] = {
63034,
},
["Remove Mounted Aura"] = {
63035,
},
["Rocket Strike"] = {
63036,
63041,
63681,
64064,
64402,
65034,
},
["Deathgrasp"] = {
63037,
},
["Dark Volley"] = {
63038,
252372,
1241583,
},
["Target Cast Summon Wood"] = {
63040,
},
["Summon Wood"] = {
63043,
258700,
258701,
259599,
259600,
259601,
260638,
260640,
260642,
270701,
270702,
270703,
279145,
287383,
287384,
},
["Harpoon Mortar"] = {
63045,
},
["Harpoon Mortar Effect"] = {
63046,
},
["Guardian's Lash"] = {
63047,
63550,
},
["Cosmetic - Loot Sparkles"] = {
63048,
92376,
111640,
159992,
464044,
},
["Sanity"] = {
63050,
63786,
287740,
307831,
308997,
316295,
317324,
318335,
318336,
},
["Ashenvale Stalker Stealth"] = {
63051,
},
["Summon Ashenvale Stalker"] = {
63052,
},
["Quest Credit - Trigger - Aspirant"] = {
63053,
},
["Spawn Lorien"] = {
63054,
},
["Pollinate"] = {
63059,
},
["Quest Credit - Trigger - 01"] = {
63060,
63597,
},
["Quest Credit - Trigger - 02"] = {
63061,
},
["Quest Credit - Trigger - 03"] = {
63062,
},
["Quest Credit - Trigger - 04"] = {
63063,
},
["Quest Credit - Trigger - 05"] = {
63064,
},
["Investigate Grave"] = {
63070,
},
["Serpent Artifact Credit"] = {
63071,
},
["Sandal Artifact Credit"] = {
63073,
},
["Liberty Artifact Credit"] = {
63074,
},
["Tablet Artifact Credit"] = {
63075,
},
["Summon Saronite Vapors"] = {
63081,
},
["Bind Life"] = {
63082,
63559,
},
["Avana's Nightsaber: Abandon Vehicle"] = {
63083,
},
["Ominous Cloud Visual"] = {
63084,
},
["Broken Life Bond"] = {
63085,
},
["Arrows in Chest"] = {
63088,
},
["Saronite Fog Visual"] = {
63096,
},
["Luara's Nightsaber: Abandon Vehicle"] = {
63098,
},
["Astranaar Bound: Summon Luara's Nightsaber"] = {
63099,
},
["Riding Nightsaber to Maestra's Post"] = {
63100,
},
["Sentinel Luara: Character Force Cast From Gossip"] = {
63101,
},
["Validate Player"] = {
63103,
63104,
63105,
},
["Army of the Dead (Spawn)"] = {
63107,
},
["Gorka Dummy 00"] = {
63110,
},
["Frost Spear"] = {
63111,
63562,
},
["Summon Iron Dwarves"] = {
63114,
63115,
63116,
63968,
63969,
63970,
},
["Frost Bite"] = {
63118,
63563,
152038,
152041,
152042,
372514,
404161,
},
["Block!"] = {
63119,
64192,
},
["Insane"] = {
63120,
64464,
},
["Clear Insane"] = {
63122,
},
["Incapacitate Maloric"] = {
63124,
},
["Search Maloric"] = {
63125,
63126,
},
["Shield Level 1"] = {
63130,
},
["Shield Level 2"] = {
63131,
},
["Shield Level 3"] = {
63132,
},
["Clear Charges"] = {
63133,
},
["Sara's Blessing"] = {
63134,
63745,
},
["Summon Iron Dwarf Watcher"] = {
63135,
},
["Winter's Embrace"] = {
63136,
63564,
},
["Summon Valiant Test"] = {
63137,
63173,
},
["Sara's Fervor"] = {
63138,
63747,
},
["Summon Champion Test"] = {
63144,
63176,
},
["Summon Saronite Animus"] = {
63145,
},
["Incapacitate Maloric (Player)"] = {
63146,
},
["Sara's Anger"] = {
63147,
63744,
},
["Violent Earth"] = {
63149,
63547,
172347,
},
["A Helping Hand: Abandon Vehicle"] = {
63153,
},
["Ground Fissure"] = {
63154,
63157,
63548,
},
["Summon Gorka"] = {
63155,
},
["Ground Fissure Trigger"] = {
63159,
},
["A Helping Hand: Summon Palanaar's Elekk"] = {
63160,
},
["A Helping Hand: Character Force Cast From Gossip"] = {
63161,
},
["Summon Brutusk II"] = {
63162,
},
["Apply Enchanted Bridle"] = {
63163,
},
["Riding Elekk to Forest Song"] = {
63164,
},
["Tailoring Mastery"] = {
63166,
},
["AI Cast Summon Gorka Brutusk"] = {
63168,
},
["Petrify Joints"] = {
63169,
63549,
},
["Target Casts Summon Gorka"] = {
63170,
},
["Pet Chimaera"] = {
63177,
},
["Pet Core Hound"] = {
63178,
},
["Pet Devilsaur"] = {
63179,
},
["Pet Rhino"] = {
63180,
},
["Disabled Ulduar Teleport"] = {
63181,
63265,
},
["Titansteel Spellblade"] = {
63182,
},
["Pet Silithid"] = {
63183,
},
["Pet Spirit Beast"] = {
63184,
},
["Pet Worm"] = {
63185,
},
["Belt of the Titans"] = {
63187,
},
["Battlelord's Plate Boots"] = {
63188,
},
["Plate Girdle of Righteousness"] = {
63189,
},
["Treads of Destiny"] = {
63190,
},
["Indestructible Plate Girdle"] = {
63191,
},
["Spiked Deathdealers"] = {
63192,
},
["TAR Pedestal - Lexicon of Power"] = {
63193,
63478,
},
["Belt of Dragons"] = {
63194,
},
["Boots of Living Scale"] = {
63195,
},
["Blue Belt of Chaos"] = {
63196,
},
["Lightning Grounded Boots"] = {
63197,
},
["Death-warmed Belt"] = {
63198,
},
["Footpads of Silence"] = {
63199,
},
["Belt of Arctic Life"] = {
63200,
},
["Boots of Wintry Endurance"] = {
63201,
},
["Ride Brutusk II"] = {
63202,
},
["Sash of Ancient Power"] = {
63203,
},
["Spellslinger's Slippers"] = {
63204,
},
["Cord of the White Dawn"] = {
63205,
},
["Savior's Slippers"] = {
63206,
},
["Force Master Ride Brutusk 02"] = {
63207,
},
["Gorka Ride"] = {
63208,
},
["Gorka Ride Brutusk"] = {
63209,
},
["Scourge Damage Reduction"] = {
63214,
},
["Summon Campaign Charger"] = {
63215,
},
["Mounting Campaign Mount"] = {
63216,
},
["Stormwind Steed"] = {
63232,
},
["Necrocution"] = {
63233,
},
["Summon Trusty Stormwind Charger"] = {
63234,
},
["Devouring Flame"] = {
63236,
63308,
64704,
64709,
64733,
64734,
448105,
},
["Ironroot Thorns"] = {
63240,
63553,
},
["Living Tsunami"] = {
63247,
63568,
},
["Jouster's Fury"] = {
63250,
},
["Glory of the Jouster"] = {
63251,
},
["Fishing Hole Explosion"] = {
63255,
},
["Explosive Fishin'"] = {
63257,
63496,
63497,
},
["Clear Challenger"] = {
63258,
},
["NPC Clear Challenger"] = {
63260,
},
["NPC - Fight Timer"] = {
63261,
},
["Gorka Bowshot"] = {
63262,
},
["Gorka Periodic"] = {
63263,
},
["Glyph of Disguise"] = {
63268,
64260,
},
["P3Wx2 Laser Barrage"] = {
63274,
63293,
63297,
63300,
64042,
66490,
},
["Mark of the Faceless"] = {
63276,
63278,
440588,
},
["Assailant Periodic Bowshot"] = {
63281,
},
["Assailant Bowshot"] = {
63282,
},
["Sanity Well"] = {
63288,
64169,
64170,
},
["Freya Dummy Yellow"] = {
63292,
},
["Freya Dummy Blue"] = {
63294,
},
["Freya Dummy Green"] = {
63295,
},
["Regnerate Energy"] = {
63299,
},
["Hook"] = {
63301,
140542,
212355,
212468,
212469,
212472,
221525,
221599,
256591,
256592,
321103,
343584,
},
["Grim Reprisal"] = {
63305,
64039,
},
["Gorka Multishot"] = {
63306,
},
["Jet Pack"] = {
63307,
63341,
146572,
177614,
177615,
361245,
383331,
},
["Glyph of Crimson Banish"] = {
63312,
64250,
},
["Murkimus the Gladiator"] = {
63318,
75936,
},
["Saronite Animus Formation Visual"] = {
63319,
},
["Saronite Vapors"] = {
63322,
63323,
63337,
63338,
},
["Weld"] = {
63339,
63340,
},
["Focused Eyebeam Summon Trigger"] = {
63342,
},
["Focused Eyebeam Summon"] = {
63343,
},
["Focused Eyebeam"] = {
63346,
63368,
63976,
},
["Focused Eyebeam Periodic"] = {
63347,
63977,
},
["Focused Eyebeam Visual Trigger (Kologarn)"] = {
63348,
},
["Focused Eyebeam Visual"] = {
63352,
},
["Justice"] = {
63353,
181624,
181708,
181710,
181711,
},
["Overhead Smash"] = {
63356,
64003,
79580,
88482,
90063,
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
["Dusty Explosion"] = {
63360,
84509,
85543,
88622,
108851,
115996,
152376,
155278,
184193,
277357,
},
["Scourge Boss 01 Victory"] = {
63361,
},
["Scourge Boss 02 Victory"] = {
63362,
},
["Scourge Boss 03 Victory"] = {
63363,
},
["Saronite Barrier"] = {
63364,
},
["Scourge Boss 01 Victory - Drop Object"] = {
63365,
},
["Scourge Boss 02 Victory - Drop Object"] = {
63366,
},
["Scourge Boss 03 Victory - Drop Object"] = {
63367,
},
["Focused Eyebeam Periodic Visual"] = {
63369,
},
["Create Foam Sword"] = {
63380,
63384,
},
["Goblin Chisel"] = {
63381,
},
["Rapid Burst"] = {
63382,
63387,
64019,
64531,
64532,
64840,
64841,
},
["Assailant Shot"] = {
63383,
},
["Blow Apart Stone Block"] = {
63385,
},
["Summon Small Stone Block"] = {
63386,
},
["Increased Physical Damage"] = {
63391,
},
["Throw Stone Chunks"] = {
63392,
},
["Gorka Kill Credit"] = {
63393,
},
["Gnomeregan Aspirant's Pennant"] = {
63394,
},
["Gnomeregan Valiant's Pennant"] = {
63395,
},
["Gnomeregan Champion's Pennant"] = {
63396,
63442,
63452,
},
["Sen'jin Aspirant's Pennant"] = {
63397,
},
["Sen'jin Valiant's Pennant"] = {
63398,
},
["Sen'jin Champion's Pennant"] = {
63399,
63446,
63448,
},
["Silvermoon Aspirant's Pennant"] = {
63401,
66358,
},
["Silvermoon Valiant's Pennant"] = {
63402,
},
["Silvermoon Champion's Pennant"] = {
63403,
63438,
63455,
},
["Darnassus Aspirant's Pennant"] = {
63404,
},
["Darnassus Valiant's Pennant"] = {
63405,
},
["Darnassus Champion's Pennant"] = {
63406,
63443,
63449,
},
["Cosmetic - Death & Decay (death knight visual only)"] = {
63407,
},
["Spinning Up"] = {
63414,
332156,
332157,
332170,
},
["Vehicle Damaged"] = {
63415,
},
["Profound Darkness"] = {
63420,
},
["Exodar Aspirant's Pennant"] = {
63421,
},
["Exodar Valiant's Pennant"] = {
63422,
},
["Exodar Champion's Pennant"] = {
63423,
63439,
63450,
},
["Gorka Ping Assailants"] = {
63424,
},
["Ironforge Aspirant's Pennant"] = {
63425,
},
["Ironforge Valiant's Pennant"] = {
63426,
},
["Ironforge Champion's Pennant"] = {
63427,
63440,
63453,
},
["Undercity Aspirant's Pennant"] = {
63428,
},
["Undercity Valiant's Pennant"] = {
63429,
},
["Undercity Champion's Pennant"] = {
63430,
63441,
63451,
},
["Orgrimmar Aspirant's Pennant"] = {
63431,
},
["Orgrimmar Valiant's Pennant"] = {
63432,
},
["Orgrimmar Champion's Pennant"] = {
63433,
63444,
63454,
},
["Thunder Bluff Aspirant's Pennant"] = {
63434,
},
["Thunder Bluff Valiant's Pennant"] = {
63435,
},
["Thunder Bluff Champion's Pennant"] = {
63436,
63445,
63456,
},
["Pengoro's Touch"] = {
63459,
},
["Combatant Tracker"] = {
63462,
},
["Alliance Tournament Eligibility Flag"] = {
63463,
},
["Horde Tournament Eligibility Flag"] = {
63464,
},
["Alliance Tournament Eligibility Release"] = {
63465,
},
["Horde Tournament Eligibility Release"] = {
63466,
},
["Spawn Blood Pool"] = {
63471,
303492,
},
["Argent Crusade Valiant's Pennant"] = {
63500,
},
["Argent Crusade Champion's Pennant"] = {
63501,
},
["Throw Boulder, Low"] = {
63508,
},
["Splintertree Bowshot"] = {
63509,
},
["Quest Credit - Trigger - Valiant"] = {
63515,
},
["Warsong Shredder"] = {
63517,
},
["Place Alliance Champion Flag"] = {
63518,
},
["Place Horde Champion Flag"] = {
63519,
},
["Warsong Shredder Blade"] = {
63520,
},
["Splintertree Defender Bowshot"] = {
63522,
},
["Ashenvale Bowman Bowshot"] = {
63523,
},
["Summon Charged Sphere"] = {
63527,
},
["Supercharged"] = {
63528,
293896,
299168,
438605,
470344,
},
["Storm Wave"] = {
63533,
},
["Charged Sphere"] = {
63537,
},
["Explosives Shredding: Shredder Return Kill Credit"] = {
63555,
},
["Fel Fire Cosmetic"] = {
63558,
187743,
},
["Dark Transformation"] = {
63560,
70895,
70900,
180805,
325554,
344955,
1233448,
1235391,
1306626,
1306636,
1306637,
},
["Siphon Fel Fire"] = {
63565,
},
["One-Armed Overhead Smash"] = {
63573,
64006,
},
["Soul Warding"] = {
63574,
78500,
78501,
},
["Smoke Trail"] = {
63575,
},
["Chaotic Rift Aggro Effect"] = {
63576,
},
["Chaotic Rift Aggro Proc"] = {
63577,
},
["Gnarl's Bough"] = {
63578,
},
["Gnarl's Bough Dummy"] = {
63579,
},
["Desolation"] = {
63583,
66800,
66801,
66802,
66803,
310323,
310324,
310325,
315906,
327982,
327992,
362427,
365033,
365034,
365035,
369932,
1270946,
1270947,
1270948,
1270949,
1270951,
1270952,
1270953,
1270954,
},
["Sandbox Tiger Cheer"] = {
63599,
},
["Explosives Shredding: Horde Explosives Call for Help"] = {
63600,
},
["Hit it With a Wrench!"] = {
63603,
},
["Epic Purple Shirt Flex"] = {
63604,
},
["Argent Crusade Aspirant's Pennant"] = {
63606,
},
["Ebon Blade Aspirant's Pennant"] = {
63607,
},
["Ebon Blade Valiant's Pennant"] = {
63608,
},
["Ebon Blade Champion's Pennant"] = {
63609,
},
["Lightning Brand"] = {
63610,
63612,
63673,
63674,
},
["Ravage Armor"] = {
63615,
63616,
162930,
176721,
185197,
},
["Shadowcrawl"] = {
63619,
63620,
},
["Learn a Second Talent Specialization"] = {
63624,
},
["Instakill Kologarn Arm"] = {
63628,
},
["Arm Dead Damage Kologarn"] = {
63629,
63979,
},
["Vengeful Surge"] = {
63630,
},
["Summon Rubble"] = {
63633,
63634,
68190,
},
["Darkspear Raptor"] = {
63635,
},
["Ironforge Ram"] = {
63636,
},
["Darnassian Nightsaber"] = {
63637,
},
["Gnomeregan Mechanostrider"] = {
63638,
},
["Exodar Elekk"] = {
63639,
},
["Orgrimmar Wolf"] = {
63640,
},
["Thunder Bluff Kodo"] = {
63641,
},
["Silvermoon Hawkstrider"] = {
63642,
},
["Forsaken Warhorse"] = {
63643,
},
["Activating Secondary Spec"] = {
63644,
},
["Activating Primary Spec"] = {
63645,
},
["Revert to One Talent Specialization"] = {
63651,
},
["Arcane Explosion Visual (Massive)"] = {
63660,
},
["Summon Tournament Argent Charger"] = {
63663,
},
["Summon Tournament Deathcharger"] = {
63664,
},
["Napalm Shell"] = {
63666,
63667,
64539,
65026,
},
["Focused Eyebeam Visual 2"] = {
63676,
},
["Earthliving Visual"] = {
63678,
},
["Teach Learn Talent Specialization Switches"] = {
63680,
},
["Combining Untainted Spirits"] = {
63682,
},
["The Forest Heart: See Invisibility - Alliance"] = {
63683,
},
["The Forest Heart: See Invisibility - Horde"] = {
63684,
},
["Cosmetic - Seed of Corruption State"] = {
63686,
},
["Cosmetic - Pestilence State"] = {
63687,
},
["The Forest Heart: Invisibility - Alliance"] = {
63688,
},
["Plasma Ball"] = {
63689,
64535,
65647,
65648,
},
["NPC Juggle Ball"] = {
63692,
},
["NPC Juggle Ball (Catch)"] = {
63693,
},
["NPC Juggle Ball (Juggling)"] = {
63694,
},
["NPC Juggle Ball (No Catch)"] = {
63695,
},
["NPC Juggle Ball II"] = {
63696,
},
["Gathering the Forest Heart"] = {
63697,
},
["Cleansing the Forest Heart"] = {
63698,
},
["Give Mechanic Abilities"] = {
63699,
},
["Focused Eyebeam Summon 2"] = {
63701,
},
["Focused Eyebeam Visual Right Eye"] = {
63702,
},
["Void Wave"] = {
63703,
63705,
260474,
446086,
},
["Imp Disguise"] = {
63704,
},
["Learn Activate Your Primary Talent Spec"] = {
63706,
},
["Learn Activate Your Secondary Talent Spec"] = {
63707,
},
["Summon Void Beast"] = {
63708,
},
["Aggro Creator"] = {
63709,
92902,
},
["Void Barrier"] = {
63710,
76959,
170163,
245254,
263848,
286943,
448329,
473405,
1224644,
1225381,
1235807,
1236563,
1265996,
1286012,
1296423,
},
["Storm Power"] = {
63711,
65134,
284330,
383682,
},
["Sen'jin Fetish"] = {
63712,
},
["Stone Shout"] = {
63716,
63720,
64004,
64005,
},
["Throw Boulder, Phase 2"] = {
63719,
},
["Pacify Self"] = {
63726,
109148,
},
["Minor Accuracy"] = {
63729,
},
["Elixir of Minor Accuracy"] = {
63732,
},
["Serendipity"] = {
63733,
},
["Spidersilk Drape"] = {
63742,
},
["Amulet of Truesight"] = {
63743,
},
["Lesser Accuracy"] = {
63746,
},
["Flashlight"] = {
63748,
227966,
227977,
},
["Lightning Arc"] = {
63749,
235762,
255586,
255773,
255810,
278465,
},
["High-powered Flashlight"] = {
63750,
},
["Pretty"] = {
63751,
182311,
},
["Low Sanity Screen Effect"] = {
63752,
},
["Dominate Mind Protection"] = {
63759,
},
["Target Search A"] = {
63761,
},
["Target Search B"] = {
63762,
},
["Target Search C"] = {
63763,
},
["Target Search D"] = {
63764,
},
["Arm Sweep"] = {
63766,
63983,
},
["Bomb Bot"] = {
63767,
63801,
63811,
},
["New Auberdine: See Quest Invis 1"] = {
63776,
},
["New Auberdine: See Quest Invis 2"] = {
63777,
},
["Mist's Edge: See Quest Invis 1"] = {
63780,
},
["Cliffspring Hollow: See Quest Invis 1"] = {
63781,
},
["Forest Heart Bunny Invis"] = {
63787,
},
["Shockwave Visual"] = {
63788,
},
["Summon Tournament Hawkstrider (Aspirant)"] = {
63791,
},
["Summon Tournament Steed (Aspirant)"] = {
63792,
},
["Mimiron's Head"] = {
63796,
},
["Throw Blood"] = {
63797,
},
["Summon Iron Vrykul"] = {
63798,
},
["Spirit Particles (green) - 20 Seconds"] = {
63799,
},
["Brain Link"] = {
63802,
63803,
63804,
},
["Forest Heart Kill Credit"] = {
63810,
},
["Argent Crusade Hand Pennant"] = {
63814,
},
["Rumble"] = {
63818,
116345,
128050,
128053,
164002,
171385,
171386,
175464,
175468,
175542,
175544,
175545,
175573,
175835,
175913,
199290,
199292,
215390,
215391,
256568,
256569,
286520,
286526,
286532,
286534,
286536,
286548,
286549,
287038,
291078,
297261,
297262,
411601,
415474,
415475,
456249,
456250,
470186,
},
["Summon Scrap Bot"] = {
63819,
64398,
64426,
64427,
},
["Summon Scrap Bot Trigger"] = {
63820,
64425,
},
["Falling Rubble"] = {
63821,
64001,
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
1283351,
1283353,
1283355,
1283357,
1283360,
},
["New Auberdine: See Quest Invis 3"] = {
63822,
},
["Argent Tournament Invitation"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Sundering Thrust"] = {
63825,
},
["Setting a Slobberfang Trap"] = {
63828,
},
["Throw Signal Powder"] = {
63829,
},
["Malady of the Mind"] = {
63830,
63881,
},
["Darnassus Commendation Badge"] = {
63832,
},
["Exodar Commendation Badge"] = {
63833,
},
["Gnomeregan Commendation Badge"] = {
63834,
},
["Ironforge Commendation Badge"] = {
63835,
},
["Stormwind Commendation Badge"] = {
63836,
},
["Orgrimmar Commendation Badge"] = {
63837,
},
["Sen'jin Commendation Badge"] = {
63838,
},
["Silvermoon Commendation Badge"] = {
63839,
},
["Thunder Bluff Commendation Badge"] = {
63840,
},
["Undercity Commendation Badge"] = {
63841,
},
["Summon Vile Spray"] = {
63842,
},
["Script Cast Summon Vile Spray"] = {
63843,
},
["Argent Hippogryph"] = {
63844,
},
["Create Lance"] = {
63845,
63914,
63915,
63916,
63917,
63918,
63919,
63920,
63921,
63922,
63923,
63931,
64682,
},
["Arm of Law"] = {
63846,
},
["Exposed Heart"] = {
63849,
},
["Heart Ride Vehicle Spell"] = {
63852,
},
["Chains of Law"] = {
63861,
},
["Death Ray Warning Visual"] = {
63882,
},
["Death Ray Periodic"] = {
63883,
},
["Death Ray Damage Visual"] = {
63886,
},
["Death Ray Origin Visual"] = {
63893,
},
["Shadowy Barrier"] = {
63894,
64775,
373607,
},
["Phase 3 Transform"] = {
63895,
},
["Disguise"] = {
63899,
121308,
165703,
165708,
202080,
406607,
1256125,
1266604,
},
["Trample Aura Offtime"] = {
63909,
},
["Trample Aura"] = {
63910,
},
["Emerald Bag"] = {
63924,
},
["Brazier Bunny Flare"] = {
63936,
},
["Darkshore Corruption"] = {
63939,
63940,
},
["Summon Krokk"] = {
63942,
},
["Crimson Banish"] = {
63943,
},
["Force Cast Summon Krokk"] = {
63946,
},
["Lifebinder's Gift Heal"] = {
63947,
},
["Ironbound Proto-Drake"] = {
63956,
},
["Stone Grip Enter Visual Spell"] = {
63962,
},
["Rusted Proto-Drake"] = {
63963,
},
["Fiery Ball"] = {
63964,
63971,
},
["NPC Appearance - Champion 02"] = {
63965,
},
["NPC Appearance - Valiant 03"] = {
63966,
},
["Increased Resilience 50"] = {
63972,
},
["Increased Stamina 75"] = {
63973,
},
["Stone Nova"] = {
63978,
},
["Hate to Zero"] = {
63984,
96735,
},
["Illusion Room"] = {
63988,
},
["Teleport to Stormwind Illusion"] = {
63989,
},
["Teleport back to Main Room"] = {
63992,
},
["Cancel Illusion Room Aura"] = {
63993,
},
["Bowman Shot, Phase 2"] = {
63994,
},
["Moonsurge"] = {
63996,
},
["Teleport to Chamber Illusion"] = {
63997,
},
["Teleport to Icecrown Illusion"] = {
63998,
},
["Quest Phase 1"] = {
64000,
65471,
},
["Stopping the Rituals: See Invisibility - Alliance"] = {
64007,
},
["Demon Duty: See Invisibility - Horde"] = {
64008,
},
["Stopping the Rituals: Invisibility - Alliance"] = {
64009,
},
["Nondescript"] = {
64010,
64013,
},
["Demon Duty: Invisibility - Horde"] = {
64011,
},
["Revealed Tentacle"] = {
64012,
},
["Expedition Base Camp Teleport"] = {
64014,
},
["Tentacle Void Zone"] = {
64017,
64384,
},
["Conservatory Teleport"] = {
64024,
},
["Halls of Invention Teleport"] = {
64025,
},
["Halls of Winter Teleport"] = {
64026,
},
["Descent into Madness Teleport"] = {
64027,
},
["Colossal Forge Teleport"] = {
64028,
},
["Shattered Walkway Teleport"] = {
64029,
},
["Antechamber Teleport"] = {
64030,
186903,
},
["Scrapyard Teleport"] = {
64031,
},
["Formation Grounds Teleport"] = {
64032,
},
["Summon Angry Oak Spirit"] = {
64040,
},
["Moonsurge Knockback"] = {
64043,
},
["Mind Shield"] = {
64045,
},
["New Moon"] = {
64046,
64047,
64048,
64049,
64052,
202767,
214842,
274281,
373253,
419393,
},
["Make Stone Block Summoner"] = {
64050,
},
["Rituals of the New Moon"] = {
64051,
},
["Twilight Tome"] = {
64053,
},
["Clamlette Magnifique"] = {
64054,
64081,
},
["Summon Stone Thrower Bunny"] = {
64055,
},
["Induce Madness"] = {
64059,
},
["NPC Clear Combatant"] = {
64065,
},
["Match Health"] = {
64066,
64069,
},
["Darkshore - DGK - Green Disease Visual"] = {
64070,
},
["Throw Accursed Ore"] = {
64074,
},
["Summon Felfire Projectile Bunny"] = {
64075,
},
["[DND] Defend Aura (04 seconds)"] = {
64076,
},
["Refresh Mount"] = {
64077,
66483,
},
["Cosmetic - Fel Flame Patch 0.25"] = {
64078,
},
["Fel Fire Shot"] = {
64080,
},
["Emote State: Joust Ready"] = {
64082,
},
["Ping Demolisher"] = {
64083,
},
["Fel Missile Impact"] = {
64084,
},
["Cosmetic - Fel Flame Patch 2.0"] = {
64086,
},
["Fel Fire Pulse"] = {
64089,
},
["Teach River's Heart Taxi Path"] = {
64090,
},
["Fel Immolation - Phased Elves"] = {
64091,
},
["Phased Elf Suicide"] = {
64092,
},
["Main Hand Return Visual"] = {
64097,
},
["Fel Immolation - Phased Ancients"] = {
64099,
},
["Quest Credit - Trigger - Dummy - 01"] = {
64104,
},
["Assign Ancient Credit to Master"] = {
64105,
},
["Ancient Kill Credit"] = {
64106,
},
["Quest Credit - Trigger - Dummy - 02"] = {
64107,
},
["Fel Fire Flame Effect"] = {
64108,
},
["Fel Fire Periodic"] = {
64109,
},
["Fel Immolation Dummy - Phased Ancients"] = {
64110,
},
["Fel Fire Flame Effect, Huge"] = {
64111,
},
["Jeran Lockwood Credit"] = {
64113,
},
["Rugan Steelbelly Credit"] = {
64114,
},
["Valis Windchaser Credit"] = {
64115,
},
["Force Thistle Bear Fur"] = {
64116,
},
["Cancel Imp Disguise"] = {
64118,
},
["Torso Disabled"] = {
64120,
},
["Increased Spell Penetration 55"] = {
64121,
},
["Black Hole Explosion"] = {
64122,
65108,
},
["Lunge"] = {
64123,
64131,
66513,
174923,
214666,
219345,
219588,
226069,
262588,
262783,
341435,
341436,
355834,
368644,
368646,
378934,
},
["Increased Spell Penetration 59"] = {
64124,
},
["Squeeze"] = {
64125,
64126,
76026,
76038,
95463,
220601,
258058,
},
["Body and Soul"] = {
64129,
65081,
224098,
441470,
},
["Increased Spell Penetration 31"] = {
64130,
},
["Constrictor Tentacle"] = {
64132,
64133,
},
["Black Hole State"] = {
64135,
},
["Crusher Tentacle"] = {
64139,
},
["Upper Deck - Create Foam Sword"] = {
64142,
},
["Corruptor Tentacle"] = {
64143,
},
["Erupt"] = {
64144,
93534,
159115,
170598,
341442,
341443,
341444,
341445,
378120,
},
["Diminish Power"] = {
64145,
},
["Diminsh Power"] = {
64148,
},
["Draining Poison"] = {
64152,
},
["Black Plague"] = {
64153,
64155,
203592,
},
["Apathy"] = {
64156,
390668,
390669,
},
["Curse of Doom"] = {
64157,
69969,
70144,
75017,
169030,
223337,
223358,
229716,
265412,
1217973,
1258414,
1294782,
1294789,
},
["Immortal Guardian"] = {
64158,
},
["Empowered"] = {
64161,
65294,
68255,
68266,
73574,
73772,
78776,
78973,
117230,
127395,
137969,
138947,
138948,
145050,
148714,
157421,
233960,
237937,
239398,
239399,
244945,
245237,
249095,
250049,
263591,
263720,
272617,
276968,
306287,
314165,
316882,
319809,
322337,
325091,
339345,
346709,
354757,
377024,
404530,
404983,
407429,
407543,
411520,
463210,
1228303,
1242177,
1247181,
1301201,
},
["Weakened"] = {
64162,
75573,
117847,
175004,
196651,
253400,
311732,
327925,
329759,
332177,
338070,
347167,
376834,
413470,
1278768,
1283065,
1283069,
1283070,
},
["Lunatic Gaze"] = {
64163,
64164,
64167,
64168,
},
["Death Animation"] = {
64165,
},
["Extinguish All Life"] = {
64166,
},
["Titanic Storm"] = {
64171,
64172,
},
["Shattered Illusion"] = {
64173,
65238,
},
["Hodir's Protective Gaze"] = {
64174,
},
["Despawn Drakes"] = {
64183,
},
["In the Maws of the Old God"] = {
64184,
},
["Stormshield"] = {
64187,
386223,
386224,
386225,
386226,
},
["Half Heal"] = {
64188,
},
["Heartbreak"] = {
64193,
65737,
},
["Destroy the Workbench 1"] = {
64194,
},
["Destroy the Workbench 2"] = {
64196,
},
["Smash the Workbench"] = {
64197,
},
["Grovekeeper's Trance"] = {
64198,
},
["Giant Darkwater Clam"] = {
64202,
},
["Try Melee Target"] = {
64204,
},
["Life Spark"] = {
64210,
},
["Try Ranged Target"] = {
64211,
},
["Try Charge Target"] = {
64212,
},
["Overcharged"] = {
64217,
111007,
117877,
117878,
136295,
136322,
136694,
139397,
140025,
211970,
338744,
338756,
392128,
405827,
414197,
1216544,
1223114,
1223165,
},
["Overcharged Blast"] = {
64219,
},
["[DND] Defend Aura (08 seconds)"] = {
64220,
},
["[DND] Defend Aura (06 seconds)"] = {
64221,
},
["[DND] Defend Aura (07 seconds)"] = {
64222,
},
["[DND] Defend Aura (10 seconds)"] = {
64223,
},
["Stone Grip Absorb"] = {
64224,
64225,
},
["Static Charged"] = {
64227,
64236,
},
["Kadrak to Splintertree Prep"] = {
64231,
},
["Summon Brutusk III"] = {
64239,
},
["Summon Kadrak"] = {
64240,
},
["Quest Phase 2"] = {
64241,
64504,
80219,
},
["Remove Spirit Sight"] = {
64242,
},
["Kadrak Gossip Timer"] = {
64243,
},
["Withering Thicket: See Quest Invis 1"] = {
64245,
},
["Force Master Ride Brutusk 03"] = {
64264,
},
["Ride Brutusk III"] = {
64265,
},
["Hologram Freya Channel"] = {
64269,
},
["Kadrak Ride"] = {
64272,
},
["Kadrak Ride Brutusk"] = {
64293,
},
["Call Withered Ent"] = {
64306,
},
["Book of Glyph Mastery"] = {
64323,
},
["Hologram Sif Channel"] = {
64324,
},
["Special Brutusk Bowshot"] = {
64325,
},
["Brutusk Bowshot"] = {
64326,
},
["Brutusk Chain Lightning"] = {
64327,
},
["Blessing of the Thistle Bear"] = {
64329,
},
["Pet Bear"] = {
64330,
},
["Pet Crab"] = {
64331,
},
["Pet Crocolisk"] = {
64332,
},
["Pet Gorilla"] = {
64333,
},
["Pet Moth"] = {
64334,
},
["Pet Hyena"] = {
64335,
},
["Pet Sporebat"] = {
64336,
},
["Pet Tallstrider"] = {
64337,
},
["Pet Wasp"] = {
64338,
},
["Pet Turtle"] = {
64339,
},
["Blessing of the Moonstalker"] = {
64340,
},
["Blessing of the Stag"] = {
64341,
192074,
},
["Combined Efforts"] = {
64347,
},
["Hand Pulse"] = {
64348,
64352,
64536,
64537,
},
["XS-001 Constructor Bot"] = {
64351,
},
["Black Jelly"] = {
64358,
},
["Ritual Bond"] = {
64359,
},
["Brain Hurt Visual"] = {
64361,
},
["Ritual Bond Cloud"] = {
64362,
},
["Phantom Ghostfish"] = {
64366,
},
["Algalon Event Beam"] = {
64367,
1290191,
1290309,
1290401,
},
["Strength of the Pack"] = {
64369,
64381,
171114,
178149,
178150,
189715,
199184,
199186,
200922,
260057,
341222,
341223,
359768,
365338,
},
["Armistice"] = {
64373,
},
["Savage Pounce"] = {
64374,
64666,
},
["Rip Flesh"] = {
64375,
64667,
128533,
128538,
138410,
138411,
175167,
296060,
},
["Barrel Toss"] = {
64376,
64377,
106847,
106848,
116886,
116887,
118275,
279954,
333354,
333356,
471139,
471141,
},
["Shattering Throw"] = {
64380,
64382,
65940,
65941,
79883,
84817,
372399,
394352,
},
["Spinning"] = {
64385,
213361,
290247,
290267,
308596,
},
["Sentinel Blast"] = {
64389,
64392,
64678,
64679,
},
["Despawn Black Hole"] = {
64391,
},
["Mimiron Sleep Visual"] = {
64393,
64394,
},
["Quantum Strike"] = {
64395,
64592,
},
["Guardian Swarm"] = {
64396,
},
["Summon Swarming Guardian"] = {
64397,
},
["Glow Worm"] = {
64401,
},
["Forcecast Summon Nightsaber"] = {
64403,
64408,
64409,
64410,
65152,
65153,
66159,
},
["Cooldown: Creature Special 2 (20s)"] = {
64404,
136951,
},
["Blessing of Ancient Kings"] = {
64411,
186515,
},
["Phase Punch"] = {
64412,
64417,
},
["Protection of Ancient Kings"] = {
64413,
181075,
},
["Val'anyr Hammer of Ancient Kings - Equip Effect"] = {
64415,
},
["Teleport Portal Visual"] = {
64416,
},
["Phase Punch Alpha"] = {
64421,
64428,
64434,
64435,
},
["Sonic Screech"] = {
64422,
64688,
136751,
151964,
152750,
258347,
266106,
344348,
},
["Fiery Ball - Special"] = {
64433,
},
["Magnetic Core"] = {
64436,
64444,
},
["Flame Arrow Aura"] = {
64437,
},
["Magnetic Core Effect"] = {
64438,
},
["Flame Arrow"] = {
64439,
},
["Blade Warding"] = {
64440,
64442,
},
["Blade Ward"] = {
64441,
442715,
},
["Big Bang"] = {
64443,
64584,
222761,
},
["Remove Player from Phase"] = {
64445,
},
["Activate Feral Defender"] = {
64447,
64449,
},
["Activate Feral Defender Summon Trigger"] = {
64448,
},
["Summon Unleashed Dark Matter"] = {
64450,
},
["Feral Essence"] = {
64455,
},
["Feral Essence Application Removal"] = {
64456,
},
["Seeping Feral Essence"] = {
64457,
64458,
64459,
64675,
64676,
},
["Permanent Feign Death (No Anim) (Root)"] = {
64461,
},
["Drowned State"] = {
64462,
77564,
117509,
},
["Despawn Assault Bots"] = {
64463,
},
["Shadow Beacon"] = {
64465,
},
["Summon Void Zone Visual"] = {
64470,
},
["Generic Dummy (Self-Target)"] = {
64471,
},
["Strength of the Creator"] = {
64473,
64474,
64475,
},
["Throw Brutusk Boulder"] = {
64477,
},
["Feral Pounce"] = {
64478,
64669,
},
["Shadow Paws"] = {
64479,
},
["Despawn in Water"] = {
64480,
},
["Reduce Critical Strike Chance -100%"] = {
64481,
},
["Tower of Life"] = {
64482,
},
["Ascend to the Heavens"] = {
64487,
},
["Unphase Timer"] = {
64488,
},
["Feral Rush"] = {
64489,
64496,
64674,
74566,
76492,
},
["Black Knight Transform"] = {
64490,
},
["Recently Spawned"] = {
64497,
72954,
},
["Black Knight Transform 2"] = {
64498,
},
["Signal to Argent Charger"] = {
64500,
},
["Force Cast Signal to Argent Charger"] = {
64501,
},
["Water"] = {
64502,
64503,
230770,
272831,
401084,
},
["Dark Shield"] = {
64505,
301117,
352823,
407779,
},
["Shield-Breaker Counter"] = {
64507,
},
["Summon and Mount MAG"] = {
64508,
},
["Reply-Code Alpha"] = {
64510,
64581,
1290194,
1290195,
},
["Immune: Curses"] = {
64515,
},
["Mount Scale 135%"] = {
64523,
},
["Platinum Disks of Battle"] = {
64524,
},
["Platinum Disks of Sorcery"] = {
64525,
},
["Mount Scale 115%"] = {
64526,
},
["Platinum Disks of Swiftness"] = {
64527,
},
["Melt Ice"] = {
64528,
64540,
64543,
},
["Check for Players"] = {
64547,
70331,
70332,
109022,
109035,
168926,
169071,
225848,
312056,
312057,
337599,
},
["Aegis of the Shatterspear"] = {
64549,
},
["Shattershield Arrow"] = {
64550,
},
["[DND] Defend Aura (05 seconds)"] = {
64553,
},
["Insane Periodic"] = {
64554,
64555,
},
["Last Stand of the Shatterspear"] = {
64557,
},
["Throw Bucket of Water"] = {
64558,
64732,
113949,
130754,
160170,
258656,
},
["Summon Flames Spread Trigger"] = {
64562,
},
["Summon Flames Initial"] = {
64563,
64567,
},
["Summon Flames Spread"] = {
64564,
},
["Astranaar's Burning!: Smoke"] = {
64565,
},
["Blood Reserve"] = {
64568,
64569,
},
["Flame Suppressant"] = {
64570,
65192,
},
["Blood Draining"] = {
64571,
64579,
},
["Astranaar's Burning!: See Invisibility 01"] = {
64572,
},
["Astranaar's Burning!: Invisibility"] = {
64573,
},
["Astranaar's Burning!: See Invisibility 02"] = {
64574,
},
["Taxi - Splintertree to Zoramgar"] = {
64575,
},
["Court of Bones Phase Shift"] = {
64576,
},
["Splintertree to Zoramgar"] = {
64577,
},
["Return Fire: Quest Complete"] = {
64578,
},
["Algalon Event Beam Climax"] = {
64580,
1290192,
1290317,
1290402,
},
["Emergency Mode"] = {
64582,
65101,
},
["Court of Bones Prep"] = {
64583,
},
["Nature Bomb"] = {
64587,
64600,
64604,
64606,
64648,
64650,
},
["Brazier Smoke"] = {
64601,
},
["Summon Possessed Vengeful Protector"] = {
64602,
},
["Forcecast Summon Vengeful Protector"] = {
64603,
},
["Summon Ashenvale Oak Focus"] = {
64608,
},
["Summon Ashenvale Oak"] = {
64609,
},
["Self-Destruction"] = {
64610,
64611,
64612,
64613,
},
["Eject Passenger 4"] = {
64614,
64632,
290116,
},
["Snow Mound Particles"] = {
64615,
},
["Deafening Siren"] = {
64616,
84151,
},
["Fire Search"] = {
64617,
64618,
},
["Water Spray"] = {
64619,
251696,
405440,
405621,
430856,
},
["Summon Fire Bot Trigger"] = {
64620,
},
["Summon Fire Bot"] = {
64621,
64622,
},
["Frost Bomb"] = {
64623,
64624,
64625,
64627,
69845,
69846,
70521,
266155,
266156,
266158,
314869,
314874,
386781,
386881,
386910,
390612,
390614,
1260171,
1260194,
},
["Eject Passenger 5"] = {
64633,
71767,
290117,
},
["Eject Passenger 6"] = {
64634,
},
["Eject Passenger 7"] = {
64635,
},
["Eject Passenger 8"] = {
64636,
},
["Shield of the Winter Revenant"] = {
64644,
},
["Corrupted Wisdom"] = {
64646,
},
["Snow Blindness"] = {
64647,
64654,
},
["Reduce Parry Chance 100%"] = {
64651,
},
["Blue Skeletal Warhorse"] = {
64656,
},
["White Kodo"] = {
64657,
},
["Venomhide Ravasaur"] = {
64659,
},
["First Aid Kit"] = {
64660,
400397,
},
["Loaned Wind Rider"] = {
64665,
64761,
64762,
},
["Magnetic Field"] = {
64668,
120099,
120100,
120101,
120102,
120118,
120119,
314455,
314458,
314464,
},
["Throw Fire Bomb"] = {
64671,
},
["Throw Fire Bomb Periodic Aura"] = {
64672,
},
["Focused Laser"] = {
64683,
64684,
64685,
64687,
64691,
86956,
87115,
},
["Focused Laser Visual"] = {
64690,
},
["Squeezed Lifeless"] = {
64702,
64708,
},
["Summon Clockwork Mechanic"] = {
64703,
},
["Scale of Fates"] = {
64707,
},
["Overhead Smash Tremor"] = {
64710,
64715,
},
["Living Flame"] = {
64712,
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
["Flame of the Heavens"] = {
64713,
64714,
},
["[DND] ReadyJoust Pose Aura"] = {
64718,
},
["Flame Emission"] = {
64720,
64721,
},
["Focused Eyebeam Immune Mechanic"] = {
64722,
},
["[DND] ReadyJoust Pose Effect"] = {
64723,
},
["Superheated Winds"] = {
64724,
64737,
64746,
66277,
66278,
76157,
},
["Emerald Choker"] = {
64725,
},
["Sky Sapphire Amulet"] = {
64726,
},
["Runed Mana Band"] = {
64727,
},
["Scarlet Signet"] = {
64728,
},
["Frostguard Drape"] = {
64729,
},
["Cloak of Crimson Snow"] = {
64730,
},
["Sea Turtle"] = {
64731,
},
["Item - Death Knight T8 Melee 2P Bonus"] = {
64735,
},
["Item - Death Knight T8 Melee 4P Bonus"] = {
64736,
},
["Show of Faith"] = {
64738,
64739,
},
["Energy Sap"] = {
64740,
64747,
64863,
64876,
413813,
},
["Pandora's Plea"] = {
64741,
64742,
},
["Item - Death Knight T8 Tank 2P Bonus"] = {
64744,
},
["Item - Death Knight T8 Tank 4P Bonus"] = {
64745,
64748,
},
["Return to Astranaar!"] = {
64750,
},
["Loaner Mount Dispel"] = {
64751,
},
["Item - Druid T8 Feral 2P Bonus"] = {
64752,
},
["Kologarn Arm Respawn Visual"] = {
64753,
},
["Item - Druid T8 Feral 4P Bonus"] = {
64754,
},
["Item - Druid T8 Restoration 2P Bonus"] = {
64756,
},
["Item - Druid T8 Restoration 4P Bonus"] = {
64760,
},
["Heart of Iron"] = {
64763,
},
["The General's Heart"] = {
64764,
64765,
},
["Laser Barrage"] = {
64766,
64769,
},
["Damaged"] = {
64770,
67323,
123818,
141340,
278402,
284433,
292841,
295519,
295520,
295524,
295525,
295526,
295528,
296738,
296739,
296740,
304473,
359696,
364440,
405319,
1282767,
1295794,
},
["Fuse Armor"] = {
64771,
64821,
78127,
78128,
},
["Comet's Trail"] = {
64772,
64786,
},
["Fused Armor"] = {
64774,
},
["Sif Transform"] = {
64778,
},
["Charged Leap"] = {
64779,
64781,
64788,
64822,
},
["[DND] Joust Music"] = {
64780,
},
["Taxi - Azshara Entrance to Mor'shan Ramparts"] = {
64782,
},
["Displacement Device"] = {
64783,
},
["[DND] Herald Music"] = {
64787,
},
["Azshara Entrance to Mor'Shan Ramparts Taxi Spell"] = {
64789,
},
["Blood of the Old God"] = {
64790,
64792,
},
["[DND] No Music"] = {
64794,
64857,
75766,
75783,
},
["[DND] Dalaran -> Argent Tournament"] = {
64795,
},
["[DND] NPC Whisper"] = {
64798,
},
["Wrathstone"] = {
64800,
},
["Murloc Bomb Bot Control End"] = {
64802,
},
["Bested Darnassus"] = {
64805,
},
["[DND] NPC Whisper - Balance"] = {
64806,
},
["[DND] NPC Whisper - Lance"] = {
64807,
},
["Bested the Exodar"] = {
64808,
},
["Bested Gnomeregan"] = {
64809,
},
["Bested Ironforge"] = {
64810,
},
["Bested Orgrimmar"] = {
64811,
},
["Bested Sen'jin"] = {
64812,
},
["Bested Silvermoon City"] = {
64813,
},
["Bested Stormwind"] = {
64814,
},
["Bested Thunder Bluff"] = {
64815,
},
["Bested the Undercity"] = {
64816,
},
["Item - Druid T8 Balance 2P Bonus"] = {
64818,
},
["Devastating Leap"] = {
64819,
64820,
64942,
64943,
126902,
126903,
211835,
211852,
211863,
398676,
398678,
398829,
398938,
406287,
406289,
406291,
406363,
406382,
408117,
408959,
410417,
410418,
413114,
418125,
418126,
420960,
420961,
},
["Elune's Wrath"] = {
64823,
103919,
238519,
357439,
422534,
},
["Item - Druid T8 Balance 4P Bonus"] = {
64824,
},
["[DND] No Music - Trigger"] = {
64826,
},
["Murloc Kill Credit (Force spell to player)"] = {
64827,
},
["Threat Wipe Test"] = {
64828,
},
["[DND] Bested Trigger Gnomeregan"] = {
64830,
},
["[DND] Bested Trigger Darnassus"] = {
64831,
},
["[DND] Bested Trigger Ironforge"] = {
64832,
},
["[DND] Bested Trigger Orgrimmar"] = {
64833,
},
["[DND] Bested Trigger Sen'jin"] = {
64834,
},
["[DND] Bested Trigger Silvermoon"] = {
64835,
},
["[DND] Bested Trigger Stormwind"] = {
64836,
},
["[DND] Bested Trigger Thunder Bluff"] = {
64837,
},
["[DND] Bested Trigger Exodar"] = {
64838,
},
["[DND] Bested Trigger Undercity"] = {
64839,
},
["Flaming Fists"] = {
64842,
169804,
175341,
175345,
246907,
},
["Divine Hymn"] = {
64843,
64844,
70619,
125562,
131773,
282667,
282668,
},
["Runed Flame Jets"] = {
64847,
64988,
},
["Flaming Rune"] = {
64851,
64852,
64989,
64990,
},
["Summon Assassin Aura"] = {
64853,
},
["Item - Hunter T8 2P Bonus"] = {
64854,
},
["Item - Hunter T8 4P Bonus"] = {
64860,
},
["Precision Shots"] = {
64861,
},
["Summon Assassin"] = {
64862,
231604,
231620,
233221,
233235,
233236,
238646,
348745,
349921,
350062,
350064,
},
["Runic Explosion"] = {
64864,
64945,
},
["Runic Etched Flame"] = {
64865,
64946,
},
["Flaming Rune Stalker Periodic Trigger"] = {
64866,
64947,
},
["Item - Mage T8 2P Bonus"] = {
64867,
},
["Praxis"] = {
64868,
},
["Item - Mage T8 4P Bonus"] = {
64869,
},
["Sapper Explosion"] = {
64873,
64875,
},
["Harden Fists"] = {
64877,
},
["Item - Paladin T8 Retribution 2P Bonus"] = {
64878,
},
["Item - Paladin T8 Retribution 4P Bonus"] = {
64879,
},
["[DND] Squire Shut Off"] = {
64880,
},
["Item - Paladin T8 Protection 2P Bonus"] = {
64881,
},
["Item - Paladin T8 Protection 4P Bonus"] = {
64882,
},
["Aegis"] = {
64883,
67631,
},
["[DND] Bested Any Fireworks"] = {
64885,
},
["[DND] Squire Cry"] = {
64886,
},
["[DND] Squire Laugh"] = {
64887,
},
["Item - Paladin T8 Holy 2P Bonus"] = {
64890,
},
["Holy Mending"] = {
64891,
196779,
196781,
391154,
391156,
},
["[DND] Bested Argent Crusade"] = {
64892,
},
["[DND] Bested Trigger Argent Crusade"] = {
64893,
},
["Orc Child's Crying"] = {
64894,
},
["Item - Paladin T8 Holy 4P Bonus"] = {
64895,
},
["[DND] Player Lost  - Trigger"] = {
64896,
},
["Fuse Metal"] = {
64897,
64968,
223068,
},
["Instakill Arachnopod"] = {
64898,
64900,
},
["Symbol of Hope"] = {
64901,
265144,
},
["Fusion"] = {
64902,
64969,
145132,
145765,
},
["Fuse Lightning"] = {
64903,
64970,
},
["Item - Priest T8 Shadow 2P Bonus"] = {
64906,
},
["Devious Mind"] = {
64907,
},
["Item - Priest T8 Shadow 4P Bonus"] = {
64908,
},
["Item - Priest T8 Healer 2P Bonus"] = {
64910,
},
["Disciplined Power"] = {
64911,
},
["Item - Priest T8 Healer 4P Bonus"] = {
64912,
},
["Item - Rogue T8 2P Bonus"] = {
64914,
},
["Item - Rogue T8 4P Bonus"] = {
64915,
},
["Item - Shaman T8 Enhancement 2P Bonus"] = {
64916,
},
["Item - Shaman T8 Enhancement 4P Bonus"] = {
64917,
},
["Item - Shaman T8 Restoration 2P Bonus"] = {
64921,
},
["Item - Shaman T8 Restoration 4P Bonus"] = {
64922,
},
["Summon Possessed Murloc Bomb"] = {
64923,
},
["Forcecast Summon Murloc Bomb"] = {
64924,
},
["Item - Shaman T8 Elemental 2P Bonus"] = {
64925,
},
["Deadly Gladiator's Frost Wyrm"] = {
64927,
},
["Item - Shaman T8 Elemental 4P Bonus"] = {
64928,
},
["Item - Warlock T8 2P Bonus"] = {
64931,
},
["Item - Warlock T8 4P Bonus"] = {
64932,
},
["Item - Warrior T8 Protection 2P Bonus"] = {
64933,
},
["Item - Warrior T8 Protection 4P Bonus"] = {
64934,
64936,
},
["Item - Warrior T8 Melee 2P Bonus"] = {
64938,
},
["Item - Warrior T8 Melee 4P Bonus"] = {
64939,
},
["Cosmetic - Lightning Cloud Low"] = {
64965,
},
["Ice Turret"] = {
64966,
},
["Lightning Field"] = {
64972,
132724,
132731,
136717,
136718,
137376,
137990,
138003,
309747,
378459,
378460,
},
["Black Skeletal Horse"] = {
64977,
},
["Summon Random Vanquished Tentacle"] = {
64981,
282131,
},
["Summon Vanquished Crusher Tentacle"] = {
64982,
},
["Summon Vanquished Constrictor Tentacle"] = {
64983,
},
["Summon Vanquished Corruptor Tentacle"] = {
64984,
},
["Ride the Lightning"] = {
64986,
204357,
263821,
289874,
390397,
427337,
1257319,
},
["Big Blizzard Bear [PH]"] = {
64992,
64993,
},
["Summon Azeroth"] = {
64994,
97460,
},
["Berserk VO Trigger"] = {
64995,
},
["Reorigination"] = {
64996,
369060,
369178,
369180,
},
["Arrival"] = {
64997,
330312,
333681,
346543,
372112,
387208,
404051,
405212,
405320,
406813,
},
["Meteoric Inspiration"] = {
64999,
65000,
},
["Orc-hair Braid"] = {
65001,
},
["Sif's Remembrance"] = {
65002,
},
["Memories of Love"] = {
65003,
},
["Alacrity of the Elements"] = {
65004,
65005,
},
["Eye of the Broodmother"] = {
65006,
65007,
},
["Ride Thessera"] = {
65009,
65423,
},
["Spell Cost Reduction"] = {
65010,
91171,
},
["Furnace Stone"] = {
65011,
},
["Royal Seal of King Llane"] = {
65012,
},
["Pyrite Infusion"] = {
65013,
65014,
},
["Deforestation Credit"] = {
65015,
},
["Flame Breath Achievement"] = {
65016,
},
["Generic Quest Invisibility \"4,\" Quest"] = {
65017,
},
["Generic Quest Invisibility Detection 0 (DND)"] = {
65018,
},
["Mjolnir Runestone"] = {
65019,
65020,
},
["New Auberdine: See Quest Invis 4"] = {
65021,
},
["[DND] Master Ends Duel"] = {
65022,
},
["Guardian Swarm Focus"] = {
65029,
},
["321-Boombot Aura"] = {
65032,
},
["Constricting Rend"] = {
65033,
},
["Acidic Poison"] = {
65035,
},
["[DND] Create Tournament Brew"] = {
65036,
},
["[DND] Toss Tournament Brew"] = {
65039,
},
["Not-So-Friendly Fire"] = {
65040,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Prison of Yogg-Saron Teleport"] = {
65042,
},
["Withers"] = {
65046,
},
["Lighthouse Credit"] = {
65054,
},
["Magni Statue Credit"] = {
65055,
},
["Malfurion Visit Credit"] = {
65056,
},
["Ratchet Docks Credit"] = {
65057,
},
["Cairne Pyre Credit"] = {
65058,
},
["Sylvanas Visit Credit"] = {
65059,
},
["Twilight Bolt"] = {
65060,
78129,
84883,
103776,
103777,
186975,
343118,
343120,
343121,
},
["Ulduar Tram Teleport"] = {
65061,
},
["Emerald Barrage"] = {
65063,
},
["Defense Matrix"] = {
65070,
154916,
245259,
263868,
346579,
348080,
348081,
350419,
350827,
354682,
354686,
412737,
412738,
448230,
},
["Chained to Stables"] = {
65072,
},
["Trash Compactor"] = {
65073,
65106,
466336,
466337,
467109,
467132,
467135,
},
["Tower of Flames"] = {
65075,
},
["Tower of Storms"] = {
65076,
},
["Tower of Frost"] = {
65077,
65079,
},
["Compacted"] = {
65078,
65105,
},
["Cut Scrap Metal"] = {
65080,
65104,
},
["Breaking the Chains"] = {
65086,
},
["Salvage Saws Visual"] = {
65087,
},
["Scrapbot Sawblade"] = {
65088,
},
["Sawblades"] = {
65089,
65090,
65102,
65103,
},
["Sawblades Sound Periodic Effect"] = {
65093,
},
["Sawblades Sound Periodic"] = {
65094,
},
["Elevator Knockback"] = {
65096,
65100,
},
["Thunder Peak: Invisibility - Alliance"] = {
65097,
},
["Thunder Peak: See Invisibility - Alliance"] = {
65098,
},
["Deploy Salvage Saws"] = {
65099,
},
["Kill All Constructs"] = {
65109,
},
["Construct Hittin' Ya"] = {
65110,
65111,
},
["Cone Spell"] = {
65112,
},
["Gift of the Earth"] = {
65115,
65132,
},
["Vault of Archavon Closure Warning"] = {
65124,
},
["Capturing"] = {
65125,
84743,
97372,
97383,
97388,
97389,
98322,
98323,
98324,
112934,
124491,
124492,
133444,
156098,
166018,
184226,
184227,
184275,
184276,
190009,
190016,
223600,
244197,
253820,
253821,
253823,
253824,
254316,
255257,
255988,
256486,
256505,
258306,
317255,
318148,
319460,
321450,
332571,
334690,
334940,
334950,
335011,
336121,
336122,
336187,
345178,
357094,
471344,
1224403,
1231088,
1239174,
1280652,
},
["Darkshore Wisp Sparkle"] = {
65127,
},
["Dead Target Missile Bug"] = {
65131,
},
["Summon Shatterspear Raider"] = {
65136,
},
["Malygos Periodic Aura"] = {
65137,
},
["Summon Keristrasza Vehicle"] = {
65138,
},
["Ride Keristrasza"] = {
65140,
},
["Generic Phase Shift 1"] = {
65141,
},
["Shatterspear Pass: See Quest Invis 1"] = {
65144,
},
["Shatterspear Pass: See Quest Invis 2"] = {
65145,
},
["Create Seed of Earth"] = {
65154,
},
["Phase 2 Transform"] = {
65157,
},
["Strengthened Iron Roots Summon Effect"] = {
65158,
},
["Strengthened Iron Roots Summon Trigger"] = {
65159,
},
["Iron Roots Summon Effect"] = {
65160,
},
["Iron Roots Summon Trigger"] = {
65161,
},
["Player Ride Keristrasza"] = {
65162,
},
["Speed Up"] = {
65163,
82560,
220188,
260943,
281258,
294701,
314489,
372702,
372703,
},
["Twilight Portal"] = {
65164,
95012,
95013,
95014,
95209,
95210,
98094,
98109,
},
["[DND] Combatant Stun Aura"] = {
65165,
},
["Put Out The Fire: Summon Freezing Surger"] = {
65171,
},
["Thunder Peak: Invisibility - Horde"] = {
65175,
},
["Thunder Peak: See Invisibility - Horde"] = {
65176,
},
["[DND] Trigger End Combat"] = {
65177,
},
["Freezing Surger"] = {
65178,
},
["Shatterspear Pass: Quest Invisibility 1"] = {
65180,
},
["Phase Shift 1: Shatterspear Pass"] = {
65181,
},
["Summon Venomhide Hatchling"] = {
65183,
},
["Red Dragon Fireball Periodic"] = {
65185,
},
["Vortex: Summon Whirling Vortex"] = {
65186,
},
["Whirling Vortex"] = {
65187,
},
["Darkshore Protection"] = {
65188,
},
["[DND] Defend Aura (09 seconds)"] = {
65190,
},
["Consumed"] = {
65191,
85261,
100932,
245024,
250464,
389068,
445794,
445795,
453865,
453938,
453939,
453940,
459285,
459286,
459419,
459428,
1263995,
1263997,
1299588,
},
["Protected from the Consumption"] = {
65193,
},
["Defend the Tree!: Character Script Cast From Gossip"] = {
65194,
},
["Create Mystlash Oil"] = {
65196,
},
["Feed Venomhide Hatchling"] = {
65200,
65258,
65265,
},
["Ghostly Cosmetic"] = {
65202,
188272,
282117,
287328,
288296,
290508,
290565,
291175,
291176,
291177,
317493,
326088,
332899,
336751,
414412,
425486,
429079,
431487,
474318,
1263251,
1295163,
},
["Throw Oil"] = {
65203,
125413,
125415,
},
["The Beast Unleashed"] = {
65204,
},
["Destabilization Matrix"] = {
65206,
65210,
},
["Disrupting the Artifact"] = {
65207,
},
["Wither Periodic"] = {
65212,
},
["Throw Oil Aura"] = {
65213,
},
["Lordly Immolate"] = {
65214,
},
["Infernal Conflagration"] = {
65215,
},
["Vortex Vengeance"] = {
65216,
},
["Summon Lighthouse Beam"] = {
65217,
},
["Clear Fires"] = {
65224,
65229,
65354,
},
["Sky Lightning"] = {
65231,
},
["Extinguish Flames"] = {
65232,
74359,
103160,
169833,
},
["Return to The Vortex"] = {
65233,
},
["Vortex: Whirling Vortex Ride Up & Down Aura"] = {
65234,
},
["Teleport to Safety"] = {
65235,
220882,
303045,
303046,
303049,
303050,
450411,
1287043,
1287044,
},
["Charges Remaining: Summon Satchel Charge A"] = {
65236,
},
["Vortex: Lord Magmathar Kill Credit"] = {
65237,
},
["Really Well Fed"] = {
65247,
},
["Roiling Seas"] = {
65249,
257073,
257079,
257084,
257265,
},
["Worm Hole"] = {
65250,
},
["Worm Hole Trigger"] = {
65251,
},
["Mixture of Endless Rage"] = {
65252,
},
["Mixture of the Frost Wyrm"] = {
65253,
},
["Mixture of Pure Mojo"] = {
65254,
},
["Mixture of Stoneblood"] = {
65255,
},
["Awoken"] = {
65257,
392453,
},
["Yoth'al Appears"] = {
65259,
},
["Threaten Yoth'al"] = {
65261,
},
["Gear Scaling"] = {
65266,
65635,
65636,
66666,
66667,
66668,
87852,
91401,
},
["Constructing"] = {
65273,
65275,
1285756,
},
["Construction Cloud"] = {
65274,
},
["Singed"] = {
65280,
194365,
196232,
244091,
245097,
411118,
424595,
1214695,
1220867,
},
["Ping for Artifact"] = {
65300,
},
["Venomhide Raptor Daily Counter"] = {
65302,
},
["Equip Flamethrower"] = {
65303,
},
["Artifact Pings Back"] = {
65305,
},
["Summon Buried Treasure Pile"] = {
65306,
},
["Titan's Terminal Quest Complete"] = {
65310,
},
["Supermassive Fail"] = {
65311,
},
["Black Hole Credit"] = {
65312,
},
["Cosmetic - Polymorph Impact Visual"] = {
65313,
},
["In the Hands of the Perverse: See Invisibility Quest 2"] = {
65314,
},
["In the Hands of the Perverse: See Invisibility Quest 1"] = {
65315,
},
["In the Hands of the Perverse: Quest Invisibility 1"] = {
65316,
},
["In the Hands of the Perverse: Quest Invisibility 2"] = {
65317,
},
["In the Hands of the Perverse: See Invisibility Switch 1"] = {
65318,
},
["In the Hands of the Perverse: See Invisibility Switch 2"] = {
65319,
},
["Taxi - Zoramgar to Hellscream's Watch"] = {
65320,
},
["Zoramgar to Hellscream's Watch"] = {
65321,
},
["Ride Vehicle Kologarn Arms"] = {
65343,
},
["Consumed by Artifact"] = {
65344,
},
["Proximity Mine"] = {
65345,
65346,
156379,
167311,
},
["Unbound Fire Elemental Visual"] = {
65348,
},
["Call for Oracle Orphan"] = {
65352,
},
["Call for Wolvar Orphan"] = {
65353,
},
["Devouring Fog"] = {
65356,
},
["Calico Cat"] = {
65358,
},
["Oracle Orphan Whistle"] = {
65359,
},
["Wolvar Orphan Whistle"] = {
65360,
},
["Summon Energized Soothing Totem"] = {
65361,
},
["Occupied Seashell"] = {
65364,
},
["Fire Elemental Remnant"] = {
65366,
65367,
65368,
},
["Fire Elemental Rager"] = {
65369,
},
["Face Nearest Player"] = {
65371,
},
["Summon Possessed Ancient Grove Hippogryph"] = {
65372,
},
["Protect Wildlife"] = {
65373,
},
["Matron Aria Credit"] = {
65374,
},
["Grizzlemaw Credit"] = {
65378,
65379,
},
["Curious Oracle Hatchling"] = {
65381,
},
["Curious Wolvar Pup"] = {
65382,
},
["Mount Hippogryph Cue"] = {
65383,
},
["Ride Grove Hippogryph"] = {
65384,
},
["Grove Hippogryph Takes Off"] = {
65385,
},
["Honor the Dead"] = {
65386,
65495,
},
["Bronze Dragonsrhine Credit"] = {
65391,
},
["Bronze Dragonshrine Credit"] = {
65392,
},
["Flowers of the Dead"] = {
65393,
},
["Ping Passenger One"] = {
65394,
187543,
},
["Shade of Shadumbra"] = {
65396,
},
["Eye of the Vortex - Detect Quest Invisibility 1"] = {
65397,
},
["Eye of the Vortex - Detect Quest Invisibility 2"] = {
65398,
},
["Eye of the Vortex - Detect Quest Invisibility 3"] = {
65399,
},
["Food Coma"] = {
65400,
},
["Force Player to Summon Mount"] = {
65401,
},
["Return to Raynewood Retreat!"] = {
65404,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport"] = {
65405,
},
["Goddess's Boon"] = {
65408,
},
["Into the Nightmare"] = {
65409,
},
["Defend the Tree!: Shade of Shadumbra's Low Health Boss Emote"] = {
65413,
},
["Warsong Demolisher Explodes"] = {
65417,
},
["Force Cast Ride Thessera (Cave)"] = {
65424,
},
["Eye of the Vortex - Detect Quest Invisibility 4"] = {
65425,
},
["On the Prowl"] = {
65426,
},
["Summon High Oracle Soo-roo"] = {
65428,
},
["Artifact Explode"] = {
65429,
},
["Summon Elder Kekek"] = {
65430,
},
["Dan's Change Vehicle"] = {
65431,
},
["Tendril from Below: Base Effect"] = {
65432,
},
["Throw Tweedle's Explosive"] = {
65433,
65550,
},
["Submerge & Despawn"] = {
65434,
},
["Rebuild Artifact"] = {
65435,
},
["Pint-Sized Pink Elekk"] = {
65436,
65437,
},
["Broken Wagon Explosion"] = {
65438,
},
["Furious Gladiator's Frost Wyrm"] = {
65439,
},
["Explode Wagon:Beam"] = {
65440,
},
["Remove See Invis"] = {
65445,
99671,
},
["Tendril from Below: Constrict Cover"] = {
65447,
},
["Tendril from Below: Constrict Ride Vehicle"] = {
65448,
},
["Master's Glaive Intelligence Credit"] = {
65449,
65463,
},
["Constrict"] = {
65450,
71816,
78340,
151800,
},
["Using MiniZep Controller"] = {
65451,
},
["Wind's Embrace"] = {
65453,
},
["Bread of the Dead"] = {
65454,
},
["Explode Demon Trigger"] = {
65456,
},
["Explode Demon Shrink"] = {
65457,
},
["Defend the Tree!: Shade of Shadumbra's Boss Emote Controller"] = {
65458,
},
["Spirit Candle"] = {
65459,
65460,
},
["Blastranaar Ride"] = {
65461,
},
["Explode Demon Shrink Countdown"] = {
65462,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport Controller"] = {
65464,
},
["Defend the Tree!: Quest Completion - Exit Shade of Shadumbra"] = {
65465,
},
["Ride Caravan Kodo"] = {
65466,
},
["Explode Demon Trigger Countdown"] = {
65467,
},
["Ride Wind Rider"] = {
65469,
},
["Force Master Ride Wind Rider"] = {
65470,
},
["Summon Wind Rider"] = {
65478,
333254,
398238,
403029,
},
["Return to Base!"] = {
65481,
},
["Drop From Phase"] = {
65484,
},
["Mount Caravan Kodo Cue (Part 01)"] = {
65485,
},
["Summon Kodo Part 1"] = {
65486,
},
["Mount Up"] = {
65487,
65671,
66777,
66786,
69330,
73896,
74166,
78633,
96561,
116548,
116669,
118666,
161197,
164013,
316321,
340018,
356307,
429598,
},
["Throw Explosive"] = {
65489,
117631,
},
["Armed and Dangerous"] = {
65491,
},
["Giddyap"] = {
65493,
96609,
96745,
},
["Call a Pack Kodo"] = {
65494,
},
["Summon Angry Razormane Raider"] = {
65496,
},
["Quest Invisibility Detection 3"] = {
65497,
},
["See Invis Quest Aura"] = {
65498,
},
["Quest Invisibility 3"] = {
65499,
},
["Summon Winterfin Playmate"] = {
65500,
},
["Summon Snowfall Playmate"] = {
65501,
},
["Playmates Credit"] = {
65502,
65503,
},
["Constellation Phase Trigger"] = {
65508,
},
["Constellation Phase Effect"] = {
65509,
},
["Gossip NPC Appearance - Brewfest"] = {
65511,
},
["Ping Oracle Orphan"] = {
65512,
},
["Ping Wolvar Orphan"] = {
65513,
},
["Cleanse Elune's Tear"] = {
65514,
},
["Krolg's Hut: Area Applied Force Reaction"] = {
65515,
},
["Summon Sentinel Huntress"] = {
65517,
},
["Cosmetic - Moonfire Visual (Impact Only - Large)"] = {
65518,
},
["A Trip to the Moonwell: Cleanse Elune's Tear 02"] = {
65519,
},
["Gossip NPC Appearance - Winter Veil"] = {
65522,
},
["Gossip NPC Appearance - Default"] = {
65523,
},
["Gossip NPC Appearance - Lunar Festival"] = {
65524,
},
["Gossip NPC Appearance - Hallow's End"] = {
65525,
},
["Gossip NPC Appearance - Midsummer"] = {
65526,
},
["Gossip NPC Appearance - Spirit of Competition"] = {
65527,
},
["Gossip NPC Appearance - Pirates' Day"] = {
65528,
},
["Gossip NPC Appearance - Day of the Dead (DotD)"] = {
65529,
},
["Sentinel Kill Credit"] = {
65530,
},
["Alexstrasza Credit"] = {
65531,
65532,
},
["Playing Possum"] = {
65535,
},
["Thrower Kill Credit"] = {
65537,
},
["Summon Thrower"] = {
65538,
},
["Ping Thrower"] = {
65539,
},
["Ban'ethil Barrow Den: See Quest Invis 1"] = {
65548,
},
["Ban'ethil Barrow Den: See Quest Invis 2"] = {
65549,
},
["Blastranaar Impact"] = {
65551,
},
["CSA Dummy Effect Self 2"] = {
65552,
},
["CSA Dummy Effect Self 3"] = {
65553,
},
["CSA Dummy Effect Self 4"] = {
65554,
},
["CSA Dummy Effect Self 5"] = {
65555,
},
["Dismount Caravan Kodo Cue (Part 01)"] = {
65557,
},
["Guiding Mist Visual"] = {
65558,
},
["Summon Guiding Mist"] = {
65560,
},
["AICast Summon Guiding Mist"] = {
65562,
},
["CSA Dummy Effect Self 6"] = {
65563,
},
["Great One Credit"] = {
65564,
},
["Hemet Credit"] = {
65565,
},
["Summon Blastraaar Bunny"] = {
65568,
},
["Tendril from Below: Constrict Cover vs. NPC"] = {
65569,
},
["Crystal Offering"] = {
65571,
},
["Gossip NPC - Sanctuary Check"] = {
65572,
},
["Startled"] = {
65575,
336649,
361179,
},
["Pelted!"] = {
65576,
67531,
},
["Right in the eye!"] = {
65578,
},
["Land Thessera"] = {
65579,
},
["Grol'dom Net"] = {
65580,
},
["Snared in Net"] = {
65581,
},
["Holding Air Rifle"] = {
65582,
},
["Remove Phase"] = {
65583,
},
["Growth of Nature"] = {
65584,
},
["Pellet Point!"] = {
65591,
},
["[DND] Pellet Point Visual"] = {
65592,
},
["[DND] Pellet Points Visual Max"] = {
65593,
},
["Cancel Stone Grip"] = {
65594,
},
["Summon Hogtied Razormane"] = {
65595,
},
["Hogtied Razormane Rope"] = {
65596,
},
["Light Bomb"] = {
65598,
},
["Get a Hogtied Razormane"] = {
65599,
},
["Hit Me"] = {
65600,
100446,
},
["Dragging a Razormane"] = {
65601,
},
["Vengeance of Elune"] = {
65602,
241238,
},
["Deliver Hogtied Razormane"] = {
65603,
},
["Summon Ally of Nature"] = {
65604,
},
["Bursting Seed"] = {
65605,
65624,
},
["Moonlight Heal"] = {
65606,
},
["Synthebrew Goggles"] = {
65607,
},
["Razormane Dragging Aura"] = {
65608,
},
["w"] = {
65609,
},
["Razormane Dragging Trigger"] = {
65610,
},
["Throw Ragdoll"] = {
65611,
65613,
65614,
},
["Corrupted Heart"] = {
65615,
300435,
},
["Hold Ragdoll"] = {
65616,
},
["Hold Ragdoll State"] = {
65617,
},
["Question Me"] = {
65618,
},
["Kick Me"] = {
65619,
},
["Punch Me"] = {
65620,
},
["Tickle Me"] = {
65621,
},
["Dartol's Rod"] = {
65622,
65752,
},
["Bow to Me"] = {
65623,
},
["Saintly"] = {
65628,
},
["Nasty"] = {
65629,
},
["Starfall State Visual"] = {
65630,
74265,
},
["Sunny"] = {
65631,
333570,
420164,
1256770,
},
["Eclipse Visual"] = {
65632,
},
["Arcane Cast Visual"] = {
65633,
},
["Charm Break Hardcoded"] = {
65634,
},
["Great Red Elekk"] = {
65637,
},
["Swift Moonsaber"] = {
65638,
},
["Swift Red Hawkstrider"] = {
65639,
},
["Swift Gray Steed"] = {
65640,
},
["Great Golden Kodo"] = {
65641,
},
["Turbostrider"] = {
65642,
},
["Swift Violet Ram"] = {
65643,
},
["Swift Purple Raptor"] = {
65644,
},
["White Skeletal Warhorse"] = {
65645,
},
["Swift Burgundy Wolf"] = {
65646,
},
["Prankster's Stink Bomb"] = {
65649,
},
["Astranaar Sentinel Bowshot"] = {
65650,
},
["Stink Bomb Trigger"] = {
65652,
},
["Stink Bomb Missile"] = {
65653,
},
["Summon Doomchucker"] = {
65655,
},
["Summon Shade of the Kaldorei"] = {
65656,
65668,
65672,
65674,
65676,
},
["Forcecast Summon Shade of the Kaldorei"] = {
65657,
65678,
65679,
65680,
65681,
},
["No Pennant"] = {
65659,
},
["Summon Kodo Part 2"] = {
65662,
},
["Call a Pack Kodo 2"] = {
65663,
},
["Venomhide Raptor 1.25"] = {
65664,
},
["Venomhide Raptor 1.50"] = {
65665,
},
["Venomhide Raptor 1.75"] = {
65666,
},
["Mount Caravan Kodo Cue (Part 02)"] = {
65669,
},
["Blue War Fuel"] = {
65673,
},
["Filled Up"] = {
65675,
65677,
},
["Warbot"] = {
65682,
},
["Red War Fuel"] = {
65683,
},
["Dark Essence"] = {
65684,
272277,
},
["[DND] Warbot Lightning"] = {
65685,
65718,
},
["Light Essence"] = {
65686,
},
["[DND] Warbot - Periodic Aura -  Lightning - Red"] = {
65687,
},
["Flooz Interrupt"] = {
65688,
},
["[DND] Warbot - Periodic Aura - Lightning Blue"] = {
65689,
},
["[DND] Warbot - Periodic Trigger - Blue"] = {
65690,
},
["[DND] Warbot - Periodic Aura - Blue"] = {
65691,
},
["Summon Burning Blade"] = {
65692,
96513,
96786,
},
["[DND] Warbot - Trigger - Move To Battle-Bot"] = {
65693,
},
["[DND] Warbot Melee"] = {
65694,
},
["Dismount Caravan Kodo Cue (Part 02)"] = {
65695,
},
["Summon Chase Target"] = {
65696,
65701,
96783,
96784,
96938,
96939,
},
["The Skunkworks/Silverwind Refuge: See Invisibility - Alliance"] = {
65697,
},
["[DND] Warbot - Periodic Aura - Red"] = {
65698,
},
["[DND] Warbot - Periodic Trigger - Red"] = {
65699,
},
["Flooz Test"] = {
65700,
},
["Summon Chase Targets Cue"] = {
65702,
96782,
},
["[DND] Warbot Suicide"] = {
65703,
},
["Face Smash"] = {
65704,
96792,
131090,
},
["Flooz Impact"] = {
65706,
},
["[DND] Warbot Damage Self"] = {
65707,
},
["Attack Cue"] = {
65708,
70865,
96785,
115559,
},
["Bolyun's Camp: Invisibility 01"] = {
65709,
},
["Bolyun's Camp: Invisibility 02"] = {
65710,
},
["Light Essence Aura"] = {
65712,
},
["Hit Raider in the Face"] = {
65713,
96806,
},
["Bolyun's Camp: See Invisibility 01"] = {
65714,
},
["Bolyun's Camp: See Invisibility 02"] = {
65715,
},
["In a Bind: See Invisibility Switch 1"] = {
65716,
},
["In a Bind: See Invisibility Switch 2"] = {
65717,
},
["Empowered Darkness"] = {
65724,
},
["[DND] Explosion"] = {
65725,
},
["Ashenvale Assassin Invis"] = {
65726,
},
["The Shrine of Aessina: Quest Phase Shift I"] = {
65727,
},
["Portal Effect: Hellfire Peninsula, Alliance"] = {
65728,
},
["Portal Effect: Hellfire Peninsula, Horde"] = {
65729,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["The Shrine of Aessina: See Invisibility 01"] = {
65732,
},
["The Last Stand: Invisibility 01"] = {
65733,
},
["Cosmetic - Blacksmith Smoke (Chest)"] = {
65734,
},
["Assassin's Sneak"] = {
65736,
},
["Jinx's Goggles Dummy Aura"] = {
65738,
},
["Jinx's Elf Detection Ray"] = {
65739,
},
["Place Bloodtooth Banner"] = {
65740,
},
["Wellspring Hovel: See Quest Invis 1"] = {
65742,
},
["Upper Deck - Chicken Mount"] = {
65744,
},
["Path of Cenarius"] = {
65745,
174063,
211370,
},
["Empowered Light"] = {
65748,
},
["Summon Tonga's Guide"] = {
65751,
},
["Tonga's Eyes"] = {
65753,
},
["[DND] Warbot Attack Aura"] = {
65755,
},
["True Power of the Rod: See Invisibility 3 - Alliance"] = {
65756,
},
["True Power of the Rod: Character Force Cast From Gossip"] = {
65757,
},
["True Power of the Rod: Quest Invisibility 3"] = {
65758,
},
["Begin You're the Bomb!"] = {
65759,
},
["Summon Repurposed Shredder"] = {
65760,
},
["Extra Sharp Claws"] = {
65762,
},
["Summon Tonga's Spirit"] = {
65763,
},
["Force Master Ride Shredder"] = {
65764,
},
["Surge of Light"] = {
65766,
109186,
114255,
128654,
176640,
176666,
1247200,
},
["Light Surge"] = {
65767,
1251616,
1251621,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
