local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Word of Recall Other"] = {
4,
},
["Suicide"] = {
116325,
117455,
},
["Mana Drain"] = {
14,
},
["Major Heal Self (TEST)"] = {
24,
},
["Stun"] = {
131030,
},
["Bind Self (TEST)"] = {
26,
},
["Invisibility"] = {
391028,
},
["Charge"] = {
287039,
},
["Polymorph"] = {
166060,
173613,
181752,
185255,
189172,
246597,
255349,
255350,
259150,
334111,
360313,
1247629,
1264209,
},
["Banish"] = {
177306,
},
["Cat Form"] = {
1276743,
1276807,
},
["Whirlwind"] = {
223153,
1285976,
1285977,
},
["Hellfire"] = {
1316454,
1316455,
1316456,
},
["Blink"] = {
150429,
},
["Heal"] = {
120962,
},
["Dispatch"] = {
467059,
},
["Frenzy"] = {
117752,
169504,
1292035,
1310722,
},
["Opening"] = {
242078,
287582,
287667,
287670,
287671,
287675,
287676,
287677,
287678,
287679,
287680,
},
["Teleport"] = {
47754,
115237,
143313,
150542,
211450,
211454,
217272,
226889,
226890,
237355,
279101,
280879,
280892,
280893,
288745,
303465,
321979,
322069,
322070,
332379,
333864,
345292,
356475,
356835,
358376,
368885,
369214,
430310,
430313,
430314,
430316,
461381,
1294898,
1297332,
},
["Detonate"] = {
117241,
},
["Explosion"] = {
100626,
100627,
105380,
187545,
},
["Trample"] = {
163174,
},
["Fear"] = {
246277,
},
["Soulstone"] = {
201060,
},
["Fire Cannon"] = {
111530,
},
["Gust of Wind"] = {
76147,
},
["Duel"] = {
62863,
},
["Will of the Forsaken"] = {
412757,
},
["Flames"] = {
424110,
},
["Cursed Blood"] = {
314206,
},
["Ambush"] = {
271093,
271116,
},
["Moonfire"] = {
428545,
},
["Energize"] = {
142645,
337889,
369100,
},
["Read Scroll"] = {
1264575,
},
["Arcane Blast"] = {
231899,
231902,
},
["Portal: Orgrimmar"] = {
345469,
},
["Fixate"] = {
330967,
},
["Arcane Power"] = {
225055,
},
["Torch"] = {
281204,
},
["Blade Flurry"] = {
331851,
},
["Holy Fire"] = {
1309090,
},
["Flurry"] = {
420955,
},
["Drink Healing Potion"] = {
415444,
},
["Phasing"] = {
279125,
279126,
279127,
279128,
1284352,
},
["Putrid Bile"] = {
338681,
},
["Shadowform"] = {
284439,
},
["Lightning Strike"] = {
356745,
},
["Create Resonating Skull"] = {
17269,
},
["Create Bone Dust"] = {
17270,
},
["Raise Dead"] = {
257846,
},
["Shadow Portal"] = {
282718,
297663,
},
["Conflagrate"] = {
120161,
},
["Dummy Spell"] = {
1287396,
},
["Focus"] = {
77442,
},
["Lightning"] = {
147804,
},
["Aimed Shot"] = {
131024,
},
["Knockback"] = {
239315,
261481,
},
["Dust Field"] = {
48329,
},
["Time Stop"] = {
246058,
},
["Blood Siphon"] = {
259195,
259222,
},
["Meteor"] = {
120194,
120195,
},
["Brilliant Light"] = {
138811,
},
["Create Soul Shard"] = {
24827,
},
["Flamethrower"] = {
133377,
133618,
417851,
},
["Arcane Torrent"] = {
297592,
},
["Translocate"] = {
1252811,
1253250,
1278019,
1278020,
1278141,
1278142,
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
},
["Consume"] = {
354890,
},
["Siren's Song"] = {
186969,
},
["Righteous Fury"] = {
150626,
169368,
},
["Creature of Nightmare"] = {
418110,
},
["Void Blast"] = {
433974,
},
["Power Surge"] = {
137550,
},
["Magnetic Pull"] = {
120111,
},
["Sneaking"] = {
289748,
},
["Transform"] = {
181483,
181698,
181699,
206406,
261830,
},
["Leap"] = {
226923,
},
["Inhale"] = {
122852,
},
["Holy Ground"] = {
320737,
345059,
345062,
},
["Cyclone"] = {
1327112,
},
["Dive"] = {
188556,
188694,
},
["Move"] = {
256713,
},
["Teleport to Dalaran"] = {
206277,
},
["Blade Dance"] = {
104995,
194257,
1241260,
},
["Screech"] = {
1251461,
},
["Windfury"] = {
163084,
},
["Consume Essence"] = {
284891,
},
["Gravity Lapse"] = {
241902,
},
["Shadow Sight"] = {
34709,
225649,
422392,
},
["Water Spout"] = {
131548,
},
["Throw Torch"] = {
142251,
},
["Dummy"] = {
279428,
279429,
279431,
279432,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
},
["Metamorphosis"] = {
138033,
},
["Shadowstep"] = {
296264,
},
["Mirror Image"] = {
391033,
},
["Mark of Death"] = {
433421,
},
["Rush"] = {
88539,
},
["Whirl"] = {
37363,
42563,
},
["Festering Wound"] = {
1227025,
},
["Devour"] = {
38979,
},
["Spirit Shield"] = {
130679,
},
["Banishment"] = {
116272,
},
["Discovered"] = {
1226632,
},
["Rope Beam"] = {
308574,
},
["Ride Vehicle"] = {
120059,
137253,
164314,
250616,
250637,
250673,
252149,
253291,
253301,
253312,
253313,
253314,
254301,
254304,
254333,
254334,
254379,
254381,
264320,
264321,
264323,
266204,
270231,
270272,
270273,
272858,
272962,
276783,
276788,
276789,
276796,
276799,
276801,
286660,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
333644,
334764,
365029,
374909,
396462,
396464,
407857,
432281,
443717,
452803,
464176,
1215210,
1223660,
},
["Lightning Zap"] = {
386031,
},
["Fire"] = {
454734,
},
["Escape"] = {
279332,
},
["Fel Lightning"] = {
183272,
193739,
},
["Camera Shake - Tremor"] = {
69235,
155371,
},
["Stampede"] = {
151358,
},
["Power of the Storm"] = {
385793,
},
["Quest Complete"] = {
206864,
},
["Recently Inoculated"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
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
["Telestra Spawns Back In"] = {
47714,
},
["Gong Effect"] = {
47730,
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
["Dark Iron Light Aura, Blue"] = {
47759,
},
["Dark Iron Light Aura, Red"] = {
47760,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Matron Event"] = {
47771,
},
["Overlord's Distinction"] = {
47786,
47787,
},
["Charge War Golem"] = {
47799,
},
["Warsong Land Mine"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Scourge Beam"] = {
47850,
},
["EMP"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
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
47963,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Crystal Spike"] = {
47936,
47941,
47942,
47943,
47947,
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
},
["Soldier Rescued"] = {
47967,
47968,
},
["Warlord's Bulwark"] = {
47975,
},
["Scourge Conversion Beam"] = {
47976,
},
["Hippogryph Taxi to Wintergarde"] = {
48013,
},
["Release Soul"] = {
1314358,
},
["Destroy Wintergarde Structure"] = {
48034,
48035,
},
["Orb Visual"] = {
48044,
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
["Spirit of Competition: Participant (Effect)"] = {
48056,
},
["Spirit of Competition: Winner (Effect)"] = {
48057,
},
["Place Offering"] = {
48059,
},
["Forgotten Aura"] = {
48143,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Spirit of Competition: Participant"] = {
48163,
},
["Spirit of Competition: Winner"] = {
48164,
},
["Arugal Channel"] = {
48185,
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
},
["Healer Aura"] = {
48200,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo Delivered"] = {
48203,
48204,
},
["Crush"] = {
48222,
48223,
},
["Grab Skeleton"] = {
48285,
},
["Throw Skeleton"] = {
48284,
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
["Channel Spirit -> Ymiron"] = {
48316,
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
["Create Amberseeds"] = {
48330,
},
["Going Ape"] = {
48333,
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
["Groan"] = {
48343,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Outhouse Groans"] = {
48382,
},
["Infected Wounds"] = {
354571,
},
["Kill Credit"] = {
284843,
287454,
1219013,
},
["Obliterate"] = {
358640,
},
["Rocket Bot Attack"] = {
49058,
},
["Violent Instability"] = {
49171,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["Icy Touch"] = {
70589,
70591,
},
["Rocket Boost"] = {
142005,
142018,
},
["Gryphon Taxi to Westguard Keep"] = {
50028,
},
["Ethereal Liqueur Mutation"] = {
50368,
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
["Crystal Spike Pre-visual"] = {
50442,
},
["Ride Wilhelm"] = {
50556,
},
["Lightning Charge"] = {
434466,
},
["Savage Rend"] = {
50871,
},
["Rocket (Hits Target)"] = {
50892,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Knockup"] = {
52063,
},
["The Etymidian's Call"] = {
52081,
},
["Mastered Elements"] = {
52290,
},
["Defend"] = {
415971,
415975,
},
["Savage Roar"] = {
52610,
62071,
},
["Voodoo Doll"] = {
122151,
},
["Terrified"] = {
290022,
},
["Anti-Magic Barrier"] = {
205727,
},
["Lightning Nova"] = {
57322,
140574,
},
["Remove Haunted Memento"] = {
54041,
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
141553,
230352,
},
["Tyrael Dance"] = {
54398,
},
["Abandon Vehicle"] = {
116559,
},
["Dalaran Firework"] = {
243501,
},
["Regurgitate"] = {
237600,
},
["Roar"] = {
1264632,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["Arcane Storm"] = {
1227785,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Scared"] = {
218958,
},
["Teleporting"] = {
211120,
211584,
211593,
292670,
},
["Grip of Darkness"] = {
151313,
},
["Portal Collapse"] = {
1226741,
},
["Necrotic Strike"] = {
115803,
},
["Slide"] = {
360868,
},
["Stuffed With Turkey"] = {
61813,
},
["Pet Sit"] = {
61853,
},
["Meltdown"] = {
419326,
},
["Petrifying Breath"] = {
216065,
},
["Teldrassil Sproutling"] = {
62499,
62504,
},
["Lanced!"] = {
387155,
},
["Fear Self"] = {
68326,
},
["Bind Sight to Depth Charge"] = {
62695,
},
["Mounted Duel"] = {
62875,
},
["Imbue"] = {
315696,
},
["Force Cast"] = {
112962,
},
["Rumble"] = {
128053,
},
["Argent Tournament Invitation"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Lunge"] = {
214666,
},
["Empowered"] = {
1301201,
},
["Weakened"] = {
376834,
},
["Try Melee Target"] = {
64204,
},
["Try Ranged Target"] = {
64211,
},
["Try Charge Target"] = {
64212,
},
["Strength of the Pack"] = {
359768,
},
["Magnetic Field"] = {
120099,
120100,
120102,
120118,
120119,
},
["Devastating Leap"] = {
420961,
},
["Capturing"] = {
334950,
336121,
},
["Awoken"] = {
392453,
},
["[DND] Explosion"] = {
65725,
},
["Knockback Self"] = {
348481,
},
["Heal Bomb"] = {
65886,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["C-14 Gauss Rifle"] = {
67366,
},
["Zergling Rush"] = {
1224657,
},
["Zergling Attack"] = {
67400,
1224656,
1224665,
},
["Memories of the Dead"] = {
67704,
},
["Unstable Air Nova"] = {
68922,
},
["Onyxian Whelpling"] = {
69006,
},
["Redeemed"] = {
70012,
},
["[DND] Dustfall"] = {
70179,
},
["Rough Landing"] = {
70910,
},
["Sabotage"] = {
107268,
},
["Frozen Orb"] = {
327137,
},
["Choking Gas"] = {
279197,
},
["Copy Damage"] = {
125458,
},
["Miasma of Terror"] = {
74061,
},
["Fire Rocket"] = {
135536,
135537,
},
["Camera Shake"] = {
151232,
151239,
151240,
},
["Crystal Transformation"] = {
74485,
},
["Rescuing"] = {
370237,
386239,
},
["Storm Blast"] = {
220379,
},
["Bind Sight to Pollard"] = {
74886,
},
["Ping"] = {
120510,
120602,
120603,
133482,
166339,
},
["Disorienting Roar"] = {
377707,
},
["Rally"] = {
336166,
},
["Corrupted"] = {
463598,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Earthen Restoration"] = {
76144,
},
["Refreshing Splash"] = {
76149,
},
["Observe Gnaws"] = {
76745,
},
["Examining"] = {
187307,
228933,
},
["Clobber"] = {
347210,
},
["Summon Totem"] = {
118293,
118294,
118295,
118296,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Taxi to Thal'darah Overlook"] = {
77600,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Nemesis Crystal Examination"] = {
77753,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Body Slam"] = {
127342,
},
["Barrier"] = {
1226439,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Red Mist"] = {
302455,
},
["Blood Burst"] = {
269907,
},
["Fire!"] = {
125611,
1214601,
1216521,
},
["Cosmetic Rope"] = {
81759,
87926,
},
["Update Phase Shift"] = {
384178,
},
["Deactivated"] = {
241358,
247196,
},
["Frozen"] = {
154817,
},
["Swirling Winds"] = {
160948,
},
["Combat Training"] = {
323071,
},
["[DND] Branching Death"] = {
84592,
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
["Harrison's Rope Beam"] = {
85051,
},
["Dust Explosion"] = {
133874,
138970,
298776,
327169,
393856,
440704,
},
["Harrison's Rope Beam 01"] = {
85316,
94020,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Light Barrage"] = {
312633,
},
["Fiona's Left Hand Rope"] = {
85610,
},
["Fiona's Right Hand Rope"] = {
85611,
},
["Observe Gnaws 02"] = {
86437,
},
["Igniting"] = {
285455,
},
["Collecting"] = {
314724,
361757,
},
["Ethereal Form"] = {
296497,
},
["Collapsing Star"] = {
1244886,
},
["[DNT] Cancel"] = {
1239921,
1240087,
1241607,
},
["Machine Gun Impact"] = {
93479,
},
["Battle-Ready"] = {
210418,
},
["Mallet!"] = {
89442,
},
["Armadillo Pup"] = {
96452,
},
["Wind Tunnel"] = {
373173,
},
["Rustberg Gull"] = {
90268,
},
["Fox Kit"] = {
93698,
},
["Flamethrower Stream"] = {
91101,
},
["Worshipping"] = {
91317,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Summon Draenei"] = {
94400,
},
["Drink Mana Potion"] = {
94527,
},
["Summon Sword Dancers"] = {
94691,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["Bwemba's Aid"] = {
96613,
},
["Venom Withdrawal"] = {
1302078,
},
["Burning Blade Net"] = {
96661,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["Cinderweb Cocoon"] = {
97503,
97535,
97539,
},
["Summon Captured Hyjal Druid"] = {
97518,
97986,
},
["Summon Shadow Warden"] = {
97561,
},
["Warden's Chains"] = {
97586,
97994,
97996,
},
["Summon Fire Lasher"] = {
98144,
98212,
98220,
98298,
},
["Summon Smothervine"] = {
98217,
},
["Blood Frenzy"] = {
265069,
},
["Tarecgosa Immolation"] = {
98271,
98425,
},
["Summon Avrilla"] = {
98299,
},
["Summon Revived Tree"] = {
98372,
},
["Essence of Tarecgosa"] = {
100169,
},
["Collapsing Rock"] = {
127256,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["Hungry"] = {
333726,
},
["Grom'gol Defender - Failed"] = {
99420,
},
["Sparkle"] = {
274744,
296259,
354839,
},
["Permission"] = {
306614,
306671,
306674,
},
["Test Spell"] = {
182100,
199342,
242495,
},
["Malfurion's Seed"] = {
100490,
},
["Nature's Splendor"] = {
100494,
},
["Malfurion's Gift"] = {
100507,
},
["Summon Seed of the Sentinel Tree"] = {
100510,
},
["Planting the Sentinel Seed"] = {
100603,
},
["Ricket's Rocket"] = {
100607,
},
["Grizzly Trophy"] = {
100776,
},
["Cooling Down"] = {
398845,
},
["Searching"] = {
265602,
265608,
265609,
265611,
265612,
1226635,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Torrent of Frost"] = {
103962,
104050,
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
["Elemental Force"] = {
154458,
},
["Dancing Steel"] = {
272026,
},
["Light Challenger's Torch"] = {
105151,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Standard of Theramore"] = {
105690,
},
["Rocket Radio"] = {
105724,
},
["Whirl of Blades"] = {
105856,
},
["Shado-pan Jump"] = {
115414,
115415,
115416,
},
["Shado-pan Bow"] = {
106046,
106211,
119054,
119060,
},
["Summon Anduin"] = {
106077,
113825,
133981,
133992,
},
["Hydrolance Splash"] = {
106216,
},
["Ball of Fire"] = {
115324,
115325,
},
["Parry Stance"] = {
106844,
},
["Chase Down"] = {
106476,
106865,
118961,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Whirling Steel"] = {
106699,
},
["Hurl Chi"] = {
106825,
},
["Bottle Toad"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Sha Corruption"] = {
127887,
},
["Pick a Player"] = {
107097,
},
["Siphon Energy"] = {
228342,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Pull the Ripcord"] = {
108689,
},
["Alter Time"] = {
348432,
},
["Mirror Images"] = {
109126,
118220,
},
["Placeholder"] = {
461147,
461148,
},
["Falling"] = {
307313,
351341,
351345,
358299,
},
["Shado-pan Vanish"] = {
115410,
},
["Snap"] = {
142996,
},
["Sentinel Vision"] = {
110623,
},
["Blades of Light"] = {
112955,
},
["Reset Dog"] = {
111674,
},
["Shadowy"] = {
120767,
},
["Demonic Gateway"] = {
130935,
207944,
210230,
},
["Unarmored"] = {
113969,
113970,
},
["Scan for Enemies"] = {
113384,
},
["Wail of Despair"] = {
113998,
},
["Working"] = {
255134,
},
["Call of Despair"] = {
114849,
},
["Charm Daggin"] = {
114894,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Mosh Pit"] = {
115674,
},
["Spiritual Grasp"] = {
116158,
},
["Voodoo Dolls"] = {
115999,
116000,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["Disable"] = {
292785,
},
["Crossed Over"] = {
116161,
},
["Cross Over"] = {
116166,
116195,
},
["Summon Spirit Totem"] = {
116964,
},
["Life's Fragile Thread"] = {
116227,
121475,
},
["Sever Soul"] = {
116275,
116276,
131673,
131675,
131677,
},
["Player Farm - Plot 3 Harvest Cooldown"] = {
116337,
},
["Player Farm - Plot 4 Harvest Cooldown"] = {
116338,
},
["Player Farm - Plot 5 Harvest Cooldown"] = {
116339,
},
["Player Farm - Plot 6 Harvest Cooldown"] = {
116340,
},
["Player Farm - Plot 7 Harvest Cooldown"] = {
116341,
},
["Dying"] = {
436198,
},
["Troll Explosives"] = {
116545,
},
["Troll Rush"] = {
116606,
116607,
},
["Conduit to the Spirit Realm"] = {
116827,
122180,
122181,
},
["Tap into the Spirit World"] = {
117002,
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
["Eat"] = {
267631,
},
["Frail Soul"] = {
117723,
},
["Cross Through"] = {
117730,
},
["Summon Shadow Kick"] = {
117883,
117884,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Voodoo Damage"] = {
118058,
118059,
},
["Pool of Harmony"] = {
118369,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Final Destination"] = {
118469,
},
["Cannoneer Spawn"] = {
118511,
},
["Giant Growth - 500%"] = {
118652,
141920,
},
["Ride Caravan"] = {
268492,
},
["Bombs"] = {
119342,
},
["Activate a Clan Leader"] = {
119475,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Attack Rival Clan"] = {
119533,
},
["Create Chaos"] = {
119679,
},
["Tower Interact"] = {
119854,
},
["Bubble"] = {
258478,
429437,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Whirling Dervish"] = {
119981,
119982,
120063,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Voodoo Dolls Recast"] = {
120323,
},
["Voodoo Doll Manager"] = {
120357,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Interact Transition"] = {
120419,
},
["Drain Barrel"] = {
120448,
},
["Ran Dry"] = {
120450,
},
["Pick Shockwave Target"] = {
120499,
},
["Return Soul"] = {
120715,
},
["Shado-Pan Dragon Gun"] = {
120964,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
},
["Grunt Aura - Ranged"] = {
121662,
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
["Copy Health"] = {
122074,
},
["Proc on Any Harmful Hit"] = {
122077,
},
["Scan for Cannonneers"] = {
122247,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Summon Sonic Rings - Ripple"] = {
122377,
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
["Summon Sonic Rings - Quad Shot"] = {
122437,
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
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Noise Cancelling"] = {
122706,
122707,
},
["Force and Verve"] = {
122713,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Convert"] = {
122740,
123119,
},
["Exhale"] = {
122761,
},
["Clear Throat"] = {
122933,
},
["Attenuating"] = {
122970,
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
["Summon Jade Quilen for Looting"] = {
123224,
},
["Quarrel"] = {
123251,
123253,
},
["Ambush Quest Credit"] = {
123337,
},
["Cancel Aura"] = {
243156,
285941,
298547,
1231769,
},
["Vital Strikes"] = {
123421,
},
["Test"] = {
303089,
303094,
306308,
321184,
395073,
395384,
430146,
453805,
1213284,
1260213,
},
["Cyclone Armor"] = {
123491,
},
["Undying Devotion"] = {
123502,
},
["Final Moments"] = {
123619,
},
["Zealous Rush"] = {
123638,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Pheromones of Zeal"] = {
123811,
123833,
124018,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Mod Scale 95-120%"] = {
123978,
127595,
127596,
191450,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["Sonic Pulse Visual"] = {
124668,
},
["Summon Sonic Pulse"] = {
124669,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Carrying Grouper"] = {
333952,
},
["Rons's Test Misc"] = {
125255,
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
["Raggis Ride Vehicle"] = {
125386,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["Aim!"] = {
125609,
},
["Ruk-Ruk's Rocket"] = {
125613,
},
["test"] = {
244059,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Zealous Parasite"] = {
125785,
},
["A Toast To You"] = {
125836,
},
["Face Monkey!"] = {
125929,
},
["Activate Artifact"] = {
126022,
},
["Smoldering Ruin"] = {
126287,
126296,
},
["Mantid Wings"] = {
127498,
},
["Teleport (DNT)"] = {
1259832,
1259834,
},
["Side Slash"] = {
126887,
},
["Thunderous Roar"] = {
127254,
},
["Jade Crash"] = {
127258,
},
["Jade Stomp"] = {
127259,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Sha Vortex"] = {
127336,
},
["Sha of Lance"] = {
127339,
},
["Enraged Fixation"] = {
127340,
},
["Pool of Bile"] = {
127343,
},
["Pick Someone to Heal"] = {
127383,
},
["Break Mantid Cage"] = {
127400,
},
["Primal Call"] = {
127414,
},
["Breach Door"] = {
127419,
127420,
127421,
},
["Echo of Zor'lok"] = {
127496,
},
["Echoing"] = {
127545,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["[DNT] Explosion"] = {
428774,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Drink Health Potion"] = {
129130,
},
["[DNT] Kick Players into Play"] = {
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["Zouchin Invasion Clean-UP"] = {
129509,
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
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Artillery Fire"] = {
130495,
130496,
},
["Leap into the Fray"] = {
130528,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Demonic Gateway Teleport"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Shark Bite"] = {
131109,
223968,
},
["[DNT] Shark Attack"] = {
131111,
},
["Blood Crazed"] = {
378063,
},
["Congealed Terror Visual"] = {
131348,
},
["Aftershock"] = {
210712,
},
["Red"] = {
131687,
},
["Dust Nova"] = {
131721,
},
["Congealed Despair Visual"] = {
132094,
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
["Trapped"] = {
305926,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["Goblin Rocket Barrage"] = {
133223,
},
["Shadowy Doom"] = {
133341,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Heavy Metal"] = {
448416,
},
["Cluster Shot"] = {
246158,
},
["Open Chest"] = {
134337,
},
["Summon Sentry"] = {
213210,
},
["Summon Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Summon Avartu"] = {
135135,
},
["Summon Darnassian Mage"] = {
135168,
},
["Summon Ishi"] = {
135212,
135214,
},
["Teleport to Silvermoon"] = {
255827,
},
["Summon Wild Vine"] = {
135410,
},
["Brutal Charge"] = {
135429,
},
["Ringing"] = {
307434,
317238,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
},
["Update Phases"] = {
294488,
368681,
},
["Bad Breath"] = {
142994,
},
["Rushing Winds"] = {
385154,
},
["Charm Amber"] = {
135641,
},
["Charm Mishka"] = {
135642,
},
["Charm Sully"] = {
135653,
},
["Klaxxi Grand Commendation"] = {
275036,
},
["Bertha's Mortar Barrage"] = {
135833,
},
["Summon Portal to Darnassus"] = {
135888,
},
["Holy Word: Punishment"] = {
135925,
},
["Unleashed Power"] = {
135931,
136038,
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
["Charm Kromthar"] = {
135968,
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
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Summon Basilisk"] = {
361074,
},
["Test Spell 2"] = {
256466,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Headache"] = {
1251622,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Will to Live"] = {
137551,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Runic Power"] = {
138214,
195191,
},
["Forge Fire"] = {
210347,
},
["Point of Light Visual"] = {
138725,
},
["Brilliant Light Visual"] = {
138807,
},
["Spotted!"] = {
168455,
},
["Float"] = {
429473,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Blood Pool"] = {
151080,
153018,
},
["Banner of the Mantid Empire"] = {
139775,
},
["Hydra Scale"] = {
140029,
},
["Defender Self Stun DND"] = {
140120,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Stone's Bane"] = {
140486,
},
["Summon Portal to Thunder Isle"] = {
140491,
140492,
},
["Far Sight Totem"] = {
155101,
},
["Wander"] = {
433030,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Shatter Earth"] = {
150292,
150294,
150295,
},
["Roll Cursed Dice"] = {
142061,
},
["Clear Dice Debuff"] = {
142467,
},
["Phoenix Hawk Breath"] = {
142643,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Activated Spawn Handler"] = {
143488,
},
["Cannon Shot"] = {
283218,
},
["Locked On"] = {
303152,
},
["Eradicate"] = {
184592,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Obsidian Cage"] = {
144603,
144621,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Ogre Inspiration"] = {
145021,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Summon Void Wraith"] = {
212870,
},
["Spawn"] = {
265296,
330539,
},
["Canh's Treasure"] = {
147020,
},
["Centrifuge NYI"] = {
147099,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["test - hw"] = {
147303,
},
["Giantslayer's Trophy"] = {
147753,
},
["Activating"] = {
291222,
1288951,
},
["Fire-Keeper's Oath"] = {
148387,
},
["Rocket Attack"] = {
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Sparkles"] = {
1237894,
},
["Door Explode"] = {
148964,
},
["Pet Roar (Zao)"] = {
149281,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Throw Earth"] = {
150076,
},
["Throw Flame"] = {
150078,
},
["Jump Charge"] = {
190741,
},
["Quilboar Warrior"] = {
150591,
150592,
150593,
},
["Vine Web"] = {
150712,
},
["Luck"] = {
1233389,
1233573,
},
["Overwhelmed"] = {
1266468,
},
["Void Portal"] = {
261615,
},
["Shrink Cast"] = {
150814,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Mod Scale 70-130%"] = {
151051,
},
["Fresh Carcass"] = {
151064,
151121,
},
["Trophy Bones"] = {
151073,
151078,
},
["Jagahari joins the group"] = {
151736,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Pulling Chain"] = {
151806,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Big Plant Death Response"] = {
151877,
},
["Rooter joins the group"] = {
152206,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Cannot Mine Aura"] = {
152505,
},
["Gronnstalker's Trophy"] = {
152512,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Shield Blast Kick"] = {
152677,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Death Throes"] = {
272796,
},
["Mod Scale 135-150%"] = {
152765,
},
["Mod Scale 65-80%"] = {
152790,
},
["Send Event"] = {
204322,
204323,
204325,
204326,
229505,
258129,
284746,
398596,
},
["Forcecast"] = {
154408,
},
["Mod Scale 20-30%"] = {
152827,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Biting Flurry"] = {
152972,
},
["Steam Power"] = {
153066,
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
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Y'kish joins the group"] = {
153171,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Squishy"] = {
153270,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Armed"] = {
291154,
291557,
396653,
441767,
453441,
1294843,
},
["State Applicator"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Reap"] = {
1301139,
1301140,
},
["Removing Slave Collar"] = {
155083,
},
["Destroying Mining Supplies"] = {
155218,
},
["Injured"] = {
168215,
},
["Abandon Quest"] = {
185793,
186014,
186149,
186171,
188430,
205469,
206719,
206806,
207214,
208657,
208996,
214310,
216321,
223323,
223489,
398160,
398163,
398164,
398165,
398166,
},
["Consume Blackrock Ore"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["UNUSED"] = {
316431,
},
["Mod Scale 10-30%"] = {
156328,
},
["Placing Explosive"] = {
156329,
156360,
156361,
156362,
156364,
},
["Cosmetic"] = {
1249175,
},
["Placing Totem"] = {
158194,
},
["Ritual Complete"] = {
158202,
},
["Polymorph Flamebinder"] = {
158214,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Play Scene: End"] = {
158257,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Radiant Light"] = {
449686,
449720,
},
["Hunt"] = {
202579,
},
["Drop"] = {
361520,
363134,
363158,
391985,
393390,
},
["Rexxar Throws Goblin"] = {
159351,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Dismiss Spirit"] = {
159553,
},
["Rexxar's Horn Blow"] = {
159559,
},
["Dismiss Haratha"] = {
159578,
},
["Dirty Rats Accepted"] = {
159789,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Test - Give Sword"] = {
160441,
},
["Follower 001"] = {
160471,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Mod Scale 140%"] = {
160758,
},
["Shadowmoon Opening"] = {
160811,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Chain Beam"] = {
226422,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Portal"] = {
1270127,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
283299,
},
["Dismiss Muddy Frogs"] = {
162262,
},
["Snowstorm"] = {
373198,
},
["Mark Catapults"] = {
162376,
},
["Mod Scale -50%"] = {
162428,
},
["Mod Scale -70%"] = {
162457,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Garrison: Fishing Shack"] = {
162524,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Cancel"] = {
473419,
},
["Ritual Circle Credit A"] = {
163551,
},
["Start Genesaur Fight"] = {
163579,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Collapsing Roof"] = {
163891,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Cancel Summons"] = {
164098,
365589,
},
["Placing Firebomb"] = {
164385,
},
["Garrison: Mine"] = {
164500,
},
["Start Conversation"] = {
1219014,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Pony Gun"] = {
164607,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Summon Terokkar Talon Guard"] = {
164875,
},
["Player Choice"] = {
305226,
},
["Garrison: Herb Garden"] = {
165077,
},
["Mod Scale -20%"] = {
165091,
295566,
},
["Commune with the Void"] = {
1248060,
},
["Destroy Spore"] = {
165990,
},
["Rivett Ride Vehicle"] = {
166064,
},
["Launch Rocket"] = {
294011,
294012,
294013,
294014,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Dingy Iron Coins"] = {
166929,
166935,
166946,
166948,
166949,
166951,
166952,
166955,
166956,
166957,
166959,
166961,
166962,
166963,
178704,
},
["Rylak's Cunning"] = {
167165,
},
["Steel Hooks"] = {
167252,
},
["Firefly Scene"] = {
167611,
},
["Power"] = {
289670,
289671,
289752,
289758,
289763,
289764,
},
["Overburdened"] = {
353464,
},
["Cockroach Scene"] = {
168145,
},
["Chest"] = {
417624,
418005,
418006,
418007,
418259,
418309,
418312,
418320,
418321,
418323,
418324,
418325,
418326,
418327,
418367,
418381,
418383,
418384,
418385,
418386,
418387,
418388,
418389,
418390,
420623,
420626,
420760,
420761,
421191,
421192,
423150,
423152,
423213,
423214,
423217,
423220,
423985,
423986,
424078,
424079,
424270,
424271,
424278,
424280,
428383,
428384,
},
["Megapunch Power Glove"] = {
168538,
},
["Start Converstion: Thorn vs Burning Blade Assassin 001"] = {
168585,
},
["Fel Infused"] = {
233482,
233994,
233995,
234402,
237733,
240368,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Seed Tender Tomen - Sale"] = {
169213,
},
["Earthspike"] = {
381361,
},
["Adventuring Desi and Pug"] = {
169353,
},
["Placing"] = {
411849,
},
["Spawn Check"] = {
169510,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
},
["Garrison - Attack - Victory - No Buildings Damaged - Breakers"] = {
169638,
},
["Garrison - Attack - Victory - No Buildings Damaged - Thunderlords"] = {
169639,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadowmoon"] = {
169640,
},
["Garrison - Attack - Victory - No Buildings Damaged - Iron Horde"] = {
169641,
},
["Garrison - Attack - Victory - No Buildings Damaged - Ogre"] = {
169642,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadow Council"] = {
169644,
},
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
},
["Garrison - Attack - Victory - Ecology Thunderlords"] = {
169651,
},
["Garrison - Attack - Victory - Ecology Shadowmoon"] = {
169652,
},
["Garrison - Attack - Victory - Ecology Iron Horde"] = {
169653,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Enter Mole Machine"] = {
169974,
176641,
398460,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Void Breath"] = {
1283430,
},
["The Void"] = {
400659,
},
["Devouring Void"] = {
1228182,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Cured Ride Vehicle"] = {
171356,
},
["The Eye of Aman'thul"] = {
171458,
},
["Raid Marker 6"] = {
171555,
},
["Raid Marker 7"] = {
171556,
},
["Raid Marker 8"] = {
171557,
},
["Knocked Down"] = {
297911,
},
["Garrison Attack - Max Level Quest"] = {
172806,
},
["Roben - Field Cook - Conversation"] = {
173041,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Activate"] = {
411401,
422263,
1247306,
1247319,
1247321,
1263994,
1264474,
1266459,
},
["Drink Restoration Potion"] = {
173848,
},
["Waygate Credit"] = {
173932,
},
["Stampede Tremor"] = {
174797,
},
["Unused"] = {
194092,
247820,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Tick"] = {
274430,
},
["Will Breaker"] = {
227670,
},
["Jewelcrafting Quest Reward Amounts"] = {
176844,
},
["Create Whistle"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Camera Shake - Large"] = {
209055,
},
["TEST - DND"] = {
177324,
177325,
177326,
177327,
},
["Garrison - Summon Lightning Strike, MANY"] = {
177426,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["Eat Crab"] = {
178181,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Ride Vehicle [DNT]"] = {
334956,
1281986,
},
["Spirit Flames"] = {
251131,
},
["Wrath of the Ashbringer"] = {
184323,
},
["Blink Chargeup"] = {
179823,
},
["Blood Surge"] = {
438824,
},
["Legion Invasion"] = {
384666,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Upgrade"] = {
385392,
385394,
385395,
385396,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Summon Malfurion"] = {
181853,
},
["Summon E'lothir"] = {
181855,
},
["Summon Koda Steelclaw"] = {
181856,
},
["Summon Ysera Event Bunny"] = {
181857,
},
["Summon Nyandra"] = {
181879,
},
["Destroy Helira's Lantern"] = {
182107,
},
["Sneak by Guarm: Remove Kvaldir Disguise"] = {
182109,
},
["Fel Frenzy"] = {
237307,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["Kneel Before Helira"] = {
182599,
},
["Consume Magic"] = {
182657,
},
["Light"] = {
426766,
},
["Stoneblood Charge"] = {
182871,
},
["Summon Infectious Grubs"] = {
183087,
},
["Tempest's Call"] = {
183065,
191761,
},
["Set Invasion Type World State"] = {
183215,
},
["Summon Legion Portal"] = {
183217,
183340,
},
["Legion Spawn"] = {
183219,
},
["Placing Sensor"] = {
183320,
190825,
},
["See Night Haunter"] = {
183613,
},
["Corrupting Flames"] = {
419903,
},
["Fly to Broken Shore"] = {
233134,
233518,
233953,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
},
["Summon Random Invasion Demon (Small)"] = {
183770,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["Fly to Dalaran"] = {
212077,
},
["Soul Orb - Despawn"] = {
184509,
},
["Pet Dance"] = {
184513,
},
["Pet Use"] = {
184514,
},
["Pet Special"] = {
184515,
},
["Despawn Area Trigger"] = {
184666,
},
["Barrel"] = {
271182,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Mod Scale 50-150%"] = {
186243,
1264218,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Conversation"] = {
278238,
281693,
281697,
1229004,
},
["Zip Line"] = {
363673,
363926,
},
["Communing"] = {
327943,
327944,
327945,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Visual"] = {
371101,
371291,
436657,
},
["Garrison: Shipyard, Level 2"] = {
187787,
},
["Garrison: Shipyard, Level 3"] = {
187788,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["End Scene"] = {
239499,
},
["Razor Shards"] = {
209718,
},
["Mod Scale 125%"] = {
188236,
},
["Tempest Energize"] = {
188372,
},
["Summon Ravencrest Hologram"] = {
188412,
},
["Dispel Jarod Summon Aura"] = {
188509,
232600,
},
["Tempest Totem Fire Surge"] = {
188653,
},
["Picking Up"] = {
386974,
},
["Quest Shadowsong Reunion Summon Maiev"] = {
188954,
},
["Quest Shadowsong Reunion Summon Jarod"] = {
188955,
},
["Improved Logistics"] = {
189189,
},
["Uncreation"] = {
189427,
},
["Will Not be Targeted by Explosive Spear"] = {
189496,
189765,
},
["Earth Surge"] = {
189797,
},
["Teleport to Shipyard"] = {
189842,
189843,
},
["Vignette (Rally the Wilds) Buff Received"] = {
189866,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Befriend Turtle"] = {
190210,
},
["Psionic Shockwave"] = {
190764,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Drogbar Fist Bump"] = {
190980,
},
["Activate Hallow's End"] = {
191036,
},
["Activate Winter Veil"] = {
191040,
},
["Deactivate Holidays"] = {
191041,
},
["Giant Growth - 200%"] = {
191749,
},
["Mod Scale 200%"] = {
191779,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["Spawn Sabletalon"] = {
192045,
},
["Stir Stew"] = {
192176,
},
["Helya's Dominance"] = {
192395,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Master Strike"] = {
192967,
},
["Empower Thalyssra"] = {
193045,
},
["Feed Silgryn"] = {
193130,
},
["Empower Silgryn"] = {
193133,
},
["What spell number are we on?"] = {
193181,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Nightmare Flight Test"] = {
193517,
},
["Mount Vehicle"] = {
193555,
},
["Thud!"] = {
193697,
},
["Mod Scale -80%"] = {
194145,
},
["Interdimensional Mirror"] = {
194292,
},
["Caltrops"] = {
1315057,
},
["Reactivate Arcane Construct"] = {
194290,
},
["Infusing"] = {
332921,
},
["Murky Slime Start"] = {
194394,
},
["Remove Saylanna's Infusion"] = {
194422,
},
["Remove Ley Affinity"] = {
194542,
},
["Mana Siphon Controller"] = {
194870,
},
["Gathering Storm"] = {
376117,
},
["Leylight Binder - Red"] = {
195384,
},
["Leylight Binder - Orange"] = {
195385,
},
["Disarmed Treasure Chest Trap"] = {
195492,
},
["Disarmed Treasure Chest"] = {
195641,
},
["Next Treasure Chest"] = {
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
["Last Treasure Chest"] = {
195680,
},
["Double Jump"] = {
205354,
},
["Portal Explosion"] = {
196084,
},
["Pocket Friend Consume"] = {
196089,
},
["Assuming Control"] = {
203438,
},
["Summoned Effect"] = {
199249,
},
["Mod Scale 85-100%"] = {
196285,
},
["Starlight Focus Visual"] = {
196527,
},
["Khadgar's Wand"] = {
196952,
},
["CSA Test Spell"] = {
197320,
},
["Stormy Weather"] = {
197420,
200699,
},
["Army of One"] = {
333672,
},
["Turbulent Waters"] = {
358298,
},
["Tentacle"] = {
269430,
285205,
},
["Focused Counterspell"] = {
197913,
},
["Intro Conversation"] = {
198227,
216102,
},
["Thunderstrike"] = {
399605,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Fly to Stormheim"] = {
207807,
},
["Reaves Module: Wormhole Generator Mode"] = {
200161,
},
["Reaves Module: Repair Mode"] = {
200158,
},
["Reaves Module: Fireworks Display Mode"] = {
200160,
},
["Reaves Module: Snack Distribution Mode"] = {
200157,
},
["Reaves Module: Bling Mode"] = {
200155,
},
["Reaves Module: Piloted Combat Mode"] = {
200162,
},
["Arcane Rune"] = {
254082,
},
["Larry Temp"] = {
199995,
},
["Fireworks Display Mode"] = {
367411,
},
["Snack Distribution Mode"] = {
367415,
},
["Bling Mode"] = {
367412,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Weapon Trail Test"] = {
200577,
},
["Speak with Ardonu"] = {
200581,
},
["Spider Scene"] = {
200735,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
230771,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Empower Oculeth"] = {
201451,
},
["Pirate Cheers"] = {
201461,
},
["Blade of the Black Empire"] = {
285297,
291288,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Astral Communion"] = {
450599,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Mod Scale 150%"] = {
202427,
},
["Toryl Random Lines Event"] = {
202547,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Wicked Claws"] = {
203242,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Mark Dispel"] = {
471499,
},
["Despawn Mana Focuser"] = {
203572,
},
["Poisoned Apples"] = {
203573,
},
["Early Spring"] = {
428937,
},
["Dispel Illusions"] = {
203887,
217756,
},
["Sniff Out"] = {
203759,
},
["Eject Jandvik Cannon Passenger"] = {
203781,
},
["Despawn Dummy"] = {
203841,
},
["Summon Jandvik Citizen Master"] = {
203908,
},
["Arena Teleport"] = {
203911,
},
["Summon Jandvik Warrior Master"] = {
203934,
},
["Outro Conversation"] = {
212419,
216104,
216742,
},
["_JKL - push action set to player"] = {
204038,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Empower Valtrois"] = {
204178,
},
["Ballista Dismantle"] = {
204214,
},
["Event - Spawn Portals"] = {
204249,
},
["Cancel Auras"] = {
298313,
298315,
330759,
},
["Aquatic Affinity"] = {
204388,
},
["Nature's Confluence"] = {
204542,
},
["Create Trap Rune"] = {
204575,
},
["Dummy Ping"] = {
204721,
},
["AI Cast"] = {
277683,
281464,
298071,
310053,
311257,
311258,
311259,
317527,
319372,
329358,
342225,
342567,
343959,
344099,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Collar of Domination"] = {
205061,
},
["Soar to Trueshot Lodge"] = {
205366,
},
["Piloting"] = {
385340,
},
["Remove Aspirant Buffs"] = {
205586,
},
["Ballista Repaired"] = {
205837,
},
["Ballista Spawn Effect"] = {
205845,
},
["TEST Missile IMPACT"] = {
205889,
},
["Powder Keg Self Explode"] = {
206205,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Corrupting Desolation"] = {
206362,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["Channel Holy Wrath"] = {
207099,
},
["Teleport Violet Citadel Spire Down - Deadwind"] = {
207371,
},
["Teleport Violet Citadel Spire Up - Deadwind"] = {
207374,
},
["Harpoon Blast"] = {
207500,
},
["Malfurion Kill Credit"] = {
208446,
},
["Nature's Will"] = {
208707,
},
["Summon Fel Stalkers"] = {
208759,
},
["Bloody Frenzy"] = {
209037,
},
["Periodic Skeleton Summon 2"] = {
209557,
},
["Teleport to Ulduar"] = {
292589,
},
["Ill-Prepared"] = {
210421,
},
["Razor Wing"] = {
210553,
},
["Fly to Temple of Storms"] = {
211653,
},
["Brewers Kit"] = {
211973,
},
["Uproot"] = {
1244325,
},
["Pet Bed"] = {
299578,
},
["Remove Masquerade"] = {
213462,
226740,
},
["Summon Arcane Abomination"] = {
213885,
},
["Riding Moose"] = {
214322,
},
["Mod Scale 90-110%"] = {
214567,
},
["Fel Grip and Teleport"] = {
214719,
},
["Enter Stormwind"] = {
214723,
},
["Quest Accept: Valewalker's Burden"] = {
215021,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Enter The Violet Hold"] = {
215687,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Blazing Resolution"] = {
216227,
},
["Through to the End"] = {
216293,
},
["Foul Desecration"] = {
216408,
},
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Summon Wine Caravan Escorts"] = {
218159,
},
["Further Training: Kill Credit"] = {
218179,
218180,
218181,
},
["Breaking Hook"] = {
219203,
},
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
},
["Streetpig Shoot"] = {
221027,
},
["Streetpig Ult"] = {
221032,
},
["Grimm Shoot"] = {
221076,
},
["Quest Accept: A Change of Seasons"] = {
221339,
},
["Might of the Legion"] = {
221808,
},
["Hargal's Axe of Bladestorming"] = {
222331,
},
["Sound the Gjallarhorn"] = {
222701,
},
["Enter Netherlight Temple"] = {
222727,
},
["Mod Scale 175%"] = {
222912,
242845,
},
["Pick up Elekk"] = {
224398,
},
["Pick up Raptor"] = {
224402,
},
["Protective Shield"] = {
225399,
},
["Pick up Murloc"] = {
225687,
},
["Joel's Transport Port"] = {
226065,
},
["Ley Infusion Cover"] = {
226147,
},
["Crash"] = {
463316,
},
["Mana Beam"] = {
226868,
},
["TEMP"] = {
226891,
226892,
226893,
226894,
226895,
226896,
226897,
226898,
226899,
},
["IGC dissolve test"] = {
227352,
},
["Arcane Dissolve In"] = {
1278930,
},
["7.0 - Class Hall - Mage - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228500,
},
["7.0 - Class Hall - Death Knight - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228501,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228502,
},
["7.0 - Class Hall - Paladin - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228503,
},
["7.0 - Class Hall - Warlock - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228504,
},
["7.0 - Class Hall - Warrior - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228505,
},
["Mod Scale Increase"] = {
228831,
228832,
},
["_JKL - History Test"] = {
228901,
},
["Boat Ride"] = {
229061,
},
["Summon Angry Withered"] = {
229158,
229203,
},
["Teleport - Cloud Puzzle"] = {
229462,
},
["Ring Bell"] = {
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
},
["Camera Shake Test"] = {
229873,
229874,
},
["Fly to Black Rook Hold"] = {
229879,
},
["Check for Active Shield"] = {
230004,
230053,
},
["Devour Fel"] = {
230008,
},
["Time Check"] = {
230010,
},
["Fel Plating"] = {
230289,
},
[""] = {
230508,
269039,
414785,
},
["Gorgrond - Maddening Whorl Visual - PRK"] = {
230677,
},
["Shadowmoon Dungeon - Ner'zhul - Ritual of Bones Area Trigger - CRT"] = {
230678,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 4 - CRT"] = {
230679,
},
["Demon Vanguard - Boss - Malevolent Crash 2. Create Fel Pool"] = {
230680,
},
["Mage - Arcane Orb"] = {
230681,
},
["Foundry Raid - Beastmaster - Flame Infusion - KLH"] = {
230682,
},
["Foundry Raid - Beastmaster - Superheated Shrapnel - KLH"] = {
230683,
},
["Foundry Raid - Beastmaster - Inferno Breath - KLH"] = {
230684,
},
["Foundry Raid - Iron Maidens - Rogue - Withering Shadows 3. Area Trigger"] = {
230685,
},
["Gorgrond 6.0: zto - Goren Acid Pool"] = {
230686,
},
["Talador - Zorkra's Fall - Shadow Rift"] = {
230687,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic) - CRT"] = {
230688,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 2 (Cosmetic) - CRT"] = {
230689,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic) - CRT"] = {
230690,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic SIDEWAYS) - CRT"] = {
230691,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic SIDEWAYS) - CRT"] = {
230692,
},
["Talador 6.0 - Mage Tower - Nature Resist Mushroom - GJC"] = {
230693,
},
["Talador 6.0 - Mage Tower - Launch Up Mushroom - GJC"] = {
230694,
},
["Frostfire Ridge - Gronn Grotto - Slowfall - KLH"] = {
230695,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Left - MRN"] = {
230696,
},
["TEST GJC"] = {
230697,
},
["Shadowmoon Valley 6.x:LWB - The Shimmering Mor - Vignette - The Crystal Blade of Torvath - Area Tri"] = {
230698,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Right - MRN"] = {
230699,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Left - MRN"] = {
230700,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Right - MRN"] = {
230701,
},
["Ostrich - Tier 3 - Flap - 01 Area Trigger - MRN"] = {
230702,
},
["Highmaul Raid - DEBUG - Arena Teleport"] = {
230703,
},
["Auchindoun 6.0 - Azzakel - Demon Pool"] = {
230704,
},
["Blackrock Train Depot - Environment - Teleport To Train Trigger - KJD"] = {
230705,
},
["Spires of Arak:(LWB) - Vignette - The Egg of Varasha - Active VFX"] = {
230706,
},
["Shadowmoon Rune Trap - MRN"] = {
230707,
},
["Spires of Arak:(LWB) - Incense VFX"] = {
230708,
},
["6.0 Ashran - Toy - Proxy Bot"] = {
230709,
},
["Overgrown Outpost - Boss 1 - Trash Cosmetics - 0Xb Area Trigger - MRN"] = {
230710,
},
["Highmaul Raid - House Fire"] = {
230711,
},
["Shadowmoon POI - Safe Area - 5-man Zone - MRN"] = {
230712,
},
["Shadowmoon POI - Safe Area - Entry Point - MRN"] = {
230713,
},
["Shadowmoon POI - Safe Area - 3-man Area - MRN"] = {
230714,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230715,
},
["Legendary 6.0 - Trail of Garona"] = {
230716,
},
["Sparring Arena - Thundering Heartbeats"] = {
230717,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Horde)"] = {
230718,
},
["Everbloom - Big Fire"] = {
230719,
},
["Everbloom - Small Fire"] = {
230720,
},
["The Coliseum - Teleport to Coliseum Floor Battle Not Started"] = {
230721,
},
["Stormheim: (DLA) - Intro - Static Field Trap"] = {
230722,
},
["Isle of Conquest- Graveyard Immunity - Hallowed Ground (Horde)"] = {
230723,
},
["Isle of Conquest - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230724,
},
["6.2 Hellfire Raid - Gorefiend - Stomach Exit Trigger - MRN"] = {
230725,
},
["Spires of Arak - Lost Veil Anzu - Entrance Area Trigger"] = {
230726,
},
["6.2 Tanaan - Treasure 000 - Shadow Effect - LWB"] = {
230727,
},
["Broken Shore 7.0 - Ashbringer - Dest Avoidance - Fel Fire Area Trigger - GJC"] = {
230728,
},
["Legion Dungeon - Fel Stream Visual"] = {
230729,
},
["Legion Dungeon - Fel Stream Visual 2"] = {
230730,
},
["Legion Dungeon - Portal Visual"] = {
230731,
},
["6.2 Hellfire Raid - Kilrogg Deadeye - Fel Pool"] = {
230732,
},
["7.0 Legion - Fel - Fel Slagblast"] = {
230733,
},
["Foundry Raid - Hanz & Franz - Smoke Visual"] = {
230734,
},
["7.0 Kirin Tor Shore - Protective Dome - CRT"] = {
230735,
},
["Legion Dungeon - Fel Fire Visual"] = {
230736,
},
["7.0 Azsuna - Rift 01 - East Chasm -> West Chasm"] = {
230737,
},
["7.0 Azsuna - Rift 01 - West Chasm -> East Chasm"] = {
230738,
},
["7.0 Legion Invasion - Impassible Shield"] = {
230739,
},
["7.0 Highmountain - Thunder Totem - Teleport top to base"] = {
230740,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Entrance - GJC"] = {
230741,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Exit - GJC"] = {
230742,
},
["Fel Fire Area Trigger"] = {
230743,
},
["7.0 - Azsuna - Demon Invasion - Fel Beam - CRT"] = {
230744,
},
["7.0 Artifacts - Icecrown - Mal'Ganis Movement Aura - LWB"] = {
230745,
},
["7.0 Naga Dungeon - Wrath of Azshara - Tidal Wave - KLH"] = {
230746,
},
["Warden Dungeon - Trash - Boss 4 - Elune's Light - Ambient"] = {
230748,
},
["7.0 Artifacts - Monk - Start Order Formation - Dust Fall VFX"] = {
230749,
},
["7.0 Artifact - Demon Hunter - Varedis - Throw Glaive (2) Area Trigger 2 - CRT"] = {
230750,
},
["7.0 Artifacts - Druid Shrine - Toy - Aviana's Feather - GJC"] = {
230751,
},
["7.0 Artifacts - Hunter - Surv - Mist Damage - JMC"] = {
230752,
},
["Item - Stormheim - Static Field Trap"] = {
230753,
},
["7.0 Professions - Herbalism - Foxflower Scraps"] = {
230754,
},
["7.0 Artifacts - Frost Mage - Ebonchill Power - Frozen Orb Area Trigger"] = {
230755,
},
["Warden Dungeon - Trash - Spiderling - Barbed Web"] = {
230756,
},
["Creature - Holy Word: Sanctuary"] = {
230757,
},
["Legion Invasion - Legion Creep Test"] = {
230758,
},
["7.0 Artifact - Fury Warr - Thick Fog Area Trigger - CRT"] = {
230759,
},
["Valhallas - Teleporter - From Hunting Grounds - MRN"] = {
230760,
},
["Avenger's Shield (Creature, Scalable, Area Trigger Out and Return)"] = {
230761,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals A - KJD"] = {
230762,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals B - KJD"] = {
230763,
},
["Broken Shore Scenario 7.0 - Area Effects X"] = {
230764,
},
["Warden Dungeon - Boss 4 - Walkway"] = {
230765,
},
["Warden Dungeon - Boss 4 - Door Balcony"] = {
230766,
},
["7.0 Artifacts - Hunter - Surv - Boss Damage Mists - JMC"] = {
230767,
},
["7.0 Suramar: (DLA) - Teleporter Puzzle - Drift Charge"] = {
230768,
},
["7.0 Artifacts - Deadwind Harvester (Warlock) - Ariden Knockback Trigger - TSH"] = {
230769,
},
["PvP Talent - Monk - Ride the Wind"] = {
230772,
},
["Darkbrul Arena - Deep Shadows"] = {
230774,
},
["7.0 Adventure - PvP Towers - Arcane Orb - DWAB"] = {
230775,
},
["Darkbrul Arena Exit"] = {
230776,
},
["Darkbrul Arena Exit (Visual Only)"] = {
230777,
},
["7.0 Highmountain - Adventure (\"Mists Take You\", Mistladen Windfury 00, Area Trigger ) - ZtO"] = {
230778,
},
["Azsuna Finale - Khadgar's Shield - PRK"] = {
230779,
},
["7.0 Artifact - Druid - Rest - Acquisition - Emerald Dream - Choking Fog Area Trigger - GJC"] = {
230780,
},
["7.0 Artifacts - Nexus Vault - Heated Ground Trigger - TSH"] = {
230781,
},
["Suramar Raid - Dooomlord - Treasure Trest Visuals - MRN"] = {
230782,
},
["7.0 Artifacts - Druid - Guardian - Claws of Ursoc Barrier - Active VFX - LWB"] = {
230783,
},
["7.0 Artifacts - Nexus Vault - Arcane Ground Trigger (Narrow) (CSA)"] = {
230784,
},
["7.0 Artifacts - Nexus Vault - Unstable Ground Trigger (CSA)"] = {
230785,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 1 - Center Damage Trigger - GJC"] = {
230786,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 4 - Center Damage Trigger - GJC"] = {
230787,
},
["7.0 Val'Sharah - Temple of Elune - Moonbeam Visual (JAK)"] = {
230788,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Large - SBV"] = {
230789,
},
["7.0 Artifacts - Monk - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230790,
},
["7.0 Artifact - Holy Paladin - Light Sphere - CRT"] = {
230791,
},
["7.0 - Destiny Unfulfilled - Raid Marker Red  - CRT"] = {
230792,
},
["7.0 - Destiny Unfulfilled - Raid Marker Blue  - CRT"] = {
230793,
},
["7.0 - Destiny Unfulfilled - Raid Marker Purple - CRT"] = {
230794,
},
["Stormheim - Southern Coast - Drake Food - RZN"] = {
230795,
},
["7.0 Highmountain: zto - Skyhorn Strafing Run"] = {
230796,
},
["7.0 Artifacts - Rogue - Assass - Acquisition - Stage All - Crowd Concealment - GJC"] = {
230797,
},
["Stormheim - Gates of Valhallas - Holy Fog (Small)"] = {
230798,
},
["Stormheim - Gates of Valhallas - Holy Fog (Large)"] = {
230799,
},
["7.0 - Destiny Unfulfilled - Raid Marker Orange - CRT"] = {
230800,
},
["7.0 Suramar - Moon Guard - Bubble Visual (JAK)"] = {
230801,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - 03 Area Trigger - Right - KLH"] = {
230802,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - Left - KLH"] = {
230803,
},
["Mage - Frozen Orb <PvP Talent Version>"] = {
230804,
},
["7.0 Artifacts - Priest - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230805,
},
["7.0 Val'sharah: zto - \"Lost Wisp\" - Grouper Trigger"] = {
230806,
},
["7.0 Artifacts - Warrior - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230807,
},
["7.0 Artifacts - Shaman - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230808,
},
["7.0 Artifacts - Warlock - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230809,
},
["7.0 Val'sharah - Fog Beast Spawn Area Trigger (RKS)"] = {
230810,
},
["Mage - Frozen Orb"] = {
230811,
},
["7.0 Artifacts - Deadwind Executioner - Weapon Visual - TSH"] = {
230812,
},
["7.0 Artifacts - Paladin - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230813,
},
["7.0 Artifacts - DH - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230814,
},
["7.0 Nightmare Raid - UnGoro Trash - Nightmare Pool - SAN"] = {
230815,
},
["7.0 Nightmare Raid - Trash - Tainted Bloodpetal Lasher - Spores 1. Area Trigger - SAN"] = {
230816,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 1 (CSA)"] = {
230817,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 2 (CSA)"] = {
230818,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 3 (CSA)"] = {
230819,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Rune - SBV"] = {
230820,
},
["7.0 Artifacts - DK - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230821,
},
["7.0 Artifacts - Rogue - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230822,
},
["7.0 Artifacts - Mage - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230823,
},
["7.0 Professions - Fishing - Margoss' Retreat - Glow - PRK"] = {
230824,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier - SBV"] = {
230825,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier Large - SBV"] = {
230826,
},
["7.0 Suramar - City - Chapter Four - Lightning Cloud Spell Visual (JAK)"] = {
230827,
},
["Suramar Raid - Doomlord - Fel Goop - MRN"] = {
230828,
},
["7.0 Artifacts - Order Hall Portal - Warrior (CSA)"] = {
230829,
},
["7.0 Val'Sharah - Black Rook Rumble - Damage Powerup "] = {
230830,
},
["7.0 Val'Sharah - Black Rook Rumble - Speed Powerup "] = {
230831,
},
["7.0 Val'Sharah - Black Rook Rumble - Defense Powerup "] = {
230832,
},
["7.0 Val'Sharah - Black Rook Rumble - Healing Powerup "] = {
230833,
},
["7.0 Val'Sharah - Black Rook Rumble - Stealth Powerup "] = {
230834,
},
["7.0 Suramar: (DLA) - Arcway Scenario - Thalyssra's Barrier"] = {
230835,
},
["7.0 Artifacts - Druid - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230836,
},
["7.0 Artifacts - Hunter - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230837,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap - SBV"] = {
230838,
},
["Summon Hungering Withered"] = {
230840,
230841,
},
["Sky Jump"] = {
231166,
},
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
},
["Elisande Teleport"] = {
231470,
},
["Snow Volley"] = {
231487,
},
["Questioning"] = {
295816,
295826,
295827,
},
["Summon Small Time Elementals"] = {
232193,
232194,
},
["D'Bynn"] = {
233541,
236560,
},
["Boating"] = {
1261691,
},
["Choose Order Hall"] = {
234552,
},
["Bonespike Trap"] = {
244908,
},
["Taxi"] = {
337456,
397463,
},
["Shadow Dome"] = {
235294,
},
["Flight Escape"] = {
235540,
},
["Jump Charge Dest Ground"] = {
235741,
},
["Fel Corrupted"] = {
236137,
239088,
239444,
},
["Sun Reaver"] = {
236182,
},
["Creep Camp - On All Killed"] = {
236267,
},
["Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
236570,
},
["Gold"] = {
384520,
},
["Drake Barrier Visual"] = {
237248,
},
["Out of Control"] = {
237357,
},
["Planar Rip"] = {
237370,
},
["Fel-Touched"] = {
1293510,
1293546,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["Clean Up"] = {
1240460,
},
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Horse Race Portal Visual"] = {
238525,
},
["Doug test - new spell for visuals"] = {
238632,
},
["Felessence Upgrade"] = {
239139,
239140,
239141,
},
["Repairing"] = {
1241817,
},
["Campaign Cooldown"] = {
239972,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
},
["Enter Broken Shore Scenario"] = {
240156,
},
["Blinding Rage - Light Fog"] = {
240241,
},
["Blinding Rage - Medium Fog"] = {
240242,
},
["Blinding Rage - Heavy Fog"] = {
240243,
},
["Cosmetic - Vision Orb State"] = {
240392,
},
["AI Gulch"] = {
240424,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["AI Gulch Start"] = {
240504,
},
["AI Gulch Stop"] = {
240505,
},
["Fel Fog"] = {
240907,
},
["Grand Cleave"] = {
241179,
},
["Deploy Reconstitution Matrix"] = {
241512,
},
["Mod Scale -40% to -60%"] = {
241643,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["Guilty Conscience"] = {
424856,
},
["Dispel Shadows"] = {
242695,
},
["Kul Tiras Zone Choice"] = {
242771,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Mogu Rune Visual"] = {
243633,
250621,
},
["Spawn Bunny"] = {
243850,
},
["Pterrordax"] = {
243919,
246244,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
},
["Direhorn"] = {
243944,
},
["Learn Spell"] = {
435312,
},
["_JKL - Copy in place example"] = {
244409,
},
["Summon Empowered Tentacles"] = {
245037,
},
["Cover Spell"] = {
296427,
},
["Camera: Test - IGC"] = {
245732,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["Dark Shift"] = {
245789,
},
["Load Ammo"] = {
246201,
246311,
},
["Terror of Urok"] = {
246275,
},
["Flame State"] = {
246496,
},
["Walk"] = {
398149,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Randall's Boat"] = {
247435,
},
["Placing Incense"] = {
247502,
},
["Iron"] = {
261664,
},
["_JKL - AI Behavior Tree Test"] = {
248536,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Shadow State"] = {
249500,
},
["Exit Ship"] = {
249568,
},
["Fel State"] = {
249595,
},
["Voidstream Visual"] = {
250522,
},
["Animate Sphere"] = {
250716,
255731,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Void Orb Visual"] = {
250809,
},
["Purifying Flame"] = {
286467,
},
["Flynn's Flask"] = {
251027,
},
["Tear Down"] = {
1227756,
},
["Urok's Area Trigger"] = {
251629,
},
["Reset Spell"] = {
251720,
},
["Mole Machine"] = {
390156,
},
["Alchemical Infusion"] = {
252927,
},
["Legion Bombardment"] = {
255713,
257364,
},
["Blessing of the Righteous"] = {
254210,
},
["Ju'ngo Area Trigger"] = {
254357,
},
["Unleash Darkness"] = {
474519,
},
["Free T'paartos"] = {
254817,
},
["Larry VFX Test"] = {
255507,
},
["Lightning Torrent"] = {
444057,
},
["Sandcharger Explosion"] = {
255698,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["REUSE ME (DNT)"] = {
282541,
},
["Azerite Infusion"] = {
275806,
275812,
275819,
},
["Upheaval"] = {
273615,
},
["Teleport to Atal'Dazar"] = {
257700,
},
["Teleport to Freehold"] = {
257701,
},
["Witch Channel"] = {
266050,
},
["Port to Sunwell Portal"] = {
257999,
},
["Talanji's Fury"] = {
258066,
},
["Generic - Demon Creator Full Heal"] = {
258193,
},
["Kill Credit (DNT)"] = {
289210,
289938,
320090,
361456,
386217,
399737,
406114,
},
["Port to End Scene Location"] = {
258348,
},
["Armor Scraps"] = {
261713,
},
["Necrotic Explosion"] = {
315907,
},
["Sewer Trap"] = {
258639,
},
["REUSEME"] = {
372867,
372889,
},
["Jeremy's Test Spell"] = {
258688,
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
["Killing Bullet"] = {
259162,
},
["Client Scene Start (DNT)"] = {
259564,
},
["Boundless Rot"] = {
273056,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["Completely Sated"] = {
259953,
},
["Destroy Larva"] = {
260418,
},
["Helping"] = {
410174,
},
["Mod Scale 130%"] = {
260742,
},
["Gob Squad, Attack!"] = {
261223,
},
["Success"] = {
383655,
},
["Ride Mine Cart"] = {
261487,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
},
["Wood"] = {
261665,
},
["Silithid Charge"] = {
261959,
},
["Chum in the Water"] = {
262003,
},
["JKL - Overwrite test"] = {
262437,
},
["Air Supplies Drop Airplane Sound"] = {
262457,
},
["_JKL - Revert Test"] = {
262533,
},
["Floating Scroll"] = {
263241,
},
["Firestick Impact"] = {
263403,
},
["Soul Ward"] = {
310588,
},
["Avatar of the Desert"] = {
263633,
263851,
},
["Spawn Trash"] = {
263753,
},
["Woodchuck"] = {
263897,
},
["Summon Webbed Lumberjack"] = {
263955,
},
["Azerite Empowered"] = {
275765,
295050,
296706,
302866,
},
["Placing Distraction"] = {
264310,
},
["Wisp Credit"] = {
264366,
},
["Shell Slam"] = {
363729,
},
["Attack Spell"] = {
264429,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Brew Potion"] = {
265060,
265064,
},
["Francesco Test - Aura"] = {
265156,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Mod Scale 115%"] = {
265731,
},
["Summon Scrap Metal"] = {
266078,
},
["Breaking Chains"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Azerite Absorption"] = {
278126,
284976,
284978,
},
["Statue Toppled"] = {
266987,
},
["Vorrik's Wrath"] = {
267349,
},
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["Fungalmancer Death"] = {
267654,
},
["Cleansing Purge"] = {
269057,
},
["Cleanup Water Bucket"] = {
268390,
417331,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Whirling Torrent"] = {
268768,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Flight to Altar of Rot"] = {
269323,
},
["Dazar Health Percentages"] = {
269563,
},
["Azerite Blast"] = {
283405,
},
["Blood Wave"] = {
462268,
},
["Sea Stalk Stem"] = {
270011,
},
["Summon Abomination"] = {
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
346840,
347165,
347211,
347212,
},
["Ride Wagon"] = {
270229,
},
["Spirit Missile"] = {
270476,
},
["Friendly Troll Spirit Spawn"] = {
270691,
},
["Akunda's Bite Charged"] = {
270885,
},
["Mythic Summon Adds"] = {
271099,
},
["Breaking Sea Mine Chains"] = {
271535,
},
["Action 4"] = {
271825,
},
["Action 5"] = {
271826,
},
["Mod Scale -23%"] = {
272359,
},
["Overhead Assault"] = {
403787,
},
["Picked Up Sharkbait's Dish"] = {
272722,
},
["Picked Up Sharkbait's Food"] = {
272725,
},
["Failed Jani's Challenge"] = {
273156,
},
["Twist the Knife"] = {
285436,
},
["Ping Nathanos"] = {
285245,
},
["_JKL - Stamp Test"] = {
273989,
},
["Nom to Nom Bump"] = {
274078,
},
["Siege Trigger"] = {
274114,
279613,
},
["Void Ritual"] = {
1214717,
},
["Shifting Sands"] = {
274234,
},
["Wild Frenzy"] = {
274240,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["Tock"] = {
274431,
},
["Remote Deactivation Protocol"] = {
274616,
},
["Collect Unsanctified Storm Silver"] = {
274691,
},
["P3 Transition Visual"] = {
275151,
275152,
275153,
},
["Void Offering"] = {
275213,
},
["Create Skull"] = {
276065,
334787,
},
["Env"] = {
276245,
},
["Generic Ping to Self"] = {
276818,
336798,
},
["Strain"] = {
277034,
},
["Remove Strain"] = {
277268,
},
["Burst of Life"] = {
286276,
},
["Arcanist's Shroud"] = {
277748,
},
["[DNT] Jen's Flavor Spell"] = {
278686,
},
["Looted Treasure"] = {
278794,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
},
["First Fragment Found"] = {
279021,
},
["Second  Fragment Found"] = {
279022,
},
["Third Fragment Found"] = {
279023,
},
["Fourth Fragment Found"] = {
279024,
},
["Scourge of Zem'lan"] = {
279237,
},
["Champion of the Vulpera"] = {
279238,
},
["Dune Rider"] = {
279239,
279240,
279241,
279242,
},
["A Loa of a Tale"] = {
279257,
},
["Dive Bar Hop"] = {
279258,
},
["[DNT] Kill Credit"] = {
324477,
324478,
324481,
328646,
328648,
328653,
328962,
359505,
444513,
447011,
1213844,
1217264,
1246101,
1247299,
1254087,
1258079,
1258897,
1286023,
1286647,
1291096,
1314386,
},
["[DNT] Cancel Aura"] = {
308093,
453891,
453907,
1290663,
1291829,
1325498,
1325752,
},
["[DNT] Flavor Spell"] = {
279295,
279296,
279297,
279298,
},
["Backup Spell [DNT]"] = {
396942,
397028,
397029,
},
["Empowering the Heart of Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Heart of Azeroth Item Level Increase"] = {
295717,
},
["Tracking Flag"] = {
1260255,
},
["Ping Summons - Abandon Bombing Run"] = {
280836,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Doug Test - Rampage"] = {
281316,
},
["Portal Effect: Dazar'alor"] = {
283546,
},
["[DNT] Interact"] = {
283856,
283859,
285456,
285458,
},
["[DNT] Send Event"] = {
432360,
432456,
432553,
1242888,
},
["[DNT] Finale Summons"] = {
281673,
281677,
281680,
281683,
281687,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Hundred Fathom Lure"] = {
281953,
},
["Erics Test"] = {
282000,
},
["Trident of Deep Ocean"] = {
283088,
},
["Cleanup Smoke Bombs"] = {
282335,
},
["Invent!"] = {
282591,
},
["Find the Ocean Relic"] = {
282698,
282712,
282714,
},
["Animate Debris"] = {
282767,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Give Letter"] = {
282950,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Trident Head"] = {
284416,
},
["Trident Haft"] = {
284417,
},
["Leave"] = {
460640,
472431,
1217012,
},
["Directed Azerite Blast"] = {
283224,
},
["frost nova cosmetic"] = {
283589,
},
["Remove maintain summons"] = {
283605,
},
["Found the Void Stone"] = {
283669,
},
["Cancel Maintain Summons"] = {
298091,
},
["Paint Sprayers - Green"] = {
284248,
},
["Xal'atath, Blade of the Black Empire"] = {
284289,
},
["Words of Akunda"] = {
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
},
["Bolt Spitter"] = {
292692,
297952,
},
["Solar Bulwark"] = {
284547,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["Flames of A'lar"] = {
284638,
284640,
},
["Summon A'lar"] = {
284648,
},
["Ping Sira"] = {
284677,
},
["Cancel Auras (DNT)"] = {
285043,
},
["GreenReset"] = {
285138,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["Vent Jets"] = {
1216286,
1216397,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["Place Xal'atath"] = {
285862,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["Harmonious Spirits"] = {
286488,
},
["Rocket Ride"] = {
286860,
},
["Bomber Launch"] = {
286863,
},
["Pozzik's Bomber Ride"] = {
286926,
},
["Teleport to Aircraft Carrier"] = {
286952,
},
["On Autopilot"] = {
286964,
313079,
},
["Out of Bounds! (Teleport)"] = {
286966,
},
["Out of Bounds (Warning)"] = {
286968,
344601,
344652,
428935,
449230,
},
["Out of Bounds! (Periodic - Warning)"] = {
286969,
344602,
344631,
344649,
},
["Cancel: On Autopilot"] = {
286972,
},
["Ready To Fight"] = {
287000,
},
["Pozzik's Bomber Visuals"] = {
287002,
},
["Cancel: Ready To Fight"] = {
287011,
},
["Gyrocopter Pilot - Male 01"] = {
287035,
305608,
},
["Ride Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Port Boarding Party Spawn"] = {
287189,
},
["Blight Gas Explosion"] = {
287236,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Animate"] = {
317355,
},
["Teleport Gnomeregan"] = {
288098,
},
["Teleport Halls of Stone"] = {
288106,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Doomsoul Visuals"] = {
288480,
},
["Doomsoul Visuals (Ritual)"] = {
288489,
},
["Push Loot"] = {
456076,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["Xal'atath Awakened"] = {
289161,
},
["[DNT] - Flavor Spell 9"] = {
303150,
},
["Lightlocked"] = {
289747,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Shield Protocol"] = {
289817,
},
["Rapid Fire!"] = {
289845,
},
["Gnomeregan's Finest"] = {
290039,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Battlebot Scrambler"] = {
290465,
},
["Ancient Shrine Summons"] = {
290503,
},
["Ancient Mote of Power"] = {
290518,
},
["Lightning Zap 5000"] = {
290592,
290628,
296296,
},
["Volatile Blaster"] = {
290651,
293083,
},
["Weapon 4"] = {
290612,
},
["Bot Re-Energizer"] = {
290600,
291809,
},
["Teleport [DNT]"] = {
332558,
389613,
397556,
397557,
397558,
397562,
397563,
397564,
439845,
440318,
440321,
451540,
1226778,
},
["Despawn Mechs"] = {
290706,
},
["Despawn Mechs 2"] = {
290767,
},
["Reset Orc Fight"] = {
290782,
},
["Tutorial - Camera (DNT)"] = {
290800,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Apply 1 Parts < 10"] = {
290877,
},
["Apply 10 Parts (Spawn)"] = {
290893,
},
["Apply 10 Parts (Restock)"] = {
290894,
},
["Reset Jenkins Fight"] = {
290914,
},
["[DNT] Cancel Vehicle"] = {
422607,
},
["Create 3 Spare Parts"] = {
291195,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Grant Anvil"] = {
291312,
},
["Gold Pile"] = {
1227528,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Console Activation Reaction"] = {
292265,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Supercollider"] = {
292366,
297944,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Destroy Items (DNT)"] = {
292656,
},
["Ricket's Special Delivery"] = {
293066,
293069,
466453,
},
["Sanity is Lost"] = {
292681,
},
["Cleanup Migration"] = {
292812,
},
["Portal Effect: Fate's End"] = {
292834,
},
["Squishing"] = {
317175,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["[DNT] Flag Tracking Quest"] = {
367037,
406027,
},
["Give Player Hides"] = {
293049,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Doomplate"] = {
293867,
},
["Glaivezooka"] = {
294108,
},
["Paint Spill"] = {
294205,
295370,
},
["Check Drain Battery"] = {
294233,
},
["Activate Security Tower"] = {
294235,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Allies Called"] = {
294851,
},
["Fleeing"] = {
294974,
},
["Fleeing Blocker"] = {
294975,
},
["The Crucible End"] = {
294997,
},
["Nullifier Transport Relay"] = {
295207,
},
["Throw Trash"] = {
324150,
},
["Phantom Pain"] = {
295527,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["Debug Chests"] = {
295631,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Dark Pulse"] = {
437476,
},
["Purify Totem"] = {
296265,
},
["Summon Crab"] = {
361043,
373504,
},
["Greasemonkey Skysneaker Ride"] = {
296463,
},
["Coral Growth"] = {
299689,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Time Displacement"] = {
296644,
},
["Tesla Coil Defense System"] = {
296731,
},
["Item Upgrade"] = {
296758,
297032,
306008,
306011,
306012,
},
["Invoke Niuzao"] = {
296818,
},
["Go Elsewhere"] = {
297011,
},
["Create Power Core Schematics"] = {
297068,
},
["Thunderblast"] = {
297457,
},
["Intense Flames"] = {
297539,
},
["Cast Ice [DNT]"] = {
297583,
},
["Untalent Raid"] = {
298243,
},
["Symmetry Ride"] = {
298248,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["Paint Sprayer- Orange"] = {
298469,
},
["Paint Sprayer- Blue"] = {
298471,
},
["Thrown Trash Impact(MDE)"] = {
298483,
},
["Destroying Catapult"] = {
298501,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["Tussle Tonks"] = {
299209,
},
["Vision of the Void"] = {
299218,
299227,
299278,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["Croc"] = {
299618,
},
["Nefarian"] = {
299660,
},
["Wavedancing"] = {
299826,
},
["Big Splash"] = {
458166,
},
["[DNT] Credit - Objective Complete"] = {
315449,
},
["Ear Hustlin'"] = {
299908,
},
["Siege"] = {
302450,
},
["Air Filled Bladder"] = {
299997,
},
["Candelabra"] = {
300093,
},
["Anima Stream"] = {
300112,
},
["Follow Taxi Path"] = {
300246,
301203,
},
["[DNT] Remove Item"] = {
381600,
381895,
381941,
382462,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Upgrade Cloak"] = {
301500,
301579,
301589,
301600,
301601,
301602,
301603,
301604,
301605,
301606,
301608,
301609,
301610,
301613,
319707,
},
["The Doppel Gate"] = {
301595,
},
["Image of Azshara"] = {
301597,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["Mod Scale 120%"] = {
301651,
},
["Seen Horde (DNT)"] = {
301707,
},
["Cosmetic Fire (Structure)"] = {
301908,
},
["Coin Spit"] = {
302038,
302039,
},
["[DNT] Teleport"] = {
311095,
433558,
1225740,
1225811,
1227094,
1227433,
1246474,
1247373,
1250422,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1270578,
1278024,
1278031,
1278032,
1294893,
1294907,
},
["OOX-Bomber/MG Ride"] = {
302217,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Void Sight"] = {
302419,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Placeholder [DNT]"] = {
303030,
},
["jkwon speel t1a"] = {
303099,
},
["jktes2a jkwon"] = {
303100,
},
["jkwon test3aa"] = {
303101,
},
["jkwontest4aa"] = {
303102,
},
["jkwon test 5a"] = {
303106,
},
["Aerial Suppression"] = {
303151,
},
["Pop!"] = {
303327,
},
["Equip Azerite Weapons"] = {
303464,
},
["Junkbrat's Broiler"] = {
303785,
},
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Flag Tracking Quest [DNT]"] = {
396944,
397059,
},
["Egg Drop"] = {
303962,
},
["Incubating Zoatroid"] = {
303965,
},
["A Smack of Jellyfish"] = {
303966,
},
["Shadow Split"] = {
342134,
},
["Ping [DNT]"] = {
1238022,
},
["Swap Loot"] = {
304596,
304597,
304598,
},
["Summon Snapdragon"] = {
361078,
},
["Soundtest Bag Open Sound Only"] = {
305279,
},
["Boat Safety Teleport"] = {
305310,
},
["Accuser's Rebuke"] = {
305987,
},
["Return to Gate"] = {
306170,
306182,
},
["[DNT] Start Conversation"] = {
422647,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["Create Mallet"] = {
306762,
},
["Anima Collector"] = {
306882,
},
["Jailer's Tower: Port to Level 5"] = {
307184,
},
["Jailer's Tower: Port to Level 10"] = {
307188,
},
["Jailer's Tower: Port to Level 15"] = {
307190,
},
["Jailer's Tower: Port to Level 20"] = {
307191,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Illusionary Projection"] = {
307725,
},
["Dredging"] = {
324216,
},
["Alarm Horn"] = {
307912,
},
["Archon Fragment - Spawn Enemies"] = {
307929,
},
["Kill Credit: Fronds"] = {
307935,
},
["Kill Credit: Gravel"] = {
307938,
},
["Kill Credit: Shroom"] = {
307939,
},
["Kill Credit: Root"] = {
307940,
},
["Kill Credit: Thorn"] = {
307941,
},
["Reform Bones"] = {
308057,
},
["Carrying Teapot"] = {
308049,
},
["Destroy Mushrooms"] = {
308126,
},
["Summon Demons"] = {
308310,
},
["Teleport to Necropolis"] = {
315789,
},
["Shred of Insanity"] = {
308675,
},
["Activate Soul Anchor"] = {
308714,
308740,
},
["Monstrous Effort"] = {
327000,
},
["Mindless Strikes"] = {
326999,
},
["[DNT]"] = {
462788,
463520,
463522,
1227720,
1227722,
1271334,
},
["Relocation"] = {
309322,
317259,
},
["Cancel Stealth"] = {
309972,
},
["Hunting Inquisitor Sorin"] = {
310240,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Hunting Inquisitor Petre"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Hunting Inquisitor Otilia"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Hunting Inquisitor Traian"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Hunting High Inquisitor Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Hunting High Inquisitor Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Hunting High Inquisitor Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Hunting High Inquisitor Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Hunting Grand Inquisitor Nicu"] = {
310295,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Hunting Grand Inquisitor Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Abomination - Choose"] = {
310429,
},
["50UL-TR4P"] = {
343987,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Toxic Floor"] = {
310619,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Viewing Memory"] = {
315330,
},
["Vomitous"] = {
310979,
},
["[DNT] Unused"] = {
321983,
375702,
},
["Dusting Anima"] = {
313090,
},
["Summon Ghosts"] = {
311515,
},
["Twigin's Ride Aura"] = {
311795,
},
["Cancel Take City"] = {
312115,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Cancel Aura [DNT]"] = {
454858,
467126,
467871,
468404,
1228191,
1240307,
},
["Random Fear"] = {
312207,
},
["Control Location - Reset 1"] = {
312314,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["[DNT] Eject"] = {
312823,
},
["Carrying Forbidden Tomes"] = {
312993,
},
["Drop Forbidden Tomes"] = {
312997,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["Hatched Chrysalis Placed"] = {
313013,
},
["Witnessed"] = {
313043,
},
["Maw Flames"] = {
313296,
},
["Goblin Landmine Drone"] = {
313467,
},
["Ogre Transformation"] = {
313583,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Abomination - Visual"] = {
313735,
},
["[DNT] Dummy"] = {
398407,
464205,
464522,
464574,
464576,
464577,
464910,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Placing Mawstone"] = {
314004,
},
["Masked"] = {
314025,
},
["Anima Transfer"] = {
324418,
},
["Necrotic Ritual"] = {
314144,
316979,
325406,
325408,
326249,
},
["Mawstone Purpose Discovered"] = {
314146,
314362,
321824,
},
["\"Try Not to Explode\" Abandoned"] = {
314178,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Cancel all \"Try Not to Explode\" Mechanics"] = {
314354,
},
["Draka's Guidance"] = {
314465,
314641,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["Kael'thas's Conviction"] = {
314613,
314637,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Dreamer's Chrysalis Bound"] = {
315016,
},
["Vision Form"] = {
315052,
315053,
315110,
456478,
},
["Memory"] = {
434318,
442980,
443034,
443060,
1304189,
},
["Enter End of the Dream"] = {
315155,
},
["Library Defenses"] = {
315166,
},
["Leave End of the Dream"] = {
315160,
},
["Bone Growth"] = {
323055,
},
["Attack the Temple"] = {
315345,
},
["Ping Ysera"] = {
315348,
},
["Finish End of the Dream"] = {
315422,
},
["Spell of Transportation"] = {
320466,
},
["Ride Gargoyle [DNT]"] = {
315771,
315798,
315799,
315800,
315812,
315813,
362602,
366774,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
},
["Emeni Move"] = {
316033,
},
["Cursed!"] = {
1308503,
},
["Cancel Grimshadow"] = {
316251,
},
["Test [DNT]"] = {
332441,
341806,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Necrotic Absorption"] = {
317017,
},
["Enter Battle for Tirna Glayn"] = {
317071,
},
["[DNT] Corruiption Effect Debug"] = {
317267,
317441,
317446,
317447,
317448,
317449,
317451,
317452,
317454,
317455,
317456,
317457,
317461,
317462,
317463,
317469,
317471,
317472,
317476,
317477,
317479,
317482,
},
["Dragging Mephiles"] = {
320178,
},
["Doug Test - Cackle"] = {
317438,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["[DNT] Credit - Elite Objective Complete"] = {
317832,
},
["Javelin Throw"] = {
351185,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["Enter The Path of Totality"] = {
318008,
},
["Carry Heart"] = {
318066,
},
["Toss Heart"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["[DNT] Summon Parts"] = {
318106,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["Summon Ash Elemental"] = {
319419,
},
["Cleansing Power"] = {
318465,
},
["[DNT] Corruption Effect Debug"] = {
318500,
318501,
318502,
318503,
318504,
318505,
318506,
318507,
318508,
318509,
318510,
318511,
318512,
318513,
318514,
318515,
318516,
318517,
318518,
318519,
318520,
318521,
318522,
318523,
318524,
318526,
318527,
318528,
318529,
318530,
318531,
},
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Fist of Krengaath Unlurk FX"] = {
319148,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Summon Ash Elemental Broadcast Local Push Data"] = {
319307,
},
["Glimmer Pollinate"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Careful Skinning"] = {
322727,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["Teleport to Ledge [DNT]"] = {
356135,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
426100,
435099,
435346,
435530,
435562,
436301,
1308969,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Pick Up Key"] = {
355288,
355290,
355293,
},
["Clear Debris"] = {
320426,
},
["Glowing Trail"] = {
320427,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Portal Down Visual"] = {
320684,
},
["Xav"] = {
320695,
},
["Corpse Pile"] = {
334182,
},
["[DNT] Relocation"] = {
320977,
},
["Bomb Bola"] = {
330555,
},
["Engorge"] = {
321402,
},
["Teach Flight"] = {
321839,
},
["Blinding Smoke"] = {
321986,
},
["Tubbins's Teapot"] = {
322057,
},
["Mograine's Justice"] = {
322704,
322705,
},
["Zolramus Gateway"] = {
334907,
},
["Pursuing Serenity"] = {
322989,
},
["Get Lost in Thought"] = {
323004,
},
["Discuss Tea Flavors"] = {
323005,
},
["Enjoy the Aroma"] = {
323007,
},
["Blessing Light"] = {
323070,
},
["Judgment: Pride"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Judgment: Abusive"] = {
323179,
},
["Judgment: Coward"] = {
323181,
},
["Judgment: Greed"] = {
323183,
},
["Judgment: Hypocrite"] = {
323185,
},
["Cancel: Accused Aura [DNT]"] = {
323196,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Food Fight!"] = {
323562,
323574,
},
["Player Choice 1"] = {
323754,
},
["Scavenge Weapon"] = {
323956,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["Tint"] = {
324084,
353614,
},
["To Your Health!"] = {
324126,
},
["Kill Credit [DNT]"] = {
324320,
372928,
372984,
373066,
378265,
382202,
382208,
382209,
382653,
382655,
383053,
383054,
383056,
386261,
399068,
399083,
},
["Lost Sybille's Story"] = {
324554,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Theotar's Story"] = {
324573,
},
["Vulca's Story"] = {
324576,
},
["Gubbins and Tubbins's Story"] = {
324582,
347809,
},
["Stampeding Charge"] = {
324913,
},
["Blade Volley"] = {
325082,
},
["Crucible of Souls"] = {
325487,
},
["Send Gossip Event"] = {
325864,
326300,
336505,
},
["Throw Slime"] = {
325946,
},
["Venomlings"] = {
325977,
},
["[DNT] Create Conversation"] = {
1296482,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Start Quest 4"] = {
326250,
},
["[DNT] Quest Complete"] = {
1239296,
1239298,
1239299,
1239301,
1248018,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Cold Front"] = {
413292,
1316445,
1316446,
1316447,
},
["[DNT] Cauldron Escort"] = {
328597,
},
["Moonberry Followed"] = {
327560,
},
["[DNT] Conversation"] = {
472942,
473835,
473879,
473888,
473894,
473905,
1239381,
1240096,
1241605,
1286152,
1287007,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Finished Runeblade"] = {
328115,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Soul Torrent"] = {
328323,
328377,
328378,
},
["Forging Runeblade"] = {
328427,
},
["Glowing Talk"] = {
328522,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["Cancel Gather Shadows"] = {
328999,
},
["Cancel Distance Check Aura"] = {
329070,
},
["[DNT] Play Conversation"] = {
429209,
429210,
429212,
429213,
429218,
1239341,
1247300,
1247369,
1262046,
},
["Theotar's Tea Set"] = {
329473,
},
["Holding Theotar's Tea Platter"] = {
329474,
},
["Theotar's Toasting Cup"] = {
329568,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["[DNT] Test"] = {
449362,
},
["Port to Ardenweald"] = {
370341,
},
["Drain Nightseed (DNT)"] = {
330450,
},
["Drust Magic Leak (DNT)"] = {
330460,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Wildseed Carrier"] = {
330984,
},
["Lil' Eddie"] = {
331438,
},
["Remove Spirit Cradle"] = {
331509,
},
["Blocker Aura: Spell 1 [DNT]"] = {
331693,
},
["Blocker Aura: Spell 2 [DNT]"] = {
331694,
},
["Blocker Aura: Spell 3 [DNT]"] = {
331696,
},
["First Toy Found"] = {
331857,
},
["Second Toy Found"] = {
331858,
},
["Third Toy Found"] = {
331859,
},
["Fourth Toy Found"] = {
331860,
},
["Fifth Toy Found"] = {
331861,
},
["Sixth Toy Found"] = {
331862,
},
["Lunarlight Bud - Flag Quest"] = {
331875,
331876,
331877,
331878,
331879,
331880,
331881,
331882,
331883,
331884,
331885,
331886,
331887,
331888,
331889,
331890,
331891,
331892,
331893,
331894,
331896,
331897,
331898,
331899,
331900,
338283,
338284,
338285,
338286,
338287,
},
["DNT WIP"] = {
331973,
},
["Cancel: Everything"] = {
332221,
},
["Possession (DNT)"] = {
332285,
},
["[DNT] Speed Boost"] = {
421752,
425145,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Moonberry Wings"] = {
332434,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Harvester's Fury"] = {
332891,
},
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
},
["Cosmetic - Necromancer Party Hat"] = {
333151,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Dance Practice"] = {
333410,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Nightmare Tendrils"] = {
333608,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Burrowing [DNT]"] = {
333752,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["Carrying Gormling"] = {
333992,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Wave of Darkness"] = {
334187,
},
["Conversation [DNT]"] = {
470150,
470151,
470180,
470191,
1266186,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Earthen Crush"] = {
407590,
},
["Ta'saran's Trap"] = {
334588,
},
["Elusive Faerie Cache"] = {
334627,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Start Covenant Choice Convo"] = {
335029,
},
["Create Backpack"] = {
335131,
},
["Show me the money"] = {
336113,
},
["Tubbins's Lucky Teapot"] = {
336325,
},
["[DNT] Dummy Ping"] = {
450814,
},
["Formal Teapot"] = {
336676,
336689,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Copy Me"] = {
337615,
},
["Exposed to Danger"] = {
344742,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Work Materials Looted"] = {
338675,
},
["Muck Pool"] = {
338870,
},
["Reciting"] = {
338915,
},
["Restoring"] = {
339329,
},
["Test - Set Kyrian"] = {
339431,
},
["Test - Set None"] = {
339432,
},
["Test - Set Necrolord"] = {
339433,
},
["Test - Set Night Fae"] = {
339434,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Fungal Buoyancy"] = {
340178,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Xy'mox Phase Transition"] = {
340558,
},
["Carrying Anima Canister"] = {
340656,
},
["Kael'thas Dummy Data"] = {
341241,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Ready to Hurl"] = {
341464,
},
["Hurl Me High!"] = {
341465,
},
["Hurl Me Low!"] = {
341466,
},
["Hurl Me Left!"] = {
341467,
},
["Hurl Me Right!"] = {
341468,
},
["Enchanted Parasol"] = {
341469,
},
["Hurling Through the Air"] = {
341470,
},
["Gratitude of the Liberated"] = {
342276,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Knock Kaal Away pt. 0 v2"] = {
342627,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["[DNT] Drop Shard"] = {
342696,
},
["Maldraxxus"] = {
343261,
343262,
343263,
343264,
343265,
343266,
343267,
343268,
343269,
},
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Taxi to Bastion"] = {
344960,
},
["Taxi to Maldraxxus"] = {
344961,
},
["Taxi to Ardenweald"] = {
344962,
},
["Taxi to Revendreth"] = {
344963,
},
["Noblesse Oblige"] = {
345199,
},
["Visual Effect [DNT]"] = {
345731,
},
["Pet Mount Special"] = {
346408,
},
["Repairing Bell"] = {
346730,
346872,
346893,
346895,
346897,
346899,
346901,
346903,
346905,
346907,
},
["Debug (DNT)"] = {
397078,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Reactive Slimeflesh"] = {
346989,
},
["Repaired: Bell 02 [DNT]"] = {
347032,
},
["Repaired: Bell 03 [DNT]"] = {
347033,
},
["Repaired: Bell 04 [DNT]"] = {
347034,
},
["Repaired: Bell 05 [DNT]"] = {
347035,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Summon Stanikos"] = {
347196,
},
["Stitched Fist"] = {
347209,
},
["Sylvanas"] = {
353660,
355148,
},
["Release Animals"] = {
347739,
},
["Ping Random Unique Customer"] = {
348001,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["[DNT] Note Stacks"] = {
348563,
},
["Construction Finished [DNT]"] = {
348906,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Whistlewind Hook"] = {
349300,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["_JKL - test"] = {
349810,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Finish Battle of Ardenweald"] = {
349960,
359263,
},
["Leave Battle of Ardenweald"] = {
349961,
},
["Enter Battle of Ardenweald"] = {
349973,
351736,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Skyja's Loyalty"] = {
350472,
356066,
356067,
356068,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Fly to Skyhold"] = {
350751,
},
["Teleport To Exoramas"] = {
350874,
},
["Teleport To Surface"] = {
350876,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["Tubbins to the Rescue!"] = {
351935,
},
["Loom of Fates"] = {
352991,
},
["Tea Wheelbarrow"] = {
352228,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Temel's Mission"] = {
352299,
},
["Aldalil Jump Charge"] = {
352416,
},
["All Grown Up"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Oozeling's Outfit"] = {
352870,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Tooltip"] = {
353335,
353337,
353338,
353339,
353341,
353344,
353345,
353346,
353347,
353356,
353357,
353358,
362231,
362233,
362234,
362235,
440513,
},
["Choofa's Joyride"] = {
353796,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["Wrath Unleashed"] = {
354049,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
375101,
417266,
417283,
419424,
419425,
432312,
434235,
434751,
435543,
437210,
444238,
456920,
1231796,
1248477,
1249267,
1250234,
1250243,
1282854,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Portal Spell Cover"] = {
354220,
},
["[DNT] Spawn"] = {
468477,
},
["Dropped Soul Prison"] = {
354601,
354651,
354652,
354814,
354817,
354819,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Mailroom Door Explosion"] = {
354939,
},
["Running Slam"] = {
355186,
},
["Overloading Force"] = {
355364,
},
["Mawsworn Shackles"] = {
357843,
},
["Reorientation Buffer"] = {
355607,
},
["Cancel Everything [DNT]"] = {
368807,
368808,
},
["Taming the Wilderling"] = {
356137,
},
["Shackles of Malediction"] = {
356568,
},
["Escorting Assault Supplies"] = {
356670,
},
["[DNT] Area Trigger Visual"] = {
409390,
410347,
},
["Holding On"] = {
357003,
371801,
400210,
406852,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["[DNT] Test Spell"] = {
400151,
},
["Reinforcing the Assault"] = {
357487,
357488,
357490,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Swagsnout Gromit"] = {
357939,
359012,
},
["Surfing"] = {
358147,
358246,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Arvillo Wavechaser"] = {
358251,
},
["Dungeon Journal Tokens"] = {
358629,
},
["[DNT] Placeholder"] = {
358660,
358661,
358662,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Flash Fang"] = {
358726,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["Boostland Scenario Step"] = {
359163,
},
["Progenium Cloud"] = {
359212,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Controlling the Progenitor Bot"] = {
359826,
},
["Spawn Hand"] = {
361239,
},
["Firim's Portal"] = {
362367,
362368,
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
["Scouting Location"] = {
360962,
366319,
366320,
366321,
366322,
},
["Summon Salamander"] = {
361068,
389552,
},
["Summon Riverbeast"] = {
361075,
},
["Summon Hydra"] = {
361076,
},
["Summon Slug"] = {
361077,
},
["Summon Chitterspine"] = {
361079,
},
["Summon Chitterspines"] = {
361125,
},
["Summon Phoenix"] = {
361535,
361536,
},
["Summon Fire Raven"] = {
361538,
361540,
390337,
},
["Summon Snail"] = {
361541,
361543,
},
["Summon Magmammoth"] = {
361545,
361547,
390330,
},
["Perceptive Pocopoc"] = {
361928,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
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
["Auto-Grappler"] = {
367105,
},
["Gladiator's Resolve"] = {
366220,
366221,
366236,
},
["Powerful Knowledge"] = {
369008,
},
["The Pocopoc Defense"] = {
362784,
362865,
},
["Lightning Pools Visual"] = {
362971,
},
["Supportive Coroutines Engaged"] = {
362993,
},
["Airship"] = {
453847,
},
["[DND] Cancel Auras"] = {
363380,
},
["Jump Disable"] = {
363456,
},
["[DNT] Override Trigger"] = {
363820,
},
["Ripened Laborer"] = {
363836,
363838,
},
["Treasure Hunt"] = {
363925,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Growing Hatred"] = {
364648,
},
["Mi Obet"] = {
364813,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Neltharion's Command Observed"] = {
365506,
},
["Strange Artifact"] = {
1222222,
},
["Proving the Prototype"] = {
365977,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["[DNT] Visual"] = {
437364,
},
["Learned Node Terrestrial 02"] = {
366577,
},
["Erratic"] = {
366682,
},
["[DNT] Search"] = {
366717,
},
["Empowering Beam"] = {
366798,
},
["Jump Forward"] = {
367328,
},
["[DNT] Complete Tracking Quest"] = {
384555,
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
["[DNT] Create Item"] = {
1259400,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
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
1279018,
1279059,
1279737,
1281330,
1287160,
1287335,
},
["Throw Magical Excavators"] = {
368253,
},
["Magical Excavation"] = {
368256,
382012,
},
["Dismiss Gnoll Monarch"] = {
368285,
},
["Haunting Memory"] = {
432892,
},
["Geomental Regrowth Shatter"] = {
368343,
},
["Dismiss Gnoll Monarch Mounted"] = {
368505,
},
["Guided Aerial Tour!"] = {
368606,
},
["Teleport to Krev'rel"] = {
368658,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Boss Despawn Aura [DNT]"] = {
368928,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Convo Starter [DNT]"] = {
369137,
},
["Winds of Ohn'ahra"] = {
369393,
},
["Temporal Mote Destroy"] = {
369614,
},
["Question>Exclamation [DNT]"] = {
369704,
},
["Talk>Exclamation [DNT]"] = {
369705,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["Oathstone Fragment"] = {
369773,
},
["Obsidian Forge"] = {
369783,
},
["Obsidian Oathstone"] = {
369785,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["[DNT] Red Mist"] = {
370038,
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
["Call Salamander"] = {
370139,
388975,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["Throwing Parachute"] = {
370219,
},
["Use Surveying Scope"] = {
370275,
},
["[DND] Zoom 30"] = {
370277,
},
["[DND] Zoom 20"] = {
370278,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["Port to Emerald Gardens"] = {
370352,
},
["Soothing Potion"] = {
370376,
371502,
},
["Sagacious Incense"] = {
371234,
371250,
},
["Hover!"] = {
370906,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Dunking Egg in Stew"] = {
371285,
},
["[DNT] Cancel Screechflight Disguise"] = {
396082,
},
["End Climb [DNT]"] = {
371431,
},
["Fishy Leap"] = {
371542,
371544,
},
["[DNT] Spell"] = {
411852,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["[DND] Zoom Dummy"] = {
371795,
},
["Despawn summoned units [DNT]"] = {
371882,
},
["[DNT] Play Scene"] = {
426153,
},
["Egg Go Boom"] = {
372333,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Battle Ready"] = {
427241,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Throwing Rocks"] = {
372908,
383057,
},
["Throwing Rope"] = {
373068,
383055,
},
["Rope Lash"] = {
373072,
373092,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Mail Aura Cancel"] = {
373587,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["[DNT] Ward Periodic"] = {
373889,
},
["Spawn Collect Boss"] = {
374069,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["[DNT] Bound Shader"] = {
374589,
},
["Frozen Mist"] = {
374628,
},
["[DNT] Net Visual"] = {
374749,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Bronze Portal"] = {
375488,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Raging Twister"] = {
375770,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Explorer's Banner of Herbology"] = {
387229,
387249,
387251,
},
["Explorer's Banner of Geology"] = {
387909,
387933,
387934,
},
["Snow Blind Immune"] = {
376830,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Dragon Lift"] = {
377123,
},
["[DND] Cancel Stasis"] = {
377132,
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
377352,
377425,
},
["Toddy Knows What to Do at the Central Stasis Console"] = {
377196,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Decoration of Flame"] = {
394405,
394409,
397346,
},
["Manic Grieftorch"] = {
395703,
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
["Dream Projection"] = {
377913,
},
["Artisan's Consortium Supply"] = {
377621,
},
["Land-Touched Strikes"] = {
377661,
},
["Open Sesame"] = {
377698,
},
["Bubble Stasis Resumed"] = {
377817,
},
["Gold Rush"] = {
378206,
},
["Has Orb [DNT]"] = {
378252,
},
["Lure Proto-dragon"] = {
378253,
},
["Fixate Cleanup"] = {
378263,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Generic Target Visual [DNT]"] = {
381422,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Throwing Haephesta's Pickaxe"] = {
382013,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Idol of Pure Decay"] = {
382116,
388611,
},
["Teleport to Embassy [DNT]"] = {
382181,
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
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Vehicle Defense (DNT)"] = {
382534,
382635,
382637,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summon Spheres (DNT)"] = {
382651,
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
["Q70041 Abandoned (DNT)"] = {
382915,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["Reaction Minigame (DNT)"] = {
383498,
383557,
},
["Game Complete!"] = {
383662,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Stay a While"] = {
384091,
400902,
404337,
410989,
417802,
441114,
453613,
},
["Ablative Barrier"] = {
389726,
},
["Pick up"] = {
383927,
},
["Arcane Tempo"] = {
383997,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["Primal Flame"] = {
397114,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["Push Alchemy Treasure"] = {
384806,
},
["Cancel Choking I"] = {
384934,
},
["Flip Table"] = {
386206,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Aura Kill [DNT]"] = {
386065,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["Revealed [DNT]"] = {
386345,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Discard Totem [DND]"] = {
386643,
},
["Giving Kit a Ride"] = {
386805,
},
["Bubble Drifter"] = {
387188,
},
["Ping Comment"] = {
387226,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Catch [DND]"] = {
388806,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Playtest Teleport to Valdrakken"] = {
388916,
},
["Call Salamanther"] = {
388977,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Power Core Fully Attuned"] = {
389023,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["Firebreather's Cowl"] = {
389173,
},
["[DNT] Spirit Form"] = {
389485,
},
["Illusion Sprig: Molten"] = {
389777,
},
["Irideus Fragment"] = {
389785,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Resting with your Falcon"] = {
390285,
},
["Monarch's Ritual Stone"] = {
390638,
390652,
390829,
390830,
390863,
390866,
390884,
390887,
},
["Azure Fireworks"] = {
390641,
},
["Flamescale Tarasek"] = {
390716,
},
["Localized Blizzard"] = {
391038,
},
["Happy Tuskarr Palooza"] = {
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Happy Tuskarr Fish Palooza"] = {
391053,
},
["Supreme Invocation"] = {
391132,
},
["Obsidian Whelp"] = {
391334,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Budget Centaur Costume"] = {
391605,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Gruffy's Charge"] = {
392011,
},
["Unstable Arcane Cell"] = {
392148,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Heal  Effect"] = {
392746,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["Rugged Dragonscale Lookout"] = {
393468,
},
["Return to Deck"] = {
393469,
393477,
},
["Defiant Dragonscale Lookout"] = {
393475,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Expel Slimes"] = {
394666,
394668,
394691,
},
["Infinite"] = {
395074,
413624,
413659,
},
["Turn in Convo [DNT]"] = {
395276,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["[DNT] Show Menu"] = {
395822,
},
["Surf Exit [DNT]"] = {
395890,
},
["Flamescale Captain"] = {
396039,
},
["Catching Some Rays"] = {
396170,
},
["Explorer's Banner"] = {
396255,
396256,
396257,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Clear Highlights (DNT)"] = {
396510,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Frozen Spring"] = {
396804,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Throw Hyena Chow"] = {
397042,
},
["Whalebone Spear"] = {
397065,
397066,
},
["Ancestral Tea"] = {
397069,
},
["Hunter's Whistle"] = {
397071,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] Storm Buff Air Visual"] = {
397422,
},
["[DNT] Storm Buff Earth Visual"] = {
397423,
},
["[DNT] Storm Buff Fire Visual"] = {
397424,
},
["[DNT] Storm Buff Water Visual"] = {
397425,
},
["Enter Frostwolf Keep"] = {
397489,
},
["Emberthal Guardian Cancel"] = {
397731,
398706,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Enter The Cache"] = {
397822,
},
["Exit The Vault"] = {
397823,
400692,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Sent Event [DNT]"] = {
398551,
398664,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Dig Deeper"] = {
411041,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["[DNT] Out of Bounds"] = {
1280120,
},
["Lava Visual"] = {
400476,
},
["Enter Breaking Ground"] = {
400637,
},
["Leave Breaking Ground"] = {
400638,
},
["Finish Breaking Ground"] = {
400639,
},
["Enter The Vault"] = {
400675,
400689,
},
["Tinker Safety"] = {
400743,
},
["Join the Dragonscale team"] = {
401369,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Snow Pile"] = {
401541,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["Scroll Collection"] = {
403407,
},
["Start Ritual"] = {
403555,
},
["Costume"] = {
403597,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Revoke Niffen Scent"] = {
404511,
},
["Primordial Stones"] = {
404861,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["Hard to Port"] = {
404653,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Zapthrottle Cooldown"] = {
404984,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Arcane Splicer"] = {
405306,
},
["Boost Forward"] = {
405723,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Spar with Amythora"] = {
405972,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["[DND] Forbidden Racing: Reach 02 Complete Credit"] = {
406166,
},
["[DND] Forbidden Racing: Reach 03 Complete Credit"] = {
406167,
},
["[DND] Forbidden Racing: Reach 04 Complete Credit"] = {
406168,
},
["[DND] Forbidden Racing: Reach 05 Complete Credit"] = {
406169,
},
["[DND] Forbidden Racing: Reach 06 Complete Credit"] = {
406170,
},
["[DND] Kill Credit: Above Easy"] = {
406171,
},
["Dream Burst"] = {
433850,
1246652,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["Fire Primalist Channelling"] = {
412185,
412191,
412198,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Timeways"] = {
415803,
},
["[DNT] Bolster"] = {
407134,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Flaming Upsurge"] = {
407577,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Eric's Camera"] = {
407901,
},
["Undulating Sporecloak"] = {
408391,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Dummy Spell Event"] = {
409006,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Push Conversation [DNT]"] = {
409392,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["Emberthal Defender"] = {
409735,
},
["Push Loot [DNT]"] = {
1256594,
1257862,
1257971,
1257972,
1257973,
1257974,
1257975,
1257976,
1257977,
1257978,
1257979,
1258413,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Start Dig [DNT]"] = {
410211,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Start Dig: Puzzle 25 [DNT]"] = {
410421,
410423,
},
["Start Dig: Puzzle 26 [DNT]"] = {
410424,
410426,
},
["Start Dig: Puzzle 27 [DNT]"] = {
410427,
410429,
},
["Start Dig: Puzzle 28 [DNT]"] = {
410430,
410432,
},
["Start Dig: Puzzle 01 [DNT]"] = {
410433,
410435,
},
["Start Dig: Puzzle 02 [DNT]"] = {
410436,
410438,
},
["Start Dig: Puzzle 03 [DNT]"] = {
410439,
410444,
},
["Start Dig: Puzzle 04 [DNT]"] = {
410440,
410442,
},
["Start Dig: Puzzle 05 [DNT]"] = {
410445,
410447,
},
["Start Dig: Puzzle 06 [DNT]"] = {
410448,
410450,
},
["Start Dig: Puzzle 08 [DNT]"] = {
410451,
410453,
},
["Start Dig: Puzzle 09 [DNT]"] = {
410454,
410456,
},
["Start Dig: Puzzle 10 [DNT]"] = {
410457,
410459,
},
["Start Dig: Puzzle 11 [DNT]"] = {
410460,
410462,
},
["Start Dig: Puzzle 12 [DNT]"] = {
410463,
410465,
},
["Start Dig: Puzzle 13 [DNT]"] = {
410466,
410468,
},
["Start Dig: Puzzle 14 [DNT]"] = {
410469,
410471,
},
["Start Dig: Puzzle 15 [DNT]"] = {
410472,
410474,
},
["Start Dig: Puzzle 16 [DNT]"] = {
410475,
410477,
},
["Start Dig: Puzzle 17 [DNT]"] = {
410478,
410480,
},
["Start Dig: Puzzle 18 [DNT]"] = {
410481,
410483,
},
["Start Dig: Puzzle 19 [DNT]"] = {
410484,
410486,
},
["Start Dig: Puzzle 20 [DNT]"] = {
410487,
410489,
},
["Start Dig: Puzzle 21 [DNT]"] = {
410490,
410492,
},
["Start Dig: Puzzle 22 [DNT]"] = {
410493,
410495,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Push Surge Forward to Action Bar"] = {
410627,
},
["Push Skyward Ascent to Action Bar"] = {
410630,
},
["Push Whirling Surge to Action Bar"] = {
410632,
},
["Push Bronze Timelock to Action Bar"] = {
410633,
},
["Push Aerial Halt to Action Bar"] = {
410634,
},
["Gates of the Garrison"] = {
410801,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Eject Self"] = {
411037,
},
["Cancel Auras [DNT]"] = {
1234704,
1240477,
},
["Summon Titan Knowledge Matrix"] = {
411293,
},
["Pebble Dust"] = {
411484,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Fell Crystal Toss"] = {
411571,
},
["Flag Cave Coupon Purchased"] = {
411572,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
},
["Awful Smell"] = {
411600,
},
["Flamin' Ring of Flashiness"] = {
411827,
411831,
411833,
411846,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["Impurity Cleanser Beam"] = {
412301,
},
["Impurity Cleanser"] = {
412315,
},
["Skycap'n Kragg"] = {
412329,
},
["Rupturing Earth"] = {
412370,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Contribute Radiant Remnant"] = {
415778,
431257,
431945,
442523,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Clone Testing [DNT]"] = {
412741,
},
["Shadowflame Residue Sack"] = {
412880,
},
["Large Shadowflame Residue Sack"] = {
412881,
},
["Meat&Bone"] = {
412916,
},
["Lost in the Clouds"] = {
413167,
},
["Huck!"] = {
413702,
},
["Flame Conversion"] = {
413840,
420056,
427135,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["Summon Clue Morsels [DNT]"] = {
414126,
415774,
415973,
416308,
416347,
416626,
418366,
418693,
421560,
},
["Timeways Conflux"] = {
414216,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Defending the Tree"] = {
415512,
},
["Event Push [DNT]"] = {
1265401,
},
["Creature of Dream"] = {
416811,
420351,
424811,
429610,
434250,
},
["[DNT] Test Force Equip"] = {
416997,
},
["[DNT] Cancel Scene"] = {
417398,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Spirit of Cooperation"] = {
417805,
},
["Dream Shift"] = {
417809,
},
["A Forseeable Friendship"] = {
417815,
},
["Amplify Life"] = {
418012,
},
["Summon Tree"] = {
418040,
418044,
418048,
424045,
},
["Temporal Loophole"] = {
418102,
},
["[DNT] Final conversation complete"] = {
418409,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Contribute A"] = {
418634,
418646,
418648,
},
["Contribute B"] = {
418660,
418661,
418662,
},
["Contribute C"] = {
418663,
418664,
418665,
},
["Contribute D"] = {
418666,
418669,
418672,
},
["Contribute E"] = {
418667,
418670,
418673,
},
["Contribute F"] = {
418668,
418671,
418674,
418675,
},
["Limit Break"] = {
418683,
430849,
},
["Contribute G"] = {
418728,
418734,
418737,
},
["Contribute H"] = {
418788,
418800,
418801,
},
["Time-Lost Artifact"] = {
419187,
},
["Planetcrash"] = {
419507,
},
["Brave Bubble"] = {
420589,
},
["Chaotic Breach"] = {
419292,
419370,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["Goggles Replacement"] = {
419376,
},
["[DNT] Done"] = {
444992,
457884,
},
["Placing Tome"] = {
419967,
},
["Packing Lunches"] = {
420132,
},
["[DNT] Despawn"] = {
454196,
},
["Twisting Seal"] = {
420492,
},
["Incarnation: Moonkin"] = {
420540,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["Call Sporebat"] = {
420777,
420778,
},
["Delves Arrival"] = {
420786,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Contribute I"] = {
421124,
421125,
421126,
},
["Contribute J"] = {
421129,
421130,
421132,
},
["Contribute K"] = {
421139,
421144,
421157,
},
["Contribute L"] = {
421150,
421151,
421154,
},
["Contribute M"] = {
421194,
421195,
421198,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Tyr's Guard Charge"] = {
421314,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Transition Info Dummy"] = {
421528,
},
["Vial of Moonwell Water"] = {
421612,
422282,
422298,
426004,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Discuss Second Plan"] = {
421678,
},
["Elisande's Timeway Escape"] = {
421680,
},
["Lilian guardian trigger"] = {
421885,
},
["Flaming Tree"] = {
424089,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["Flame Waves"] = {
424918,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Depositing Ingredient"] = {
422418,
422433,
422435,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["Teleportal"] = {
422197,
422198,
422199,
422200,
422201,
422202,
422203,
422204,
422205,
422206,
422207,
422208,
422209,
422210,
422211,
422212,
422258,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Holding Orangeroot"] = {
422391,
},
["Vial of  Moonwell Water"] = {
422314,
426003,
},
["Holding Wild Greens"] = {
422425,
},
["Fiery Ancient"] = {
424313,
},
["Empowered Feather"] = {
422509,
422510,
425095,
},
["Contribute N"] = {
423229,
423232,
423233,
},
["Contribute P"] = {
423307,
423308,
423309,
424004,
},
["Contribute O"] = {
423310,
423311,
423312,
430030,
430032,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Crackshot"] = {
423703,
424254,
},
["Wax pool"] = {
423931,
},
["Taut Shadowbinding"] = {
424812,
424830,
424832,
},
["Contribute Q"] = {
423998,
424001,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Call Dreamtalon"] = {
424705,
424707,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Call Snapper"] = {
424789,
424790,
},
["Wildest Dreams"] = {
424848,
},
["Demonic Dread"] = {
424849,
},
["Devastating Dreams"] = {
424850,
427407,
},
["Elemental Augury"] = {
424851,
},
["Kalimdor's Tenacity"] = {
424853,
},
["Dream Salvage"] = {
424854,
425127,
},
["Underworld Dreams"] = {
424855,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Fallen Feather"] = {
425657,
},
["Push Second Wind to Action Bar"] = {
425783,
},
["Collision Warning Trigger"] = {
425786,
},
["Test Target Cover Spell"] = {
426170,
},
["Tides of Kul Tiras"] = {
426274,
},
["Zandalar's Wild Blessing"] = {
426276,
},
["Whispers of Northrend"] = {
426279,
},
["Light of the Eastern Kingdoms"] = {
426280,
},
["Traces of the Nightwell"] = {
426281,
},
["Pandaren Spice Mastery"] = {
426282,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Swarm Frenzy"] = {
427035,
},
["[DNT] Fungarian Mind Rot"] = {
427094,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Natural Footing"] = {
427324,
},
["Shadow Merged"] = {
427411,
427442,
},
["Moruud"] = {
427798,
},
["[DNT] Test Conversation"] = {
428154,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Treants of the Moon"] = {
428544,
},
["Power of Nature"] = {
428859,
428866,
449001,
},
["Leaving Superbloom"] = {
428931,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["Bounteous Bloom"] = {
429215,
},
["Durability of Nature"] = {
429227,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Expansiveness"] = {
429399,
},
["Dryad's Blessing"] = {
429415,
},
["Large Site - Excavation - Talking Head"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Large Site - Technoscrying - Talking Head"] = {
429440,
429447,
429449,
},
["Large Site - Generic - Talking Head"] = {
429442,
429444,
429454,
429455,
429456,
429457,
430353,
430354,
430356,
},
["Large Site - Researching - Talking Head"] = {
429443,
429445,
429446,
429450,
429451,
},
["Large Site - Prep for Boss - Talking Head"] = {
429465,
},
["Conversation / Kill Credit"] = {
429817,
},
["Searing Screams"] = {
430444,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Credit"] = {
1286312,
},
["Water Path Instructions"] = {
431824,
},
["Lamplighter's Blessing"] = {
431963,
},
["Duck Disguise"] = {
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Test Alchemy Category"] = {
432817,
},
["Crystallization"] = {
433666,
433667,
433668,
433670,
433673,
},
["Dream Surge"] = {
433831,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Power of the Dream"] = {
434220,
},
["[DNT] Ping Guardian"] = {
441389,
445939,
448320,
448945,
1238268,
1261479,
1268968,
},
["[DNT] Teleport Out Of Scenario"] = {
434515,
},
["Stormrooks Favor"] = {
465354,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Serum of Unconstrained Pleasure"] = {
435487,
},
["Belt of Vials"] = {
435496,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Mountain Giant Splash"] = {
436273,
},
["Scatter Fireflies"] = {
436591,
},
["Zee-Zee Investigates Power Station"] = {
436716,
},
["<DNT> Spawn Portal"] = {
436755,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Formation"] = {
436997,
},
["Dormant Blasphemite"] = {
437034,
},
["Teleport Finale"] = {
437038,
},
["Embellishment"] = {
437127,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Ping a Creature with a StringID that's Near You"] = {
437548,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["Zee-Zee ZZ Investigates Pipe Room"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["Guardian Cancels"] = {
437706,
},
["[DNT] Fire Explosion"] = {
438448,
},
["NPC Teleport [DNT]"] = {
438664,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["Class - Death Knight - Summon - Blood Beast"] = {
439193,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["Call Stormrider"] = {
439433,
},
["Devouring Residue"] = {
439569,
},
["Speak with Vanathia"] = {
439805,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress 1 Taxi"] = {
440512,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress - FPath Version"] = {
440535,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Fortifying Pheromones"] = {
441015,
},
["Rancid Pheromones"] = {
441019,
441021,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["Fazed"] = {
460927,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Remembered Riverpaw"] = {
449777,
},
["[DNT] Summon Monster"] = {
441650,
441712,
441755,
441998,
441999,
447531,
448083,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - Defunct Golem Interact"] = {
441768,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 - Final Wave Ready"] = {
441797,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 - Final Wave Ready"] = {
441828,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 - Final Wave Ready"] = {
441836,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 - Final Wave Ready"] = {
441837,
},
["<DNT> Placeholder Text"] = {
442137,
},
["<DNT> Placeholder text"] = {
442160,
},
["Nearby Exit Random"] = {
442361,
},
["Grimweave Cage"] = {
442457,
},
["11.0 Z2 - Max Level - Climax - PERSONAL - War Golem Awaken"] = {
442937,
},
["flag quest test"] = {
443474,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Stay a While [DNT]"] = {
1235106,
1240473,
1252763,
},
["<DNT> Start Conversation"] = {
1226931,
},
["[DND]Kill Credit"] = {
445022,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Despawn Summons"] = {
1263413,
},
["[DNT] Clear Auras"] = {
1251808,
1284517,
},
["<DNT> Area Trigger"] = {
463669,
},
["[DNT] Shine On"] = {
445859,
},
["Leave Shadow Ball"] = {
446626,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["<DNT> Test"] = {
447052,
},
["[DNT] Kill Credit Scanner 1"] = {
447449,
},
["[DNT] Kill Credit Scanner 2"] = {
447450,
},
["[DNT] Kill Credit Scanner 3 Containment Break"] = {
447451,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["Plump Snapclaw"] = {
447969,
},
["Portal to Undermine"] = {
474404,
},
["Scary Monster"] = {
448382,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["GUR Port (DNT)"] = {
448802,
448806,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Earthen Belongings Pick Up"] = {
449150,
},
["Dagran - To Shadowvein - Quest Accept"] = {
449241,
},
["[DNT] Spy Trail"] = {
449408,
},
["Coiled to Spring"] = {
449538,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Acidic Eruption"] = {
462555,
},
["Rookery"] = {
473232,
},
["Igneous Rock"] = {
450741,
450742,
450744,
},
["[DNT] Grant Kill Credit"] = {
457355,
},
["Present Pandemonium"] = {
452188,
},
["Dark behemoth"] = {
451417,
},
["Abyssal Conduits"] = {
451802,
},
["The Assembly of the Deeps Rare Delve Key Purchased"] = {
451846,
},
["Zee-Zee Restarts Power Station"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["[DNT] Deactivate Console"] = {
452427,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Call Down Beam Visual"] = {
453033,
},
["Awful [DNT]"] = {
453378,
},
["Poor [DNT]"] = {
453380,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Eradicator's Mark"] = {
454673,
454677,
},
["Radiant Chords"] = {
454043,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Skardyn Swarm - Jump Charge Ground Impact"] = {
454678,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Ride Thread"] = {
455092,
},
["[DNT] Collect Page"] = {
455151,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["[DNT] Collect Fragment"] = {
457197,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Spew Water Globes"] = {
457565,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Egg Swell (DNT)"] = {
458906,
},
["Leave Box"] = {
459063,
},
["[DNT] Dome Visuals"] = {
459226,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["Stop Climbing"] = {
459357,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Shine"] = {
460972,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Reading Pamphlet"] = {
461448,
},
["Spark of Legacies"] = {
462005,
},
["Frostshard Bolt"] = {
462006,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Barbed Bolt"] = {
462017,
},
["Seeping"] = {
462327,
462332,
468485,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["Lil Wick"] = {
462733,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["[DNT] Collect Projection"] = {
463292,
},
["[DNT] Grant Talent"] = {
463326,
},
["Rock Reviver"] = {
463623,
463947,
1216896,
},
["Vision Threshold"] = {
463508,
},
["Fragmented Time"] = {
464041,
},
["The Finer Things Complete Spell"] = {
464045,
},
["[DNT][DNT] Rep with Meerah"] = {
464069,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Stay Awhile"] = {
1286646,
},
["Electromagnetic Sorting"] = {
464589,
465453,
},
["[DNT] Burning Oil"] = {
464977,
},
["Blood Tithe"] = {
1306727,
},
["Set Data"] = {
465259,
465260,
469068,
472943,
474254,
1219674,
1220451,
1220452,
1220453,
1225241,
1226447,
},
["Anima Vacuum"] = {
465336,
1221227,
1249897,
1249905,
},
["[DNT]Ping Alveria to Fight"] = {
466645,
},
["Contribute To Shuddering Hollow"] = {
465565,
},
["Contribute To The Drain"] = {
465572,
},
["Contribute To The Flooded Lair"] = {
465574,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["Summon Wretched Hyena"] = {
465711,
},
["Summon Corpse Bird"] = {
465712,
},
["Dummy plant attack"] = {
465852,
},
["name :D"] = {
466082,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["Taking Charge"] = {
466433,
},
["[ph] Detonate Bomb"] = {
466497,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Old God"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Experimental Go-Pack"] = {
467295,
},
["N.U.K.U.L.A.R Target Painter"] = {
467516,
471518,
},
["[DNT] Tracking Quest: Learn where to go"] = {
468126,
},
["[DNT] Tracking Quest: Learn Cooktholomew's Real Name"] = {
468127,
},
["[DNT] Push Loot: Case Notes for Pirate Gastronomy"] = {
468130,
},
["Ready to Burst"] = {
468549,
},
["Balloon Burst (DNT)"] = {
468718,
1213237,
1213262,
1213264,
1213265,
1213266,
1213267,
1213293,
1213294,
1213295,
1213296,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Too Much Hype..."] = {
469662,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Give Lime [DNT]"] = {
469973,
},
["Flea Dip"] = {
470238,
},
["Zoomies!"] = {
470253,
},
["Gallywix"] = {
1223277,
1223363,
1223393,
1223406,
1223408,
1225712,
1225720,
1225721,
1225722,
1229312,
},
["Goblin Mechano-Core"] = {
470674,
},
["<DNT> Knockback"] = {
470751,
},
["Quest Completion"] = {
471360,
},
["Despawn Drone"] = {
471410,
},
["[DNT] Ambush Jump"] = {
471540,
},
["Phase Diving"] = {
1232207,
},
["Xal'athat's Gaze"] = {
471606,
472492,
472493,
},
["Xal'atath's Gaze"] = {
471635,
471641,
472453,
472463,
472471,
472472,
},
["Celestial Barrage"] = {
472881,
1214831,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Mod Scale 95-105%"] = {
471891,
},
["[DNT] Ping Bargus"] = {
472690,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["[DNT] Geological Report"] = {
473301,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["Pheromone Disperser"] = {
473352,
474033,
},
["Portal to Westfall"] = {
473366,
},
["Mine Field"] = {
473415,
},
["Turning Console On - AIcast"] = {
473749,
},
["Use Force - AIcast"] = {
473783,
},
["Placing Void Defense Matrix"] = {
473917,
},
["[DNT]Void Wall"] = {
474358,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Solitary Companion"] = {
474747,
474751,
},
["[DNT] Ping Nearby"] = {
1214074,
1223228,
1237126,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Spiritual Presence"] = {
1213779,
1213780,
1250990,
1265128,
},
["Freeze Out"] = {
1214015,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Arthas Transform [DNT]"] = {
1214456,
},
["Mechano-Core Amplifier"] = {
1216035,
1216036,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Quenched Mosswool"] = {
1215759,
},
["Mega Magnetize"] = {
1216504,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["Traverse the Rift"] = {
1216723,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Void Pulsar"] = {
1216821,
},
["Eitrigg's Memories"] = {
1217534,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["The Oasis Advertiser"] = {
1219196,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["VFX"] = {
1219495,
},
["Honk"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Enter Phase Diving"] = {
1219692,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["Protocol: Purge"] = {
1224420,
},
["[DNT] Eject Landro"] = {
1221737,
},
["Ping Aggro (DNT)"] = {
1221229,
1238237,
1244207,
1246620,
1249283,
1249320,
1270884,
1286466,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["Frenzied Swings"] = {
1311850,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Inside Cave [DNT]"] = {
1223864,
},
["Expuslion Zone"] = {
1224082,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Breath Meter"] = {
1224700,
1271613,
1271614,
1271615,
1289396,
},
["Choose Zone"] = {
1225400,
},
["Phase Warp"] = {
1232328,
1247601,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Vision Walk"] = {
1280882,
},
["Abyss Angler"] = {
1225598,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Devouring Goo"] = {
1225974,
1303526,
},
["Titanic Vision"] = {
1226323,
1226328,
1226338,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Ping Leona - Ramon'ta defeated"] = {
1227575,
},
["Mod Scale 200-300%"] = {
1227630,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Backhand Target Stalker"] = {
1227698,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["Invasions from Beyond"] = {
1227786,
},
["No Challange"] = {
1227787,
},
["Ritual Fallout"] = {
1227951,
1227952,
1227953,
},
["Untethered"] = {
1227956,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["Prismatic Focusing Iris"] = {
1252411,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["NullBomb - Override"] = {
1230622,
},
["Mod Scale 105-130%"] = {
1231038,
},
["Untethered Energy"] = {
1231043,
},
["Enemy Aura Test"] = {
1231089,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Kal'shin"] = {
1232635,
},
["Ping Arator to Support Void Elf"] = {
1232531,
},
["Retrieve Stollen Tech"] = {
1232984,
},
["Durable Information Securing Container"] = {
1233261,
},
["Test Spell (BJS)"] = {
1233420,
},
["Lumber Processing"] = {
1233580,
},
["Trade Berries"] = {
1233612,
},
["Wind Visual"] = {
1233875,
},
["Coax Pet Cover"] = {
1234072,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] End Run"] = {
1315703,
},
["Resourceful Measures"] = {
1235067,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Naval"] = {
1235081,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Etheric Pylon"] = {
1235778,
1235835,
},
["Deploy Defenses"] = {
1236096,
1236113,
1236114,
1236117,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["Overbloom"] = {
1237200,
},
["[DNT] Phased Souls"] = {
1237927,
},
["Captured Cultist (DNT)"] = {
1239163,
},
["Learn Toy: Echo of the Xal'atath, Blade of the Black Empire"] = {
1239110,
},
["Chromatic Eruption"] = {
1239387,
},
["[DNT] In Plot"] = {
1239847,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Ether-Plate"] = {
1241382,
},
["Flickering Waygate Teleport"] = {
1241112,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Ping Arator to Return from Quests"] = {
1242544,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Blessing: Packpeddle of Victory"] = {
1273359,
},
["Blessing: Packpeddle of the Hunt"] = {
1273360,
},
["Blessing: Packpeddle of Fire"] = {
1273361,
},
["Blessing: Packpeddle of War"] = {
1273362,
},
["Phase-Port"] = {
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["Barricade"] = {
1243715,
},
["[DNT] AICast - Phase-Port"] = {
1243878,
1243884,
1243886,
1243888,
1243889,
1243891,
1243895,
1243896,
},
["Kristy Test"] = {
1244185,
},
["Pipe Test Repro"] = {
1244375,
},
["Rage of Nature"] = {
1245149,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Improvised Arcane Device"] = {
1245134,
1283899,
1284488,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Torturous Extract"] = {
1252451,
},
["Push Action Set to Mechagnome Visitor"] = {
1246311,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Ghostflower Tea"] = {
1246776,
},
["Harrowing Arrow"] = {
1247197,
},
["Protected by Nature"] = {
1247255,
},
["Drum of Renewed Bonds"] = {
1247625,
1247626,
1247627,
1247628,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["[DNT] Cancel Trail 02"] = {
1248202,
},
["[DNT] Cancel Trail 03"] = {
1248203,
},
["[DNT] Cancel Trail 04"] = {
1248204,
},
["Lucky Coin"] = {
1248971,
},
["[DNT] Waves On"] = {
1301745,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Valeera Test Add Rep"] = {
1249855,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["Full of Electric Eels"] = {
1250406,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["Have a Snack"] = {
1250723,
},
["Currency"] = {
1251296,
1251591,
1254073,
},
["Cancel {DNT}"] = {
1251117,
},
["Defense Samples"] = {
1251344,
},
["Russula's Vision"] = {
1251679,
},
["Voidstone Shielding Array"] = {
1252022,
},
["Dismiss Tome"] = {
1252088,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Biological Vacuum"] = {
1252799,
},
["Sheri's Laughing Rose"] = {
1253300,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Singularity Collapse"] = {
1254159,
},
["Berry Pickup"] = {
1254962,
},
["Flame Projection"] = {
1255547,
},
["Void-Port"] = {
1255858,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["Nulltide"] = {
1256629,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["Template - Trinket - Use"] = {
1256791,
},
["Aln'sharan's Gift"] = {
1256801,
},
["Luckydo Pickup"] = {
1257162,
},
["[DNT] Summon Drust Native Female"] = {
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["Housing Teleport (DNT)"] = {
1263365,
},
["Luckydo Reward"] = {
1258346,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Steward's Bauble"] = {
1260809,
1260815,
},
["Ping Leona - Ravenor defeated"] = {
1261722,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Add Blood Petals to Mixture"] = {
1262104,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Softly Glowing Seed"] = {
1263648,
},
["Mysterious"] = {
1263918,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["Nalorakk's Aid"] = {
1264172,
1266573,
1266574,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Grant Reputation"] = {
1264371,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Trapping"] = {
1265545,
},
["Hole Destruction"] = {
1265978,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
},
["Teleport from the Cloak & Capture Training Tower"] = {
1266422,
},
["Teleport to the Cloak & Capture Training Tower"] = {
1266429,
},
["Finish"] = {
1285472,
},
["[DNT] Summon Sparring Partner"] = {
1266588,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Akil'zon's Aid"] = {
1266613,
},
["Jan'alai's Aid"] = {
1266615,
},
["[DNT] Ping Child"] = {
1266639,
},
["Sunwell Egg"] = {
1266795,
},
["Breath of Jan'alai"] = {
1269342,
1273039,
1275803,
1306269,
},
["[DNT] Teleporting"] = {
1267156,
},
["Crack Visual Aura"] = {
1268951,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["[DNT] Double Charge Generic"] = {
1269114,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Stellar Vortex"] = {
1272603,
},
["Voidstorm Victuals"] = {
1272997,
},
["Endgame Essentials"] = {
1272998,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["Heirlooms of Atal'Aman: Quiver"] = {
1273365,
},
["Incense Pickup"] = {
1276079,
},
["Burst of the Victorious"] = {
1276175,
},
["Burst of the Ambusher"] = {
1276176,
},
["Burst of the Berserker"] = {
1276180,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Venomous Fallout"] = {
1277665,
1277666,
},
["Lindormi's Guidance"] = {
1284818,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Flower Sparkles"] = {
1280273,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Toxic Outpouring"] = {
1291497,
},
["[DNT] On Complete"] = {
1280920,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Spatial Warping"] = {
1281444,
},
["Teleport to Masters' Perch"] = {
1281818,
1281819,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Shadow Snake Fountain"] = {
1283829,
},
["Burning Snake Fountain"] = {
1283830,
},
["Bleeding Snake Fountain"] = {
1283831,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Continue"] = {
1285473,
},
["Examined"] = {
1285677,
},
["Summon Specters"] = {
1285973,
},
["Play movie [DNT]"] = {
1286104,
1286122,
1286160,
1298000,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["cancel Teleport to Safety"] = {
1287093,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Randomise Name"] = {
1287698,
},
["Neighborhood Vendor"] = {
1287729,
1287783,
},
["Twins"] = {
1288046,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["[DNT]Fire Pyre"] = {
1289219,
},
["Venomous Barrier"] = {
1289294,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["Soulcatcher"] = {
1290327,
1290627,
1290630,
},
["[DNT] Area Visuals"] = {
1290391,
1290461,
1290465,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
},
["Piercing Frost"] = {
1297952,
},
["Mighty Thud"] = {
1311871,
},
["Springcap Patch"] = {
1297800,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["[DNT] Summon Canoe"] = {
1294113,
},
["[DNT] Item Create"] = {
1294042,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
},
["[DNT] Ping Target"] = {
1294956,
},
["eye"] = {
1296968,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Cate Test Damage"] = {
1297214,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["Dundun's Strange Shape"] = {
1297821,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["Energized Spittle"] = {
1300400,
},
["Tavern Promoter"] = {
1301172,
},
["Corrosive Codex"] = {
1301269,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["Ensemble: Venomous Warmonger's Cloth Armor"] = {
1305268,
},
["Ensemble: Venomous Warmonger's Leather Armor"] = {
1305269,
},
["Ensemble: Venomous Warmonger's Mail Armor"] = {
1305270,
},
["Ensemble: Venomous Warmonger's Plate Armor"] = {
1305271,
},
["Mod Scale Range"] = {
1306263,
},
["Naj'kula's Amulet"] = {
1306656,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
},
["Invigorating Chill"] = {
1308624,
},
["Giant Growth - 300%"] = {
1308642,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["Cancel Scenes"] = {
1310351,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["Flank"] = {
1311848,
1311849,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["[DNT] Kindo Fanfare"] = {
1315424,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
},
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
